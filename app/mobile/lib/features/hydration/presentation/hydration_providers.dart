import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/notifications/local_notification_gateway.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/hydration/data/drift_hydration_repository.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/domain/hydration_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable local notification gateway (override with native plugin adapter
/// once `flutter_local_notifications` is approved & device-verified).
final localNotificationGatewayProvider = Provider<LocalNotificationGateway>(
  (Ref ref) => InMemoryLocalNotificationGateway(),
);

/// Profile-scoped Hydration repository backed by the encrypted database.
final hydrationRepositoryProvider = Provider<HydrationRepository>((Ref ref) {
  return DriftHydrationRepository(
    db: ref.watch(appDatabaseProvider).requireValue,
    foundation: ref.watch(hydrationFoundationRepositoryProvider),
    profiles: ref.watch(profileRepositoryProvider),
  );
});

/// Currently viewed date on the Hydration screen (defaults to local today).
class HydrationSelectedDateNotifier extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = ref.watch(dashboardClockProvider)();
    return DateTime(now.year, now.month, now.day);
  }

  void setDate(DateTime dt) {
    state = DateTime(dt.year, dt.month, dt.day);
  }

  void shiftDays(int delta) {
    state = state.add(Duration(days: delta));
  }
}

final hydrationSelectedDateProvider =
    NotifierProvider<HydrationSelectedDateNotifier, DateTime>(
      HydrationSelectedDateNotifier.new,
    );

/// Today's / selected date's hydration snapshot scoped to [activeProfileIdProvider].
final hydrationDayProvider = FutureProvider<HydrationDaySnapshot?>((
  Ref ref,
) async {
  final profileId = ref.watch(activeProfileIdProvider);
  if (profileId == null) return null;

  final selectedDate = ref.watch(hydrationSelectedDateProvider);
  final dateKey = DashboardCalculator.toLocalDateKey(selectedDate);
  return ref
      .watch(hydrationRepositoryProvider)
      .getDaySnapshot(profileId: profileId, localDateKey: dateKey);
}, retry: (int retryCount, Object error) => null);

/// Weekly (`7`) and monthly (`30`) period summaries scoped to active profile.
final hydrationPeriodSummaryProvider =
    FutureProvider.family<HydrationPeriodSummary?, int>((
      Ref ref,
      int dayCount,
    ) async {
      final profileId = ref.watch(activeProfileIdProvider);
      if (profileId == null) return null;

      final now = ref.watch(dashboardClockProvider)();
      return ref
          .watch(hydrationRepositoryProvider)
          .getPeriodSummary(
            profileId: profileId,
            endDate: now,
            dayCount: dayCount,
          );
    }, retry: (int retryCount, Object error) => null);

/// Reminder config scoped strictly to [activeProfileIdProvider].
final hydrationReminderConfigProvider = FutureProvider<HydrationReminderConfig>(
  (Ref ref) async {
    final profileId = ref.watch(activeProfileIdProvider);
    if (profileId == null) return const HydrationReminderConfig();

    return ref.watch(hydrationRepositoryProvider).getReminderConfig(profileId);
  },
  retry: (int retryCount, Object error) => null,
);

/// Orchestrates hydration mutations, dashboard invalidation, and safe local
/// reminder rescheduling (quiet hours, target cutoff, timezone shifts, and
/// profile-scoped cancellation).
class HydrationController {
  HydrationController(this._ref);
  final Ref _ref;

  String? get _profileId => _ref.read(activeProfileIdProvider);

  void _invalidateViews() {
    _ref.invalidate(hydrationDayProvider);
    _ref.invalidate(hydrationPeriodSummaryProvider);
    _ref.invalidate(hydrationReminderConfigProvider);
    _ref.invalidate(homeDashboardProvider);
    _ref.invalidate(activeProfilePreferencesProvider);
  }

  Future<void> addWater({
    required int amountMl,
    String displayUnit = 'ml',
    DateTime? loggedAt,
    String? note,
  }) async {
    final profileId = _profileId;
    if (profileId == null) return;

    final now = _ref.read(dashboardClockProvider)();
    final timestamp = loggedAt ?? now;
    final dateKey = DashboardCalculator.toLocalDateKey(timestamp);

    await _ref
        .read(hydrationRepositoryProvider)
        .addEntry(
          profileId: profileId,
          localDateKey: dateKey,
          amountMl: amountMl,
          displayUnit: displayUnit,
          loggedAt: timestamp,
          note: note,
        );
    await _rescheduleIfNeeded(profileId: profileId, now: now);
    _invalidateViews();
  }

