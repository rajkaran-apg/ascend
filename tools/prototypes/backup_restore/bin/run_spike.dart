import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

const String magicBytes = 'ASCBAK';
const int supportedContainerVersion = 1;
const int maxArchiveBytes = 50 * 1024 * 1024; // 50 MB hard cap

class BackupException implements Exception {
  BackupException(this.code, this.message);
  final String code;
  final String message;

  @override
  String toString() => 'BackupException($code): $message';
}

class Argon2Params {
  const Argon2Params({
    required this.label,
    required this.memoryKiB,
    required this.iterations,
    required this.parallelism,
  });

  final String label;
  final int memoryKiB;
  final int iterations;
  final int parallelism;

  Map<String, dynamic> toJson() => {
        'memoryKiB': memoryKiB,
        'iterations': iterations,
        'parallelism': parallelism,
      };

  static Argon2Params fromJson(Map<String, dynamic> json) => Argon2Params(
        label: 'header',
        memoryKiB: json['memoryKiB'] as int,
        iterations: json['iterations'] as int,
        parallelism: json['parallelism'] as int,
      );
}

Uint8List _randomBytes(int length) {
  final rng = Random.secure();
  return Uint8List.fromList(List<int>.generate(length, (_) => rng.nextInt(256)));
}

Future<SecretKey> _deriveKey({
  required String passphrase,
  required List<int> salt,
  required Argon2Params params,
}) async {
  final kdf = Argon2id(
    memory: params.memoryKiB,
    iterations: params.iterations,
    parallelism: params.parallelism,
    hashLength: 32,
  );
  return kdf.deriveKeyFromPassword(password: passphrase, nonce: salt);
}

/// Binary container layout:
/// [0..5]   magic: "ASCBAK" (6 bytes ASCII)
/// [6..9]   headerLen: uint32 big-endian
/// [10..H]  headerJson UTF-8 (authenticated as AAD!)
/// [H..E]   AES-256-GCM ciphertext
/// [E..end] 16-byte GCM authentication tag
Future<Uint8List> createBackup({
  required Map<String, dynamic> payload,
  required String passphrase,
  required String scope, // "single_profile" | "full"
  required Argon2Params params,
  int containerVersion = supportedContainerVersion,
  int schemaVersion = 2,
}) async {
  final salt = _randomBytes(16);
  final nonce = _randomBytes(12); // 96-bit GCM nonce
  final secretKey = await _deriveKey(passphrase: passphrase, salt: salt, params: params);

  final headerMap = <String, dynamic>{
    'containerVersion': containerVersion,
    'appVersion': '0.1.0-proto',
    'schemaVersion': schemaVersion,
    'scope': scope,
    'kdf': 'argon2id',
    'kdfParams': params.toJson(),
    'saltB64': base64Encode(salt),
    'aead': 'aes-256-gcm',
    'nonceB64': base64Encode(nonce),
    'createdAtUtc': DateTime.now().toUtc().toIso8601String(),
  };
  final headerBytes = utf8.encode(jsonEncode(headerMap));
  final plaintext = utf8.encode(jsonEncode(payload));

  final cipher = AesGcm.with256bits();
  final secretBox = await cipher.encrypt(
    plaintext,
    secretKey: secretKey,
    nonce: nonce,
    aad: headerBytes, // Authenticate header metadata!
  );

  final magic = utf8.encode(magicBytes);
  final lenBytes = ByteData(4)..setUint32(0, headerBytes.length, Endian.big);
  final out = BytesBuilder(copy: false)
    ..add(magic)
    ..add(lenBytes.buffer.asUint8List())
    ..add(headerBytes)
    ..add(secretBox.cipherText)
    ..add(secretBox.mac.bytes);
  final result = out.toBytes();
  if (result.length > maxArchiveBytes) {
    throw BackupException('TOO_LARGE', 'Backup exceeds $maxArchiveBytes bytes');
  }
  return result;
}

