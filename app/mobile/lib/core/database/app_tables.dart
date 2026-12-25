import 'package:drift/drift.dart';

/// Current production Drift schema version.
///
/// Increment on every structural schema change and add a tested forward
/// migration inside `app_database.dart` / `database_migrations.dart`.
const int kAscendSchemaVersion = 2;

// ---------------------------------------------------------------------------
// 1. Profiles & Profile Settings
// ---------------------------------------------------------------------------

class Profiles extends Table {
  TextColumn get id => text()();
  TextColumn get displayName => text()();
  TextColumn get avatarKey => text().nullable()();
  BoolColumn get securityEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get biometricEnabled =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get leagueOptIn => boolean().withDefault(const Constant(false))();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
  IntColumn get createdAt => integer()();
  IntColumn get lastActiveAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class ProfileSettings extends Table {
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get weightUnit => text().withDefault(const Constant('kg'))();
  TextColumn get volumeUnit => text().withDefault(const Constant('ml'))();
  TextColumn get energyUnit => text().withDefault(const Constant('kcal'))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  TextColumn get localeCode => text().withDefault(const Constant('en'))();
  IntColumn get dailyCalorieTarget => integer().nullable()();
  RealColumn get dailyProteinTargetG => real().nullable()();
  IntColumn get dailyHydrationTargetMl =>
      integer().withDefault(const Constant(2500))();
  BoolColumn get notificationsEnabled =>
      boolean().withDefault(const Constant(false))();
  IntColumn get quietHoursStartMin =>
      integer().withDefault(const Constant(1320))(); // 22:00
  IntColumn get quietHoursEndMin =>
      integer().withDefault(const Constant(420))(); // 07:00
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {profileId};

  @override
  List<String> get customConstraints => [
    'CHECK (daily_calorie_target IS NULL OR daily_calorie_target >= 0)',
    'CHECK (daily_protein_target_g IS NULL OR daily_protein_target_g >= 0)',
    'CHECK (daily_hydration_target_ml > 0)',
  ];
}

// ---------------------------------------------------------------------------
// 2. Food Catalog & Nutrition Foundation (No unlicensed seed foods bundled!)
// ---------------------------------------------------------------------------

@TableIndex(name: 'idx_foods_name', columns: {#name})
@TableIndex(name: 'idx_foods_profile', columns: {#profileId})
class Foods extends Table {
  TextColumn get id => text()();

  /// Null for future licensed read-only seed foods; non-null for custom foods
  /// strictly owned by a single profile.
  TextColumn get profileId => text().nullable().references(
    Profiles,
    #id,
    onDelete: KeyAction.cascade,
  )();

  TextColumn get name => text()();
  TextColumn get category => text().withDefault(const Constant('general'))();
  TextColumn get servingUnitLabel =>
      text().withDefault(const Constant('100g'))();
  RealColumn get servingSizeG => real().withDefault(const Constant(100.0))();

  // Nullable nutritional fields preserve unknown values instead of inventing 0.
  RealColumn get caloriesKcal => real().nullable()();
  RealColumn get proteinG => real().nullable()();
  RealColumn get carbsG => real().nullable()();
  RealColumn get fatG => real().nullable()();
  RealColumn get fiberG => real().nullable()();

  TextColumn get dataSource =>
      text().withDefault(const Constant('user_entered'))();

  /// Allowed: 'verified', 'estimated', 'user_entered'.
  TextColumn get verificationStatus =>
      text().withDefault(const Constant('user_entered'))();

  BoolColumn get isCustom => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (serving_size_g > 0)',
    'CHECK (calories_kcal IS NULL OR calories_kcal >= 0)',
    'CHECK (protein_g IS NULL OR protein_g >= 0)',
    'CHECK (carbs_g IS NULL OR carbs_g >= 0)',
    'CHECK (fat_g IS NULL OR fat_g >= 0)',
    'CHECK (fiber_g IS NULL OR fiber_g >= 0)',
    "CHECK (verification_status IN ('verified', 'estimated', 'user_entered'))",
  ];
}

@TableIndex(
  name: 'idx_meal_records_profile_date',
  columns: {#profileId, #localDateKey},
)
class MealRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()(); // YYYY-MM-DD
  TextColumn get mealSlot =>
      text()(); // breakfast, lunch, dinner, snack, custom
  IntColumn get loggedAt => integer()();

  /// Distinct planned vs consumed status — planned never auto-becomes consumed.
  TextColumn get status => text().withDefault(const Constant('planned'))();

  TextColumn get notes => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (status IN ('planned', 'consumed'))",
  ];
}

@TableIndex(
  name: 'idx_meal_entries_profile_meal',
  columns: {#profileId, #mealRecordId},
)
class MealEntries extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get mealRecordId =>
      text().references(MealRecords, #id, onDelete: KeyAction.cascade)();

  /// SET NULL preserves historical meal logs even if a custom food is deleted.
  TextColumn get foodId =>
      text().nullable().references(Foods, #id, onDelete: KeyAction.setNull)();

  // Historical snapshots prevent later food edits from rewriting history.
  TextColumn get foodNameSnapshot => text()();
  RealColumn get quantity => real()();
  TextColumn get servingUnitLabel => text()();
  RealColumn get caloriesSnapshot => real().nullable()();
  RealColumn get proteinGSnapshot => real().nullable()();
  RealColumn get carbsGSnapshot => real().nullable()();
  RealColumn get fatGSnapshot => real().nullable()();
  RealColumn get fiberGSnapshot => real().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (quantity > 0)',
    'CHECK (calories_snapshot IS NULL OR calories_snapshot >= 0)',
    'CHECK (protein_g_snapshot IS NULL OR protein_g_snapshot >= 0)',
    'CHECK (carbs_g_snapshot IS NULL OR carbs_g_snapshot >= 0)',
    'CHECK (fat_g_snapshot IS NULL OR fat_g_snapshot >= 0)',
    'CHECK (fiber_g_snapshot IS NULL OR fiber_g_snapshot >= 0)',
  ];
}

// ---------------------------------------------------------------------------
// 3. Hydration Foundation
// ---------------------------------------------------------------------------

@TableIndex(
  name: 'idx_hydration_profile_date',
  columns: {#profileId, #localDateKey},
)
class HydrationRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()(); // YYYY-MM-DD
  IntColumn get amountMl => integer()();
  TextColumn get displayUnit => text().withDefault(const Constant('ml'))();
  IntColumn get loggedAt => integer()();
  TextColumn get note => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (amount_ml > 0)'];
}

/// Effective-date history of daily hydration targets so historical summaries
/// always evaluate past days against the goal that applied on that date.
@TableIndex(
  name: 'idx_hydration_goals_profile_date',
  columns: {#profileId, #effectiveFromDateKey},
  unique: true,
)
class HydrationGoalHistory extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get effectiveFromDateKey => text()(); // YYYY-MM-DD
  IntColumn get targetMl => integer()();
  IntColumn get createdAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (target_ml > 0)'];
}

/// Per-profile local hydration reminder preferences. Stored locally and never
/// requires cloud push servers.
class HydrationReminderSettings extends Table {
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  BoolColumn get enabled => boolean().withDefault(const Constant(false))();
  IntColumn get startMinute =>
      integer().withDefault(const Constant(480))(); // 08:00
  IntColumn get endMinute =>
      integer().withDefault(const Constant(1200))(); // 20:00
  IntColumn get frequencyMinutes =>
      integer().withDefault(const Constant(120))(); // every 2h
  IntColumn get weekdaysMask =>
      integer().withDefault(const Constant(127))(); // Mon-Sun (bits 0..6)
  IntColumn get quietHoursStartMin =>
      integer().withDefault(const Constant(1320))(); // 22:00
  IntColumn get quietHoursEndMin =>
      integer().withDefault(const Constant(420))(); // 07:00
  IntColumn get lastTimezoneOffsetMin => integer().nullable()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {profileId};

  @override
  List<String> get customConstraints => [
    'CHECK (start_minute >= 0 AND start_minute < 1440)',
    'CHECK (end_minute >= 0 AND end_minute < 1440)',
    'CHECK (frequency_minutes >= 30 AND frequency_minutes <= 480)',
    'CHECK (weekdays_mask >= 0 AND weekdays_mask <= 127)',
    'CHECK (quiet_hours_start_min >= 0 AND quiet_hours_start_min < 1440)',
    'CHECK (quiet_hours_end_min >= 0 AND quiet_hours_end_min < 1440)',
  ];
}

// ---------------------------------------------------------------------------
// 4. Workout Foundation
// ---------------------------------------------------------------------------

@TableIndex(name: 'idx_exercises_profile', columns: {#profileId})
class Exercises extends Table {
  TextColumn get id => text()();
  TextColumn get profileId => text().nullable().references(
    Profiles,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get name => text()();
  TextColumn get category => text().withDefault(const Constant('strength'))();
  TextColumn get primaryMuscle => text().nullable()();
  TextColumn get equipment => text().nullable()();
  TextColumn get notes => text().nullable()();
  BoolColumn get isCustom => boolean().withDefault(const Constant(true))();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@TableIndex(
  name: 'idx_workouts_profile_date',
  columns: {#profileId, #localDateKey},
)
class WorkoutRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()(); // YYYY-MM-DD
  TextColumn get title => text()();
  TextColumn get status => text().withDefault(const Constant('planned'))();
  IntColumn get startedAt => integer().nullable()();
  IntColumn get completedAt => integer().nullable()();
  IntColumn get durationSec => integer().nullable()();
  TextColumn get notes => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    "CHECK (status IN ('planned', 'in_progress', 'completed', 'discarded'))",
    'CHECK (duration_sec IS NULL OR duration_sec >= 0)',
  ];
}

@TableIndex(
  name: 'idx_workout_sets_profile_workout',
  columns: {#profileId, #workoutId},
)
class WorkoutSetRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get workoutId =>
      text().references(WorkoutRecords, #id, onDelete: KeyAction.cascade)();
  TextColumn get exerciseId => text().nullable().references(
    Exercises,
    #id,
    onDelete: KeyAction.setNull,
  )();
  TextColumn get exerciseNameSnapshot => text()();
  IntColumn get exerciseOrder => integer().withDefault(const Constant(0))();
  IntColumn get setOrder => integer().withDefault(const Constant(0))();
  IntColumn get reps => integer().nullable()();
  RealColumn get weightKg => real().nullable()();
  IntColumn get durationSec => integer().nullable()();
  IntColumn get restSec => integer().nullable()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (exercise_order >= 0)',
    'CHECK (set_order >= 0)',
    'CHECK (reps IS NULL OR reps >= 0)',
    'CHECK (weight_kg IS NULL OR weight_kg >= 0)',
    'CHECK (duration_sec IS NULL OR duration_sec >= 0)',
    'CHECK (rest_sec IS NULL OR rest_sec >= 0)',
  ];
}

// ---------------------------------------------------------------------------
// 5. Sleep & Recovery Foundation
// ---------------------------------------------------------------------------

@TableIndex(
  name: 'idx_sleep_profile_date',
  columns: {#profileId, #localDateKey},
)
class SleepRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()(); // attributed to wake date by default
  IntColumn get bedtimeAt => integer().nullable()();
  IntColumn get wakeAt => integer().nullable()();
  IntColumn get durationMin => integer().nullable()();
  IntColumn get sleepQuality => integer().nullable()();
  IntColumn get energyLevel => integer().nullable()();
  TextColumn get recoveryNotes => text().nullable()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => [
    'CHECK (duration_min IS NULL OR duration_min >= 0)',
    'CHECK (sleep_quality IS NULL OR (sleep_quality >= 1 AND sleep_quality <= 5))',
    'CHECK (energy_level IS NULL OR (energy_level >= 1 AND energy_level <= 5))',
  ];
}

// ---------------------------------------------------------------------------
// 6. Reflection Foundation
// ---------------------------------------------------------------------------

@TableIndex(
  name: 'idx_reflections_profile_date',
  columns: {#profileId, #localDateKey},
)
class ReflectionRecords extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()();
  TextColumn get promptKey => text().nullable()();
  TextColumn get promptText => text().nullable()();
  TextColumn get answerText => text()();
  IntColumn get createdAt => integer()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

// ---------------------------------------------------------------------------
// 7. Achievements Foundation
// ---------------------------------------------------------------------------

class AchievementDefinitions extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  TextColumn get description => text()();
  TextColumn get category => text()();
  IntColumn get targetValue => integer()();
  BoolColumn get isSeed => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (target_value > 0)'];
}

class ProfileAchievements extends Table {
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get achievementId => text().references(
    AchievementDefinitions,
    #id,
    onDelete: KeyAction.cascade,
  )();
  IntColumn get progressValue => integer().withDefault(const Constant(0))();
  BoolColumn get isUnlocked => boolean().withDefault(const Constant(false))();
  IntColumn get unlockedAt => integer().nullable()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {profileId, achievementId};

  @override
  List<String> get customConstraints => ['CHECK (progress_value >= 0)'];
}

// ---------------------------------------------------------------------------
// 8. Discipline Calendar Foundation
// ---------------------------------------------------------------------------

@TableIndex(
  name: 'idx_discipline_profile_date',
  columns: {#profileId, #localDateKey},
)
class DisciplineCalendarEntries extends Table {
  TextColumn get id => text()();
  TextColumn get profileId =>
      text().references(Profiles, #id, onDelete: KeyAction.cascade)();
  TextColumn get localDateKey => text()(); // YYYY-MM-DD
  TextColumn get activityType => text()();
  BoolColumn get isRestDay => boolean().withDefault(const Constant(false))();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  TextColumn get notes => text().nullable()();
  IntColumn get updatedAt => integer()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
