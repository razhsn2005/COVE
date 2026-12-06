import 'package:culinary/data/database/app_database.dart';
import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late int chicken, flour, box, puff, roti;

  Future<int> addItem(
    String name,
    ItemCategory cat,
    String unit,
    double cost,
    double stock, {
    double yieldPct = 100,
    List<ConversionSpec> convs = const [],
  }) => db.addItemWithConversions(
    ItemsCompanion.insert(
      name: name,
      category: cat,
      purchaseUnit: unit,
      stockUnit: unit,
      recipeUnit: unit,
      edibleYieldPct: Value(yieldPct),
      weightedAvgCost: Value(cost),
      currentStockQty: Value(stock),
    ),
    convs,
  );

  Future<double> stockOf(int id) async =>
      (await (db.select(db.items)..where((i) => i.id.equals(id))).getSingle()).currentStockQty;

  Future<int> newOrder() => db.createOrder(
    customerName: 'Ayesha',
    customerContact: '+92 300 0000000',
    advancePaidPkr: 1000.0,
    lines: [(recipeId: puff, qtyPortions: 19, unitPricePkr: 60), (recipeId: roti, qtyPortions: 5, unitPricePkr: 30)],
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    chicken = await addItem('Chicken', ItemCategory.ingredient, 'kg', 600, 10, yieldPct: 80);
    flour = await addItem('Flour', ItemCategory.ingredient, 'kg', 160, 20, convs: [('kg', 'g', 1000)]);
    box = await addItem('Box', ItemCategory.packaging, 'pcs', 10, 100);
    puff = await db.saveRecipe(
      RecipesCompanion.insert(
        name: 'Chicken Puff',
        standardBatchYield: 38,
        sellingPricePkr: const Value(60),
        overheadMode: const Value(OverheadMode.percent),
        overheadValue: const Value(10),
      ),
      [
        (itemId: chicken, qtyPerBatch: 1, recipeUnit: 'kg'),
        (itemId: flour, qtyPerBatch: 500, recipeUnit: 'g'),
        (itemId: box, qtyPerBatch: 40, recipeUnit: 'pcs'),
      ],
    );
    roti = await db.saveRecipe(
      RecipesCompanion.insert(name: 'Roti', standardBatchYield: 10, sellingPricePkr: const Value(30)),
      [(itemId: flour, qtyPerBatch: 100, recipeUnit: 'g')],
    );
  });

  tearDown(() => db.close());

  test('pending order with advance leaves stock untouched', () async {
    final id = await newOrder();
    final order = await (db.select(db.orders)..where((o) => o.id.equals(id))).getSingle();
    expect(order.status, OrderStatus.pending);
    expect(order.advancePaidPkr, 1000.0);
    expect(order.totalAmountPkr, closeTo(19 * 60 + 5 * 30, 1e-9));
    expect(order.deliveredAt, isNull);
    expect(await stockOf(chicken), 10);
    expect(await stockOf(flour), 20);
    expect(await stockOf(box), 100);
    expect(await db.select(db.stockMovements).get(), isEmpty);
  });

  test('fulfilOrder deducts yield-adjusted stock, logs consumption, marks delivered', () async {
    final id = await newOrder();
    await db.fulfilOrder(id);

    expect(await stockOf(chicken), closeTo(10 - 0.5 / 0.8, 1e-9));
    expect(await stockOf(flour), closeTo(20 - 0.25 - 0.05, 1e-9));
    expect(await stockOf(box), closeTo(100 - 20, 1e-9));

    final moves = await db.select(db.stockMovements).get();
    expect(moves, hasLength(3));
    expect(moves.every((m) => m.movementType == MovementType.consumption && m.reason == 'Order #$id'), isTrue);
    expect(moves.singleWhere((m) => m.itemId == chicken).qtyInStockUnit, closeTo(-0.625, 1e-9));

    final order = await (db.select(db.orders)..where((o) => o.id.equals(id))).getSingle();
    expect(order.status, OrderStatus.delivered);
    expect(order.deliveredAt, isNotNull);

    final lines = await (db.select(db.orderLines)..where((l) => l.orderId.equals(id))).get();
    expect(lines.singleWhere((l) => l.recipeId == puff).unitCostSnapshotPkr, closeTo(35.6052631579, 1e-9));
    expect(lines.singleWhere((l) => l.recipeId == roti).unitCostSnapshotPkr, closeTo(1.6 * 1.10, 1e-9));
  });

  test('second fulfilOrder throws StateError without double-deducting', () async {
    final id = await newOrder();
    await db.fulfilOrder(id);
    final before = [await stockOf(chicken), await stockOf(flour), await stockOf(box)];

    await expectLater(db.fulfilOrder(id), throwsA(isA<StateError>()));

    expect([await stockOf(chicken), await stockOf(flour), await stockOf(box)], before);
    expect(await db.select(db.stockMovements).get(), hasLength(3));
  });

  Future<OrderStatus> statusOf(int id) async =>
      (await (db.select(db.orders)..where((o) => o.id.equals(id))).getSingle()).status;

  test('PENDING <-> IN_PREP toggle leaves stock untouched', () async {
    final id = await newOrder();
    await db.updateOrderPrepStatus(orderId: id, targetStatus: 'IN_PREP');
    expect(await statusOf(id), OrderStatus.inPrep);
    await db.updateOrderPrepStatus(orderId: id, targetStatus: 'PENDING');
    expect(await statusOf(id), OrderStatus.pending);
    await expectLater(db.updateOrderPrepStatus(orderId: id, targetStatus: 'DELIVERED'), throwsA(isA<StateError>()));
    expect(await statusOf(id), OrderStatus.pending);
    expect([await stockOf(chicken), await stockOf(flour), await stockOf(box)], [10, 20, 100]);
    expect(await db.select(db.stockMovements).get(), isEmpty);
  });

  test('cancelOrder marks CANCELLED, leaves stock, blocks fulfilment', () async {
    final id = await newOrder();
    await db.updateOrderPrepStatus(orderId: id, targetStatus: 'IN_PREP');
    await db.cancelOrder(id);
    expect(await statusOf(id), OrderStatus.cancelled);
    await expectLater(db.fulfilOrder(id), throwsA(isA<StateError>()));
    await expectLater(db.cancelOrder(id), throwsA(isA<StateError>()));
    expect([await stockOf(chicken), await stockOf(flour), await stockOf(box)], [10, 20, 100]);
    expect(await db.select(db.stockMovements).get(), isEmpty);
  });

  test('status changes on a DELIVERED order throw StateError', () async {
    final id = await newOrder();
    await db.fulfilOrder(id);
    await expectLater(db.cancelOrder(id), throwsA(isA<StateError>()));
    await expectLater(db.updateOrderPrepStatus(orderId: id, targetStatus: 'PENDING'), throwsA(isA<StateError>()));
    expect(await statusOf(id), OrderStatus.delivered);
    expect(await db.select(db.stockMovements).get(), hasLength(3));
  });
}
