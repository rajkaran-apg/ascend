import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/profile_avatar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Local profile switcher screen (`S-10`).
///
/// Displays ONLY neutral profile metadata (name, avatar, lock icon, active
/// indicator) — zero preview of any profile's meals, workouts, or reflections.
class ProfileListScreen extends ConsumerStatefulWidget {
  const ProfileListScreen({super.key});

  @override
  ConsumerState<ProfileListScreen> createState() => _ProfileListScreenState();
}

class _ProfileListScreenState extends ConsumerState<ProfileListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(profileSessionProvider.notifier).hydrate();
      }
    });
  }

  Future<void> _onSelectProfile(ProfileSummary profile) async {
    final unlocked = await ref
        .read(profileSessionProvider.notifier)
        .switchProfile(profile.id);
    if (!mounted) return;
    if (!unlocked && profile.securityEnabled) {
      await context.push(AppRoutes.profileUnlock(profile.id));
    } else if (unlocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Active profile: ${profile.displayName}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileSessionProvider);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Local Profiles')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: state.isLoading && !state.hydrated
                ? const Center(child: CircularProgressIndicator())
                : RefreshIndicator(
                    onRefresh: () =>
                        ref.read(profileSessionProvider.notifier).hydrate(),
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        Text(
                          'All profiles stay privately on this device. No email, '
                          'phone number, or cloud account is required.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (state.errorMessage != null) ...[
                          Card(
                            color: colors.errorContainer,
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    color: colors.onErrorContainer,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      state.errorMessage!,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                            color: colors.onErrorContainer,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        if (state.profiles.isEmpty)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(28),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.person_add_alt_1_outlined,
                                    size: 44,
                                    color: colors.primary,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'No profiles yet',
                                    style: theme.textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Create your first local profile to get '
                                    'started offline.',
                                    textAlign: TextAlign.center,
                                    style: theme.textTheme.bodyMedium,
                                  ),
                                  const SizedBox(height: 20),
                                  FilledButton.icon(
                                    onPressed: () =>
                                        context.push(AppRoutes.profileCreate),
                                    icon: const Icon(Icons.add),
                                    label: const Text('Create profile'),
                                  ),
                                ],
                              ),
                            ),
                          )
                        else ...[
                          for (final profile in state.profiles) ...[
                            _ProfileTile(
                              profile: profile,
                              isLockedActive:
                                  state.activeProfile?.id == profile.id &&
                                  state.isLocked,
                              onTap: () => _onSelectProfile(profile),
                              onEdit: () => context.push(
                                AppRoutes.profileEdit(profile.id),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: () =>
                                context.push(AppRoutes.profileCreate),
                            icon: const Icon(Icons.add),
                            label: const Text('Add profile'),
                            style: OutlinedButton.styleFrom(
                              minimumSize: const Size.fromHeight(50),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.profile,
    required this.isLockedActive,
    required this.onTap,
    required this.onEdit,
  });

  final ProfileSummary profile;
  final bool isLockedActive;
  final VoidCallback onTap;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              ProfileAvatarWidget(
                displayName: profile.displayName,
                avatarKey: profile.avatarKey,
                showActiveRing: profile.isActive,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            profile.displayName,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (profile.securityEnabled) ...[
                          const SizedBox(width: 6),
                          Semantics(
                            label: 'PIN protected',
                            child: Icon(
                              Icons.lock_outline,
                              size: 16,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (profile.isActive)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: colors.primary.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              isLockedActive ? 'Locked' : 'Active',
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        if (profile.securityEnabled && !profile.isActive)
                          Text('Protected', style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit ${profile.displayName}',
                onPressed: onEdit,
                icon: const Icon(Icons.tune),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