  Future<void> updateWater({
    required String entryId,
    required int amountMl,
    required DateTime loggedAt,
    String? note,
  }) async {
    final profileId = _profileId;
    if (profileId == null) return;

    final now = _ref.read(dashboardClockProvider)();
    await _ref
        .read(hydrationRepositoryProvider)
        .updateEntry(
          profileId: profileId,
          entryId: entryId,
          amountMl: amountMl,
          loggedAt: loggedAt,
          note: note,
        );
    await _rescheduleIfNeeded(profileId: profileId, now: now);
    _invalidateViews();
  }

  Future<void> deleteWater(String entryId) async {
    final profileId = _profileId;
    if (profileId == null) return;

    final now = _ref.read(dashboardClockProvider)();
    await _ref
        .read(hydrationRepositoryProvider)
        .deleteEntry(profileId: profileId, entryId: entryId);
    await _rescheduleIfNeeded(profileId: profileId, now: now);
    _invalidateViews();
  }

  Future<void> updateDailyGoal(int targetMl) async {
    final profileId = _profileId;
    if (profileId == null) return;

    final now = _ref.read(dashboardClockProvider)();
    final todayKey = DashboardCalculator.toLocalDateKey(now);
    await _ref
        .read(hydrationRepositoryProvider)
        .setDailyGoal(
          profileId: profileId,
          targetMl: targetMl,
          effectiveFromDateKey: todayKey,
        );
    await _rescheduleIfNeeded(profileId: profileId, now: now);
    _invalidateViews();
  }

  /// Saves reminder settings, requests OS permission only when enabling, and
  /// cancels or replaces the profile's schedule atomically.
  Future<NotificationPermissionStatus> saveReminderSettings(
    HydrationReminderConfig config,
  ) async {
    final profileId = _profileId;
    if (profileId == null) return NotificationPermissionStatus.notDetermined;

    final now = _ref.read(dashboardClockProvider)();
    final gateway = _ref.read(localNotificationGatewayProvider);
    final updatedConfig = config.copyWith(
      lastTimezoneOffsetMin: now.timeZoneOffset.inMinutes,
    );

    if (!updatedConfig.enabled) {
      await _ref
          .read(hydrationRepositoryProvider)
          .saveReminderConfig(profileId: profileId, config: updatedConfig);
      await gateway.cancelProfileSchedule(profileId);
      _invalidateViews();
      return gateway.getPermissionStatus();
    }

    var permission = await gateway.getPermissionStatus();
    if (permission == NotificationPermissionStatus.notDetermined) {
      permission = await gateway.requestPermission();
    }
    if (permission == NotificationPermissionStatus.denied ||
        permission == NotificationPermissionStatus.permanentlyDenied) {
      // Save user's desired schedule with enabled=false so UI stays honest.
      await _ref
          .read(hydrationRepositoryProvider)
          .saveReminderConfig(
            profileId: profileId,
            config: updatedConfig.copyWith(enabled: false),
          );
      await gateway.cancelProfileSchedule(profileId);
      _invalidateViews();
      return permission;
    }

    await _ref
        .read(hydrationRepositoryProvider)
        .saveReminderConfig(profileId: profileId, config: updatedConfig);
    await _rescheduleIfNeeded(profileId: profileId, now: now);
    _invalidateViews();
    return permission;
  }

  Future<void> _rescheduleIfNeeded({
    required String profileId,
    required DateTime now,
  }) async {
    final repo = _ref.read(hydrationRepositoryProvider);
    final gateway = _ref.read(localNotificationGatewayProvider);
    final config = await repo.getReminderConfig(profileId);
    if (!config.enabled) {
      await gateway.cancelProfileSchedule(profileId);
      return;
    }

    final currentOffset = now.timeZoneOffset.inMinutes;
    if (HydrationReminderPlanner.needsTimezoneReschedule(
      config: config,
      currentOffsetMinutes: currentOffset,
    )) {
      await repo.saveReminderConfig(
        profileId: profileId,
        config: config.copyWith(lastTimezoneOffsetMin: currentOffset),
      );
    }

    final todayKey = DashboardCalculator.toLocalDateKey(now);
    final todaySnap = await repo.getDaySnapshot(
      profileId: profileId,
      localDateKey: todayKey,
    );
    final alerts = HydrationReminderPlanner.planAlerts(
      profileId: profileId,
      config: config,
      todayGoalReached: todaySnap.goalReached,
    );
    await gateway.replaceProfileSchedule(profileId: profileId, alerts: alerts);
  }
}

final hydrationControllerProvider = Provider<HydrationController>(
  (Ref ref) => HydrationController(ref),
);
