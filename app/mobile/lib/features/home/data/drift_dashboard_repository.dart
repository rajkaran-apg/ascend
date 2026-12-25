import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/hydration/domain/hydration_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/nutrition_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/wellbeing_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/workout_foundation_repository.dart';

/// Contract for loading an immutable, profile-scoped Home Dashboard snapshot.
abstract interface class DashboardRepository {
  Future<HomeDashboardSnapshot?> loadTodaySnapshot({
    required String profileId,
    required DateTime now,
  });
}

/// Aggregates real persisted records from existing encrypted, profile-scoped
/// foundation repositories. Zero direct SQL, zero fake data, zero new tables.
class DriftDashboardRepository implements DashboardRepository {
  DriftDashboardRepository({
    required this._profiles,
    required this._nutrition,
    required this._hydration,
    required this._workouts,
    required this._wellbeing,
    this._hydrationDetails,
  });

  final ProfileManagementRepository _profiles;
  final NutritionFoundationRepository _nutrition;
  final HydrationFoundationRepository _hydration;
  final WorkoutFoundationRepository _workouts;
  final WellbeingFoundationRepository _wellbeing;
  final HydrationRepository? _hydrationDetails;

  @override
  Future<HomeDashboardSnapshot?> loadTodaySnapshot({
    required String profileId,
    required DateTime now,
  }) async {
    final details = await _profiles.getProfileDetails(profileId);
    if (details == null) return null;

    final dateKey = DashboardCalculator.toLocalDateKey(now);

    final mealsFuture = _nutrition.listMealsForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final hydrationFuture = _hydration.listForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final workoutsFuture = _workouts.listForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final sleepFuture = _wellbeing.listSleepForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final reflectionsFuture = _wellbeing.listReflectionsForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final calendarFuture = _wellbeing.listCalendarForDate(
      profileId: profileId,
      localDateKey: dateKey,
    );
    final achievementsFuture = _wellbeing.listProfileAchievements(profileId);

    final meals = await mealsFuture;
    final hydrationEntries = await hydrationFuture;
    final workoutEntries = await workoutsFuture;
    final sleepEntries = await sleepFuture;
    final reflections = await reflectionsFuture;
    final calendarEntries = await calendarFuture;
    final achievements = await achievementsFuture;

    final plannedMeals = meals.where((m) => m.status == 'planned').length;
    final consumedMeals = meals.where((m) => m.status == 'consumed').length;

    final hydrationTotalMl = hydrationEntries.fold<int>(
      0,
      (int sum, r) => sum + r.amountMl,
    );
    final targetMl = _hydrationDetails != null
        ? await _hydrationDetails.getEffectiveGoalMl(
            profileId: profileId,
            localDateKey: dateKey,
          )
        : details.preferences.dailyHydrationTargetMl;
    final volumeUnit = details.preferences.volumeUnit;

    final completedWorkouts = workoutEntries
        .where((w) => w.status == 'completed')
        .length;

    final isRestDay = calendarEntries.any((e) => e.isRestDay);
    final completedCalendar = calendarEntries
        .where((e) => e.isCompleted)
        .length;
    final calendarSummary = calendarEntries.isEmpty
        ? null
        : isRestDay
        ? 'Planned rest day'
        : calendarEntries
              .map((e) => e.activityType)
              .where((String t) => t.trim().isNotEmpty)
              .toSet()
              .join(', ');

    final latestSleepDurationMin = sleepEntries.isEmpty
        ? null
        : sleepEntries.last.durationMin;

    final unlockedAchievements = achievements.where((a) => a.isUnlocked).length;

    final nutritionProgress = DashboardCalculator.computeNutrition(
      plannedMealsCount: plannedMeals,
      consumedMealsCount: consumedMeals,
    );
    final hydrationProgress = DashboardCalculator.computeHydration(
      entryCount: hydrationEntries.length,
      totalMl: hydrationTotalMl,
      targetMl: targetMl,
      volumeUnit: volumeUnit,
    );
    final workoutProgress = DashboardCalculator.computeWorkouts(
      workoutCount: workoutEntries.length,
      completedCount: completedWorkouts,
      isRestDay: isRestDay,
    );
    final consistencyProgress = DashboardCalculator.computeConsistency(
      calendarEntryCount: calendarEntries.length,
      completedCalendarCount: completedCalendar,
      isRestDay: isRestDay,
    );
    final overall = DashboardCalculator.computeOverall(
      <DashboardMetricProgress>[
        nutritionProgress,
        hydrationProgress,
        workoutProgress,
        consistencyProgress,
      ],
    );

    return HomeDashboardSnapshot(
      profileId: details.summary.id,
      displayName: details.summary.displayName,
      avatarKey: details.summary.avatarKey,
      localDateKey: dateKey,
      greeting: DashboardCalculator.greetingForHour(now.hour),
      formattedDate: DashboardCalculator.formatReadableDate(now),
      motivationMessage: DashboardCalculator.dailyMotivation(now),
      overallProgress: overall.overall,
      nutritionProgress: nutritionProgress,
      hydrationProgress: hydrationProgress,
      workoutProgress: workoutProgress,
      consistencyProgress: consistencyProgress,
      calculablePillarsCount: overall.calculableCount,
      plannedMealsCount: plannedMeals,
      consumedMealsCount: consumedMeals,
      hydrationEntryCount: hydrationEntries.length,
      hydrationTotalMl: hydrationTotalMl,
      hydrationTargetMl: targetMl,
      volumeUnit: volumeUnit,
      workoutCount: workoutEntries.length,
      completedWorkoutCount: completedWorkouts,
      sleepEntryCount: sleepEntries.length,
      latestSleepDurationMin: latestSleepDurationMin,
      reflectionCount: reflections.length,
      isRestDay: isRestDay,
      calendarEntryCount: calendarEntries.length,
      calendarActivitySummary: calendarSummary,
      unlockedAchievementsCount: unlockedAchievements,
      totalTrackedAchievementsCount: achievements.length,
    );
  }
}
