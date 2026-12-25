import 'package:material_ui/material_ui.dart';

/// Explicit confirmation dialog (`S-59`) for permanent local profile deletion.
Future<bool> showDeleteProfileDialog(
  BuildContext context, {
  required String profileName,
}) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      return _DeleteProfileDialogContent(profileName: profileName);
    },
  );
  return result ?? false;
}

class _DeleteProfileDialogContent extends StatefulWidget {
  const _DeleteProfileDialogContent({required this.profileName});

  final String profileName;

  @override
  State<_DeleteProfileDialogContent> createState() =>
      _DeleteProfileDialogContentState();
}

class _DeleteProfileDialogContentState
    extends State<_DeleteProfileDialogContent> {
  bool _confirmed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AlertDialog(
      icon: Icon(Icons.warning_amber_rounded, color: colors.error, size: 32),
      title: Text('Delete ${widget.profileName}?'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'This permanently deletes all local data for this profile:',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            const Text('• Profile info and settings'),
            const Text('• Meals, foods, and hydration logs'),
            const Text('• Workouts, sleep, and reflections'),
            const Text('• Achievements and calendar records'),
            const Text('• Profile PIN security settings'),
            const SizedBox(height: 12),
            Text(
              'Other profiles on this device will not be affected. '
              'Because ASCEND has no cloud copy, deletion cannot be undone.',
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _confirmed,
              onChanged: (bool? value) {
                setState(() => _confirmed = value ?? false);
              },
              title: Text(
                'I understand this cannot be undone.',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext(context)).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.error,
            foregroundColor: colors.onError,
          ),
          onPressed: _confirmed
              ? () => Navigator.of(dialogContext(context)).pop(true)
              : null,
          child: Text('Delete ${widget.profileName} permanently'),
        ),
      ],
    );
  }

  BuildContext dialogContext(BuildContext ctx) => ctx;
}
