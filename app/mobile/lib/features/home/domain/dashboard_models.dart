/// Availability state for a single dashboard metric or pillar.
enum DashboardMetricState {
  /// Real persisted records were used to compute this value.
  available,

  /// Rest day explicitly configured on the Discipline Calendar (never penalized).
  restDay,

  /// The feature exists in schema, but this profile has no records yet today.
  noData,

  /// Meaningful progress cannot be calculated without plan/target configuration.
  unavailable,
}

/// Transparent, deterministic progress readout for a single dashboard metric.
///
/// [fraction] is strictly `null` whenever no honest ratio can be computed
/// (no data, unconfigured target/plan, or planned rest day). Values are capped
/// to `[0.0, 1.0]` so excessive intake or overtraining is never rewarded.
class DashboardMetricProgress {
  const DashboardMetricProgress({
    required this.label,
    required this.state,
    required this.summaryText,
    this.fraction,
    this.detailText,
  });

  final String label;
  final DashboardMetricState state;
  final double? fraction;
  final String summaryText;
  final String? detailText;

  bool get hasCalculableFraction =>
      state == DashboardMetricState.available && fraction != null;
}

/// Complete immutable snapshot displayed on the ASCEND Home Dashboard.
///
/// Zero fabricated defaults: missing records stay empty (`0`, `null`, or
/// explicit `noData`/`unavailable` states).
class HomeDashboardSnapshot {
  const HomeDashboardSnapshot({
    required this.profileId,
    required this.displayName,
    required this.avatarKey,
    required this.localDateKey,
    required this.greeting,
    required this.formattedDate,
    required this.motivationMessage,
    required this.overallProgress,
    required this.nutritionProgress,
    required this.hydrationProgress,
    required this.workoutProgress,
    required this.consistencyProgress,
    required this.calculablePillarsCount,
    required this.plannedMealsCount,
    required this.consumedMealsCount,
    required this.hydrationEntryCount,
    required this.hydrationTotalMl,
    required this.hydrationTargetMl,
    required this.volumeUnit,
    required this.workoutCount,
    required this.completedWorkoutCount,
    required this.sleepEntryCount,
    required this.latestSleepDurationMin,
    required this.reflectionCount,
    required this.isRestDay,
    required this.calendarEntryCount,
    required this.calendarActivitySummary,
    required this.unlockedAchievementsCount,
    required this.totalTrackedAchievementsCount,
  });

  final String profileId;
  final String displayName;
  final String avatarKey;
  final String localDateKey;
  final String greeting;
  final String formattedDate;
  final String motivationMessage;

  final DashboardMetricProgress overallProgress;
  final DashboardMetricProgress nutritionProgress;
  final DashboardMetricProgress hydrationProgress;
  final DashboardMetricProgress workoutProgress;
  final DashboardMetricProgress consistencyProgress;
  final int calculablePillarsCount;

  // Nutrition
  final int plannedMealsCount;
  final int consumedMealsCount;

  // Hydration
  final int hydrationEntryCount;
  final int hydrationTotalMl;
  final int hydrationTargetMl;
  final String volumeUnit;

  // Workouts
  final int workoutCount;
  final int completedWorkoutCount;

  // Sleep & Reflection
  final int sleepEntryCount;
  final int? latestSleepDurationMin;
  final int reflectionCount;

  // Discipline Calendar
  final bool isRestDay;
  final int calendarEntryCount;
  final String? calendarActivitySummary;

  // Achievements
  final int unlockedAchievementsCount;
  final int totalTrackedAchievementsCount;

  bool get isCompletelyEmpty =>
      plannedMealsCount == 0 &&
      consumedMealsCount == 0 &&
      hydrationEntryCount == 0 &&
      workoutCount == 0 &&
      sleepEntryCount == 0 &&
      reflectionCount == 0 &&
      calendarEntryCount == 0 &&
      unlockedAchievementsCount == 0;
}

