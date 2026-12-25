import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/nutrition_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';
import 'package:ascend_app/shared/repositories/wellbeing_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/workout_foundation_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late Directory tempDir;
  late AppDatabase db;
  late ProfileRepository profiles;
  late NutritionFoundationRepository nutrition;
  late HydrationFoundationRepository hydration;
  late WorkoutFoundationRepository workouts;
  late WellbeingFoundationRepository wellbeing;

  setUp(() async {
    tempDir = Directory.systemTemp.createTempSync('ascend_db_iso_test_');
    final file = File(p.join(tempDir.path, 'ascend.db'));
    db = await AppDatabase.openEncrypted(
      file: file,
      hexKey: DatabaseKeyManager.generateHexKey(),
      useBackgroundIsolate: false,
    );
    profiles = ProfileRepository(db);
    nutrition = NutritionFoundationRepository(db);
    hydration = HydrationFoundationRepository(db);
    workouts = WorkoutFoundationRepository(db);
    wellbeing = WellbeingFoundationRepository(db);
  });

  tearDown(() async {
    await db.close();
    if (tempDir.existsSync()) {
      tempDir.deleteSync(recursive: true);
    }
  });

  test('enforces strict two-profile isolation across all foundation tables', () async {
    const date = '2026-12-25';
    final profA = await profiles.createProfile(
      displayName: 'Arjun',
      makeActive: true,
    );
    final profB = await profiles.createProfile(displayName: 'Meera');

    // Nutrition
    final foodA = await nutrition.createCustomFood(
      profileId: profA.id,
      name: 'Arjun Oats',
      caloriesKcal: 380,
      proteinG: null, // unknown preserved as NULL
    );
    final mealA = await nutrition.createMealRecord(
      profileId: profA.id,
      localDateKey: date,
      mealSlot: 'breakfast',
      status: 'planned',
    );
    await nutrition.addMealEntry(
      profileId: profA.id,
      mealRecordId: mealA.id,
      foodId: foodA.id,
      foodNameSnapshot: foodA.name,
      quantity: 1,
      servingUnitLabel: '100g',
      caloriesSnapshot: 380,
      proteinGSnapshot: null,
    );

    // Hydration
    final waterA = await hydration.addEntry(
      profileId: profA.id,
      localDateKey: date,
      amountMl: 500,
    );
    await hydration.addEntry(
      profileId: profB.id,
      localDateKey: date,
      amountMl: 250,
    );

    // Workouts
    final exA = await workouts.createCustomExercise(
      profileId: profA.id,
      name: 'Incline Press',
    );
    final wA = await workouts.createWorkout(
      profileId: profA.id,
      localDateKey: date,
      title: 'Push Day',
      status: 'completed',
    );
    await workouts.addSet(
      profileId: profA.id,
      workoutId: wA.id,
      exerciseId: exA.id,
      exerciseNameSnapshot: exA.name,
      reps: 10,
      weightKg: 60,
      isCompleted: true,
    );

    // Sleep, Reflection, Achievements, Calendar
    await wellbeing.addSleepRecord(
      profileId: profA.id,
      localDateKey: date,
      durationMin: 450,
      sleepQuality: 4,
      energyLevel: 4,
    );
    await wellbeing.addReflection(
      profileId: profA.id,
      localDateKey: date,
      answerText: 'Profile A private note',
    );
    await wellbeing.upsertAchievementDefinition(
      id: 'first_log',
      title: 'First Step',
      description: 'Complete your first logged day.',
      category: 'consistency',
      targetValue: 1,
    );
    await wellbeing.upsertProfileAchievement(
      profileId: profA.id,
      achievementId: 'first_log',
      progressValue: 1,
      isUnlocked: true,
      unlockedAt: 1700000000,
    );
    await wellbeing.addCalendarEntry(
      profileId: profA.id,
      localDateKey: date,
      activityType: 'rest_day',
      isRestDay: true,
      isCompleted: true,
    );

    // Profile B MUST NOT see, modify, or delete Profile A records.
    expect(await nutrition.listVisibleFoods(profB.id), isEmpty);
    expect(
      await nutrition.getMealById(profileId: profB.id, mealRecordId: mealA.id),
      isNull,
    );
    expect(
      await nutrition.updateMealStatus(
        profileId: profB.id,
        mealRecordId: mealA.id,
        status: 'consumed',
      ),
      isFalse,
    );
    expect(
      await nutrition.deleteMealRecord(
        profileId: profB.id,
        mealRecordId: mealA.id,
      ),
      isFalse,
    );
    await expectLater(
      nutrition.addMealEntry(
        profileId: profB.id,
        mealRecordId: mealA.id,
        foodNameSnapshot: 'Spoof',
        quantity: 1,
        servingUnitLabel: 'g',
      ),
      throwsA(
        isA<DatabaseFailure>().having(
          (DatabaseFailure f) => f.code,
          'code',
          DatabaseFailureCode.recordNotFound,
        ),
      ),
    );
    expect(
      await hydration.updateAmount(
        profileId: profB.id,
        entryId: waterA.id,
        amountMl: 999,
      ),
      isFalse,
    );
    expect(
      await hydration.deleteEntry(profileId: profB.id, entryId: waterA.id),
      isFalse,
    );
    expect(
      await hydration.listForDate(profileId: profB.id, localDateKey: date),
      hasLength(1),
    );
    expect(
      (await hydration.listForDate(
        profileId: profB.id,
        localDateKey: date,
      )).single.amountMl,
      equals(250),
    );
    expect(
      await workouts.listForDate(profileId: profB.id, localDateKey: date),
      isEmpty,
    );
    expect(
      await workouts.listSets(profileId: profB.id, workoutId: wA.id),
      isEmpty,
    );
    expect(
      await wellbeing.listSleepForDate(profileId: profB.id, localDateKey: date),
      isEmpty,
    );
    expect(
      await wellbeing.listReflectionsForDate(
        profileId: profB.id,
        localDateKey: date,
      ),
      isEmpty,
    );
    expect(await wellbeing.listProfileAchievements(profB.id), isEmpty);
    expect(
      await wellbeing.listCalendarForDate(
        profileId: profB.id,
        localDateKey: date,
      ),
      isEmpty,
    );

    // Deleting custom food preserves historical meal entry snapshot (SET NULL).
    expect(
      await nutrition.deleteCustomFood(profileId: profA.id, foodId: foodA.id),
      isTrue,
    );
    final entriesAfterFoodDelete = await nutrition.listEntriesForMeal(
      profileId: profA.id,
      mealRecordId: mealA.id,
    );
    expect(entriesAfterFoodDelete.single.foodId, isNull);
    expect(
      entriesAfterFoodDelete.single.foodNameSnapshot,
      equals('Arjun Oats'),
    );
    expect(entriesAfterFoodDelete.single.proteinGSnapshot, isNull);

    // Switching active profile updates DB flag cleanly.
    await profiles.setActiveProfile(profB.id);
    expect((await profiles.getActiveProfile())?.id, equals(profB.id));
    expect((await profiles.getProfile(profA.id))?.isActive, isFalse);

    // Hard cascade delete removes ALL Profile A records, leaves Profile B intact.
    expect(await profiles.deleteProfile(profA.id), isTrue);
    expect(await profiles.getSettings(profA.id), isNull);
    expect(
      await hydration.listForDate(profileId: profA.id, localDateKey: date),
      isEmpty,
    );
    expect(
      await wellbeing.listReflectionsForDate(
        profileId: profA.id,
        localDateKey: date,
      ),
      isEmpty,
    );
    expect(await wellbeing.listProfileAchievements(profA.id), isEmpty);
    expect(
      await hydration.listForDate(profileId: profB.id, localDateKey: date),
      hasLength(1),
    );
    expect((await db.checkHealth()).foreignKeyViolations, equals(0));
  });

  test(
    'enforces SQLite CHECK constraints for invalid quantities and scores',
    () async {
      final prof = await profiles.createProfile(displayName: 'Check User');
      await expectLater(
        hydration.addEntry(
          profileId: prof.id,
          localDateKey: '2026-12-25',
          amountMl: 0,
        ),
        throwsA(anything),
      );
      await expectLater(
        wellbeing.addSleepRecord(
          profileId: prof.id,
          localDateKey: '2026-12-25',
          sleepQuality: 6, // valid range 1..5
        ),
        throwsA(anything),
      );
    },
  );

  test('activeProfileIdProvider switches cleanly in Riverpod container', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(activeProfileIdProvider), isNull);
    container.read(activeProfileIdProvider.notifier).select('prof-1');
    expect(container.read(activeProfileIdProvider), equals('prof-1'));
    container.read(activeProfileIdProvider.notifier).select('prof-2');
    expect(container.read(activeProfileIdProvider), equals('prof-2'));
  });
}
