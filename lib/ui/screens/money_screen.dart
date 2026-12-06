import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import '../widgets/add_campaign_sheet.dart';
import '../widgets/add_transaction_sheet.dart';
import '../widgets/status_widgets.dart';

String _pkr(double v) => '${v < 0 ? '−' : ''}PKR ${v.abs().toStringAsFixed(v == v.roundToDouble() ? 0 : 2)}';

enum _Tab { ledger, promos }

enum _TxFilter {
  all('All'),
  inflows('Inflows'),
  supplier('Supplier'),
  operating('Operating'),
  marketing('Marketing');

  const _TxFilter(this.label);
  final String label;

  bool matches(LedgerTransaction t) => switch (this) {
    all => true,
    inflows => t.direction == TxDirection.inflow,
    supplier => t.category == TxCategory.supplierPayment,
    operating => t.category == TxCategory.operatingExpense,
    marketing => t.category == TxCategory.marketingExpense,
  };
}

class MoneyScreen extends ConsumerStatefulWidget {
  const MoneyScreen({super.key});

  @override
  ConsumerState<MoneyScreen> createState() => _MoneyScreenState();
}

class _MoneyScreenState extends ConsumerState<MoneyScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<BusinessSetting> _settings = (_db.select(
    _db.businessSettings,
  )..where((s) => s.id.equals(1))).watchSingle();
  Stream<List<LedgerTransaction>> _txs() => (_db.select(
    _db.transactions,
  )..orderBy([(t) => OrderingTerm.desc(t.occurredAt), (t) => OrderingTerm.desc(t.id)])).watch();
  _Tab _tab = _Tab.ledger;
  _TxFilter _filter = _TxFilter.all;

  void _setTier(PlanTier t) => _db.updateBusinessSettings(BusinessSettingsCompanion(planTier: Value(t)));

  void _snack(String msg) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        showCloseIcon: true,
        margin: EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.screen.bottom),
        content: Text(msg),
      ),
    );

  Future<void> _add() async {
    final ok = _tab == _Tab.ledger
        ? await AddTransactionSheet.show(context, db: _db)
        : await AddCampaignSheet.show(context, db: _db);
    if (ok == true && mounted) _snack(_tab == _Tab.ledger ? 'Saved to the cash ledger.' : 'Campaign saved.');
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<BusinessSetting>(
    stream: _settings,
    builder: (context, snap) {
      final tier = snap.data?.planTier ?? PlanTier.standard;
      final standard = tier == PlanTier.standard;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Money'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: ActionChip(
                avatar: Icon(standard ? Icons.workspace_premium : Icons.lock_outline, size: 18),
                label: Text(standard ? 'Standard (PKR 1,499)' : 'Basic (PKR 999)'),
                onPressed: () => _setTier(standard ? PlanTier.basic : PlanTier.standard),
              ),
            ),
          ],
        ),
        floatingActionButton: standard
            ? FloatingActionButton.extended(
                heroTag: null,
                onPressed: _add,
                icon: Icon(_tab == _Tab.ledger ? Icons.add_card : Icons.campaign_outlined),
                label: Text(_tab == _Tab.ledger ? 'Log Money' : 'New Campaign'),
              )
            : null,
        body: !snap.hasData
            ? const Center(child: CircularProgressIndicator())
            : !standard
            ? _UpgradeBanner(onUpgrade: () => _setTier(PlanTier.standard))
            : _tab == _Tab.ledger
            ? _ledger()
            : _promos(),
      );
    },
  );

  Widget _header() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      LiveStream<CashAndMarginSummary>(
        open: _db.watchCashAndMarginSummary,
        builder: (_, s) =>
            s.hasError ? ErrorBanner('Could not load totals: ${s.error}') : _CashMarginCard(summary: s.data),
      ),
      const SizedBox(height: AppSpacing.sm),
      SegmentedButton<_Tab>(
        showSelectedIcon: false,
        segments: const [
          ButtonSegment(
            value: _Tab.ledger,
            icon: Icon(Icons.account_balance_wallet_outlined),
            label: Text('Cash Ledger'),
          ),
          ButtonSegment(value: _Tab.promos, icon: Icon(Icons.campaign_outlined), label: Text('Promotions')),
        ],
        selected: {_tab},
        onSelectionChanged: (s) => setState(() => _tab = s.first),
      ),
    ],
  );

  Widget _list({
    required List<Widget> top,
    required int count,
    required IndexedWidgetBuilder item,
    required Widget empty,
  }) => ListView.separated(
    padding: AppSpacing.screen,
    itemCount: top.length + (count == 0 ? 1 : count),
    separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
    itemBuilder: (context, n) {
      if (n < top.length) return top[n];
      if (count == 0) return empty;
      return item(context, n - top.length);
    },
  );

  Widget _ledger() => LiveStream<List<LedgerTransaction>>(
    key: const ValueKey(_Tab.ledger),
    open: _txs,
    builder: (context, snap) {
      final shown = [
        for (final t in snap.data ?? const <LedgerTransaction>[])
          if (_filter.matches(t)) t,
      ];
      return _list(
        top: [
          _header(),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: AppSpacing.sm,
              children: [
                for (final f in _TxFilter.values)
                  ChoiceChip(
                    label: Text(f.label),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
              ],
            ),
          ),
        ],
        count: shown.length,
        empty: !snap.hasData
            ? const Center(child: CircularProgressIndicator())
            : snap.data!.isEmpty
            ? EmptyStateCard(
                icon: Icons.add_card,
                message: 'No money logged yet — record a cash receipt or expense to track your cash in hand.',
                actionLabel: 'Log Money',
                onAction: _add,
              )
            : EmptyStateCard(
                icon: Icons.filter_alt_off_outlined,
                message: 'Nothing under "${_filter.label}" yet.',
                actionLabel: 'Show All',
                onAction: () => setState(() => _filter = _TxFilter.all),
              ),
        item: (_, n) => _TxCard(key: ValueKey(shown[n].id), tx: shown[n]),
      );
    },
  );

  Widget _promos() => LiveStream<List<CampaignView>>(
    key: const ValueKey(_Tab.promos),
    open: _db.watchCampaigns,
    builder: (context, snap) {
      final list = snap.data ?? const <CampaignView>[];
      return _list(
        top: [_header()],
        count: list.length,
        empty: !snap.hasData
            ? const Center(child: CircularProgressIndicator())
            : EmptyStateCard(
                icon: Icons.campaign_outlined,
                message: 'No campaigns yet — track a promo to see if it brings in more sales.',
                actionLabel: 'New Campaign',
                onAction: _add,
              ),
        item: (_, n) => _CampaignCard(key: ValueKey(list[n].campaign.id), view: list[n]),
      );
    },
  );
}

