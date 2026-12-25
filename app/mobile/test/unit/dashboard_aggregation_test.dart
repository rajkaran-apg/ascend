import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/home/data/drift_dashboard_repository.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/profiles/data/drift_profile_management_repository.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/nutrition_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';
import 'package:ascend_app/shared/repositories/wellbeing_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/workout_foundation_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  group('DashboardCalculator pure rules', () {
    test('formats dates, greetings, volume, and sleep durations cleanly', () {
      final dt = DateTime(2026, 12, 25, 9, 30);
      expect(DashboardCalculator.toLocalDateKey(dt), '2026-12-25');
      expect(DashboardCalculator.formatReadableDate(dt), 'Friday, 25 Dec 2026');
      expect(DashboardCalculator.greetingForHour(8), 'Good morning');
      expect(DashboardCalculator.greetingForHour(14), 'Good afternoon');
      expect(DashboardCalculator.greetingForHour(20), 'Good evening');
      expect(DashboardCalculator.formatVolume(2000, 'ml'), '2000 ml');
      expect(DashboardCalculator.formatVolume(296, 'oz'), '10 oz');
      expect(DashboardCalculator.formatSleepMinutes(450), '7h 30m');
      expect(DashboardCalculator.formatSleepMinutes(45), '45m');
      expect(DashboardCalculator.formatSleepMinutes(480), '8h');
      expect(DashboardCalculator.dailyMotivation(dt), isNotEmpty);
    });

    test('never invents fake scores for empty or unconfigured pillars', () {
      final nutrition = DashboardCalculator.computeNutrition(
        plannedMealsCount: 0,
        consumedMealsCount: 0,
      );
      final hydration = DashboardCalculator.computeHydration(
        entryCount: 0,
        totalMl: 0,
        targetMl: 2500,
        volumeUnit: 'ml',
      );
      final workouts = DashboardCalculator.computeWorkouts(
        workoutCount: 0,
        completedCount: 0,
        isRestDay: false,
      );
      final consistency = DashboardCalculator.computeConsistency(
        calendarEntryCount: 0,
        completedCalendarCount: 0,
        isRestDay: false,
      );

      expect(nutrition.state, DashboardMetricState.noData);
      expect(nutrition.fraction, isNull);
      expect(hydration.state, DashboardMetricState.noData);
      expect(hydration.fraction, isNull);
      expect(workouts.state, DashboardMetricState.noData);
      expect(workouts.fraction, isNull);
      expect(consistency.state, DashboardMetricState.unavailable);
      expect(consistency.fraction, isNull);

      final overall = DashboardCalculator.computeOverall([
        nutrition,
        hydration,
        workouts,
        consistency,
      ]);
      expect(overall.calculableCount, 0);
      expect(overall.overall.state, DashboardMetricState.unavailable);
      expect(overall.overall.fraction, isNull);
      expect(overall.overall.summaryText, 'Not enough data yet');
    });

    test(
      'tracks planned+consumed meals honestly and caps excessive hydration',
      () {
        final nutrition = DashboardCalculator.computeNutrition(
          plannedMealsCount: 1,
          consumedMealsCount: 1,
        );
        expect(nutrition.fraction, closeTo(0.5, 0.001));
        expect(nutrition.summaryText, '1 of 2 meals');

        final excessiveWater = DashboardCalculator.computeHydration(
          entryCount: 4,
          totalMl: 5000,
          targetMl: 2500,
          volumeUnit: 'ml',
        );
        expect(excessiveWater.fraction, 1.0);
        expect(excessiveWater.detailText, 'Above daily target');
      },
    );

    test('honors rest days without penalizing overall daily progress', () {
      final hydration = DashboardCalculator.computeHydration(
        entryCount: 2,
        totalMl: 2000,
        targetMl: 2000,
        volumeUnit: 'ml',
      );
      final workouts = DashboardCalculator.computeWorkouts(
        workoutCount: 0,
        completedCount: 0,
        isRestDay: true,
      );
      final consistency = DashboardCalculator.computeConsistency(
        calendarEntryCount: 1,
        completedCalendarCount: 0,
        isRestDay: true,
      );

      expect(workouts.state, DashboardMetricState.restDay);
      expect(consistency.state, DashboardMetricState.restDay);

      final partial = DashboardCalculator.computeOverall([
        hydration,
        workouts,
        consistency,
      ]);
      expect(partial.calculableCount, 1);
      expect(partial.overall.fraction, 1.0);
      expect(partial.overall.summaryText, '100%');

      final restOnly = DashboardCalculator.computeOverall([
        workouts,
        consistency,
      ]);
      expect(restOnly.calculableCount, 0);
      expect(restOnly.overall.state, DashboardMetricState.restDay);
      expect(restOnly.overall.summaryText, 'Rest day');
    });
  });

  group('DriftDashboardRepository & profile switching', () {
    late Directory tempDir;
    late AppDatabase db;
    late DriftDashboardRepository repo;
    late ProfileRepository profiles;
    late NutritionFoundationRepository nutrition;
    late HydrationFoundationRepository hydration;
    late WorkoutFoundationRepository workouts;
    late WellbeingFoundationRepository wellbeing;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('ascend_dash_repo_');
      db = await AppDatabase.openEncrypted(
        file: File(p.join(tempDir.path, 'ascend.db')),
        hexKey: DatabaseKeyManager.generateHexKey(),
        useBackgroundIsolate: false,
      );
      profiles = ProfileRepository(db);
      nutrition = NutritionFoundationRepository(db);
      hydration = HydrationFoundationRepository(db);
      workouts = WorkoutFoundationRepository(db);
      wellbeing = WellbeingFoundationRepository(db);
      repo = DriftDashboardRepository(
        profiles: DriftProfileManagementRepository(profiles),
        nutrition: nutrition,
        hydration: hydration,
        workouts: workouts,
        wellbeing: wellbeing,
      );
    });

    tearDown(() async {
      await db.close();
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('isolates two profiles and reloads cleanly on activeProfileIdProvider switch', () async {
      final now = DateTime(2026, 12, 25, 10, 0);
      const dateKey = '2026-12-25';

      final a = await profiles.createProfile(
        displayName: 'Aarav',
        dailyHydrationTargetMl: 2000,
        makeActive: true,
      );
      final b = await profiles.createProfile(
        displayName: 'Diya',
        dailyHydrationTargetMl: 2500,
      );

      // Populate A only.
      await nutrition.createMealRecord(
        profileId: a.id,
        localDateKey: dateKey,
        mealSlot: 'breakfast',
        status: 'consumed',
      );
      await nutrition.createMealRecord(
        profileId: a.id,
        localDateKey: dateKey,
        mealSlot: 'lunch',
        status: 'planned',
      );
      await hydration.addEntry(
        profileId: a.id,
        localDateKey: dateKey,
        amountMl: 1000,
      );
      await workouts.createWorkout(
        profileId: a.id,
        localDateKey: dateKey,
        title: 'Push Session',
        status: 'completed',
      );
      await wellbeing.addSleepRecord(
        profileId: a.id,
        localDateKey: dateKey,
        durationMin: 465,
      );
      await wellbeing.addReflection(
        profileId: a.id,
        localDateKey: dateKey,
        answerText: 'Solid morning energy.',
      );
      await wellbeing.upsertAchievementDefinition(
        id: 'ach-1',
        title: 'First Log',
        description: 'Recorded first day',
        category: 'consistency',
        targetValue: 1,
      );
      await wellbeing.upsertProfileAchievement(
        profileId: a.id,
        achievementId: 'ach-1',
        progressValue: 1,
        isUnlocked: true,
      );

      // Profile B has ONLY a planned rest day.
      await wellbeing.addCalendarEntry(
        profileId: b.id,
        localDateKey: dateKey,
        activityType: 'Rest Day',
        isRestDay: true,
      );

      final container = ProviderContainer(
        overrides: [
          dashboardClockProvider.overrideWithValue(() => now),
          dashboardRepositoryProvider.overrideWithValue(repo),
          profileManagementRepositoryProvider.overrideWithValue(
            DriftProfileManagementRepository(profiles),
          ),
        ],
      );
      addTearDown(container.dispose);

      // Active = A
      container.read(activeProfileIdProvider.notifier).select(a.id);
      final snapA = await container.read(homeDashboardProvider.future);
      expect(snapA, isNotNull);
      expect(snapA!.displayName, 'Aarav');
      expect(snapA.consumedMealsCount, 1);
      expect(snapA.plannedMealsCount, 1);
      expect(snapA.hydrationTotalMl, 1000);
      expect(snapA.completedWorkoutCount, 1);
      expect(snapA.latestSleepDurationMin, 465);
      expect(snapA.reflectionCount, 1);
      expect(snapA.unlockedAchievementsCount, 1);
      expect(snapA.isRestDay, isFalse);

      // Switch -> B (zero stale data from A!)
      container.read(activeProfileIdProvider.notifier).select(b.id);
      final snapB = await container.read(homeDashboardProvider.future);
      expect(snapB, isNotNull);
      expect(snapB!.displayName, 'Diya');
      expect(snapB.consumedMealsCount, 0);
      expect(snapB.plannedMealsCount, 0);
      expect(snapB.hydrationTotalMl, 0);
      expect(snapB.workoutCount, 0);
      expect(snapB.sleepEntryCount, 0);
      expect(snapB.reflectionCount, 0);
      expect(snapB.unlockedAchievementsCount, 0);
      expect(snapB.isRestDay, isTrue);
      expect(snapB.overallProgress.state, DashboardMetricState.restDay);

      // Clear active -> returns null immediately.
      container.read(activeProfileIdProvider.notifier).select(null);
      expect(await container.read(homeDashboardProvider.future), isNull);
    });
  });
}
