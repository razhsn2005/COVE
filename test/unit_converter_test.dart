import 'package:culinary/data/database/app_database.dart';
import 'package:culinary/domain/unit_converter.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late UnitConverter converter;

  Future<int> idOf(String name) async =>
      (await (db.select(db.items)..where((i) => i.name.equals(name))).getSingle()).id;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    await db.seedSampleData();
    converter = UnitConverter(db);
  });

  tearDown(() => db.close());

  test('g -> kg uses inverse factor', () async {
    final v = await converter.convertToStockUnit(itemId: await idOf('Flour'), qty: 500, fromUnit: 'g');
    expect(v, closeTo(0.5, 1e-9));
  });

  test('same unit passes through (case-insensitive)', () async {
    final v = await converter.convertToStockUnit(itemId: await idOf('Chicken'), qty: 3.5, fromUnit: 'KG');
    expect(v, 3.5);
  });

  test('unmapped unit throws UnmappedUnitException', () async {
    final id = await idOf('Flour');
    expect(
      converter.convertToStockUnit(itemId: id, qty: 1, fromUnit: 'teaspoon'),
      throwsA(isA<UnmappedUnitException>()),
    );
  });

  test('no silent default for unrelated item units', () async {
    final id = await idOf('Packaging Box');
    expect(converter.convertToStockUnit(itemId: id, qty: 1, fromUnit: 'kg'), throwsA(isA<UnmappedUnitException>()));
  });
}
