import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Explicit, mutually exclusive application gate states derived from real
/// startup, encrypted database, and profile-session state.
enum AppGateState {
  initializing,
  initializationFailed,
  noProfiles,
  profileSelectionRequired,
  profileSelected,
  profileLocked,
  profileUnlocked,
  profileSwitching,
  profileUnavailable,
  appReady,
}

/// Pure deterministic resolver mapping real app state into [AppGateState].
///
/// Kept pure (no Flutter/Riverpod side effects) so every transition edge case
/// is directly unit-testable.
AppGateState resolveAppGateState({
  required DatabaseInitResult? startup,
  required ProfileSessionState session,
  required String? activeProfileId,
}) {
  if (startup == null || startup is DatabaseInitLoading) {
    return AppGateState.initializing;
  }
  if (startup is DatabaseInitError) {
    return AppGateState.initializationFailed;
  }
  if (!session.hydrated || (session.isLoading && session.profiles.isEmpty)) {
    return AppGateState.initializing;
  }
  if (session.isSwitching) {
    return AppGateState.profileSwitching;
  }
  if (session.profiles.isEmpty) {
    return AppGateState.noProfiles;
  }

  final active = session.activeProfile;
  if (active == null) {
    if (session.errorMessage != null) {
      return AppGateState.profileUnavailable;
    }
    return AppGateState.profileSelectionRequired;
  }

  final existsInList = session.profiles.any(
    (ProfileSummary p) => p.id == active.id,
  );
  if (!existsInList) {
    return AppGateState.profileUnavailable;
  }
  if (session.isLocked) {
    return AppGateState.profileLocked;
  }
  if (activeProfileId == null || activeProfileId != active.id) {
    return AppGateState.profileSelected;
  }
  return AppGateState.appReady;
}

/// Tracks the latest [AppLifecycleState] observed by the root widget.
class AppLifecycleNotifier extends Notifier<AppLifecycleState?> {
  @override
  AppLifecycleState? build() => AppLifecycleState.resumed;

  void update(AppLifecycleState next) {
    state = next;
  }
}

final appLifecycleStateProvider =
    NotifierProvider<AppLifecycleNotifier, AppLifecycleState?>(
      AppLifecycleNotifier.new,
    );

/// Derives the authoritative [AppGateState] from DB startup state, profile
/// session state, and the scoped [activeProfileIdProvider].
final appGateStateProvider = Provider<AppGateState>((Ref ref) {
  final startup = ref.watch(databaseStartupStateProvider);
  final session = ref.watch(profileSessionProvider);
  final activeProfileId = ref.watch(activeProfileIdProvider);
  return resolveAppGateState(
    startup: startup,
    session: session,
    activeProfileId: activeProfileId,
  );
});

/// Represents a profile-scoped boundary object that is automatically recreated
/// whenever [activeProfileIdProvider] changes, preventing stale cross-profile
/// state in downstream feature providers.
class ProfileScopeContext {
  const ProfileScopeContext({required this.profileId, required this.epoch});

  final String? profileId;
  final int epoch;
}

/// Monotonic profile-scope token provider used to verify downstream
/// profile-scoped invalidation cleanly across profile switches and locks.
class ProfileScopeTokenNotifier extends Notifier<ProfileScopeContext> {
  int _epoch = 0;

  @override
  ProfileScopeContext build() {
    final profileId = ref.watch(activeProfileIdProvider);
    _epoch += 1;
    return ProfileScopeContext(profileId: profileId, epoch: _epoch);
  }
}

final profileScopeContextProvider =
    NotifierProvider<ProfileScopeTokenNotifier, ProfileScopeContext>(
      ProfileScopeTokenNotifier.new,
    );

/// Loads non-secret preferences (`themeMode`, `localeCode`, units) STRICTLY
/// for the currently unlocked active profile.
///
/// Returns `null` when locked or unselected so a locked profile's preferences
/// are never leaked before unlock.
final activeProfilePreferencesProvider = FutureProvider<ProfilePreferences?>((
  Ref ref,
) async {
  final activeProfileId = ref.watch(activeProfileIdProvider);
  if (activeProfileId == null) return null;

  final startup = ref.watch(databaseStartupStateProvider);
  if (startup is! DatabaseInitSuccess) return null;

  final repo = ref.watch(profileManagementRepositoryProvider);
  final details = await repo.getProfileDetails(activeProfileId);
  return details?.preferences;
});

/// Parses a persisted theme string safely into [ThemeMode].
ThemeMode parseThemeMode(String? raw) => switch (raw) {
  'light' => ThemeMode.light,
  'dark' => ThemeMode.dark,
  _ => ThemeMode.system,
};

/// Active [ThemeMode] restored from the unlocked profile's encrypted settings.
/// Falls back to [ThemeMode.system] when locked or uninitialized.
final appThemeModeProvider = Provider<ThemeMode>((Ref ref) {
  final prefsAsync = ref.watch(activeProfilePreferencesProvider);
  return prefsAsync.maybeWhen(
    data: (ProfilePreferences? prefs) => parseThemeMode(prefs?.themeMode),
    orElse: () => ThemeMode.system,
  );
});

/// Parses a persisted locale code safely into a supported [Locale].
Locale parseSupportedLocale(String? raw, List<String> supportedCodes) {
  if (raw != null && supportedCodes.contains(raw)) {
    return Locale(raw);
  }
  return const Locale('en');
}

/// Active [Locale] restored from the unlocked profile's encrypted settings.
/// Falls back to `Locale('en')` when locked or uninitialized.
///
/// Note: Full translated ARB string tables & `flutter_localizations` are not
/// yet bundled; UI copy remains English while the preference is wired end-to-end.
final appLocaleProvider = Provider<Locale>((Ref ref) {
  final config = ref.watch(appConfigProvider);
  final prefsAsync = ref.watch(activeProfilePreferencesProvider);
  return prefsAsync.maybeWhen(
    data: (ProfilePreferences? prefs) =>
        parseSupportedLocale(prefs?.localeCode, config.supportedLocaleCodes),
    orElse: () => const Locale('en'),
  );
});
