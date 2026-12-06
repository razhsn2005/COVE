import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database/app_database.dart';
import '../../domain/unit_converter.dart';
import '../theme/app_theme.dart';
import 'status_widgets.dart';

const _reasons = ['Spoiled', 'Burnt batch', 'Dropped', 'Expired', 'Over-prepped'];

class WastageLogSheet extends StatefulWidget {
  const WastageLogSheet({super.key, required this.db, required this.items});
  final AppDatabase db;
  final List<Item> items;

  static Future<bool?> show(BuildContext context, {required AppDatabase db, required List<Item> items}) =>
      showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        showDragHandle: true,
        builder: (ctx) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
          child: SafeArea(
            top: false,
            child: WastageLogSheet(db: db, items: items),
          ),
        ),
      );

  @override
  State<WastageLogSheet> createState() => _WastageLogSheetState();
}

class _WastageLogSheetState extends State<WastageLogSheet> {
  final _qty = TextEditingController();
  final _unit = TextEditingController();
  final _reason = TextEditingController();
  Item? _item;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _qty.dispose();
    _unit.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final item = _item;
    final qty = double.tryParse(_qty.text.trim().replaceAll(',', ''));
    if (item == null) return setState(() => _error = 'Pick an item.');
    if (qty == null || qty <= 0) return setState(() => _error = 'Enter how much was wasted.');
    if (_unit.text.trim().isEmpty) return setState(() => _error = 'Enter a unit.');
    if (_reason.text.trim().isEmpty) return setState(() => _error = 'A reason is required.');
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.db.recordWastageEvent(itemId: item.id, qty: qty, unit: _unit.text.trim(), reason: _reason.text);
      if (mounted) Navigator.pop(context, true);
    } on UnmappedUnitException catch (e) {
      if (mounted) {
        setState(
          () => _error =
              'No conversion for ${item.name}: 1 ${e.fromUnit} = ? ${e.stockUnit}. '
              'Enter in ${e.stockUnit} or add the conversion.',
        );
      }
    } catch (e) {
      if (mounted) setState(() => _error = 'Nothing saved: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const gap = SizedBox(height: AppSpacing.md);
    return ListView(
      shrinkWrap: true,
      padding: AppSpacing.sheet,
      children: [
        Text('Log Kitchen Wastage', style: theme.textTheme.titleLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Ad-hoc spoilage or burnt batches. Deducts stock now.',
          style: theme.textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
        ),
        gap,
        if (_error != null) ...[ErrorBanner(_error!), gap],
        DropdownMenu<Item>(
          expandedInsets: EdgeInsets.zero,
          enableFilter: true,
          requestFocusOnTap: true,
          label: const Text('Item'),
          leadingIcon: const Icon(Icons.inventory_2_outlined),
          dropdownMenuEntries: [for (final i in widget.items) DropdownMenuEntry(value: i, label: i.name)],
          onSelected: (i) => setState(() {
            _item = i;
            if (i != null) _unit.text = i.stockUnit;
          }),
        ),
        gap,
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              flex: 2,
              child: TextField(
                controller: _qty,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Qty wasted'),
              ),
            ),
            Expanded(
              child: TextField(
                controller: _unit,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Unit'),
              ),
            ),
          ],
        ),
        gap,
        Text('Reason', style: theme.textTheme.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final r in _reasons)
              ChoiceChip(
                label: Text(r),
                selected: _reason.text == r,
                onSelected: (_) => setState(() => _reason.text = r),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        TextField(
          controller: _reason,
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() {}),
          decoration: const InputDecoration(labelText: 'Reason (required)'),
        ),
        gap,
        FilledButton.icon(
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.danger,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(AppSpacing.ctaHeight),
          ),
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.delete_sweep_outlined),
          label: const Text('Record Wastage'),
        ),
      ],
    );
  }
}
