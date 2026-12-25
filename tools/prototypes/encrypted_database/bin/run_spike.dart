import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

/// Generates a 256-bit cryptographically random key encoded as 64 lowercase hex chars.
String generate256BitHexKey() {
  final rng = Random.secure();
  final bytes = Uint8List.fromList(List<int>.generate(32, (_) => rng.nextInt(256)));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}

/// Opens a raw sqlite3 connection configured with sqlite3mc PRAGMA key + foreign keys.
raw_sqlite.Database openEncryptedRawDb(File file, String hexKey, {String journalMode = 'WAL'}) {
  final db = raw_sqlite.sqlite3.open(file.path);
  // Apply sqlite3mc key pragma FIRST before reading schema/pages.
  // Hex key syntax avoids SQL quoting hazards; never pass raw user input here.
  db.execute("PRAGMA key = \"x'$hexKey'\";");
  db.execute('PRAGMA foreign_keys = ON;');
  db.execute('PRAGMA journal_mode = $journalMode;');
  return db;
}

/// Opens a Drift NativeDatabase wrapped around an encrypted sqlite3mc connection.
QueryExecutor openEncryptedDriftExecutor(File file, String hexKey) {
  return NativeDatabase(
    file,
    setup: (db) {
      db.execute("PRAGMA key = \"x'$hexKey'\";");
      db.execute('PRAGMA foreign_keys = ON;');
      db.execute('PRAGMA journal_mode = WAL;');
    },
  );
}

void initSchemaV1(raw_sqlite.Database db) {
  db.execute('''
    CREATE TABLE IF NOT EXISTS profiles (
      id TEXT PRIMARY KEY NOT NULL,
      display_name TEXT NOT NULL,
      created_at INTEGER NOT NULL
    );
  ''');
  db.execute('''
    CREATE TABLE IF NOT EXISTS meal_logs (
      id TEXT PRIMARY KEY NOT NULL,
      profile_id TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
      local_date_key TEXT NOT NULL,
      meal_name TEXT NOT NULL,
      calories INTEGER CHECK (calories IS NULL OR calories >= 0),
      protein_g REAL CHECK (protein_g IS NULL OR protein_g >= 0),
      notes TEXT,
      created_at INTEGER NOT NULL
    );
  ''');
  db.execute(
    'CREATE INDEX IF NOT EXISTS idx_meal_logs_profile_date ON meal_logs(profile_id, local_date_key);',
  );
  db.execute('PRAGMA user_version = 1;');
}

void migrateV1ToV2(raw_sqlite.Database db) {
  final currentVersion = db.select('PRAGMA user_version;').first.columnAt(0) as int;
  if (currentVersion >= 2) return;

  db.execute('BEGIN TRANSACTION;');
  try {
    db.execute('ALTER TABLE meal_logs ADD COLUMN is_planned INTEGER NOT NULL DEFAULT 0 CHECK (is_planned IN (0, 1));');
    db.execute('''
      CREATE TABLE IF NOT EXISTS hydration_logs (
        id TEXT PRIMARY KEY NOT NULL,
        profile_id TEXT NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
        local_date_key TEXT NOT NULL,
        volume_ml INTEGER NOT NULL CHECK (volume_ml > 0),
        created_at INTEGER NOT NULL
      );
    ''');
    db.execute(
      'CREATE INDEX IF NOT EXISTS idx_hydration_profile_date ON hydration_logs(profile_id, local_date_key);',
    );
    db.execute('PRAGMA user_version = 2;');
    db.execute('COMMIT;');
  } catch (_) {
    db.execute('ROLLBACK;');
    rethrow;
  }
}

bool fileContainsPlaintextMarker(File file, String marker) {
  if (!file.existsSync()) return false;
  final bytes = file.readAsBytesSync();
  final needle = utf8.encode(marker);
  if (needle.isEmpty || bytes.length < needle.length) return false;
  for (var i = 0; i <= bytes.length - needle.length; i++) {
    var match = true;
    for (var j = 0; j < needle.length; j++) {
      if (bytes[i + j] != needle[j]) {
        match = false;
        break;
      }
    }
    if (match) return true;
  }
  return false;
}

