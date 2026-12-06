import '../data/database/app_database.dart';

class UnmappedUnitException implements Exception {
  const UnmappedUnitException({required this.itemId, required this.fromUnit, required this.stockUnit});
  final int itemId;
  final String fromUnit;
  final String stockUnit;

  @override
  String toString() => 'UnmappedUnitException: no conversion "$fromUnit" -> "$stockUnit" for item $itemId';
}

class UnitConverter {
  const UnitConverter(this.db);
  final AppDatabase db;

  static String _norm(String unit) => unit.trim().toLowerCase();

  Future<double> convertToStockUnit({required int itemId, required double qty, required String fromUnit}) async {
    final item = await (db.select(db.items)..where((i) => i.id.equals(itemId))).getSingleOrNull();
    if (item == null) throw ArgumentError.value(itemId, 'itemId', 'Item not found');

    if (_norm(fromUnit) == _norm(item.stockUnit)) return qty;
    final rows = await (db.select(db.unitConversions)..where((c) => c.itemId.equals(itemId))).get();
    return convert(item: item, conversions: rows, qty: qty, fromUnit: fromUnit);
  }

  static double convert({
    required Item item,
    required Iterable<UnitConversion> conversions,
    required double qty,
    required String fromUnit,
  }) {
    final from = _norm(fromUnit);
    final to = _norm(item.stockUnit);
    if (from == to) return qty;
    for (final c in conversions) {
      final cFrom = _norm(c.fromUnit);
      final cTo = _norm(c.toUnit);
      if (cFrom == from && cTo == to) return qty * c.conversionFactor;
      if (cFrom == to && cTo == from) return qty / c.conversionFactor;
    }
    throw UnmappedUnitException(itemId: item.id, fromUnit: fromUnit, stockUnit: item.stockUnit);
  }
}
