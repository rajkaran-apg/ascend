import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/domain/hydration_repository.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Encrypted Drift implementation of [HydrationRepository].
///
/// Reuses [HydrationFoundationRepository] and [ProfileRepository]; every query,
/// update, and delete is strictly scoped to `profileId`.
class DriftHydrationRepository implements HydrationRepository {
  DriftHydrationRepository({
    required this._db,
    required this._foundation,
    required this._profiles,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final HydrationFoundationRepository _foundation;
  final ProfileRepository _profiles;
  final Uuid _uuid;

  HydrationEntryItem _mapEntry(HydrationRecord r) => HydrationEntryItem(
    id: r.id,
    profileId: r.profileId,
    localDateKey: r.localDateKey,
    amountMl: r.amountMl,
    displayUnit: r.displayUnit,
    loggedAt: DateTime.fromMillisecondsSinceEpoch(
      r.loggedAt,
      isUtc: true,
    ).toLocal(),
    note: r.note,
  );

  @override
  Future<HydrationDaySnapshot> getDaySnapshot({
    required String profileId,
    required String localDateKey,
  }) async {
    final settings = await _profiles.getSettings(profileId);
    final rows = await _foundation.listForDate(
      profileId: profileId,
      localDateKey: localDateKey,
    );
    final goalHistory = await listGoalHistory(profileId);
    final fallbackGoal = settings?.dailyHydrationTargetMl ?? 2500;
    final effectiveGoal = HydrationCalculator.resolveGoalForDate(
      dateKey: localDateKey,
      history: goalHistory,
      fallbackTargetMl: fallbackGoal,
    );
    final items = rows.map(_mapEntry).toList(growable: false);
    final totalMl = items.fold<int>(0, (int sum, e) => sum + e.amountMl);

    return HydrationDaySnapshot(
      localDateKey: localDateKey,
      entries: items,
      totalMl: totalMl,
      effectiveGoalMl: effectiveGoal,
      volumeUnit: settings?.volumeUnit ?? 'ml',
    );
  }

  @override
  Future<HydrationPeriodSummary> getPeriodSummary({
    required String profileId,
    required DateTime endDate,
    required int dayCount,
  }) async {
    final settings = await _profiles.getSettings(profileId);
    final goalHistory = await listGoalHistory(profileId);
    final fallbackGoal = settings?.dailyHydrationTargetMl ?? 2500;
    final volumeUnit = settings?.volumeUnit ?? 'ml';

    final days = <HydrationDaySnapshot>[];
    final baseEnd = DateTime(endDate.year, endDate.month, endDate.day);
    final start = baseEnd.subtract(Duration(days: dayCount - 1));
    final startKey = DashboardCalculator.toLocalDateKey(start);
    final endKey = DashboardCalculator.toLocalDateKey(baseEnd);

    final allRows =
        await (_db.select(_db.hydrationRecords)
              ..where(
                ($HydrationRecordsTable tbl) =>
                    tbl.profileId.equals(profileId) &
                    tbl.localDateKey.isBiggerOrEqualValue(startKey) &
                    tbl.localDateKey.isSmallerOrEqualValue(endKey),
              )
              ..orderBy([
                ($HydrationRecordsTable tbl) => OrderingTerm.asc(tbl.loggedAt),
              ]))
            .get();

    final grouped = <String, List<HydrationEntryItem>>{};
    for (final row in allRows) {
      grouped
          .putIfAbsent(row.localDateKey, () => <HydrationEntryItem>[])
          .add(_mapEntry(row));
    }

    for (var i = 0; i < dayCount; i++) {
      final dt = start.add(Duration(days: i));
      final key = DashboardCalculator.toLocalDateKey(dt);
      final entries = grouped[key] ?? const <HydrationEntryItem>[];
      final totalMl = entries.fold<int>(0, (int sum, e) => sum + e.amountMl);
      final goal = HydrationCalculator.resolveGoalForDate(
        dateKey: key,
        history: goalHistory,
        fallbackTargetMl: fallbackGoal,
      );
      days.add(
        HydrationDaySnapshot(
          localDateKey: key,
          entries: entries,
          totalMl: totalMl,
          effectiveGoalMl: goal,
          volumeUnit: volumeUnit,
        ),
      );
    }

    return HydrationCalculator.summarizePeriod(days);
  }

  @override
  Future<HydrationEntryItem> addEntry({
    required String profileId,
    required String localDateKey,
    required int amountMl,
    required String displayUnit,
    required DateTime loggedAt,
    String? note,
  }) async {
    final err = HydrationCalculator.validateEntryMl(amountMl);
    if (err != null) throw HydrationFailure(err);

    final cleanedNote = note?.trim().isEmpty ?? true ? null : note!.trim();
    final created = await _foundation.addEntry(
      profileId: profileId,
      localDateKey: localDateKey,
      amountMl: amountMl,
      displayUnit: displayUnit,
      note: cleanedNote,
      loggedAt: loggedAt.toUtc(),
    );
    return _mapEntry(created);
  }

  @override
  Future<bool> updateEntry({
    required String profileId,
    required String entryId,
    required int amountMl,
    required DateTime loggedAt,
    String? note,
  }) async {
    final err = HydrationCalculator.validateEntryMl(amountMl);
    if (err != null) throw HydrationFailure(err);

    final cleanedNote = note?.trim().isEmpty ?? true ? null : note!.trim();
    final newDateKey = DashboardCalculator.toLocalDateKey(loggedAt);

    final updated =
        await (_db.update(_db.hydrationRecords)..where(
              ($HydrationRecordsTable tbl) =>
                  tbl.id.equals(entryId) & tbl.profileId.equals(profileId),
            ))
            .write(
              HydrationRecordsCompanion(
                amountMl: Value(amountMl),
                localDateKey: Value(newDateKey),
                loggedAt: Value(loggedAt.toUtc().millisecondsSinceEpoch),
                note: Value(cleanedNote),
              ),
            );
    return updated > 0;
  }

  @override
  Future<bool> deleteEntry({
    required String profileId,
    required String entryId,
  }) => _foundation.deleteEntry(profileId: profileId, entryId: entryId);

  @override
  Future<List<HydrationGoalEntry>> listGoalHistory(String profileId) async {
    final rows =
        await (_db.select(_db.hydrationGoalHistory)
              ..where(
                ($HydrationGoalHistoryTable tbl) =>
                    tbl.profileId.equals(profileId),
              )
              ..orderBy([
                ($HydrationGoalHistoryTable tbl) =>
                    OrderingTerm.asc(tbl.effectiveFromDateKey),
              ]))
            .get();
    return rows
        .map(
          (HydrationGoalHistoryData r) => HydrationGoalEntry(
            id: r.id,
            profileId: r.profileId,
            effectiveFromDateKey: r.effectiveFromDateKey,
            targetMl: r.targetMl,
          ),
        )
        .toList(growable: false);
  }

  @override
  Future<int> getEffectiveGoalMl({
    required String profileId,
    required String localDateKey,
  }) async {
    final settings = await _profiles.getSettings(profileId);
    final history = await listGoalHistory(profileId);
    return HydrationCalculator.resolveGoalForDate(
      dateKey: localDateKey,
      history: history,
      fallbackTargetMl: settings?.dailyHydrationTargetMl ?? 2500,
    );
  }

  @override
  Future<void> setDailyGoal({
    required String profileId,
    required int targetMl,
    required String effectiveFromDateKey,
  }) async {
    final err = HydrationCalculator.validateGoalMl(targetMl);
    if (err != null) throw HydrationFailure(err);

    await _db.transaction(() async {
      final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
      final existing =
          await (_db.select(_db.hydrationGoalHistory)..where(
                ($HydrationGoalHistoryTable tbl) =>
                    tbl.profileId.equals(profileId) &
                    tbl.effectiveFromDateKey.equals(effectiveFromDateKey),
              ))
              .getSingleOrNull();

      if (existing != null) {
        await (_db.update(_db.hydrationGoalHistory)..where(
              ($HydrationGoalHistoryTable tbl) => tbl.id.equals(existing.id),
            ))
            .write(
              HydrationGoalHistoryCompanion(
                targetMl: Value(targetMl),
                createdAt: Value(nowMs),
              ),
            );
      } else {
        await _db
            .into(_db.hydrationGoalHistory)
            .insert(
              HydrationGoalHistoryCompanion.insert(
                id: _uuid.v4(),
                profileId: profileId,
                effectiveFromDateKey: effectiveFromDateKey,
                targetMl: targetMl,
                createdAt: nowMs,
              ),
            );
      }

      // Keep profile_settings.dailyHydrationTargetMl aligned with latest goal.
      await _profiles.updateSettings(
        profileId: profileId,
        dailyHydrationTargetMl: targetMl,
      );
    });
  }

  @override
  Future<HydrationReminderConfig> getReminderConfig(String profileId) async {
    final row =
        await (_db.select(_db.hydrationReminderSettings)..where(
              ($HydrationReminderSettingsTable tbl) =>
                  tbl.profileId.equals(profileId),
            ))
            .getSingleOrNull();
    if (row == null) return const HydrationReminderConfig();
    return HydrationReminderConfig(
      enabled: row.enabled,
      startMinute: row.startMinute,
      endMinute: row.endMinute,
      frequencyMinutes: row.frequencyMinutes,
      weekdaysMask: row.weekdaysMask,
      quietHoursStartMin: row.quietHoursStartMin,
      quietHoursEndMin: row.quietHoursEndMin,
      lastTimezoneOffsetMin: row.lastTimezoneOffsetMin,
    );
  }

  @override
  Future<void> saveReminderConfig({
    required String profileId,
    required HydrationReminderConfig config,
  }) async {
    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    await _db
        .into(_db.hydrationReminderSettings)
        .insertOnConflictUpdate(
          HydrationReminderSettingsCompanion.insert(
            profileId: profileId,
            enabled: Value(config.enabled),
            startMinute: Value(config.startMinute),
            endMinute: Value(config.endMinute),
            frequencyMinutes: Value(config.frequencyMinutes),
            weekdaysMask: Value(config.weekdaysMask),
            quietHoursStartMin: Value(config.quietHoursStartMin),
            quietHoursEndMin: Value(config.quietHoursEndMin),
            lastTimezoneOffsetMin: Value(config.lastTimezoneOffsetMin),
            updatedAt: nowMs,
          ),
        );
  }
}
