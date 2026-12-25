import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

/// Repository managing local profiles, default settings, active switching,
/// and cascading deletion.
///
/// Deletion strategy:
/// - **Hard cascade delete inside a single SQLite transaction**: removing a
///   profile row cascades through every profile-owned table (`ON DELETE
///   CASCADE`). Callers receive the deleted profile ID so higher layers can
///   cancel OS notifications, clear widget snapshots, and wipe temp caches.
/// - No cloud recovery exists; UI layers must require explicit confirmation
///   before invoking [deleteProfile].
class ProfileRepository {
  ProfileRepository(this._db, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final Uuid _uuid;

  /// Creates a new local profile and its matching default settings atomically.
  Future<Profile> createProfile({
    required String displayName,
    String? avatarKey,
    bool leagueOptIn = false,
    String themeMode = 'system',
    String localeCode = 'en',
    int dailyHydrationTargetMl = 2500,
    bool makeActive = false,
    DateTime? now,
  }) async {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      throw const DatabaseFailure(
        DatabaseFailureCode.constraintViolation,
        'Profile display name cannot be empty.',
      );
    }

    final id = _uuid.v4();
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;

    return _db.transaction(() async {
      if (makeActive) {
        await _db
            .update(_db.profiles)
            .write(const ProfilesCompanion(isActive: Value(false)));
      }

      final profile = await _db
          .into(_db.profiles)
          .insertReturning(
            ProfilesCompanion.insert(
              id: id,
              displayName: trimmed,
              avatarKey: Value(avatarKey),
              leagueOptIn: Value(leagueOptIn),
              isActive: Value(makeActive),
              createdAt: epochMs,
              lastActiveAt: epochMs,
            ),
          );

      await _db
          .into(_db.profileSettings)
          .insert(
            ProfileSettingsCompanion.insert(
              profileId: id,
              themeMode: Value(themeMode),
              localeCode: Value(localeCode),
              dailyHydrationTargetMl: Value(dailyHydrationTargetMl),
              updatedAt: epochMs,
            ),
          );

      return profile;
    });
  }

  /// Lists all non-deleted local profiles ordered by creation date.
  Future<List<Profile>> listProfiles() {
    return (_db.select(_db.profiles)
          ..where(($ProfilesTable tbl) => tbl.isDeleted.equals(false))
          ..orderBy([($ProfilesTable tbl) => OrderingTerm.asc(tbl.createdAt)]))
        .get();
  }

  /// Returns the profile for [profileId], or `null` if missing/deleted.
  Future<Profile?> getProfile(String profileId) {
    return (_db.select(_db.profiles)..where(
          ($ProfilesTable tbl) =>
              tbl.id.equals(profileId) & tbl.isDeleted.equals(false),
        ))
        .getSingleOrNull();
  }

  /// Returns the settings row for [profileId], or `null` if missing.
  Future<ProfileSetting?> getSettings(String profileId) {
    return (_db.select(_db.profileSettings)..where(
          ($ProfileSettingsTable tbl) => tbl.profileId.equals(profileId),
        ))
        .getSingleOrNull();
  }

  /// Marks [profileId] as the sole active profile and updates `lastActiveAt`.
  Future<Profile> setActiveProfile(String profileId, {DateTime? now}) async {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    return _db.transaction(() async {
      final existing = await getProfile(profileId);
      if (existing == null) {
        throw const DatabaseFailure(
          DatabaseFailureCode.profileNotFound,
          'Cannot switch to a profile that does not exist.',
        );
      }

      await _db
          .update(_db.profiles)
          .write(const ProfilesCompanion(isActive: Value(false)));
      await (_db.update(
        _db.profiles,
      )..where(($ProfilesTable tbl) => tbl.id.equals(profileId))).write(
        ProfilesCompanion(
          isActive: const Value(true),
          lastActiveAt: Value(epochMs),
        ),
      );
      return (await getProfile(profileId))!;
    });
  }

  /// Returns the currently active profile, or `null` if none is selected.
  Future<Profile?> getActiveProfile() {
    return (_db.select(_db.profiles)..where(
          ($ProfilesTable tbl) =>
              tbl.isActive.equals(true) & tbl.isDeleted.equals(false),
        ))
        .getSingleOrNull();
  }

  /// Updates mutable profile metadata.
  Future<bool> updateProfile({
    required String profileId,
    String? displayName,
    String? avatarKey,
    bool? leagueOptIn,
    bool? securityEnabled,
    bool? biometricEnabled,
  }) async {
    final updated =
        await (_db.update(_db.profiles)..where(
              ($ProfilesTable tbl) =>
                  tbl.id.equals(profileId) & tbl.isDeleted.equals(false),
            ))
            .write(
              ProfilesCompanion(
                displayName: displayName == null
                    ? const Value.absent()
                    : Value(displayName.trim()),
                avatarKey: avatarKey == null
                    ? const Value.absent()
                    : Value(avatarKey),
                leagueOptIn: leagueOptIn == null
                    ? const Value.absent()
                    : Value(leagueOptIn),
                securityEnabled: securityEnabled == null
                    ? const Value.absent()
                    : Value(securityEnabled),
                biometricEnabled: biometricEnabled == null
                    ? const Value.absent()
                    : Value(biometricEnabled),
              ),
            );
    return updated > 0;
  }

  /// Updates profile-scoped settings.
  Future<bool> updateSettings({
    required String profileId,
    String? weightUnit,
    String? volumeUnit,
    String? energyUnit,
    String? themeMode,
    String? localeCode,
    int? dailyHydrationTargetMl,
    bool? notificationsEnabled,
    DateTime? now,
  }) async {
    final epochMs = (now ?? DateTime.now().toUtc()).millisecondsSinceEpoch;
    final updated =
        await (_db.update(_db.profileSettings)..where(
              ($ProfileSettingsTable tbl) => tbl.profileId.equals(profileId),
            ))
            .write(
              ProfileSettingsCompanion(
                weightUnit: weightUnit == null
                    ? const Value.absent()
                    : Value(weightUnit),
                volumeUnit: volumeUnit == null
                    ? const Value.absent()
                    : Value(volumeUnit),
                energyUnit: energyUnit == null
                    ? const Value.absent()
                    : Value(energyUnit),
                themeMode: themeMode == null
                    ? const Value.absent()
                    : Value(themeMode),
                localeCode: localeCode == null
                    ? const Value.absent()
                    : Value(localeCode),
                dailyHydrationTargetMl: dailyHydrationTargetMl == null
                    ? const Value.absent()
                    : Value(dailyHydrationTargetMl),
                notificationsEnabled: notificationsEnabled == null
                    ? const Value.absent()
                    : Value(notificationsEnabled),
                updatedAt: Value(epochMs),
              ),
            );
    return updated > 0;
  }

  /// Permanently deletes [profileId] and cascades all profile-owned records.
  ///
  /// Returns `true` if the profile existed and was removed.
  Future<bool> deleteProfile(String profileId) async {
    return _db.transaction(() async {
      final deleted = await (_db.delete(
        _db.profiles,
      )..where(($ProfilesTable tbl) => tbl.id.equals(profileId))).go();
      return deleted > 0;
    });
  }
}
