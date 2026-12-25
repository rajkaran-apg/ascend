import 'dart:math';
import 'dart:typed_data';

import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstraction over platform-backed secure secret storage (Android Keystore /
/// Apple Keychain) so key-lifecycle rules can be thoroughly unit tested.
abstract interface class SecureKeyStore {
  Future<String?> read(String key);
  Future<void> write(String key, String value);
  Future<void> delete(String key);
}

/// Production [SecureKeyStore] backed by `flutter_secure_storage`.
///
/// Security notes (verified in Step 11):
/// - `encryptedSharedPreferences` is deprecated/removed in v10/v11; the plugin
///   now uses native Keystore RSA-OAEP + AES-GCM ciphers directly.
/// - `resetOnError` MUST be `false` so a transient Android Keystore glitch
///   never silently wipes the database encryption key and locks out user data.
/// - On iOS, `KeychainAccessibility.first_unlock_this_device` keeps the key
///   bound to the current device and non-migrating across device backups.
class FlutterSecureKeyStore implements SecureKeyStore {
  FlutterSecureKeyStore({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(resetOnError: false),
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock_this_device,
            ),
          );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}

/// Manages lifecycle of ASCEND's 256-bit database encryption key (DEK).
///
/// Strict separation of duties:
/// - The DEK is a random 256-bit key stored strictly inside platform secure
///   storage — never hardcoded, never logged, and never derived from a short
///   user PIN.
/// - If an encrypted database file already exists on disk and the key is
///   missing, invalid, or unreadable, [resolveOrCreateKey] fails closed and
///   never generates a replacement key that would overwrite user data.
class DatabaseKeyManager {
  DatabaseKeyManager(this._keyStore);

  /// Logical Keystore/Keychain entry name for the primary database DEK.
  static const String defaultKeyAlias = 'ascend.db.dek.v1';

  static final RegExp _hexKeyPattern = RegExp(r'^[0-9a-f]{64}$');

  final SecureKeyStore _keyStore;

  /// Generates a fresh 256-bit CSPRNG key encoded as 64 lowercase hex chars.
  static String generateHexKey() {
    final rng = Random.secure();
    final bytes = Uint8List.fromList(
      List<int>.generate(32, (_) => rng.nextInt(256)),
    );
    return bytes.map((int b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Validates that [candidate] is a 64-character lowercase hex string.
  static bool isValidHexKey(String? candidate) =>
      candidate != null && _hexKeyPattern.hasMatch(candidate);

  /// Returns the existing DEK or creates a new one when initializing a brand
  /// new database.
  ///
  /// Handles the iOS Keychain reinstall edge case: when [databaseFileExists]
  /// is `false` and a stale key remains in Keychain, the orphaned key is
  /// safely deleted and replaced with a new key.
  Future<String> resolveOrCreateKey({
    required bool databaseFileExists,
    String alias = defaultKeyAlias,
  }) async {
    final String? existing;
    try {
      existing = await _keyStore.read(alias);
    } on Object catch (e) {
      throw DatabaseFailure(
        DatabaseFailureCode.keyStoreUnavailable,
        'Unable to read database key from secure storage.',
        causeType: e.runtimeType.toString(),
      );
    }

    if (databaseFileExists) {
      if (existing == null || existing.isEmpty) {
        throw const DatabaseFailure(
          DatabaseFailureCode.missingKey,
          'Encrypted database exists, but its encryption key is missing. '
          'Refusing to overwrite existing data.',
        );
      }
      if (!isValidHexKey(existing)) {
        throw const DatabaseFailure(
          DatabaseFailureCode.invalidKey,
          'Stored database encryption key is corrupted or malformed. '
          'Refusing to overwrite existing data.',
        );
      }
      return existing;
    }

    // No database file exists yet: clear any orphaned key (e.g. iOS reinstall)
    // before writing and verifying a fresh 256-bit DEK.
    if (existing != null) {
      try {
        await _keyStore.delete(alias);
      } on Object catch (e) {
        throw DatabaseFailure(
          DatabaseFailureCode.keyStoreUnavailable,
          'Unable to replace orphaned key in secure storage.',
          causeType: e.runtimeType.toString(),
        );
      }
    }

    final freshKey = generateHexKey();
    try {
      await _keyStore.write(alias, freshKey);
      final readBack = await _keyStore.read(alias);
      if (readBack != freshKey) {
        throw const DatabaseFailure(
          DatabaseFailureCode.keyStoreUnavailable,
          'Secure storage key verification failed after write.',
        );
      }
    } on DatabaseFailure {
      rethrow;
    } on Object catch (e) {
      throw DatabaseFailure(
        DatabaseFailureCode.keyStoreUnavailable,
        'Unable to store new database encryption key in secure storage.',
        causeType: e.runtimeType.toString(),
      );
    }

    return freshKey;
  }

  /// Removes the stored DEK. Call only during an explicit full workspace reset
  /// after closing and deleting the database file.
  Future<void> deleteKey({String alias = defaultKeyAlias}) async {
    try {
      await _keyStore.delete(alias);
    } on Object catch (e) {
      throw DatabaseFailure(
        DatabaseFailureCode.keyStoreUnavailable,
        'Unable to delete database key from secure storage.',
        causeType: e.runtimeType.toString(),
      );
    }
  }
}
