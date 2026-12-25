import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:flutter_test/flutter_test.dart';

class _InMemoryKeyStore implements SecureKeyStore {
  final Map<String, String> values = <String, String>{};
  bool throwOnRead = false;
  bool throwOnWrite = false;
  bool corruptReadBack = false;

  @override
  Future<String?> read(String key) async {
    if (throwOnRead) throw StateError('Keystore locked');
    if (corruptReadBack) return 'deadbeef';
    return values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    if (throwOnWrite) throw StateError('Write denied');
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

void main() {
  group('DatabaseKeyManager', () {
    test('generates valid 256-bit lowercase hex keys', () {
      final keyA = DatabaseKeyManager.generateHexKey();
      final keyB = DatabaseKeyManager.generateHexKey();

      expect(DatabaseKeyManager.isValidHexKey(keyA), isTrue);
      expect(DatabaseKeyManager.isValidHexKey(keyB), isTrue);
      expect(keyA, isNot(equals(keyB)));
      expect(DatabaseKeyManager.isValidHexKey('short'), isFalse);
      expect(DatabaseKeyManager.isValidHexKey('G' * 64), isFalse);
    });

    test('creates, persists, and verifies a key for a new database', () async {
      final store = _InMemoryKeyStore();
      final manager = DatabaseKeyManager(store);

      final key = await manager.resolveOrCreateKey(databaseFileExists: false);
      expect(DatabaseKeyManager.isValidHexKey(key), isTrue);
      expect(store.values[DatabaseKeyManager.defaultKeyAlias], equals(key));

      // Subsequent reopen with existing DB returns identical key.
      final reopened = await manager.resolveOrCreateKey(
        databaseFileExists: true,
      );
      expect(reopened, equals(key));
    });

    test(
      'rotates orphaned key when database file is missing (iOS reinstall)',
      () async {
        final store = _InMemoryKeyStore();
        const stale =
            '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
        store.values[DatabaseKeyManager.defaultKeyAlias] = stale;
        final manager = DatabaseKeyManager(store);

        final fresh = await manager.resolveOrCreateKey(
          databaseFileExists: false,
        );
        expect(fresh, isNot(equals(stale)));
        expect(DatabaseKeyManager.isValidHexKey(fresh), isTrue);
      },
    );

    test('fails closed when DB exists but key is missing', () async {
      final store = _InMemoryKeyStore();
      final manager = DatabaseKeyManager(store);

      expect(
        () => manager.resolveOrCreateKey(databaseFileExists: true),
        throwsA(
          isA<DatabaseFailure>().having(
            (DatabaseFailure f) => f.code,
            'code',
            DatabaseFailureCode.missingKey,
          ),
        ),
      );
      expect(store.values, isEmpty);
    });

    test('fails closed when DB exists but stored key is malformed', () async {
      final store = _InMemoryKeyStore();
      store.values[DatabaseKeyManager.defaultKeyAlias] = 'corrupted-key';
      final manager = DatabaseKeyManager(store);

      expect(
        () => manager.resolveOrCreateKey(databaseFileExists: true),
        throwsA(
          isA<DatabaseFailure>().having(
            (DatabaseFailure f) => f.code,
            'code',
            DatabaseFailureCode.invalidKey,
          ),
        ),
      );
    });

    test('fails closed when keystore read throws', () async {
      final store = _InMemoryKeyStore()..throwOnRead = true;
      final manager = DatabaseKeyManager(store);

      expect(
        () => manager.resolveOrCreateKey(databaseFileExists: true),
        throwsA(
          isA<DatabaseFailure>().having(
            (DatabaseFailure f) => f.code,
            'code',
            DatabaseFailureCode.keyStoreUnavailable,
          ),
        ),
      );
    });

    test('fails closed when post-write read-back verification fails', () async {
      final store = _InMemoryKeyStore()..corruptReadBack = true;
      final manager = DatabaseKeyManager(store);

      expect(
        () => manager.resolveOrCreateKey(databaseFileExists: false),
        throwsA(
          isA<DatabaseFailure>().having(
            (DatabaseFailure f) => f.code,
            'code',
            DatabaseFailureCode.keyStoreUnavailable,
          ),
        ),
      );
    });
  });
}
