import 'dart:async';

import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Dedicated accessible loading screen shown during app initialization or
/// safe profile transitions. Never renders feature data or main navigation.
class AppStartupScreen extends StatelessWidget {
  const AppStartupScreen({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 36,
                  ),
                  child: Semantics(
                    liveRegion: true,
                    label: message ?? 'Initializing secure local database',
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 20),
                        Text(
                          AppConfig.appName,
                          style: theme.textTheme.displaySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          message ?? 'Preparing secure local storage…',
                          style: theme.textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Unlocking your encrypted on-device workspace.',
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Fail-closed startup error screen displayed whenever encrypted database or
/// secure storage initialization fails. Never exposes keys, paths, or PINs.
class AppStartupErrorScreen extends ConsumerWidget {
  const AppStartupErrorScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startup = ref.watch(databaseStartupStateProvider);
    final failure = startup is DatabaseInitError
        ? startup.failure
        : const DatabaseFailure(
            DatabaseFailureCode.databaseUnavailable,
            'Local database initialization failed.',
          );

    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 36,
                  ),
                  child: Semantics(
                    liveRegion: true,
                    label: 'Startup database error',
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.lock_outline, size: 48, color: colors.error),
                        const SizedBox(height: 20),
                        Text(
                          AppConfig.appName,
                          style: theme.textTheme.displaySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Unable to open local database',
                          style: theme.textTheme.titleLarge,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          failure.userFacingMessage,
                          style: theme.textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Your existing local data has not been deleted or '
                          'overwritten.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        if (failure.isRetryable)
                          FilledButton.icon(
                            onPressed: () {
                              unawaited(
                                ref
                                    .read(databaseStartupStateProvider.notifier)
                                    .retry(),
                              );
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Try again'),
                          )
                        else
                          Text(
                            'Close and reopen the app after resolving device '
                            'storage issues, or restore from a separate '
                            'encrypted backup if available.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
