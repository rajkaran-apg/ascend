import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/bootstrap/ascend_app.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

class _ReadyStartupNotifier extends DatabaseStartupStateNotifier {
  @override
  DatabaseInitResult? build() => const DatabaseInitSuccess(
    DatabaseHealthStatus(
      schemaVersion: 1,
      sqliteVersion: '3.54.1',
      cipher: 'chacha20',
      mcVersion: '2.8.0',
      fts5Available: true,
      foreignKeyViolations: 0,
    ),
  );
}

final ProfileSummary _readyProfile = ProfileSummary(
  id: 'p-ready',
  displayName: 'Arjun',
  avatarKey: AvatarOption.blue.key,
  securityEnabled: false,
  biometricEnabled: false,
  leagueOptIn: false,
  isActive: true,
  createdAt: DateTime.utc(2026, 12, 25),
  lastActiveAt: DateTime.utc(2026, 12, 25),
);

class _ReadySessionNotifier extends ProfileSessionNotifier {
  @override
  ProfileSessionState build() => ProfileSessionState(
    profiles: <ProfileSummary>[_readyProfile],
    activeProfile: _readyProfile,
    hydrated: true,
  );
}

class _ReadyActiveProfileNotifier extends ActiveProfileNotifier {
  @override
  String? build() => _readyProfile.id;
}

void main() {
  testWidgets(
    'Ready state resolves to /home and handles unknown route cleanly',
    (WidgetTester tester) async {
      final container = ProviderContainer(
        overrides: [
          databaseStartupStateProvider.overrideWith(_ReadyStartupNotifier.new),
          profileSessionProvider.overrideWith(_ReadySessionNotifier.new),
          activeProfileIdProvider.overrideWith(_ReadyActiveProfileNotifier.new),
          homeDashboardProvider.overrideWith((Ref ref) async => null),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      final GoRouter router = container.read(appRouterProvider);
      expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
      expect(find.text('Home'), findsWidgets);

      router.go('/does-not-exist');
      await tester.pumpAndSettle();

      expect(find.text('Page not found'), findsOneWidget);
      expect(find.text('Return to ASCEND'), findsOneWidget);

      await tester.tap(find.text('Return to ASCEND'));
      await tester.pumpAndSettle();

      expect(router.routeInformationProvider.value.uri.path, AppRoutes.home);
    },
  );
}
