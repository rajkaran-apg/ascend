import 'package:ascend_app/core/security/database_key_manager.dart';
import 'package:ascend_app/features/profiles/data/profile_pin_service.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:flutter_test/flutter_test.dart';

class _MemKeyStore implements SecureKeyStore {
  final Map<String, String> data = <String, String>{};

  @override
  Future<String?> read(String key) async => data[key];

  @override
  Future<void> write(String key, String value) async {
    data[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    data.remove(key);
  }
}

void main() {
  late _MemKeyStore store;
  late DateTime now;
  late ProfilePinService service;

  setUp(() {
    store = _MemKeyStore();
    now = DateTime.utc(2026, 12, 25, 10, 0);
    service = ProfilePinService(
      store,
      kdfParams: const PinKdfParams.forTest(),
      clock: () => now,
    );
  });

  test(
    'sets PIN as salted Argon2id hash (never plaintext) and verifies',
    () async {
      await service.setPin(profileId: 'p1', pin: '4826', confirmPin: '4826');

      final storedRaw = store.data.values.single;
      expect(storedRaw.contains('4826'), isFalse);
      expect(storedRaw.contains('argon2id'), isTrue);

      final ok = await service.verifyPin(profileId: 'p1', candidatePin: '4826');
      expect(ok.success, isTrue);
    },
  );

  test('rejects invalid format and mismatched confirmation', () async {
    await expectLater(
      service.setPin(profileId: 'p1', pin: '12', confirmPin: '12'),
      throwsA(
        isA<ProfileFailure>().having(
          (ProfileFailure f) => f.code,
          'code',
          ProfileFailureCode.invalidPinFormat,
        ),
      ),
    );
    await expectLater(
      service.setPin(profileId: 'p1', pin: '12ab', confirmPin: '12ab'),
      throwsA(
        isA<ProfileFailure>().having(
          (ProfileFailure f) => f.code,
          'code',
          ProfileFailureCode.invalidPinFormat,
        ),
      ),
    );
    await expectLater(
      service.setPin(profileId: 'p1', pin: '1234', confirmPin: '1235'),
      throwsA(
        isA<ProfileFailure>().having(
          (ProfileFailure f) => f.code,
          'code',
          ProfileFailureCode.pinMismatch,
        ),
      ),
    );
  });

  test(
    'enforces progressive cooldown delays and resets after valid PIN',
    () async {
      await service.setPin(profileId: 'p1', pin: '1357', confirmPin: '1357');

      // Attempts 1–3: immediate retry.
      for (var i = 1; i <= 3; i++) {
        final r = await service.verifyPin(
          profileId: 'p1',
          candidatePin: '0000',
        );
        expect(r.success, isFalse);
        expect(r.failedAttempts, equals(i));
        expect(r.retryAfterSeconds, equals(0));
      }

      // Attempt 4 triggers 15s cooldown.
      final fourth = await service.verifyPin(
        profileId: 'p1',
        candidatePin: '0000',
      );
      expect(fourth.failureCode, equals(ProfileFailureCode.pinLockedOut));
      expect(fourth.retryAfterSeconds, equals(15));

      // Even the correct PIN is rejected while locked out.
      final duringLock = await service.verifyPin(
        profileId: 'p1',
        candidatePin: '1357',
      );
      expect(duringLock.success, isFalse);
      expect(duringLock.failureCode, equals(ProfileFailureCode.pinLockedOut));

      // Advance clock past cooldown -> correct PIN unlocks & resets counter.
      now = now.add(const Duration(seconds: 16));
      final unlocked = await service.verifyPin(
        profileId: 'p1',
        candidatePin: '1357',
      );
      expect(unlocked.success, isTrue);

      final afterReset = await service.verifyPin(
        profileId: 'p1',
        candidatePin: '0000',
      );
      expect(afterReset.failedAttempts, equals(1));
    },
  );

  test('supports authenticated PIN change and removal only', () async {
    await service.setPin(profileId: 'p1', pin: '1111', confirmPin: '1111');

    await expectLater(
      service.changePin(
        profileId: 'p1',
        currentPin: '9999',
        newPin: '2222',
        confirmNewPin: '2222',
      ),
      throwsA(isA<ProfileFailure>()),
    );

    await service.changePin(
      profileId: 'p1',
      currentPin: '1111',
      newPin: '2222',
      confirmNewPin: '2222',
    );
    expect(
      (await service.verifyPin(profileId: 'p1', candidatePin: '2222')).success,
      isTrue,
    );

    await expectLater(
      service.removePin(profileId: 'p1', currentPin: '1111'),
      throwsA(isA<ProfileFailure>()),
    );

    await service.removePin(profileId: 'p1', currentPin: '2222');
    expect(await service.hasPin('p1'), isFalse);
  });

  test('handles missing and corrupt security material safely', () async {
    final missing = await service.verifyPin(
      profileId: 'nope',
      candidatePin: '1234',
    );
    expect(missing.failureCode, equals(ProfileFailureCode.pinNotConfigured));

    store.data['ascend.profile.pin.v1.p1'] = '{not-valid-json';
    final corrupt = await service.verifyPin(
      profileId: 'p1',
      candidatePin: '1234',
    );
    expect(
      corrupt.failureCode,
      equals(ProfileFailureCode.securityMaterialCorrupt),
    );
  });

  test(
    'runs production Argon2id parameters cleanly in background isolate',
    () async {
      final prodStore = _MemKeyStore();
      final prodService = ProfilePinService(prodStore, clock: () => now);

      await prodService.setPin(
        profileId: 'p-prod',
        pin: '7391',
        confirmPin: '7391',
      );
      final raw = prodStore.data.values.single;
      expect(raw.contains('7391'), isFalse);
      expect(raw.contains('"m":19456'), isTrue);
      expect(raw.contains('"t":2'), isTrue);

      final verified = await prodService.verifyPin(
        profileId: 'p-prod',
        candidatePin: '7391',
      );
      expect(verified.success, isTrue);

      final rejected = await prodService.verifyPin(
        profileId: 'p-prod',
        candidatePin: '0000',
      );
      expect(rejected.success, isFalse);
    },
  );
}
