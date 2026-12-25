import 'dart:convert';
import 'dart:isolate';
import 'dart:math';

import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:cryptography/cryptography.dart';

/// Pure top-level worker invoked inside [Isolate.run] so memory-hard
/// `Argon2id` derivation never blocks the Flutter main UI isolate.
Future<List<int>> _runArgon2idInIsolate(
  String pin,
  List<int> salt,
  int memoryKiB,
  int iterations,
  int parallelism,
  int hashLength,
) {
  return Isolate.run(() async {
    final kdf = Argon2id(
      memory: memoryKiB,
      iterations: iterations,
      parallelism: parallelism,
      hashLength: hashLength,
    );
    final key = await kdf.deriveKeyFromPassword(password: pin, nonce: salt);
    return key.extractBytes();
  });
}

/// Memory-hard `Argon2id` parameters used to verify optional profile PINs.
class PinKdfParams {
  const PinKdfParams({
    this.memoryKiB = 19456, // 19 MiB (OWASP RFC 9106 minimum baseline)
    this.iterations = 2,
    this.parallelism = 1,
    this.hashLength = 32,
  });

  /// Fast parameters strictly for automated unit tests.
  const PinKdfParams.forTest()
    : memoryKiB = 1024,
      iterations = 1,
      parallelism = 1,
      hashLength = 32;

  final int memoryKiB;
  final int iterations;
  final int parallelism;
  final int hashLength;
}

/// Manages optional per-profile PIN verification material securely inside
/// [SecureKeyStore] (Android Keystore / Apple Keychain).
///
/// Security model & honest limitations:
/// - **Never stores plaintext PINs** in SQLite, preferences, or logs.
/// - Uses random 16-byte salt + RFC 9106 **`Argon2id`** + constant-time byte
///   comparison.
/// - Tracks persistent failed-attempt counts and progressive cooldown delays
///   (`15s -> 30s -> 60s -> 300s`).
/// - **No universal bypass or hidden recovery PIN exists.**
/// - **Honest limitation:** Short 4–6 digit PINs have small search spaces
///   (`10^4`–`10^6`). This PIN serves strictly as a **local privacy lock gate**
///   on shared devices — it does NOT independently encrypt each profile's DB
///   tables (the whole `ascend.db` shares the 256-bit Keystore/Keychain DEK).
class ProfilePinService {
  ProfilePinService(
    this._keyStore, {
    this.kdfParams = const PinKdfParams(),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  static const String _keyPrefix = 'ascend.profile.pin.v1.';

  final SecureKeyStore _keyStore;
  final PinKdfParams kdfParams;
  final DateTime Function() _clock;

  String _storageKey(String profileId) => '$_keyPrefix$profileId';

  static int cooldownSecondsForAttempts(int failedAttempts) {
    if (failedAttempts <= 3) return 0;
    if (failedAttempts == 4) return 15;
    if (failedAttempts == 5) return 30;
    if (failedAttempts == 6) return 60;
    return 300;
  }

  /// Stores a freshly salted `Argon2id` hash for [profileId].
  Future<void> setPin({
    required String profileId,
    required String pin,
    required String confirmPin,
  }) async {
    final err = ProfileValidators.validatePin(pin);
    if (err != null) {
      throw ProfileFailure(ProfileFailureCode.invalidPinFormat, err);
    }
    if (pin != confirmPin) {
      throw const ProfileFailure(
        ProfileFailureCode.pinMismatch,
        'PIN entries do not match.',
      );
    }

    final rng = Random.secure();
    final salt = List<int>.generate(16, (_) => rng.nextInt(256));
    final derived = await _derive(pin, salt, kdfParams);

    final record = <String, Object?>{
      'v': 1,
      'kdf': 'argon2id',
      'm': kdfParams.memoryKiB,
      't': kdfParams.iterations,
      'p': kdfParams.parallelism,
      'salt': base64Encode(salt),
      'hash': base64Encode(derived),
      'fails': 0,
      'lockedUntilMs': 0,
    };

    try {
      await _keyStore.write(_storageKey(profileId), jsonEncode(record));
    } on Object {
      throw const ProfileFailure(
        ProfileFailureCode.storageError,
        'Unable to save PIN security data on this device.',
      );
    }
  }

  /// Verifies [candidatePin] against stored `Argon2id` material, enforcing
  /// persistent rate-limiting cooldowns on repeated failures.
  Future<PinVerificationResult> verifyPin({
    required String profileId,
    required String candidatePin,
  }) async {
    final record = await _readRecord(profileId);
    if (record == null) {
      return const PinVerificationResult.unavailable(
        ProfileFailureCode.pinNotConfigured,
      );
    }

    final parsed = _parseRecord(record);
    if (parsed == null) {
      return const PinVerificationResult.unavailable(
        ProfileFailureCode.securityMaterialCorrupt,
      );
    }

    final nowMs = _clock().toUtc().millisecondsSinceEpoch;
    if (parsed.lockedUntilMs > nowMs) {
      final remainingSec = ((parsed.lockedUntilMs - nowMs) / 1000).ceil();
      return PinVerificationResult.lockedOut(
        failedAttempts: parsed.failedAttempts,
        retryAfterSeconds: remainingSec,
      );
    }

    final candidateHash = await _derive(
      candidatePin,
      parsed.salt,
      parsed.params,
    );
    final matched = _constantTimeEquals(candidateHash, parsed.expectedHash);

    if (matched) {
      // Reset failure counters on successful verification.
      final updated = Map<String, Object?>.from(record)
        ..['fails'] = 0
        ..['lockedUntilMs'] = 0;
      await _keyStore.write(_storageKey(profileId), jsonEncode(updated));
      return const PinVerificationResult.verified();
    }

    final nextFails = parsed.failedAttempts + 1;
    final cooldownSec = cooldownSecondsForAttempts(nextFails);
    final lockedUntilMs = cooldownSec > 0 ? nowMs + cooldownSec * 1000 : 0;
    final updated = Map<String, Object?>.from(record)
      ..['fails'] = nextFails
      ..['lockedUntilMs'] = lockedUntilMs;
    await _keyStore.write(_storageKey(profileId), jsonEncode(updated));

    return PinVerificationResult.incorrect(
      failedAttempts: nextFails,
      retryAfterSeconds: cooldownSec,
    );
  }

  /// Changes a profile's PIN only after verifying the current PIN.
  Future<void> changePin({
    required String profileId,
    required String currentPin,
    required String newPin,
    required String confirmNewPin,
  }) async {
    final check = await verifyPin(
      profileId: profileId,
      candidatePin: currentPin,
    );
    if (!check.success) {
      throw ProfileFailure(
        check.failureCode ?? ProfileFailureCode.pinIncorrect,
        check.retryAfterSeconds > 0
            ? 'Too many attempts. Wait ${check.retryAfterSeconds}s and try again.'
            : 'Current PIN is incorrect.',
        retryAfterSeconds: check.retryAfterSeconds,
      );
    }
    await setPin(profileId: profileId, pin: newPin, confirmPin: confirmNewPin);
  }

  /// Removes a profile's PIN only after verifying the current PIN.
  Future<void> removePin({
    required String profileId,
    required String currentPin,
  }) async {
    final check = await verifyPin(
      profileId: profileId,
      candidatePin: currentPin,
    );
    if (!check.success) {
      throw ProfileFailure(
        check.failureCode ?? ProfileFailureCode.pinIncorrect,
        check.retryAfterSeconds > 0
            ? 'Too many attempts. Wait ${check.retryAfterSeconds}s and try again.'
            : 'Current PIN is incorrect.',
        retryAfterSeconds: check.retryAfterSeconds,
      );
    }
    await clearPinMaterial(profileId);
  }

  /// Deletes stored PIN verification material. Call strictly after
  /// authentication in [removePin] or during explicit profile deletion.
  Future<void> clearPinMaterial(String profileId) async {
    try {
      await _keyStore.delete(_storageKey(profileId));
    } on Object {
      // Best-effort cleanup on deletion; callers log code only if needed.
    }
  }

  Future<bool> hasPin(String profileId) async {
    final rec = await _readRecord(profileId);
    return rec != null && _parseRecord(rec) != null;
  }

  Future<int> remainingCooldownSeconds(String profileId) async {
    final rec = await _readRecord(profileId);
    if (rec == null) return 0;
    final parsed = _parseRecord(rec);
    if (parsed == null) return 0;
    final nowMs = _clock().toUtc().millisecondsSinceEpoch;
    if (parsed.lockedUntilMs <= nowMs) return 0;
    return ((parsed.lockedUntilMs - nowMs) / 1000).ceil();
  }

  Future<Map<String, Object?>?> _readRecord(String profileId) async {
    final String? raw;
    try {
      raw = await _keyStore.read(_storageKey(profileId));
    } on Object {
      throw const ProfileFailure(
        ProfileFailureCode.storageError,
        'Unable to read PIN security data from secure storage.',
      );
    }
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, Object?>) return decoded;
      return <String, Object?>{'__corrupt__': true};
    } on Object {
      return <String, Object?>{'__corrupt__': true};
    }
  }

