import 'package:culinary/data/database/app_database.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late int roti, paratha;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    final flour = await db.addItemWithConversions(
      ItemsCompanion.insert(
        name: 'Flour',
        category: ItemCategory.ingredient,
        purchaseUnit: 'kg',
        stockUnit: 'kg',
        recipeUnit: 'kg',
        weightedAvgCost: const Value(160),
        currentStockQty: const Value(50),
      ),
      const [],
    );
    roti = await db.saveRecipe(
      RecipesCompanion.insert(name: 'Roti', standardBatchYield: 10, sellingPricePkr: const Value(100)),
      [(itemId: flour, qtyPerBatch: 1, recipeUnit: 'kg')],
    );
    paratha = await db.saveRecipe(
      RecipesCompanion.insert(name: 'Paratha', standardBatchYield: 10, sellingPricePkr: const Value(150)),
      [(itemId: flour, qtyPerBatch: 2, recipeUnit: 'kg')],
    );
    await db
        .into(db.openingBalances)
        .insert(OpeningBalancesCompanion.insert(openingCashPkr: 3000, recordedAt: Value(DateTime(2026, 1, 1))));
  });

  tearDown(() => db.close());

  Future<int> pendingOrder() =>
      db.createOrder(customerName: 'Ayesha', lines: [(recipeId: roti, qtyPortions: 20, unitPricePkr: 100)]);

  test('cash vs accrual: advance raises cash but not delivered sales', () async {
    final id = await pendingOrder();
    final applied = await db.recordOrderPayment(orderId: id, amountPkr: 1500.0);

    final s = await db.getCashAndMarginSummary();
    expect(applied, 1500.0);
    expect(s.openingCashPkr, 3000.0);
    expect(s.totalInflowsPkr, 1500.0);
    expect(s.cashInHandPkr, 4500.0);
    expect(s.deliveredSalesPkr, 0.0);
    expect(s.estimatedMarginPkr, 0.0);

    final order = await (db.select(db.orders)..where((o) => o.id.equals(id))).getSingle();
    expect(order.advancePaidPkr, 1500.0);
    final tx = await db.select(db.transactions).getSingle();
    expect((tx.direction, tx.category, tx.orderId), (TxDirection.inflow, TxCategory.orderPayment, id));
  });

  test('order payment is capped at the order total', () async {
    final id = await pendingOrder();
    await db.recordOrderPayment(orderId: id, amountPkr: 1500.0);
    final applied = await db.recordOrderPayment(orderId: id, amountPkr: 900.0, paymentMethod: 'MOBILE_WALLET');
    expect(applied, 500.0);
    await expectLater(db.recordOrderPayment(orderId: id, amountPkr: 1), throwsA(isA<StateError>()));
    expect((await db.getCashAndMarginSummary()).cashInHandPkr, 5000.0);
  });

  test('campaign spend logs a linked marketing outflow and cuts cash', () async {
    final before = (await db.getCashAndMarginSummary()).cashInHandPkr;
    final id = await db.createCampaignWithSpend(
      name: 'Eid Puff Promo',
      channel: 'Instagram/Threads',
      spendPkr: 1200.0,
      startDate: DateTime(2026, 3, 1),
      endDate: DateTime(2026, 3, 10),
      recipeIds: [roti, paratha],
    );

    expect(await (db.select(db.campaignRecipes)..where((c) => c.campaignId.equals(id))).get(), hasLength(2));
    final tx = await db.select(db.transactions).getSingle();
    expect(tx.direction, TxDirection.outflow);
    expect(tx.category, TxCategory.marketingExpense);
    expect(tx.amountPkr, 1200.0);
    expect(tx.campaignId, id);

    final s = await db.getCashAndMarginSummary();
    expect(s.cashInHandPkr, before - 1200.0);
    expect(s.periodExpensesPkr, 1200.0);
    expect(s.estimatedMarginPkr, -1200.0);
  });

  test('delivered order drives sales, COGS and margin', () async {
    final id = await pendingOrder();
    await db.fulfilOrder(id);
    await db.recordTransaction(direction: TxDirection.outflow, category: TxCategory.operatingExpense, amountPkr: 200);
    final s = await db.getCashAndMarginSummary();
    expect(s.deliveredSalesPkr, 2000.0);
    expect(s.deliveredCogsPkr, closeTo(20 * 17.6, 1e-9));
    expect(s.periodExpensesPkr, 200.0);
    expect(s.estimatedMarginPkr, closeTo(2000 - 352 - 200, 1e-9));
  });

  test('category/direction mismatch is rejected', () {
    expect(
      () => db.recordTransaction(direction: TxDirection.inflow, category: TxCategory.supplierPayment, amountPkr: 10),
      throwsArgumentError,
    );
  });
}
