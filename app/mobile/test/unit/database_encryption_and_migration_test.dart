import 'dart:convert';
import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/app_tables.dart';
import 'package:ascend_app/core/database/database_migrations.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';
import 'package:ascend_app/shared/repositories/wellbeing_foundation_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

bool _bytesContainUtf8(File file, String marker) {
  if (!file.existsSync()) return false;
  final bytes = file.readAsBytesSync();
  final needle = utf8.encode(marker);
  for (var i = 0; i <= bytes.length - needle.length; i++) {
    var matched = true;
    for (var j = 0; j < needle.length; j++) {
      if (bytes[i + j] != needle[j]) {
        matched = false;
        break;
      }
    }
    if (matched) return true;
  }
  return false;
}

void main() {
  late Directory tempDir;

  setUp(() {
    tempDir = Directory.systemTemp.createTempSync('ascend_db_enc_test_');
  });

  tearDown(() {
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('encrypts DB at rest, verifies health, reopens, and rejects wrong key', () async {
    final dbFile = File(p.join(tempDir.path, 'ascend.db'));
    final key = DatabaseKeyManager.generateHexKey();
    final wrongKey = DatabaseKeyManager.generateHexKey();
    const secretReflection = 'ASCEND_PRIVATE_JOURNAL_MARKER_73915';

    final db = await AppDatabase.openEncrypted(
      file: dbFile,
      hexKey: key,
      useBackgroundIsolate: false,
    );
    var closed = false;
    addTearDown(() async {
      if (!closed) await db.close();
    });
    final health = await db.checkHealth();
    expect(health.schemaVersion, equals(kAscendSchemaVersion));
    expect(health.mcVersion, isNotEmpty);
    expect(health.cipher, isNotEmpty);
    expect(health.fts5Available, isTrue);
    expect(health.foreignKeyViolations, equals(0));
    expect(health.isHealthy, isTrue);

    final profiles = ProfileRepository(db);
    final wellbeing = WellbeingFoundationRepository(db);
    final prof = await profiles.createProfile(displayName: 'Test Arjun');
    await wellbeing.addReflection(
      profileId: prof.id,
      localDateKey: '2026-12-25',
      answerText: secretReflection,
    );
    await db.customStatement('PRAGMA wal_checkpoint(TRUNCATE);');
    await db.close();
    closed = true;

    // Verify raw file header is NOT plaintext SQLite and secret text is absent.
    final header = utf8.decode(
      dbFile.readAsBytesSync().take(16).toList(),
      allowMalformed: true,
    );
    expect(header.startsWith('SQLite format 3'), isFalse);
    expect(_bytesContainUtf8(dbFile, secretReflection), isFalse);
    expect(
      _bytesContainUtf8(File('${dbFile.path}-wal'), secretReflection),
      isFalse,
    );

    // Wrong key MUST fail closed.
    await expectLater(
      AppDatabase.openEncrypted(
        file: dbFile,
        hexKey: wrongKey,
        useBackgroundIsolate: false,
      ),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.wrongKeyOrCorrupt,
        ),
      ),
    );

    // Malformed key MUST fail closed immediately.
    await expectLater(
      AppDatabase.openEncrypted(
        file: dbFile,
        hexKey: 'not-a-hex-key',
        useBackgroundIsolate: false,
      ),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.invalidKey,
        ),
      ),
    );

    // Reopening with the correct key restores encrypted data cleanly.
    final reopened = await AppDatabase.openEncrypted(
      file: dbFile,
      hexKey: key,
      useBackgroundIsolate: false,
    );
    final notes = await WellbeingFoundationRepository(reopened)
        .listReflectionsForDate(profileId: prof.id, localDateKey: '2026-12-25');
    expect(notes.single.answerText, equals(secretReflection));
    await reopened.close();
  });

  test('rejects corrupted database file cleanly', () async {
    final corruptFile = File(p.join(tempDir.path, 'corrupt.db'))
      ..writeAsBytesSync(List<int>.filled(4096, 0xAB));
    final key = DatabaseKeyManager.generateHexKey();

    await expectLater(
      AppDatabase.openEncrypted(
        file: corruptFile,
        hexKey: key,
        useBackgroundIsolate: false,
      ),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.wrongKeyOrCorrupt,
        ),
      ),
    );
  });

  test('forward migration preserves data and rolls back on failure', () {
    final dbFile = File(p.join(tempDir.path, 'mig.db'));
    final key = DatabaseKeyManager.generateHexKey();
    final db = raw_sqlite.sqlite3.open(dbFile.path);
    addTearDown(db.close);

    db.execute("PRAGMA key = \"x'$key'\";");
    db.execute('PRAGMA foreign_keys = ON;');
    db.execute('''
      CREATE TABLE profiles (id TEXT PRIMARY KEY NOT NULL, name TEXT NOT NULL);
      INSERT INTO profiles (id, name) VALUES ('p1', 'Meera');
      PRAGMA user_version = 1;
    ''');

    final failingRunner = DatabaseMigrationRunner(
      steps: <int, SchemaMigrationStep>{
        1: (raw_sqlite.Database d) {
          d.execute('ALTER TABLE profiles ADD COLUMN bio TEXT;');
          throw StateError('Simulated failure mid-migration');
        },
      },
    );

    expect(
      () => failingRunner.migrate(db: db, fromVersion: 1, toVersion: 2),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.migrationFailed,
        ),
      ),
    );
    expect(db.select('PRAGMA user_version;').first.columnAt(0), equals(1));
    expect(
      db.select('SELECT name FROM profiles WHERE id = ?;', <Object?>[
        'p1',
      ]).single['name'],
      equals('Meera'),
    );

    final passingRunner = DatabaseMigrationRunner(
      steps: <int, SchemaMigrationStep>{
        1: (raw_sqlite.Database d) {
          d.execute('ALTER TABLE profiles ADD COLUMN bio TEXT;');
        },
      },
    );
    passingRunner.migrate(db: db, fromVersion: 1, toVersion: 2);
    expect(db.select('PRAGMA user_version;').first.columnAt(0), equals(2));
    expect(
      db.select('SELECT name FROM profiles WHERE id = ?;', <Object?>[
        'p1',
      ]).single['name'],
      equals('Meera'),
    );

    // Downgrade must be rejected.
    expect(
      () => passingRunner.migrate(db: db, fromVersion: 2, toVersion: 1),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.migrationFailed,
        ),
      ),
    );
  });
}
