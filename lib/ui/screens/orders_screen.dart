import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/unit_converter.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_order_sheet.dart';
import '../widgets/status_widgets.dart';

String _pkr(double v) => 'PKR ${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2)}';
String _qty(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
String _date(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';

enum _Filter {
  all('All', null),
  pending('Pending', OrderStatus.pending),
  inPrep('In Prep', OrderStatus.inPrep),
  delivered('Delivered', OrderStatus.delivered);

  const _Filter(this.label, this.status);
  final String label;
  final OrderStatus? status;
}

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<List<OrderView>> _orders = _db.watchOrders();
  final _search = TextEditingController();
  String _query = '';
  _Filter _filter = _Filter.all;
  final _busy = <int>{};

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  String? _alert;

  void _snack(String msg) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        showCloseIcon: true,
        margin: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.screen.bottom),
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(msg)),
          ],
        ),
      ),
    );

  void _warn(String msg) => setState(() => _alert = msg);

  Future<void> _run(int id, Future<void> Function() action) async {
    setState(() => _busy.add(id));
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy.remove(id));
    }
  }

  Future<void> _newOrder() async {
    final recipes = await (_db.select(_db.recipes)..orderBy([(r) => OrderingTerm.asc(r.name)])).get();
    if (!mounted) return;
    final ok = await QuickOrderSheet.show(context, db: _db, recipes: recipes);
    if (ok == true && mounted) _snack('Order saved. Stock is deducted on delivery.');
  }

  Future<List<String>> _lowAfterDelivery(int orderId) async {
    final moves = await (_db.select(_db.stockMovements)..where((m) => m.reason.equals('Order #$orderId'))).get();
    final ids = moves.map((m) => m.itemId).toSet();
    final low = await (_db.select(
      _db.items,
    )..where((i) => i.id.isIn(ids) & i.currentStockQty.isSmallerOrEqual(i.lowStockThreshold))).get();
    return [for (final i in low) i.name];
  }

  Future<void> _deliver(Order o) => _run(o.id, () async {
    try {
      await _db.fulfilOrder(o.id);
      final low = await _lowAfterDelivery(o.id);
      if (!mounted) return;
      _snack('Order #${o.id} delivered. Stock deducted.');
      if (low.isNotEmpty) _warn('Order #${o.id} left these low: ${low.join(', ')}. Restock soon.');
    } on UnmappedUnitException catch (e) {
      if (mounted) _warn('Not delivered: no conversion ${e.fromUnit} → ${e.stockUnit} for item #${e.itemId}.');
    } on StateError catch (e) {
      if (mounted) _warn(e.message);
    } catch (e) {
      if (mounted) _warn('Not delivered: $e');
    }
  });

  Future<void> _guard(int id, Future<void> Function() action, String done) => _run(id, () async {
    try {
      await action();
      if (mounted) _snack(done);
    } on StateError catch (e) {
      if (mounted) _warn(e.message);
    }
  });

  Future<void> _toggle(Order o) {
    final next = o.status == OrderStatus.pending ? OrderStatus.inPrep : OrderStatus.pending;
    return _guard(
      o.id,
      () => _db.updateOrderPrepStatus(orderId: o.id, targetStatus: next.sql),
      next == OrderStatus.inPrep ? 'Order #${o.id} is in prep.' : 'Order #${o.id} is back to pending.',
    );
  }

  Future<void> _cancel(Order o) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Cancel order #${o.id}?'),
        content: Text(
          '${o.customerName} · ${_pkr(o.totalAmountPkr)}\n'
          'No stock is deducted.${o.advancePaidPkr > 0 ? ' Settle the ${_pkr(o.advancePaidPkr)} advance with the customer.' : ''}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Keep Order')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppColors.danger, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cancel Order'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _guard(o.id, () => _db.cancelOrder(o.id), 'Order #${o.id} cancelled.');
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<OrderView>>(
    stream: _orders,
    builder: (context, snap) {
      final all = snap.data ?? const <OrderView>[];
      final shown = [
        for (final v in all)
          if ((_filter.status == null || v.order.status == _filter.status) &&
              matchesQuery(_query, [v.order.customerName, v.order.customerContact]))
            v,
      ];
      final held = all.where((v) => v.order.status.isActive).fold(0.0, (s, v) => s + v.order.advancePaidPkr);
      final earned = all
          .where((v) => v.order.status == OrderStatus.delivered)
          .fold(0.0, (s, v) => s + v.order.totalAmountPkr);
      return Scaffold(
        appBar: AppBar(title: const Text('Orders')),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: _newOrder,
          icon: const Icon(Icons.add),
          label: const Text('New Order'),
        ),
        body: snap.hasError
            ? Padding(padding: AppSpacing.screen, child: ErrorBanner('Could not load orders: ${snap.error}'))
            : !snap.hasData
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
                    child: _SummaryStrip(held: held, earned: earned),
                  ),
                  if (_alert != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                      child: _AlertBanner(message: _alert!, onDismiss: () => setState(() => _alert = null)),
                    ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                    child: SearchField(
                      controller: _search,
                      hint: 'Search name or phone',
                      onChanged: (q) => setState(() => _query = q),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                    child: Row(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final f in _Filter.values)
                          ChoiceChip(
                            label: Text(f.label),
                            selected: _filter == f,
                            onSelected: (_) => setState(() => _filter = f),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: shown.isEmpty
                        ? Center(
                            child: Text(
                              _query.trim().isEmpty ? 'No orders here.' : 'No orders match "${_query.trim()}".',
                            ),
                          )
                        : ListView.separated(
                            padding: AppSpacing.screen,
                            itemCount: shown.length,
                            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (_, n) {
                              final v = shown[n];
                              return _OrderCard(
                                key: ValueKey(v.order.id),
                                view: v,
                                busy: _busy.contains(v.order.id),
                                onDeliver: () => _deliver(v.order),
                                onToggle: () => _toggle(v.order),
                                onCancel: () => _cancel(v.order),
                              );
                            },
                          ),
                  ),
                ],
              ),
      );
    },
  );
}

