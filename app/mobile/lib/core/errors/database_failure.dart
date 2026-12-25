/// Typed failure codes for ASCEND's local encrypted database foundation.
///
/// Messages must never contain encryption keys, PINs, passwords, or private
/// user records.
enum DatabaseFailureCode {
  missingKey,
  invalidKey,
  keyStoreUnavailable,
  encryptionUnavailable,
  wrongKeyOrCorrupt,
  migrationFailed,
  profileNotFound,
  recordNotFound,
  constraintViolation,
  databaseUnavailable,
}

/// Safe, structured exception raised by the database and key-management layer.
class DatabaseFailure implements Exception {
  const DatabaseFailure(this.code, this.message, {this.causeType});

  final DatabaseFailureCode code;
  final String message;
  final String? causeType;

  /// Whether retrying database initialization is safe and may resolve a
  /// transient failure without deleting or recreating user data.
  bool get isRetryable => switch (code) {
    DatabaseFailureCode.keyStoreUnavailable ||
    DatabaseFailureCode.databaseUnavailable ||
    DatabaseFailureCode.encryptionUnavailable => true,
    DatabaseFailureCode.missingKey ||
    DatabaseFailureCode.invalidKey ||
    DatabaseFailureCode.wrongKeyOrCorrupt ||
    DatabaseFailureCode.migrationFailed ||
    DatabaseFailureCode.profileNotFound ||
    DatabaseFailureCode.recordNotFound ||
    DatabaseFailureCode.constraintViolation => false,
  };

  /// Privacy-safe copy suitable for display in UI error screens.
  ///
  /// Deliberately omits file paths, key material, PINs, exception types, and
  /// low-level SQLite internals.
  String get userFacingMessage => switch (code) {
    DatabaseFailureCode.keyStoreUnavailable => 'Secure device storage is temporarily unavailable. Try again after unlocking your device.',
    DatabaseFailureCode.databaseUnavailable => 'The local encrypted database could not be opened right now. Please try again.',
    DatabaseFailureCode.encryptionUnavailable => 'Local database encryption is unavailable on this runtime. Please try again or update the app.',
    DatabaseFailureCode.missingKey => 'The encryption key needed to unlock your existing data is missing. ASCEND stopped safely so nothing is overwritten.',
    DatabaseFailureCode.invalidKey => 'The stored encryption key format is invalid. ASCEND stopped safely so nothing is overwritten.',
    DatabaseFailureCode.wrongKeyOrCorrupt => 'Your existing encrypted data could not be unlocked with the stored key. ASCEND stopped safely to protect it.',
    DatabaseFailureCode.migrationFailed => 'Your local data uses a newer or incompatible structure that this version cannot update safely.',
    DatabaseFailureCode.constraintViolation => 'A local data integrity check failed on startup. ASCEND stopped safely to prevent further damage.',
    DatabaseFailureCode.profileNotFound || DatabaseFailureCode.recordNotFound =>
      'A required local record could not be found during startup.',
  };

  @override
  String toString() {
    final suffix = causeType == null ? '' : ' [$causeType]';
    return 'DatabaseFailure(${code.name}): $message$suffix';
  }
}
