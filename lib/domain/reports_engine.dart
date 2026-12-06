import 'package:drift/drift.dart';

import '../data/database/app_database.dart';
import 'costing_engine.dart';

typedef BestSeller = ({int recipeId, String name, double portions, double revenuePkr});

class DashboardSummary {
  const DashboardSummary({
    required this.deliveredSalesPkr,
    required this.deliveredCogsPkr,
    required this.totalExpensesPkr,
    required this.cashMovementPkr,
    required this.lowStockItems,
    required this.bestSellers,
  });

  final double deliveredSalesPkr;
  final double deliveredCogsPkr;
  final double totalExpensesPkr;
  final double cashMovementPkr;
  final List<Item> lowStockItems;
  final List<BestSeller> bestSellers;
  double get estimatedMarginPkr => deliveredSalesPkr - deliveredCogsPkr - totalExpensesPkr;
}

enum ProfitAction { promote, reprice, review }

typedef ItemProfitRow = ({
  Recipe recipe,
  double? plateCostPkr,
  double sellingPricePkr,
  double? unitMarginPkr,
  double totalPortionsSold,
  double totalContributionPkr,
  ProfitAction action,
  String? error,
});

typedef FoodCostRow = ({
  Recipe recipe,
  double primeCostPerPortion,
  double sellingPricePkr,
  double foodCostPct,
  double varianceFromTargetPct,
  bool isLeaking,
  String? error,
});

typedef StockVarianceRow = ({
  StockCount count,
  String itemName,
  String stockUnit,
  double systemQty,
  double physicalQty,
  double varianceQty,
  double variancePct,
  double varianceCostPkr,
});

typedef CashWeek = ({DateTime weekStart, double inflowsPkr, double outflowsPkr, double netCashFlowPkr});

class WeeklyCashFlowReport {
  const WeeklyCashFlowReport({
    required this.weeks,
    required this.cashInHandPkr,
    required this.supplierPayablePkr,
    required this.advancesHeldPkr,
    required this.receivablePkr,
  });

  final List<CashWeek> weeks;
  final double cashInHandPkr;
  final double supplierPayablePkr;
  final double advancesHeldPkr;
  final double receivablePkr;
  double get cashAfterSuppliersPkr => cashInHandPkr - supplierPayablePkr;
}

typedef SalesWindow = ({DateTime start, DateTime end, double salesPkr, double portions});

typedef CampaignComparisonRow = ({
  Campaign campaign,
  List<String> recipeNames,
  SalesWindow before,
  SalesWindow during,
  SalesWindow after,
  double roasEstimate,
  bool afterWindowComplete,
});

class ReportsEngine {
  const ReportsEngine(this.db);
  final AppDatabase db;

  List<TableInfo> get _tables => [
    db.items,
    db.unitConversions,
    db.recipes,
    db.recipeLines,
    db.businessSettings,
    db.orders,
    db.orderLines,
    db.transactions,
    db.campaigns,
    db.campaignRecipes,
    db.stockCounts,
    db.purchaseLots,
    db.openingBalances,
  ];

  Stream<T> watch<T>(Future<T> Function() load) => db.watchWhen(load, _tables);

  static bool _within(DateTime d, DateTime start, DateTime end) => !d.isBefore(start) && !d.isAfter(end);

  Future<List<(Order, List<OrderLine>)>> _delivered() async {
    final os = await (db.select(db.orders)..where((o) => o.status.equalsValue(OrderStatus.delivered))).get();
    final ls = await db.select(db.orderLines).get();
    return [
      for (final o in os)
        if (o.deliveredAt != null)
          (
            o,
            [
              for (final l in ls)
                if (l.orderId == o.id) l,
            ],
          ),
    ];
  }

  Future<DashboardSummary> getDashboardSummary({required DateTime start, required DateTime end}) =>
      db.transaction(() async {
        final delivered = [
          for (final d in await _delivered())
            if (_within(d.$1.deliveredAt!, start, end)) d,
        ];
        final txs = [
          for (final t in await db.select(db.transactions).get())
            if (_within(t.occurredAt, start, end)) t,
        ];
        double sumTx(bool Function(LedgerTransaction) f) => txs.where(f).fold(0.0, (s, t) => s + t.amountPkr);
        final names = {for (final r in await db.select(db.recipes).get()) r.id: r.name};
        final byRecipe = <int, (double, double)>{};
        for (final (_, lines) in delivered) {
          for (final l in lines) {
            final (q, rev) = byRecipe[l.recipeId] ?? (0.0, 0.0);
            byRecipe[l.recipeId] = (q + l.qtyPortions, rev + l.qtyPortions * l.unitPricePkr);
          }
        }
        final best =
            [
              for (final MapEntry(key: id, value: (q, rev)) in byRecipe.entries)
                (recipeId: id, name: names[id] ?? 'Recipe #$id', portions: q, revenuePkr: rev),
            ]..sort(
              (a, b) =>
                  b.portions != a.portions ? b.portions.compareTo(a.portions) : b.revenuePkr.compareTo(a.revenuePkr),
            );
        final low =
            await (db.select(db.items)
                  ..where((i) => i.currentStockQty.isSmallerOrEqual(i.lowStockThreshold))
                  ..orderBy([(i) => OrderingTerm.asc(i.name)]))
                .get();

        return DashboardSummary(
          deliveredSalesPkr: delivered.fold(0.0, (s, d) => s + d.$1.totalAmountPkr),
          deliveredCogsPkr: delivered.fold(
            0.0,
            (s, d) => s + d.$2.fold(0.0, (x, l) => x + l.qtyPortions * l.unitCostSnapshotPkr),
          ),
          totalExpensesPkr: sumTx(
            (t) =>
                t.direction == TxDirection.outflow &&
                (t.category == TxCategory.operatingExpense || t.category == TxCategory.marketingExpense),
          ),
          cashMovementPkr:
              sumTx((t) => t.direction == TxDirection.inflow) - sumTx((t) => t.direction == TxDirection.outflow),
          lowStockItems: low,
          bestSellers: best.take(3).toList(),
        );
      });

