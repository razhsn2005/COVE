import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/reports_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/add_campaign_sheet.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/status_widgets.dart';
import 'recipe_editor_screen.dart';

String _qty(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(2);
String _pct(double v, {bool signed = false}) => '${signed && v > 0 ? '+' : ''}${v.toStringAsFixed(1)}%';
String _d(DateTime d) => '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}';

enum _Report {
  profit('Item Profitability', Icons.star_outline),
  foodCost('Food-Cost %', Icons.percent),
  variance('Stock Variance', Icons.fact_check_outlined),
  cash('Weekly Cash Flow', Icons.calendar_view_week),
  campaigns('Campaign Comparison', Icons.campaign_outlined);

  const _Report(this.label, this.icon);
  final String label;
  final IconData icon;
}

class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final ReportsEngine _reports = ReportsEngine(_db);
  _Report _report = _Report.profit;

  Stream<BusinessSetting> _settings() => (_db.select(_db.businessSettings)..where((s) => s.id.equals(1))).watchSingle();

  Future<void> _logCount() async {
    final items = await (_db.select(_db.items)..orderBy([(i) => OrderingTerm.asc(i.name)])).get();
    if (!mounted) return;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
        child: SafeArea(
          top: false,
          child: _PhysicalCountSheet(db: _db, items: items),
        ),
      ),
    );
    if (ok == true && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Count saved. Stock updated to the shelf count.')));
    }
  }

  @override
  Widget build(BuildContext context) => LiveStream<BusinessSetting>(
    open: _settings,
    builder: (context, snap) {
      final standard = (snap.data?.planTier ?? PlanTier.standard) == PlanTier.standard;
      return Scaffold(
        appBar: AppBar(title: const Text('Decision Reports')),
        floatingActionButton: standard && _report == _Report.variance
            ? FloatingActionButton.extended(
                heroTag: null,
                onPressed: _logCount,
                icon: const Icon(Icons.fact_check_outlined),
                label: const Text('Log Physical Count'),
              )
            : null,
        body: !snap.hasData
            ? const Center(child: CircularProgressIndicator())
            : !standard
            ? ListView(
                padding: AppSpacing.screen,
                children: [
                  UpgradeNotice(
                    title: 'Decision Reports are on Standard',
                    body:
                        'Basic (PKR 999) covers stock, recipes and orders. Standard (PKR 1,499) adds the 5 decision '
                        'reports: profitability, food-cost %, stock variance, weekly cash flow and campaign results.',
                    onUpgrade: () =>
                        _db.updateBusinessSettings(const BusinessSettingsCompanion(planTier: Value(PlanTier.standard))),
                  ),
                ],
              )
            : Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
                    child: Row(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final (n, r) in _Report.values.indexed)
                          ChoiceChip(
                            avatar: Icon(r.icon, size: 18),
                            label: Text('${n + 1}. ${r.label}'),
                            selected: _report == r,
                            onSelected: (_) => setState(() => _report = r),
                          ),
                      ],
                    ),
                  ),
                  Expanded(child: _body()),
                ],
              ),
      );
    },
  );

  Widget _body() => switch (_report) {
    _Report.profit => _live(_reports.getItemProfitabilityReport, _profit),
    _Report.foodCost => _live(_reports.getFoodCostPctReport, _foodCost),
    _Report.variance => _live(_reports.getStockVarianceReport, _variance),
    _Report.cash => _live(_reports.getWeeklyCashFlowReport, _cash),
    _Report.campaigns => _live(_reports.getCampaignComparisonReport, _campaigns),
  };

  Widget _live<T>(Future<T> Function() load, List<Widget> Function(T) build) => LiveStream<T>(
    key: ValueKey(_report),
    open: () => _reports.watch(load),
    builder: (context, snap) => ListView(
      padding: AppSpacing.screen,
      children: snap.hasError
          ? [ErrorBanner('Could not build report: ${snap.error}')]
          : !snap.hasData
          ? const [
              Padding(
                padding: EdgeInsets.all(AppSpacing.xl),
                child: Center(child: CircularProgressIndicator()),
              ),
            ]
          : build(snap.data as T),
    ),
  );

  Widget _decision(String text) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: Text(text, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textMuted)),
  );

  Widget _noRecipes(String message) => EmptyStateCard(
    icon: Icons.restaurant_menu_outlined,
    message: message,
    actionLabel: 'Add Recipe',
    onAction: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RecipeEditorScreen())),
  );

  static const _emerald = (AppColors.primary, AppColors.primarySoft);
  static const _crimson = (AppColors.danger, AppColors.dangerSoft);
  static StatusPill _pill(String text, (Color, Color) c) => StatusPill(text, color: c.$1, background: c.$2);

  List<Widget> _gap(Iterable<Widget> cards) => [
    for (final c in cards)
      Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: c,
      ),
  ];

  List<Widget> _profit(List<ItemProfitRow> rows) => [
    _decision('Decision: promote, reprice or review each item. Based on current plate cost and all delivered orders.'),
    if (rows.isEmpty) _noRecipes('No recipes yet — add one to see what each plate earns you.'),
    ..._gap([
      for (final r in rows)
        _ReportCard(
          key: ValueKey(r.recipe.id),
          title: r.recipe.name,
          pill: switch (r.action) {
            ProfitAction.promote => _pill('Promote', _emerald),
            ProfitAction.reprice => _pill('Reprice', _crimson),
            ProfitAction.review => const StatusPill.warning('Review'),
          },
          rows: [
            [
              ('Plate Cost', r.plateCostPkr == null ? '—' : pkrText(r.plateCostPkr!), null),
              ('Price', pkrText(r.sellingPricePkr), null),
              (
                'Profit / Plate',
                r.unitMarginPkr == null ? '—' : pkrText(r.unitMarginPkr!),
                (r.unitMarginPkr ?? 0) < 0 ? AppColors.danger : AppColors.primary,
              ),
            ],
            [
              ('Portions Sold', _qty(r.totalPortionsSold), null),
              (
                'Total Profit Earned',
                pkrText(r.totalContributionPkr),
                r.totalContributionPkr < 0 ? AppColors.danger : null,
              ),
              ('', '', null),
            ],
          ],
          footnote: r.error,
        ),
    ]),
  ];

  List<Widget> _foodCost(List<FoodCostRow> rows) {
    final leaking = rows.where((r) => r.isLeaking).length;
    return [
      _decision(
        'Decision: plug margin leakage. Food cost = ingredient & pack cost ÷ selling price. Target: 35% or less.',
      ),
      if (leaking > 0) ...[
        ErrorBanner('$leaking item${leaking == 1 ? '' : 's'} above the 35% target — reprice or trim portions.'),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (rows.isEmpty) _noRecipes('No recipes yet — add one to check its food-cost %.'),
      ..._gap([
        for (final r in rows)
          _ReportCard(
            key: ValueKey(r.recipe.id),
            title: r.recipe.name,
            pill: r.error != null
                ? const StatusPill.warning('Check recipe')
                : r.isLeaking
                ? _pill('Leaking', _crimson)
                : _pill('On target', _emerald),
            rows: [
              [
                (
                  'Food Cost',
                  r.error != null ? '—' : _pct(r.foodCostPct),
                  r.error != null ? null : (r.isLeaking ? AppColors.danger : AppColors.primary),
                ),
                ('Ingredient & Pack', pkrText(r.primeCostPerPortion), null),
                ('Price', pkrText(r.sellingPricePkr), null),
              ],
              [
                ('vs 35% Target', r.error != null ? '—' : '${_pct(r.varianceFromTargetPct, signed: true)} pts', null),
                ('', '', null),
                ('', '', null),
              ],
            ],
            footnote: r.error,
          ),
      ]),
    ];
  }

  List<Widget> _variance(List<StockVarianceRow> rows) {
    final total = rows.fold(0.0, (s, r) => s + r.varianceCostPkr);
    return [
      _decision('Decision: control theft, over-portioning and recording errors. Count shelves weekly.'),
      if (rows.isNotEmpty) ...[
        _ReportCard(
          title: 'Net variance (last ${rows.length} counts)',
          rows: [
            [('Cost Impact', pkrText(total, signed: true), total < 0 ? AppColors.danger : AppColors.primary)],
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (rows.isEmpty)
        EmptyStateCard(
          icon: Icons.fact_check_outlined,
          message: 'No stock counts yet — tap "Log Physical Count" to check shelf accuracy.',
          actionLabel: 'Log Physical Count',
          onAction: _logCount,
        ),
      ..._gap([
        for (final r in rows)
          _ReportCard(
            key: ValueKey(r.count.id),
            title: r.itemName,
            subtitle: [_d(r.count.countedAt), ?r.count.notes].join(' · '),
            pill: r.varianceQty.abs() < 1e-9
                ? _pill('Matched', _emerald)
                : r.varianceQty < 0
                ? _pill('Short', _crimson)
                : const StatusPill.warning('Over'),
            rows: [
              [
                ('System', '${_qty(r.systemQty)} ${r.stockUnit}', null),
                ('Counted', '${_qty(r.physicalQty)} ${r.stockUnit}', null),
                (
                  'Variance',
                  '${r.varianceQty > 0 ? '+' : ''}${_qty(r.varianceQty)} (${_pct(r.variancePct, signed: true)})',
                  r.varianceQty < 0 ? AppColors.danger : null,
                ),
              ],
              [
                (
                  'Cost Impact',
                  pkrText(r.varianceCostPkr, signed: true),
                  r.varianceCostPkr < 0 ? AppColors.danger : null,
                ),
                ('', '', null),
                ('', '', null),
              ],
            ],
          ),
      ]),
    ];
  }

  List<Widget> _cash(WeeklyCashFlowReport r) {
    final ready = r.cashAfterSuppliersPkr;
    return [
      _decision('Decision: can you pay suppliers this Friday? Weeks run Monday to Sunday.'),
      _ReportCard(
        title: 'Supplier payout readiness',
        pill: ready >= 0 ? _pill('Ready', _emerald) : _pill('Short', _crimson),
        rows: [
          [
            ('Cash in Hand', pkrText(r.cashInHandPkr), null),
            ('Owed to Suppliers*', pkrText(r.supplierPayablePkr), AppColors.danger),
            ('After Paying', pkrText(ready), ready < 0 ? AppColors.danger : AppColors.primary),
          ],
          [
            ('Advances Held', pkrText(r.advancesHeldPkr), AppColors.warning),
            ('To Collect', pkrText(r.receivablePkr), null),
            ('', '', null),
          ],
        ],
        footnote: '*Estimate: stock purchases minus supplier payments logged in Money. Advances held are owed as food on undelivered orders.',
      ),
      const SizedBox(height: AppSpacing.sm),
      if (r.weeks.every((w) => w.inflowsPkr == 0 && w.outflowsPkr == 0))
        EmptyStateCard(
          icon: Icons.calendar_view_week,
          message:
              'No money logged in the last ${r.weeks.length} weeks — log receipts and supplier payments to see weekly cash flow.',
          actionLabel: 'Log Money',
          onAction: () => AddTransactionSheet.show(context, db: _db),
        )
      else
        ..._gap([
          for (final w in r.weeks.reversed)
            _ReportCard(
              key: ValueKey(w.weekStart),
              title: 'Week of ${_d(w.weekStart)}',
              rows: [
                [
                  ('In', pkrText(w.inflowsPkr), AppColors.primary),
                  ('Out', pkrText(w.outflowsPkr), AppColors.danger),
                  (
                    'Net',
                    pkrText(w.netCashFlowPkr, signed: true),
                    w.netCashFlowPkr < 0 ? AppColors.danger : AppColors.primary,
                  ),
                ],
              ],
            ),
        ]),
    ];
  }

  List<Widget> _campaigns(List<CampaignComparisonRow> rows) => [
    _decision(
      'Decision: repeat or cut promotional spend. Compares delivered sales of promoted items in equal windows.',
    ),
    if (rows.isEmpty)
      EmptyStateCard(
        icon: Icons.campaign_outlined,
        message: 'No campaigns yet — add one to compare sales before, during and after a promo.',
        actionLabel: 'New Campaign',
        onAction: () => AddCampaignSheet.show(context, db: _db),
      ),
    ..._gap([
      for (final r in rows)
        _ReportCard(
          key: ValueKey(r.campaign.id),
          title: r.campaign.name,
          subtitle:
              '${r.campaign.channel} · ${_d(r.campaign.startDate)}–${_d(r.campaign.endDate)} · spend ${pkrText(r.campaign.spendPkr)}',
          pill: r.campaign.spendPkr <= 0
              ? const StatusPill.neutral('Free promo')
              : r.roasEstimate >= 1
              ? _pill('Paid off', _emerald)
              : _pill('Not yet paid off', _crimson),
          extra: r.campaign.spendPkr <= 0
              ? null
              : LabeledValue(
                  'Sales per PKR Spent',
                  'PKR ${r.roasEstimate.toStringAsFixed(2)}',
                  caption: 'Return on Ad Spend',
                  color: r.roasEstimate >= 1 ? AppColors.primary : AppColors.danger,
                ),
          rows: [
            [
              ('Before', pkrText(r.before.salesPkr), null),
              ('During', pkrText(r.during.salesPkr), AppColors.primary),
              ('After', pkrText(r.after.salesPkr), null),
            ],
            [
              ('', '${_qty(r.before.portions)} portions', null),
              ('', '${_qty(r.during.portions)} portions', null),
              ('', '${_qty(r.after.portions)} portions', null),
            ],
          ],
          footnote: [
            if (r.recipeNames.isEmpty) 'No promoted items tagged.' else 'Items: ${r.recipeNames.join(', ')}',
            if (!r.afterWindowComplete) '"After" window still in progress.',
          ].join(' '),
        ),
    ]),
    const SizedBox(height: AppSpacing.sm),
    _decision('Sales association only — seasonal or pricing factors may also affect results.'),
  ];
}

typedef _Cell = (String label, String value, Color? color);

class _ReportCard extends StatelessWidget {
  const _ReportCard({
    super.key,
    required this.title,
    required this.rows,
    this.subtitle,
    this.pill,
    this.footnote,
    this.extra,
  });
  final Widget? extra;
  final String title;
  final String? subtitle;
  final Widget? pill;
  final List<List<_Cell>> rows;
  final String? footnote;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(title, style: t.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                if (pill != null) ...[const SizedBox(width: AppSpacing.sm), pill!],
              ],
            ),
            if (subtitle != null && subtitle!.isNotEmpty)
              Text(subtitle!, style: t.bodySmall?.copyWith(color: AppColors.textMuted)),
            for (final row in rows) ...[
              const SizedBox(height: AppSpacing.sm),
              Row(
                spacing: AppSpacing.sm,
                children: [
                  for (final (label, value, color) in row)
                    Expanded(
                      child: label.isEmpty && value.isEmpty
                          ? const SizedBox.shrink()
                          : label.isEmpty
                          ? Text(value, style: t.bodySmall?.copyWith(color: AppColors.textMuted))
                          : LabeledValue(label, value, color: color),
                    ),
                ],
              ),
            ],
            if (extra != null) ...[const SizedBox(height: AppSpacing.sm), extra!],
            if (footnote != null && footnote!.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(footnote!, style: t.bodySmall?.copyWith(color: AppColors.textMuted)),
            ],
          ],
        ),
      ),
    );
  }
}

