import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const DatabaseHealthStatus _healthy = DatabaseHealthStatus(
  schemaVersion: 1,
  sqliteVersion: '3.54.1',
  cipher: 'chacha20',
  mcVersion: '2.8.0',
  fts5Available: true,
  foreignKeyViolations: 0,
);

ProfileSummary _profile(
  String id, {
  bool locked = false,
  bool active = false,
}) => ProfileSummary(
  id: id,
  displayName: 'User $id',
  avatarKey: AvatarOption.blue.key,
  securityEnabled: locked,
  biometricEnabled: false,
  leagueOptIn: false,
  isActive: active,
  createdAt: DateTime.utc(2026, 12, 25),
  lastActiveAt: DateTime.utc(2026, 12, 25),
);

class _FakeProfileRepo implements ProfileManagementRepository {
  _FakeProfileRepo(this._details);
  final Map<String, ProfileDetails> _details;

  @override
  Future<List<ProfileSummary>> listProfiles() async =>
      _details.values.map((ProfileDetails d) => d.summary).toList();

  @override
  Future<ProfileDetails?> getProfileDetails(String profileId) async =>
      _details[profileId];

  @override
  Future<ProfileSummary?> getActiveProfile() async => null;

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
  Future<ProfileSummary> setActiveProfile(String profileId) =>
      throw UnimplementedError();

  @override
  Future<bool> deleteProfile(String profileId) async => false;
}

class _FixedStartup extends DatabaseStartupStateNotifier {
  _FixedStartup(this._value);
  final DatabaseInitResult _value;

  @override
  DatabaseInitResult? build() => _value;
}

