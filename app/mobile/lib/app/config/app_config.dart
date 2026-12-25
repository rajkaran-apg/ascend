import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Non-secret application identity and provisional configuration constants.
abstract final class AppConfig {
  static const String appName = 'ASCEND';
  static const String tagline =
      'Eat with discipline. Train with purpose. Become unstoppable.';
  static const String applicationId = 'com.ascend.fitness';
  static const String version = '0.1.0+1';
}

/// Injectable runtime configuration values exposed via Riverpod.
class AppConfigValues {
  const AppConfigValues({
    this.appName = AppConfig.appName,
    this.tagline = AppConfig.tagline,
    this.applicationId = AppConfig.applicationId,
    this.version = AppConfig.version,
    this.supportedLocaleCodes = const <String>['en', 'hi'],
  });

  final String appName;
  final String tagline;
  final String applicationId;
  final String version;
  final List<String> supportedLocaleCodes;
}

/// Core configuration provider (overridable in tests).
final appConfigProvider = Provider<AppConfigValues>(
  (Ref ref) => const AppConfigValues(),
);