/// Pure helpers for date keys, greetings, original ASCEND motivation copy,
/// and deterministic safe progress calculations.
abstract final class DashboardCalculator {
  /// Original, calm, health-safe ASCEND motivational lines.
  /// No copyrighted anime quotes, no shame, no extreme deficit/overtraining.
  static const List<String> _originalMessages = <String>[
    'Steady habits build lasting strength. One clear step at a time.',
    'Fuel well, hydrate calmly, and respect your recovery days.',
    'Progress is measured in consistency, never extremes.',
    'Small honest logs today make tomorrow easier to plan.',
    'Rest is part of the plan — recovery lets hard work stick.',
    'Focus on what is sustainable for you this week.',
    'Show up with patience and leave perfection behind.',
  ];

  /// Formats [dt] into `YYYY-MM-DD` matching repository `localDateKey` schema.
  static String toLocalDateKey(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Human-friendly date header without external intl dependency.
  static String formatReadableDate(DateTime dt) {
    const weekdays = <String>[
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    const months = <String>[
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final weekday = weekdays[(dt.weekday - 1).clamp(0, 6)];
    final month = months[(dt.month - 1).clamp(0, 11)];
    return '$weekday, ${dt.day} $month ${dt.year}';
  }

  /// Time-appropriate greeting in plain language.
  static String greetingForHour(int hour) {
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  /// Deterministic daily original ASCEND line indexed by day-of-year.
  static String dailyMotivation(DateTime dt) {
    final daySeed = dt.year * 372 + dt.month * 31 + dt.day;
    return _originalMessages[daySeed.abs() % _originalMessages.length];
  }

  /// Formats ml cleanly into either `ml` or `oz` for display only.
  static String formatVolume(int amountMl, String volumeUnit) {
    if (volumeUnit == 'oz') {
      final oz = amountMl / 29.5735;
      return '${oz.toStringAsFixed(oz >= 10 ? 0 : 1)} oz';
    }
    return '$amountMl ml';
  }

  /// Formats sleep duration minutes safely (e.g. `7h 30m`).
  static String formatSleepMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

  /// Computes honest, safety-capped Nutrition progress.
  /// Never invents calorie percentages or rewards undereating.
  ///
  /// [totalScheduledMeals] represents `planned + consumed` meal records for
  /// the day so marking a planned meal consumed moves `0/2 -> 1/2 -> 2/2`.
  static DashboardMetricProgress computeNutrition({
    required int plannedMealsCount,
    required int consumedMealsCount,
  }) {
    final total = plannedMealsCount + consumedMealsCount;
    if (total == 0) {
      return const DashboardMetricProgress(
        label: 'Nutrition',
        state: DashboardMetricState.noData,
        summaryText: 'No meals logged',
      );
    }
    if (plannedMealsCount == 0 && consumedMealsCount > 0) {
      return DashboardMetricProgress(
        label: 'Nutrition',
        state: DashboardMetricState.unavailable,
        summaryText: '$consumedMealsCount consumed',
        detailText: 'No remaining planned meals today',
      );
    }
    final ratio = (consumedMealsCount / total).clamp(0.0, 1.0);
    return DashboardMetricProgress(
      label: 'Nutrition',
      state: DashboardMetricState.available,
      fraction: ratio,
      summaryText: '$consumedMealsCount of $total meals',
    );
  }

  /// Computes honest, safety-capped Hydration progress.
  /// Never rewards drinking beyond the configured daily target.
  static DashboardMetricProgress computeHydration({
    required int entryCount,
    required int totalMl,
    required int targetMl,
    required String volumeUnit,
  }) {
    if (targetMl <= 0) {
      return const DashboardMetricProgress(
        label: 'Hydration',
        state: DashboardMetricState.unavailable,
        summaryText: 'Target not set',
      );
    }
    if (entryCount == 0 || totalMl <= 0) {
      return DashboardMetricProgress(
        label: 'Hydration',
        state: DashboardMetricState.noData,
        summaryText: 'No logs yet',
        detailText: 'Target: ${formatVolume(targetMl, volumeUnit)}',
      );
    }
    final ratio = (totalMl / targetMl).clamp(0.0, 1.0);
    final isAboveSafetyNote = totalMl > (targetMl * 1.5);
    return DashboardMetricProgress(
      label: 'Hydration',
      state: DashboardMetricState.available,
      fraction: ratio,
      summaryText:
          '${formatVolume(totalMl, volumeUnit)} / '
          '${formatVolume(targetMl, volumeUnit)}',
      detailText: isAboveSafetyNote ? 'Above daily target' : null,
    );
  }

  /// Computes honest Workout progress while respecting planned rest days.
  static DashboardMetricProgress computeWorkouts({
    required int workoutCount,
    required int completedCount,
    required bool isRestDay,
  }) {
    if (isRestDay && workoutCount == 0) {
      return const DashboardMetricProgress(
        label: 'Workouts',
        state: DashboardMetricState.restDay,
        summaryText: 'Planned rest day',
        detailText: 'Recovery counts',
      );
    }
    if (workoutCount == 0) {
      return const DashboardMetricProgress(
        label: 'Workouts',
        state: DashboardMetricState.noData,
        summaryText: 'No workouts yet',
      );
    }
    final ratio = (completedCount / workoutCount).clamp(0.0, 1.0);
    return DashboardMetricProgress(
      label: 'Workouts',
      state: DashboardMetricState.available,
      fraction: ratio,
      summaryText: '$completedCount of $workoutCount done',
    );
  }

  /// Computes honest Consistency progress from Discipline Calendar entries.
  static DashboardMetricProgress computeConsistency({
    required int calendarEntryCount,
    required int completedCalendarCount,
    required bool isRestDay,
  }) {
    if (isRestDay) {
      return const DashboardMetricProgress(
        label: 'Consistency',
        state: DashboardMetricState.restDay,
        summaryText: 'Rest day',
        detailText: 'Not penalized',
      );
    }
    if (calendarEntryCount == 0) {
      return const DashboardMetricProgress(
        label: 'Consistency',
        state: DashboardMetricState.unavailable,
        summaryText: 'Not configured',
      );
    }
    final ratio = (completedCalendarCount / calendarEntryCount).clamp(0.0, 1.0);
    return DashboardMetricProgress(
      label: 'Consistency',
      state: DashboardMetricState.available,
      fraction: ratio,
      summaryText: '$completedCalendarCount of $calendarEntryCount planned',
    );
  }

  /// Aggregates overall daily progress strictly from pillars with real
  /// calculable fractions. Rest days and unconfigured pillars are excluded
  /// from the denominator so missing features never produce fake scores.
  static ({DashboardMetricProgress overall, int calculableCount})
  computeOverall(List<DashboardMetricProgress> pillars) {
    final calculable = pillars
        .where((DashboardMetricProgress p) => p.hasCalculableFraction)
        .toList(growable: false);
    if (calculable.isEmpty) {
      final hasRestDay = pillars.any(
        (DashboardMetricProgress p) => p.state == DashboardMetricState.restDay,
      );
      return (
        overall: DashboardMetricProgress(
          label: 'Overall',
          state: hasRestDay
              ? DashboardMetricState.restDay
              : DashboardMetricState.unavailable,
          summaryText: hasRestDay ? 'Rest day' : 'Not enough data yet',
          detailText: hasRestDay
              ? 'Recovery is honored — no progress penalty'
              : 'Log activity once tracking modules launch',
        ),
        calculableCount: 0,
      );
    }

    final sum = calculable.fold<double>(
      0,
      (double acc, DashboardMetricProgress p) => acc + (p.fraction ?? 0),
    );
    final avg = (sum / calculable.length).clamp(0.0, 1.0);
    final pct = (avg * 100).round();
    return (
      overall: DashboardMetricProgress(
        label: 'Overall',
        state: DashboardMetricState.available,
        fraction: avg,
        summaryText: '$pct%',
        detailText:
            'Based on ${calculable.length} of ${pillars.length} areas with data',
      ),
      calculableCount: calculable.length,
    );
  }
}
