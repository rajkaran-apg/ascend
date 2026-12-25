import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Explicit route screen (`/profiles/:id/delete`) confirming irreversible
/// deletion of a single local profile and all of its scoped records.
class ProfileDeleteConfirmationScreen extends ConsumerStatefulWidget {
  const ProfileDeleteConfirmationScreen({super.key, required this.profileId});

  final String profileId;

  @override
  ConsumerState<ProfileDeleteConfirmationScreen> createState() =>
      _ProfileDeleteConfirmationScreenState();
}

class _ProfileDeleteConfirmationScreenState
    extends ConsumerState<ProfileDeleteConfirmationScreen> {
  bool _acknowledged = false;
  bool _deleting = false;
  String? _errorMessage;

  Future<void> _confirmDelete(String displayName) async {
    if (!_acknowledged || _deleting) return;
    setState(() {
      _deleting = true;
      _errorMessage = null;
    });
    try {
      final deleted = await ref
          .read(profileSessionProvider.notifier)
          .deleteProfile(widget.profileId);
      ref.invalidate(activeProfilePreferencesProvider);
      if (!mounted) return;
      if (deleted) {
        context.go(AppRoutes.profiles);
      } else {
        setState(() {
          _deleting = false;
          _errorMessage = 'Profile could not be deleted safely.';
        });
      }
    } on Object {
      if (!mounted) return;
      setState(() {
        _deleting = false;
        _errorMessage = 'Profile could not be deleted safely.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final profiles = ref.watch(profileSessionProvider).profiles;
    ProfileSummary? target;
    for (final p in profiles) {
      if (p.id == widget.profileId) {
        target = p;
        break;
      }
    }

    final displayName = target?.displayName ?? 'this profile';
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Delete Profile')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 44,
                        color: colors.error,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Permanently delete $displayName?',
                        style: theme.textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Deleting this local profile removes its settings, '
                        'PIN security data, and every record scoped to it on '
                        'this device. Other profiles stay intact. There is no '
                        'cloud undo.',
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        value: _acknowledged,
                        onChanged: _deleting
                            ? null
                            : (bool? v) =>
                                  setState(() => _acknowledged = v ?? false),
                        title: const Text(
                          'I understand this cannot be undone on this device.',
                        ),
                      ),
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          _errorMessage!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                      const SizedBox(height: 16),
                      FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.error,
                          foregroundColor: colors.onError,
                          minimumSize: const Size.fromHeight(48),
                        ),
                        onPressed: (!_acknowledged || _deleting)
                            ? null
                            : () => _confirmDelete(displayName),
                        child: Text(
                          _deleting
                              ? 'Deleting...'
                              : 'Delete $displayName permanently',
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: _deleting ? null : () => context.pop(),
                        child: const Text('Cancel'),
                      ),
                    ],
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
