import 'dart:io';

import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/profiles/data/biometric_auth_service.dart';
import 'package:ascend_app/features/profiles/data/profile_pin_service.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/shared/repositories/hydration_foundation_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

class _MemKeyStore implements SecureKeyStore {
  final Map<String, String> values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}

class _FakeBiometricService implements BiometricAuthService {
  bool available = true;
  BiometricOutcome nextOutcome = BiometricOutcome.authenticated;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<BiometricOutcome> authenticate({required String reason}) async =>
      nextOutcome;
}

void main() {
  late Directory tempDir;
  late AppDatabase db;
  late _MemKeyStore keyStore;
  late _FakeBiometricService biometrics;
  late ProviderContainer container;

  setUp(() async {
    tempDir = Directory.systemTemp.createTempSync('ascend_profile_sess_');
    final file = File(p.join(tempDir.path, 'ascend.db'));
    db = await AppDatabase.openEncrypted(
      file: file,
      hexKey: DatabaseKeyManager.generateHexKey(),
      useBackgroundIsolate: false,
    );
    keyStore = _MemKeyStore();
    biometrics = _FakeBiometricService();

    container = ProviderContainer(
      overrides: [
        appDatabaseProvider.overrideWith((Ref ref) async => db),
        secureKeyStoreProvider.overrideWithValue(keyStore),
        profilePinServiceProvider.overrideWith(
          (Ref ref) => ProfilePinService(
            keyStore,
            kdfParams: const PinKdfParams.forTest(),
          ),
        ),
        biometricAuthServiceProvider.overrideWithValue(biometrics),
      ],
    );
    await container.read(appDatabaseProvider.future);
  });

  tearDown(() async {
    container.dispose();
    await db.close();
    if (tempDir.existsSync()) tempDir.deleteSync(recursive: true);
  });

  test('creates profiles with defaults, supports duplicate names, rejects invalid names', () async {
    final notifier = container.read(profileSessionProvider.notifier);

    await expectLater(
      notifier.createProfile(
        displayName: '   ',
        avatarKey: AvatarOption.blue.key,
        preferences: const ProfilePreferences(),
      ),
      throwsA(isA<ProfileFailure>()),
    );

    final p1 = await notifier.createProfile(
      displayName: 'Arjun',
      avatarKey: AvatarOption.blue.key,
      preferences: const ProfilePreferences(
        weightUnit: 'kg',
        dailyHydrationTargetMl: 3000,
      ),
    );
    // Duplicate display name gets distinct ID — never collides.
    final p2 = await notifier.createProfile(
      displayName: 'Arjun',
      avatarKey: AvatarOption.violet.key,
      preferences: const ProfilePreferences(weightUnit: 'lb'),
    );

    expect(p1.summary.id, isNot(equals(p2.summary.id)));
    expect(p1.preferences.dailyHydrationTargetMl, equals(3000));
    expect(p2.preferences.weightUnit, equals('lb'));
    expect(container.read(activeProfileIdProvider), equals(p2.summary.id));
  });

  test(
    'rapid switching converges cleanly without stale activeProfileId',
    () async {
      final notifier = container.read(profileSessionProvider.notifier);
      final p1 = await notifier.createProfile(
        displayName: 'First',
        avatarKey: AvatarOption.blue.key,
        preferences: const ProfilePreferences(),
      );
      final p2 = await notifier.createProfile(
        displayName: 'Second',
        avatarKey: AvatarOption.emerald.key,
        preferences: const ProfilePreferences(),
      );

      final f1 = notifier.switchProfile(p1.summary.id);
      final f2 = notifier.switchProfile(p2.summary.id);
      final f3 = notifier.switchProfile(p1.summary.id);
      await Future.wait(<Future<bool>>[f1, f2, f3]);

      final state = container.read(profileSessionProvider);
      expect(state.activeProfile?.id, equals(p1.summary.id));
      expect(container.read(activeProfileIdProvider), equals(p1.summary.id));
      expect(state.isSwitching, isFalse);
    },
  );

  test(
    'PIN & biometric protection block switch, hydrate, and background resume',
    () async {
      final notifier = container.read(profileSessionProvider.notifier);
      final p1 = await notifier.createProfile(
        displayName: 'Open',
        avatarKey: AvatarOption.sky.key,
        preferences: const ProfilePreferences(),
      );
      final p2 = await notifier.createProfile(
        displayName: 'Locked',
        avatarKey: AvatarOption.violet.key,
        preferences: const ProfilePreferences(),
      );

      await notifier.configurePin(
        profileId: p2.summary.id,
        newPin: '2468',
        confirmPin: '2468',
      );
      await notifier.setBiometricEnabled(
        profileId: p2.summary.id,
        enabled: true,
      );

      // Backgrounding locks active protected profile & clears scope!
      notifier.lockIfProtected();
      expect(container.read(profileSessionProvider).isLocked, isTrue);
      expect(container.read(activeProfileIdProvider), isNull);

      // Hydrate simulating app restart does NOT bypass lock.
      await notifier.hydrate();
      expect(container.read(profileSessionProvider).isLocked, isTrue);
      expect(container.read(activeProfileIdProvider), isNull);

      // Switch to open works; switching back to locked keeps scope null until unlocked.
      expect(await notifier.switchProfile(p1.summary.id), isTrue);
      expect(await notifier.switchProfile(p2.summary.id), isFalse);
      expect(container.read(profileSessionProvider).isLocked, isTrue);
      expect(container.read(activeProfileIdProvider), isNull);

      // Biometric cancelled keeps profile locked.
      biometrics.nextOutcome = BiometricOutcome.cancelled;
      expect(
        await notifier.unlockWithBiometrics(p2.summary.id),
        equals(BiometricOutcome.cancelled),
      );
      expect(container.read(profileSessionProvider).isLocked, isTrue);

      // Biometric success unlocks cleanly.
      biometrics.nextOutcome = BiometricOutcome.authenticated;
      expect(
        await notifier.unlockWithBiometrics(p2.summary.id),
        equals(BiometricOutcome.authenticated),
      );
      expect(container.read(profileSessionProvider).isLocked, isFalse);
      expect(container.read(activeProfileIdProvider), equals(p2.summary.id));
    },
  );

  test('edits preserve unrelated preferences and deletion cascades without orphans', () async {
    final notifier = container.read(profileSessionProvider.notifier);
    final hydration = HydrationFoundationRepository(db);

    final p1 = await notifier.createProfile(
      displayName: 'Arjun',
      avatarKey: AvatarOption.blue.key,
      preferences: const ProfilePreferences(
        weightUnit: 'kg',
        volumeUnit: 'ml',
        dailyHydrationTargetMl: 2800,
      ),
    );
    final p2 = await notifier.createProfile(
      displayName: 'Meera',
      avatarKey: AvatarOption.emerald.key,
      preferences: const ProfilePreferences(),
    );

    await hydration.addEntry(
      profileId: p1.summary.id,
      localDateKey: '2026-12-25',
      amountMl: 500,
    );
    await hydration.addEntry(
      profileId: p2.summary.id,
      localDateKey: '2026-12-25',
      amountMl: 300,
    );

    await notifier.updateProfile(
      profileId: p1.summary.id,
      displayName: 'Arjun K.',
    );
    final details = await container
        .read(profileManagementRepositoryProvider)
        .getProfileDetails(p1.summary.id);
    expect(details?.summary.displayName, equals('Arjun K.'));
    expect(details?.preferences.dailyHydrationTargetMl, equals(2800));

    // Delete inactive p1 -> cascades p1 water, keeps p2 intact!
    await notifier.deleteProfile(p1.summary.id);
    expect(
      await hydration.listForDate(
        profileId: p1.summary.id,
        localDateKey: '2026-12-25',
      ),
      isEmpty,
    );
    expect(
      await hydration.listForDate(
        profileId: p2.summary.id,
        localDateKey: '2026-12-25',
      ),
      hasLength(1),
    );

    // Delete last remaining active profile -> empty list, null active scope.
    await notifier.deleteProfile(p2.summary.id);
    final finalState = container.read(profileSessionProvider);
    expect(finalState.profiles, isEmpty);
    expect(finalState.activeProfile, isNull);
    expect(container.read(activeProfileIdProvider), isNull);
    expect((await db.checkHealth()).foreignKeyViolations, equals(0));
  });
}
