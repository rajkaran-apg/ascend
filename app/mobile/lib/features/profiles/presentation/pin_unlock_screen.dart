import 'dart:async';

import 'package:ascend_app/app/routing/app_router.dart';
import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:ascend_app/features/profiles/presentation/widgets/profile_avatar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Privacy-safe profile unlock gate (`S-12`).
///
/// Displays only the profile's display alias and avatar — never meals,
/// workouts, body metrics, or reflections.
class PinUnlockScreen extends ConsumerStatefulWidget {
  const PinUnlockScreen({super.key, required this.profileId});

  final String profileId;

  @override
  ConsumerState<PinUnlockScreen> createState() => _PinUnlockScreenState();
}

class _PinUnlockScreenState extends ConsumerState<PinUnlockScreen> {
  final _pinController = TextEditingController();
  ProfileSummary? _profile;
  bool _biometricAvailable = false;
  bool _verifying = false;
  int _cooldownSec = 0;
  Timer? _cooldownTimer;
  String? _statusMessage;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final details = await ref
        .read(profileManagementRepositoryProvider)
        .getProfileDetails(widget.profileId);
    final bioAvailable = await ref
        .read(biometricAuthServiceProvider)
        .isAvailable();
    final cooldown = await ref
        .read(profilePinServiceProvider)
        .remainingCooldownSeconds(widget.profileId);
    if (!mounted) return;
    setState(() {
      _profile = details?.summary;
      _biometricAvailable =
          bioAvailable && (details?.summary.biometricEnabled ?? false);
      _cooldownSec = cooldown;
    });
    if (cooldown > 0) _startCooldownTimer();
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted || _cooldownSec <= 1) {
        timer.cancel();
        if (mounted) setState(() => _cooldownSec = 0);
        return;
      }
      setState(() => _cooldownSec -= 1);
    });
  }

  Future<void> _verifyPin() async {
    if (_cooldownSec > 0 || _pinController.text.isEmpty) return;
    setState(() {
      _verifying = true;
      _statusMessage = null;
    });
    final res = await ref
        .read(profileSessionProvider.notifier)
        .unlockWithPin(profileId: widget.profileId, pin: _pinController.text);
    if (!mounted) return;
    if (res.success) {
      context.go(AppRoutes.profiles);
      return;
    }

    _pinController.clear();
    if (res.retryAfterSeconds > 0) {
      setState(() {
        _verifying = false;
        _cooldownSec = res.retryAfterSeconds;
        _statusMessage = 'Too many attempts. Wait ${res.retryAfterSeconds}s.';
      });
      _startCooldownTimer();
    } else if (res.failureCode == ProfileFailureCode.securityMaterialCorrupt ||
        res.failureCode == ProfileFailureCode.pinNotConfigured) {
      setState(() {
        _verifying = false;
        _statusMessage =
            'PIN verification data is unavailable on this device. '
            'Restore an encrypted backup or remove this profile from storage.';
      });
    } else {
      setState(() {
        _verifying = false;
        _statusMessage = 'Incorrect PIN. Please try again.';
      });
    }
  }

  Future<void> _tryBiometrics() async {
    final outcome = await ref
        .read(profileSessionProvider.notifier)
        .unlockWithBiometrics(widget.profileId);
    if (!mounted) return;
    if (outcome == BiometricOutcome.authenticated) {
      context.go(AppRoutes.profiles);
    } else if (outcome == BiometricOutcome.cancelled) {
      setState(() => _statusMessage = 'Biometric unlock cancelled. Use PIN.');
    } else if (outcome == BiometricOutcome.unavailable) {
      setState(() => _statusMessage = 'Biometric unlock unavailable. Use PIN.');
    } else {
      setState(() => _statusMessage = 'Biometric verification failed.');
    }
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final profile = _profile;

    return Scaffold(
      appBar: AppBar(title: const Text('Unlock Profile')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ProfileAvatarWidget(
                    displayName: profile?.displayName ?? 'Profile',
                    avatarKey: profile?.avatarKey ?? AvatarOption.blue.key,
                    size: 72,
                    showActiveRing: true,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    profile?.displayName ?? 'Protected profile',
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Enter your PIN to unlock this profile.',
                    style: theme.textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _pinController,
                    obscureText: true,
                    keyboardType: TextInputType.number,
                    maxLength: ProfileValidators.maxPinLength,
                    textAlign: TextAlign.center,
                    enabled: _cooldownSec == 0 && !_verifying,
                    decoration: const InputDecoration(
                      labelText: 'Profile PIN',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _verifyPin(),
                  ),
                  if (_statusMessage != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _statusMessage!,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.error,
                      ),
                    ),
                  ],
                  if (_cooldownSec > 0) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Retry available in ${_cooldownSec}s',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: (_cooldownSec > 0 || _verifying)
                        ? null
                        : _verifyPin,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                    ),
                    child: Text(_verifying ? 'Verifying...' : 'Unlock'),
                  ),
                  if (_biometricAvailable) ...[
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _verifying ? null : _tryBiometrics,
                      icon: const Icon(Icons.fingerprint),
                      label: const Text('Use biometrics'),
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
