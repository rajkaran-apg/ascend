import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/app/state/app_state.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/delete_profile_dialog.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/profile_avatar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Create (`S-05`) or Edit (`S-11`) local profile screen.
class CreateEditProfileScreen extends ConsumerStatefulWidget {
  const CreateEditProfileScreen({super.key, this.profileId});

  /// Null when creating a new profile; set when editing an existing one.
  final String? profileId;

  @override
  ConsumerState<CreateEditProfileScreen> createState() =>
      _CreateEditProfileScreenState();
}

class _CreateEditProfileScreenState
    extends ConsumerState<CreateEditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _hydrationController = TextEditingController(text: '2500');

  String _avatarKey = AvatarOption.blue.key;
  String _weightUnit = 'kg';
  String _volumeUnit = 'ml';
  String _energyUnit = 'kcal';
  String _themeMode = 'system';
  String _localeCode = 'en';
  bool _leagueOptIn = false;
  bool _securityEnabled = false;
  bool _biometricEnabled = false;
  bool _biometricSupported = false;
  bool _loading = false;
  bool _saving = false;
  String? _duplicateHint;
  String? _errorBanner;

  bool get _isEditing => widget.profileId != null;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateDuplicateHint);
    _initScreen();
  }

  Future<void> _initScreen() async {
    final bioAvailable = await ref
        .read(biometricAuthServiceProvider)
        .isAvailable();
    if (!_isEditing) {
      if (mounted) setState(() => _biometricSupported = bioAvailable);
      return;
    }

    setState(() => _loading = true);
    try {
      final details = await ref
          .read(profileManagementRepositoryProvider)
          .getProfileDetails(widget.profileId!);
      if (!mounted) return;
      if (details == null) {
        setState(() {
          _loading = false;
          _errorBanner = 'Profile not found.';
        });
        return;
      }
      _nameController.text = details.summary.displayName;
      _avatarKey = details.summary.avatarKey;
      _leagueOptIn = details.summary.leagueOptIn;
      _securityEnabled = details.summary.securityEnabled;
      _biometricEnabled = details.summary.biometricEnabled;
      _weightUnit = details.preferences.weightUnit;
      _volumeUnit = details.preferences.volumeUnit;
      _energyUnit = details.preferences.energyUnit;
      _themeMode = details.preferences.themeMode;
      _localeCode = details.preferences.localeCode;
      _hydrationController.text = details.preferences.dailyHydrationTargetMl
          .toString();
      setState(() {
        _biometricSupported = bioAvailable;
        _loading = false;
      });
    } on Object {
      if (mounted) {
        setState(() {
          _loading = false;
          _errorBanner = 'Unable to load profile details.';
        });
      }
    }
  }

  void _updateDuplicateHint() {
    final candidate = _nameController.text.trim().toLowerCase();
    if (candidate.isEmpty) {
      if (_duplicateHint != null) setState(() => _duplicateHint = null);
      return;
    }
    final profiles = ref.read(profileSessionProvider).profiles;
    final duplicate = profiles.any(
      (ProfileSummary p) =>
          p.id != widget.profileId &&
          p.displayName.trim().toLowerCase() == candidate,
    );
    final nextHint = duplicate
        ? 'Another profile already uses this name. Consider adding an initial '
              'or nickname so they are easy to tell apart.'
        : null;
    if (nextHint != _duplicateHint) {
      setState(() => _duplicateHint = nextHint);
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final hydrationMl = int.tryParse(_hydrationController.text.trim()) ?? 2500;
    final prefs = ProfilePreferences(
      weightUnit: _weightUnit,
      volumeUnit: _volumeUnit,
      energyUnit: _energyUnit,
      themeMode: _themeMode,
      localeCode: _localeCode,
      dailyHydrationTargetMl: hydrationMl.clamp(500, 6000),
    );

    setState(() {
      _saving = true;
      _errorBanner = null;
    });

    try {
      if (_isEditing) {
        await ref
            .read(profileSessionProvider.notifier)
            .updateProfile(
              profileId: widget.profileId!,
              displayName: _nameController.text,
              avatarKey: _avatarKey,
              leagueOptIn: _leagueOptIn,
              preferences: prefs,
            );
        ref.invalidate(activeProfilePreferencesProvider);
        if (mounted) context.pop();
      } else {
        await ref
            .read(profileSessionProvider.notifier)
            .createProfile(
              displayName: _nameController.text,
              avatarKey: _avatarKey,
              preferences: prefs,
              leagueOptIn: _leagueOptIn,
              makeActive: true,
            );
        ref.invalidate(activeProfilePreferencesProvider);
        if (mounted) context.go(AppRoutes.home);
      }
    } on ProfileFailure catch (e) {
      if (mounted) setState(() => _errorBanner = e.message);
    } on Object {
      if (mounted) {
        setState(() => _errorBanner = 'Could not save profile changes.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _toggleBiometrics(bool next) async {
    if (!_isEditing) return;
    try {
      final outcome = await ref
          .read(profileSessionProvider.notifier)
          .setBiometricEnabled(profileId: widget.profileId!, enabled: next);
      if (!mounted) return;
      if (outcome == BiometricOutcome.authenticated) {
        setState(() => _biometricEnabled = next);
      } else if (outcome == BiometricOutcome.unavailable) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Biometric unlock is unavailable on this device.'),
          ),
        );
      } else if (outcome == BiometricOutcome.cancelled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Biometric setup cancelled.')),
        );
      }
    } on ProfileFailure catch (e) {
      if (mounted) setState(() => _errorBanner = e.message);
    }
  }

  Future<void> _onDelete() async {
    final confirmed = await showDeleteProfileDialog(
      context,
      profileName: _nameController.text.trim().isEmpty
          ? 'this profile'
          : _nameController.text.trim(),
    );
    if (!confirmed || !mounted) return;

    final deleted = await ref
        .read(profileSessionProvider.notifier)
        .deleteProfile(widget.profileId!);
    if (!mounted) return;
    if (deleted) {
      context.go(AppRoutes.profiles);
    } else {
      setState(() => _errorBanner = 'Unable to delete profile safely.');
    }
  }

  @override
  void dispose() {
    _nameController.removeListener(_updateDuplicateHint);
    _nameController.dispose();
    _hydrationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Profile' : 'Create Local Profile'),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Form(
                    key: _formKey,
                    child: ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        if (_errorBanner != null) ...[
                          Card(
                            color: colors.errorContainer,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                _errorBanner!,
                                style: TextStyle(
                                  color: colors.onErrorContainer,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],
                        Center(
                          child: ProfileAvatarWidget(
                            displayName: _nameController.text.isEmpty
                                ? 'A'
                                : _nameController.text,
                            avatarKey: _avatarKey,
                            size: 72,
                            showActiveRing: true,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 12,
                          children: [
                            for (final option in AvatarOption.values)
                              Semantics(
                                label: '${option.label} avatar',
                                selected: _avatarKey == option.key,
                                button: true,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(999),
                                  onTap: () =>
                                      setState(() => _avatarKey = option.key),
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: ProfileAvatarWidget(
                                      displayName: _nameController.text.isEmpty
                                          ? 'A'
                                          : _nameController.text,
                                      avatarKey: option.key,
                                      size: 40,
                                      showActiveRing: _avatarKey == option.key,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _nameController,
                          textInputAction: TextInputAction.done,
                          maxLength: ProfileValidators.maxDisplayNameLength,
                          decoration: const InputDecoration(
                            labelText: 'Display name',
                            hintText: 'e.g. Arjun',
                            border: OutlineInputBorder(),
                          ),
                          validator: (String? v) =>
                              ProfileValidators.validateDisplayName(v ?? ''),
                        ),
                        if (_duplicateHint != null) ...[
                          const SizedBox(height: 6),
                          Text(
                            _duplicateHint!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.primary,
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _weightUnit,
                                decoration: const InputDecoration(
                                  labelText: 'Weight unit',
                                  border: OutlineInputBorder(),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'kg',
                                    child: Text('kg'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'lb',
                                    child: Text('lb'),
                                  ),
                                ],
                                onChanged: (String? v) {
                                  if (v != null) {
                                    setState(() => _weightUnit = v);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _volumeUnit,
                                decoration: const InputDecoration(
                                  labelText: 'Volume unit',
                                  border: OutlineInputBorder(),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'ml',
                                    child: Text('ml'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'oz',
                                    child: Text('oz'),
                                  ),
                                ],
                                onChanged: (String? v) {
                                  if (v != null) {
                                    setState(() => _volumeUnit = v);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _themeMode,
                                decoration: const InputDecoration(
                                  labelText: 'Theme',
                                  border: OutlineInputBorder(),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'system',
                                    child: Text('System'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'dark',
                                    child: Text('Dark'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'light',
                                    child: Text('Light'),
                                  ),
                                ],
                                onChanged: (String? v) {
                                  if (v != null) setState(() => _themeMode = v);
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DropdownButtonFormField<String>(
                                initialValue: _localeCode,
                                decoration: const InputDecoration(
                                  labelText: 'Language',
                                  border: OutlineInputBorder(),
                                ),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'en',
                                    child: Text('English'),
                                  ),
                                  DropdownMenuItem(
                                    value: 'hi',
                                    child: Text('Hindi'),
                                  ),
                                ],
                                onChanged: (String? v) {
                                  if (v != null) {
                                    setState(() => _localeCode = v);
                                  }
                                },
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _hydrationController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Daily hydration target (ml)',
                            border: OutlineInputBorder(),
                          ),
                          validator: (String? v) {
                            final parsed = int.tryParse(v?.trim() ?? '');
                            if (parsed == null ||
                                parsed < 500 ||
                                parsed > 6000) {
                              return 'Enter a target between 500 and 6000 ml.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Include in Local League'),
                          subtitle: const Text(
                            'Shares only capped consistency scores with other '
                            'opted-in profiles on this device. Private notes '
                            'and meals are never shown.',
                          ),
                          value: _leagueOptIn,
                          onChanged: (bool v) =>
                              setState(() => _leagueOptIn = v),
                        ),
                        if (_isEditing) ...[
                          const Divider(height: 32),
                          Text(
                            'Profile Protection',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Card(
                            child: Column(
                              children: [
                                ListTile(
                                  leading: Icon(
                                    _securityEnabled
                                        ? Icons.lock
                                        : Icons.lock_open_outlined,
                                  ),
                                  title: Text(
                                    _securityEnabled
                                        ? 'Change or remove PIN'
                                        : 'Set optional profile PIN',
                                  ),
                                  subtitle: const Text(
                                    'Privacy lock gate on shared devices. '
                                    'Database encryption stays active either way.',
                                  ),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () async {
                                    await context.push(
                                      AppRoutes.profilePinSetup(
                                        widget.profileId!,
                                      ),
                                    );
                                    if (mounted) await _initScreen();
                                  },
                                ),
                                if (_securityEnabled) ...[
                                  const Divider(height: 1),
                                  SwitchListTile(
                                    title: const Text('Biometric unlock'),
                                    subtitle: Text(
                                      _biometricSupported
                                          ? 'Use device fingerprint or Face ID '
                                                'to unlock this profile.'
                                          : 'Not available or not enrolled on '
                                                'this device.',
                                    ),
                                    value: _biometricEnabled,
                                    onChanged: _biometricSupported
                                        ? _toggleBiometrics
                                        : null,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: _saving ? null : _save,
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                          ),
                          child: _saving
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : Text(
                                  _isEditing
                                      ? 'Save changes'
                                      : 'Create profile',
                                ),
                        ),
                        if (_isEditing) ...[
                          const SizedBox(height: 28),
                          OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: colors.error,
                              side: BorderSide(color: colors.error),
                              minimumSize: const Size.fromHeight(48),
                            ),
                            onPressed: _onDelete,
                            icon: const Icon(Icons.delete_outline),
                            label: const Text('Delete profile'),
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
