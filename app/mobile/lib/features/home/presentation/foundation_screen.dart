import 'dart:async';

import 'package:ascend_app/app/bootstrap/app_bootstrap.dart';
import 'package:ascend_app/app/config/app_config.dart';
import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/core/database/database_providers.dart';
import 'package:ascend_app/core/errors/database_failure.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Temporary foundation screen reflecting real encrypted database startup
/// state (loading, fail-closed error with safe retry, or initialized success).
///
/// This is NOT the final dashboard or an implemented feature screen.
class FoundationScreen extends ConsumerWidget {
  const FoundationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startupState = ref.watch(databaseStartupStateProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: switch (startupState) {
                null || DatabaseInitLoading() => const _StartupLoadingCard(),
                DatabaseInitError(:final failure) => _StartupErrorCard(
                  failure: failure,
                  onRetry: () {
                    unawaited(
                      ref.read(databaseStartupStateProvider.notifier).retry(),
                    );
                  },
                ),
                DatabaseInitSuccess() => const _StartupReadyCard(),
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _StartupLoadingCard extends StatelessWidget {
  const _StartupLoadingCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
        child: Semantics(
          liveRegion: true,
          label: 'Initializing secure local database',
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
                'Preparing secure local storage…',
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
    );
  }
}

class _StartupErrorCard extends StatelessWidget {
  const _StartupErrorCard({required this.failure, required this.onRetry});

  final DatabaseFailure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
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
                'Your existing local data has not been deleted or overwritten.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (failure.isRetryable)
                FilledButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try again'),
                )
              else
                Text(
                  'Close and reopen the app after resolving device storage issues, '
                  'or restore from a separate encrypted backup if available.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StartupReadyCard extends StatelessWidget {
  const _StartupReadyCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              label: 'ASCEND initialization successful',
              child: Icon(
                Icons.check_circle_outline,
                size: 48,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppConfig.appName,
              style: theme.textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'Application initialization successful.',
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Development foundation is ready.',
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.push(AppRoutes.profiles),
              icon: const Icon(Icons.group_outlined),
              label: const Text('Manage local profiles'),
            ),
          ],
        ),
      ),
    );
  }
}
