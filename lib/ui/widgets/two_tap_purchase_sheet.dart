import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database/app_database.dart';
import '../../domain/unit_converter.dart';
import '../theme/app_theme.dart';
import 'status_widgets.dart';

final _decimalOnly = FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'));
const _numKeyboard = TextInputType.numberWithOptions(decimal: true);

double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', ''));
String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
bool _sameUnit(String a, String b) => a.trim().toLowerCase() == b.trim().toLowerCase();

class TwoTapPurchaseSheet extends StatefulWidget {
  const TwoTapPurchaseSheet({super.key, required this.db, required this.items, this.initialItem});
  final AppDatabase db;
  final List<Item> items;
  final Item? initialItem;

  static Future<bool?> show(
    BuildContext context, {
    required AppDatabase db,
    required List<Item> items,
    Item? initialItem,
  }) => showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SafeArea(
        top: false,
        child: TwoTapPurchaseSheet(db: db, items: items, initialItem: initialItem),
      ),
    ),
  );

  @override
  State<TwoTapPurchaseSheet> createState() => _TwoTapPurchaseSheetState();
}

class _TwoTapPurchaseSheetState extends State<TwoTapPurchaseSheet> {
  final _qty = TextEditingController(text: '1');
  final _price = TextEditingController();
  final _supplier = TextEditingController();
  Item? _item;
  bool _inPurchaseUnit = true;
  bool _loading = false;
  bool _saving = false;
  double? _lastPrice;
  String? _error;

  String get _unit => _inPurchaseUnit ? _item!.purchaseUnit : _item!.stockUnit;
  double get _total => (_parse(_qty.text) ?? 0) * (_parse(_price.text) ?? 0);

  @override
  void initState() {
    super.initState();
    if (widget.initialItem != null) _select(widget.initialItem!);
  }

  @override
  void dispose() {
    _qty.dispose();
    _price.dispose();
    _supplier.dispose();
    super.dispose();
  }

  String _unmappedMsg(UnmappedUnitException e) =>
      'No conversion set for ${_item?.name ?? 'this item'}: 1 ${e.fromUnit} = ? ${e.stockUnit}. '
      'Add it in the item setup, or enter in ${e.stockUnit}.';

  void _select(Item item) {
    setState(() {
      _item = item;
      _inPurchaseUnit = true;
      _qty.text = '1';
      _supplier.clear();
    });
    _loadMemory();
  }

  Future<void> _loadMemory() async {
    final item = _item!;
    final unit = _unit;
    setState(() {
      _loading = true;
      _error = null;
      _lastPrice = null;
      _price.clear();
    });
    final last = await widget.db.getLastPurchaseForItem(item.id);
    double? price;
    String? error;
    try {
      final stockPerUnit = await UnitConverter(widget.db).convertToStockUnit(itemId: item.id, qty: 1, fromUnit: unit);
      final costPerStock = last?.unitCostInStockUnit ?? (item.weightedAvgCost > 0 ? item.weightedAvgCost : null);
      price = costPerStock == null ? null : costPerStock * stockPerUnit;
    } on UnmappedUnitException catch (e) {
      error = _unmappedMsg(e);
    }
    if (!mounted || _item?.id != item.id || _unit != unit) return;
    setState(() {
      _loading = false;
      _error = error;
      _lastPrice = price;
      _price.text = price == null ? '' : _fmt(price);
      if (_supplier.text.isEmpty) _supplier.text = last?.supplierName ?? '';
    });
  }

  void _bump(double d) {
    final next = ((_parse(_qty.text) ?? 0) + d).clamp(0, double.infinity).toDouble();
    setState(() => _qty.text = _fmt(next));
  }

  Future<void> _save() async {
    final item = _item;
    final qty = _parse(_qty.text);
    final price = _parse(_price.text);
    if (item == null) return setState(() => _error = 'Pick an item first.');
    if (qty == null || qty <= 0) return setState(() => _error = 'Enter how much you bought.');
    if (price == null || price < 0) return setState(() => _error = 'Enter the price per $_unit.');
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.db.recordPurchaseLot(
        itemId: item.id,
        qtyInPurchaseUnit: qty,
        purchaseUnit: _unit,
        totalCostPkr: qty * price,
        supplierName: _supplier.text,
      );
      if (mounted) Navigator.pop(context, true);
    } on UnmappedUnitException catch (e) {
      if (mounted) setState(() => _error = _unmappedMsg(e));
    } catch (e) {
      if (mounted) setState(() => _error = 'Nothing saved: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = _item;
    final price = _parse(_price.text);
    final priceChanged = _lastPrice != null && price != null && (price - _lastPrice!).abs() > 0.005;
    const gap = SizedBox(height: AppSpacing.md);
    return ListView(
      shrinkWrap: true,
      padding: AppSpacing.sheet,
      children: [
        Text('Add Stock', style: theme.textTheme.titleLarge),
        gap,
        if (_error != null) ...[ErrorBanner(_error!), gap],
        DropdownMenu<Item>(
          initialSelection: item,
          expandedInsets: EdgeInsets.zero,
          enableFilter: true,
          requestFocusOnTap: true,
          label: const Text('Item'),
          leadingIcon: const Icon(Icons.inventory_2_outlined),
          dropdownMenuEntries: [for (final i in widget.items) DropdownMenuEntry(value: i, label: i.name)],
          onSelected: (i) {
            if (i != null && i.id != item?.id) _select(i);
          },
        ),
        if (item != null) ...[
          if (!_sameUnit(item.purchaseUnit, item.stockUnit)) ...[
            gap,
            SegmentedButton<bool>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: true, label: Text('In ${item.purchaseUnit}')),
                ButtonSegment(value: false, label: Text('In ${item.stockUnit}')),
              ],
              selected: {_inPurchaseUnit},
              onSelectionChanged: (s) {
                setState(() => _inPurchaseUnit = s.first);
                _loadMemory();
              },
            ),
          ],
          gap,
          TextField(
            controller: _qty,
            keyboardType: _numKeyboard,
            inputFormatters: [_decimalOnly],
            textInputAction: TextInputAction.next,
            style: theme.textTheme.headlineSmall,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: 'How much did you buy?', suffixText: _unit),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            spacing: AppSpacing.sm,
            children: [
              for (final (label, d) in const [('−1', -1.0), ('+1', 1.0), ('+5', 5.0)])
                Expanded(
                  child: OutlinedButton(onPressed: () => _bump(d), child: Text(label)),
                ),
            ],
          ),
          gap,
          TextField(
            controller: _price,
            keyboardType: _numKeyboard,
            inputFormatters: [_decimalOnly],
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Price per $_unit',
              prefixText: 'PKR ',
              helperText: _loading
                  ? 'Looking up last price…'
                  : _lastPrice == null
                  ? 'First purchase: enter the price'
                  : priceChanged
                  ? 'Changed from last price PKR ${_fmt(_lastPrice!)}'
                  : 'Same as last time',
            ),
          ),
          gap,
          TextField(
            controller: _supplier,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            decoration: const InputDecoration(labelText: 'Supplier (optional)'),
          ),
          gap,
          Row(
            children: [
              Text('Total', style: theme.textTheme.titleMedium),
              const Spacer(),
              Text('PKR ${_fmt(_total)}', style: theme.textTheme.titleLarge),
            ],
          ),
        ],
        gap,
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
          onPressed: item == null || _saving || _loading ? null : _save,
          icon: _saving
              ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.save_alt),
          label: const Text('Save Stock'),
        ),
      ],
    );
  }
}
