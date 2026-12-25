import 'package:ascend_app/core/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Profile-scoped repository covering sleep/recovery, daily reflections,
/// achievements, and discipline calendar foundation records.
class WellbeingFoundationRepository {
  WellbeingFoundationRepository(this._db, {Uuid? uuid})
    : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  // --- Sleep & Recovery ---

  Future<SleepRecord> addSleepRecord({
    required String profileId,
    required String localDateKey,
    int? bedtimeAt,
    int? wakeAt,
    int? durationMin,
    int? sleepQuality,
    int? energyLevel,
    String? recoveryNotes,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.sleepRecords)
        .insertReturning(
          SleepRecordsCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            bedtimeAt: Value(bedtimeAt),
            wakeAt: Value(wakeAt),
            durationMin: Value(durationMin),
            sleepQuality: Value(sleepQuality),
            energyLevel: Value(energyLevel),
            recoveryNotes: Value(recoveryNotes),
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  Future<List<SleepRecord>> listSleepForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.sleepRecords)..where(
          ($SleepRecordsTable tbl) =>
              tbl.profileId.equals(profileId) &
              tbl.localDateKey.equals(localDateKey),
        ))
        .get();
  }

  // --- Daily Reflections ---

  Future<ReflectionRecord> addReflection({
    required String profileId,
    required String localDateKey,
    String? promptKey,
    String? promptText,
    required String answerText,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.reflectionRecords)
        .insertReturning(
          ReflectionRecordsCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            promptKey: Value(promptKey),
            promptText: Value(promptText),
            answerText: answerText,
            createdAt: epochMs,
            updatedAt: epochMs,
          ),
        );
  }

  Future<List<ReflectionRecord>> listReflectionsForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.reflectionRecords)..where(
          ($ReflectionRecordsTable tbl) =>
              tbl.profileId.equals(profileId) &
              tbl.localDateKey.equals(localDateKey),
        ))
        .get();
  }

  // --- Achievements ---

  Future<void> upsertAchievementDefinition({
    required String id,
    required String title,
    required String description,
    required String category,
    required int targetValue,
    bool isSeed = true,
  }) {
    return _db
        .into(_db.achievementDefinitions)
        .insertOnConflictUpdate(
          AchievementDefinitionsCompanion.insert(
            id: id,
            title: title,
            description: description,
            category: category,
            targetValue: targetValue,
            isSeed: Value(isSeed),
          ),
        );
  }

  Future<void> upsertProfileAchievement({
    required String profileId,
    required String achievementId,
    required int progressValue,
    required bool isUnlocked,
    int? unlockedAt,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.profileAchievements)
        .insertOnConflictUpdate(
          ProfileAchievementsCompanion.insert(
            profileId: profileId,
            achievementId: achievementId,
            progressValue: Value(progressValue),
            isUnlocked: Value(isUnlocked),
            unlockedAt: Value(unlockedAt),
            updatedAt: epochMs,
          ),
        );
  }

  Future<List<ProfileAchievement>> listProfileAchievements(String profileId) {
    return (_db.select(_db.profileAchievements)..where(
          ($ProfileAchievementsTable tbl) => tbl.profileId.equals(profileId),
        ))
        .get();
  }

  // --- Discipline Calendar ---

  Future<DisciplineCalendarEntry> addCalendarEntry({
    required String profileId,
    required String localDateKey,
    required String activityType,
    bool isRestDay = false,
    bool isCompleted = false,
    String? notes,
    DateTime? now,
  }) {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db
        .into(_db.disciplineCalendarEntries)
        .insertReturning(
          DisciplineCalendarEntriesCompanion.insert(
            id: _uuid.v4(),
            profileId: profileId,
            localDateKey: localDateKey,
            activityType: activityType,
            isRestDay: Value(isRestDay),
            isCompleted: Value(isCompleted),
            notes: Value(notes),
            updatedAt: epochMs,
          ),
        );
  }

  Future<List<DisciplineCalendarEntry>> listCalendarForDate({
    required String profileId,
    required String localDateKey,
  }) {
    return (_db.select(_db.disciplineCalendarEntries)..where(
          ($DisciplineCalendarEntriesTable tbl) =>
              tbl.profileId.equals(profileId) &
              tbl.localDateKey.equals(localDateKey),
        ))
        .get();
  }
}
