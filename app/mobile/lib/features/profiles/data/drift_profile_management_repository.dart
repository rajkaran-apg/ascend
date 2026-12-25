import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/shared/repositories/profile_repository.dart';

/// Adapts Step 12's encrypted [ProfileRepository] to the Step 13 domain
/// [ProfileManagementRepository] contract without duplicating SQL or schema.
class DriftProfileManagementRepository implements ProfileManagementRepository {
  DriftProfileManagementRepository(this._repo);

  final ProfileRepository _repo;

  ProfileSummary _mapSummary(Profile p) => ProfileSummary(
    id: p.id,
    displayName: p.displayName,
    avatarKey: AvatarOption.fromKey(p.avatarKey).key,
    securityEnabled: p.securityEnabled,
    biometricEnabled: p.biometricEnabled,
    leagueOptIn: p.leagueOptIn,
    isActive: p.isActive,
    createdAt: DateTime.fromMillisecondsSinceEpoch(p.createdAt, isUtc: true),
    lastActiveAt: DateTime.fromMillisecondsSinceEpoch(
      p.lastActiveAt,
      isUtc: true,
    ),
  );

  ProfilePreferences _mapPrefs(ProfileSetting? s) {
    if (s == null) return const ProfilePreferences();
    return ProfilePreferences(
      weightUnit: s.weightUnit,
      volumeUnit: s.volumeUnit,
      energyUnit: s.energyUnit,
      themeMode: s.themeMode,
      localeCode: s.localeCode,
      dailyHydrationTargetMl: s.dailyHydrationTargetMl,
      notificationsEnabled: s.notificationsEnabled,
    );
  }

  @override
  Future<List<ProfileSummary>> listProfiles() async {
    final rows = await _repo.listProfiles();
    return rows.map(_mapSummary).toList(growable: false);
  }

  @override
  Future<ProfileDetails?> getProfileDetails(String profileId) async {
    final profile = await _repo.getProfile(profileId);
    if (profile == null) return null;
    final settings = await _repo.getSettings(profileId);
    return ProfileDetails(
      summary: _mapSummary(profile),
      preferences: _mapPrefs(settings),
    );
  }

  @override
  Future<ProfileSummary?> getActiveProfile() async {
    final active = await _repo.getActiveProfile();
    return active == null ? null : _mapSummary(active);
  }

  @override
  Future<ProfileDetails> createProfile({
    required String displayName,
    required String avatarKey,
    required ProfilePreferences preferences,
    bool leagueOptIn = false,
    bool makeActive = false,
  }) async {
    final nameErr = ProfileValidators.validateDisplayName(displayName);
    if (nameErr != null) {
      throw ProfileFailure(
        displayName.trim().isEmpty
            ? ProfileFailureCode.emptyName
            : ProfileFailureCode.nameTooLong,
        nameErr,
      );
    }

    final created = await _repo.createProfile(
      displayName: displayName.trim(),
      avatarKey: AvatarOption.fromKey(avatarKey).key,
      leagueOptIn: leagueOptIn,
      themeMode: preferences.themeMode,
      localeCode: preferences.localeCode,
      dailyHydrationTargetMl: preferences.dailyHydrationTargetMl,
      makeActive: makeActive,
    );
    await _repo.updateSettings(
      profileId: created.id,
      weightUnit: preferences.weightUnit,
      volumeUnit: preferences.volumeUnit,
      energyUnit: preferences.energyUnit,
      themeMode: preferences.themeMode,
      localeCode: preferences.localeCode,
      dailyHydrationTargetMl: preferences.dailyHydrationTargetMl,
      notificationsEnabled: preferences.notificationsEnabled,
    );
    return (await getProfileDetails(created.id))!;
  }

  @override
  Future<void> updateProfile({
    required String profileId,
    String? displayName,
    String? avatarKey,
    bool? leagueOptIn,
    bool? securityEnabled,
    bool? biometricEnabled,
    ProfilePreferences? preferences,
  }) async {
    if (displayName != null) {
      final nameErr = ProfileValidators.validateDisplayName(displayName);
      if (nameErr != null) {
        throw ProfileFailure(
          displayName.trim().isEmpty
              ? ProfileFailureCode.emptyName
              : ProfileFailureCode.nameTooLong,
          nameErr,
        );
      }
    }

    final updated = await _repo.updateProfile(
      profileId: profileId,
      displayName: displayName?.trim(),
      avatarKey: avatarKey == null ? null : AvatarOption.fromKey(avatarKey).key,
      leagueOptIn: leagueOptIn,
      securityEnabled: securityEnabled,
      biometricEnabled: biometricEnabled,
    );
    if (!updated) {
      throw const ProfileFailure(
        ProfileFailureCode.profileNotFound,
        'Profile no longer exists.',
      );
    }

    if (preferences != null) {
      await _repo.updateSettings(
        profileId: profileId,
        weightUnit: preferences.weightUnit,
        volumeUnit: preferences.volumeUnit,
        energyUnit: preferences.energyUnit,
        themeMode: preferences.themeMode,
        localeCode: preferences.localeCode,
        dailyHydrationTargetMl: preferences.dailyHydrationTargetMl,
        notificationsEnabled: preferences.notificationsEnabled,
      );
    }
  }

  @override
  Future<ProfileSummary> setActiveProfile(String profileId) async {
    final row = await _repo.setActiveProfile(profileId);
    return _mapSummary(row);
  }

  @override
  Future<bool> deleteProfile(String profileId) =>
      _repo.deleteProfile(profileId);
}
