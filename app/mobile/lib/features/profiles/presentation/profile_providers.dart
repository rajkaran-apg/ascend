import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/logging/app_logger.dart';
import 'package:ascend_app/features/hydration/presentation/hydration_providers.dart';
import 'package:ascend_app/features/profiles/data/biometric_auth_service.dart';
import 'package:ascend_app/features/profiles/data/drift_profile_management_repository.dart';
import 'package:ascend_app/features/profiles/data/profile_pin_service.dart';
import 'package:ascend_app/features/profiles/domain/profile_management_repository.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable PIN service bound to Step 12's [secureKeyStoreProvider].
final profilePinServiceProvider = Provider<ProfilePinService>(
  (Ref ref) => ProfilePinService(ref.watch(secureKeyStoreProvider)),
);

/// Injectable biometric authentication service.
final biometricAuthServiceProvider = Provider<BiometricAuthService>(
  (Ref ref) => LocalAuthBiometricService(),
);

/// Domain repository wrapping Step 12's encrypted `ProfileRepository`.
final profileManagementRepositoryProvider =
    Provider<ProfileManagementRepository>(
      (Ref ref) => DriftProfileManagementRepository(
        ref.watch(profileRepositoryProvider),
      ),
    );

/// Immutable session state for multi-profile management.
class ProfileSessionState {
  const ProfileSessionState({
    this.profiles = const <ProfileSummary>[],
    this.activeProfile,
    this.isLocked = false,
    this.isLoading = false,
    this.isSwitching = false,
    this.errorMessage,
    this.hydrated = false,
  });

  final List<ProfileSummary> profiles;
  final ProfileSummary? activeProfile;
  final bool isLocked;
  final bool isLoading;
  final bool isSwitching;
  final String? errorMessage;
  final bool hydrated;

  ProfileSessionState copyWith({
    List<ProfileSummary>? profiles,
    ProfileSummary? activeProfile,
    bool clearActiveProfile = false,
    bool? isLocked,
    bool? isLoading,
    bool? isSwitching,
    String? errorMessage,
    bool clearError = false,
    bool? hydrated,
  }) {
    return ProfileSessionState(
      profiles: profiles ?? this.profiles,
      activeProfile: clearActiveProfile
          ? null
          : (activeProfile ?? this.activeProfile),
      isLocked: isLocked ?? this.isLocked,
      isLoading: isLoading ?? this.isLoading,
      isSwitching: isSwitching ?? this.isSwitching,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      hydrated: hydrated ?? this.hydrated,
    );
  }
}

/// Manages local profile loading, creation, safe switching, locking, editing,
/// and cascading deletion.
///
/// Concurrency & stale-data defense:
/// - Every switch increments [_switchToken]. If another switch starts while a
///   database call is in flight, the superseded call exits without touching
///   session state or `activeProfileIdProvider`.
/// - When switching away from a profile, `activeProfileIdProvider` is cleared
///   first (or updated atomically only after lock validation) so downstream
///   profile-scoped caches never leak previous profile records.
class ProfileSessionNotifier extends Notifier<ProfileSessionState> {
  int _switchToken = 0;

  ProfileManagementRepository get _repo =>
      ref.read(profileManagementRepositoryProvider);

  ProfilePinService get _pinService => ref.read(profilePinServiceProvider);

  BiometricAuthService get _biometrics =>
      ref.read(biometricAuthServiceProvider);

  @override
  ProfileSessionState build() => const ProfileSessionState();

  /// Loads available profiles and restores the last active profile cleanly.
  ///
  /// Never bypasses PIN protection: if the remembered active profile has
  /// `securityEnabled == true`, session starts locked (`isLocked: true`) and
  /// `activeProfileIdProvider` stays `null` until unlocked!
  Future<void> hydrate() async {
    state = state.copyWith(isLoading: true, clearError: true);
    final token = ++_switchToken;
    try {
      final list = await _repo.listProfiles();
      if (token != _switchToken) return;

      ProfileSummary? active;
      for (final p in list) {
        if (p.isActive) {
          active = p;
          break;
        }
      }
      // If active profile was removed or unset, do NOT silently unlock a
      // protected profile — select null and let user pick explicitly.
      final shouldLock = active != null && active.securityEnabled;
      ref
          .read(activeProfileIdProvider.notifier)
          .select(shouldLock ? null : active?.id);

      state = state.copyWith(
        profiles: list,
        activeProfile: active,
        clearActiveProfile: active == null,
        isLocked: shouldLock,
        isLoading: false,
        hydrated: true,
      );
    } on Object {
      if (token != _switchToken) return;
      state = state.copyWith(
        isLoading: false,
        hydrated: true,
        errorMessage: 'Unable to load local profiles safely.',
      );
    }
  }

