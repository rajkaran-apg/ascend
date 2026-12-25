import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:sqlite3/sqlite3.dart';

/// Signature for a single forward schema migration step (`from -> from + 1`).
typedef SchemaMigrationStep = void Function(Database db);

/// Executes forward-only, transaction-wrapped SQLite schema migrations.
///
/// Production policy:
/// - Never drops or recreates user tables to recover from migration errors.
/// - Runs `PRAGMA foreign_key_check;` after every upgrade.
/// - On failure, rolls back the transaction and raises
///   [DatabaseFailureCode.migrationFailed] without leaking user records.
class DatabaseMigrationRunner {
  DatabaseMigrationRunner({Map<int, SchemaMigrationStep>? steps})
    : _steps = steps ?? const <int, SchemaMigrationStep>{};

  final Map<int, SchemaMigrationStep> _steps;

  /// Upgrades [db] step-by-step from [fromVersion] to [toVersion].
  void migrate({
    required Database db,
    required int fromVersion,
    required int toVersion,
  }) {
    if (toVersion < fromVersion) {
      throw const DatabaseFailure(
        DatabaseFailureCode.migrationFailed,
        'Database schema version is newer than supported by this app version.',
      );
    }
    if (fromVersion == toVersion) return;

    for (var version = fromVersion; version < toVersion; version++) {
      final step = _steps[version];
      if (step == null) {
        throw DatabaseFailure(
          DatabaseFailureCode.migrationFailed,
          'Missing migration step from schema v$version to v${version + 1}.',
        );
      }

      db.execute('BEGIN TRANSACTION;');
      try {
        step(db);
        final violations = db.select('PRAGMA foreign_key_check;');
        if (violations.isNotEmpty) {
          throw const DatabaseFailure(
            DatabaseFailureCode.constraintViolation,
            'Foreign key integrity check failed during schema migration.',
          );
        }
        db.execute('PRAGMA user_version = ${version + 1};');
        db.execute('COMMIT;');
      } on DatabaseFailure {
        _safeRollback(db);
        rethrow;
      } on Object catch (e) {
        _safeRollback(db);
        throw DatabaseFailure(
          DatabaseFailureCode.migrationFailed,
          'Schema migration failed at v$version -> v${version + 1}.',
          causeType: e.runtimeType.toString(),
        );
      }
    }
  }

  void _safeRollback(Database db) {
    try {
      db.execute('ROLLBACK;');
    } on Object {
      // Ignore if SQLite already aborted the transaction.
    }
  }
}