Future<Map<String, dynamic>> restoreBackup({
  required Uint8List archive,
  required String passphrase,
}) async {
  if (archive.length < 10 + 16) {
    throw BackupException('TRUNCATED', 'Archive is too short.');
  }
  if (archive.length > maxArchiveBytes) {
    throw BackupException('TOO_LARGE', 'Archive exceeds maximum allowed size.');
  }
  final magic = utf8.decode(archive.sublist(0, 6), allowMalformed: true);
  if (magic != magicBytes) {
    throw BackupException('BAD_MAGIC', 'Unrecognized backup file format.');
  }
  final headerLen = ByteData.sublistView(archive, 6, 10).getUint32(0, Endian.big);
  if (10 + headerLen + 16 > archive.length) {
    throw BackupException('TRUNCATED_HEADER', 'Corrupted header length.');
  }
  final headerBytes = archive.sublist(10, 10 + headerLen);
  final Map<String, dynamic> header;
  try {
    header = jsonDecode(utf8.decode(headerBytes)) as Map<String, dynamic>;
  } catch (_) {
    throw BackupException('CORRUPT_HEADER', 'Header JSON could not be parsed.');
  }

  final containerVer = header['containerVersion'] as int? ?? -1;
  if (containerVer > supportedContainerVersion || containerVer < 1) {
    throw BackupException(
      'UNSUPPORTED_VERSION',
      'Backup format v$containerVer is not supported by this app (max v$supportedContainerVersion).',
    );
  }
  if (header['kdf'] != 'argon2id' || header['aead'] != 'aes-256-gcm') {
    throw BackupException('UNSUPPORTED_CRYPTO', 'Unsupported KDF or AEAD suite.');
  }

  final params = Argon2Params.fromJson(header['kdfParams'] as Map<String, dynamic>);
  final salt = base64Decode(header['saltB64'] as String);
  final nonce = base64Decode(header['nonceB64'] as String);
  final secretKey = await _deriveKey(passphrase: passphrase, salt: salt, params: params);

  final bodyAndTag = archive.sublist(10 + headerLen);
  final cipherText = bodyAndTag.sublist(0, bodyAndTag.length - 16);
  final macBytes = bodyAndTag.sublist(bodyAndTag.length - 16);

  final cipher = AesGcm.with256bits();
  try {
    final clear = await cipher.decrypt(
      SecretBox(cipherText, nonce: nonce, mac: Mac(macBytes)),
      secretKey: secretKey,
      aad: headerBytes,
    );
    return jsonDecode(utf8.decode(clear)) as Map<String, dynamic>;
  } on SecretBoxAuthenticationError {
    throw BackupException('AUTH_FAILED', 'Incorrect passphrase or tampered/corrupted backup.');
  }
}

/// Minimal in-memory simulated DB store demonstrating atomic staging & duplicate remapping.
class SimulatedStore {
  final Map<String, Map<String, dynamic>> profiles = {};
  final List<Map<String, dynamic>> meals = [];

  void applyRestore(
    Map<String, dynamic> payload, {
    required bool failMidCommit,
    required bool remapDuplicates,
  }) {
    // Stage snapshot first so partial failure leaves live store untouched.
    final stagedProfiles = Map<String, Map<String, dynamic>>.from(profiles);
    final stagedMeals = List<Map<String, dynamic>>.from(meals);

    final idMap = <String, String>{};
    final incomingProfiles = (payload['profiles'] as List).cast<Map<String, dynamic>>();
    final incomingMeals = (payload['meals'] as List).cast<Map<String, dynamic>>();

    for (final p in incomingProfiles) {
      final origId = p['id'] as String;
      if (stagedProfiles.containsKey(origId)) {
        if (!remapDuplicates) {
          throw BackupException('DUPLICATE_PROFILE', 'Profile ID $origId already exists.');
        }
        final newId = '${origId}_imported';
        idMap[origId] = newId;
        stagedProfiles[newId] = {...p, 'id': newId, 'displayName': '${p['displayName']} (Imported)'};
      } else {
        idMap[origId] = origId;
        stagedProfiles[origId] = Map<String, dynamic>.from(p);
      }
    }

    for (var i = 0; i < incomingMeals.length; i++) {
      if (failMidCommit && i == incomingMeals.length ~/ 2) {
        throw StateError('Simulated mid-transaction disk/constraint failure!');
      }
      final m = incomingMeals[i];
      final targetProfileId = idMap[m['profileId'] as String];
      if (targetProfileId == null) {
        throw BackupException('ORPHAN_ROW', 'Meal references missing profile ${m['profileId']}');
      }
      stagedMeals.add({...m, 'profileId': targetProfileId});
    }

    // Atomic commit (swap staged state into live store)
    profiles
      ..clear()
      ..addAll(stagedProfiles);
    meals
      ..clear()
      ..addAll(stagedMeals);
  }
}

