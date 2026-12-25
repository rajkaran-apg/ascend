import 'package:ascend_app/features/home/presentation/foundation_screen.dart';
import 'package:ascend_app/features/profiles/presentation/create_edit_profile_screen.dart';
import 'package:ascend_app/features/profiles/presentation/pin_setup_screen.dart';
import 'package:ascend_app/features/profiles/presentation/pin_unlock_screen.dart';
import 'package:ascend_app/features/profiles/presentation/profile_list_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Centralized route path constants.
abstract final class AppRoutes {
  static const String foundation = '/';
  static const String profiles = '/profiles';
  static const String profileCreate = '/profiles/create';

  static String profileEdit(String id) => '/profiles/$id/edit';
  static String profilePinSetup(String id) => '/profiles/$id/pin-setup';
  static String profileUnlock(String id) => '/profiles/$id/unlock';
}

/// Provides the application [GoRouter].
final appRouterProvider = Provider<GoRouter>((Ref ref) {
  final router = GoRouter(
    initialLocation: AppRoutes.foundation,
    debugLogDiagnostics: false,
    routes: [
      GoRoute(
        path: AppRoutes.foundation,
        name: 'foundation',
        builder: (BuildContext context, GoRouterState state) {
          return const FoundationScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.profiles,
        name: 'profiles',
        builder: (BuildContext context, GoRouterState state) {
          return const ProfileListScreen();
        },
      ),
      GoRoute(
        path: AppRoutes.profileCreate,
        name: 'profile-create',
        builder: (BuildContext context, GoRouterState state) {
          return const CreateEditProfileScreen();
        },
      ),
      GoRoute(
        path: '/profiles/:id/edit',
        name: 'profile-edit',
        builder: (BuildContext context, GoRouterState state) {
          final id = state.pathParameters['id'] ?? '';
          return CreateEditProfileScreen(profileId: id);
        },
      ),
      GoRoute(
        path: '/profiles/:id/pin-setup',
        name: 'profile-pin-setup',
        builder: (BuildContext context, GoRouterState state) {
          final id = state.pathParameters['id'] ?? '';
          return PinSetupScreen(profileId: id);
        },
      ),
      GoRoute(
        path: '/profiles/:id/unlock',
        name: 'profile-unlock',
        builder: (BuildContext context, GoRouterState state) {
          final id = state.pathParameters['id'] ?? '';
          return PinUnlockScreen(profileId: id);
        },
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
                    onPressed: () => context.go(AppRoutes.foundation),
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

  ref.onDispose(router.dispose);
  return router;
});
