import 'dart:ui';

import 'package:ascend_app/app/bootstrap/ascend_app.dart';
import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/core/database/app_database.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:ascend_app/core/logging/app_logger.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Holds the result of startup database initialization so UI layers can
/// surface explicit loading, success, and safe fail-closed recovery states.
class DatabaseStartupStateNotifier extends Notifier<DatabaseInitResult?> {
  @override
  DatabaseInitResult? build() => null;

  void setResult(DatabaseInitResult result) {
    if (!ref.mounted) return;
    state = result;
  }

  /// Safely retries encrypted database initialization and profile hydration
  /// without deleting or recreating any existing database file or key.
  Future<DatabaseInitResult> retry() async {
    final current = state;
    if (current is DatabaseInitLoading) {
      return current;
    }
    if (current is DatabaseInitError && !current.failure.isRetryable) {
      return current;
    }

    state = const DatabaseInitLoading();
    ref.invalidate(appDatabaseProvider);

    final result = await _openAndVerifyDatabase(
      readDatabase: () => ref.read(appDatabaseProvider.future),
    );
    if (!ref.mounted) return result;
    state = result;

    if (result is DatabaseInitSuccess) {
      await ref.read(profileSessionProvider.notifier).hydrate();
    }
    return result;
  }
}

final databaseStartupStateProvider =
    NotifierProvider<DatabaseStartupStateNotifier, DatabaseInitResult?>(
      DatabaseStartupStateNotifier.new,
    );

/// Shared fail-closed database opener and health verifier used by both initial
/// bootstrap and explicit user-triggered retries.
Future<DatabaseInitResult> _openAndVerifyDatabase({
  required Future<AppDatabase> Function() readDatabase,
}) async {
  try {
    final db = await readDatabase();
    final health = await db.checkHealth();
    if (!health.isHealthy) {
      const failure = DatabaseFailure(
        DatabaseFailureCode.databaseUnavailable,
        'Database health check failed on startup.',
      );
      AppLogger.error(
        'Encrypted database health check failed.',
        errorType: failure.code.name,
      );
      return const DatabaseInitError(failure);
    }

    AppLogger.info(
      'Encrypted database ready (schema v${health.schemaVersion}, '
      'cipher ${health.cipher}).',
    );
    return DatabaseInitSuccess(health);
  } on DatabaseFailure catch (failure) {
    AppLogger.error(
      'Encrypted database startup failed closed.',
      errorType: failure.code.name,
    );
    return DatabaseInitError(failure);
  } on Object catch (error) {
    final failure = DatabaseFailure(
      DatabaseFailureCode.databaseUnavailable,
      'Unexpected database startup error.',
      causeType: error.runtimeType.toString(),
    );
    AppLogger.error(
      'Unexpected database startup failure.',
      errorType: failure.code.name,
    );
    return DatabaseInitError(failure);
  }
}

/// Initializes the encrypted database foundation and records its health result
/// without ever falling back to plaintext storage.
Future<DatabaseInitResult> initializeDatabaseFoundation(
  ProviderContainer container,
) async {
  final notifier = container.read(databaseStartupStateProvider.notifier);
  notifier.setResult(const DatabaseInitLoading());

  final result = await _openAndVerifyDatabase(
    readDatabase: () => container.read(appDatabaseProvider.future),
  );
  notifier.setResult(result);
  return result;
}

/// Runs the deterministic application startup sequence:
/// 1. App config read & safe startup log
/// 2. Secure key retrieval & encrypted DB initialization + health check
/// 3. Profile session hydration & lock-state evaluation (ONLY on DB success)
///
/// Theme and locale restore automatically through Riverpod strictly for the
/// unlocked active profile (never leaking locked-profile preferences).
Future<DatabaseInitResult> initializeApplication(
  ProviderContainer container,
) async {
  final config = container.read(appConfigProvider);
  AppLogger.info('Starting ${config.appName} ${config.version}.');

  final dbResult = await initializeDatabaseFoundation(container);
  if (dbResult is DatabaseInitSuccess) {
    await container.read(profileSessionProvider.notifier).hydrate();
  }
  return dbResult;
}

/// Initializes bindings, local error handling, deterministic app bootstrap,
/// and the root [UncontrolledProviderScope].
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Privacy-safe local error handlers only (no remote crash reporting SDKs).
  FlutterError.onError = (FlutterErrorDetails details) {
    AppLogger.error(
      'Unhandled Flutter framework error',
      errorType: details.exception.runtimeType.toString(),
    );
  };

  PlatformDispatcher.instance.onError = (Object error, StackTrace stackTrace) {
    AppLogger.error(
      'Unhandled platform dispatcher error',
      errorType: error.runtimeType.toString(),
    );
    return true;
  };

  final container = ProviderContainer();
  await initializeApplication(container);
  AppLogger.info('ASCEND bootstrap sequence completed.');

  runApp(
    UncontrolledProviderScope(container: container, child: const AscendApp()),
  );
}
