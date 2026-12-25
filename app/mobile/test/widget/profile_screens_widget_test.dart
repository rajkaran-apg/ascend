import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_list_screen.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/delete_profile_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _StubProfileRepo implements ProfileManagementRepository {
  _StubProfileRepo(this.items);
  final List<ProfileSummary> items;

  @override
  Future<List<ProfileSummary>> listProfiles() async => items;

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

void main() {
  testWidgets('ProfileListScreen renders empty state when no profiles exist', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          profileManagementRepositoryProvider.overrideWithValue(
            _StubProfileRepo(const <ProfileSummary>[]),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.dark,
          home: const ProfileListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('No profiles yet'), findsOneWidget);
    expect(find.text('Create profile'), findsOneWidget);
  });

  testWidgets('ProfileListScreen shows active pill and lock icon cleanly', (
    WidgetTester tester,
  ) async {
    final now = DateTime.utc(2026, 12, 25);
    final items = <ProfileSummary>[
      ProfileSummary(
        id: 'p1',
        displayName: 'Arjun',
        avatarKey: AvatarOption.blue.key,
        securityEnabled: false,
        biometricEnabled: false,
        leagueOptIn: false,
        isActive: true,
        createdAt: now,
        lastActiveAt: now,
      ),
      ProfileSummary(
        id: 'p2',
        displayName: 'Meera',
        avatarKey: AvatarOption.violet.key,
        securityEnabled: true,
        biometricEnabled: true,
        leagueOptIn: false,
        isActive: false,
        createdAt: now,
        lastActiveAt: now,
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          profileManagementRepositoryProvider.overrideWithValue(
            _StubProfileRepo(items),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const ProfileListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Arjun'), findsOneWidget);
    expect(find.text('Meera'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Protected'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
  });

  testWidgets(
    'Delete dialog gates permanent button behind confirmation checkbox',
    (WidgetTester tester) async {
      bool? dialogResult;
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
            body: Builder(
              builder: (BuildContext ctx) {
                return ElevatedButton(
                  onPressed: () async {
                    dialogResult = await showDeleteProfileDialog(
                      ctx,
                      profileName: 'Arjun',
                    );
                  },
                  child: const Text('Open'),
                );
              },
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final deleteBtn = find.widgetWithText(
        FilledButton,
        'Delete Arjun permanently',
      );
      expect(tester.widget<FilledButton>(deleteBtn).onPressed, isNull);

      await tester.tap(find.byType(CheckboxListTile));
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(deleteBtn).onPressed, isNotNull);

      await tester.tap(deleteBtn);
      await tester.pumpAndSettle();
      expect(dialogResult, isTrue);
    },
  );
}
