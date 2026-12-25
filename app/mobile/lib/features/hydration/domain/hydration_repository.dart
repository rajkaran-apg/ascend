import 'package:ascend_app/features/hydration/domain/hydration_models.dart';

/// Clean contract for profile-scoped hydration logging, historical goal
/// tracking, period summaries, and local reminder configuration.
abstract interface class HydrationRepository {
  Future<HydrationDaySnapshot> getDaySnapshot({
    required String profileId,
    required String localDateKey,
  });

  Future<HydrationPeriodSummary> getPeriodSummary({
    required String profileId,
    required DateTime endDate,
    required int dayCount,
  });

  Future<HydrationEntryItem> addEntry({
    required String profileId,
    required String localDateKey,
    required int amountMl,
    required String displayUnit,
    required DateTime loggedAt,
    String? note,
  });

  Future<bool> updateEntry({
    required String profileId,
    required String entryId,
    required int amountMl,
    required DateTime loggedAt,
    String? note,
  });

  Future<bool> deleteEntry({
    required String profileId,
    required String entryId,
  });

  Future<List<HydrationGoalEntry>> listGoalHistory(String profileId);

  Future<int> getEffectiveGoalMl({
    required String profileId,
    required String localDateKey,
  });

  Future<void> setDailyGoal({
    required String profileId,
    required int targetMl,
    required String effectiveFromDateKey,
  });

  Future<HydrationReminderConfig> getReminderConfig(String profileId);

  Future<void> saveReminderConfig({
    required String profileId,
    required HydrationReminderConfig config,
  });
}
