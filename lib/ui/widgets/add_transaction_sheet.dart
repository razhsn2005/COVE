import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import 'status_widgets.dart';

String _pkr(double v) => 'PKR ${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2)}';

class AddTransactionSheet extends StatefulWidget {
  const AddTransactionSheet({super.key, required this.db});
  final AppDatabase db;

  static Future<bool?> show(BuildContext context, {required AppDatabase db}) => showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SafeArea(top: false, child: AddTransactionSheet(db: db)),
    ),
  );

  @override
  State<AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends State<AddTransactionSheet> {
  static const _inflowCats = [TxCategory.orderPayment, TxCategory.other];
  static const _outflowCats = [TxCategory.supplierPayment, TxCategory.operatingExpense, TxCategory.other];

  final _amount = TextEditingController();
  final _notes = TextEditingController();
  TxDirection _direction = TxDirection.inflow;
  TxCategory _category = TxCategory.orderPayment;
  PaymentMethod _method = PaymentMethod.cash;
  List<Order> _openOrders = const [];
  Order? _order;
  bool _saving = false;
  String? _error;

  double? get _amountValue => double.tryParse(_amount.text.trim().replaceAll(',', ''));
  double _due(Order o) => o.totalAmountPkr - o.advancePaidPkr;

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final os = await (widget.db.select(
      widget.db.orders,
    )..where((o) => o.status.equalsValue(OrderStatus.cancelled).not())).get();
    if (mounted)
      setState(
        () => _openOrders = [
          for (final o in os.reversed)
            if (_due(o) > 0) o,
        ],
      );
  }

  @override
  void dispose() {
    _amount.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _setDirection(TxDirection d) => setState(() {
    _direction = d;
    _category = d == TxDirection.inflow ? TxCategory.orderPayment : TxCategory.supplierPayment;
    _order = null;
  });

  Future<void> _save() async {
    final amount = _amountValue;
    if (amount == null || amount <= 0) return setState(() => _error = 'Enter an amount above 0.');
    final order = _category == TxCategory.orderPayment ? _order : null;
    if (order != null && amount > _due(order) + 1e-9) {
      return setState(() => _error = 'Order #${order.id} only has ${_pkr(_due(order))} due.');
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      if (order != null) {
        await widget.db.recordOrderPayment(
          orderId: order.id,
          amountPkr: amount,
          paymentMethod: _method.sql,
          notes: _notes.text,
        );
      } else {
        await widget.db.recordTransaction(
          direction: _direction,
          category: _category,
          amountPkr: amount,
          paymentMethod: _method,
          notes: _notes.text,
        );
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = 'Nothing saved: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    const gap = SizedBox(height: AppSpacing.md);
    final cats = _direction == TxDirection.inflow ? _inflowCats : _outflowCats;
    return ListView(
      shrinkWrap: true,
      padding: AppSpacing.sheet,
      children: [
        Text('Log Money', style: t.titleLarge),
        gap,
        if (_error != null) ...[ErrorBanner(_error!), gap],
        SegmentedButton<TxDirection>(
          showSelectedIcon: false,
          segments: const [
            ButtonSegment(value: TxDirection.inflow, icon: Icon(Icons.south_west), label: Text('Money In')),
            ButtonSegment(value: TxDirection.outflow, icon: Icon(Icons.north_east), label: Text('Money Out')),
          ],
          selected: {_direction},
          onSelectionChanged: (s) => _setDirection(s.first),
        ),
        gap,
        Text('Category', style: t.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final c in cats)
              ChoiceChip(
                label: Text(c.label),
                selected: _category == c,
                onSelected: (_) => setState(() => _category = c),
              ),
          ],
        ),
        if (_category == TxCategory.orderPayment) ...[
          gap,
          DropdownMenu<Order?>(
            initialSelection: _order,
            expandedInsets: EdgeInsets.zero,
            label: const Text('Link to order (optional)'),
            leadingIcon: const Icon(Icons.receipt_long_outlined),
            dropdownMenuEntries: [
              const DropdownMenuEntry(value: null, label: 'No order (walk-in sale)'),
              for (final o in _openOrders)
                DropdownMenuEntry(value: o, label: '#${o.id} ${o.customerName} · ${_pkr(_due(o))} due'),
            ],
            onSelected: (o) => setState(() {
              _order = o;
              if (o != null && _amount.text.trim().isEmpty) _amount.text = _due(o).toStringAsFixed(0);
            }),
          ),
        ],
        gap,
        Text('Paid by', style: t.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final m in PaymentMethod.values)
              ChoiceChip(label: Text(m.label), selected: _method == m, onSelected: (_) => setState(() => _method = m)),
          ],
        ),
        gap,
        TextField(
          controller: _amount,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
          textInputAction: TextInputAction.next,
          style: t.headlineSmall,
          decoration: const InputDecoration(labelText: 'Amount', prefixText: 'PKR '),
        ),
        gap,
        TextField(
          controller: _notes,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(labelText: 'Note (optional)', hintText: 'e.g. Gas cylinder refill'),
        ),
        gap,
        FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(AppSpacing.ctaHeight),
            backgroundColor: _direction == TxDirection.outflow ? AppColors.danger : AppColors.primary,
            foregroundColor: Colors.white,
          ),
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.save_alt),
          label: Text(_direction == TxDirection.inflow ? 'Save Money In' : 'Save Money Out'),
        ),
      ],
    );
  }
}
