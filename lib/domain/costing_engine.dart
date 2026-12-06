import '../data/database/app_database.dart';
import 'unit_converter.dart';

class PlateCostBreakdown {
  const PlateCostBreakdown({
    required this.ingredientCostPerPortion,
    required this.packagingCostPerPortion,
    required this.primeCostPerPortion,
    required this.wastagePerPortion,
    required this.overheadPerPortion,
    required this.totalPlateCost,
    required this.sellingPricePkr,
    required this.contributionMarginPkr,
    required this.foodCostPct,
    required this.overheadMode,
  });

  final double ingredientCostPerPortion;
  final double packagingCostPerPortion;
  final double primeCostPerPortion;
  final double wastagePerPortion;
  final double overheadPerPortion;
  final double totalPlateCost;
  final double sellingPricePkr;
  final double contributionMarginPkr;
  final double foodCostPct;
  final OverheadMode overheadMode;
}

class CostingEngine {
  const CostingEngine._();

  static PlateCostBreakdown compute({
    required Recipe recipe,
    required List<RecipeLine> lines,
    required Map<int, Item> items,
    required Map<int, List<UnitConversion>> conversions,
    required BusinessSetting settings,
  }) {
    if (recipe.standardBatchYield <= 0) {
      throw ArgumentError.value(recipe.standardBatchYield, 'standardBatchYield', 'Must be > 0');
    }
    var ingredientBatch = 0.0;
    var packagingBatch = 0.0;
    for (final line in lines) {
      final item = items[line.itemId] ?? (throw ArgumentError.value(line.itemId, 'itemId', 'Item not found'));
      if (item.edibleYieldPct <= 0) {
        throw ArgumentError.value(item.edibleYieldPct, '${item.name}.edibleYieldPct', 'Must be > 0');
      }
      final qty = UnitConverter.convert(
        item: item,
        conversions: conversions[item.id] ?? const [],
        qty: line.qtyPerBatch,
        fromUnit: line.recipeUnit,
      );
      final lineCost = qty / (item.edibleYieldPct / 100.0) * item.weightedAvgCost;
      switch (item.category) {
        case ItemCategory.ingredient:
          ingredientBatch += lineCost;
        case ItemCategory.packaging:
          packagingBatch += lineCost;
      }
    }

    final yield_ = recipe.standardBatchYield;
    final ingredient = ingredientBatch / yield_;
    final packaging = packagingBatch / yield_;
    final prime = ingredient + packaging;
    final wastage = prime * (recipe.wastageAllowancePct / 100.0);
    final mode = recipe.overheadMode ?? settings.overheadMode;
    final value =
        recipe.overheadValue ?? (mode == OverheadMode.percent ? settings.overheadPercent : settings.overheadHourlyRate);
    final overhead = switch (mode) {
      OverheadMode.percent => prime * (value / 100.0),
      OverheadMode.hourly => value * recipe.kitchenHoursPerBatch / yield_,
    };
    final total = prime + wastage + overhead;
    final price = recipe.sellingPricePkr;

    return PlateCostBreakdown(
      ingredientCostPerPortion: ingredient,
      packagingCostPerPortion: packaging,
      primeCostPerPortion: prime,
      wastagePerPortion: wastage,
      overheadPerPortion: overhead,
      totalPlateCost: total,
      sellingPricePkr: price,
      contributionMarginPkr: price - total,
      foodCostPct: price > 0 ? prime / price * 100.0 : 0.0,
      overheadMode: mode,
    );
  }
}

class CostingSnapshot {
  const CostingSnapshot({
    required this.items,
    required this.conversions,
    required this.settings,
    required this.recipes,
    required this.lines,
  });

  final Map<int, Item> items;
  final Map<int, List<UnitConversion>> conversions;
  final BusinessSetting settings;
  final List<Recipe> recipes;
  final Map<int, List<RecipeLine>> lines;

  PlateCostBreakdown cost(Recipe recipe, [List<RecipeLine>? draftLines]) => CostingEngine.compute(
    recipe: recipe,
    lines: draftLines ?? lines[recipe.id] ?? const [],
    items: items,
    conversions: conversions,
    settings: settings,
  );
}
