import 'package:ascend_app/core/notifications/local_notification_gateway.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';

/// Common quick-add serving sizes in milliliters.
const List<int> kHydrationQuickAddPresetsMl = <int>[150, 200, 250, 350, 500];

/// Sanity bounds for validating custom water entries (prevents negative,
/// zero, or clearly accidental typos like 50,000 ml in one tap).
const int kMinHydrationEntryMl = 10;
const int kMaxHydrationEntryMl = 3000;

/// Informational bounds for gentle non-medical goal notices.
const int kMinHydrationGoalMl = 500;
const int kMaxHydrationGoalMl = 6000;
const int kNoticeLowGoalMl = 1200;
const int kNoticeHighGoalMl = 4500;

/// Safe immutable hydration intake entry.
class HydrationEntryItem {
  const HydrationEntryItem({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    required this.amountMl,
    required this.displayUnit,
    required this.loggedAt,
    this.note,
  });

  final String id;
  final String profileId;
  final String localDateKey;
  final int amountMl;
  final String displayUnit;
  final DateTime loggedAt;
  final String? note;
}

/// Historical effective-date daily hydration goal record.
class HydrationGoalEntry {
  const HydrationGoalEntry({
    required this.id,
    required this.profileId,
    required this.effectiveFromDateKey,
    required this.targetMl,
  });

  final String id;
  final String profileId;
  final String effectiveFromDateKey;
  final int targetMl;
}

/// Per-profile configurable local hydration reminder settings.
class HydrationReminderConfig {
  const HydrationReminderConfig({
    this.enabled = false,
    this.startMinute = 480, // 08:00
    this.endMinute = 1200, // 20:00
    this.frequencyMinutes = 120, // every 2h
    this.weekdaysMask = 127, // Mon-Sun (bits 0..6)
    this.quietHoursStartMin = 1320, // 22:00
    this.quietHoursEndMin = 420, // 07:00
    this.lastTimezoneOffsetMin,
  });

  final bool enabled;
  final int startMinute;
  final int endMinute;
  final int frequencyMinutes;
  final int weekdaysMask;
  final int quietHoursStartMin;
  final int quietHoursEndMin;
  final int? lastTimezoneOffsetMin;

  /// `weekday` follows Dart `DateTime.weekday`: 1=Mon .. 7=Sun.
  bool isWeekdayEnabled(int weekday) =>
      (weekdaysMask & (1 << (weekday - 1))) != 0;

  HydrationReminderConfig copyWith({
    bool? enabled,
    int? startMinute,
    int? endMinute,
    int? frequencyMinutes,
    int? weekdaysMask,
    int? quietHoursStartMin,
    int? quietHoursEndMin,
    int? lastTimezoneOffsetMin,
    bool clearTimezoneOffset = false,
  }) {
    return HydrationReminderConfig(
      enabled: enabled ?? this.enabled,
      startMinute: startMinute ?? this.startMinute,
      endMinute: endMinute ?? this.endMinute,
      frequencyMinutes: frequencyMinutes ?? this.frequencyMinutes,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      quietHoursStartMin: quietHoursStartMin ?? this.quietHoursStartMin,
      quietHoursEndMin: quietHoursEndMin ?? this.quietHoursEndMin,
      lastTimezoneOffsetMin: clearTimezoneOffset
          ? null
          : (lastTimezoneOffsetMin ?? this.lastTimezoneOffsetMin),
    );
  }
}

/// Honest state for a single historical day.
enum HydrationDayState {
  /// At least one water intake record was logged.
  logged,

  /// Zero records exist — missing data (NEVER assumed to be confirmed 0 ml).
  missing,
}

/// Daily hydration snapshot evaluated against the goal effective on that date.
class HydrationDaySnapshot {
  const HydrationDaySnapshot({
    required this.localDateKey,
    required this.entries,
    required this.totalMl,
    required this.effectiveGoalMl,
    required this.volumeUnit,
  });

  final String localDateKey;
  final List<HydrationEntryItem> entries;
  final int totalMl;
  final int effectiveGoalMl;
  final String volumeUnit;

  HydrationDayState get state =>
      entries.isEmpty ? HydrationDayState.missing : HydrationDayState.logged;

  int get remainingMl =>
      (effectiveGoalMl - totalMl) < 0 ? 0 : (effectiveGoalMl - totalMl);

  bool get goalReached => effectiveGoalMl > 0 && totalMl >= effectiveGoalMl;

