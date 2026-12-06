import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/unit_converter.dart';
import '../theme/app_theme.dart';
import '../widgets/status_widgets.dart';

final _decimalOnly = FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'));
const _numKeyboard = TextInputType.numberWithOptions(decimal: true);

double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', ''));
String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
bool _sameUnit(String a, String b) => a.trim().toLowerCase() == b.trim().toLowerCase();

class _StockEntry {
  final qty = TextEditingController();
  bool inPurchaseUnit = false;
  String? error;
}

class _RowError implements Exception {
  _RowError(this.itemId, this.message);
  final int itemId;
  final String message;
}

class OpeningBalancesScreen extends ConsumerStatefulWidget {
  const OpeningBalancesScreen({super.key, this.onDone});
  final VoidCallback? onDone;

  @override
  ConsumerState<OpeningBalancesScreen> createState() => _OpeningBalancesScreenState();
}

class _OpeningBalancesScreenState extends ConsumerState<OpeningBalancesScreen> {
  int _step = 0;
  bool _saving = false;
  String? _error;
  final _cash = TextEditingController();
  final _note = TextEditingController();
  final _entries = <int, _StockEntry>{};

  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<List<Item>> _items = (_db.select(_db.items)..orderBy([(i) => OrderingTerm.asc(i.name)])).watch();
  _StockEntry _entry(int id) => _entries.putIfAbsent(id, _StockEntry.new);

  @override
  void dispose() {
    _cash.dispose();
    _note.dispose();
    for (final e in _entries.values) {
      e.qty.dispose();
    }
    super.dispose();
  }