  /// Creates a new local profile and its default settings atomically.
  Future<ProfileDetails> createProfile({
    required String displayName,
    required String avatarKey,
    required ProfilePreferences preferences,
    bool leagueOptIn = false,
    bool makeActive = true,
  }) async {
    final created = await _repo.createProfile(
      displayName: displayName,
      avatarKey: avatarKey,
      preferences: preferences,
      leagueOptIn: leagueOptIn,
      makeActive: makeActive,
    );
    final list = await _repo.listProfiles();
    if (makeActive) {
      ref.read(activeProfileIdProvider.notifier).select(created.summary.id);
    }
    state = state.copyWith(
      profiles: list,
      activeProfile: makeActive ? created.summary : state.activeProfile,
      isLocked: makeActive ? false : state.isLocked,
      clearError: true,
      hydrated: true,
    );
    return created;
  }

  /// Switches to [profileId] safely with monotonic token cancellation.
  ///
  /// Returns `true` if the profile is now active & unlocked, or `false` if it
  /// requires unlock first (caller routes to `/profiles/:id/unlock`) or was
  /// superseded by a newer switch request.
  Future<bool> switchProfile(String profileId) async {
    final token = ++_switchToken;
    // Clear active profile scope immediately so outgoing cached data cannot
    // linger on screen while loading the incoming profile.
    ref.read(activeProfileIdProvider.notifier).select(null);
    state = state.copyWith(isSwitching: true, clearError: true);

    try {
      final details = await _repo.getProfileDetails(profileId);
      if (token != _switchToken) return false;
      if (details == null) {
        state = state.copyWith(
          isSwitching: false,
          errorMessage: 'Selected profile could not be found.',
        );
        return false;
      }

      if (details.summary.securityEnabled) {
        // Require explicit PIN/biometric verification before setting active
        // scope or marking DB active!
        state = state.copyWith(
          activeProfile: details.summary,
          isLocked: true,
          isSwitching: false,
        );
        return false;
      }

      final activated = await _repo.setActiveProfile(profileId);
      if (token != _switchToken) return false;
      final list = await _repo.listProfiles();
      if (token != _switchToken) return false;

      ref.read(activeProfileIdProvider.notifier).select(activated.id);
      state = state.copyWith(
        profiles: list,
        activeProfile: activated,
        isLocked: false,
        isSwitching: false,
      );
      return true;
    } on Object {
      if (token != _switchToken) return false;
      state = state.copyWith(
        isSwitching: false,
        errorMessage: 'Could not switch profiles cleanly.',
      );
      return false;
    }
  }

  /// Verifies a PIN and unlocks [profileId] as the active profile on success.
  Future<PinVerificationResult> unlockWithPin({
    required String profileId,
    required String pin,
  }) async {
    final result = await _pinService.verifyPin(
      profileId: profileId,
      candidatePin: pin,
    );
    if (!result.success) {
      return result;
    }
    await _completeUnlock(profileId);
    return result;
  }

  /// Attempts native biometric unlock for a protected profile.
  Future<BiometricOutcome> unlockWithBiometrics(String profileId) async {
    final details = await _repo.getProfileDetails(profileId);
    if (details == null || !details.summary.biometricEnabled) {
      return BiometricOutcome.unavailable;
    }
    final outcome = await _biometrics.authenticate(
      reason: 'Unlock your ASCEND profile',
    );
    if (outcome == BiometricOutcome.authenticated) {
      await _completeUnlock(profileId);
    }
    return outcome;
  }

  Future<void> _completeUnlock(String profileId) async {
    final token = ++_switchToken;
    final activated = await _repo.setActiveProfile(profileId);
    if (token != _switchToken) return;
    final list = await _repo.listProfiles();
    if (token != _switchToken) return;
    ref.read(activeProfileIdProvider.notifier).select(activated.id);
    state = state.copyWith(
      profiles: list,
      activeProfile: activated,
      isLocked: false,
      isSwitching: false,
      clearError: true,
    );
  }

  /// Locks the currently active profile in memory if it has PIN protection.
  void lockIfProtected() {
    final active = state.activeProfile;
    if (active != null && active.securityEnabled) {
      ref.read(activeProfileIdProvider.notifier).select(null);
      state = state.copyWith(isLocked: true);
    }
  }

