import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Profile-scoped repository for exercises, workouts, and sets.
class WorkoutFoundationRepository {
  WorkoutFoundationRepository(this._db, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  Future<Exercise> createCustomExercise({
    required String profileId,
    required String name,
    String category = 'strength',
    String? primaryMuscle,
    String? equipment,
    String? notes,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.exercises)
        .insertReturning(
          ExercisesCompanion.insert(
            id: _uuid.v4(),
            profileId: Value(profileId),
            name: name.trim(),
            category: Value(category),
            primaryMuscle: Value(primaryMuscle),
            equipment: Value(equipment),
            notes: Value(notes),
            isCustom: const Value(true),
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  Future<WorkoutRecord> createWorkout({
    required String profileId,
    required String localDateKey,
    required String title,
    String status = 'planned',
    String? notes,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.workoutRecords)
        .insertReturning(
          WorkoutRecordsCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            title: title.trim(),
            status: Value(status),
            notes: Value(notes),
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  Future<WorkoutSetRecord> addSet({
    required String profileId,
    required String workoutId,
    String? exerciseId,
    required String exerciseNameSnapshot,
    int exerciseOrder = 0,
    int setOrder = 0,
    int? reps,
    double? weightKg,
    int? durationSec,
    int? restSec,
    bool isCompleted = false,
    String? notes,
  }) {
    return _db.transaction(() async {
      final workout =
          await (_db.select(_db.workoutRecords)..where(
                ($WorkoutRecordsTable tbl) =>
                    tbl.id.equals(workoutId) & tbl.profileId.equals(profileId),
              ))
              .getSingleOrNull();
      if (workout == null) {
        throw const DatabaseFailure(
          DatabaseFailureCode.recordNotFound,
          'Workout record not found for active profile.',
        );
      }

      return _db
          .into(_db.workoutSetRecords)
          .insertReturning(
            WorkoutSetRecordsCompanion.insert(
              id: _uuid.v4(),
              profileId: profileId,
              workoutId: workoutId,
              exerciseId: Value(exerciseId),
              exerciseNameSnapshot: exerciseNameSnapshot,
              exerciseOrder: Value(exerciseOrder),
              setOrder: Value(setOrder),
              reps: Value(reps),
              weightKg: Value(weightKg),
              durationSec: Value(durationSec),
              restSec: Value(restSec),
              isCompleted: Value(isCompleted),
              notes: Value(notes),
            ),
          );
    });
  }

  Future<List<WorkoutRecord>> listForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.workoutRecords)..where(
          ($WorkoutRecordsTable tbl) =>
              tbl.profileId.equals(profileId) &
              tbl.localDateKey.equals(localDateKey),
        ))
        .get();
  }

  Future<List<WorkoutSetRecord>> listSets({
    required String profileId,
    required String workoutId,
  }) {
    return (_db.select(_db.workoutSetRecords)
          ..where(
            ($WorkoutSetRecordsTable tbl) =>
                tbl.profileId.equals(profileId) &
                tbl.workoutId.equals(workoutId),
          )
          ..orderBy([
            ($WorkoutSetRecordsTable tbl) =>
                OrderingTerm.asc(tbl.exerciseOrder),
            ($WorkoutSetRecordsTable tbl) => OrderingTerm.asc(tbl.setOrder),
          ]))
        .get();
  }
}