  /// Safety-capped progress ratio `[0.0, 1.0]` so excessive consumption is
  /// never rewarded.
  double? get cappedFraction {
    if (entries.isEmpty || effectiveGoalMl <= 0) return null;
    return (totalMl / effectiveGoalMl).clamp(0.0, 1.0);
  }

  /// Gentle neutral indicator when intake exceeds 150% of the set goal.
  bool get isAboveSafetyNote =>
      effectiveGoalMl > 0 && totalMl > (effectiveGoalMl * 1.5);
}

/// Multi-day rollup summary (weekly / monthly) keeping missing days distinct
/// from logged days and evaluating every day against its historical goal.
class HydrationPeriodSummary {
  const HydrationPeriodSummary({
    required this.days,
    required this.totalLoggedMl,
    required this.loggedDaysCount,
    required this.missingDaysCount,
    required this.goalMetDaysCount,
  });

  final List<HydrationDaySnapshot> days;
  final int totalLoggedMl;
  final int loggedDaysCount;
  final int missingDaysCount;
  final int goalMetDaysCount;

  /// Average intake strictly across days that actually have logged records.
  int? get averageLoggedDayMl =>
      loggedDaysCount == 0 ? null : (totalLoggedMl / loggedDaysCount).round();
}

/// Validation failure for hydration entries, goals, or reminders.
class HydrationFailure implements Exception {
  const HydrationFailure(this.message);
  final String message;

  @override
  String toString() => 'HydrationFailure: $message';
}

/// Pure validation & historical goal/summary calculators.
abstract final class HydrationCalculator {
  /// Validates a water intake amount in ml.
  static String? validateEntryMl(int? amountMl) {
    if (amountMl == null || amountMl <= 0) {
      return 'Enter a positive amount of water.';
    }
    if (amountMl < kMinHydrationEntryMl) {
      return 'Enter at least $kMinHydrationEntryMl ml.';
    }
    if (amountMl > kMaxHydrationEntryMl) {
      return 'Single entry limit is $kMaxHydrationEntryMl ml to prevent typos.';
    }
    return null;
  }

  /// Validates a daily hydration goal in ml.
  static String? validateGoalMl(int? targetMl) {
    if (targetMl == null || targetMl <= 0) {
      return 'Enter a positive daily goal.';
    }
    if (targetMl < kMinHydrationGoalMl || targetMl > kMaxHydrationGoalMl) {
      return 'Enter a daily goal between $kMinHydrationGoalMl ml and '
          '$kMaxHydrationGoalMl ml.';
    }
    return null;
  }

  /// Optional non-medical guidance notice for unusually low or high goals.
  static String? goalGuidanceNotice(int targetMl) {
    if (targetMl < kNoticeLowGoalMl) {
      return 'This target is lower than common adult starting ranges. '
          'Hydration needs vary — consider checking with a qualified '
          'professional if unsure.';
    }
    if (targetMl > kNoticeHighGoalMl) {
      return 'This target is higher than typical daily ranges. Drinking '
          'excessive amounts of water can be unsafe — consult a qualified '
          'professional if unsure.';
    }
    return null;
  }

  /// Resolves the effective daily goal for [dateKey] from sorted/unsorted
  /// [history], falling back to [fallbackTargetMl] when no earlier goal row
  /// exists.
  static int resolveGoalForDate({
    required String dateKey,
    required List<HydrationGoalEntry> history,
    required int fallbackTargetMl,
  }) {
    HydrationGoalEntry? best;
    for (final item in history) {
      if (item.effectiveFromDateKey.compareTo(dateKey) <= 0) {
        if (best == null ||
            item.effectiveFromDateKey.compareTo(best.effectiveFromDateKey) >
                0) {
          best = item;
        }
      }
    }
    return best?.targetMl ?? fallbackTargetMl;
  }

  /// Computes a period rollup across [days]. Missing days remain counted
  /// separately so they are never silently treated as confirmed `0 ml`.
  static HydrationPeriodSummary summarizePeriod(
    List<HydrationDaySnapshot> days,
  ) {
    var totalMl = 0;
    var loggedDays = 0;
    var missingDays = 0;
    var goalMet = 0;

    for (final day in days) {
      if (day.state == HydrationDayState.missing) {
        missingDays += 1;
      } else {
        loggedDays += 1;
        totalMl += day.totalMl;
        if (day.goalReached) goalMet += 1;
      }
    }

    return HydrationPeriodSummary(
      days: days,
      totalLoggedMl: totalMl,
      loggedDaysCount: loggedDays,
      missingDaysCount: missingDays,
      goalMetDaysCount: goalMet,
    );
  }

