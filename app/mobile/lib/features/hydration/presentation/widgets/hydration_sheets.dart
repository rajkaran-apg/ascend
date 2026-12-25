import 'package:ascend_app/features/hydration/domain/hydration_models.dart';
import 'package:material_ui/material_ui.dart';

/// Result returned from the add/edit hydration entry sheet.
class HydrationEntryFormResult {
  const HydrationEntryFormResult({
    required this.amountMl,
    required this.loggedAt,
    this.note,
  });

  final int amountMl;
  final DateTime loggedAt;
  final String? note;
}

/// Opens an accessible modal bottom sheet for adding or editing a water entry
/// with custom amount, unit selector (`ml`/`oz`), local time picker, and note.
Future<HydrationEntryFormResult?> showHydrationEntrySheet(
  BuildContext context, {
  required DateTime baseDate,
  required String preferredUnit,
  HydrationEntryItem? existing,
}) {
  return showModalBottomSheet<HydrationEntryFormResult>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (BuildContext ctx) => _HydrationEntrySheet(
      baseDate: baseDate,
      preferredUnit: preferredUnit,
      existing: existing,
    ),
  );
}

class _HydrationEntrySheet extends StatefulWidget {
  const _HydrationEntrySheet({
    required this.baseDate,
    required this.preferredUnit,
    this.existing,
  });

  final DateTime baseDate;
  final String preferredUnit;
  final HydrationEntryItem? existing;

  @override
  State<_HydrationEntrySheet> createState() => _HydrationEntrySheetState();
}

class _HydrationEntrySheetState extends State<_HydrationEntrySheet> {
  late final TextEditingController _amountCtrl;
  late final TextEditingController _noteCtrl;
  late String _unit;
  late TimeOfDay _time;
  String? _error;

  @override
  void initState() {
    super.initState();
    _unit = widget.existing?.displayUnit ?? widget.preferredUnit;
    final initialAmount = widget.existing?.amountMl;
    _amountCtrl = TextEditingController(
      text: initialAmount == null
          ? ''
          : _unit == 'oz'
          ? (initialAmount / 29.5735).toStringAsFixed(1)
          : '$initialAmount',
    );
    _noteCtrl = TextEditingController(text: widget.existing?.note ?? '');
    final baseTime = widget.existing?.loggedAt ?? DateTime.now();
    _time = TimeOfDay(hour: baseTime.hour, minute: baseTime.minute);
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final parsed = double.tryParse(_amountCtrl.text.trim());
    final amountMl = parsed == null
        ? null
        : (_unit == 'oz' ? HydrationCalculator.ozToMl(parsed) : parsed.round());
    final err = HydrationCalculator.validateEntryMl(amountMl);
    if (err != null) {
      setState(() => _error = err);
      return;
    }

    final d = widget.baseDate;
    final loggedAt = DateTime(d.year, d.month, d.day, _time.hour, _time.minute);
    Navigator.of(context).pop(
      HydrationEntryFormResult(
        amountMl: amountMl!,
        loggedAt: loggedAt,
        note: _noteCtrl.text.trim().isEmpty ? null : _noteCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.existing == null ? 'Add water intake' : 'Edit water entry',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _amountCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    autofocus: true,
                    decoration: InputDecoration(
                      labelText: 'Amount ($_unit)',
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _unit,
                    decoration: const InputDecoration(
                      labelText: 'Unit',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'ml', child: Text('ml')),
                      DropdownMenuItem(value: 'oz', child: Text('oz')),
                    ],
                    onChanged: (String? v) {
                      if (v != null) setState(() => _unit = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.schedule_outlined),
              title: const Text('Recorded time'),
              trailing: TextButton(
                onPressed: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: _time,
                  );
                  if (picked != null && mounted) {
                    setState(() => _time = picked);
                  }
                },
                child: Text(_time.format(context)),
              ),
            ),
            const SizedBox(height: 4),
            TextField(
              controller: _noteCtrl,
              maxLength: 80,
              decoration: const InputDecoration(
                labelText: 'Optional note',
                hintText: 'e.g. Bottle after walk',
                border: OutlineInputBorder(),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 6),
              Text(
                _error!,
                style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            ],
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _submit,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: Text(widget.existing == null ? 'Log water' : 'Save entry'),
            ),
          ],
        ),
      ),
    );
  }
}