class _CashMarginCard extends StatefulWidget {
  const _CashMarginCard({required this.summary});
  final CashAndMarginSummary? summary;

  @override
  State<_CashMarginCard> createState() => _CashMarginCardState();
}

class _CashMarginCardState extends State<_CashMarginCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final s = widget.summary;
    Widget big(String label, Widget badge, double? v, {bool end = false, Color? color}) => Expanded(
      child: Column(
        crossAxisAlignment: end ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: t.labelMedium?.copyWith(color: AppColors.textMuted),
            maxLines: 2,
            textAlign: end ? TextAlign.end : TextAlign.start,
          ),
          const SizedBox(height: AppSpacing.xs),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              v == null ? '—' : _pkr(v),
              style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: color),
              maxLines: 1,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          badge,
        ],
      ),
    );
    final cash = s?.cashInHandPkr;
    final margin = s?.estimatedMarginPkr;
    const emerald = (AppColors.primary, AppColors.primarySoft);
    const amber = (AppColors.warning, AppColors.warningSoft);
    const crimson = (AppColors.danger, AppColors.dangerSoft);
    Widget pill(String text, (Color, Color) c) => StatusPill(text, color: c.$1, background: c.$2);
    final cashBadge = cash == null
        ? const SizedBox.shrink()
        : cash > 0
        ? pill('Cash view', emerald)
        : cash < 0
        ? pill('Short of cash', crimson)
        : pill('No cash logged', amber);
    final profitBadge = margin == null
        ? const SizedBox.shrink()
        : s!.deliveredSalesPkr == 0 && margin == 0
        ? pill('No deliveries yet', amber)
        : margin > 0
        ? pill('Profit', emerald)
        : margin < 0
        ? pill('Loss', crimson)
        : pill('Break-even', amber);
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.md,
              children: [
                big('Cash in Hand', cashBadge, cash, color: (cash ?? 0) < 0 ? AppColors.danger : null),
                big(
                  'Profit on Delivered Orders',
                  profitBadge,
                  margin,
                  end: true,
                  color: margin == null ? null : (margin < 0 ? AppColors.danger : AppColors.primary),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Cash includes advances & unpaid bills; Profit reflects delivered orders only.',
                    style: t.bodySmall?.copyWith(color: AppColors.textMuted),
                  ),
                ),
                IconButton(
                  tooltip: _open ? 'Hide breakdown' : 'Show breakdown',
                  onPressed: s == null ? null : () => setState(() => _open = !_open),
                  icon: Icon(_open ? Icons.expand_less : Icons.expand_more),
                ),
              ],
            ),
            if (s != null && _open) ...[
              const Divider(height: AppSpacing.md),
              Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(child: LabeledValue('Opening', _pkr(s.openingCashPkr))),
                  Expanded(child: LabeledValue('In', _pkr(s.totalInflowsPkr), color: AppColors.primary)),
                  Expanded(child: LabeledValue('Out', _pkr(s.totalOutflowsPkr), color: AppColors.danger)),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                spacing: AppSpacing.sm,
                children: [
                  Expanded(child: LabeledValue('Delivered Sales', _pkr(s.deliveredSalesPkr))),
                  Expanded(child: LabeledValue('Ingredient & Pack Cost', _pkr(s.deliveredCogsPkr))),
                  Expanded(child: LabeledValue('Expenses', _pkr(s.periodExpensesPkr))),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _UpgradeBanner extends StatelessWidget {
  const _UpgradeBanner({required this.onUpgrade});
  final VoidCallback onUpgrade;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return ListView(
      padding: AppSpacing.screen,
      children: [
        Card(
          color: AppColors.infoSoft,
          child: Padding(
            padding: AppSpacing.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.lock_outline, color: AppColors.info, size: 32),
                const SizedBox(height: AppSpacing.sm),
                Text('Money & Promotions are on Standard', style: t.titleMedium),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Basic (PKR 999) covers stock, recipes and orders. Standard (PKR 1,499) adds the cash ledger, '
                  'cash vs. margin view and campaign tracking.',
                  style: t.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.md),
                FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
                  onPressed: onUpgrade,
                  icon: const Icon(Icons.workspace_premium),
                  label: const Text('Switch to Standard (pilot)'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TxCard extends StatelessWidget {
  const _TxCard({super.key, required this.tx});
  final LedgerTransaction tx;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final inflow = tx.direction == TxDirection.inflow;
    final color = inflow ? AppColors.primary : AppColors.danger;
    final links = [
      if (tx.orderId != null) 'Order #${tx.orderId}',
      if (tx.campaignId != null) 'Campaign #${tx.campaignId}',
      if (tx.purchaseLotId != null) 'Lot #${tx.purchaseLotId}',
    ];
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(inflow ? Icons.south_west : Icons.north_east, color: color, size: 20),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(tx.category.label, style: t.titleSmall, overflow: TextOverflow.ellipsis),
                ),
                Text('${inflow ? '+' : '−'}${_pkr(tx.amountPkr)}', style: t.titleMedium?.copyWith(color: color)),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                StatusPill.neutral(tx.paymentMethod.label),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    [fmtDate(tx.occurredAt), ...links, if (tx.notes != null) tx.notes!].join(' · '),
                    style: t.bodySmall?.copyWith(color: AppColors.textMuted),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard({super.key, required this.view});
  final CampaignView view;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    final c = view.campaign;
    final now = DateTime.now();
    final live = !now.isBefore(c.startDate) && !now.isAfter(c.endDate);
    return Card(
      child: Padding(
        padding: AppSpacing.card,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(c.name, style: t.titleMedium, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: AppSpacing.sm),
                StatusPill(c.channel, color: AppColors.info, background: AppColors.infoSoft),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '${fmtDate(c.startDate)} – ${fmtDate(c.endDate)}',
                        style: t.bodySmall?.copyWith(color: AppColors.textMuted),
                      ),
                      if (live) const StatusPill.warning('Live'),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                LabeledValue('Spend', _pkr(c.spendPkr), alignEnd: true, color: AppColors.danger),
              ],
            ),
            if (view.recipeNames.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xs,
                children: [for (final r in view.recipeNames) StatusPill.neutral(r)],
              ),
            ],
            if (c.notes != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(c.notes!, style: t.bodySmall?.copyWith(color: AppColors.textMuted)),
            ],
          ],
        ),
      ),
    );
  }
}