  _ParsedPinRecord? _parseRecord(Map<String, Object?> json) {
    if (json['__corrupt__'] == true) return null;
    final kdf = json['kdf'];
    final m = json['m'];
    final t = json['t'];
    final p = json['p'];
    final saltB64 = json['salt'];
    final hashB64 = json['hash'];
    final fails = json['fails'];
    final lockedUntilMs = json['lockedUntilMs'];
    if (kdf != 'argon2id' ||
        m is! int ||
        t is! int ||
        p is! int ||
        saltB64 is! String ||
        hashB64 is! String ||
        fails is! int ||
        lockedUntilMs is! int) {
      return null;
    }
    try {
      final salt = base64Decode(saltB64);
      final hash = base64Decode(hashB64);
      if (salt.isEmpty || hash.isEmpty) return null;
      return _ParsedPinRecord(
        params: PinKdfParams(
          memoryKiB: m,
          iterations: t,
          parallelism: p,
          hashLength: hash.length,
        ),
        salt: salt,
        expectedHash: hash,
        failedAttempts: fails,
        lockedUntilMs: lockedUntilMs,
      );
    } on Object {
      return null;
    }
  }

  Future<List<int>> _derive(
    String pin,
    List<int> salt,
    PinKdfParams params,
  ) async {
    final saltCopy = List<int>.from(salt, growable: false);
    final memoryKiB = params.memoryKiB;
    final iterations = params.iterations;
    final parallelism = params.parallelism;
    final hashLength = params.hashLength;
    try {
      return await _runArgon2idInIsolate(
        pin,
        saltCopy,
        memoryKiB,
        iterations,
        parallelism,
        hashLength,
      );
    } on Object {
      throw const ProfileFailure(
        ProfileFailureCode.storageError,
        'Unable to process PIN securely on this device.',
      );
    }
  }

  bool _constantTimeEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a[i] ^ b[i];
    }
    return diff == 0;
  }
}

class _ParsedPinRecord {
  const _ParsedPinRecord({
    required this.params,
    required this.salt,
    required this.expectedHash,
    required this.failedAttempts,
    required this.lockedUntilMs,
  });

  final PinKdfParams params;
  final List<int> salt;
  final List<int> expectedHash;
  final int failedAttempts;
  final int lockedUntilMs;
}