class _AlertBanner extends StatelessWidget {
  const _AlertBanner({required this.message, required this.onDismiss});
  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.only(left: AppSpacing.lineGap),
    decoration: BoxDecoration(
      color: AppColors.warningSoft,
      borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
      border: Border.all(color: AppColors.warning.withValues(alpha: 0.5)),
    ),
    child: Row(
      children: [
        const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(color: Color(0xFF78350F), fontWeight: FontWeight.w500),
          ),
        ),
        IconButton(tooltip: 'Dismiss', onPressed: onDismiss, icon: const Icon(Icons.close)),
      ],
    ),
  );
}

class _SummaryStrip extends StatelessWidget {
  const _SummaryStrip({required this.held, required this.earned});
  final double held;
  final double earned;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: AppSpacing.card,
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Expanded(child: LabeledValue('Advance Held (Undelivered)', _pkr(held), color: AppColors.warning)),
          Expanded(
            child: LabeledValue('Delivered Sales (Earned)', _pkr(earned), color: AppColors.primary, alignEnd: true),
          ),
        ],
      ),
    ),
  );
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({
    super.key,
    required this.view,
    required this.busy,
    required this.onDeliver,
    required this.onToggle,
    required this.onCancel,
  });
  final OrderView view;
  final bool busy;
  final VoidCallback onDeliver;
  final VoidCallback onToggle;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final o = view.order;
    final balance = o.totalAmountPkr - o.advancePaidPkr;
    final summary = view.lines.map((l) => '${_qty(l.line.qtyPortions)} × ${l.recipeName}').join(' · ');
    final pill = switch (o.status) {
      OrderStatus.pending => const StatusPill.warning('Pending'),
      OrderStatus.inPrep => const StatusPill('In Prep', color: AppColors.info, background: AppColors.infoSoft),
      OrderStatus.delivered => StatusPill(
        o.deliveredAt == null ? 'Delivered' : 'Delivered ${_date(o.deliveredAt!)}',
        color: AppColors.primary,
        background: AppColors.primarySoft,
      ),
      OrderStatus.cancelled => const StatusPill.neutral('Cancelled'),
    };
    final muted = t.bodySmall?.copyWith(color: AppColors.textMuted);
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(o.customerName, style: t.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                      const SizedBox(height: AppSpacing.xs),
                      Row(
                        children: [
                          Text('#${o.id}', style: muted),
                          if (o.customerContact != null) ...[
                            const SizedBox(width: AppSpacing.sm),
                            const Icon(Icons.chat_outlined, size: 14, color: AppColors.textMuted),
                            const SizedBox(width: AppSpacing.xs),
                            Flexible(
                              child: Text(o.customerContact!, style: muted, overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                pill,
              ],
            ),
            const SizedBox(height: AppSpacing.lineGap),
            Text(summary, style: t.bodyMedium),
            if (o.notes != null) ...[const SizedBox(height: AppSpacing.xs), Text(o.notes!, style: muted)],
            const Divider(height: AppSpacing.lg),
            Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(child: LabeledValue('Total', _pkr(o.totalAmountPkr))),
                Expanded(child: LabeledValue('Advance Paid', _pkr(o.advancePaidPkr))),
                Expanded(
                  child: LabeledValue(
                    'Balance Due',
                    _pkr(balance),
                    alignEnd: true,
                    color: balance > 0 && o.status.isActive ? AppColors.warning : null,
                  ),
                ),
              ],
            ),
            if (o.status.isActive) ...[
              const SizedBox(height: AppSpacing.lineGap),
              Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: busy ? null : onToggle,
                      icon: Icon(o.status == OrderStatus.pending ? Icons.soup_kitchen_outlined : Icons.undo),
                      label: Text(o.status == OrderStatus.pending ? 'Start Prep' : 'Back to Pending'),
                    ),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: AppColors.textMuted),
                    onPressed: busy ? null : onCancel,
                    child: const Text('Cancel'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget)),
                onPressed: busy ? null : onDeliver,
                icon: busy
                    ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.local_shipping_outlined),
                label: const Text('Deliver & Deduct Stock'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
