import 'dart:io';

import 'package:ascend_app/core/database/app_tables.dart';
import 'package:ascend_app/core/database/database_migrations.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

part 'app_database.g.dart';

/// Runtime integrity and encryption telemetry returned by
/// [AppDatabase.checkHealth].
class DatabaseHealthStatus {
  const DatabaseHealthStatus({
    required this.schemaVersion,
    required this.sqliteVersion,
    required this.cipher,
    required this.mcVersion,
    required this.fts5Available,
    required this.foreignKeyViolations,
  });

  final int schemaVersion;
  final String sqliteVersion;
  final String cipher;
  final String mcVersion;
  final bool fts5Available;
  final int foreignKeyViolations;

  bool get isHealthy =>
      mcVersion.isNotEmpty &&
      cipher.isNotEmpty &&
      foreignKeyViolations == 0 &&
      schemaVersion == kAscendSchemaVersion;
}

/// Primary encrypted local Drift database for ASCEND.
///
/// Security invariants:
/// - Must ALWAYS be opened with a valid 256-bit hex DEK via
///   `PRAGMA key = "x'<hex>'";` before Drift inspects `user_version` or runs
///   any query.
/// - Refuses to open if `sqlite3mc` is not active (no insecure plaintext
///   fallback).
/// - Enables `PRAGMA foreign_keys = ON;` on every connection open.
/// - Uses forward-only migrations via [DatabaseMigrationRunner]; never drops
///   user tables on error.
@DriftDatabase(
  tables: [
    Profiles,
    ProfileSettings,
    Foods,
    MealRecords,
    MealEntries,
    HydrationRecords,
    HydrationGoalHistory,
    HydrationReminderSettings,
    Exercises,
    WorkoutRecords,
    WorkoutSetRecords,
    SleepRecords,
    ReflectionRecords,
    AchievementDefinitions,
    ProfileAchievements,
    DisciplineCalendarEntries,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase._(super.executor, {DatabaseMigrationRunner? migrationRunner})
    : _migrationRunner = migrationRunner ?? DatabaseMigrationRunner();

  final DatabaseMigrationRunner _migrationRunner;

  @override
  int get schemaVersion => kAscendSchemaVersion;

  /// Opens an encrypted `sqlite3mc` database file on disk.
  ///
  /// Throws [DatabaseFailure] if [hexKey] is malformed, encryption is not
  /// compiled into the runtime SQLite binary, or the key cannot decrypt the
  /// existing file.
  static Future<AppDatabase> openEncrypted({
    required File file,
    required String hexKey,
    bool useBackgroundIsolate = true,
    DatabaseMigrationRunner? migrationRunner,
  }) async {
    if (!DatabaseKeyManager.isValidHexKey(hexKey)) {
      throw const DatabaseFailure(
        DatabaseFailureCode.invalidKey,
        'Database encryption key format is invalid.',
      );
    }

    if (!file.parent.existsSync()) {
      file.parent.createSync(recursive: true);
    }

    void configureConnection(raw_sqlite.Database rawDb) {
      // Apply encryption key FIRST before reading any page or pragma.
      rawDb.execute("PRAGMA key = \"x'$hexKey'\";");

      // Fail closed if the bundled SQLite binary lacks SQLite3MultipleCiphers.
      final mcRows = rawDb.select('SELECT sqlite3mc_version();');
      if (mcRows.isEmpty || (mcRows.first.columnAt(0) as String).isEmpty) {
        throw const DatabaseFailure(
          DatabaseFailureCode.encryptionUnavailable,
          'SQLite3MultipleCiphers is not active in this runtime.',
        );
      }

      rawDb.execute('PRAGMA foreign_keys = ON;');
      rawDb.execute('PRAGMA journal_mode = WAL;');
    }

    final executor = useBackgroundIsolate
        ? NativeDatabase.createInBackground(file, setup: configureConnection)
        : NativeDatabase(file, setup: configureConnection);

    final db = AppDatabase._(executor, migrationRunner: migrationRunner);
    try {
      // Force connection open & verify decryption immediately (fail closed).
      await db.customSelect('SELECT 1;').get();
      return db;
    } on DatabaseFailure {
      await db.close();
      rethrow;
    } on Object catch (e) {
      await db.close();
      final msg = e.toString().toLowerCase();
      final isKeyOrCorrupt =
          msg.contains('not a database') || msg.contains('code 26');
      throw DatabaseFailure(
        isKeyOrCorrupt
            ? DatabaseFailureCode.wrongKeyOrCorrupt
            : DatabaseFailureCode.databaseUnavailable,
        isKeyOrCorrupt
            ? 'Unable to unlock database: key mismatch or corrupted file.'
            : 'Unable to open encrypted local database.',
        causeType: e.runtimeType.toString(),
      );
    }
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Safe forward-only migrations; never destructiveFallback.
      if (to < from) {
        throw const DatabaseFailure(
          DatabaseFailureCode.migrationFailed,
          'Database schema version is newer than this app supports.',
        );
      }
      if (from < 2) {
        await m.createTable(hydrationGoalHistory);
        await m.createTable(hydrationReminderSettings);
        // Backfill initial effective-date goal rows from existing profile
        // settings so historical reports keep each profile's baseline goal.
        final existingSettings = await customSelect(
          'SELECT ps.profile_id, ps.daily_hydration_target_ml, p.created_at '
          'FROM profile_settings ps '
          'INNER JOIN profiles p ON p.id = ps.profile_id;',
        ).get();
        for (final row in existingSettings) {
          final profileId = row.read<String>('profile_id');
          final targetMl = row.read<int>('daily_hydration_target_ml');
          final createdMs = row.read<int>('created_at');
          final createdDt = DateTime.fromMillisecondsSinceEpoch(
            createdMs,
            isUtc: true,
          );
          final dateKey =
              '${createdDt.year.toString().padLeft(4, '0')}-'
              '${createdDt.month.toString().padLeft(2, '0')}-'
              '${createdDt.day.toString().padLeft(2, '0')}';
          await customStatement(
            'INSERT OR IGNORE INTO hydration_goal_history '
            '(id, profile_id, effective_from_date_key, target_ml, created_at) '
            'VALUES (?, ?, ?, ?, ?);',
            ['seed-goal-$profileId', profileId, dateKey, targetMl, createdMs],
          );
        }
      }
      if (from < 1 || to > kAscendSchemaVersion) {
        throw DatabaseFailure(
          DatabaseFailureCode.migrationFailed,
          'No production migration registered for v$from -> v$to.',
        );
      }
      final violations = await customSelect('PRAGMA foreign_key_check;').get();
      if (violations.isNotEmpty) {
        throw const DatabaseFailure(
          DatabaseFailureCode.constraintViolation,
          'Foreign key integrity check failed after schema upgrade.',
        );
      }
    },
    beforeOpen: (OpeningDetails details) async {
      await customStatement('PRAGMA foreign_keys = ON;');
      final violations = await customSelect('PRAGMA foreign_key_check;').get();
      if (violations.isNotEmpty) {
        throw const DatabaseFailure(
          DatabaseFailureCode.constraintViolation,
          'Foreign key integrity check failed on database open.',
        );
      }
    },
  );

  /// Exposes the configured [DatabaseMigrationRunner] for targeted migration
  /// verification.
  DatabaseMigrationRunner get migrationRunner => _migrationRunner;

  /// Runs a non-destructive health check reporting SQLite version, active
  /// cipher, `sqlite3mc` version, FTS5 availability, and FK violation count.
  Future<DatabaseHealthStatus> checkHealth() async {
    final userVerRow = await customSelect('PRAGMA user_version;').getSingle();
    final sqliteVerRow = await customSelect('SELECT sqlite_version() AS v;')
        .getSingle();
    final cipherRow = await customSelect('PRAGMA cipher;').getSingle();
    final mcVerRow = await customSelect('SELECT sqlite3mc_version() AS v;')
        .getSingle();
    final fkViolations = await customSelect('PRAGMA foreign_key_check;').get();

    bool fts5Available = false;
    try {
      await customStatement(
        'CREATE VIRTUAL TABLE temp._ascend_fts_probe USING fts5(t);',
      );
      await customStatement('DROP TABLE temp._ascend_fts_probe;');
      fts5Available = true;
    } on Object {
      fts5Available = false;
    }

    return DatabaseHealthStatus(
      schemaVersion: userVerRow.data.values.first as int,
      sqliteVersion: sqliteVerRow.read<String>('v'),
      cipher: cipherRow.data.values.first.toString(),
      mcVersion: mcVerRow.read<String>('v'),
      fts5Available: fts5Available,
      foreignKeyViolations: fkViolations.length,
    );
  }
}