void main() async {
  final tmpDir = Directory(p.join(Directory.current.path, '.proto_tmp'));
  if (tmpDir.existsSync()) {
    tmpDir.deleteSync(recursive: true);
  }
  tmpDir.createSync(recursive: true);

  final dbFile = File(p.join(tmpDir.path, 'ascend_proto.db'));
  final key = generate256BitHexKey();
  final wrongKey = generate256BitHexKey();
  const secretMarker = 'ASCEND_SECRET_PANEER_TIKKA_98765';

  print('=== ASCEND Step 11: Encrypted Database Prototype (sqlite3mc + Drift) ===');
  print('DB path: ${dbFile.path}');

  // 1. Check runtime library version & sqlite3mc cipher pragma + FTS5
  var db = openEncryptedRawDb(dbFile, key);
  final sqliteVersion = db.select('SELECT sqlite_version();').first.columnAt(0);
  print('SQLite version: $sqliteVersion');

  String cipherInfo = 'NOT_AVAILABLE';
  try {
    final rows = db.select('PRAGMA cipher;');
    cipherInfo = rows.isNotEmpty ? rows.first.columnAt(0).toString() : 'EMPTY';
  } catch (e) {
    cipherInfo = 'ERROR: $e';
  }
  print('PRAGMA cipher: $cipherInfo');

  String mcVersion = 'NOT_AVAILABLE';
  try {
    final rows = db.select('SELECT sqlite3mc_version();');
    mcVersion = rows.isNotEmpty ? rows.first.columnAt(0).toString() : 'EMPTY';
  } catch (e) {
    mcVersion = 'ERROR: $e';
  }
  print('sqlite3mc_version(): $mcVersion');

  bool fts5Available = false;
  try {
    db.execute('CREATE VIRTUAL TABLE _fts_check USING fts5(title);');
    db.execute("INSERT INTO _fts_check(title) VALUES ('masala oats bowl');");
    final hits = db.select("SELECT title FROM _fts_check WHERE _fts_check MATCH 'oats';");
    fts5Available = hits.length == 1;
    db.execute('DROP TABLE _fts_check;');
  } catch (e) {
    print('FTS5 error: $e');
  }
  print('FTS5 available: $fts5Available');

  // 2. Create v1 schema & insert 2 isolated profiles
  initSchemaV1(db);
  db.execute(
    'INSERT INTO profiles (id, display_name, created_at) VALUES (?, ?, ?), (?, ?, ?);',
    ['prof-a', 'Arjun Demo', 1700000000, 'prof-b', 'Meera Demo', 1700000001],
  );
  db.execute(
    'INSERT INTO meal_logs (id, profile_id, local_date_key, meal_name, calories, protein_g, notes, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?);',
    ['m-a1', 'prof-a', '2026-12-25', secretMarker, 420, 32.5, 'Private reflection note ALPHA', 1700000100],
  );
  db.execute(
    'INSERT INTO meal_logs (id, profile_id, local_date_key, meal_name, calories, protein_g, notes, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?);',
    ['m-b1', 'prof-b', '2026-12-25', 'Oats and Banana', 310, 11.0, 'Profile B note BETA', 1700000200],
  );
  // Checkpoint WAL so encrypted pages are flushed into main DB file
  db.execute('PRAGMA wal_checkpoint(TRUNCATE);');
  db.dispose();

  // 3. Verify raw DB file bytes do NOT contain plaintext secretMarker
  final hasPlaintextMain = fileContainsPlaintextMarker(dbFile, secretMarker);
  final hasPlaintextNote = fileContainsPlaintextMarker(dbFile, 'Private reflection note ALPHA');
  final walFile = File('${dbFile.path}-wal');
  final hasPlaintextWal = fileContainsPlaintextMarker(walFile, secretMarker);
  print('Plaintext marker in .db: $hasPlaintextMain | note: $hasPlaintextNote | .db-wal: $hasPlaintextWal');

  // 4. Verify SQLite header magic ("SQLite format 3\0") is NOT present on disk
  final headerBytes = dbFile.readAsBytesSync().take(16).toList();
  final headerText = utf8.decode(headerBytes, allowMalformed: true);
  print('Raw DB first 16 bytes look like plaintext SQLite header: ${headerText.startsWith('SQLite format 3')}');

  // 5. Verify wrong key fails closed
  bool wrongKeyRejected = false;
  String wrongKeyError = '';
  try {
    final badDb = openEncryptedRawDb(dbFile, wrongKey);
    badDb.select('SELECT count(*) FROM meal_logs;');
    badDb.dispose();
  } catch (e) {
    wrongKeyRejected = true;
    wrongKeyError = e.toString().split('\n').first;
  }
  print('Wrong key rejected: $wrongKeyRejected ($wrongKeyError)');

  // 6. Verify no-key (plain open) fails closed
  bool noKeyRejected = false;
  try {
    final plainDb = raw_sqlite.sqlite3.open(dbFile.path);
    plainDb.select('SELECT count(*) FROM meal_logs;');
    plainDb.dispose();
  } catch (_) {
    noKeyRejected = true;
  }
  print('No-key plain open rejected: $noKeyRejected');

  // 7. Reopen with valid key & migrate v1 -> v2
  db = openEncryptedRawDb(dbFile, key);
  migrateV1ToV2(db);
  final newVer = db.select('PRAGMA user_version;').first.columnAt(0);
  final preserved = db.select('SELECT count(*) FROM meal_logs;').first.columnAt(0);
  print('Migrated v1 -> v2: user_version=$newVer | preserved rows=$preserved');

  // 8. Profile isolation checks
  final crossProfileLookup = db.select(
    'SELECT id FROM meal_logs WHERE profile_id = ? AND id = ?;',
    ['prof-b', 'm-a1'],
  );
  print('Cross-profile forged lookup (prof-b asking for m-a1): rows=${crossProfileLookup.length} (expect 0)');

  // 9. Drift executor compatibility check against the same encrypted DB
  final driftExec = openEncryptedDriftExecutor(dbFile, key);
  db.dispose();
  final driftQueryExec = driftExec;
  await driftQueryExec.ensureOpen(_NoOpUser());
  final driftRows = await driftQueryExec.runSelect('SELECT id, meal_name FROM meal_logs WHERE profile_id = ?;', ['prof-a']);
  print('Drift NativeDatabase read encrypted row count for prof-a: ${driftRows.length}');
  await driftQueryExec.close();

  // 10. Cascade delete isolation check
  db = openEncryptedRawDb(dbFile, key);
  db.execute('DELETE FROM profiles WHERE id = ?;', ['prof-a']);
  final profARemaining = db.select('SELECT count(*) FROM meal_logs WHERE profile_id = ?;', ['prof-a']).first.columnAt(0);
  final profBRemaining = db.select('SELECT count(*) FROM meal_logs WHERE profile_id = ?;', ['prof-b']).first.columnAt(0);
  print('After deleting prof-a: prof-a meals=$profARemaining (expect 0) | prof-b meals=$profBRemaining (expect 1)');

  // 11. Synthetic performance benchmark (10,000 meal logs + 10,000 hydration logs)
  final insertSw = Stopwatch()..start();
  final stmtMeal = db.prepare(
    'INSERT INTO meal_logs (id, profile_id, local_date_key, meal_name, calories, protein_g, notes, created_at, is_planned) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?);',
  );
  final stmtHyd = db.prepare(
    'INSERT INTO hydration_logs (id, profile_id, local_date_key, volume_ml, created_at) VALUES (?, ?, ?, ?, ?);',
  );
  db.execute('BEGIN TRANSACTION;');
  for (var i = 0; i < 10000; i++) {
    final day = ((i % 365) + 1).toString().padLeft(3, '0');
    final dateKey = '2026-${((i % 12) + 1).toString().padLeft(2, '0')}-${((i % 28) + 1).toString().padLeft(2, '0')}';
    stmtMeal.execute(['bm-$i', 'prof-b', dateKey, 'Synthetic Meal $day', 350 + (i % 400), 15.0 + (i % 35), null, 1700000000 + i, i % 3 == 0 ? 1 : 0]);
    stmtHyd.execute(['bh-$i', 'prof-b', dateKey, 250 + (i % 3) * 50, 1700000000 + i]);
  }
  db.execute('COMMIT;');
  stmtMeal.dispose();
  stmtHyd.dispose();
  insertSw.stop();

  db.execute('PRAGMA wal_checkpoint(TRUNCATE);');
  final sizeBytes = dbFile.lengthSync();

  final aggSw = Stopwatch()..start();
  for (var r = 0; r < 20; r++) {
    db.select(
      'SELECT local_date_key, SUM(calories) AS kcal, SUM(protein_g) AS pro FROM meal_logs WHERE profile_id = ? AND is_planned = 0 GROUP BY local_date_key;',
      ['prof-b'],
    );
  }
  aggSw.stop();

  final singleDaySw = Stopwatch()..start();
  for (var r = 0; r < 100; r++) {
    db.select(
      'SELECT SUM(calories) AS kcal, SUM(protein_g) AS pro FROM meal_logs WHERE profile_id = ? AND local_date_key = ? AND is_planned = 0;',
      ['prof-b', '2026-06-15'],
    );
  }
  singleDaySw.stop();

  print('--- BENCHMARK RESULTS (Windows host, 20,000 rows inserted) ---');
  print('Bulk transactional insert (10k meals + 10k hydration): ${insertSw.elapsedMilliseconds} ms');
  print('DB file size on disk (after WAL truncate): $sizeBytes bytes (${(sizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB)');
  print('Annual grouped aggregation (avg of 20 runs): ${(aggSw.elapsedMicroseconds / 20 / 1000).toStringAsFixed(2)} ms');
  print('Indexed single-day aggregation (avg of 100 runs): ${(singleDaySw.elapsedMicroseconds / 100 / 1000).toStringAsFixed(3)} ms');

  // Verify no leftover plaintext marker anywhere in DB after 20k writes
  final postBenchPlaintext = fileContainsPlaintextMarker(dbFile, 'Synthetic Meal 042');
  print('Post-benchmark plaintext scan ("Synthetic Meal 042"): $postBenchPlaintext (expect false)');

  db.dispose();
  print('--- CLEANUP ---');
  tmpDir.deleteSync(recursive: true);
  print('Prototype complete.');
}

class _NoOpUser extends QueryExecutorUser {
  @override
  int get schemaVersion => 2;

  @override
  Future<void> beforeOpen(QueryExecutor executor, OpeningDetails details) async {}
}
