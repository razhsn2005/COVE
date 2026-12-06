import 'package:culinary/data/database/app_database.dart';
import 'package:culinary/domain/reports_engine.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late ReportsEngine reports;
  late int chicken, flour, puff, roti;

  Future<int> addItem(String name, String unit, double cost, double stock, {double low = 0}) =>
      db.addItemWithConversions(
        ItemsCompanion.insert(
          name: name,
          category: ItemCategory.ingredient,
          purchaseUnit: unit,
          stockUnit: unit,
          recipeUnit: unit,
          weightedAvgCost: Value(cost),
          currentStockQty: Value(stock),
          lowStockThreshold: Value(low),
        ),
        const [],
      );

  Future<void> deliveredOn(int recipeId, double portions, double price, DateTime when) async {
    final id = await db.createOrder(
      customerName: 'C',
      lines: [(recipeId: recipeId, qtyPortions: portions, unitPricePkr: price)],
    );
    await db.fulfilOrder(id);
    await (db.update(db.orders)..where((o) => o.id.equals(id))).write(OrdersCompanion(deliveredAt: Value(when)));
  }

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    reports = ReportsEngine(db);
    chicken = await addItem('Chicken', 'kg', 600, 10, low: 2);
    flour = await addItem('Flour', 'kg', 160, 100, low: 5);
    puff = await db.saveRecipe(
      RecipesCompanion.insert(
        name: 'Chicken Puff',
        standardBatchYield: 10,
        sellingPricePkr: const Value(100),
        overheadMode: const Value(OverheadMode.percent),
        overheadValue: const Value(0),
      ),
      [(itemId: chicken, qtyPerBatch: 1, recipeUnit: 'kg')],
    );
    roti = await db.saveRecipe(
      RecipesCompanion.insert(
        name: 'Roti',
        standardBatchYield: 10,
        sellingPricePkr: const Value(50),
        overheadMode: const Value(OverheadMode.percent),
        overheadValue: const Value(0),
      ),
      [(itemId: flour, qtyPerBatch: 1, recipeUnit: 'kg')],
    );
  });

  tearDown(() => db.close());

  test('physical count records variance, resets stock, logs adjustment', () async {
    final c = await db.recordPhysicalStockCount(itemId: chicken, physicalQtyInStockUnit: 9.0, notes: 'Shelf count');
    expect(c.systemQtyInStockUnit, 10.0);
    expect(c.varianceQty, -1.0);
    expect(c.varianceCostPkr, -600.0);
    final item = await (db.select(db.items)..where((i) => i.id.equals(chicken))).getSingle();
    expect(item.currentStockQty, 9.0);
    final move = await db.select(db.stockMovements).getSingle();
    expect(move.movementType, MovementType.varianceAdjustment);
    expect(move.qtyInStockUnit, -1.0);
    final raw = await db.customSelect('SELECT movement_type FROM stock_movements').getSingle();
    expect(raw.read<String>('movement_type'), 'VARIANCE_ADJUSTMENT');

    await db.recordPhysicalStockCount(itemId: chicken, physicalQtyInStockUnit: 9.0);
    expect(await db.select(db.stockMovements).get(), hasLength(1));

    final v = await reports.getStockVarianceReport();
    expect(v, hasLength(2));
    expect(v.last.itemName, 'Chicken');
    expect(v.last.variancePct, closeTo(-10.0, 1e-9));
  });

  test('food cost report flags recipes above 35% as leaking', () async {
    final rows = await reports.getFoodCostPctReport();
    final p = rows.singleWhere((r) => r.recipe.id == puff);
    final r = rows.singleWhere((r) => r.recipe.id == roti);
    expect(p.foodCostPct, closeTo(60.0, 1e-9));
    expect(p.varianceFromTargetPct, closeTo(25.0, 1e-9));
    expect(p.isLeaking, isTrue);
    expect(r.foodCostPct, closeTo(32.0, 1e-9));
    expect(r.isLeaking, isFalse);
    expect(rows.first.recipe.id, puff);
  });

  test('campaign comparison splits tagged sales into before / during / after', () async {
    final start = DateTime(2026, 1, 10);
    final end = DateTime(2026, 1, 20);
    await db.createCampaignWithSpend(
      name: 'Puff push',
      channel: 'WhatsApp',
      spendPkr: 500,
      startDate: start,
      endDate: end,
      recipeIds: [puff],
    );
    await deliveredOn(puff, 2, 100, DateTime(2026, 1, 5));
    await deliveredOn(puff, 3, 100, DateTime(2026, 1, 12));
    await deliveredOn(puff, 4, 100, DateTime(2026, 1, 20));
    await deliveredOn(roti, 10, 50, DateTime(2026, 1, 15));
    await deliveredOn(puff, 1, 100, DateTime(2026, 1, 25));
    await deliveredOn(puff, 9, 100, DateTime(2026, 2, 15));
    await deliveredOn(puff, 7, 100, DateTime(2025, 12, 20));

    final row = (await reports.getCampaignComparisonReport(now: DateTime(2026, 3, 1))).single;
    expect(row.recipeNames, ['Chicken Puff']);
    expect((row.before.portions, row.before.salesPkr), (2.0, 200.0));
    expect((row.during.portions, row.during.salesPkr), (7.0, 700.0));
    expect((row.after.portions, row.after.salesPkr), (1.0, 100.0));
    expect(row.roasEstimate, closeTo(1.4, 1e-9));
    expect(row.afterWindowComplete, isTrue);
  });

  test('dashboard summary windows sales, expenses, cash, low stock and best sellers', () async {
    final now = DateTime.now();
    final roti1 = await db.createOrder(customerName: 'A', lines: [(recipeId: roti, qtyPortions: 20, unitPricePkr: 50)]);
    await db.recordOrderPayment(orderId: roti1, amountPkr: 1000);
    await db.fulfilOrder(roti1);
    await deliveredOn(puff, 5, 100, now.subtract(const Duration(days: 40)));
    await db.recordTransaction(direction: TxDirection.outflow, category: TxCategory.operatingExpense, amountPkr: 300);
    await db.recordPhysicalStockCount(itemId: chicken, physicalQtyInStockUnit: 1);

    final s = await reports.getDashboardSummary(
      start: now.subtract(const Duration(days: 7)),
      end: now.add(const Duration(minutes: 1)),
    );
    expect(s.deliveredSalesPkr, 1000.0);
    expect(s.deliveredCogsPkr, closeTo(20 * 16, 1e-9));
    expect(s.totalExpensesPkr, 300.0);
    expect(s.cashMovementPkr, 700.0);
    expect(s.estimatedMarginPkr, closeTo(1000 - 320 - 300, 1e-9));
    expect(s.lowStockItems.map((i) => i.name), ['Chicken']);
    expect(s.bestSellers.single.name, 'Roti');

    final profit = await reports.getItemProfitabilityReport();
    expect(profit.firstWhere((r) => r.recipe.id == puff).action, ProfitAction.reprice);
    expect(profit.firstWhere((r) => r.recipe.id == roti).action, ProfitAction.promote);

    final cash = await reports.getWeeklyCashFlowReport();
    expect(cash.weeks, hasLength(4));
    expect(cash.weeks.last.netCashFlowPkr, 700.0);
  });

  test('zero spend, zero price, zero stock and empty data stay finite', () async {
    bool clean(double v) => v.isFinite && !v.isNaN;
    final empty = ReportsEngine(AppDatabase(NativeDatabase.memory()));
    final now = DateTime.now();
    final s = await empty.getDashboardSummary(start: now.subtract(const Duration(days: 30)), end: now);
    expect([s.deliveredSalesPkr, s.totalExpensesPkr, s.cashMovementPkr, s.estimatedMarginPkr], [0.0, 0.0, 0.0, 0.0]);
    expect(s.bestSellers, isEmpty);
    expect(await empty.getItemProfitabilityReport(), isEmpty);
    expect(await empty.getFoodCostPctReport(), isEmpty);
    expect(await empty.getStockVarianceReport(), isEmpty);
    expect(await empty.getCampaignComparisonReport(), isEmpty);
    final cash = await empty.getWeeklyCashFlowReport();
    expect(cash.weeks.every((w) => w.netCashFlowPkr == 0.0), isTrue);
    expect(
      [cash.cashInHandPkr, cash.supplierPayablePkr, cash.advancesHeldPkr, cash.receivablePkr].every(clean),
      isTrue,
    );
    await empty.db.close();

    final free = await db.saveRecipe(RecipesCompanion.insert(name: 'Sample', standardBatchYield: 10), [
      (itemId: flour, qtyPerBatch: 1, recipeUnit: 'kg'),
    ]);
    final fc = (await reports.getFoodCostPctReport()).singleWhere((r) => r.recipe.id == free);
    expect((fc.foodCostPct, fc.varianceFromTargetPct, fc.isLeaking), (0.0, 0.0, false));
    final profit = (await reports.getItemProfitabilityReport()).singleWhere((r) => r.recipe.id == free);
    expect(profit.action, ProfitAction.review);

    await db.createCampaignWithSpend(
      name: 'Organic post',
      channel: 'Instagram/Threads',
      spendPkr: 0,
      startDate: DateTime(2026, 1, 1),
      endDate: DateTime(2026, 1, 7),
      recipeIds: [puff],
    );
    final camp = (await reports.getCampaignComparisonReport()).single;
    expect(camp.roasEstimate, 0.0);

    final zero = await addItem('Sesame', 'kg', 900, 0);
    await db.recordPhysicalStockCount(itemId: zero, physicalQtyInStockUnit: 0);
    await db.recordPhysicalStockCount(itemId: zero, physicalQtyInStockUnit: 2);
    final v = (await reports.getStockVarianceReport()).where((r) => r.itemName == 'Sesame').toList();
    expect(v.map((r) => r.variancePct), [100.0, 0.0]);
    expect(v.every((r) => clean(r.variancePct) && clean(r.varianceCostPkr)), isTrue);
  });
}
