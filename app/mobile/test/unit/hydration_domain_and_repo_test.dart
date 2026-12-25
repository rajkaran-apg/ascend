import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/app_tables.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/notifications/local_notification_gateway.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/hydration/data/drift_hydration_repository.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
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
import 'package:sqlite3/sqlite3.dart' as raw_sqlite;

void main() {
  group('HydrationCalculator & ReminderPlanner', () {
    test('validates entries & goals and flags extreme goals gently', () {
      expect(HydrationCalculator.validateEntryMl(0), isNotNull);
      expect(HydrationCalculator.validateEntryMl(-50), isNotNull);
      expect(HydrationCalculator.validateEntryMl(5), isNotNull);
      expect(HydrationCalculator.validateEntryMl(5000), isNotNull);
      expect(HydrationCalculator.validateEntryMl(250), isNull);

      expect(HydrationCalculator.validateGoalMl(200), isNotNull);
      expect(HydrationCalculator.validateGoalMl(9000), isNotNull);
      expect(HydrationCalculator.validateGoalMl(2500), isNull);

      expect(HydrationCalculator.goalGuidanceNotice(900), isNotNull);
      expect(HydrationCalculator.goalGuidanceNotice(5200), isNotNull);
      expect(HydrationCalculator.goalGuidanceNotice(2400), isNull);
    });

    test(
      'resolves historical goals by effective date and summarizes period',
      () {
        final history = <HydrationGoalEntry>[
          const HydrationGoalEntry(
            id: 'g1',
            profileId: 'p1',
            effectiveFromDateKey: '2026-12-01',
            targetMl: 2000,
          ),
          const HydrationGoalEntry(
            id: 'g2',
            profileId: 'p1',
            effectiveFromDateKey: '2026-12-20',
            targetMl: 3000,
          ),
        ];

        expect(
          HydrationCalculator.resolveGoalForDate(
            dateKey: '2026-12-10',
            history: history,
            fallbackTargetMl: 2500,
          ),
          2000,
        );
        expect(
          HydrationCalculator.resolveGoalForDate(
            dateKey: '2026-12-25',
            history: history,
            fallbackTargetMl: 2500,
          ),
          3000,
        );

        final summary = HydrationCalculator.summarizePeriod([
          HydrationDaySnapshot(
            localDateKey: '2026-12-19',
            entries: [
              HydrationEntryItem(
                id: 'e1',
                profileId: 'p1',
                localDateKey: '2026-12-19',
                amountMl: 2000,
                displayUnit: 'ml',
                loggedAt: DateTime(2026, 12, 19, 10),
              ),
            ],
            totalMl: 2000,
            effectiveGoalMl: 2000,
            volumeUnit: 'ml',
          ),
          const HydrationDaySnapshot(
            localDateKey: '2026-12-20',
            entries: <HydrationEntryItem>[],
            totalMl: 0,
            effectiveGoalMl: 3000,
            volumeUnit: 'ml',
          ),
        ]);
        expect(summary.loggedDaysCount, 1);
        expect(summary.missingDaysCount, 1);
        expect(summary.goalMetDaysCount, 1);
        expect(summary.averageLoggedDayMl, 2000);
      },
    );

    test('reminder planner honors quiet hours, weekdays, goal cutoff, tz shift & iOS 64 cap', () {
      const cfg = HydrationReminderConfig(
        enabled: true,
        startMinute: 360, // 06:00 (inside quiet hours!)
        endMinute: 1380, // 23:00 (inside quiet hours!)
        frequencyMinutes: 120,
        weekdaysMask: 127,
        quietHoursStartMin: 1320, // 22:00
        quietHoursEndMin: 420, // 07:00
        lastTimezoneOffsetMin: 330,
      );

      final planned = HydrationReminderPlanner.planAlerts(
        profileId: 'prof-1',
        config: cfg,
        todayGoalReached: false,
      );
      expect(planned, isNotEmpty);
      expect(planned.length, lessThanOrEqualTo(64));
      for (final alert in planned) {
        final min = alert.localHour * 60 + alert.localMinute;
        expect(
          HydrationReminderPlanner.isInQuietHours(
            minuteOfDay: min,
            quietStartMin: 1320,
            quietEndMin: 420,
          ),
          isFalse,
        );
      }

      // Suppress completely when today's goal is already met!
      expect(
        HydrationReminderPlanner.planAlerts(
          profileId: 'prof-1',
          config: cfg,
          todayGoalReached: true,
        ),
        isEmpty,
      );

      // Timezone offset shift detection
      expect(
        HydrationReminderPlanner.needsTimezoneReschedule(
          config: cfg,
          currentOffsetMinutes: 0,
        ),
        isTrue,
      );
      expect(
        HydrationReminderPlanner.needsTimezoneReschedule(
          config: cfg,
          currentOffsetMinutes: 330,
        ),
        isFalse,
      );

      // Cap enforcement for frequent weekday schedules
      final capped = HydrationReminderPlanner.planAlerts(
        profileId: 'prof-2',
        config: cfg.copyWith(frequencyMinutes: 30, weekdaysMask: 63),
        todayGoalReached: false,
      );
      expect(capped.length, 64);

      // Non-overlapping deterministic ID buckets
      expect(
        HydrationReminderPlanner.profileBaseId('prof-a'),
        isNot(equals(HydrationReminderPlanner.profileBaseId('prof-b'))),
      );
    });
  });

  group('DriftHydrationRepository, v2 schema & dashboard integration', () {
    late Directory tempDir;
    late AppDatabase db;
    late ProfileRepository profiles;
    late DriftHydrationRepository hydrationRepo;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('ascend_hydration_');
      db = await AppDatabase.openEncrypted(
        file: File(p.join(tempDir.path, 'ascend.db')),
        hexKey: DatabaseKeyManager.generateHexKey(),
        useBackgroundIsolate: false,
      );
      profiles = ProfileRepository(db);
      hydrationRepo = DriftHydrationRepository(
        db: db,
        foundation: HydrationFoundationRepository(db),
        profiles: profiles,
      );
    });

    tearDown(() async {
      await db.close();
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('v1 -> v2 forward migration preserves profiles and seeds goal history', () async {
      final v1File = File(p.join(tempDir.path, 'v1_upgrade.db'));
      final hexKey = DatabaseKeyManager.generateHexKey();
      final raw = raw_sqlite.sqlite3.open(v1File.path);
      raw.execute("PRAGMA key = \"x'$hexKey'\";");
      raw.execute('PRAGMA foreign_keys = ON;');
      raw.execute(
        'CREATE TABLE profiles (id TEXT PRIMARY KEY, display_name TEXT NOT NULL, '
        'avatar_key TEXT, security_enabled INTEGER NOT NULL DEFAULT 0, '
        'biometric_enabled INTEGER NOT NULL DEFAULT 0, '
        'league_opt_in INTEGER NOT NULL DEFAULT 0, '
        'is_active INTEGER NOT NULL DEFAULT 0, '
        'is_deleted INTEGER NOT NULL DEFAULT 0, '
        'created_at INTEGER NOT NULL, last_active_at INTEGER NOT NULL);',
      );
      raw.execute(
        'CREATE TABLE profile_settings (profile_id TEXT PRIMARY KEY REFERENCES profiles(id) ON DELETE CASCADE, '
        'weight_unit TEXT NOT NULL DEFAULT "kg", volume_unit TEXT NOT NULL DEFAULT "ml", '
        'energy_unit TEXT NOT NULL DEFAULT "kcal", theme_mode TEXT NOT NULL DEFAULT "system", '
        'locale_code TEXT NOT NULL DEFAULT "en", daily_calorie_target INTEGER, '
        'daily_protein_target_g REAL, daily_hydration_target_ml INTEGER NOT NULL DEFAULT 2500, '
        'notifications_enabled INTEGER NOT NULL DEFAULT 0, '
        'quiet_hours_start_min INTEGER NOT NULL DEFAULT 1320, '
        'quiet_hours_end_min INTEGER NOT NULL DEFAULT 420, updated_at INTEGER NOT NULL);',
      );
      final createdMs = DateTime.utc(2026, 12, 10).millisecondsSinceEpoch;
      raw.execute(
        "INSERT INTO profiles (id, display_name, created_at, last_active_at) VALUES ('p-old', 'Kiran', $createdMs, $createdMs);",
      );
      raw.execute(
        "INSERT INTO profile_settings (profile_id, daily_hydration_target_ml, updated_at) VALUES ('p-old', 2200, $createdMs);",
      );
      raw.execute('PRAGMA user_version = 1;');
      raw.close();

      final upgraded = await AppDatabase.openEncrypted(
        file: v1File,
        hexKey: hexKey,
        useBackgroundIsolate: false,
      );
      addTearDown(upgraded.close);

      final health = await upgraded.checkHealth();
      expect(health.schemaVersion, kAscendSchemaVersion);
      expect(health.foreignKeyViolations, 0);

      final goalRows = await upgraded
          .customSelect(
            "SELECT effective_from_date_key, target_ml FROM hydration_goal_history WHERE profile_id = 'p-old';",
          )
          .get();
      expect(goalRows.length, 1);
      expect(
        goalRows.single.read<String>('effective_from_date_key'),
        '2026-12-10',
      );
      expect(goalRows.single.read<int>('target_ml'), 2200);
    });

    test('add/edit/delete, historical goal isolation, reminders & permission denial work end-to-end', () async {
      final now = DateTime(2026, 12, 25, 11, 0);
      final a = await profiles.createProfile(
        displayName: 'Aarav',
        dailyHydrationTargetMl: 2000,
        makeActive: true,
      );
      final b = await profiles.createProfile(
        displayName: 'Diya',
        dailyHydrationTargetMl: 2500,
      );

      final deniedGateway = InMemoryLocalNotificationGateway(
        initialPermission: NotificationPermissionStatus.notDetermined,
        permissionOnRequest: NotificationPermissionStatus.denied,
      );
      final container = ProviderContainer(
        overrides: [
          dashboardClockProvider.overrideWithValue(() => now),
          hydrationRepositoryProvider.overrideWithValue(hydrationRepo),
          hydrationFoundationRepositoryProvider.overrideWithValue(
            HydrationFoundationRepository(db),
          ),
          profileRepositoryProvider.overrideWithValue(profiles),
          profileManagementRepositoryProvider.overrideWithValue(
            DriftProfileManagementRepository(profiles),
          ),
          nutritionFoundationRepositoryProvider.overrideWithValue(
            NutritionFoundationRepository(db),
          ),
          workoutFoundationRepositoryProvider.overrideWithValue(
            WorkoutFoundationRepository(db),
          ),
          wellbeingFoundationRepositoryProvider.overrideWithValue(
            WellbeingFoundationRepository(db),
          ),
          localNotificationGatewayProvider.overrideWithValue(deniedGateway),
        ],
      );
      addTearDown(container.dispose);

      container.read(activeProfileIdProvider.notifier).select(a.id);

      // Historical goal on Dec 10 = 2000 ml; Dec 25 changed to 3000 ml.
      await hydrationRepo.setDailyGoal(
        profileId: a.id,
        targetMl: 2000,
        effectiveFromDateKey: '2026-12-10',
      );
      await hydrationRepo.setDailyGoal(
        profileId: a.id,
        targetMl: 3000,
        effectiveFromDateKey: '2026-12-25',
      );

      final dec10Goal = await hydrationRepo.getEffectiveGoalMl(
        profileId: a.id,
        localDateKey: '2026-12-10',
      );
      final dec25Goal = await hydrationRepo.getEffectiveGoalMl(
        profileId: a.id,
        localDateKey: '2026-12-25',
      );
      expect(dec10Goal, 2000);
      expect(dec25Goal, 3000);

      // Add, edit, delete today's intake & verify Dashboard sync.
      final ctrl = container.read(hydrationControllerProvider);
      await ctrl.addWater(amountMl: 500);
      await ctrl.addWater(amountMl: 250);
      final snap = await container.read(hydrationDayProvider.future);
      expect(snap!.totalMl, 750);
      expect(snap.effectiveGoalMl, 3000);

      final dash = await container.read(homeDashboardProvider.future);
      expect(dash!.hydrationTotalMl, 750);
      expect(dash.hydrationTargetMl, 3000);

      final firstEntry = snap.entries.first;
      await ctrl.updateWater(
        entryId: firstEntry.id,
        amountMl: 600,
        loggedAt: firstEntry.loggedAt,
        note: 'Updated bottle',
      );
      final updatedSnap = await container.read(hydrationDayProvider.future);
      expect(updatedSnap!.totalMl, 850);
      expect(updatedSnap.entries.first.note, 'Updated bottle');

      await ctrl.deleteWater(firstEntry.id);
      final afterDeleteSnap = await container.read(hydrationDayProvider.future);
      expect(afterDeleteSnap!.totalMl, 250);

      // Permission denied gracefully leaves reminders disabled & unscheduled.
      final perm = await ctrl.saveReminderSettings(
        const HydrationReminderConfig(enabled: true),
      );
      expect(perm, NotificationPermissionStatus.denied);
      final savedCfg = await hydrationRepo.getReminderConfig(a.id);
      expect(savedCfg.enabled, isFalse);
      expect(await deniedGateway.pendingForProfile(a.id), isEmpty);

      // Switch to profile B -> zero stale hydration data from A!
      container.read(activeProfileIdProvider.notifier).select(b.id);
      final snapB = await container.read(hydrationDayProvider.future);
      expect(snapB!.totalMl, 0);
      expect(snapB.entries, isEmpty);
    });
  });
}
