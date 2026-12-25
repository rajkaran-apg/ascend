import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/app/theme/app_colors.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/profile_avatar_widget.dart';
import 'package:material_ui/material_ui.dart';

/// A. Welcome Header showing ASCEND branding, greeting, date, active profile,
/// switching affordance, and settings shortcut.
class WelcomeHeaderCard extends StatelessWidget {
  const WelcomeHeaderCard({
    super.key,
    required this.snapshot,
    required this.onSwitchProfile,
    required this.onOpenSettings,
  });

  final HomeDashboardSnapshot snapshot;
  final VoidCallback onSwitchProfile;
  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Semantics(
                  button: true,
                  label:
                      'Active profile ${snapshot.displayName}. Tap to switch profile.',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(999),
                    onTap: onSwitchProfile,
                    child: ProfileAvatarWidget(
                      displayName: snapshot.displayName,
                      avatarKey: snapshot.avatarKey,
                      size: 48,
                      showActiveRing: true,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${snapshot.greeting}, ${snapshot.displayName}',
                        style: theme.textTheme.titleLarge,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        snapshot.formattedDate,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Switch profile',
                  onPressed: onSwitchProfile,
                  icon: const Icon(Icons.switch_account_outlined),
                ),
                IconButton(
                  tooltip: 'Open settings',
                  onPressed: onOpenSettings,
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.shield_outlined, size: 14, color: colors.primary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    '${AppConfig.appName} · Private on-device workspace',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// B. Selective liquid-glass hero card displaying honest daily progress.
/// Zero fake percentages: shows unavailable/no-data/rest-day states cleanly.
class DailyProgressOverviewCard extends StatelessWidget {
  const DailyProgressOverviewCard({super.key, required this.snapshot});

  final HomeDashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final overall = snapshot.overallProgress;

    // Subtle selective glass surface using centralized brand palette tokens
    // without heavy runtime blur filters.
    final glassBg = isDark
        ? AppColors.midnightSurface.withValues(alpha: 0.92)
        : colors.primary.withValues(alpha: 0.05);
    final glassBorder = isDark
        ? AppColors.electricBlueLight.withValues(alpha: 0.35)
        : AppColors.electricBlue.withValues(alpha: 0.25);

    return Semantics(
      container: true,
      label: 'Daily progress overview: ${overall.summaryText}',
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
            Row(
              children: [
                SizedBox(
                  width: 76,
                  height: 76,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      if (overall.hasCalculableFraction)
                        SizedBox(
                          width: 72,
                          height: 72,
                          child: CircularProgressIndicator(
                            value: overall.fraction,
                            strokeWidth: 7,
                            backgroundColor: colors.outline.withValues(
                              alpha: 0.35,
                            ),
                            color: colors.primary,
                          ),
                        )
                      else
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: colors.surface.withValues(alpha: 0.7),
                            border: Border.all(
                              color: colors.outline.withValues(alpha: 0.6),
                              width: 2,
                            ),
                          ),
                        ),
                      if (overall.hasCalculableFraction)
                        Text(
                          overall.summaryText,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      else
                        Icon(
                          overall.state == DashboardMetricState.restDay
                              ? Icons.self_improvement_outlined
                              : Icons.hourglass_empty_rounded,
                          color: colors.primary,
                          size: 28,
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Daily Progress', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        overall.hasCalculableFraction
                            ? (overall.detailText ?? overall.summaryText)
                            : overall.summaryText,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      if (!overall.hasCalculableFraction &&
                          overall.detailText != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          overall.detailText!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Divider(height: 1),
            const SizedBox(height: 14),
            _PillarMetricRow(metric: snapshot.nutritionProgress),
            const SizedBox(height: 10),
            _PillarMetricRow(metric: snapshot.hydrationProgress),
            const SizedBox(height: 10),
            _PillarMetricRow(metric: snapshot.workoutProgress),
            const SizedBox(height: 10),
            _PillarMetricRow(metric: snapshot.consistencyProgress),
          ],
        ),
      ),
    );
  }
}

class _PillarMetricRow extends StatelessWidget {
  const _PillarMetricRow({required this.metric});

  final DashboardMetricProgress metric;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Semantics(
      label: '${metric.label}: ${metric.summaryText}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  metric.label,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colors.onSurface,
                  ),
                ),
              ),
              Text(
                metric.summaryText,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: metric.state == DashboardMetricState.restDay
                      ? colors.secondary
                      : colors.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (metric.hasCalculableFraction) ...[
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: metric.fraction,
                minHeight: 6,
                backgroundColor: colors.outline.withValues(alpha: 0.35),
                color: colors.primary,
              ),
            ),
          ],
          if (metric.detailText != null) ...[
            const SizedBox(height: 3),
            Text(
              metric.detailText!,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// C. Prominent Smart Import entry card (honest scope: no parsing/OCR yet).
class SmartImportBannerCard extends StatelessWidget {
  const SmartImportBannerCard({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Semantics(
      button: true,
      label: 'Smart Import — bring your meal plans and workout routines',
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color:
                (isDark ? AppColors.violetAccentLight : AppColors.violetAccent)
                    .withValues(alpha: 0.55),
            width: 1.2,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.upload_file_outlined,
                    color: colors.secondary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(
                            'Smart Import',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.secondary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'ON-DEVICE',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.secondary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Bring existing meal plans and workout routines into '
                        'ASCEND locally — no cloud upload required. File '
                        'parsing & OCR arrive in a later milestone.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// D. Reusable daily activity pillar card.
class ActivityPillarCard extends StatelessWidget {
  const ActivityPillarCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.statusLabel,
    this.trailingAction,
  });

  final String title;
  final String subtitle;
  final String? statusLabel;
  final Widget? trailingAction;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (statusLabel != null)
                          Text(
                            statusLabel!,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailingAction != null)
                trailingAction!
              else ...[
                const SizedBox(width: 6),
                Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// E. Discipline & consistency calendar preview card.
class DisciplinePreviewCard extends StatelessWidget {
  const DisciplinePreviewCard({
    super.key,
    required this.snapshot,
    required this.onTap,
  });

  final HomeDashboardSnapshot snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final String statusText;
    if (snapshot.isRestDay) {
      statusText = 'Planned rest day — recovery is honored, never penalized.';
    } else if (snapshot.calendarActivitySummary != null) {
      statusText = snapshot.calendarActivitySummary!;
    } else {
      statusText = 'No calendar plan scheduled for today yet.';
    }

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color:
                      (snapshot.isRestDay ? colors.secondary : colors.primary)
                          .withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  snapshot.isRestDay
                      ? Icons.self_improvement_outlined
                      : Icons.calendar_month_outlined,
                  color: snapshot.isRestDay ? colors.secondary : colors.primary,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Discipline Calendar',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      snapshot.formattedDate,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(statusText, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// F. Achievements preview card — never fabricates unlocked badges.
class AchievementsPreviewCard extends StatelessWidget {
  const AchievementsPreviewCard({
    super.key,
    required this.snapshot,
    required this.onTap,
  });

  final HomeDashboardSnapshot snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final hasUnlocked = snapshot.unlockedAchievementsCount > 0;
    final body = hasUnlocked
        ? '${snapshot.unlockedAchievementsCount} unlocked milestone'
              '${snapshot.unlockedAchievementsCount == 1 ? '' : 's'} on this '
              'profile.'
        : 'No achievements unlocked yet. Milestone tracking arrives in a '
              'future update.';

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.emoji_events_outlined, color: colors.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Achievements',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      body,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// G. Original ASCEND calm motivation banner (zero copyrighted quotes).
class MotivationCard extends StatelessWidget {
  const MotivationCard({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.auto_awesome_outlined, color: colors.secondary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Daily Focus',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colors.secondary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(message, style: theme.textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