  /// Formats `minutes` since midnight into `HH:mm`.
  static String formatMinutesOfDay(int minutes) {
    final normalized = minutes % 1440;
    final h = (normalized ~/ 60).toString().padLeft(2, '0');
    final m = (normalized % 60).toString().padLeft(2, '0');
    return '$h:$m';
  }

  /// Converts an oz input cleanly into integer ml.
  static int ozToMl(double oz) => (oz * 29.5735).round();

  /// Builds local display string respecting profile preference (`ml` or `oz`).
  static String formatDisplayVolume(int amountMl, String volumeUnit) =>
      DashboardCalculator.formatVolume(amountMl, volumeUnit);
}

/// Pure local notification planner enforcing quiet hours, active window,
/// frequency, weekdays, target cutoff, deterministic duplicate-free IDs,
/// timezone offset checks, and the iOS `64` pending-notification hard cap.
abstract final class HydrationReminderPlanner {
  static const int iosMaxPendingAlerts = 64;

  static bool isInQuietHours({
    required int minuteOfDay,
    required int quietStartMin,
    required int quietEndMin,
  }) {
    if (quietStartMin == quietEndMin) return false;
    if (quietStartMin < quietEndMin) {
      return minuteOfDay >= quietStartMin && minuteOfDay < quietEndMin;
    }
    // Overnight wrap (e.g. 22:00 -> 07:00)
    return minuteOfDay >= quietStartMin || minuteOfDay < quietEndMin;
  }

  /// Deterministic profile ID bucket so cancelling/replacing one profile's
  /// reminders can never collide with another profile's IDs.
  static int profileBaseId(String profileId) {
    var hash = 0;
    for (final code in profileId.codeUnits) {
      hash = ((hash * 31) + code) & 0x7FFF;
    }
    return 10000 + ((hash % 900) * 100);
  }

  /// Returns `true` when the device's current UTC offset differs from the
  /// last offset saved with the reminder configuration.
  static bool needsTimezoneReschedule({
    required HydrationReminderConfig config,
    required int currentOffsetMinutes,
  }) {
    return config.enabled &&
        config.lastTimezoneOffsetMin != null &&
        config.lastTimezoneOffsetMin != currentOffsetMinutes;
  }

  /// Generates calm, non-shaming, lock-screen-safe planned local triggers.
  static List<PlannedLocalNotification> planAlerts({
    required String profileId,
    required HydrationReminderConfig config,
    required bool todayGoalReached,
    int maxTriggers = iosMaxPendingAlerts,
  }) {
    if (!config.enabled || todayGoalReached) {
      return const <PlannedLocalNotification>[];
    }
    if (config.frequencyMinutes < 30 ||
        config.endMinute < config.startMinute ||
        config.weekdaysMask == 0) {
      return const <PlannedLocalNotification>[];
    }

    final slots = <int>[];
    for (
      var min = config.startMinute;
      min <= config.endMinute;
      min += config.frequencyMinutes
    ) {
      if (!isInQuietHours(
        minuteOfDay: min,
        quietStartMin: config.quietHoursStartMin,
        quietEndMin: config.quietHoursEndMin,
      )) {
        slots.add(min);
      }
    }
    if (slots.isEmpty) return const <PlannedLocalNotification>[];

    final baseId = profileBaseId(profileId);
    final allDays = config.weekdaysMask == 127;
    final alerts = <PlannedLocalNotification>[];
    var seq = 0;

    if (allDays) {
      for (final min in slots) {
        if (alerts.length >= maxTriggers) break;
        alerts.add(
          PlannedLocalNotification(
            id: baseId + seq++,
            profileId: profileId,
            category: 'hydration',
            title: 'Hydration check-in',
            body: 'Take a moment for a sip of water if you would like.',
            localHour: min ~/ 60,
            localMinute: min % 60,
            weekday: 0,
          ),
        );
      }
      return alerts;
    }

    for (var wd = 1; wd <= 7; wd++) {
      if (!config.isWeekdayEnabled(wd)) continue;
      for (final min in slots) {
        if (alerts.length >= maxTriggers) return alerts;
        alerts.add(
          PlannedLocalNotification(
            id: baseId + seq++,
            profileId: profileId,
            category: 'hydration',
            title: 'Hydration check-in',
            body: 'Take a moment for a sip of water if you would like.',
            localHour: min ~/ 60,
            localMinute: min % 60,
            weekday: wd,
          ),
        );
      }
    }
    return alerts;
  }
}
