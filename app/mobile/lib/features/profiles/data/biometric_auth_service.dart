import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:local_auth/local_auth.dart';

/// Abstraction over OS-native biometric verification (Android BiometricPrompt /
/// iOS Face ID & Touch ID) so biometric flows stay testable and decoupled.
///
/// ASCEND never stores biometric data; verification is delegated solely to the
/// operating system.
abstract interface class BiometricAuthService {
  Future<bool> isAvailable();
  Future<BiometricOutcome> authenticate({required String reason});
}

/// Production [BiometricAuthService] backed by `local_auth` (`3.0.4+`).
class LocalAuthBiometricService implements BiometricAuthService {
  LocalAuthBiometricService({LocalAuthentication? auth})
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<bool> isAvailable() async {
    try {
      final supported = await _auth.isDeviceSupported();
      if (!supported) return false;
      final canCheck = await _auth.canCheckBiometrics;
      if (!canCheck) return false;
      final enrolled = await _auth.getAvailableBiometrics();
      return enrolled.isNotEmpty;
    } on Object {
      return false;
    }
  }

  @override
  Future<BiometricOutcome> authenticate({required String reason}) async {
    try {
      final available = await isAvailable();
      if (!available) return BiometricOutcome.unavailable;

      final ok = await _auth.authenticate(
        localizedReason: reason,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );
      return ok ? BiometricOutcome.authenticated : BiometricOutcome.failed;
    } on LocalAuthException catch (e) {
      if (e.code == LocalAuthExceptionCode.userCanceled ||
          e.code == LocalAuthExceptionCode.systemCanceled) {
        return BiometricOutcome.cancelled;
      }
      if (e.code == LocalAuthExceptionCode.noBiometricsEnrolled ||
          e.code == LocalAuthExceptionCode.noBiometricHardware) {
        return BiometricOutcome.unavailable;
      }
      return BiometricOutcome.failed;
    } on Object {
      return BiometricOutcome.failed;
    }
  }
}
