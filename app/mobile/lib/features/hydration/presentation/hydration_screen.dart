import 'dart:async';

import 'package:ascend_app/app/theme/app_colors.dart';
import 'package:ascend_app/core/notifications/local_notification_gateway.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
import 'package:ascend_app/features/hydration/presentation/widgets/hydration_sheets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Complete offline-first Hydration screen (intake, history, goals, and
/// configurable local reminders).
class HydrationScreen extends ConsumerStatefulWidget {
  const HydrationScreen({super.key});

  @override
  ConsumerState<HydrationScreen> createState() => _HydrationScreenState();
}

class _HydrationScreenState extends ConsumerState<HydrationScreen> {
  int _historyDays = 7;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Today', icon: Icon(Icons.water_drop_outlined)),
              Tab(text: 'History', icon: Icon(Icons.bar_chart_outlined)),
              Tab(text: 'Goals & Alerts', icon: Icon(Icons.tune)),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                const _TodayHydrationTab(),
                _HistoryHydrationTab(
                  dayCount: _historyDays,
                  onChangeRange: (int d) => setState(() => _historyDays = d),
                ),
                const _GoalsAndRemindersTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayHydrationTab extends ConsumerWidget {
  const _TodayHydrationTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(hydrationSelectedDateProvider);
    final now = ref.watch(dashboardClockProvider)();
    final today = DateTime(now.year, now.month, now.day);
    final isToday = selectedDate == today;
    final dayAsync = ref.watch(hydrationDayProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(hydrationDayProvider);
        await ref.read(hydrationDayProvider.future);
      },
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Date switcher
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  IconButton(
                    tooltip: 'Previous day',
                    onPressed: () => ref
                        .read(hydrationSelectedDateProvider.notifier)
                        .shiftDays(-1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          isToday
                              ? 'Today'
                              : DashboardCalculator.formatReadableDate(
                                  selectedDate,
                                ),
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (isToday)
                          Text(
                            DashboardCalculator.formatReadableDate(
                              selectedDate,
                            ),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Next day',
                    onPressed: isToday
                        ? null
                        : () => ref
                              .read(hydrationSelectedDateProvider.notifier)
                              .shiftDays(1),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          dayAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, _) => Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Could not load hydration data locally.',
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: () => ref.invalidate(hydrationDayProvider),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
            data: (HydrationDaySnapshot? snap) {
              if (snap == null) {
                return const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Select an unlocked local profile first.'),
                  ),
                );
              }

              final glassBg = isDark
                  ? AppColors.midnightSurface.withValues(alpha: 0.92)
                  : colors.primary.withValues(alpha: 0.05);
              final glassBorder = isDark
                  ? AppColors.electricBlueLight.withValues(alpha: 0.35)
                  : AppColors.electricBlue.withValues(alpha: 0.25);

              final unit = snap.volumeUnit;
              final consumedText = HydrationCalculator.formatDisplayVolume(
                snap.totalMl,
                unit,
              );
              final goalText = HydrationCalculator.formatDisplayVolume(
                snap.effectiveGoalMl,
                unit,
              );
              final remainingText = HydrationCalculator.formatDisplayVolume(
                snap.remainingMl,
                unit,
              );

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    container: true,
                    label:
                        'Hydration progress: $consumedText of $goalText consumed',
                    child: Container(
                      decoration: BoxDecoration(
                        color: glassBg,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: glassBorder),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            consumedText,
                            style: theme.textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Daily goal: $goalText · '
                            '${snap.goalReached ? 'Goal reached' : '$remainingText remaining'}',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: snap.cappedFraction ?? 0,
                              minHeight: 10,
                              backgroundColor: colors.outline.withValues(
                                alpha: 0.35,
                              ),
                              color: colors.primary,
                            ),
                          ),
                          if (snap.isAboveSafetyNote) ...[
                            const SizedBox(height: 10),
                            Text(
                              'Above your daily target. Avoid forcing extra '
                              'water — listen to your body.',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.secondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Quick add', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final ml in kHydrationQuickAddPresetsMl)
                        ActionChip(
                          avatar: const Icon(Icons.add, size: 18),
                          label: Text(
                            HydrationCalculator.formatDisplayVolume(ml, unit),
                          ),
                          onPressed: () async {
                            final t = DateTime(
                              selectedDate.year,
                              selectedDate.month,
                              selectedDate.day,
                              now.hour,
                              now.minute,
                            );
                            await ref
                                .read(hydrationControllerProvider)
                                .addWater(
                                  amountMl: ml,
                                  displayUnit: unit,
                                  loggedAt: t,
                                );
                          },
                        ),
                      FilledButton.tonalIcon(
                        onPressed: () async {
                          final res = await showHydrationEntrySheet(
                            context,
                            baseDate: selectedDate,
                            preferredUnit: unit,
                          );
                          if (res != null) {
                            await ref
                                .read(hydrationControllerProvider)
                                .addWater(
                                  amountMl: res.amountMl,
                                  displayUnit: unit,
                                  loggedAt: res.loggedAt,
                                  note: res.note,
                                );
                          }
                        },
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        label: const Text('Custom'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    isToday ? 'Today’s logs' : 'Logged entries',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (snap.entries.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'No water records logged for this date yet.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    )
                  else
                    for (final entry in snap.entries) ...[
                      Card(
                        child: ListTile(
                          leading: Icon(
                            Icons.water_drop,
                            color: colors.primary,
                          ),
                          title: Text(
                            HydrationCalculator.formatDisplayVolume(
                              entry.amountMl,
                              unit,
                            ),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            entry.note == null
                                ? TimeOfDay.fromDateTime(entry.loggedAt)
                                      .format(context)
                                : '${TimeOfDay.fromDateTime(entry.loggedAt).format(context)} · ${entry.note}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: 'Edit entry',
                                icon: const Icon(Icons.edit_outlined),
                                onPressed: () async {
                                  final res = await showHydrationEntrySheet(
                                    context,
                                    baseDate: selectedDate,
                                    preferredUnit: unit,
                                    existing: entry,
                                  );
                                  if (res != null) {
                                    await ref
                                        .read(hydrationControllerProvider)
                                        .updateWater(
                                          entryId: entry.id,
                                          amountMl: res.amountMl,
                                          loggedAt: res.loggedAt,
                                          note: res.note,
                                        );
                                  }
                                },
                              ),
                              IconButton(
                                tooltip: 'Delete entry',
                                icon: Icon(
                                  Icons.delete_outline,
                                  color: colors.error,
                                ),
                                onPressed: () => ref
                                    .read(hydrationControllerProvider)
                                    .deleteWater(entry.id),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _HistoryHydrationTab extends ConsumerWidget {
  const _HistoryHydrationTab({
    required this.dayCount,
    required this.onChangeRange,
  });

  final int dayCount;
  final ValueChanged<int> onChangeRange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(hydrationPeriodSummaryProvider(dayCount));
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Wrap(
          spacing: 8,
          children: [
            ChoiceChip(
              label: const Text('7 days'),
              selected: dayCount == 7,
              onSelected: (_) => onChangeRange(7),
            ),
            ChoiceChip(
              label: const Text('30 days'),
              selected: dayCount == 30,
              onSelected: (_) => onChangeRange(30),
            ),
          ],
        ),
        const SizedBox(height: 14),
        summaryAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => const Text('Unable to load hydration history.'),
          data: (HydrationPeriodSummary? summary) {
            if (summary == null) {
              return const Text('Select a profile to view history.');
            }
            final unit = summary.days.isEmpty
                ? 'ml'
                : summary.days.first.volumeUnit;
            final avgText = summary.averageLoggedDayMl == null
                ? '—'
                : HydrationCalculator.formatDisplayVolume(
                    summary.averageLoggedDayMl!,
                    unit,
                  );

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 12,
                      children: [
                        _SummaryStat(
                          label: 'Total logged',
                          value: HydrationCalculator.formatDisplayVolume(
                            summary.totalLoggedMl,
                            unit,
                          ),
                        ),
                        _SummaryStat(
                          label: 'Avg (logged days)',
                          value: avgText,
                        ),
                        _SummaryStat(
                          label: 'Goal met',
                          value:
                              '${summary.goalMetDaysCount} / ${summary.loggedDaysCount}',
                        ),
                        _SummaryStat(
                          label: 'Days w/ no data',
                          value: '${summary.missingDaysCount}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Historical completion uses the goal effective on each date. '
                  'Days without records are shown as missing data, not zero intake.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                for (final day in summary.days.reversed) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  day.localDateKey,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                day.state == HydrationDayState.missing
                                    ? 'No records (goal ${HydrationCalculator.formatDisplayVolume(day.effectiveGoalMl, unit)})'
                                    : '${HydrationCalculator.formatDisplayVolume(day.totalMl, unit)} / '
                                          '${HydrationCalculator.formatDisplayVolume(day.effectiveGoalMl, unit)}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: day.state == HydrationDayState.missing
                                      ? colors.onSurfaceVariant
                                      : colors.onSurface,
                                ),
                              ),
                            ],
                          ),
                          if (day.state == HydrationDayState.logged) ...[
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: day.cappedFraction ?? 0,
                                minHeight: 6,
                                backgroundColor: colors.outline.withValues(
                                  alpha: 0.35,
                                ),
                                color: day.goalReached
                                    ? colors.primary
                                    : colors.secondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(label, style: theme.textTheme.labelSmall),
      ],
    );
  }
}

class _GoalsAndRemindersTab extends ConsumerStatefulWidget {
  const _GoalsAndRemindersTab();

  @override
  ConsumerState<_GoalsAndRemindersTab> createState() =>
      _GoalsAndRemindersTabState();
}

class _GoalsAndRemindersTabState extends ConsumerState<_GoalsAndRemindersTab> {
  final _goalCtrl = TextEditingController();
  String? _goalError;
  String? _goalNotice;
  String? _permissionBanner;
  bool _initializedGoal = false;

  @override
  void dispose() {
    _goalCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveGoal() async {
    final parsed = int.tryParse(_goalCtrl.text.trim());
    final err = HydrationCalculator.validateGoalMl(parsed);
    if (err != null) {
      setState(() => _goalError = err);
      return;
    }
    setState(() {
      _goalError = null;
      _goalNotice = HydrationCalculator.goalGuidanceNotice(parsed!);
    });
    await ref.read(hydrationControllerProvider).updateDailyGoal(parsed!);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Daily goal updated to $parsed ml.')),
      );
    }
  }

  Future<void> _updateReminder(HydrationReminderConfig next) async {
    final status = await ref
        .read(hydrationControllerProvider)
        .saveReminderSettings(next);
    if (!mounted) return;
    if (status == NotificationPermissionStatus.denied ||
        status == NotificationPermissionStatus.permanentlyDenied) {
      setState(() {
        _permissionBanner =
            'Notification permission is denied. Reminders remain off; you can '
            'enable permission in device settings later.';
      });
    } else {
      setState(() => _permissionBanner = null);
    }
  }

  Future<void> _pickMinute(int currentMin, ValueChanged<int> onSelected) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: currentMin ~/ 60, minute: currentMin % 60),
    );
    if (picked != null && mounted) {
      onSelected(picked.hour * 60 + picked.minute);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dayAsync = ref.watch(hydrationDayProvider);
    final configAsync = ref.watch(hydrationReminderConfigProvider);
    final gateway = ref.watch(localNotificationGatewayProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    dayAsync.whenData((HydrationDaySnapshot? snap) {
      if (!_initializedGoal && snap != null) {
        _goalCtrl.text = '${snap.effectiveGoalMl}';
        _goalNotice = HydrationCalculator.goalGuidanceNotice(
          snap.effectiveGoalMl,
        );
        _initializedGoal = true;
      }
    });

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Daily hydration goal', style: theme.textTheme.titleLarge),
                const SizedBox(height: 6),
                Text(
                  'Hydration needs vary by individual, activity, climate, and '
                  'health circumstances. Adjust your target freely; ASCEND '
                  'never automatically increases goals after workouts or makes '
                  'medical recommendations.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _goalCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Daily goal (ml)',
                    border: OutlineInputBorder(),
                  ),
                ),
                if (_goalError != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _goalError!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.error,
                    ),
                  ),
                ],
                if (_goalNotice != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _goalNotice!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.secondary,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _saveGoal,
                  child: const Text('Save goal for today & future'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        configAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, _) => const Text('Unable to load reminder settings.'),
          data: (HydrationReminderConfig config) {
            final plannedCount = HydrationReminderPlanner.planAlerts(
              profileId: 'preview',
              config: config,
              todayGoalReached: false,
            ).length;

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Local hydration reminders',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: const Text(
                        'Optional, on-device only. Stops automatically once '
                        'your daily target is reached.',
                      ),
                      value: config.enabled,
                      onChanged: (bool v) => unawaited(
                        _updateReminder(config.copyWith(enabled: v)),
                      ),
                    ),
                    if (!gateway.supportsNativeDelivery) ...[
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Local schedule preview active ($plannedCount planned '
                          'triggers). Native OS background delivery requires '
                          'wiring a platform notification plugin in a later '
                          'verified build.',
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (_permissionBanner != null) ...[
                      Text(
                        _permissionBanner!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.error,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Start time'),
                      trailing: TextButton(
                        onPressed: () => _pickMinute(
                          config.startMinute,
                          (int m) =>
                              _updateReminder(config.copyWith(startMinute: m)),
                        ),
                        child: Text(
                          HydrationCalculator.formatMinutesOfDay(
                            config.startMinute,
                          ),
                        ),
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('End time'),
                      trailing: TextButton(
                        onPressed: () => _pickMinute(
                          config.endMinute,
                          (int m) =>
                              _updateReminder(config.copyWith(endMinute: m)),
                        ),
                        child: Text(
                          HydrationCalculator.formatMinutesOfDay(
                            config.endMinute,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<int>(
                      initialValue: config.frequencyMinutes,
                      decoration: const InputDecoration(
                        labelText: 'Frequency',
                        border: OutlineInputBorder(),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 30,
                          child: Text('Every 30 min'),
                        ),
                        DropdownMenuItem(
                          value: 60,
                          child: Text('Every 1 hour'),
                        ),
                        DropdownMenuItem(
                          value: 90,
                          child: Text('Every 90 min'),
                        ),
                        DropdownMenuItem(
                          value: 120,
                          child: Text('Every 2 hours'),
                        ),
                        DropdownMenuItem(
                          value: 180,
                          child: Text('Every 3 hours'),
                        ),
                        DropdownMenuItem(
                          value: 240,
                          child: Text('Every 4 hours'),
                        ),
                      ],
                      onChanged: (int? v) {
                        if (v != null) {
                          unawaited(
                            _updateReminder(
                              config.copyWith(frequencyMinutes: v),
                            ),
                          );
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Text('Days of week', style: theme.textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      children: [
                        for (final entry in const <(int, String)>[
                          (1, 'M'),
                          (2, 'T'),
                          (3, 'W'),
                          (4, 'T'),
                          (5, 'F'),
                          (6, 'S'),
                          (7, 'S'),
                        ])
                          FilterChip(
                            label: Text(entry.$2),
                            selected: config.isWeekdayEnabled(entry.$1),
                            onSelected: (bool sel) {
                              final bit = 1 << (entry.$1 - 1);
                              final nextMask = sel
                                  ? (config.weekdaysMask | bit)
                                  : (config.weekdaysMask & ~bit);
                              unawaited(
                                _updateReminder(
                                  config.copyWith(weekdaysMask: nextMask),
                                ),
                              );
                            },
                          ),
                      ],
                    ),
                    const Divider(height: 24),
                    Text('Quiet hours', style: theme.textTheme.labelLarge),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Quiet hours start'),
                      trailing: TextButton(
                        onPressed: () => _pickMinute(
                          config.quietHoursStartMin,
                          (int m) => _updateReminder(
                            config.copyWith(quietHoursStartMin: m),
                          ),
                        ),
                        child: Text(
                          HydrationCalculator.formatMinutesOfDay(
                            config.quietHoursStartMin,
                          ),
                        ),
                      ),
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Quiet hours end'),
                      trailing: TextButton(
                        onPressed: () => _pickMinute(
                          config.quietHoursEndMin,
                          (int m) => _updateReminder(
                            config.copyWith(quietHoursEndMin: m),
                          ),
                        ),
                        child: Text(
                          HydrationCalculator.formatMinutesOfDay(
                            config.quietHoursEndMin,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
