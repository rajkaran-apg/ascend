import 'dart:io';

import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/profiles/data/profile_pin_service.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

class _MemKeyStore implements SecureKeyStore {
  _MemKeyStore({this.throwOnRead = false});

  final Map<String, String> _data = <String, String>{};
  final bool throwOnRead;

  @override
  Future<String?> read(String key) async {
    if (throwOnRead) throw Exception('simulated keystore failure');
    return _data[key];
  }

  @override
  Future<void> write(String key, String value) async {
    _data[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    _data.remove(key);
  }
}

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('ascend_step14_');
  });

  tearDown(() async {
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test(
    'full bootstrap -> create profiles -> PIN lock -> switch -> unlock flow',
    () async {
      final dbFile = File(p.join(tempDir.path, 'ascend_test.db'));
      final keyStore = _MemKeyStore();
      final pinService = ProfilePinService(
        keyStore,
        kdfParams: const PinKdfParams.forTest(),
      );

      final container = ProviderContainer(
        overrides: [
          secureKeyStoreProvider.overrideWithValue(keyStore),
          databaseFileProvider.overrideWith((Ref ref) async => dbFile),
          profilePinServiceProvider.overrideWithValue(pinService),
        ],
      );
      addTearDown(container.dispose);

      // Step 1: Bootstrap against brand-new encrypted DB.
      final dbResult = await initializeApplication(container);
      expect(dbResult, isA<DatabaseInitSuccess>());
      expect(container.read(appGateStateProvider), AppGateState.noProfiles);

      // Step 2: Create unlocked profile A (dark + hi).
      final a = await container
          .read(profileSessionProvider.notifier)
          .createProfile(
            displayName: 'Aarav',
            avatarKey: AvatarOption.blue.key,
            preferences: const ProfilePreferences(
              themeMode: 'dark',
              localeCode: 'hi',
            ),
            makeActive: true,
          );
      expect(container.read(appGateStateProvider), AppGateState.appReady);
      await container.read(activeProfilePreferencesProvider.future);
      expect(container.read(appThemeModeProvider), ThemeMode.dark);
      expect(container.read(appLocaleProvider), const Locale('hi'));

      // Step 3: Create PIN-protected profile B (light + en).
      final b = await container
          .read(profileSessionProvider.notifier)
          .createProfile(
            displayName: 'Diya',
            avatarKey: AvatarOption.violet.key,
            preferences: const ProfilePreferences(
              themeMode: 'light',
              localeCode: 'en',
            ),
            makeActive: false,
          );
      await container
          .read(profileSessionProvider.notifier)
          .configurePin(
            profileId: b.summary.id,
            newPin: '2468',
            confirmPin: '2468',
          );

      // Step 4: Switch to protected profile B -> clears A scope & locks!
      final unlockedNow = await container
          .read(profileSessionProvider.notifier)
          .switchProfile(b.summary.id);
      expect(unlockedNow, isFalse);
      expect(container.read(appGateStateProvider), AppGateState.profileLocked);
      expect(container.read(activeProfileIdProvider), isNull);
      expect(container.read(appThemeModeProvider), ThemeMode.system);

      // Step 5: Wrong PIN keeps locked; correct PIN unlocks B.
      final bad = await container
          .read(profileSessionProvider.notifier)
          .unlockWithPin(profileId: b.summary.id, pin: '0000');
      expect(bad.success, isFalse);
      expect(container.read(appGateStateProvider), AppGateState.profileLocked);

      final good = await container
          .read(profileSessionProvider.notifier)
          .unlockWithPin(profileId: b.summary.id, pin: '2468');
      expect(good.success, isTrue);
      expect(container.read(appGateStateProvider), AppGateState.appReady);
      expect(container.read(activeProfileIdProvider), b.summary.id);
      await container.read(activeProfilePreferencesProvider.future);
      expect(container.read(appThemeModeProvider), ThemeMode.light);

      // Switch back to A to ensure both profiles stayed intact.
      final backToA = await container
          .read(profileSessionProvider.notifier)
          .switchProfile(a.summary.id);
      expect(backToA, isTrue);
      expect(container.read(activeProfileIdProvider), a.summary.id);

      // Explicitly close encrypted DB handle before Windows tempDir cleanup.
      final openDb = await container.read(appDatabaseProvider.future);
      await openDb.close();
    },
  );

  test(
    'bootstrap fails closed on secure storage failure and never creates DB',
    () async {
      final dbFile = File(p.join(tempDir.path, 'never_created.db'));
      final brokenStore = _MemKeyStore(throwOnRead: true);

      final container = ProviderContainer(
        overrides: [
          secureKeyStoreProvider.overrideWithValue(brokenStore),
          databaseFileProvider.overrideWith((Ref ref) async => dbFile),
        ],
      );
      addTearDown(container.dispose);

      final result = await initializeApplication(container);
      expect(result, isA<DatabaseInitError>());
      expect(
        (result as DatabaseInitError).failure.code,
        DatabaseFailureCode.keyStoreUnavailable,
      );
      expect(
        container.read(appGateStateProvider),
        AppGateState.initializationFailed,
      );
      expect(dbFile.existsSync(), isFalse);
    },
  );
}
