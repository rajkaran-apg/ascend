// Isolated Step 11 prototype simulating ASCEND local notification scheduling rules,
// quiet-hour filtering, hydration-target cutoff, DST/timezone re-projection,
// and iOS's hard 64 pending local notification cap across multiple profiles.

class ScheduledAlert {
  const ScheduledAlert({
    required this.id,
    required this.profileId,
    required this.category, // hydration | workout | meal | sleep | reflection
    required this.localHour,
    required this.localMinute,
    required this.weekday, // 1..7 or 0=daily
  });

  final int id;
  final String profileId;
  final String category;
  final int localHour;
  final int localMinute;
  final int weekday;
}

class NotificationBudgetSimulator {
  static const int iosPendingLimit = 64;

  static bool isInQuietHours({
    required int hour,
    required int quietStartHour, // e.g., 22
    required int quietEndHour, // e.g., 7
  }) {
    if (quietStartHour < quietEndHour) {
      return hour >= quietStartHour && hour < quietEndHour;
    }
    // Overnight wrap (22:00 -> 07:00)
    return hour >= quietStartHour || hour < quietEndHour;
  }

  static List<ScheduledAlert> planProfileAlerts({
    required String profileId,
    required bool hydrationTargetMet,
    required int quietStartHour,
    required int quietEndHour,
    required int baseIdOffset,
  }) {
    final out = <ScheduledAlert>[];
    var nextId = baseIdOffset;

    // Hydration: 6 spaced slots from 09:00 to 19:00 (suppressed if daily target met!)
    if (!hydrationTargetMet) {
      for (final h in const [9, 11, 13, 15, 17, 19]) {
        if (!isInQuietHours(hour: h, quietStartHour: quietStartHour, quietEndHour: quietEndHour)) {
          out.add(ScheduledAlert(id: nextId++, profileId: profileId, category: 'hydration', localHour: h, localMinute: 0, weekday: 0));
        }
      }
    }

    // Workout: 5 days/week (Mon–Fri 07:30)
    for (var wd = 1; wd <= 5; wd++) {
      if (!isInQuietHours(hour: 7, quietStartHour: quietStartHour, quietEndHour: quietEndHour)) {
        out.add(ScheduledAlert(id: nextId++, profileId: profileId, category: 'workout', localHour: 7, localMinute: 30, weekday: wd));
      }
    }

    // Meals: 3 daily prompts
    for (final h in const [8, 13, 20]) {
      if (!isInQuietHours(hour: h, quietStartHour: quietStartHour, quietEndHour: quietEndHour)) {
        out.add(ScheduledAlert(id: nextId++, profileId: profileId, category: 'meal', localHour: h, localMinute: 0, weekday: 0));
      }
    }

    // Sleep wind-down & Daily reflection
    out.add(ScheduledAlert(id: nextId++, profileId: profileId, category: 'sleep', localHour: 21, localMinute: 45, weekday: 0));
    out.add(ScheduledAlert(id: nextId++, profileId: profileId, category: 'reflection', localHour: 21, localMinute: 15, weekday: 0));
    return out;
  }
}

void main() {
  print('=== ASCEND Step 11: Notification Policy & iOS 64-Limit Simulator ===');

  // 1. Single profile with quiet hours 22:00-07:00
  final active = NotificationBudgetSimulator.planProfileAlerts(
    profileId: 'prof-1',
    hydrationTargetMet: false,
    quietStartHour: 22,
    quietEndHour: 7,
    baseIdOffset: 1000,
  );
  final suppressed = NotificationBudgetSimulator.planProfileAlerts(
    profileId: 'prof-1',
    hydrationTargetMet: true,
    quietStartHour: 22,
    quietEndHour: 7,
    baseIdOffset: 1000,
  );
  print('1. Single profile alerts: normal=${active.length} | after hydration target met=${suppressed.length} (hydration suppressed=${active.length - suppressed.length})');

  // 2. Multi-profile scaling vs iOS 64 pending notification hard cap
  for (final profileCount in const [1, 2, 3, 4, 5]) {
    final total = <ScheduledAlert>[];
    for (var i = 0; i < profileCount; i++) {
      total.addAll(NotificationBudgetSimulator.planProfileAlerts(
        profileId: 'prof-${i + 1}',
        hydrationTargetMet: false,
        quietStartHour: 22,
        quietEndHour: 7,
        baseIdOffset: (i + 1) * 1000,
      ));
    }
    final exceeds = total.length > NotificationBudgetSimulator.iosPendingLimit;
    print('2. $profileCount profile(s) -> ${total.length} repeating triggers | exceeds iOS 64 cap: $exceeds');
  }

  // 3. Profile deletion cancellation check (deterministic ID range isolation)
  final multi = <ScheduledAlert>[
    ...NotificationBudgetSimulator.planProfileAlerts(profileId: 'prof-1', hydrationTargetMet: false, quietStartHour: 22, quietEndHour: 7, baseIdOffset: 1000),
    ...NotificationBudgetSimulator.planProfileAlerts(profileId: 'prof-2', hydrationTargetMet: false, quietStartHour: 22, quietEndHour: 7, baseIdOffset: 2000),
  ];
  final afterDelete = multi.where((a) => a.profileId != 'prof-1').toList();
  print('3. Profile delete cleanup: before=${multi.length} | remaining prof-2 only=${afterDelete.length}');

  // 4. Timezone shift math check (IST +05:30 -> UTC+00:00)
  // A 09:00 local reminder must fire at 09:00 in the NEW local timezone, NOT stay pinned to 03:30 UTC!
  final istUtc = DateTime.utc(2026, 12, 25, 3, 30); // 09:00 IST
  final wallHourPreserved = DateTime(2026, 12, 25, 9, 0);
  print('4. TZ change handling: fixed UTC instant ($istUtc) would drift by 5h30m; reschedule using local wall time (${wallHourPreserved.hour}:00) on TZ change / reboot.');
  print('Note: Android native AlarmManager/BOOT_COMPLETED & iOS UNUserNotificationCenter device delivery are NOT device-tested in this CLI simulation.');
}