  Future<List<ItemProfitRow>> getItemProfitabilityReport({double targetFoodCostPct = 35.0}) => db.transaction(() async {
    final snap = await db.loadCostingSnapshot();
    final sold = <int, (double, double)>{};
    for (final (_, lines) in await _delivered()) {
      for (final l in lines) {
        final (q, c) = sold[l.recipeId] ?? (0.0, 0.0);
        sold[l.recipeId] = (q + l.qtyPortions, c + l.qtyPortions * (l.unitPricePkr - l.unitCostSnapshotPkr));
      }
    }
    final costs = <int, PlateCostBreakdown?>{};
    final errors = <int, String>{};
    for (final r in snap.recipes) {
      try {
        costs[r.id] = snap.cost(r);
      } catch (e) {
        costs[r.id] = null;
        errors[r.id] = '$e';
      }
    }
    final priced = [
      for (final r in snap.recipes)
        if (costs[r.id] != null && r.sellingPricePkr > 0) r,
    ];
    final avgPortions = snap.recipes.isEmpty
        ? 0.0
        : snap.recipes.fold(0.0, (s, r) => s + (sold[r.id]?.$1 ?? 0)) / snap.recipes.length;
    final avgMarginPct = priced.isEmpty
        ? 0.0
        : priced.fold(0.0, (s, r) => s + costs[r.id]!.contributionMarginPkr / r.sellingPricePkr) / priced.length;

    return [
      for (final r in snap.recipes)
        () {
          final b = costs[r.id];
          final (portions, contribution) = sold[r.id] ?? (0.0, 0.0);
          final ProfitAction action;
          if (b == null || r.sellingPricePkr <= 0) {
            action = ProfitAction.review;
          } else {
            final marginPct = b.contributionMarginPkr / r.sellingPricePkr;
            final popular = portions > 0 && portions >= avgPortions;
            final strongMargin = b.contributionMarginPkr > 0 && marginPct >= avgMarginPct;
            if (b.contributionMarginPkr <= 0 || b.foodCostPct > targetFoodCostPct || (popular && !strongMargin)) {
              action = ProfitAction.reprice;
            } else if (strongMargin) {
              action = ProfitAction.promote;
            } else {
              action = ProfitAction.review;
            }
          }
          return (
            recipe: r,
            plateCostPkr: b?.totalPlateCost,
            sellingPricePkr: r.sellingPricePkr,
            unitMarginPkr: b?.contributionMarginPkr,
            totalPortionsSold: portions,
            totalContributionPkr: contribution,
            action: action,
            error: errors[r.id],
          );
        }(),
    ]..sort((a, b) => b.totalContributionPkr.compareTo(a.totalContributionPkr));
  });

  static double _finite(double v) => v.isFinite ? v : 0.0;

  Future<List<FoodCostRow>> getFoodCostPctReport({double targetPct = 35.0}) async {
    final snap = await db.loadCostingSnapshot();
    final rows = <FoodCostRow>[];
    for (final r in snap.recipes) {
      final priced = r.sellingPricePkr > 0;
      try {
        final b = snap.cost(r);
        final pct = priced ? _finite(b.foodCostPct) : 0.0;
        rows.add((
          recipe: r,
          primeCostPerPortion: _finite(b.primeCostPerPortion),
          sellingPricePkr: r.sellingPricePkr,
          foodCostPct: pct,
          varianceFromTargetPct: priced ? pct - targetPct : 0.0,
          isLeaking: priced && pct > targetPct,
          error: priced ? null : 'No selling price set',
        ));
      } catch (e) {
        rows.add((
          recipe: r,
          primeCostPerPortion: 0.0,
          sellingPricePkr: r.sellingPricePkr,
          foodCostPct: 0.0,
          varianceFromTargetPct: 0.0,
          isLeaking: false,
          error: '$e',
        ));
      }
    }
    return rows..sort((a, b) => b.foodCostPct.compareTo(a.foodCostPct));
  }

