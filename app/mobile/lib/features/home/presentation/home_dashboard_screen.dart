import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/features/home/domain/dashboard_models.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
import 'package:ascend_app/features/home/presentation/widgets/dashboard_components.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Real, offline-first, profile-aware ASCEND Home Dashboard (`S-13`).
///
/// Displays ONLY actual persisted records scoped to the unlocked active
/// profile (or honest empty / unavailable states). Zero fabricated values.
class HomeDashboardScreen extends ConsumerWidget {
  const HomeDashboardScreen({super.key});

  static const double _twoColumnBreakpoint = 760;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshotAsync = ref.watch(homeDashboardProvider);

    return SafeArea(
      child: snapshotAsync.when(
        loading: () => const _DashboardLoadingView(),
        error: (_, _) => _DashboardErrorView(
          onRetry: () => ref.invalidate(homeDashboardProvider),
        ),
        data: (HomeDashboardSnapshot? snapshot) {
          if (snapshot == null) {
            return _DashboardEmptyProfileView(
              onSelectProfile: () => context.go(AppRoutes.profiles),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(homeDashboardProvider);
              await ref.read(homeDashboardProvider.future);
            },
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final wide = constraints.maxWidth >= _twoColumnBreakpoint;
                final padding = wide ? 24.0 : 16.0;

                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1040),
                    child: ListView(
                      padding: EdgeInsets.all(padding),
                      children: [
                        WelcomeHeaderCard(
                          snapshot: snapshot,
                          onSwitchProfile: () =>
                              context.push(AppRoutes.profiles),
                          onOpenSettings: () => context.go(AppRoutes.settings),
                        ),
                        const SizedBox(height: 16),
                        if (snapshot.isCompletelyEmpty) ...[
                          const _FirstTimeIntroNotice(),
                          const SizedBox(height: 16),
                        ],
                        if (wide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 6,
                                child: Column(
                                  children: [
                                    DailyProgressOverviewCard(
                                      snapshot: snapshot,
                                    ),
                                    const SizedBox(height: 16),
                                    SmartImportBannerCard(
                                      onTap: () =>
                                          context.go(AppRoutes.smartImport),
                                    ),
                                    const SizedBox(height: 16),
                                    MotivationCard(
                                      message: snapshot.motivationMessage,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                flex: 5,
                                child: _ActivityAndPreviewsColumn(
                                  snapshot: snapshot,
                                ),
                              ),
                            ],
                          )
                        else ...[
                          DailyProgressOverviewCard(snapshot: snapshot),
                          const SizedBox(height: 16),
                          SmartImportBannerCard(
                            onTap: () => context.go(AppRoutes.smartImport),
                          ),
                          const SizedBox(height: 16),
                          _ActivityAndPreviewsColumn(snapshot: snapshot),
                          const SizedBox(height: 16),
                          MotivationCard(message: snapshot.motivationMessage),
                        ],
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _ActivityAndPreviewsColumn extends StatelessWidget {
  const _ActivityAndPreviewsColumn({required this.snapshot});

  final HomeDashboardSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final nutritionSubtitle =
        snapshot.plannedMealsCount == 0 && snapshot.consumedMealsCount == 0
        ? 'No nutrition records yet today.'
        : snapshot.nutritionProgress.summaryText;

    final hydrationSubtitle = snapshot.hydrationEntryCount == 0
        ? 'No water logs yet today.'
        : snapshot.hydrationProgress.summaryText;

    final workoutSubtitle = snapshot.isRestDay && snapshot.workoutCount == 0
        ? 'Planned rest day — recovery counts.'
        : snapshot.workoutCount == 0
        ? 'No workouts scheduled or logged yet.'
        : '${snapshot.completedWorkoutCount} of ${snapshot.workoutCount} completed';

    final sleepSubtitle = snapshot.sleepEntryCount == 0
        ? 'No sleep or recovery log yet today.'
        : snapshot.latestSleepDurationMin != null
        ? 'Logged: ${DashboardCalculator.formatSleepMinutes(snapshot.latestSleepDurationMin!)}'
        : '${snapshot.sleepEntryCount} recovery entry logged';

    final reflectionSubtitle = snapshot.reflectionCount == 0
        ? 'No private reflection entry yet today.'
        : '${snapshot.reflectionCount} private entr'
              '${snapshot.reflectionCount == 1 ? 'y' : 'ies'} saved';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text('Daily Activity', style: theme.textTheme.titleMedium),
        ),
        ActivityPillarCard(
          title: 'Nutrition',
          subtitle: nutritionSubtitle,
          statusLabel:
              snapshot.plannedMealsCount == 0 &&
                  snapshot.consumedMealsCount == 0
              ? 'Placeholder'
              : null,
          icon: Icons.restaurant_outlined,
          onTap: () => context.go(AppRoutes.nutrition),
        ),
        const SizedBox(height: 10),
        ActivityPillarCard(
          title: 'Hydration',
          subtitle: hydrationSubtitle,
          icon: Icons.water_drop_outlined,
          onTap: () => context.go(AppRoutes.hydration),
          trailingAction: Consumer(
            builder: (BuildContext ctx, WidgetRef innerRef, _) =>
                TextButton.icon(
                  onPressed: () => innerRef
                      .read(hydrationControllerProvider)
                      .addWater(
                        amountMl: 250,
                        displayUnit: snapshot.volumeUnit,
                      ),
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(
                    HydrationCalculator.formatDisplayVolume(
                      250,
                      snapshot.volumeUnit,
                    ),
                  ),
                ),
          ),
        ),
        const SizedBox(height: 10),
        ActivityPillarCard(
          title: 'Workouts',
          subtitle: workoutSubtitle,
          statusLabel: snapshot.workoutCount == 0 && !snapshot.isRestDay
              ? 'Placeholder'
              : null,
          icon: Icons.fitness_center_outlined,
          onTap: () => context.go(AppRoutes.workouts),
        ),
        const SizedBox(height: 10),
        ActivityPillarCard(
          title: 'Sleep & Recovery',
          subtitle: sleepSubtitle,
          statusLabel: snapshot.sleepEntryCount == 0 ? 'Placeholder' : null,
          icon: Icons.bedtime_outlined,
          onTap: () => context.go(AppRoutes.sleepRecovery),
        ),
        const SizedBox(height: 10),
        ActivityPillarCard(
          title: 'Reflection',
          subtitle: reflectionSubtitle,
          statusLabel: snapshot.reflectionCount == 0 ? 'Placeholder' : null,
          icon: Icons.menu_book_outlined,
          onTap: () => context.go(AppRoutes.reflection),
        ),
        const SizedBox(height: 16),
        DisciplinePreviewCard(
          snapshot: snapshot,
          onTap: () => context.go(AppRoutes.calendar),
        ),
        const SizedBox(height: 10),
        AchievementsPreviewCard(
          snapshot: snapshot,
          onTap: () => context.go(AppRoutes.achievements),
        ),
      ],
    );
  }
}

class _FirstTimeIntroNotice extends StatelessWidget {
  const _FirstTimeIntroNotice();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(Icons.offline_pin_outlined, color: colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Your encrypted local workspace is ready offline. '
                'No records exist yet for today — no fake scores are shown.',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardLoadingView extends StatelessWidget {
  const _DashboardLoadingView();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Semantics(
        liveRegion: true,
        label: 'Loading home dashboard',
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(
                'Loading your encrypted workspace…',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardErrorView extends StatelessWidget {
  const _DashboardErrorView({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Semantics(
                liveRegion: true,
                label: 'Dashboard loading error',
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.error_outline, size: 42, color: colors.error),
                    const SizedBox(height: 12),
                    Text(
                      'Could not load today’s overview',
                      style: theme.textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Your local records remain safely stored on this device. '
                      'No internet connection is needed.',
                      style: theme.textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 18),
                    FilledButton.icon(
                      onPressed: onRetry,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DashboardEmptyProfileView extends StatelessWidget {
  const _DashboardEmptyProfileView({required this.onSelectProfile});

  final VoidCallback onSelectProfile;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Select a local profile to view your dashboard.',
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onSelectProfile,
              icon: const Icon(Icons.group_outlined),
              label: const Text('Choose profile'),
            ),
          ],
        ),
      ),
    );
  }
}
