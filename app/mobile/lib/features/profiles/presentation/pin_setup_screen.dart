import 'package:ascend_app/features/profiles/domain/profile_models.dart';
import 'package:ascend_app/features/profiles/presentation/profile_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Optional profile PIN setup, change, and removal screen.
class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key, required this.profileId});

  final String profileId;

  @override
  ConsumerState<PinSetupScreen> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _hasExistingPin = false;
  bool _loading = true;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final hasPin = await ref
        .read(profilePinServiceProvider)
        .hasPin(widget.profileId);
    if (mounted) {
      setState(() {
        _hasExistingPin = hasPin;
        _loading = false;
      });
    }
  }

  Future<void> _submit() async {
    final newPin = _newController.text;
    final confirm = _confirmController.text;
    final validationErr = ProfileValidators.validatePin(newPin);
    if (validationErr != null) {
      setState(() => _error = validationErr);
      return;
    }
    if (newPin != confirm) {
      setState(() => _error = 'PIN entries do not match.');
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      await ref
          .read(profileSessionProvider.notifier)
          .configurePin(
            profileId: widget.profileId,
            currentPin: _hasExistingPin ? _currentController.text : null,
            newPin: newPin,
            confirmPin: confirm,
          );
      if (mounted) context.pop();
    } on ProfileFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } on Object {
      if (mounted) setState(() => _error = 'Could not update profile PIN.');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _removePin() async {
    if (_currentController.text.isEmpty) {
      setState(() => _error = 'Enter your current PIN to remove protection.');
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      await ref
          .read(profileSessionProvider.notifier)
          .removePin(
            profileId: widget.profileId,
            currentPin: _currentController.text,
          );
      if (mounted) context.pop();
    } on ProfileFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _hasExistingPin ? 'Change or Remove PIN' : 'Set Profile PIN',
        ),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(Icons.info_outline, color: colors.primary),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'ASCEND has no cloud recovery PIN. If you '
                                  'forget this PIN, you cannot unlock the '
                                  'profile without deleting it or restoring an '
                                  'encrypted backup.\n\n'
                                  'This PIN is a local privacy lock gate on '
                                  'shared devices; all records stay encrypted '
                                  'by the device Keystore/Keychain key.',
                                  style: theme.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      if (_error != null) ...[
                        Text(
                          _error!,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.error,
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      if (_hasExistingPin) ...[
                        TextField(
                          controller: _currentController,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                          maxLength: ProfileValidators.maxPinLength,
                          decoration: const InputDecoration(
                            labelText: 'Current PIN',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextField(
                        controller: _newController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        maxLength: ProfileValidators.maxPinLength,
                        decoration: const InputDecoration(
                          labelText: 'New PIN (4–8 digits)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _confirmController,
                        obscureText: true,
                        keyboardType: TextInputType.number,
                        maxLength: ProfileValidators.maxPinLength,
                        decoration: const InputDecoration(
                          labelText: 'Confirm new PIN',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _submitting ? null : _submit,
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(50),
                        ),
                        child: Text(
                          _hasExistingPin ? 'Update PIN' : 'Enable PIN lock',
                        ),
                      ),
                      if (_hasExistingPin) ...[
                        const SizedBox(height: 12),
                        OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colors.error,
                            side: BorderSide(color: colors.error),
                            minimumSize: const Size.fromHeight(48),
                          ),
                          onPressed: _submitting ? null : _removePin,
                          child: const Text('Remove PIN protection'),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