  void _next() {
    final cash = _parse(_cash.text);
    if (cash == null || cash < 0) {
      return setState(() => _error = 'Enter the cash you have in hand right now (0 if none).');
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _error = null;
      _step = 1;
    });
  }

  Future<void> _save(List<Item> items) async {
    setState(() {
      _saving = true;
      _error = null;
      for (final e in _entries.values) {
        e.error = null;
      }
    });
    final converter = UnitConverter(_db);
    try {
      await _db.transaction(() async {
        final note = _note.text.trim();
        await _db
            .into(_db.openingBalances)
            .insert(
              OpeningBalancesCompanion.insert(
                openingCashPkr: _parse(_cash.text)!,
                notes: Value(note.isEmpty ? null : note),
              ),
            );
        for (final item in items) {
          final e = _entries[item.id];
          if (e == null || e.qty.text.trim().isEmpty) continue;
          final qty = _parse(e.qty.text);
          if (qty == null || qty < 0) throw _RowError(item.id, 'Enter a valid number');
          final unit = e.inPurchaseUnit ? item.purchaseUnit : item.stockUnit;
          final stockQty = await converter
              .convertToStockUnit(itemId: item.id, qty: qty, fromUnit: unit)
              .onError<UnmappedUnitException>(
                (_, _) => throw _RowError(item.id, 'No conversion set: $unit → ${item.stockUnit}'),
              );
          await (_db.update(
            _db.items,
          )..where((i) => i.id.equals(item.id))).write(ItemsCompanion(currentStockQty: Value(stockQty)));
          await _db
              .into(_db.stockMovements)
              .insert(
                StockMovementsCompanion.insert(
                  itemId: item.id,
                  movementType: MovementType.opening,
                  qtyInStockUnit: stockQty,
                  unitCost: Value(item.weightedAvgCost),
                  reason: const Value('Opening stock count'),
                ),
              );
        }
      });
      if (!mounted) return;
      setState(() => _step = 2);
    } on _RowError catch (err) {
      if (!mounted) return;
      setState(() => _entry(err.itemId).error = err.message);
      setState(() => _error = 'Nothing saved. Fix the highlighted item.');
    } catch (err) {
      if (mounted) setState(() => _error = 'Nothing saved: $err');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _addItem() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SafeArea(top: false, child: _NewItemSheet(db: _db)),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final title = switch (_step) {
      0 => 'Step 1 of 2 · Cash in Hand',
      1 => 'Step 2 of 2 · Count Shelves',
      _ => 'All set',
    };
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: switch (_step) {
          0 => _cashStep(),
          1 => _stockStep(),
          _ => _doneStep(),
        },
      ),
    );
  }

  Widget _bar(List<Widget> buttons) => DecoratedBox(
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lineGap, AppSpacing.md, AppSpacing.lineGap),
      child: Row(
        spacing: AppSpacing.sm,
        children: [for (final b in buttons) Expanded(child: b)],
      ),
    ),
  );

  static const _big = ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.fromHeight(AppSpacing.ctaHeight)));

  Widget _groupCard({required IconData icon, required String title, String? subtitle, required List<Widget> children}) {
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(title, style: t.titleMedium)),
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(subtitle, style: t.bodySmall?.copyWith(color: AppColors.textMuted)),
            ],
            const SizedBox(height: AppSpacing.md),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _cashStep() => Column(
    children: [
      Expanded(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lineGap, AppSpacing.md, AppSpacing.lg),
          children: [
            if (_error != null) ...[ErrorBanner(_error!), const SizedBox(height: AppSpacing.md)],
            _groupCard(
              icon: Icons.payments_outlined,
              title: 'Starting Cash in Hand',
              subtitle: 'Count the cash you have in hand right now.',
              children: [
                TextField(
                  controller: _cash,
                  autofocus: true,
                  keyboardType: _numKeyboard,
                  inputFormatters: [_decimalOnly],
                  textInputAction: TextInputAction.next,
                  style: Theme.of(context).textTheme.headlineSmall,
                  decoration: const InputDecoration(labelText: 'Cash in hand', prefixText: 'PKR '),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _note,
                  maxLines: 2,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _next(),
                  decoration: const InputDecoration(
                    labelText: 'Note (optional)',
                    hintText: 'e.g. Counted before opening shop',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      _bar([FilledButton(style: _big, onPressed: _next, child: const Text('Next: Count Shelves'))]),
    ],
  );

  Widget _stockStep() => StreamBuilder<List<Item>>(
    stream: _items,
    builder: (context, snap) {
      final items = snap.data ?? const <Item>[];
      return Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lineGap, AppSpacing.md, AppSpacing.lg),
              children: [
                if (_error != null) ...[ErrorBanner(_error!), const SizedBox(height: AppSpacing.md)],
                _groupCard(
                  icon: Icons.shelves,
                  title: 'Physical Stock Count',
                  subtitle: 'Count what is on your shelves. Leave blank to skip an item.',
                  children: [
                    for (final (n, item) in items.indexed) ...[
                      if (n > 0) const Divider(height: AppSpacing.lg),
                      _itemCard(item),
                    ],
                    if (items.isNotEmpty) const SizedBox(height: AppSpacing.md),
                    OutlinedButton.icon(
                      onPressed: _addItem,
                      icon: const Icon(Icons.add),
                      label: const Text('Add a new item'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _bar([
            OutlinedButton(
              style: _big,
              onPressed: _saving ? null : () => setState(() => _step = 0),
              child: const Text('Back'),
            ),
            FilledButton(
              style: _big,
              onPressed: _saving ? null : () => _save(items),
              child: _saving
                  ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Save'),
            ),
          ]),
        ],
      );
    },
  );

  Widget _itemCard(Item item) {
    final e = _entry(item.id);
    final t = Theme.of(context).textTheme;
    final twoUnits = !_sameUnit(item.purchaseUnit, item.stockUnit);
    return Column(
      key: ValueKey(item.id),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(item.name, style: t.titleSmall)),
            Text(
              'In system: ${_fmt(item.currentStockQty)} ${item.stockUnit}',
              style: t.bodySmall?.copyWith(color: AppColors.textMuted),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: TextField(
                controller: e.qty,
                keyboardType: _numKeyboard,
                inputFormatters: [_decimalOnly],
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(labelText: 'Counted on shelf', errorText: e.error),
              ),
            ),
            if (twoUnits)
              SegmentedButton<bool>(
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(value: true, label: Text(item.purchaseUnit)),
                  ButtonSegment(value: false, label: Text(item.stockUnit)),
                ],
                selected: {e.inPurchaseUnit},
                onSelectionChanged: (s) => setState(() => e.inPurchaseUnit = s.first),
              )
            else
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: Text(item.stockUnit, style: t.bodyLarge),
              ),
          ],
        ),
      ],
    );
  }

  Widget _doneStep() => Center(
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, size: 72, color: AppColors.primary),
          const SizedBox(height: AppSpacing.md),
          Text('Opening cash and stock saved.', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          Text('Starting Cash in Hand: PKR ${_fmt(_parse(_cash.text) ?? 0)}'),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            style: _big,
            onPressed: () {
              if (Navigator.of(context).canPop()) return Navigator.of(context).pop();
              setState(() => _step = 0);
              widget.onDone?.call();
            },
            child: const Text('Done'),
          ),
        ],
      ),
    ),
  );
}

class _NewItemSheet extends StatefulWidget {
  const _NewItemSheet({required this.db});
  final AppDatabase db;

