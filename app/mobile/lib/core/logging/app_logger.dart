import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

/// Privacy-safe local diagnostic logger.
///
/// Never pass passwords, PINs, encryption keys, journal text, meal entries,
/// or other sensitive user data to this logger.
abstract final class AppLogger {
  static void info(String message) {
    if (kDebugMode) {
      developer.log(message, name: 'ASCEND');
    }
  }

  static void error(String message, {String? errorType}) {
    if (kDebugMode) {
      final suffix = errorType == null ? '' : ' [$errorType]';
      developer.log('$message$suffix', name: 'ASCEND', level: 1000);
    }
  }
}
