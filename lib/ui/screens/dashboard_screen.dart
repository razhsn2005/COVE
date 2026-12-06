import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/reports_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/status_widgets.dart';
import '../widgets/two_tap_purchase_sheet.dart';
import 'reports_screen.dart';

String _qty(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

enum _Period {
  today('Today', 0),
  week('7 Days', 6),
  month('30 Days', 29);

  const _Period(this.label, this.daysBack);
  final String label;
  final int daysBack;

  (DateTime, DateTime) range() {
    final now = DateTime.now();
    return (DateTime(now.year, now.month, now.day - daysBack), now);
  }
}

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key, this.onNavigate});
  final ValueChanged<int>? onNavigate;

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final ReportsEngine _reports = ReportsEngine(_db);
  _Period _period = _Period.week;

  Future<DashboardSummary> _load() {
    final (start, end) = _period.range();
    return _reports.getDashboardSummary(start: start, end: end);
  }

  static bool _isEmpty(DashboardSummary s) =>
      s.deliveredSalesPkr == 0 && s.totalExpensesPkr == 0 && s.cashMovementPkr == 0 && s.bestSellers.isEmpty;

  Future<void> _restock(Item item) async {
    final items = await (_db.select(_db.items)..orderBy([(i) => OrderingTerm.asc(i.name)])).get();
    if (!mounted) return;
    final ok = await TwoTapPurchaseSheet.show(context, db: _db, items: items, initialItem: item);
    if (ok == true && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text('${item.name} restocked.')));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Dashboard')),
    body: LiveStream<DashboardSummary>(
      key: ValueKey(_period),
      open: () => _reports.watch(_load),
      builder: (context, snap) => ListView(
        padding: AppSpacing.screen,
        children: [
          SegmentedButton<_Period>(
            showSelectedIcon: false,
            segments: [for (final p in _Period.values) ButtonSegment(value: p, label: Text(p.label))],
            selected: {_period},
            onSelectionChanged: (s) => setState(() => _period = s.first),
          ),
          const SizedBox(height: AppSpacing.md),
          if (snap.hasError)
            ErrorBanner('Could not load dashboard: ${snap.error}')
          else if (!snap.hasData)
            const Padding(
              padding: EdgeInsets.all(AppSpacing.xl),
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            if (_isEmpty(snap.data!))
              EmptyStateCard(
                icon: Icons.storefront_outlined,
                message:
                    'Nothing recorded in ${_period.label.toLowerCase()} yet — deliver an order or log money to see your numbers.',
                actionLabel: 'Open Orders',
                onAction: widget.onNavigate == null ? null : () => widget.onNavigate!(3),
              )
            else
              _KpiGrid(summary: snap.data!),
            const SizedBox(height: AppSpacing.md),
            _ReportsCard(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen())),
            ),
            SectionHeader(
              'Critical Low-Stock Alerts',
              trailing: snap.data!.lowStockItems.isEmpty
                  ? null
                  : StatusPill.warning('${snap.data!.lowStockItems.length}'),
            ),
            if (snap.data!.lowStockItems.isEmpty)
              const _EmptyNote('Everything is above its reorder level.')
            else
              for (final i in snap.data!.lowStockItems) ...[
                _LowStockTile(key: ValueKey(i.id), item: i, onRestock: () => _restock(i)),
                const SizedBox(height: AppSpacing.sm),
              ],
            const SectionHeader('Best-Selling Items'),
            if (snap.data!.bestSellers.isEmpty)
              EmptyStateCard(
                icon: Icons.emoji_events_outlined,
                message: 'No delivered orders in ${_period.label.toLowerCase()} — your top 3 items will show here.',
                actionLabel: 'Open Orders',
                onAction: widget.onNavigate == null ? null : () => widget.onNavigate!(3),
              )
            else
              Card(
                child: Column(
                  children: [
                    for (final (n, b) in snap.data!.bestSellers.indexed)
                      ListTile(
                        key: ValueKey(b.recipeId),
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primarySoft,
                          foregroundColor: AppColors.primary,
                          child: Text('${n + 1}'),
                        ),
                        title: Text(b.name),
                        subtitle: Text('${_qty(b.portions)} portions'),
                        trailing: Text(pkrText(b.revenuePkr), style: Theme.of(context).textTheme.titleSmall),
                      ),
                  ],
                ),
              ),
          ],
        ],
      ),
    ),
  );
}

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.summary});
  final DashboardSummary summary;

  @override
  Widget build(BuildContext context) {
    final s = summary;
    Color? signed(double v) => v < 0 ? AppColors.danger : AppColors.primary;
    Widget row(List<Widget> cards) => IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: AppSpacing.sm,
        children: [for (final c in cards) Expanded(child: c)],
      ),
    );
    return Column(
      spacing: AppSpacing.sm,
      children: [
        row([
          _Kpi(Icons.local_shipping_outlined, 'Delivered Sales', s.deliveredSalesPkr),
          _Kpi(Icons.receipt_outlined, 'Total Expenses', s.totalExpensesPkr, color: AppColors.danger),
        ]),
        row([
          _Kpi(
            Icons.swap_vert,
            'Cash Movement',
            s.cashMovementPkr,
            signedValue: true,
            color: signed(s.cashMovementPkr),
          ),
          _Kpi(
            Icons.trending_up,
            'Profit on Delivered Orders',
            s.estimatedMarginPkr,
            signedValue: true,
            color: signed(s.estimatedMarginPkr),
          ),
        ]),
      ],
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi(this.icon, this.label, this.value, {this.color, this.signedValue = false});
  final IconData icon;
  final String label;
  final double value;
  final Color? color;
  final bool signedValue;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: AppColors.textMuted),
            const SizedBox(height: AppSpacing.sm),
            Text(
              label,
              style: t.labelMedium?.copyWith(color: AppColors.textMuted),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                pkrText(value, signed: signedValue),
                style: t.titleLarge?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportsCard extends StatelessWidget {
  const _ReportsCard({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      color: AppColors.primary,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.card,
          child: Row(
            children: [
              const Icon(Icons.insights, color: Colors.white, size: 32),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('5 Decision Reports', style: t.titleMedium?.copyWith(color: Colors.white)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'What to promote, reprice, restock, pay and repeat.',
                      style: t.bodySmall?.copyWith(color: Colors.white.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class _LowStockTile extends StatelessWidget {
  const _LowStockTile({super.key, required this.item, required this.onRestock});
  final Item item;
  final VoidCallback onRestock;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.sm, AppSpacing.sm),
        child: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: AppColors.warning),
            const SizedBox(width: AppSpacing.lineGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.name, style: t.titleSmall),
                  Text(
                    '${_qty(item.currentStockQty)} ${item.stockUnit} left · reorder at ${_qty(item.lowStockThreshold)}',
                    style: t.bodySmall?.copyWith(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: onRestock,
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text('Restock'),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyNote extends StatelessWidget {
  const _EmptyNote(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: AppSpacing.card,
      child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted)),
    ),
  );
}
