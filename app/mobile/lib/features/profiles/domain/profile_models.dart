import 'package:material_ui/material_ui.dart';

/// Curated offline local avatar choices aligned with Milestone 10 geometric
/// avatar tokens (`assets/images/avatars/`).
enum AvatarOption {
  blue('avatar-blue', 'Deep Blue', Color(0xFF2563EB), Color(0xFF60A5FA)),
  violet('avatar-violet', 'Violet', Color(0xFF6D28D9), Color(0xFFA78BFA)),
  emerald('avatar-emerald', 'Emerald', Color(0xFF047857), Color(0xFF34D399)),
  sky('avatar-sky', 'Sky', Color(0xFF0369A1), Color(0xFF38BDF8));

  const AvatarOption(this.key, this.label, this.primary, this.accent);

  final String key;
  final String label;
  final Color primary;
  final Color accent;

  static AvatarOption fromKey(String? key) {
    for (final option in AvatarOption.values) {
      if (option.key == key) return option;
    }
    return AvatarOption.blue;
  }
}

/// Safe immutable summary of a local profile exposed to profile-selection and
/// lock UIs. Never includes health metrics, reflections, or secret material.
class ProfileSummary {
  const ProfileSummary({
    required this.id,
    required this.displayName,
    required this.avatarKey,
    required this.securityEnabled,
    required this.biometricEnabled,
    required this.leagueOptIn,
    required this.isActive,
    required this.createdAt,
    required this.lastActiveAt,
  });

  final String id;
  final String displayName;
  final String avatarKey;
  final bool securityEnabled;
  final bool biometricEnabled;
  final bool leagueOptIn;
  final bool isActive;
  final DateTime createdAt;
  final DateTime lastActiveAt;
}

/// Editable non-secret preferences belonging to a single profile.
class ProfilePreferences {
  const ProfilePreferences({
    this.weightUnit = 'kg',
    this.volumeUnit = 'ml',
    this.energyUnit = 'kcal',
    this.themeMode = 'system',
    this.localeCode = 'en',
    this.dailyHydrationTargetMl = 2500,
    this.notificationsEnabled = false,
  });

  final String weightUnit;
  final String volumeUnit;
  final String energyUnit;
  final String themeMode;
  final String localeCode;
  final int dailyHydrationTargetMl;
  final bool notificationsEnabled;

  ProfilePreferences copyWith({
    String? weightUnit,
    String? volumeUnit,
    String? energyUnit,
    String? themeMode,
    String? localeCode,
    int? dailyHydrationTargetMl,
    bool? notificationsEnabled,
  }) {
    return ProfilePreferences(
      weightUnit: weightUnit ?? this.weightUnit,
      volumeUnit: volumeUnit ?? this.volumeUnit,
      energyUnit: energyUnit ?? this.energyUnit,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      dailyHydrationTargetMl:
          dailyHydrationTargetMl ?? this.dailyHydrationTargetMl,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }
}

/// Combined profile metadata and settings.
class ProfileDetails {
  const ProfileDetails({required this.summary, required this.preferences});

  final ProfileSummary summary;
  final ProfilePreferences preferences;
}

/// Typed failure codes for profile-management operations.
enum ProfileFailureCode {
  emptyName,
  nameTooLong,
  invalidPinFormat,
  pinMismatch,
  pinIncorrect,
  pinLockedOut,
  pinNotConfigured,
  securityMaterialCorrupt,
  biometricUnavailable,
  biometricCancelled,
  biometricFailed,
  profileNotFound,
  switchCancelled,
  storageError,
}

/// Safe domain exception carrying no PINs, hashes, or private records.
class ProfileFailure implements Exception {
  const ProfileFailure(this.code, this.message, {this.retryAfterSeconds});

  final ProfileFailureCode code;
  final String message;
  final int? retryAfterSeconds;

  @override
  String toString() => 'ProfileFailure(${code.name}): $message';
}

/// Result returned when verifying a profile PIN.
class PinVerificationResult {
  const PinVerificationResult._({
    required this.success,
    this.failedAttempts = 0,
    this.retryAfterSeconds = 0,
    this.failureCode,
  });

  const PinVerificationResult.verified() : this._(success: true);

  const PinVerificationResult.incorrect({
    required int failedAttempts,
    required int retryAfterSeconds,
  }) : this._(
         success: false,
         failedAttempts: failedAttempts,
         retryAfterSeconds: retryAfterSeconds,
         failureCode: retryAfterSeconds > 0
             ? ProfileFailureCode.pinLockedOut
             : ProfileFailureCode.pinIncorrect,
       );

  const PinVerificationResult.lockedOut({
    required int failedAttempts,
    required int retryAfterSeconds,
  }) : this._(
         success: false,
         failedAttempts: failedAttempts,
         retryAfterSeconds: retryAfterSeconds,
         failureCode: ProfileFailureCode.pinLockedOut,
       );

  const PinVerificationResult.unavailable(ProfileFailureCode code)
    : this._(success: false, failureCode: code);

  final bool success;
  final int failedAttempts;
  final int retryAfterSeconds;
  final ProfileFailureCode? failureCode;
}

/// Result returned by native biometric authentication checks.
enum BiometricOutcome { authenticated, cancelled, failed, unavailable }

/// Input validation helpers shared across domain use cases and UI forms.
abstract final class ProfileValidators {
  static const int maxDisplayNameLength = 40;
  static const int minPinLength = 4;
  static const int maxPinLength = 8;

  static final RegExp _digitsOnly = RegExp(r'^\d+$');

  /// Validates a profile display name and returns a clean error message or
  /// `null` when valid.
  static String? validateDisplayName(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return 'Please enter a display name.';
    }
    if (trimmed.length > maxDisplayNameLength) {
      return 'Keep the name under $maxDisplayNameLength characters.';
    }
    return null;
  }

  /// Validates a numeric PIN (4–8 digits).
  static String? validatePin(String raw) {
    if (raw.length < minPinLength || raw.length > maxPinLength) {
      return 'Enter a $minPinLength to $maxPinLength digit PIN.';
    }
    if (!_digitsOnly.hasMatch(raw)) {
      return 'PIN must contain digits only.';
    }
    return null;
  }
}
