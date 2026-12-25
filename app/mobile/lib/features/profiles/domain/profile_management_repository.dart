import 'package:ascend_app/features/profiles/domain/profile_models.dart';

/// Domain contract for local multi-profile CRUD and active-profile tracking.
///
/// Implementations must scope all mutations cleanly and avoid exposing any
/// other profile's health or reflection records.
abstract interface class ProfileManagementRepository {
  Future<List<ProfileSummary>> listProfiles();

  Future<ProfileDetails?> getProfileDetails(String profileId);

  Future<ProfileSummary?> getActiveProfile();

  Future<ProfileDetails> createProfile({
    required String displayName,
    required String avatarKey,
    required ProfilePreferences preferences,
    bool leagueOptIn = false,
    bool makeActive = false,
  });

  Future<void> updateProfile({
    required String profileId,
    String? displayName,
    String? avatarKey,
    bool? leagueOptIn,
    bool? securityEnabled,
    bool? biometricEnabled,
    ProfilePreferences? preferences,
  });

  Future<ProfileSummary> setActiveProfile(String profileId);

  Future<bool> deleteProfile(String profileId);
}