  /// Updates mutable profile info & preferences without disturbing other data.
  Future<void> updateProfile({
    required String profileId,
    String? displayName,
    String? avatarKey,
    bool? leagueOptIn,
    ProfilePreferences? preferences,
  }) async {
    await _repo.updateProfile(
      profileId: profileId,
      displayName: displayName,
      avatarKey: avatarKey,
      leagueOptIn: leagueOptIn,
      preferences: preferences,
    );
    await _refreshListAndActive(profileId);
  }

  /// Enables or replaces PIN protection for [profileId].
  Future<void> configurePin({
    required String profileId,
    required String newPin,
    required String confirmPin,
    String? currentPin,
  }) async {
    final hasExisting = await _pinService.hasPin(profileId);
    if (hasExisting) {
      if (currentPin == null) {
        throw const ProfileFailure(
          ProfileFailureCode.pinIncorrect,
          'Enter your current PIN to change it.',
        );
      }
      await _pinService.changePin(
        profileId: profileId,
        currentPin: currentPin,
        newPin: newPin,
        confirmNewPin: confirmPin,
      );
    } else {
      await _pinService.setPin(
        profileId: profileId,
        pin: newPin,
        confirmPin: confirmPin,
      );
    }
    await _repo.updateProfile(profileId: profileId, securityEnabled: true);
    await _refreshListAndActive(profileId);
  }

  /// Removes PIN protection (and disables biometrics) after verifying current
  /// PIN.
  Future<void> removePin({
    required String profileId,
    required String currentPin,
  }) async {
    await _pinService.removePin(profileId: profileId, currentPin: currentPin);
    await _repo.updateProfile(
      profileId: profileId,
      securityEnabled: false,
      biometricEnabled: false,
    );
    await _refreshListAndActive(profileId);
  }

  /// Toggles biometric unlock only when a PIN is already configured and the
  /// device supports enrolled biometrics.
  Future<BiometricOutcome> setBiometricEnabled({
    required String profileId,
    required bool enabled,
  }) async {
    if (!enabled) {
      await _repo.updateProfile(profileId: profileId, biometricEnabled: false);
      await _refreshListAndActive(profileId);
      return BiometricOutcome.authenticated;
    }

    final details = await _repo.getProfileDetails(profileId);
    if (details == null || !details.summary.securityEnabled) {
      throw const ProfileFailure(
        ProfileFailureCode.pinNotConfigured,
        'Enable a PIN before turning on biometric unlock.',
      );
    }

    final outcome = await _biometrics.authenticate(
      reason: 'Confirm biometrics to enable profile unlock',
    );
    if (outcome == BiometricOutcome.authenticated) {
      await _repo.updateProfile(profileId: profileId, biometricEnabled: true);
      await _refreshListAndActive(profileId);
    }
    return outcome;
  }

  /// Permanently deletes [profileId], clears its PIN material, clears caches,
  /// and handles deleting the active or final profile cleanly.
  Future<bool> deleteProfile(String profileId) async {
    final token = ++_switchToken;
    final wasActive = state.activeProfile?.id == profileId;
    final deleted = await _repo.deleteProfile(profileId);
    if (!deleted) return false;

    await _pinService.clearPinMaterial(profileId);
    await ref
        .read(localNotificationGatewayProvider)
        .cancelProfileSchedule(profileId);
    if (token != _switchToken) return true;

    final remaining = await _repo.listProfiles();
    if (wasActive) {
      ref.read(activeProfileIdProvider.notifier).select(null);
    }

    AppLogger.info('Local profile deleted (remaining: ${remaining.length}).');
    state = state.copyWith(
      profiles: remaining,
      activeProfile: wasActive ? null : state.activeProfile,
      clearActiveProfile: wasActive,
      isLocked: wasActive ? false : state.isLocked,
      clearError: true,
    );
    return true;
  }

  Future<void> _refreshListAndActive(String updatedId) async {
    final list = await _repo.listProfiles();
    ProfileSummary? nextActive = state.activeProfile;
    if (state.activeProfile?.id == updatedId) {
      nextActive = null;
      for (final p in list) {
        if (p.id == updatedId) {
          nextActive = p;
          break;
        }
      }
    }
    state = state.copyWith(
      profiles: list,
      activeProfile: nextActive,
      clearActiveProfile: nextActive == null,
      clearError: true,
    );
  }
}

final profileSessionProvider =
    NotifierProvider<ProfileSessionNotifier, ProfileSessionState>(
      ProfileSessionNotifier.new,
    );
