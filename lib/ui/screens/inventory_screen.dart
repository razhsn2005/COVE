import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import '../widgets/status_widgets.dart';
import '../widgets/two_tap_purchase_sheet.dart';
import 'opening_balances_screen.dart';

String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);

enum _Filter {
  all('All'),
  low('Low Stock'),
  ingredients('Ingredients'),
  packaging('Packaging');

  const _Filter(this.label);
  final String label;
}

bool _isLow(Item i) => i.currentStockQty <= i.lowStockThreshold;

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  _Filter _filter = _Filter.all;
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<List<Item>> _items = (_db.select(_db.items)..orderBy([(i) => OrderingTerm.asc(i.name)])).watch();

  bool _matches(Item i) => switch (_filter) {
    _Filter.all => true,
    _Filter.low => _isLow(i),
    _Filter.ingredients => i.category == ItemCategory.ingredient,
    _Filter.packaging => i.category == ItemCategory.packaging,
  };

  Future<void> _buy(List<Item> items, [Item? item]) async {
    final saved = await TwoTapPurchaseSheet.show(context, db: _db, items: items, initialItem: item);
    if (saved == true && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Stock saved.')));
    }
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<List<Item>>(
    stream: _items,
    builder: (context, snap) {
      final items = snap.data ?? const <Item>[];
      final shown = items.where((i) => _matches(i) && matchesQuery(_query, [i.name])).toList();
      final lowCount = items.where(_isLow).length;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Stock Left'),
          actions: [
            TextButton.icon(
              onPressed: () =>
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const OpeningBalancesScreen())),
              icon: const Icon(Icons.account_balance_wallet_outlined),
              label: const Text('Opening Setup'),
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: items.isEmpty ? null : () => _buy(items),
          icon: const Icon(Icons.add_shopping_cart),
          label: const Text('Add Stock'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
              child: SearchField(
                controller: _search,
                hint: 'Search items',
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
                      label: Text(f == _Filter.low ? '${f.label} ($lowCount)' : f.label),
                      selected: _filter == f,
                      onSelected: (_) => setState(() => _filter = f),
                    ),
                ],
              ),
            ),
            Expanded(
              child: !snap.hasData
                  ? const Center(child: CircularProgressIndicator())
                  : shown.isEmpty
                  ? Center(child: Text(_query.trim().isEmpty ? 'Nothing here.' : 'No items match "${_query.trim()}".'))
                  : ListView.separated(
                      padding: AppSpacing.screen,
                      itemCount: shown.length,
                      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (_, n) =>
                          _ItemCard(key: ValueKey(shown[n].id), item: shown[n], onTap: () => _buy(items, shown[n])),
                    ),
            ),
          ],
        ),
      );
    },
  );
}

class _ItemCard extends StatelessWidget {
  const _ItemCard({super.key, required this.item, required this.onTap});
  final Item item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final low = _isLow(item);
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(item.name, style: t.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  StatusPill.neutral(item.category == ItemCategory.ingredient ? 'Ingredient' : 'Packaging'),
                  const Spacer(),
                  const Icon(Icons.add_circle_outline, color: AppColors.primary),
                ],
              ),
              const SizedBox(height: AppSpacing.lineGap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: LabeledValue(
                      'Stock Left',
                      '${_fmt(item.currentStockQty)} ${item.stockUnit}',
                      color: low ? AppColors.warning : null,
                    ),
                  ),
                  Expanded(child: LabeledValue('Avg Cost (PKR)', '${_fmt(item.weightedAvgCost)} / ${item.stockUnit}')),
                  if (low) const StatusPill.warning('Reorder Soon'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