class _PhysicalCountSheet extends StatefulWidget {
  const _PhysicalCountSheet({required this.db, required this.items});
  final AppDatabase db;
  final List<Item> items;

  @override
  State<_PhysicalCountSheet> createState() => _PhysicalCountSheetState();
}

class _PhysicalCountSheetState extends State<_PhysicalCountSheet> {
  final _qtyCtrl = TextEditingController();
  final _notes = TextEditingController();
  Item? _item;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final item = _item;
    final qty = double.tryParse(_qtyCtrl.text.trim().replaceAll(',', ''));
    if (item == null) return setState(() => _error = 'Pick the item you counted.');
    if (qty == null || qty < 0) return setState(() => _error = 'Enter what is on the shelf (0 if empty).');
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.db.recordPhysicalStockCount(itemId: item.id, physicalQtyInStockUnit: qty, notes: _notes.text);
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
    final item = _item;
    final qty = double.tryParse(_qtyCtrl.text.trim().replaceAll(',', ''));
    final variance = item == null || qty == null ? null : qty - item.currentStockQty;
    return ListView(
      shrinkWrap: true,
      padding: AppSpacing.sheet,
      children: [
        Text('Log Physical Count', style: t.titleLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Stock is set to what you count. The difference is saved as a variance.',
          style: t.bodySmall?.copyWith(color: AppColors.textMuted),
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
          onSelected: (i) => setState(() => _item = i),
        ),
        if (item != null) ...[
          gap,
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(AppSpacing.inputRadius),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('System Stock', style: t.labelMedium?.copyWith(color: AppColors.textMuted)),
                      Text('${_qty(item.currentStockQty)} ${item.stockUnit}', style: t.headlineSmall),
                    ],
                  ),
                ),
                LabeledValue(
                  'Variance',
                  variance == null ? '—' : '${variance > 0 ? '+' : ''}${_qty(variance)} ${item.stockUnit}',
                  alignEnd: true,
                  color: variance == null ? null : (variance < 0 ? AppColors.danger : AppColors.primary),
                ),
              ],
            ),
          ),
          gap,
          TextField(
            controller: _qtyCtrl,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
            textInputAction: TextInputAction.next,
            onChanged: (_) => setState(() {}),
            style: t.headlineSmall,
            decoration: InputDecoration(labelText: 'Counted on shelf', suffixText: item.stockUnit),
          ),
        ],
        gap,
        TextField(
          controller: _notes,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(labelText: 'Note (optional)', hintText: 'e.g. Freezer 2, Friday close'),
        ),
        gap,
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.fact_check_outlined),
          label: const Text('Save Count'),
        ),
      ],
    );
  }
}