void main() {
  group('resolveAppGateState', () {
    test('covers every deterministic state transition cleanly', () {
      const ok = DatabaseInitSuccess(_healthy);
      const err = DatabaseInitError(
        DatabaseFailure(DatabaseFailureCode.missingKey, 'missing'),
      );
      final p1 = _profile('p1', active: true);
      final p2Locked = _profile('p2', locked: true, active: true);

      expect(
        resolveAppGateState(
          startup: null,
          session: const ProfileSessionState(),
          activeProfileId: null,
        ),
        AppGateState.initializing,
      );
      expect(
        resolveAppGateState(
          startup: const DatabaseInitLoading(),
          session: const ProfileSessionState(),
          activeProfileId: null,
        ),
        AppGateState.initializing,
      );
      expect(
        resolveAppGateState(
          startup: err,
          session: const ProfileSessionState(hydrated: true),
          activeProfileId: null,
        ),
        AppGateState.initializationFailed,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: const ProfileSessionState(hydrated: false),
          activeProfileId: null,
        ),
        AppGateState.initializing,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: const ProfileSessionState(hydrated: true, isSwitching: true),
          activeProfileId: null,
        ),
        AppGateState.profileSwitching,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: const ProfileSessionState(hydrated: true),
          activeProfileId: null,
        ),
        AppGateState.noProfiles,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[p1],
          ),
          activeProfileId: null,
        ),
        AppGateState.profileSelectionRequired,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: const ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[],
          ),
          activeProfileId: null,
        ),
        AppGateState.noProfiles,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[p1],
            activeProfile: _profile('ghost'),
          ),
          activeProfileId: 'ghost',
        ),
        AppGateState.profileUnavailable,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[p2Locked],
            activeProfile: p2Locked,
            isLocked: true,
          ),
          activeProfileId: null,
        ),
        AppGateState.profileLocked,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[p1],
            activeProfile: p1,
          ),
          activeProfileId: null,
        ),
        AppGateState.profileSelected,
      );
      expect(
        resolveAppGateState(
          startup: ok,
          session: ProfileSessionState(
            hydrated: true,
            profiles: <ProfileSummary>[p1],
            activeProfile: p1,
          ),
          activeProfileId: 'p1',
        ),
        AppGateState.appReady,
      );
    });
  });

  group('resolveAppRedirect', () {
    test('enforces guards without redirect loops', () {
      expect(
        resolveAppRedirect(
          gateState: AppGateState.initializing,
          location: AppRoutes.home,
        ),
        AppRoutes.startup,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.initializing,
          location: AppRoutes.startup,
        ),
        isNull,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.initializationFailed,
          location: AppRoutes.home,
        ),
        AppRoutes.startupError,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.initializationFailed,
          location: AppRoutes.startupError,
        ),
        isNull,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.noProfiles,
          location: AppRoutes.home,
        ),
        AppRoutes.profiles,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.noProfiles,
          location: AppRoutes.profileCreate,
        ),
        isNull,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.profileLocked,
          location: AppRoutes.nutrition,
          lockedProfileId: 'p2',
        ),
        AppRoutes.profileUnlock('p2'),
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.profileLocked,
          location: AppRoutes.profileEdit('p2'),
          lockedProfileId: 'p2',
        ),
        AppRoutes.profileUnlock('p2'),
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.profileLocked,
          location: AppRoutes.profileUnlock('p2'),
          lockedProfileId: 'p2',
        ),
        isNull,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.appReady,
          location: AppRoutes.profileDelete('p2'),
          unlockedProfileId: 'p1',
          protectedProfileIds: const <String>{'p2'},
        ),
        AppRoutes.profileUnlock('p2'),
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.appReady,
          location: AppRoutes.startup,
          unlockedProfileId: 'p1',
        ),
        AppRoutes.home,
      );
      expect(
        resolveAppRedirect(
          gateState: AppGateState.appReady,
          location: AppRoutes.league,
          unlockedProfileId: 'p1',
        ),
        isNull,
      );
    });
  });

  group('Theme, locale & profile-scoped invalidation', () {
    test('restores theme & locale only when profile is unlocked and bumps scope epoch', () async {
      final repo = _FakeProfileRepo({
        'p1': ProfileDetails(
          summary: _profile('p1', active: true),
          preferences: const ProfilePreferences(
            themeMode: 'dark',
            localeCode: 'hi',
          ),
        ),
        'p2': ProfileDetails(
          summary: _profile('p2'),
          preferences: const ProfilePreferences(
            themeMode: 'light',
            localeCode: 'en',
          ),
        ),
      });

      final container = ProviderContainer(
        overrides: [
          databaseStartupStateProvider.overrideWith(
            () => _FixedStartup(const DatabaseInitSuccess(_healthy)),
          ),
          profileManagementRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);

      // Unselected / locked: falls back safely without leaking preferences.
      expect(container.read(profileScopeContextProvider).profileId, isNull);
      final epoch0 = container.read(profileScopeContextProvider).epoch;
      expect(container.read(appThemeModeProvider), ThemeMode.system);
      expect(container.read(appLocaleProvider), const Locale('en'));

      // Select p1 -> scope invalidates & loads dark + hi.
      container.read(activeProfileIdProvider.notifier).select('p1');
      final scope1 = container.read(profileScopeContextProvider);
      expect(scope1.profileId, 'p1');
      expect(scope1.epoch, greaterThan(epoch0));
      await container.read(activeProfilePreferencesProvider.future);
      expect(container.read(appThemeModeProvider), ThemeMode.dark);
      expect(container.read(appLocaleProvider), const Locale('hi'));

      // Switch to p2 -> scope invalidates again & loads light + en.
      container.read(activeProfileIdProvider.notifier).select('p2');
      final scope2 = container.read(profileScopeContextProvider);
      expect(scope2.profileId, 'p2');
      expect(scope2.epoch, greaterThan(scope1.epoch));
      await container.read(activeProfilePreferencesProvider.future);
      expect(container.read(appThemeModeProvider), ThemeMode.light);
      expect(container.read(appLocaleProvider), const Locale('en'));

      // Lock / clear active profile -> reverts immediately.
      container.read(activeProfileIdProvider.notifier).select(null);
      await container.read(activeProfilePreferencesProvider.future);
      expect(container.read(appThemeModeProvider), ThemeMode.system);
      expect(container.read(appLocaleProvider), const Locale('en'));
    });

    test('parsers handle unknown values safely', () {
      expect(parseThemeMode('dark'), ThemeMode.dark);
      expect(parseThemeMode('light'), ThemeMode.light);
      expect(parseThemeMode('weird'), ThemeMode.system);
      expect(
        parseSupportedLocale('hi', const ['en', 'hi']),
        const Locale('hi'),
      );
      expect(
        parseSupportedLocale('xx', const ['en', 'hi']),
        const Locale('en'),
      );
    });
  });
}