Map<String, dynamic> buildSyntheticPayload({required int mealCount, required bool multiProfile}) {
  final profiles = [
    {'id': 'prof-a', 'displayName': 'Arjun Demo'},
    if (multiProfile) {'id': 'prof-b', 'displayName': 'Meera Demo'},
  ];
  final meals = List<Map<String, dynamic>>.generate(mealCount, (i) {
    final pid = multiProfile && i.isOdd ? 'prof-b' : 'prof-a';
    return {
      'id': 'm-$i',
      'profileId': pid,
      'date': '2026-12-${((i % 28) + 1).toString().padLeft(2, '0')}',
      'name': 'Synthetic Meal Entry #$i with realistic macro details',
      'calories': 320 + (i % 450),
      'proteinG': 18.5 + (i % 25),
    };
  });
  return {'profiles': profiles, 'meals': meals};
}

void main() async {
  print('=== ASCEND Step 11: Encrypted Backup & Restore Prototype (.ascendbak) ===');
  const passphrase = 'Correct-Horse-Staple-Ascend-2026!';
  const fastParams = Argon2Params(label: 'OWASP-min (19MiB, 2it)', memoryKiB: 19456, iterations: 2, parallelism: 1);

  // 1. Single-profile export + valid restore
  final singlePayload = buildSyntheticPayload(mealCount: 200, multiProfile: false);
  final singleArchive = await createBackup(
    payload: singlePayload,
    passphrase: passphrase,
    scope: 'single_profile',
    params: fastParams,
  );
  final restoredSingle = await restoreBackup(archive: singleArchive, passphrase: passphrase);
  print('1. Single-profile export/restore: archive=${singleArchive.length} B | restoredMeals=${(restoredSingle['meals'] as List).length}');

  // 2. Multi-profile export + valid restore
  final multiPayload = buildSyntheticPayload(mealCount: 400, multiProfile: true);
  final multiArchive = await createBackup(
    payload: multiPayload,
    passphrase: passphrase,
    scope: 'full',
    params: fastParams,
  );
  final restoredMulti = await restoreBackup(archive: multiArchive, passphrase: passphrase);
  print('2. Multi-profile export/restore: archive=${multiArchive.length} B | profiles=${(restoredMulti['profiles'] as List).length} | meals=${(restoredMulti['meals'] as List).length}');

  // 3. Wrong passphrase rejection
  String wrongPassResult = 'FAILED_TO_REJECT';
  try {
    await restoreBackup(archive: singleArchive, passphrase: 'wrong-passphrase-123');
  } on BackupException catch (e) {
    wrongPassResult = 'REJECTED (${e.code})';
  }
  print('3. Wrong passphrase: $wrongPassResult');

  // 4. 1-byte header tamper rejection (AAD verification)
  final tamperedHeader = Uint8List.fromList(singleArchive);
  tamperedHeader[20] ^= 0x01;
  String headerTamperResult = 'FAILED_TO_REJECT';
  try {
    await restoreBackup(archive: tamperedHeader, passphrase: passphrase);
  } on BackupException catch (e) {
    headerTamperResult = 'REJECTED (${e.code})';
  }
  print('4. 1-byte header tamper (AAD): $headerTamperResult');

  // 5. 1-byte ciphertext tamper rejection
  final tamperedBody = Uint8List.fromList(singleArchive);
  tamperedBody[tamperedBody.length - 25] ^= 0x01;
  String bodyTamperResult = 'FAILED_TO_REJECT';
  try {
    await restoreBackup(archive: tamperedBody, passphrase: passphrase);
  } on BackupException catch (e) {
    bodyTamperResult = 'REJECTED (${e.code})';
  }
  print('5. 1-byte ciphertext tamper: $bodyTamperResult');

  // 6. Incompatible future version rejection (before KDF work!)
  final futureArchive = await createBackup(
    payload: singlePayload,
    passphrase: passphrase,
    scope: 'single_profile',
    params: fastParams,
    containerVersion: 99,
  );
  final futureSw = Stopwatch()..start();
  String futureVerResult = 'FAILED_TO_REJECT';
  try {
    await restoreBackup(archive: futureArchive, passphrase: passphrase);
  } on BackupException catch (e) {
    futureVerResult = 'REJECTED (${e.code}) in ${futureSw.elapsedMilliseconds} ms';
  }
  print('6. Incompatible future container v99: $futureVerResult');

  // 7. Partial restore failure rollback & duplicate conflict handling
  final store = SimulatedStore();
  store.applyRestore(singlePayload, failMidCommit: false, remapDuplicates: false);
  final beforeCount = store.meals.length;
  var rollbackOk = false;
  try {
    store.applyRestore(multiPayload, failMidCommit: true, remapDuplicates: true);
  } on StateError {
    rollbackOk = (store.meals.length == beforeCount && store.profiles.length == 1);
  }
  print('7. Partial restore failure rollback: liveStoreIntact=$rollbackOk (meals=${store.meals.length}, profiles=${store.profiles.length})');

  var dupBlocked = false;
  try {
    store.applyRestore(singlePayload, failMidCommit: false, remapDuplicates: false);
  } on BackupException catch (e) {
    dupBlocked = e.code == 'DUPLICATE_PROFILE';
  }
  store.applyRestore(singlePayload, failMidCommit: false, remapDuplicates: true);
  print('8. Duplicate profile handling: blockedWithoutRemap=$dupBlocked | remappedProfiles=${store.profiles.keys.toList()}');

  // 9. Argon2id latency benchmark (Pure Dart VM, Windows host)
  print('--- ARGON2ID BENCHMARK (Dart VM, single run + note on mobile) ---');
  for (final params in const [
    Argon2Params(label: 'Light (16 MiB, 2 it)', memoryKiB: 16384, iterations: 2, parallelism: 1),
    Argon2Params(label: 'OWASP-min (19 MiB, 2 it)', memoryKiB: 19456, iterations: 2, parallelism: 1),
    Argon2Params(label: 'OWASP-strong (46 MiB, 1 it)', memoryKiB: 47104, iterations: 1, parallelism: 1),
  ]) {
    final sw = Stopwatch()..start();
    await _deriveKey(passphrase: passphrase, salt: _randomBytes(16), params: params);
    sw.stop();
    print('  ${params.label}: ${sw.elapsedMilliseconds} ms');
  }

  // 10. Payload encrypt/decrypt size & time benchmark (AES-256-GCM Pure Dart)
  print('--- AES-256-GCM PAYLOAD BENCHMARK (fixed OWASP-min KDF included separately) ---');
  for (final meals in const [500, 3000, 10000]) {
    final payload = buildSyntheticPayload(mealCount: meals, multiProfile: true);
    final rawJsonBytes = utf8.encode(jsonEncode(payload)).length;
    final kdfSw = Stopwatch()..start();
    final key = await _deriveKey(passphrase: passphrase, salt: _randomBytes(16), params: fastParams);
    kdfSw.stop();

    final cipher = AesGcm.with256bits();
    final encSw = Stopwatch()..start();
    final box = await cipher.encrypt(utf8.encode(jsonEncode(payload)), secretKey: key, nonce: _randomBytes(12));
    encSw.stop();

    final decSw = Stopwatch()..start();
    await cipher.decrypt(box, secretKey: key);
    decSw.stop();

    print(
      '  $meals meals (${(rawJsonBytes / 1024).toStringAsFixed(1)} KB JSON): KDF=${kdfSw.elapsedMilliseconds} ms | Encrypt=${encSw.elapsedMilliseconds} ms | Decrypt=${decSw.elapsedMilliseconds} ms',
    );
  }
  print('Prototype complete.');
}