  Future<List<StockVarianceRow>> getStockVarianceReport({int limit = 50}) async {
    final rows =
        await (db.select(db.stockCounts).join([innerJoin(db.items, db.items.id.equalsExp(db.stockCounts.itemId))])
              ..orderBy([OrderingTerm.desc(db.stockCounts.countedAt), OrderingTerm.desc(db.stockCounts.id)])
              ..limit(limit))
            .get();
    return [
      for (final row in rows)
        () {
          final c = row.readTable(db.stockCounts);
          final i = row.readTable(db.items);
          return (
            count: c,
            itemName: i.name,
            stockUnit: i.stockUnit,
            systemQty: c.systemQtyInStockUnit,
            physicalQty: c.physicalQtyInStockUnit,
            varianceQty: c.varianceQty,
            variancePct: c.systemQtyInStockUnit.abs() < 1e-9
                ? (c.physicalQtyInStockUnit.abs() < 1e-9 ? 0.0 : 100.0)
                : _finite(c.varianceQty / c.systemQtyInStockUnit.abs() * 100),
            varianceCostPkr: c.varianceCostPkr,
          );
        }(),
    ];
  }

  Future<WeeklyCashFlowReport> getWeeklyCashFlowReport({int weeks = 4, DateTime? now}) => db.transaction(() async {
    final today = DateTime((now ?? DateTime.now()).year, (now ?? DateTime.now()).month, (now ?? DateTime.now()).day);
    final thisWeek = today.subtract(Duration(days: today.weekday - DateTime.monday));
    final txs = await db.select(db.transactions).get();
    final list = <CashWeek>[];
    for (var i = weeks - 1; i >= 0; i--) {
      final start = DateTime(thisWeek.year, thisWeek.month, thisWeek.day - 7 * i);
      final end = DateTime(start.year, start.month, start.day + 7);
      final inWeek = txs.where((t) => !t.occurredAt.isBefore(start) && t.occurredAt.isBefore(end));
      final inflow = inWeek.where((t) => t.direction == TxDirection.inflow).fold(0.0, (s, t) => s + t.amountPkr);
      final outflow = inWeek.where((t) => t.direction == TxDirection.outflow).fold(0.0, (s, t) => s + t.amountPkr);
      list.add((weekStart: start, inflowsPkr: inflow, outflowsPkr: outflow, netCashFlowPkr: inflow - outflow));
    }
    final purchased = (await db.select(db.purchaseLots).get()).fold(0.0, (s, l) => s + l.totalCostPkr);
    final paidSuppliers = txs
        .where((t) => t.category == TxCategory.supplierPayment)
        .fold(0.0, (s, t) => s + t.amountPkr);
    final orders = await (db.select(db.orders)..where((o) => o.status.equalsValue(OrderStatus.cancelled).not())).get();
    return WeeklyCashFlowReport(
      weeks: list,
      cashInHandPkr: (await db.getCashAndMarginSummary()).cashInHandPkr,
      supplierPayablePkr: (purchased - paidSuppliers).clamp(0.0, double.infinity).toDouble(),
      advancesHeldPkr: orders.where((o) => o.status.isActive).fold(0.0, (s, o) => s + o.advancePaidPkr),
      receivablePkr: orders.fold(0.0, (s, o) => s + (o.totalAmountPkr - o.advancePaidPkr)),
    );
  });

  Future<List<CampaignComparisonRow>> getCampaignComparisonReport({DateTime? now}) => db.transaction(() async {
    final campaigns = await (db.select(db.campaigns)..orderBy([(c) => OrderingTerm.desc(c.startDate)])).get();
    final links = await db.select(db.campaignRecipes).get();
    final names = {for (final r in await db.select(db.recipes).get()) r.id: r.name};
    final delivered = await _delivered();
    final at = now ?? DateTime.now();

    SalesWindow window(Set<int> ids, DateTime start, DateTime end, {bool startOpen = false, bool endOpen = false}) {
      var sales = 0.0;
      var portions = 0.0;
      for (final (o, lines) in delivered) {
        final d = o.deliveredAt!;
        final afterStart = startOpen ? d.isAfter(start) : !d.isBefore(start);
        final beforeEnd = endOpen ? d.isBefore(end) : !d.isAfter(end);
        if (!afterStart || !beforeEnd) continue;
        for (final l in lines) {
          if (!ids.contains(l.recipeId)) continue;
          sales += l.qtyPortions * l.unitPricePkr;
          portions += l.qtyPortions;
        }
      }
      return (start: start, end: end, salesPkr: sales, portions: portions);
    }

    return [
      for (final c in campaigns)
        () {
          final ids = {
            for (final l in links)
              if (l.campaignId == c.id) l.recipeId,
          };
          final span = c.endDate.difference(c.startDate);
          final during = window(ids, c.startDate, c.endDate);
          final afterEnd = c.endDate.add(span);
          return (
            campaign: c,
            recipeNames: [for (final id in ids) names[id] ?? 'Recipe #$id'],
            before: window(ids, c.startDate.subtract(span), c.startDate, endOpen: true),
            during: during,
            after: window(ids, c.endDate, afterEnd, startOpen: true),
            roasEstimate: c.spendPkr > 0 ? _finite(during.salesPkr / c.spendPkr) : 0.0,
            afterWindowComplete: at.isAfter(afterEnd),
          );
        }(),
    ];
  });
}
