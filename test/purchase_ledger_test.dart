import 'package:culinary/data/database/app_database.dart';
import 'package:culinary/domain/unit_converter.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;

  Future<Item> itemNamed(String name) => (db.select(db.items)..where((i) => i.name.equals(name))).getSingle();

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedSampleData();
  });

  tearDown(() => db.close());

  test('two bulk purchases yield weighted average cost', () async {
    final id = (await itemNamed('Chicken')).id;
    await db.recordPurchaseLot(itemId: id, qtyInPurchaseUnit: 10, purchaseUnit: 'kg', totalCostPkr: 1500);
    await db.recordPurchaseLot(itemId: id, qtyInPurchaseUnit: 10, purchaseUnit: 'kg', totalCostPkr: 2000);

    final item = await itemNamed('Chicken');
    expect(item.currentStockQty, 20.0);
    expect(item.weightedAvgCost, closeTo(175.0, 1e-9));

    final moves = await (db.select(db.stockMovements)..where((m) => m.itemId.equals(id))).get();
    expect(moves.where((m) => m.movementType == MovementType.purchase), hasLength(2));
  });

  test('purchase in recipe unit converts to stock unit', () async {
    final id = (await itemNamed('Flour')).id;
    final lot = await db.recordPurchaseLot(
      itemId: id,
      qtyInPurchaseUnit: 100000,
      purchaseUnit: 'g',
      totalCostPkr: 15000,
      supplierName: 'Ali Traders',
    );
    expect(lot.qtyInStockUnit, 100.0);
    expect(lot.unitCostInStockUnit, 150.0);
    expect((await itemNamed('Flour')).currentStockQty, 100.0);
  });

  test('unmapped unit throws and writes nothing', () async {
    final id = (await itemNamed('Flour')).id;
    await expectLater(
      db.recordPurchaseLot(itemId: id, qtyInPurchaseUnit: 1, purchaseUnit: 'crate', totalCostPkr: 100),
      throwsA(isA<UnmappedUnitException>()),
    );
    expect(await db.select(db.purchaseLots).get(), isEmpty);
    expect((await itemNamed('Flour')).currentStockQty, 0.0);
  });

  test('getLastPurchaseForItem returns the most recent lot', () async {
    final id = (await itemNamed('Chicken')).id;
    expect(await db.getLastPurchaseForItem(id), isNull);
    await db.recordPurchaseLot(
      itemId: id,
      qtyInPurchaseUnit: 5,
      purchaseUnit: 'kg',
      totalCostPkr: 750,
      supplierName: 'A',
      purchasedAt: DateTime(2026, 1, 1),
    );
    await db.recordPurchaseLot(
      itemId: id,
      qtyInPurchaseUnit: 3,
      purchaseUnit: 'kg',
      totalCostPkr: 600,
      supplierName: 'B',
      purchasedAt: DateTime(2026, 1, 2),
    );
    final last = await db.getLastPurchaseForItem(id);
    expect(last!.supplierName, 'B');
    expect(last.totalCostPkr, 600);
  });
}
