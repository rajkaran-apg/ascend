import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/bootstrap/ascend_app.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _StartupNotifierStub extends DatabaseStartupStateNotifier {
  _StartupNotifierStub(this._initial);

  final DatabaseInitResult? _initial;

  @override
  DatabaseInitResult? build() => _initial;
}

class _SequenceStartupNotifier extends DatabaseStartupStateNotifier {
  _SequenceStartupNotifier(this._initial, this._onRetry);

  final DatabaseInitResult _initial;
  final Future<DatabaseInitResult> Function() _onRetry;
  int retryCalls = 0;

  @override
  DatabaseInitResult? build() => _initial;

  @override
  Future<DatabaseInitResult> retry() async {
    final current = state;
    if (current is DatabaseInitLoading) return current;
    if (current is DatabaseInitError && !current.failure.isRetryable) {
      return current;
    }
    retryCalls += 1;
    state = const DatabaseInitLoading();
    final next = await _onRetry();
    state = next;
    return next;
  }
}

class _FakeSessionNotifier extends ProfileSessionNotifier {
  _FakeSessionNotifier(this._initial);
  final ProfileSessionState _initial;

  @override
  ProfileSessionState build() => _initial;

  @override
  Future<void> hydrate() async {}
}

class _EmptyProfileRepo implements ProfileManagementRepository {
  @override
  Future<List<ProfileSummary>> listProfiles() async => const <ProfileSummary>[];

  @override
  Future<ProfileDetails?> getProfileDetails(String profileId) async => null;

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

const DatabaseHealthStatus _healthyStatus = DatabaseHealthStatus(
  schemaVersion: 1,
  sqliteVersion: '3.54.1',
  cipher: 'chacha20',
  mcVersion: '2.8.0',
  fts5Available: true,
  foreignKeyViolations: 0,
);

void main() {
  testWidgets(
    'ASCEND app renders loading screen when database init has not completed',
    (WidgetTester tester) async {
      await tester.pumpWidget(const ProviderScope(child: AscendApp()));
      await tester.pump();

      expect(find.text('Preparing secure local storage…'), findsOneWidget);
      expect(find.text('Home'), findsNothing);
      expect(find.text('Local Profiles'), findsNothing);
    },
  );

  testWidgets(
    'ASCEND app redirects to profiles when DB succeeds with no profiles',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseStartupStateProvider.overrideWith(
              () => _StartupNotifierStub(
                const DatabaseInitSuccess(_healthyStatus),
              ),
            ),
            profileManagementRepositoryProvider.overrideWithValue(
              _EmptyProfileRepo(),
            ),
            profileSessionProvider.overrideWith(
              () => _FakeSessionNotifier(
                const ProfileSessionState(hydrated: true),
              ),
            ),
          ],
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Local Profiles'), findsOneWidget);
      expect(find.text('No profiles yet'), findsOneWidget);
    },
  );

  testWidgets(
    'ASCEND app shows safe error screen with retry for retryable failure and recovers',
    (WidgetTester tester) async {
      const secretMarker = 'super-secret-path-and-key-marker';
      final notifier = _SequenceStartupNotifier(
        const DatabaseInitError(
          DatabaseFailure(
            DatabaseFailureCode.keyStoreUnavailable,
            'Internal error containing $secretMarker',
            causeType: 'PlatformException',
          ),
        ),
        () async => const DatabaseInitSuccess(_healthyStatus),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseStartupStateProvider.overrideWith(() => notifier),
            profileManagementRepositoryProvider.overrideWithValue(
              _EmptyProfileRepo(),
            ),
            profileSessionProvider.overrideWith(
              () => _FakeSessionNotifier(
                const ProfileSessionState(hydrated: true),
              ),
            ),
          ],
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unable to open local database'), findsOneWidget);
      expect(find.textContaining(secretMarker), findsNothing);
      expect(
        find.text(
          'Your existing local data has not been deleted or overwritten.',
        ),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);

      await tester.tap(find.text('Try again'));
      await tester.pumpAndSettle();

      expect(notifier.retryCalls, equals(1));
      expect(find.text('Local Profiles'), findsOneWidget);
    },
  );

  testWidgets(
    'ASCEND app hides retry button for non-retryable key mismatch failure',
    (WidgetTester tester) async {
      final notifier = _SequenceStartupNotifier(
        const DatabaseInitError(
          DatabaseFailure(
            DatabaseFailureCode.wrongKeyOrCorrupt,
            'Key mismatch internal detail',
          ),
        ),
        () async => const DatabaseInitSuccess(_healthyStatus),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            databaseStartupStateProvider.overrideWith(() => notifier),
          ],
          child: const AscendApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Unable to open local database'), findsOneWidget);
      expect(find.text('Try again'), findsNothing);
      expect(
        find.text(
          'Your existing local data has not been deleted or overwritten.',
        ),
        findsOneWidget,
      );
      expect(notifier.retryCalls, equals(0));
    },
  );

  test('DatabaseStartupStateNotifier.retry re-runs init and preserves error on repeated failure', () async {
    var openAttempts = 0;
    final container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWith((Ref ref) async {
          openAttempts += 1;
          throw const DatabaseFailure(
            DatabaseFailureCode.databaseUnavailable,
            'Temporary IO error',
          );
        }),
      ],
    );
    addTearDown(container.dispose);

    final first = await initializeDatabaseFoundation(container);
    expect(first, isA<DatabaseInitError>());
    expect(openAttempts, equals(1));

    final second = await container
        .read(databaseStartupStateProvider.notifier)
        .retry();
    expect(second, isA<DatabaseInitError>());
    expect(openAttempts, equals(2));
  });
}
