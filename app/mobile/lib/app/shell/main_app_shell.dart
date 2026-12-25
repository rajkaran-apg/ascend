import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/profile_avatar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Navigation metadata for ASCEND's 5 primary shell tabs.
class _ShellTab {
  const _ShellTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

const List<_ShellTab> _kShellTabs = <_ShellTab>[
  _ShellTab(label: 'Home', icon: Icons.home_outlined, selectedIcon: Icons.home),
  _ShellTab(
    label: 'Track',
    icon: Icons.track_changes_outlined,
    selectedIcon: Icons.track_changes,
  ),
  _ShellTab(
    label: 'Calendar',
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month,
  ),
  _ShellTab(
    label: 'Insights',
    icon: Icons.insights_outlined,
    selectedIcon: Icons.insights,
  ),
  _ShellTab(
    label: 'More',
    icon: Icons.grid_view_outlined,
    selectedIcon: Icons.grid_view,
  ),
];

/// Responsive authenticated/active-profile shell hosting ASCEND's primary
/// navigation tabs (`NavigationBar` on compact width, `NavigationRail` on
/// wide width), active-profile chip, lock action, and Settings entry point.
class MainAppShell extends ConsumerWidget {
  const MainAppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const double _wideBreakpoint = 600;

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final activeProfile = ref.watch(profileSessionProvider).activeProfile;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final useRail = constraints.maxWidth >= _wideBreakpoint;

        return Scaffold(
          appBar: AppBar(
            titleSpacing: 16,
            title: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.trending_up, color: colors.primary, size: 22),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    config.appName,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleLarge?.copyWith(
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              if (activeProfile != null && activeProfile.securityEnabled)
                IconButton(
                  tooltip: 'Lock profile',
                  onPressed: () {
                    ref.read(profileSessionProvider.notifier).lockIfProtected();
                  },
                  icon: const Icon(Icons.lock_outline),
                ),
              IconButton(
                tooltip: 'Settings',
                onPressed: () => context.go(AppRoutes.settings),
                icon: const Icon(Icons.settings_outlined),
              ),
              if (activeProfile != null)
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Semantics(
                    button: true,
                    label:
                        'Active profile ${activeProfile.displayName}. '
                        'Tap to switch profile.',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => context.push(AppRoutes.profiles),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ProfileAvatarWidget(
                              displayName: activeProfile.displayName,
                              avatarKey: activeProfile.avatarKey,
                              size: 30,
                              showActiveRing: true,
                            ),
                            if (constraints.maxWidth >= 420) ...[
                              const SizedBox(width: 8),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 110,
                                ),
                                child: Text(
                                  activeProfile.displayName,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelLarge,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: useRail
              ? Row(
                  children: [
                    NavigationRail(
                      selectedIndex: navigationShell.currentIndex,
                      onDestinationSelected: _onDestinationSelected,
                      labelType: NavigationRailLabelType.all,
                      destinations: [
                        for (final tab in _kShellTabs)
                          NavigationRailDestination(
                            icon: Icon(tab.icon),
                            selectedIcon: Icon(tab.selectedIcon),
                            label: Text(tab.label),
                          ),
                      ],
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: navigationShell),
                  ],
                )
              : navigationShell,
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: navigationShell.currentIndex,
                  onDestinationSelected: _onDestinationSelected,
                  destinations: [
                    for (final tab in _kShellTabs)
                      NavigationDestination(
                        icon: Icon(tab.icon),
                        selectedIcon: Icon(tab.selectedIcon),
                        label: tab.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}
