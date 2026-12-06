import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/costing_engine.dart';
import '../../domain/unit_converter.dart';
import 'recipes_screen.dart' show pkr;
import '../theme/app_theme.dart';
import '../widgets/status_widgets.dart';

final _decimalOnly = FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'));
const _numKeyboard = TextInputType.numberWithOptions(decimal: true);
double? _parse(String s) => double.tryParse(s.trim().replaceAll(',', ''));
String _fmt(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();

class _LineDraft {
  _LineDraft({this.itemId, String qty = '', String unit = ''})
    : qty = TextEditingController(text: qty),
      unit = TextEditingController(text: unit);
  int? itemId;
  final TextEditingController qty;
  final TextEditingController unit;

  void dispose() {
    qty.dispose();
    unit.dispose();
  }
}

class RecipeEditorScreen extends ConsumerStatefulWidget {
  const RecipeEditorScreen({super.key, this.recipe});
  final Recipe? recipe;

  @override
  ConsumerState<RecipeEditorScreen> createState() => _RecipeEditorScreenState();
}

class _RecipeEditorScreenState extends ConsumerState<RecipeEditorScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<CostingSnapshot> _stream = _db.watchCostingSnapshot();
  late final _name = TextEditingController(text: widget.recipe?.name ?? '');
  late final _yield = TextEditingController(text: _num(widget.recipe?.standardBatchYield));
  late final _price = TextEditingController(text: _num(widget.recipe?.sellingPricePkr));
  late final _wastage = TextEditingController(text: _num(widget.recipe?.wastageAllowancePct));
  late final _hours = TextEditingController(text: _num(widget.recipe?.kitchenHoursPerBatch));
  late final _ohValue = TextEditingController(text: _num(widget.recipe?.overheadValue));
  late OverheadMode? _ohMode = widget.recipe?.overheadMode;
  final List<_LineDraft> _lines = [];
  bool _linesLoaded = false;
  bool _saving = false;
  String? _saveError;

  static String _num(double? v) => v == null || v == 0 ? '' : _fmt(v);

  @override
  void dispose() {
    for (final c in [_name, _yield, _price, _wastage, _hours, _ohValue]) {
      c.dispose();
    }
    for (final l in _lines) {
      l.dispose();
    }
    super.dispose();
  }

  void _loadLines(CostingSnapshot s) {
    _linesLoaded = true;
    final id = widget.recipe?.id;
    if (id == null) return;
    for (final l in s.lines[id] ?? const <RecipeLine>[]) {
      _lines.add(_LineDraft(itemId: l.itemId, qty: _fmt(l.qtyPerBatch), unit: l.recipeUnit));
    }
  }

  Recipe _draftRecipe() => Recipe(
    id: widget.recipe?.id ?? 0,
    name: _name.text.trim(),
    standardBatchYield: _parse(_yield.text) ?? 0,
    sellingPricePkr: _parse(_price.text) ?? 0,
    overheadMode: _ohMode,
    overheadValue: _ohMode == null ? null : _parse(_ohValue.text) ?? 0,
    kitchenHoursPerBatch: _parse(_hours.text) ?? 0,
    wastageAllowancePct: _parse(_wastage.text) ?? 0,
    updatedAt: DateTime.now(),
  );

  List<RecipeLine> _draftLines() => [
    for (final l in _lines)
      if (l.itemId != null && (_parse(l.qty.text) ?? 0) > 0 && l.unit.text.trim().isNotEmpty)
        RecipeLine(
          id: 0,
          recipeId: 0,
          itemId: l.itemId!,
          qtyPerBatch: _parse(l.qty.text)!,
          recipeUnit: l.unit.text.trim(),
        ),
  ];

  String? _validate() {
    if (_name.text.trim().isEmpty) return 'Enter a recipe name.';
    if ((_parse(_yield.text) ?? 0) <= 0) return 'Enter usable portions per batch.';
    if (_lines.isEmpty) return 'Add at least one ingredient or packaging line.';
    if (_draftLines().length != _lines.length) return 'Complete or remove every line (item, qty > 0, unit).';
    return null;
  }

  ({PlateCostBreakdown? b, String? error}) _calc(CostingSnapshot s) {
    final r = _draftRecipe();
    if (r.standardBatchYield <= 0) return (b: null, error: null);
    try {
      return (b: s.cost(r, _draftLines()), error: null);
    } on UnmappedUnitException catch (e) {
      final name = s.items[e.itemId]?.name ?? 'item';
      return (
        b: null,
        error:
            'Unit "${e.fromUnit}" has no conversion to ${e.stockUnit} for $name. '
            'Use ${e.stockUnit} or add the conversion.',
      );
    } on ArgumentError catch (e) {
      return (b: null, error: '${e.message}');
    }
  }

  Future<void> _save() async {
    final r = _draftRecipe();
    setState(() {
      _saving = true;
      _saveError = null;
    });
    try {
      await _db.saveRecipe(
        RecipesCompanion(
          id: widget.recipe == null ? const Value.absent() : Value(r.id),
          name: Value(r.name),
          standardBatchYield: Value(r.standardBatchYield),
          sellingPricePkr: Value(r.sellingPricePkr),
          overheadMode: Value(r.overheadMode),
          overheadValue: Value(r.overheadValue),
          kitchenHoursPerBatch: Value(r.kitchenHoursPerBatch),
          wastageAllowancePct: Value(r.wastageAllowancePct),
        ),
        [for (final l in _draftLines()) (itemId: l.itemId, qtyPerBatch: l.qtyPerBatch, recipeUnit: l.recipeUnit)],
      );
      if (mounted) Navigator.pop(context);
    } on UnmappedUnitException catch (e) {
      if (mounted) setState(() => _saveError = 'Unit "${e.fromUnit}" cannot convert to ${e.stockUnit}.');
    } catch (e) {
      if (mounted) setState(() => _saveError = 'Nothing saved: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _field(
    TextEditingController c,
    String label, {
    String? prefix,
    String? suffix,
    String? helper,
    TextInputAction action = TextInputAction.next,
  }) => TextField(
    controller: c,
    keyboardType: _numKeyboard,
    inputFormatters: [_decimalOnly],
    textInputAction: action,
    onChanged: (_) => setState(() {}),
    decoration: InputDecoration(labelText: label, prefixText: prefix, suffixText: suffix, helperText: helper),
  );

  static Widget _section(BuildContext context, String title) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: AppSpacing.sm),
    child: Text(title, style: Theme.of(context).textTheme.titleMedium),
  );

  double? _lineCost(CostingSnapshot s, _LineDraft l) {
    final item = s.items[l.itemId];
    final qty = _parse(l.qty.text);
    if (item == null || qty == null || qty <= 0 || item.edibleYieldPct <= 0) return null;
    try {
      final stockQty = UnitConverter.convert(
        item: item,
        conversions: s.conversions[item.id] ?? const [],
        qty: qty,
        fromUnit: l.unit.text,
      );
      return stockQty / (item.edibleYieldPct / 100.0) * item.weightedAvgCost;
    } on UnmappedUnitException {
      return null;
    }
  }

  Widget _lineRow(CostingSnapshot s, _LineDraft l, List<Item> items) {
    final t = Theme.of(context).textTheme;
    final item = s.items[l.itemId];
    final cost = _lineCost(s, l);
    final units = item == null
        ? const <String>[]
        : {
            item.stockUnit,
            item.recipeUnit,
            for (final c in s.conversions[item.id] ?? const <UnitConversion>[]) ...[c.fromUnit, c.toUnit],
          }.toList();
    return Padding(
      key: ObjectKey(l),
      padding: const EdgeInsets.only(bottom: AppSpacing.lineGap),
      child: Card(
        child: Padding(
          padding: AppSpacing.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownMenu<int>(
                      initialSelection: l.itemId,
                      expandedInsets: EdgeInsets.zero,
                      enableFilter: true,
                      requestFocusOnTap: true,
                      label: const Text('Item'),
                      dropdownMenuEntries: [
                        for (final i in items) DropdownMenuEntry(value: i.id, label: '${i.name} (${i.category.name})'),
                      ],
                      onSelected: (id) => setState(() {
                        l.itemId = id;
                        if (id != null) l.unit.text = s.items[id]!.recipeUnit;
                      }),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Remove line',
                    onPressed: () => setState(() {
                      _lines.remove(l);
                      WidgetsBinding.instance.addPostFrameCallback((_) => l.dispose());
                    }),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lineGap),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: AppSpacing.sm,
                children: [
                  Expanded(flex: 3, child: _field(l.qty, 'Qty / batch')),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: l.unit,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(labelText: 'Unit'),
                    ),
                  ),
                  Expanded(flex: 3, child: LabeledValue('Batch cost', cost == null ? '—' : pkr(cost), alignEnd: true)),
                ],
              ),
              if (item != null) ...[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    for (final u in units)
                      ActionChip(
                        label: Text(u),
                        visualDensity: VisualDensity.compact,
                        onPressed: () => setState(() => l.unit.text = u),
                      ),
                    Text(
                      'Edible yield ${item.edibleYieldPct.toStringAsFixed(0)}% (item)',
                      style: t.labelSmall?.copyWith(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _breakdown(ThemeData theme, PlateCostBreakdown b) {
    Widget row(String k, String v, {bool bold = false, Color? color}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(k, style: bold ? theme.textTheme.titleSmall : theme.textTheme.bodyMedium)),
          Text(v, style: (bold ? theme.textTheme.titleSmall : theme.textTheme.bodyMedium)?.copyWith(color: color)),
        ],
      ),
    );
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          children: [
            row('Ingredients / portion', pkr(b.ingredientCostPerPortion)),
            row('Packaging / portion', pkr(b.packagingCostPerPortion)),
            row('Prime cost', pkr(b.primeCostPerPortion), bold: true),
            row('Wastage allowance', pkr(b.wastagePerPortion)),
            row(
              b.overheadMode == OverheadMode.percent ? 'Overhead (% of prime)' : 'Overhead (hourly)',
              pkr(b.overheadPerPortion),
            ),
            const Divider(),
            row('Plate cost', pkr(b.totalPlateCost), bold: true),
            row('Selling price', pkr(b.sellingPricePkr)),
            row(
              'Margin',
              pkr(b.contributionMarginPkr),
              bold: true,
              color: b.contributionMarginPkr < 0 ? AppColors.danger : AppColors.primary,
            ),
            row('Food cost %', b.sellingPricePkr > 0 ? '${b.foodCostPct.toStringAsFixed(1)}%' : '—'),
          ],
        ),
      ),
    );
  }

  Widget _summaryBar(PlateCostBreakdown? b, String? blocking) {
    final error = _saveError ?? blocking;
    String v(double? x) => x == null ? '—' : pkr(x);
    final margin = b?.contributionMarginPkr;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.lineGap, AppSpacing.md, AppSpacing.lineGap),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(child: LabeledValue('Prime Cost', v(b?.primeCostPerPortion))),
                  Expanded(child: LabeledValue('Overhead', v(b?.overheadPerPortion))),
                  Expanded(child: LabeledValue('Plate Cost', v(b?.totalPlateCost))),
                  Expanded(
                    child: LabeledValue(
                      'Margin',
                      v(margin),
                      alignEnd: true,
                      color: margin == null ? null : (margin < 0 ? AppColors.danger : AppColors.primary),
                    ),
                  ),
                ],
              ),
              if (error != null) ...[const SizedBox(height: AppSpacing.sm), ErrorBanner(error)],
              const SizedBox(height: AppSpacing.lineGap),
              FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
                onPressed: blocking != null || _saving ? null : _save,
                icon: const Icon(Icons.save_alt),
                label: const Text('Save Recipe'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return StreamBuilder<CostingSnapshot>(
      stream: _stream,
      builder: (context, snap) {
        final s = snap.data;
        if (snap.hasError) {
          return Scaffold(
            appBar: AppBar(),
            body: Padding(padding: AppSpacing.screen, child: ErrorBanner('Could not load costs: ${snap.error}')),
          );
        }
        if (s == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
        if (!_linesLoaded) _loadLines(s);
        final items = s.items.values.toList()..sort((a, b) => a.name.compareTo(b.name));
        final calc = _calc(s);
        final blocking = calc.error ?? _validate();
        final defaultLabel = s.settings.overheadMode == OverheadMode.percent
            ? 'Use default (${s.settings.overheadPercent.toStringAsFixed(1)}% of prime)'
            : 'Use default (${pkr(s.settings.overheadHourlyRate)} / hr)';
        const gap = SizedBox(height: AppSpacing.md);
        return Scaffold(
          appBar: AppBar(title: Text(widget.recipe == null ? 'New Recipe' : 'Edit Recipe')),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, AppSpacing.lg),
                  children: [
                    TextField(
                      controller: _name,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.next,
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(labelText: 'Recipe name'),
                    ),
                    gap,
                    Row(
                      spacing: AppSpacing.sm,
                      children: [
                        Expanded(child: _field(_yield, 'Batch yield', suffix: 'portions')),
                        Expanded(child: _field(_price, 'Selling price', prefix: 'PKR ')),
                      ],
                    ),
                    _section(context, 'Losses'),
                    _field(
                      _wastage,
                      'Wastage allowance',
                      suffix: '%',
                      helper: 'Recipe buffer on prime cost. Edible yield % is set per item.',
                    ),
                    _section(context, 'Overhead'),
                    DropdownMenu<OverheadMode?>(
                      initialSelection: _ohMode,
                      expandedInsets: EdgeInsets.zero,
                      label: const Text('Overhead basis'),
                      dropdownMenuEntries: [
                        DropdownMenuEntry(value: null, label: defaultLabel),
                        const DropdownMenuEntry(value: OverheadMode.percent, label: 'Override: % of prime cost'),
                        const DropdownMenuEntry(value: OverheadMode.hourly, label: 'Override: hourly kitchen rate'),
                      ],
                      onSelected: (m) => setState(() => _ohMode = m),
                    ),
                    gap,
                    Row(
                      spacing: AppSpacing.sm,
                      children: [
                        if (_ohMode != null)
                          Expanded(
                            child: _ohMode == OverheadMode.percent
                                ? _field(_ohValue, 'Overhead', suffix: '%')
                                : _field(_ohValue, 'Rate', prefix: 'PKR ', suffix: '/ hr'),
                          ),
                        Expanded(
                          child: _field(_hours, 'Kitchen hours', suffix: 'hr / batch', action: TextInputAction.done),
                        ),
                      ],
                    ),
                    _section(context, 'Ingredients & Packaging'),
                    for (final l in _lines) _lineRow(s, l, items),
                    OutlinedButton.icon(
                      onPressed: items.isEmpty ? null : () => setState(() => _lines.add(_LineDraft())),
                      icon: const Icon(Icons.add),
                      label: const Text('Add line'),
                    ),
                    if (calc.b != null) ...[_section(context, 'Per-portion breakdown'), _breakdown(theme, calc.b!)],
                  ],
                ),
              ),
              _summaryBar(calc.b, blocking),
            ],
          ),
        );
      },
    );
  }
}
