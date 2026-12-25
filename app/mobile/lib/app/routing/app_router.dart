import 'package:ascend_app/app/bootstrap/startup_screens.dart';
import 'package:ascend_app/app/shell/main_app_shell.dart';
import 'package:ascend_app/app/shell/placeholder_destination_screen.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/features/home/presentation/home_dashboard_screen.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_screen.dart';
import 'package:ascend_app/features/profiles/presentation/create_edit_profile_screen.dart';
import 'package:ascend_app/features/profiles/presentation/pin_setup_screen.dart';
import 'package:ascend_app/features/profiles/presentation/pin_unlock_screen.dart';
import 'package:ascend_app/features/profiles/presentation/profile_delete_confirmation_screen.dart';
import 'package:ascend_app/features/profiles/presentation/profile_list_screen.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Centralized route path constants (opaque IDs only — zero sensitive data).
abstract final class AppRoutes {
  static const String root = '/';
  static const String startup = '/startup';
  static const String startupError = '/startup-error';
  static const String onboarding = '/onboarding';

  static const String profiles = '/profiles';
  static const String profileCreate = '/profiles/create';

  static String profileEdit(String id) => '/profiles/$id/edit';
  static String profilePinSetup(String id) => '/profiles/$id/pin-setup';
  static String profileUnlock(String id) => '/profiles/$id/unlock';
  static String profileDelete(String id) => '/profiles/$id/delete';

  // Primary shell branches
  static const String home = '/home';
  static const String track = '/track';
  static const String calendar = '/calendar';
  static const String insights = '/insights';
  static const String more = '/more';

  // Individual placeholder destinations
  static const String smartImport = '/smart-import';
  static const String nutrition = '/nutrition';
  static const String hydration = '/hydration';
  static const String workouts = '/workouts';
  static const String sleepRecovery = '/sleep-recovery';
  static const String reflection = '/reflection';
  static const String achievements = '/achievements';
  static const String league = '/league';
  static const String reports = '/reports';
  static const String settings = '/settings';
}

/// Pure, loop-safe route guard resolver driven by authoritative [AppGateState].
///
/// Important: route guards protect UI navigation flow only. Actual data
/// isolation remains enforced in the encrypted Drift database and repositories.
String? resolveAppRedirect({
  required AppGateState gateState,
  required String location,
  String? lockedProfileId,
  String? unlockedProfileId,
  Set<String> protectedProfileIds = const <String>{},
}) {
  final isStartup = location == AppRoutes.startup;
  final isStartupError = location == AppRoutes.startupError;
  final isOnboarding = location == AppRoutes.onboarding;
  final isProfilesList = location == AppRoutes.profiles;
  final isProfileCreate = location == AppRoutes.profileCreate;
  final isUnlockRoute =
      location.startsWith('/profiles/') && location.endsWith('/unlock');
  final isProtectedProfileMutation =
      location.startsWith('/profiles/') &&
      (location.endsWith('/edit') ||
          location.endsWith('/pin-setup') ||
          location.endsWith('/delete'));

  String? targetMutationProfileId() {
    if (!isProtectedProfileMutation) return null;
    final parts = location.split('/');
    return parts.length >= 4 ? parts[2] : null;
  }

  return switch (gateState) {
    AppGateState.initializing => isStartup ? null : AppRoutes.startup,
    AppGateState.initializationFailed =>
      isStartupError ? null : AppRoutes.startupError,
    AppGateState.noProfiles =>
      (isOnboarding || isProfilesList || isProfileCreate)
          ? null
          : AppRoutes.profiles,
    AppGateState.profileSelectionRequired ||
    AppGateState.profileSelected ||
    AppGateState.profileUnavailable =>
      (isProfilesList || isProfileCreate || isUnlockRoute)
          ? null
          : AppRoutes.profiles,
    AppGateState.profileSwitching =>
      (isStartup || isProfilesList || isUnlockRoute)
          ? null
          : AppRoutes.profiles,
    AppGateState.profileLocked =>
      (isProfilesList || isProfileCreate || isUnlockRoute)
          ? null
          : (lockedProfileId != null
                ? AppRoutes.profileUnlock(lockedProfileId)
                : AppRoutes.profiles),
    AppGateState.profileUnlocked || AppGateState.appReady => () {
      if (location == AppRoutes.root || isStartup || isStartupError) {
        return AppRoutes.home;
      }
      final targetId = targetMutationProfileId();
      if (targetId != null &&
          targetId != unlockedProfileId &&
          protectedProfileIds.contains(targetId)) {
        return AppRoutes.profileUnlock(targetId);
      }
      return null;
    }(),
  };
}