  @override
  State<_NewItemSheet> createState() => _NewItemSheetState();
}

class _NewItemSheetState extends State<_NewItemSheet> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _purchase = TextEditingController();
  final _stock = TextEditingController();
  final _recipe = TextEditingController();
  final _purchaseFactor = TextEditingController();
  final _recipeFactor = TextEditingController();
  final _yield = TextEditingController(text: '100');
  final _lowStock = TextEditingController(text: '0');
  var _category = ItemCategory.ingredient;
  bool _saving = false;

  List<TextEditingController> get _all => [
    _name,
    _purchase,
    _stock,
    _recipe,
    _purchaseFactor,
    _recipeFactor,
    _yield,
    _lowStock,
  ];

  @override
  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
    super.dispose();
  }

  String _t(TextEditingController c) => c.text.trim();
  String? _required(String? v) => (v == null || v.trim().isEmpty) ? 'Required' : null;
  String? _positive(String? v) => ((_parse(v ?? '') ?? 0) > 0) ? null : 'Enter a number above 0';

  bool get _needsPurchaseFactor =>
      _t(_purchase).isNotEmpty && _t(_stock).isNotEmpty && !_sameUnit(_t(_purchase), _t(_stock));
  bool get _needsRecipeFactor => _t(_stock).isNotEmpty && _t(_recipe).isNotEmpty && !_sameUnit(_t(_stock), _t(_recipe));

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final p = _t(_purchase), s = _t(_stock), r = _t(_recipe);
    try {
      await widget.db.addItemWithConversions(
        ItemsCompanion.insert(
          name: _t(_name),
          category: _category,
          purchaseUnit: p,
          stockUnit: s,
          recipeUnit: r,
          edibleYieldPct: Value(_parse(_yield.text)!),
          lowStockThreshold: Value(_parse(_lowStock.text) ?? 0),
        ),
        [
          if (_needsPurchaseFactor) (p, s, _parse(_purchaseFactor.text)!),
          if (_needsRecipeFactor) (s, r, _parse(_recipeFactor.text)!),
        ],
      );
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Could not save. Is this item name already used?')));
    }
  }

  Widget _field(
    TextEditingController c,
    String label, {
    String? hint,
    String? Function(String?)? validator,
    bool number = false,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: TextFormField(
      controller: c,
      keyboardType: number ? _numKeyboard : TextInputType.text,
      inputFormatters: number ? [_decimalOnly] : null,
      textInputAction: TextInputAction.next,
      onChanged: (_) => setState(() {}),
      validator: validator ?? _required,
      decoration: InputDecoration(labelText: label, hintText: hint),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final p = _t(_purchase), s = _t(_stock), r = _t(_recipe);
    return Form(
      key: _form,
      child: ListView(
        shrinkWrap: true,
        padding: AppSpacing.sheet,
        children: [
          Text('New item', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          _field(_name, 'Item name', hint: 'e.g. Rice'),
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: SegmentedButton<ItemCategory>(
              segments: const [
                ButtonSegment(value: ItemCategory.ingredient, label: Text('Ingredient')),
                ButtonSegment(value: ItemCategory.packaging, label: Text('Packaging')),
              ],
              selected: {_category},
              onSelectionChanged: (v) => setState(() => _category = v.first),
            ),
          ),
          _field(_purchase, 'You buy it in (Purchase Unit)', hint: 'e.g. bag'),
          _field(_stock, 'You count it in (Stock Unit)', hint: 'e.g. kg'),
          _field(_recipe, 'Recipes use (Recipe Unit)', hint: 'e.g. g'),
          if (_needsPurchaseFactor) _field(_purchaseFactor, '1 $p = how many $s?', number: true, validator: _positive),
          if (_needsRecipeFactor) _field(_recipeFactor, '1 $s = how many $r?', number: true, validator: _positive),
          if (_category == ItemCategory.ingredient)
            _field(
              _yield,
              'Usable after cleaning (%)',
              number: true,
              validator: (v) {
                final n = _parse(v ?? '');
                return (n == null || n <= 0 || n > 100) ? 'Enter 1 to 100' : null;
              },
            ),
          _field(
            _lowStock,
            'Warn me when stock falls below (${s.isEmpty ? 'stock unit' : s})',
            number: true,
            validator: (v) => (_parse(v ?? '') ?? -1) < 0 ? 'Enter 0 or more' : null,
          ),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
            onPressed: _saving ? null : _save,
            child: const Text('Save item'),
          ),
        ],
      ),
    );
  }
}
