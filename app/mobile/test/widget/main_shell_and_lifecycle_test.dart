import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/bootstrap/ascend_app.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/home/presentation/dashboard_providers.dart';
import 'package:ascend_app/features/profiles/data/biometric_auth_service.dart';
import 'package:ascend_app/features/profiles/data/profile_pin_service.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _ReadyStartup extends DatabaseStartupStateNotifier {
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

class _StubRepo implements ProfileManagementRepository {
  _StubRepo(this.details);
  final ProfileDetails details;

  @override
  Future<List<ProfileSummary>> listProfiles() async => <ProfileSummary>[
    details.summary,
  ];

  @override
  Future<ProfileDetails?> getProfileDetails(String profileId) async =>
      profileId == details.summary.id ? details : null;

  @override
  Future<ProfileSummary?> getActiveProfile() async => details.summary;

  @override
  Future<ProfileDetails> createProfile({
    required String displayName,
    required String avatarKey,
    required ProfilePreferences preferences,
    bool leagueOptIn = false,
    bool makeActive = false,
  }) => throw UnimplementedError();

  @override
  Future<void> updateProfile({
    required String profileId,
    String? displayName,
    String? avatarKey,
    bool? leagueOptIn,
    bool? securityEnabled,
    bool? biometricEnabled,
    ProfilePreferences? preferences,
  }) => throw UnimplementedError();

  @override
  Future<ProfileSummary> setActiveProfile(String profileId) async =>
      details.summary;

  @override
  Future<bool> deleteProfile(String profileId) async => false;
}

class _SeededSession extends ProfileSessionNotifier {
  _SeededSession(this._initial);
  final ProfileSessionState _initial;

  @override
  ProfileSessionState build() => _initial;
}

class _SeededActive extends ActiveProfileNotifier {
  _SeededActive(this._id);
  final String? _id;

  @override
  String? build() => _id;
}

class _NoBioService implements BiometricAuthService {
  @override
  Future<bool> isAvailable() async => false;

  @override
  Future<BiometricOutcome> authenticate({required String reason}) async =>
      BiometricOutcome.unavailable;
}

class _EmptyKeyStore implements SecureKeyStore {
  @override
  Future<String?> read(String key) async => null;

  @override
  Future<void> write(String key, String value) async {}

  @override
  Future<void> delete(String key) async {}
}

void main() {
  final protectedProfile = ProfileSummary(
    id: 'p-sec',
    displayName: 'Meera',
    avatarKey: AvatarOption.violet.key,
    securityEnabled: true,
    biometricEnabled: false,
    leagueOptIn: true,
    isActive: true,
    createdAt: DateTime.utc(2026, 12, 25),
    lastActiveAt: DateTime.utc(2026, 12, 25),
  );

  ProviderContainer makeContainer() => ProviderContainer(
    overrides: [
      databaseStartupStateProvider.overrideWith(_ReadyStartup.new),
      profileManagementRepositoryProvider.overrideWithValue(
        _StubRepo(
          ProfileDetails(
            summary: protectedProfile,
            preferences: const ProfilePreferences(themeMode: 'dark'),
          ),
        ),
      ),
      profileSessionProvider.overrideWith(
        () => _SeededSession(
          ProfileSessionState(
            profiles: <ProfileSummary>[protectedProfile],
            activeProfile: protectedProfile,
            hydrated: true,
          ),
        ),
      ),
      activeProfileIdProvider.overrideWith(
        () => _SeededActive(protectedProfile.id),
      ),
      biometricAuthServiceProvider.overrideWithValue(_NoBioService()),
      profilePinServiceProvider.overrideWithValue(
        ProfilePinService(_EmptyKeyStore()),
      ),
      homeDashboardProvider.overrideWith((Ref ref) async => null),
    ],
  );

  testWidgets(
    'narrow viewport renders NavigationBar and navigates placeholders',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final container = makeContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(NavigationBar), findsOneWidget);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.byTooltip('Lock profile'), findsOneWidget);
      expect(find.byTooltip('Settings'), findsOneWidget);

      await tester.tap(find.text('Insights'));
      await tester.pumpAndSettle();
      expect(find.text('LOCAL'), findsOneWidget);

      await tester.tap(find.text('League'));
      await tester.pumpAndSettle();
      expect(find.text('Placeholder — not yet implemented'), findsOneWidget);
      expect(
        container
            .read(appRouterProvider)
            .routeInformationProvider
            .value
            .uri
            .path,
        AppRoutes.league,
      );
    },
  );

  testWidgets('wide viewport renders NavigationRail', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = makeContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const AscendApp()),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
  });

  testWidgets(
    'background lifecycle locks protected profile and redirects to unlock',
    (WidgetTester tester) async {
      final container = makeContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(container.read(appGateStateProvider), AppGateState.appReady);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(
        container.read(appLifecycleStateProvider),
        AppLifecycleState.paused,
      );
      expect(container.read(appGateStateProvider), AppGateState.profileLocked);
      expect(container.read(activeProfileIdProvider), isNull);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      expect(
        container
            .read(appRouterProvider)
            .routerDelegate
            .currentConfiguration
            .uri
            .path,
        AppRoutes.profileUnlock(protectedProfile.id),
      );
      expect(find.text('Unlock Profile'), findsOneWidget);
      expect(find.text('Unlock'), findsOneWidget);
    },
  );
}