/// Bridges Riverpod state updates to GoRouter without recreating the router.
class _RouterRefreshNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(
  debugLabel: 'ascend-root',
);

/// Provides the single application [GoRouter] wired to reactive app/profile
/// gate state via `refreshListenable`.
final appRouterProvider = Provider<GoRouter>((Ref ref) {
  final refreshNotifier = _RouterRefreshNotifier();

  ref.listen<AppGateState>(appGateStateProvider, (_, _) {
    refreshNotifier.notify();
  });
  ref.listen<ProfileSessionState>(profileSessionProvider, (_, _) {
    refreshNotifier.notify();
  });

  final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutes.startup,
    debugLogDiagnostics: false,
    refreshListenable: refreshNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final gateState = ref.read(appGateStateProvider);
      final session = ref.read(profileSessionProvider);
      final lockedId = session.isLocked ? session.activeProfile?.id : null;
      final unlockedId = ref.read(activeProfileIdProvider);
      final protectedIds = {
        for (final p in session.profiles)
          if (p.securityEnabled) p.id,
      };
      return resolveAppRedirect(
        gateState: gateState,
        location: state.uri.path,
        lockedProfileId: lockedId,
        unlockedProfileId: unlockedId,
        protectedProfileIds: protectedIds,
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.root,
        name: 'root',
        builder: (_, _) => const AppStartupScreen(),
      ),
      GoRoute(
        path: AppRoutes.startup,
        name: 'startup',
        builder: (_, _) => const AppStartupScreen(),
      ),
      GoRoute(
        path: AppRoutes.startupError,
        name: 'startup-error',
        builder: (_, _) => const AppStartupErrorScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (BuildContext context, _) => Scaffold(
          appBar: AppBar(title: const Text('Welcome to ASCEND')),
          body: PlaceholderDestinationScreen(
            title: 'Onboarding',
            subtitle:
                'Privacy-first offline onboarding placeholder. Continue to '
                'create your first local profile on this device.',
            icon: Icons.waving_hand_outlined,
            extraAction: FilledButton.icon(
              onPressed: () => context.go(AppRoutes.profileCreate),
              icon: const Icon(Icons.person_add_outlined),
              label: const Text('Create local profile'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.profiles,
        name: 'profiles',
        builder: (_, _) => const ProfileListScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileCreate,
        name: 'profile-create',
        builder: (_, _) => const CreateEditProfileScreen(),
      ),
      GoRoute(
        path: '/profiles/:id/edit',
        name: 'profile-edit',
        builder: (_, GoRouterState state) => CreateEditProfileScreen(
          profileId: state.pathParameters['id'] ?? '',
        ),
      ),
      GoRoute(
        path: '/profiles/:id/pin-setup',
        name: 'profile-pin-setup',
        builder: (_, GoRouterState state) =>
            PinSetupScreen(profileId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/profiles/:id/unlock',
        name: 'profile-unlock',
        builder: (_, GoRouterState state) =>
            PinUnlockScreen(profileId: state.pathParameters['id'] ?? ''),
      ),
      GoRoute(
        path: '/profiles/:id/delete',
        name: 'profile-delete',
        builder: (_, GoRouterState state) => ProfileDeleteConfirmationScreen(
          profileId: state.pathParameters['id'] ?? '',
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (
          BuildContext context,
          GoRouterState state,
          StatefulNavigationShell navigationShell,
        ) => MainAppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                name: 'home',
                builder: (_, _) => const HomeDashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.track,
                name: 'track',
                builder: (BuildContext context, _) =>
                    PlaceholderDestinationScreen(
                      title: 'Track',
                      subtitle:
                          'Central hub for core daily pillars. Each module '
                          'below is currently a structural placeholder.',
                      icon: Icons.track_changes_outlined,
                      onNavigate: (String route) => context.go(route),
                      links: const [
                        HubDestinationLink(
                          title: 'Nutrition',
                          subtitle: 'Meals, macros & plans (placeholder)',
                          icon: Icons.restaurant_outlined,
                          route: AppRoutes.nutrition,
                        ),
                        HubDestinationLink(
                          title: 'Hydration',
                          subtitle: 'Daily water intake (placeholder)',
                          icon: Icons.water_drop_outlined,
                          route: AppRoutes.hydration,
                        ),
                        HubDestinationLink(
                          title: 'Workouts',
                          subtitle: 'Strength & cardio logs (placeholder)',
                          icon: Icons.fitness_center_outlined,
                          route: AppRoutes.workouts,
                        ),
                        HubDestinationLink(
                          title: 'Sleep & Recovery',
                          subtitle: 'Rest & readiness (placeholder)',
                          icon: Icons.bedtime_outlined,
                          route: AppRoutes.sleepRecovery,
                        ),
                        HubDestinationLink(
                          title: 'Reflection',
                          subtitle: 'Private local journal (placeholder)',
                          icon: Icons.menu_book_outlined,
                          route: AppRoutes.reflection,
                        ),
                      ],
                    ),
              ),
              GoRoute(
                path: AppRoutes.nutrition,
                name: 'nutrition',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Nutrition',
                  subtitle:
                      'Offline meal planning and logging will be implemented '
                      'in a future milestone.',
                  icon: Icons.restaurant_outlined,
                ),
              ),
              GoRoute(
                path: AppRoutes.hydration,
                name: 'hydration',
                builder: (_, _) => const HydrationScreen(),
              ),
              GoRoute(
                path: AppRoutes.workouts,
                name: 'workouts',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Workouts',
                  subtitle:
                      'Offline workout plans and session logging will be '
                      'implemented in a future milestone.',
                  icon: Icons.fitness_center_outlined,
                ),
              ),
              GoRoute(
                path: AppRoutes.sleepRecovery,
                name: 'sleep-recovery',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Sleep & Recovery',
                  subtitle:
                      'Sleep duration and recovery tracking will be '
                      'implemented in a future milestone.',
                  icon: Icons.bedtime_outlined,
                ),
              ),
              GoRoute(
                path: AppRoutes.reflection,
                name: 'reflection',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Reflection',
                  subtitle:
                      'Encrypted private daily journaling will be implemented '
                      'in a future milestone.',
                  icon: Icons.menu_book_outlined,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.calendar,
                name: 'calendar',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Discipline Calendar',
                  subtitle:
                      'Consistency calendar and planned rest days will be '
                      'implemented in a future milestone.',
                  icon: Icons.calendar_month_outlined,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.insights,
                name: 'insights',
                builder: (BuildContext context, _) =>
                    PlaceholderDestinationScreen(
                      title: 'Insights',
                      subtitle:
                          'Overview hub for progress views. All calculations '
                          'and exports remain placeholders in Step 14.',
                      icon: Icons.insights_outlined,
                      onNavigate: (String route) => context.go(route),
                      links: const [
                        HubDestinationLink(
                          title: 'Achievements',
                          subtitle: 'Milestones & streaks (placeholder)',
                          icon: Icons.emoji_events_outlined,
                          route: AppRoutes.achievements,
                        ),
                        HubDestinationLink(
                          title: 'League',
                          subtitle: 'On-device consistency board (placeholder)',
                          icon: Icons.leaderboard_outlined,
                          route: AppRoutes.league,
                          badge: 'LOCAL',
                        ),
                        HubDestinationLink(
                          title: 'Reports',
                          subtitle: 'Offline PDF/CSV exports (placeholder)',
                          icon: Icons.description_outlined,
                          route: AppRoutes.reports,
                        ),
                      ],
                    ),
              ),
              GoRoute(
                path: AppRoutes.achievements,
                name: 'achievements',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Achievements',
                  subtitle:
                      'Deterministic milestone tracking will be implemented '
                      'in a future milestone.',
                  icon: Icons.emoji_events_outlined,
                ),
              ),
              GoRoute(
                path: AppRoutes.league,
                name: 'league',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'League',
                  subtitle:
                      'Device-local consistency league for opted-in profiles '
                      'only. No online leaderboards or accounts exist.',
                  icon: Icons.leaderboard_outlined,
                  badge: 'LOCAL',
                ),
              ),
              GoRoute(
                path: AppRoutes.reports,
                name: 'reports',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Reports',
                  subtitle:
                      'Offline PDF and CSV reporting will be implemented in a '
                      'future milestone.',
                  icon: Icons.description_outlined,
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.more,
                name: 'more',
                builder: (BuildContext context, _) =>
                    PlaceholderDestinationScreen(
                      title: 'More',
                      subtitle:
                          'Access tools, profile switching, and app settings.',
                      icon: Icons.grid_view_outlined,
                      onNavigate: (String route) => context.go(route),
                      links: const [
                        HubDestinationLink(
                          title: 'Smart Import',
                          subtitle: 'Offline document import (placeholder)',
                          icon: Icons.upload_file_outlined,
                          route: AppRoutes.smartImport,
                        ),
                        HubDestinationLink(
                          title: 'Settings',
                          subtitle:
                              'Theme, language, profile preferences '
                              '(placeholder)',
                          icon: Icons.settings_outlined,
                          route: AppRoutes.settings,
                        ),
                        HubDestinationLink(
                          title: 'Switch Local Profile',
                          subtitle: 'Manage, lock, or create device profiles',
                          icon: Icons.group_outlined,
                          route: AppRoutes.profiles,
                        ),
                      ],
                    ),
              ),
              GoRoute(
                path: AppRoutes.smartImport,
                name: 'smart-import',
                builder: (_, _) => const PlaceholderDestinationScreen(
                  title: 'Smart Import',
                  subtitle:
                      'Zero-cloud file import and draft review will be '
                      'implemented in a future milestone.',
                  icon: Icons.upload_file_outlined,
                ),
              ),
              GoRoute(
                path: AppRoutes.settings,
                name: 'settings',
                builder: (BuildContext context, _) {
                  final active = ref.read(profileSessionProvider).activeProfile;
                  return PlaceholderDestinationScreen(
                    title: 'Settings',
                    subtitle:
                        'Full settings, backup, notification, and legal screens '
                        'will be added in later milestones. You can edit theme '
                        'and language for the active profile below.',
                    icon: Icons.settings_outlined,
                    extraAction: active == null
                        ? null
                        : FilledButton.icon(
                            onPressed: () =>
                                context.push(AppRoutes.profileEdit(active.id)),
                            icon: const Icon(Icons.tune),
                            label: const Text('Edit active profile settings'),
                          ),
                    onNavigate: (String route) => context.push(route),
                    links: const [
                      HubDestinationLink(
                        title: 'Manage Local Profiles',
                        subtitle: 'Switch, lock, or add profiles on device',
                        icon: Icons.group_outlined,
                        route: AppRoutes.profiles,
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (BuildContext context, GoRouterState state) {
      return Scaffold(
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 40),
                  const SizedBox(height: 16),
                  Text(
                    'Page not found',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The requested screen could not be opened.',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: () => context.go(AppRoutes.home),
                    child: const Text('Return to ASCEND'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );

  ref.onDispose(() {
    refreshNotifier.dispose();
    router.dispose();
  });
  return router;
});
