import 'package:culinary/data/database/app_database.dart';
import 'package:culinary/domain/unit_converter.dart';
import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late int chicken, flour, box;

  Future<int> addItem(
    String name,
    ItemCategory cat,
    String unit,
    double cost, {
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
      currentStockQty: const Value(100),
    ),
    convs,
  );

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    chicken = await addItem('Chicken', ItemCategory.ingredient, 'kg', 600, yieldPct: 80);
    flour = await addItem('Flour', ItemCategory.ingredient, 'kg', 160, convs: [('kg', 'g', 1000)]);
    box = await addItem('Box', ItemCategory.packaging, 'pcs', 10);
  });

  tearDown(() => db.close());

  test('Chicken Puff plate cost with yield, packaging and 10% overhead', () async {
    final id = await db.saveRecipe(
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
    final snap = await db.loadCostingSnapshot();
    final b = snap.cost(snap.recipes.singleWhere((r) => r.id == id));

    const prime = (750 + 80 + 400) / 38;
    expect(b.ingredientCostPerPortion, closeTo(830 / 38, 1e-9));
    expect(b.packagingCostPerPortion, closeTo(400 / 38, 1e-9));
    expect(b.primeCostPerPortion, closeTo(prime, 1e-9));
    expect(b.primeCostPerPortion, closeTo(32.3684210526, 1e-9));
    expect(b.overheadPerPortion, closeTo(prime * 0.10, 1e-9));
    expect(b.totalPlateCost, closeTo(35.6052631579, 1e-9));
    expect(b.contributionMarginPkr, closeTo(24.3947368421, 1e-9));
    expect(b.foodCostPct, closeTo(prime / 60 * 100, 1e-9));
  });

  test('hourly overhead and wastage allowance', () async {
    final id = await db.saveRecipe(
      RecipesCompanion.insert(
        name: 'Hourly Puff',
        standardBatchYield: 38,
        sellingPricePkr: const Value(60),
        overheadMode: const Value(OverheadMode.hourly),
        overheadValue: const Value(380),
        kitchenHoursPerBatch: const Value(2),
        wastageAllowancePct: const Value(5),
      ),
      [(itemId: box, qtyPerBatch: 38, recipeUnit: 'pcs')],
    );
    final snap = await db.loadCostingSnapshot();
    final b = snap.cost(snap.recipes.singleWhere((r) => r.id == id));
    expect(b.primeCostPerPortion, closeTo(10, 1e-9));
    expect(b.wastagePerPortion, closeTo(0.5, 1e-9));
    expect(b.overheadPerPortion, closeTo(20, 1e-9));
    expect(b.totalPlateCost, closeTo(30.5, 1e-9));
  });

  test('saving a recipe line with an unmapped unit throws and writes nothing', () async {
    await expectLater(
      db.saveRecipe(RecipesCompanion.insert(name: 'Bad', standardBatchYield: 10), [
        (itemId: flour, qtyPerBatch: 2, recipeUnit: 'cup'),
      ]),
      throwsA(isA<UnmappedUnitException>()),
    );
    expect(await db.select(db.recipes).get(), isEmpty);
    expect(await db.select(db.recipeLines).get(), isEmpty);
  });

  test('wastage event deducts stock in stock unit and logs reason', () async {
    await db.recordWastageEvent(itemId: flour, qty: 2500, unit: 'g', reason: 'Burnt batch');
    final item = await (db.select(db.items)..where((i) => i.id.equals(flour))).getSingle();
    expect(item.currentStockQty, closeTo(97.5, 1e-9));
    expect(item.edibleYieldPct, 100);
    final move = await (db.select(db.stockMovements)..where((m) => m.movementType.equals('WASTAGE'))).getSingle();
    expect(move.qtyInStockUnit, closeTo(-2.5, 1e-9));
    expect(move.reason, 'Burnt batch');
    await expectLater(
      db.recordWastageEvent(itemId: flour, qty: 1, unit: 'cup', reason: 'Spoiled'),
      throwsA(isA<UnmappedUnitException>()),
    );
  });
}
