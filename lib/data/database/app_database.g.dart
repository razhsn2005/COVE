// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ItemsTable extends Items with TableInfo<$ItemsTable, Item> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<ItemCategory, String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<ItemCategory>($ItemsTable.$convertercategory);
  static const VerificationMeta _purchaseUnitMeta = const VerificationMeta('purchaseUnit');
  @override
  late final GeneratedColumn<String> purchaseUnit = GeneratedColumn<String>(
    'purchase_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _stockUnitMeta = const VerificationMeta('stockUnit');
  @override
  late final GeneratedColumn<String> stockUnit = GeneratedColumn<String>(
    'stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeUnitMeta = const VerificationMeta('recipeUnit');
  @override
  late final GeneratedColumn<String> recipeUnit = GeneratedColumn<String>(
    'recipe_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _edibleYieldPctMeta = const VerificationMeta('edibleYieldPct');
  @override
  late final GeneratedColumn<double> edibleYieldPct = GeneratedColumn<double>(
    'edible_yield_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(100.0),
  );
  static const VerificationMeta _lowStockThresholdMeta = const VerificationMeta('lowStockThreshold');
  @override
  late final GeneratedColumn<double> lowStockThreshold = GeneratedColumn<double>(
    'low_stock_threshold',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _currentStockQtyMeta = const VerificationMeta('currentStockQty');
  @override
  late final GeneratedColumn<double> currentStockQty = GeneratedColumn<double>(
    'current_stock_qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _weightedAvgCostMeta = const VerificationMeta('weightedAvgCost');
  @override
  late final GeneratedColumn<double> weightedAvgCost = GeneratedColumn<double>(
    'weighted_avg_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    category,
    purchaseUnit,
    stockUnit,
    recipeUnit,
    edibleYieldPct,
    lowStockThreshold,
    currentStockQty,
    weightedAvgCost,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'items';
  @override
  VerificationContext validateIntegrity(Insertable<Item> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('purchase_unit')) {
      context.handle(_purchaseUnitMeta, purchaseUnit.isAcceptableOrUnknown(data['purchase_unit']!, _purchaseUnitMeta));
    } else if (isInserting) {
      context.missing(_purchaseUnitMeta);
    }
    if (data.containsKey('stock_unit')) {
      context.handle(_stockUnitMeta, stockUnit.isAcceptableOrUnknown(data['stock_unit']!, _stockUnitMeta));
    } else if (isInserting) {
      context.missing(_stockUnitMeta);
    }
    if (data.containsKey('recipe_unit')) {
      context.handle(_recipeUnitMeta, recipeUnit.isAcceptableOrUnknown(data['recipe_unit']!, _recipeUnitMeta));
    } else if (isInserting) {
      context.missing(_recipeUnitMeta);
    }
    if (data.containsKey('edible_yield_pct')) {
      context.handle(
        _edibleYieldPctMeta,
        edibleYieldPct.isAcceptableOrUnknown(data['edible_yield_pct']!, _edibleYieldPctMeta),
      );
    }
    if (data.containsKey('low_stock_threshold')) {
      context.handle(
        _lowStockThresholdMeta,
        lowStockThreshold.isAcceptableOrUnknown(data['low_stock_threshold']!, _lowStockThresholdMeta),
      );
    }
    if (data.containsKey('current_stock_qty')) {
      context.handle(
        _currentStockQtyMeta,
        currentStockQty.isAcceptableOrUnknown(data['current_stock_qty']!, _currentStockQtyMeta),
      );
    }
    if (data.containsKey('weighted_avg_cost')) {
      context.handle(
        _weightedAvgCostMeta,
        weightedAvgCost.isAcceptableOrUnknown(data['weighted_avg_cost']!, _weightedAvgCostMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Item map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Item(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      category: $ItemsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      ),
      purchaseUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}purchase_unit'])!,
      stockUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}stock_unit'])!,
      recipeUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}recipe_unit'])!,
      edibleYieldPct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}edible_yield_pct'],
      )!,
      lowStockThreshold: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}low_stock_threshold'],
      )!,
      currentStockQty: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}current_stock_qty'],
      )!,
      weightedAvgCost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weighted_avg_cost'],
      )!,
    );
  }

  @override
  $ItemsTable createAlias(String alias) {
    return $ItemsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<ItemCategory, String, String> $convertercategory = const EnumNameConverter<ItemCategory>(
    ItemCategory.values,
  );
}

class Item extends DataClass implements Insertable<Item> {
  final int id;
  final String name;
  final ItemCategory category;
  final String purchaseUnit;
  final String stockUnit;
  final String recipeUnit;
  final double edibleYieldPct;
  final double lowStockThreshold;
  final double currentStockQty;
  final double weightedAvgCost;
  const Item({
    required this.id,
    required this.name,
    required this.category,
    required this.purchaseUnit,
    required this.stockUnit,
    required this.recipeUnit,
    required this.edibleYieldPct,
    required this.lowStockThreshold,
    required this.currentStockQty,
    required this.weightedAvgCost,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    {
      map['category'] = Variable<String>($ItemsTable.$convertercategory.toSql(category));
    }
    map['purchase_unit'] = Variable<String>(purchaseUnit);
    map['stock_unit'] = Variable<String>(stockUnit);
    map['recipe_unit'] = Variable<String>(recipeUnit);
    map['edible_yield_pct'] = Variable<double>(edibleYieldPct);
    map['low_stock_threshold'] = Variable<double>(lowStockThreshold);
    map['current_stock_qty'] = Variable<double>(currentStockQty);
    map['weighted_avg_cost'] = Variable<double>(weightedAvgCost);
    return map;
  }

  ItemsCompanion toCompanion(bool nullToAbsent) {
    return ItemsCompanion(
      id: Value(id),
      name: Value(name),
      category: Value(category),
      purchaseUnit: Value(purchaseUnit),
      stockUnit: Value(stockUnit),
      recipeUnit: Value(recipeUnit),
      edibleYieldPct: Value(edibleYieldPct),
      lowStockThreshold: Value(lowStockThreshold),
      currentStockQty: Value(currentStockQty),
      weightedAvgCost: Value(weightedAvgCost),
    );
  }

  factory Item.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Item(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      category: $ItemsTable.$convertercategory.fromJson(serializer.fromJson<String>(json['category'])),
      purchaseUnit: serializer.fromJson<String>(json['purchaseUnit']),
      stockUnit: serializer.fromJson<String>(json['stockUnit']),
      recipeUnit: serializer.fromJson<String>(json['recipeUnit']),
      edibleYieldPct: serializer.fromJson<double>(json['edibleYieldPct']),
      lowStockThreshold: serializer.fromJson<double>(json['lowStockThreshold']),
      currentStockQty: serializer.fromJson<double>(json['currentStockQty']),
      weightedAvgCost: serializer.fromJson<double>(json['weightedAvgCost']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>($ItemsTable.$convertercategory.toJson(category)),
      'purchaseUnit': serializer.toJson<String>(purchaseUnit),
      'stockUnit': serializer.toJson<String>(stockUnit),
      'recipeUnit': serializer.toJson<String>(recipeUnit),
      'edibleYieldPct': serializer.toJson<double>(edibleYieldPct),
      'lowStockThreshold': serializer.toJson<double>(lowStockThreshold),
      'currentStockQty': serializer.toJson<double>(currentStockQty),
      'weightedAvgCost': serializer.toJson<double>(weightedAvgCost),
    };
  }

  Item copyWith({
    int? id,
    String? name,
    ItemCategory? category,
    String? purchaseUnit,
    String? stockUnit,
    String? recipeUnit,
    double? edibleYieldPct,
    double? lowStockThreshold,
    double? currentStockQty,
    double? weightedAvgCost,
  }) => Item(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    purchaseUnit: purchaseUnit ?? this.purchaseUnit,
    stockUnit: stockUnit ?? this.stockUnit,
    recipeUnit: recipeUnit ?? this.recipeUnit,
    edibleYieldPct: edibleYieldPct ?? this.edibleYieldPct,
    lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
    currentStockQty: currentStockQty ?? this.currentStockQty,
    weightedAvgCost: weightedAvgCost ?? this.weightedAvgCost,
  );
  Item copyWithCompanion(ItemsCompanion data) {
    return Item(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      purchaseUnit: data.purchaseUnit.present ? data.purchaseUnit.value : this.purchaseUnit,
      stockUnit: data.stockUnit.present ? data.stockUnit.value : this.stockUnit,
      recipeUnit: data.recipeUnit.present ? data.recipeUnit.value : this.recipeUnit,
      edibleYieldPct: data.edibleYieldPct.present ? data.edibleYieldPct.value : this.edibleYieldPct,
      lowStockThreshold: data.lowStockThreshold.present ? data.lowStockThreshold.value : this.lowStockThreshold,
      currentStockQty: data.currentStockQty.present ? data.currentStockQty.value : this.currentStockQty,
      weightedAvgCost: data.weightedAvgCost.present ? data.weightedAvgCost.value : this.weightedAvgCost,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Item(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('purchaseUnit: $purchaseUnit, ')
          ..write('stockUnit: $stockUnit, ')
          ..write('recipeUnit: $recipeUnit, ')
          ..write('edibleYieldPct: $edibleYieldPct, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('currentStockQty: $currentStockQty, ')
          ..write('weightedAvgCost: $weightedAvgCost')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    category,
    purchaseUnit,
    stockUnit,
    recipeUnit,
    edibleYieldPct,
    lowStockThreshold,
    currentStockQty,
    weightedAvgCost,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Item &&
          other.id == this.id &&
          other.name == this.name &&
          other.category == this.category &&
          other.purchaseUnit == this.purchaseUnit &&
          other.stockUnit == this.stockUnit &&
          other.recipeUnit == this.recipeUnit &&
          other.edibleYieldPct == this.edibleYieldPct &&
          other.lowStockThreshold == this.lowStockThreshold &&
          other.currentStockQty == this.currentStockQty &&
          other.weightedAvgCost == this.weightedAvgCost);
}

class ItemsCompanion extends UpdateCompanion<Item> {
  final Value<int> id;
  final Value<String> name;
  final Value<ItemCategory> category;
  final Value<String> purchaseUnit;
  final Value<String> stockUnit;
  final Value<String> recipeUnit;
  final Value<double> edibleYieldPct;
  final Value<double> lowStockThreshold;
  final Value<double> currentStockQty;
  final Value<double> weightedAvgCost;
  const ItemsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.purchaseUnit = const Value.absent(),
    this.stockUnit = const Value.absent(),
    this.recipeUnit = const Value.absent(),
    this.edibleYieldPct = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.currentStockQty = const Value.absent(),
    this.weightedAvgCost = const Value.absent(),
  });
  ItemsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required ItemCategory category,
    required String purchaseUnit,
    required String stockUnit,
    required String recipeUnit,
    this.edibleYieldPct = const Value.absent(),
    this.lowStockThreshold = const Value.absent(),
    this.currentStockQty = const Value.absent(),
    this.weightedAvgCost = const Value.absent(),
  }) : name = Value(name),
       category = Value(category),
       purchaseUnit = Value(purchaseUnit),
       stockUnit = Value(stockUnit),
       recipeUnit = Value(recipeUnit);
  static Insertable<Item> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? purchaseUnit,
    Expression<String>? stockUnit,
    Expression<String>? recipeUnit,
    Expression<double>? edibleYieldPct,
    Expression<double>? lowStockThreshold,
    Expression<double>? currentStockQty,
    Expression<double>? weightedAvgCost,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (purchaseUnit != null) 'purchase_unit': purchaseUnit,
      if (stockUnit != null) 'stock_unit': stockUnit,
      if (recipeUnit != null) 'recipe_unit': recipeUnit,
      if (edibleYieldPct != null) 'edible_yield_pct': edibleYieldPct,
      if (lowStockThreshold != null) 'low_stock_threshold': lowStockThreshold,
      if (currentStockQty != null) 'current_stock_qty': currentStockQty,
      if (weightedAvgCost != null) 'weighted_avg_cost': weightedAvgCost,
    });
  }

  ItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<ItemCategory>? category,
    Value<String>? purchaseUnit,
    Value<String>? stockUnit,
    Value<String>? recipeUnit,
    Value<double>? edibleYieldPct,
    Value<double>? lowStockThreshold,
    Value<double>? currentStockQty,
    Value<double>? weightedAvgCost,
  }) {
    return ItemsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      purchaseUnit: purchaseUnit ?? this.purchaseUnit,
      stockUnit: stockUnit ?? this.stockUnit,
      recipeUnit: recipeUnit ?? this.recipeUnit,
      edibleYieldPct: edibleYieldPct ?? this.edibleYieldPct,
      lowStockThreshold: lowStockThreshold ?? this.lowStockThreshold,
      currentStockQty: currentStockQty ?? this.currentStockQty,
      weightedAvgCost: weightedAvgCost ?? this.weightedAvgCost,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>($ItemsTable.$convertercategory.toSql(category.value));
    }
    if (purchaseUnit.present) {
      map['purchase_unit'] = Variable<String>(purchaseUnit.value);
    }
    if (stockUnit.present) {
      map['stock_unit'] = Variable<String>(stockUnit.value);
    }
    if (recipeUnit.present) {
      map['recipe_unit'] = Variable<String>(recipeUnit.value);
    }
    if (edibleYieldPct.present) {
      map['edible_yield_pct'] = Variable<double>(edibleYieldPct.value);
    }
    if (lowStockThreshold.present) {
      map['low_stock_threshold'] = Variable<double>(lowStockThreshold.value);
    }
    if (currentStockQty.present) {
      map['current_stock_qty'] = Variable<double>(currentStockQty.value);
    }
    if (weightedAvgCost.present) {
      map['weighted_avg_cost'] = Variable<double>(weightedAvgCost.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ItemsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('purchaseUnit: $purchaseUnit, ')
          ..write('stockUnit: $stockUnit, ')
          ..write('recipeUnit: $recipeUnit, ')
          ..write('edibleYieldPct: $edibleYieldPct, ')
          ..write('lowStockThreshold: $lowStockThreshold, ')
          ..write('currentStockQty: $currentStockQty, ')
          ..write('weightedAvgCost: $weightedAvgCost')
          ..write(')'))
        .toString();
  }
}

class $UnitConversionsTable extends UnitConversions with TableInfo<$UnitConversionsTable, UnitConversion> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UnitConversionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES items (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _fromUnitMeta = const VerificationMeta('fromUnit');
  @override
  late final GeneratedColumn<String> fromUnit = GeneratedColumn<String>(
    'from_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _toUnitMeta = const VerificationMeta('toUnit');
  @override
  late final GeneratedColumn<String> toUnit = GeneratedColumn<String>(
    'to_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _conversionFactorMeta = const VerificationMeta('conversionFactor');
  @override
  late final GeneratedColumn<double> conversionFactor = GeneratedColumn<double>(
    'conversion_factor',
    aliasedName,
    false,
    check: () => ComparableExpr(conversionFactor).isBiggerThanValue(0),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, itemId, fromUnit, toUnit, conversionFactor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'unit_conversions';
  @override
  VerificationContext validateIntegrity(Insertable<UnitConversion> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('from_unit')) {
      context.handle(_fromUnitMeta, fromUnit.isAcceptableOrUnknown(data['from_unit']!, _fromUnitMeta));
    } else if (isInserting) {
      context.missing(_fromUnitMeta);
    }
    if (data.containsKey('to_unit')) {
      context.handle(_toUnitMeta, toUnit.isAcceptableOrUnknown(data['to_unit']!, _toUnitMeta));
    } else if (isInserting) {
      context.missing(_toUnitMeta);
    }
    if (data.containsKey('conversion_factor')) {
      context.handle(
        _conversionFactorMeta,
        conversionFactor.isAcceptableOrUnknown(data['conversion_factor']!, _conversionFactorMeta),
      );
    } else if (isInserting) {
      context.missing(_conversionFactorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {itemId, fromUnit, toUnit},
  ];
  @override
  UnitConversion map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UnitConversion(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      itemId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      fromUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}from_unit'])!,
      toUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}to_unit'])!,
      conversionFactor: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}conversion_factor'],
      )!,
    );
  }

  @override
  $UnitConversionsTable createAlias(String alias) {
    return $UnitConversionsTable(attachedDatabase, alias);
  }
}

class UnitConversion extends DataClass implements Insertable<UnitConversion> {
  final int id;
  final int itemId;
  final String fromUnit;
  final String toUnit;
  final double conversionFactor;
  const UnitConversion({
    required this.id,
    required this.itemId,
    required this.fromUnit,
    required this.toUnit,
    required this.conversionFactor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['from_unit'] = Variable<String>(fromUnit);
    map['to_unit'] = Variable<String>(toUnit);
    map['conversion_factor'] = Variable<double>(conversionFactor);
    return map;
  }

  UnitConversionsCompanion toCompanion(bool nullToAbsent) {
    return UnitConversionsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      fromUnit: Value(fromUnit),
      toUnit: Value(toUnit),
      conversionFactor: Value(conversionFactor),
    );
  }

  factory UnitConversion.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UnitConversion(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      fromUnit: serializer.fromJson<String>(json['fromUnit']),
      toUnit: serializer.fromJson<String>(json['toUnit']),
      conversionFactor: serializer.fromJson<double>(json['conversionFactor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'fromUnit': serializer.toJson<String>(fromUnit),
      'toUnit': serializer.toJson<String>(toUnit),
      'conversionFactor': serializer.toJson<double>(conversionFactor),
    };
  }

  UnitConversion copyWith({int? id, int? itemId, String? fromUnit, String? toUnit, double? conversionFactor}) =>
      UnitConversion(
        id: id ?? this.id,
        itemId: itemId ?? this.itemId,
        fromUnit: fromUnit ?? this.fromUnit,
        toUnit: toUnit ?? this.toUnit,
        conversionFactor: conversionFactor ?? this.conversionFactor,
      );
  UnitConversion copyWithCompanion(UnitConversionsCompanion data) {
    return UnitConversion(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      fromUnit: data.fromUnit.present ? data.fromUnit.value : this.fromUnit,
      toUnit: data.toUnit.present ? data.toUnit.value : this.toUnit,
      conversionFactor: data.conversionFactor.present ? data.conversionFactor.value : this.conversionFactor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UnitConversion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('fromUnit: $fromUnit, ')
          ..write('toUnit: $toUnit, ')
          ..write('conversionFactor: $conversionFactor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemId, fromUnit, toUnit, conversionFactor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UnitConversion &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.fromUnit == this.fromUnit &&
          other.toUnit == this.toUnit &&
          other.conversionFactor == this.conversionFactor);
}

class UnitConversionsCompanion extends UpdateCompanion<UnitConversion> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<String> fromUnit;
  final Value<String> toUnit;
  final Value<double> conversionFactor;
  const UnitConversionsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.fromUnit = const Value.absent(),
    this.toUnit = const Value.absent(),
    this.conversionFactor = const Value.absent(),
  });
  UnitConversionsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required String fromUnit,
    required String toUnit,
    required double conversionFactor,
  }) : itemId = Value(itemId),
       fromUnit = Value(fromUnit),
       toUnit = Value(toUnit),
       conversionFactor = Value(conversionFactor);
  static Insertable<UnitConversion> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? fromUnit,
    Expression<String>? toUnit,
    Expression<double>? conversionFactor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (fromUnit != null) 'from_unit': fromUnit,
      if (toUnit != null) 'to_unit': toUnit,
      if (conversionFactor != null) 'conversion_factor': conversionFactor,
    });
  }

  UnitConversionsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<String>? fromUnit,
    Value<String>? toUnit,
    Value<double>? conversionFactor,
  }) {
    return UnitConversionsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      fromUnit: fromUnit ?? this.fromUnit,
      toUnit: toUnit ?? this.toUnit,
      conversionFactor: conversionFactor ?? this.conversionFactor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (fromUnit.present) {
      map['from_unit'] = Variable<String>(fromUnit.value);
    }
    if (toUnit.present) {
      map['to_unit'] = Variable<String>(toUnit.value);
    }
    if (conversionFactor.present) {
      map['conversion_factor'] = Variable<double>(conversionFactor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UnitConversionsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('fromUnit: $fromUnit, ')
          ..write('toUnit: $toUnit, ')
          ..write('conversionFactor: $conversionFactor')
          ..write(')'))
        .toString();
  }
}

class $OpeningBalancesTable extends OpeningBalances with TableInfo<$OpeningBalancesTable, OpeningBalance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OpeningBalancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta('recordedAt');
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _openingCashPkrMeta = const VerificationMeta('openingCashPkr');
  @override
  late final GeneratedColumn<double> openingCashPkr = GeneratedColumn<double>(
    'opening_cash_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, recordedAt, openingCashPkr, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'opening_balances';
  @override
  VerificationContext validateIntegrity(Insertable<OpeningBalance> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recorded_at')) {
      context.handle(_recordedAtMeta, recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta));
    }
    if (data.containsKey('opening_cash_pkr')) {
      context.handle(
        _openingCashPkrMeta,
        openingCashPkr.isAcceptableOrUnknown(data['opening_cash_pkr']!, _openingCashPkrMeta),
      );
    } else if (isInserting) {
      context.missing(_openingCashPkrMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OpeningBalance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OpeningBalance(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recordedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}recorded_at'])!,
      openingCashPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}opening_cash_pkr'],
      )!,
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $OpeningBalancesTable createAlias(String alias) {
    return $OpeningBalancesTable(attachedDatabase, alias);
  }
}

class OpeningBalance extends DataClass implements Insertable<OpeningBalance> {
  final int id;
  final DateTime recordedAt;
  final double openingCashPkr;
  final String? notes;
  const OpeningBalance({required this.id, required this.recordedAt, required this.openingCashPkr, this.notes});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    map['opening_cash_pkr'] = Variable<double>(openingCashPkr);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  OpeningBalancesCompanion toCompanion(bool nullToAbsent) {
    return OpeningBalancesCompanion(
      id: Value(id),
      recordedAt: Value(recordedAt),
      openingCashPkr: Value(openingCashPkr),
      notes: notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory OpeningBalance.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OpeningBalance(
      id: serializer.fromJson<int>(json['id']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
      openingCashPkr: serializer.fromJson<double>(json['openingCashPkr']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
      'openingCashPkr': serializer.toJson<double>(openingCashPkr),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  OpeningBalance copyWith({
    int? id,
    DateTime? recordedAt,
    double? openingCashPkr,
    Value<String?> notes = const Value.absent(),
  }) => OpeningBalance(
    id: id ?? this.id,
    recordedAt: recordedAt ?? this.recordedAt,
    openingCashPkr: openingCashPkr ?? this.openingCashPkr,
    notes: notes.present ? notes.value : this.notes,
  );
  OpeningBalance copyWithCompanion(OpeningBalancesCompanion data) {
    return OpeningBalance(
      id: data.id.present ? data.id.value : this.id,
      recordedAt: data.recordedAt.present ? data.recordedAt.value : this.recordedAt,
      openingCashPkr: data.openingCashPkr.present ? data.openingCashPkr.value : this.openingCashPkr,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OpeningBalance(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('openingCashPkr: $openingCashPkr, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recordedAt, openingCashPkr, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OpeningBalance &&
          other.id == this.id &&
          other.recordedAt == this.recordedAt &&
          other.openingCashPkr == this.openingCashPkr &&
          other.notes == this.notes);
}

class OpeningBalancesCompanion extends UpdateCompanion<OpeningBalance> {
  final Value<int> id;
  final Value<DateTime> recordedAt;
  final Value<double> openingCashPkr;
  final Value<String?> notes;
  const OpeningBalancesCompanion({
    this.id = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.openingCashPkr = const Value.absent(),
    this.notes = const Value.absent(),
  });
  OpeningBalancesCompanion.insert({
    this.id = const Value.absent(),
    this.recordedAt = const Value.absent(),
    required double openingCashPkr,
    this.notes = const Value.absent(),
  }) : openingCashPkr = Value(openingCashPkr);
  static Insertable<OpeningBalance> custom({
    Expression<int>? id,
    Expression<DateTime>? recordedAt,
    Expression<double>? openingCashPkr,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (openingCashPkr != null) 'opening_cash_pkr': openingCashPkr,
      if (notes != null) 'notes': notes,
    });
  }

  OpeningBalancesCompanion copyWith({
    Value<int>? id,
    Value<DateTime>? recordedAt,
    Value<double>? openingCashPkr,
    Value<String?>? notes,
  }) {
    return OpeningBalancesCompanion(
      id: id ?? this.id,
      recordedAt: recordedAt ?? this.recordedAt,
      openingCashPkr: openingCashPkr ?? this.openingCashPkr,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (openingCashPkr.present) {
      map['opening_cash_pkr'] = Variable<double>(openingCashPkr.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OpeningBalancesCompanion(')
          ..write('id: $id, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('openingCashPkr: $openingCashPkr, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $StockMovementsTable extends StockMovements with TableInfo<$StockMovementsTable, StockMovement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockMovementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES items (id)'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<MovementType, String> movementType = GeneratedColumn<String>(
    'movement_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<MovementType>($StockMovementsTable.$convertermovementType);
  static const VerificationMeta _qtyInStockUnitMeta = const VerificationMeta('qtyInStockUnit');
  @override
  late final GeneratedColumn<double> qtyInStockUnit = GeneratedColumn<double>(
    'qty_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostMeta = const VerificationMeta('unitCost');
  @override
  late final GeneratedColumn<double> unitCost = GeneratedColumn<double>(
    'unit_cost',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, itemId, movementType, qtyInStockUnit, unitCost, reason, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_movements';
  @override
  VerificationContext validateIntegrity(Insertable<StockMovement> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('qty_in_stock_unit')) {
      context.handle(
        _qtyInStockUnitMeta,
        qtyInStockUnit.isAcceptableOrUnknown(data['qty_in_stock_unit']!, _qtyInStockUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyInStockUnitMeta);
    }
    if (data.containsKey('unit_cost')) {
      context.handle(_unitCostMeta, unitCost.isAcceptableOrUnknown(data['unit_cost']!, _unitCostMeta));
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta, reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockMovement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockMovement(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      itemId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      movementType: $StockMovementsTable.$convertermovementType.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}movement_type'])!,
      ),
      qtyInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty_in_stock_unit'],
      )!,
      unitCost: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}unit_cost'])!,
      reason: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}reason']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $StockMovementsTable createAlias(String alias) {
    return $StockMovementsTable(attachedDatabase, alias);
  }

  static TypeConverter<MovementType, String> $convertermovementType = const MovementTypeConverter();
}

class StockMovement extends DataClass implements Insertable<StockMovement> {
  final int id;
  final int itemId;
  final MovementType movementType;
  final double qtyInStockUnit;
  final double unitCost;
  final String? reason;
  final DateTime createdAt;
  const StockMovement({
    required this.id,
    required this.itemId,
    required this.movementType,
    required this.qtyInStockUnit,
    required this.unitCost,
    this.reason,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    {
      map['movement_type'] = Variable<String>($StockMovementsTable.$convertermovementType.toSql(movementType));
    }
    map['qty_in_stock_unit'] = Variable<double>(qtyInStockUnit);
    map['unit_cost'] = Variable<double>(unitCost);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  StockMovementsCompanion toCompanion(bool nullToAbsent) {
    return StockMovementsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      movementType: Value(movementType),
      qtyInStockUnit: Value(qtyInStockUnit),
      unitCost: Value(unitCost),
      reason: reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      createdAt: Value(createdAt),
    );
  }

  factory StockMovement.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockMovement(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      movementType: serializer.fromJson<MovementType>(json['movementType']),
      qtyInStockUnit: serializer.fromJson<double>(json['qtyInStockUnit']),
      unitCost: serializer.fromJson<double>(json['unitCost']),
      reason: serializer.fromJson<String?>(json['reason']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'movementType': serializer.toJson<MovementType>(movementType),
      'qtyInStockUnit': serializer.toJson<double>(qtyInStockUnit),
      'unitCost': serializer.toJson<double>(unitCost),
      'reason': serializer.toJson<String?>(reason),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  StockMovement copyWith({
    int? id,
    int? itemId,
    MovementType? movementType,
    double? qtyInStockUnit,
    double? unitCost,
    Value<String?> reason = const Value.absent(),
    DateTime? createdAt,
  }) => StockMovement(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    movementType: movementType ?? this.movementType,
    qtyInStockUnit: qtyInStockUnit ?? this.qtyInStockUnit,
    unitCost: unitCost ?? this.unitCost,
    reason: reason.present ? reason.value : this.reason,
    createdAt: createdAt ?? this.createdAt,
  );
  StockMovement copyWithCompanion(StockMovementsCompanion data) {
    return StockMovement(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      movementType: data.movementType.present ? data.movementType.value : this.movementType,
      qtyInStockUnit: data.qtyInStockUnit.present ? data.qtyInStockUnit.value : this.qtyInStockUnit,
      unitCost: data.unitCost.present ? data.unitCost.value : this.unitCost,
      reason: data.reason.present ? data.reason.value : this.reason,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockMovement(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('movementType: $movementType, ')
          ..write('qtyInStockUnit: $qtyInStockUnit, ')
          ..write('unitCost: $unitCost, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, itemId, movementType, qtyInStockUnit, unitCost, reason, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockMovement &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.movementType == this.movementType &&
          other.qtyInStockUnit == this.qtyInStockUnit &&
          other.unitCost == this.unitCost &&
          other.reason == this.reason &&
          other.createdAt == this.createdAt);
}

class StockMovementsCompanion extends UpdateCompanion<StockMovement> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<MovementType> movementType;
  final Value<double> qtyInStockUnit;
  final Value<double> unitCost;
  final Value<String?> reason;
  final Value<DateTime> createdAt;
  const StockMovementsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.movementType = const Value.absent(),
    this.qtyInStockUnit = const Value.absent(),
    this.unitCost = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  StockMovementsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required MovementType movementType,
    required double qtyInStockUnit,
    this.unitCost = const Value.absent(),
    this.reason = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : itemId = Value(itemId),
       movementType = Value(movementType),
       qtyInStockUnit = Value(qtyInStockUnit);
  static Insertable<StockMovement> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<String>? movementType,
    Expression<double>? qtyInStockUnit,
    Expression<double>? unitCost,
    Expression<String>? reason,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (movementType != null) 'movement_type': movementType,
      if (qtyInStockUnit != null) 'qty_in_stock_unit': qtyInStockUnit,
      if (unitCost != null) 'unit_cost': unitCost,
      if (reason != null) 'reason': reason,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  StockMovementsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<MovementType>? movementType,
    Value<double>? qtyInStockUnit,
    Value<double>? unitCost,
    Value<String?>? reason,
    Value<DateTime>? createdAt,
  }) {
    return StockMovementsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      movementType: movementType ?? this.movementType,
      qtyInStockUnit: qtyInStockUnit ?? this.qtyInStockUnit,
      unitCost: unitCost ?? this.unitCost,
      reason: reason ?? this.reason,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (movementType.present) {
      map['movement_type'] = Variable<String>($StockMovementsTable.$convertermovementType.toSql(movementType.value));
    }
    if (qtyInStockUnit.present) {
      map['qty_in_stock_unit'] = Variable<double>(qtyInStockUnit.value);
    }
    if (unitCost.present) {
      map['unit_cost'] = Variable<double>(unitCost.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockMovementsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('movementType: $movementType, ')
          ..write('qtyInStockUnit: $qtyInStockUnit, ')
          ..write('unitCost: $unitCost, ')
          ..write('reason: $reason, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PurchaseLotsTable extends PurchaseLots with TableInfo<$PurchaseLotsTable, PurchaseLot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseLotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES items (id)'),
  );
  static const VerificationMeta _qtyInPurchaseUnitMeta = const VerificationMeta('qtyInPurchaseUnit');
  @override
  late final GeneratedColumn<double> qtyInPurchaseUnit = GeneratedColumn<double>(
    'qty_in_purchase_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseUnitMeta = const VerificationMeta('purchaseUnit');
  @override
  late final GeneratedColumn<String> purchaseUnit = GeneratedColumn<String>(
    'purchase_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyInStockUnitMeta = const VerificationMeta('qtyInStockUnit');
  @override
  late final GeneratedColumn<double> qtyInStockUnit = GeneratedColumn<double>(
    'qty_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _remainingQtyInStockUnitMeta = const VerificationMeta('remainingQtyInStockUnit');
  @override
  late final GeneratedColumn<double> remainingQtyInStockUnit = GeneratedColumn<double>(
    'remaining_qty_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalCostPkrMeta = const VerificationMeta('totalCostPkr');
  @override
  late final GeneratedColumn<double> totalCostPkr = GeneratedColumn<double>(
    'total_cost_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostInStockUnitMeta = const VerificationMeta('unitCostInStockUnit');
  @override
  late final GeneratedColumn<double> unitCostInStockUnit = GeneratedColumn<double>(
    'unit_cost_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierNameMeta = const VerificationMeta('supplierName');
  @override
  late final GeneratedColumn<String> supplierName = GeneratedColumn<String>(
    'supplier_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _purchasedAtMeta = const VerificationMeta('purchasedAt');
  @override
  late final GeneratedColumn<DateTime> purchasedAt = GeneratedColumn<DateTime>(
    'purchased_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    qtyInPurchaseUnit,
    purchaseUnit,
    qtyInStockUnit,
    remainingQtyInStockUnit,
    totalCostPkr,
    unitCostInStockUnit,
    supplierName,
    purchasedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_lots';
  @override
  VerificationContext validateIntegrity(Insertable<PurchaseLot> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('qty_in_purchase_unit')) {
      context.handle(
        _qtyInPurchaseUnitMeta,
        qtyInPurchaseUnit.isAcceptableOrUnknown(data['qty_in_purchase_unit']!, _qtyInPurchaseUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyInPurchaseUnitMeta);
    }
    if (data.containsKey('purchase_unit')) {
      context.handle(_purchaseUnitMeta, purchaseUnit.isAcceptableOrUnknown(data['purchase_unit']!, _purchaseUnitMeta));
    } else if (isInserting) {
      context.missing(_purchaseUnitMeta);
    }
    if (data.containsKey('qty_in_stock_unit')) {
      context.handle(
        _qtyInStockUnitMeta,
        qtyInStockUnit.isAcceptableOrUnknown(data['qty_in_stock_unit']!, _qtyInStockUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyInStockUnitMeta);
    }
    if (data.containsKey('remaining_qty_in_stock_unit')) {
      context.handle(
        _remainingQtyInStockUnitMeta,
        remainingQtyInStockUnit.isAcceptableOrUnknown(
          data['remaining_qty_in_stock_unit']!,
          _remainingQtyInStockUnitMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_remainingQtyInStockUnitMeta);
    }
    if (data.containsKey('total_cost_pkr')) {
      context.handle(_totalCostPkrMeta, totalCostPkr.isAcceptableOrUnknown(data['total_cost_pkr']!, _totalCostPkrMeta));
    } else if (isInserting) {
      context.missing(_totalCostPkrMeta);
    }
    if (data.containsKey('unit_cost_in_stock_unit')) {
      context.handle(
        _unitCostInStockUnitMeta,
        unitCostInStockUnit.isAcceptableOrUnknown(data['unit_cost_in_stock_unit']!, _unitCostInStockUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_unitCostInStockUnitMeta);
    }
    if (data.containsKey('supplier_name')) {
      context.handle(_supplierNameMeta, supplierName.isAcceptableOrUnknown(data['supplier_name']!, _supplierNameMeta));
    }
    if (data.containsKey('purchased_at')) {
      context.handle(_purchasedAtMeta, purchasedAt.isAcceptableOrUnknown(data['purchased_at']!, _purchasedAtMeta));
    } else if (isInserting) {
      context.missing(_purchasedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseLot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseLot(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      itemId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      qtyInPurchaseUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty_in_purchase_unit'],
      )!,
      purchaseUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}purchase_unit'])!,
      qtyInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}qty_in_stock_unit'],
      )!,
      remainingQtyInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}remaining_qty_in_stock_unit'],
      )!,
      totalCostPkr: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}total_cost_pkr'])!,
      unitCostInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_cost_in_stock_unit'],
      )!,
      supplierName: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}supplier_name']),
      purchasedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}purchased_at'])!,
    );
  }

  @override
  $PurchaseLotsTable createAlias(String alias) {
    return $PurchaseLotsTable(attachedDatabase, alias);
  }
}

class PurchaseLot extends DataClass implements Insertable<PurchaseLot> {
  final int id;
  final int itemId;
  final double qtyInPurchaseUnit;
  final String purchaseUnit;
  final double qtyInStockUnit;
  final double remainingQtyInStockUnit;
  final double totalCostPkr;
  final double unitCostInStockUnit;
  final String? supplierName;
  final DateTime purchasedAt;
  const PurchaseLot({
    required this.id,
    required this.itemId,
    required this.qtyInPurchaseUnit,
    required this.purchaseUnit,
    required this.qtyInStockUnit,
    required this.remainingQtyInStockUnit,
    required this.totalCostPkr,
    required this.unitCostInStockUnit,
    this.supplierName,
    required this.purchasedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['qty_in_purchase_unit'] = Variable<double>(qtyInPurchaseUnit);
    map['purchase_unit'] = Variable<String>(purchaseUnit);
    map['qty_in_stock_unit'] = Variable<double>(qtyInStockUnit);
    map['remaining_qty_in_stock_unit'] = Variable<double>(remainingQtyInStockUnit);
    map['total_cost_pkr'] = Variable<double>(totalCostPkr);
    map['unit_cost_in_stock_unit'] = Variable<double>(unitCostInStockUnit);
    if (!nullToAbsent || supplierName != null) {
      map['supplier_name'] = Variable<String>(supplierName);
    }
    map['purchased_at'] = Variable<DateTime>(purchasedAt);
    return map;
  }

  PurchaseLotsCompanion toCompanion(bool nullToAbsent) {
    return PurchaseLotsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      qtyInPurchaseUnit: Value(qtyInPurchaseUnit),
      purchaseUnit: Value(purchaseUnit),
      qtyInStockUnit: Value(qtyInStockUnit),
      remainingQtyInStockUnit: Value(remainingQtyInStockUnit),
      totalCostPkr: Value(totalCostPkr),
      unitCostInStockUnit: Value(unitCostInStockUnit),
      supplierName: supplierName == null && nullToAbsent ? const Value.absent() : Value(supplierName),
      purchasedAt: Value(purchasedAt),
    );
  }

  factory PurchaseLot.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseLot(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      qtyInPurchaseUnit: serializer.fromJson<double>(json['qtyInPurchaseUnit']),
      purchaseUnit: serializer.fromJson<String>(json['purchaseUnit']),
      qtyInStockUnit: serializer.fromJson<double>(json['qtyInStockUnit']),
      remainingQtyInStockUnit: serializer.fromJson<double>(json['remainingQtyInStockUnit']),
      totalCostPkr: serializer.fromJson<double>(json['totalCostPkr']),
      unitCostInStockUnit: serializer.fromJson<double>(json['unitCostInStockUnit']),
      supplierName: serializer.fromJson<String?>(json['supplierName']),
      purchasedAt: serializer.fromJson<DateTime>(json['purchasedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'qtyInPurchaseUnit': serializer.toJson<double>(qtyInPurchaseUnit),
      'purchaseUnit': serializer.toJson<String>(purchaseUnit),
      'qtyInStockUnit': serializer.toJson<double>(qtyInStockUnit),
      'remainingQtyInStockUnit': serializer.toJson<double>(remainingQtyInStockUnit),
      'totalCostPkr': serializer.toJson<double>(totalCostPkr),
      'unitCostInStockUnit': serializer.toJson<double>(unitCostInStockUnit),
      'supplierName': serializer.toJson<String?>(supplierName),
      'purchasedAt': serializer.toJson<DateTime>(purchasedAt),
    };
  }

  PurchaseLot copyWith({
    int? id,
    int? itemId,
    double? qtyInPurchaseUnit,
    String? purchaseUnit,
    double? qtyInStockUnit,
    double? remainingQtyInStockUnit,
    double? totalCostPkr,
    double? unitCostInStockUnit,
    Value<String?> supplierName = const Value.absent(),
    DateTime? purchasedAt,
  }) => PurchaseLot(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    qtyInPurchaseUnit: qtyInPurchaseUnit ?? this.qtyInPurchaseUnit,
    purchaseUnit: purchaseUnit ?? this.purchaseUnit,
    qtyInStockUnit: qtyInStockUnit ?? this.qtyInStockUnit,
    remainingQtyInStockUnit: remainingQtyInStockUnit ?? this.remainingQtyInStockUnit,
    totalCostPkr: totalCostPkr ?? this.totalCostPkr,
    unitCostInStockUnit: unitCostInStockUnit ?? this.unitCostInStockUnit,
    supplierName: supplierName.present ? supplierName.value : this.supplierName,
    purchasedAt: purchasedAt ?? this.purchasedAt,
  );
  PurchaseLot copyWithCompanion(PurchaseLotsCompanion data) {
    return PurchaseLot(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      qtyInPurchaseUnit: data.qtyInPurchaseUnit.present ? data.qtyInPurchaseUnit.value : this.qtyInPurchaseUnit,
      purchaseUnit: data.purchaseUnit.present ? data.purchaseUnit.value : this.purchaseUnit,
      qtyInStockUnit: data.qtyInStockUnit.present ? data.qtyInStockUnit.value : this.qtyInStockUnit,
      remainingQtyInStockUnit: data.remainingQtyInStockUnit.present
          ? data.remainingQtyInStockUnit.value
          : this.remainingQtyInStockUnit,
      totalCostPkr: data.totalCostPkr.present ? data.totalCostPkr.value : this.totalCostPkr,
      unitCostInStockUnit: data.unitCostInStockUnit.present ? data.unitCostInStockUnit.value : this.unitCostInStockUnit,
      supplierName: data.supplierName.present ? data.supplierName.value : this.supplierName,
      purchasedAt: data.purchasedAt.present ? data.purchasedAt.value : this.purchasedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseLot(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('qtyInPurchaseUnit: $qtyInPurchaseUnit, ')
          ..write('purchaseUnit: $purchaseUnit, ')
          ..write('qtyInStockUnit: $qtyInStockUnit, ')
          ..write('remainingQtyInStockUnit: $remainingQtyInStockUnit, ')
          ..write('totalCostPkr: $totalCostPkr, ')
          ..write('unitCostInStockUnit: $unitCostInStockUnit, ')
          ..write('supplierName: $supplierName, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    qtyInPurchaseUnit,
    purchaseUnit,
    qtyInStockUnit,
    remainingQtyInStockUnit,
    totalCostPkr,
    unitCostInStockUnit,
    supplierName,
    purchasedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseLot &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.qtyInPurchaseUnit == this.qtyInPurchaseUnit &&
          other.purchaseUnit == this.purchaseUnit &&
          other.qtyInStockUnit == this.qtyInStockUnit &&
          other.remainingQtyInStockUnit == this.remainingQtyInStockUnit &&
          other.totalCostPkr == this.totalCostPkr &&
          other.unitCostInStockUnit == this.unitCostInStockUnit &&
          other.supplierName == this.supplierName &&
          other.purchasedAt == this.purchasedAt);
}

class PurchaseLotsCompanion extends UpdateCompanion<PurchaseLot> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<double> qtyInPurchaseUnit;
  final Value<String> purchaseUnit;
  final Value<double> qtyInStockUnit;
  final Value<double> remainingQtyInStockUnit;
  final Value<double> totalCostPkr;
  final Value<double> unitCostInStockUnit;
  final Value<String?> supplierName;
  final Value<DateTime> purchasedAt;
  const PurchaseLotsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.qtyInPurchaseUnit = const Value.absent(),
    this.purchaseUnit = const Value.absent(),
    this.qtyInStockUnit = const Value.absent(),
    this.remainingQtyInStockUnit = const Value.absent(),
    this.totalCostPkr = const Value.absent(),
    this.unitCostInStockUnit = const Value.absent(),
    this.supplierName = const Value.absent(),
    this.purchasedAt = const Value.absent(),
  });
  PurchaseLotsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required double qtyInPurchaseUnit,
    required String purchaseUnit,
    required double qtyInStockUnit,
    required double remainingQtyInStockUnit,
    required double totalCostPkr,
    required double unitCostInStockUnit,
    this.supplierName = const Value.absent(),
    required DateTime purchasedAt,
  }) : itemId = Value(itemId),
       qtyInPurchaseUnit = Value(qtyInPurchaseUnit),
       purchaseUnit = Value(purchaseUnit),
       qtyInStockUnit = Value(qtyInStockUnit),
       remainingQtyInStockUnit = Value(remainingQtyInStockUnit),
       totalCostPkr = Value(totalCostPkr),
       unitCostInStockUnit = Value(unitCostInStockUnit),
       purchasedAt = Value(purchasedAt);
  static Insertable<PurchaseLot> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<double>? qtyInPurchaseUnit,
    Expression<String>? purchaseUnit,
    Expression<double>? qtyInStockUnit,
    Expression<double>? remainingQtyInStockUnit,
    Expression<double>? totalCostPkr,
    Expression<double>? unitCostInStockUnit,
    Expression<String>? supplierName,
    Expression<DateTime>? purchasedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (qtyInPurchaseUnit != null) 'qty_in_purchase_unit': qtyInPurchaseUnit,
      if (purchaseUnit != null) 'purchase_unit': purchaseUnit,
      if (qtyInStockUnit != null) 'qty_in_stock_unit': qtyInStockUnit,
      if (remainingQtyInStockUnit != null) 'remaining_qty_in_stock_unit': remainingQtyInStockUnit,
      if (totalCostPkr != null) 'total_cost_pkr': totalCostPkr,
      if (unitCostInStockUnit != null) 'unit_cost_in_stock_unit': unitCostInStockUnit,
      if (supplierName != null) 'supplier_name': supplierName,
      if (purchasedAt != null) 'purchased_at': purchasedAt,
    });
  }

  PurchaseLotsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<double>? qtyInPurchaseUnit,
    Value<String>? purchaseUnit,
    Value<double>? qtyInStockUnit,
    Value<double>? remainingQtyInStockUnit,
    Value<double>? totalCostPkr,
    Value<double>? unitCostInStockUnit,
    Value<String?>? supplierName,
    Value<DateTime>? purchasedAt,
  }) {
    return PurchaseLotsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      qtyInPurchaseUnit: qtyInPurchaseUnit ?? this.qtyInPurchaseUnit,
      purchaseUnit: purchaseUnit ?? this.purchaseUnit,
      qtyInStockUnit: qtyInStockUnit ?? this.qtyInStockUnit,
      remainingQtyInStockUnit: remainingQtyInStockUnit ?? this.remainingQtyInStockUnit,
      totalCostPkr: totalCostPkr ?? this.totalCostPkr,
      unitCostInStockUnit: unitCostInStockUnit ?? this.unitCostInStockUnit,
      supplierName: supplierName ?? this.supplierName,
      purchasedAt: purchasedAt ?? this.purchasedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (qtyInPurchaseUnit.present) {
      map['qty_in_purchase_unit'] = Variable<double>(qtyInPurchaseUnit.value);
    }
    if (purchaseUnit.present) {
      map['purchase_unit'] = Variable<String>(purchaseUnit.value);
    }
    if (qtyInStockUnit.present) {
      map['qty_in_stock_unit'] = Variable<double>(qtyInStockUnit.value);
    }
    if (remainingQtyInStockUnit.present) {
      map['remaining_qty_in_stock_unit'] = Variable<double>(remainingQtyInStockUnit.value);
    }
    if (totalCostPkr.present) {
      map['total_cost_pkr'] = Variable<double>(totalCostPkr.value);
    }
    if (unitCostInStockUnit.present) {
      map['unit_cost_in_stock_unit'] = Variable<double>(unitCostInStockUnit.value);
    }
    if (supplierName.present) {
      map['supplier_name'] = Variable<String>(supplierName.value);
    }
    if (purchasedAt.present) {
      map['purchased_at'] = Variable<DateTime>(purchasedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseLotsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('qtyInPurchaseUnit: $qtyInPurchaseUnit, ')
          ..write('purchaseUnit: $purchaseUnit, ')
          ..write('qtyInStockUnit: $qtyInStockUnit, ')
          ..write('remainingQtyInStockUnit: $remainingQtyInStockUnit, ')
          ..write('totalCostPkr: $totalCostPkr, ')
          ..write('unitCostInStockUnit: $unitCostInStockUnit, ')
          ..write('supplierName: $supplierName, ')
          ..write('purchasedAt: $purchasedAt')
          ..write(')'))
        .toString();
  }
}

class $RecipesTable extends Recipes with TableInfo<$RecipesTable, Recipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _standardBatchYieldMeta = const VerificationMeta('standardBatchYield');
  @override
  late final GeneratedColumn<double> standardBatchYield = GeneratedColumn<double>(
    'standard_batch_yield',
    aliasedName,
    false,
    check: () => ComparableExpr(standardBatchYield).isBiggerThanValue(0),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sellingPricePkrMeta = const VerificationMeta('sellingPricePkr');
  @override
  late final GeneratedColumn<double> sellingPricePkr = GeneratedColumn<double>(
    'selling_price_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<OverheadMode?, String> overheadMode = GeneratedColumn<String>(
    'overhead_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<OverheadMode?>($RecipesTable.$converteroverheadModen);
  static const VerificationMeta _overheadValueMeta = const VerificationMeta('overheadValue');
  @override
  late final GeneratedColumn<double> overheadValue = GeneratedColumn<double>(
    'overhead_value',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kitchenHoursPerBatchMeta = const VerificationMeta('kitchenHoursPerBatch');
  @override
  late final GeneratedColumn<double> kitchenHoursPerBatch = GeneratedColumn<double>(
    'kitchen_hours_per_batch',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _wastageAllowancePctMeta = const VerificationMeta('wastageAllowancePct');
  @override
  late final GeneratedColumn<double> wastageAllowancePct = GeneratedColumn<double>(
    'wastage_allowance_pct',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    standardBatchYield,
    sellingPricePkr,
    overheadMode,
    overheadValue,
    kitchenHoursPerBatch,
    wastageAllowancePct,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipes';
  @override
  VerificationContext validateIntegrity(Insertable<Recipe> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('standard_batch_yield')) {
      context.handle(
        _standardBatchYieldMeta,
        standardBatchYield.isAcceptableOrUnknown(data['standard_batch_yield']!, _standardBatchYieldMeta),
      );
    } else if (isInserting) {
      context.missing(_standardBatchYieldMeta);
    }
    if (data.containsKey('selling_price_pkr')) {
      context.handle(
        _sellingPricePkrMeta,
        sellingPricePkr.isAcceptableOrUnknown(data['selling_price_pkr']!, _sellingPricePkrMeta),
      );
    }
    if (data.containsKey('overhead_value')) {
      context.handle(
        _overheadValueMeta,
        overheadValue.isAcceptableOrUnknown(data['overhead_value']!, _overheadValueMeta),
      );
    }
    if (data.containsKey('kitchen_hours_per_batch')) {
      context.handle(
        _kitchenHoursPerBatchMeta,
        kitchenHoursPerBatch.isAcceptableOrUnknown(data['kitchen_hours_per_batch']!, _kitchenHoursPerBatchMeta),
      );
    }
    if (data.containsKey('wastage_allowance_pct')) {
      context.handle(
        _wastageAllowancePctMeta,
        wastageAllowancePct.isAcceptableOrUnknown(data['wastage_allowance_pct']!, _wastageAllowancePctMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Recipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Recipe(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      standardBatchYield: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}standard_batch_yield'],
      )!,
      sellingPricePkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}selling_price_pkr'],
      )!,
      overheadMode: $RecipesTable.$converteroverheadModen.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}overhead_mode']),
      ),
      overheadValue: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}overhead_value']),
      kitchenHoursPerBatch: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kitchen_hours_per_batch'],
      )!,
      wastageAllowancePct: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}wastage_allowance_pct'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $RecipesTable createAlias(String alias) {
    return $RecipesTable(attachedDatabase, alias);
  }

  static TypeConverter<OverheadMode, String> $converteroverheadMode = const OverheadModeConverter();
  static TypeConverter<OverheadMode?, String?> $converteroverheadModen = NullAwareTypeConverter.wrap(
    $converteroverheadMode,
  );
}

class Recipe extends DataClass implements Insertable<Recipe> {
  final int id;
  final String name;
  final double standardBatchYield;
  final double sellingPricePkr;
  final OverheadMode? overheadMode;
  final double? overheadValue;
  final double kitchenHoursPerBatch;
  final double wastageAllowancePct;
  final DateTime updatedAt;
  const Recipe({
    required this.id,
    required this.name,
    required this.standardBatchYield,
    required this.sellingPricePkr,
    this.overheadMode,
    this.overheadValue,
    required this.kitchenHoursPerBatch,
    required this.wastageAllowancePct,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['standard_batch_yield'] = Variable<double>(standardBatchYield);
    map['selling_price_pkr'] = Variable<double>(sellingPricePkr);
    if (!nullToAbsent || overheadMode != null) {
      map['overhead_mode'] = Variable<String>($RecipesTable.$converteroverheadModen.toSql(overheadMode));
    }
    if (!nullToAbsent || overheadValue != null) {
      map['overhead_value'] = Variable<double>(overheadValue);
    }
    map['kitchen_hours_per_batch'] = Variable<double>(kitchenHoursPerBatch);
    map['wastage_allowance_pct'] = Variable<double>(wastageAllowancePct);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  RecipesCompanion toCompanion(bool nullToAbsent) {
    return RecipesCompanion(
      id: Value(id),
      name: Value(name),
      standardBatchYield: Value(standardBatchYield),
      sellingPricePkr: Value(sellingPricePkr),
      overheadMode: overheadMode == null && nullToAbsent ? const Value.absent() : Value(overheadMode),
      overheadValue: overheadValue == null && nullToAbsent ? const Value.absent() : Value(overheadValue),
      kitchenHoursPerBatch: Value(kitchenHoursPerBatch),
      wastageAllowancePct: Value(wastageAllowancePct),
      updatedAt: Value(updatedAt),
    );
  }

  factory Recipe.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Recipe(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      standardBatchYield: serializer.fromJson<double>(json['standardBatchYield']),
      sellingPricePkr: serializer.fromJson<double>(json['sellingPricePkr']),
      overheadMode: serializer.fromJson<OverheadMode?>(json['overheadMode']),
      overheadValue: serializer.fromJson<double?>(json['overheadValue']),
      kitchenHoursPerBatch: serializer.fromJson<double>(json['kitchenHoursPerBatch']),
      wastageAllowancePct: serializer.fromJson<double>(json['wastageAllowancePct']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'standardBatchYield': serializer.toJson<double>(standardBatchYield),
      'sellingPricePkr': serializer.toJson<double>(sellingPricePkr),
      'overheadMode': serializer.toJson<OverheadMode?>(overheadMode),
      'overheadValue': serializer.toJson<double?>(overheadValue),
      'kitchenHoursPerBatch': serializer.toJson<double>(kitchenHoursPerBatch),
      'wastageAllowancePct': serializer.toJson<double>(wastageAllowancePct),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  Recipe copyWith({
    int? id,
    String? name,
    double? standardBatchYield,
    double? sellingPricePkr,
    Value<OverheadMode?> overheadMode = const Value.absent(),
    Value<double?> overheadValue = const Value.absent(),
    double? kitchenHoursPerBatch,
    double? wastageAllowancePct,
    DateTime? updatedAt,
  }) => Recipe(
    id: id ?? this.id,
    name: name ?? this.name,
    standardBatchYield: standardBatchYield ?? this.standardBatchYield,
    sellingPricePkr: sellingPricePkr ?? this.sellingPricePkr,
    overheadMode: overheadMode.present ? overheadMode.value : this.overheadMode,
    overheadValue: overheadValue.present ? overheadValue.value : this.overheadValue,
    kitchenHoursPerBatch: kitchenHoursPerBatch ?? this.kitchenHoursPerBatch,
    wastageAllowancePct: wastageAllowancePct ?? this.wastageAllowancePct,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Recipe copyWithCompanion(RecipesCompanion data) {
    return Recipe(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      standardBatchYield: data.standardBatchYield.present ? data.standardBatchYield.value : this.standardBatchYield,
      sellingPricePkr: data.sellingPricePkr.present ? data.sellingPricePkr.value : this.sellingPricePkr,
      overheadMode: data.overheadMode.present ? data.overheadMode.value : this.overheadMode,
      overheadValue: data.overheadValue.present ? data.overheadValue.value : this.overheadValue,
      kitchenHoursPerBatch: data.kitchenHoursPerBatch.present
          ? data.kitchenHoursPerBatch.value
          : this.kitchenHoursPerBatch,
      wastageAllowancePct: data.wastageAllowancePct.present ? data.wastageAllowancePct.value : this.wastageAllowancePct,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Recipe(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('standardBatchYield: $standardBatchYield, ')
          ..write('sellingPricePkr: $sellingPricePkr, ')
          ..write('overheadMode: $overheadMode, ')
          ..write('overheadValue: $overheadValue, ')
          ..write('kitchenHoursPerBatch: $kitchenHoursPerBatch, ')
          ..write('wastageAllowancePct: $wastageAllowancePct, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    standardBatchYield,
    sellingPricePkr,
    overheadMode,
    overheadValue,
    kitchenHoursPerBatch,
    wastageAllowancePct,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Recipe &&
          other.id == this.id &&
          other.name == this.name &&
          other.standardBatchYield == this.standardBatchYield &&
          other.sellingPricePkr == this.sellingPricePkr &&
          other.overheadMode == this.overheadMode &&
          other.overheadValue == this.overheadValue &&
          other.kitchenHoursPerBatch == this.kitchenHoursPerBatch &&
          other.wastageAllowancePct == this.wastageAllowancePct &&
          other.updatedAt == this.updatedAt);
}

class RecipesCompanion extends UpdateCompanion<Recipe> {
  final Value<int> id;
  final Value<String> name;
  final Value<double> standardBatchYield;
  final Value<double> sellingPricePkr;
  final Value<OverheadMode?> overheadMode;
  final Value<double?> overheadValue;
  final Value<double> kitchenHoursPerBatch;
  final Value<double> wastageAllowancePct;
  final Value<DateTime> updatedAt;
  const RecipesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.standardBatchYield = const Value.absent(),
    this.sellingPricePkr = const Value.absent(),
    this.overheadMode = const Value.absent(),
    this.overheadValue = const Value.absent(),
    this.kitchenHoursPerBatch = const Value.absent(),
    this.wastageAllowancePct = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  RecipesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required double standardBatchYield,
    this.sellingPricePkr = const Value.absent(),
    this.overheadMode = const Value.absent(),
    this.overheadValue = const Value.absent(),
    this.kitchenHoursPerBatch = const Value.absent(),
    this.wastageAllowancePct = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : name = Value(name),
       standardBatchYield = Value(standardBatchYield);
  static Insertable<Recipe> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<double>? standardBatchYield,
    Expression<double>? sellingPricePkr,
    Expression<String>? overheadMode,
    Expression<double>? overheadValue,
    Expression<double>? kitchenHoursPerBatch,
    Expression<double>? wastageAllowancePct,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (standardBatchYield != null) 'standard_batch_yield': standardBatchYield,
      if (sellingPricePkr != null) 'selling_price_pkr': sellingPricePkr,
      if (overheadMode != null) 'overhead_mode': overheadMode,
      if (overheadValue != null) 'overhead_value': overheadValue,
      if (kitchenHoursPerBatch != null) 'kitchen_hours_per_batch': kitchenHoursPerBatch,
      if (wastageAllowancePct != null) 'wastage_allowance_pct': wastageAllowancePct,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  RecipesCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<double>? standardBatchYield,
    Value<double>? sellingPricePkr,
    Value<OverheadMode?>? overheadMode,
    Value<double?>? overheadValue,
    Value<double>? kitchenHoursPerBatch,
    Value<double>? wastageAllowancePct,
    Value<DateTime>? updatedAt,
  }) {
    return RecipesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      standardBatchYield: standardBatchYield ?? this.standardBatchYield,
      sellingPricePkr: sellingPricePkr ?? this.sellingPricePkr,
      overheadMode: overheadMode ?? this.overheadMode,
      overheadValue: overheadValue ?? this.overheadValue,
      kitchenHoursPerBatch: kitchenHoursPerBatch ?? this.kitchenHoursPerBatch,
      wastageAllowancePct: wastageAllowancePct ?? this.wastageAllowancePct,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (standardBatchYield.present) {
      map['standard_batch_yield'] = Variable<double>(standardBatchYield.value);
    }
    if (sellingPricePkr.present) {
      map['selling_price_pkr'] = Variable<double>(sellingPricePkr.value);
    }
    if (overheadMode.present) {
      map['overhead_mode'] = Variable<String>($RecipesTable.$converteroverheadModen.toSql(overheadMode.value));
    }
    if (overheadValue.present) {
      map['overhead_value'] = Variable<double>(overheadValue.value);
    }
    if (kitchenHoursPerBatch.present) {
      map['kitchen_hours_per_batch'] = Variable<double>(kitchenHoursPerBatch.value);
    }
    if (wastageAllowancePct.present) {
      map['wastage_allowance_pct'] = Variable<double>(wastageAllowancePct.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('standardBatchYield: $standardBatchYield, ')
          ..write('sellingPricePkr: $sellingPricePkr, ')
          ..write('overheadMode: $overheadMode, ')
          ..write('overheadValue: $overheadValue, ')
          ..write('kitchenHoursPerBatch: $kitchenHoursPerBatch, ')
          ..write('wastageAllowancePct: $wastageAllowancePct, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $RecipeLinesTable extends RecipeLines with TableInfo<$RecipeLinesTable, RecipeLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RecipeLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES recipes (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES items (id)'),
  );
  static const VerificationMeta _qtyPerBatchMeta = const VerificationMeta('qtyPerBatch');
  @override
  late final GeneratedColumn<double> qtyPerBatch = GeneratedColumn<double>(
    'qty_per_batch',
    aliasedName,
    false,
    check: () => ComparableExpr(qtyPerBatch).isBiggerThanValue(0),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipeUnitMeta = const VerificationMeta('recipeUnit');
  @override
  late final GeneratedColumn<String> recipeUnit = GeneratedColumn<String>(
    'recipe_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, recipeId, itemId, qtyPerBatch, recipeUnit];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'recipe_lines';
  @override
  VerificationContext validateIntegrity(Insertable<RecipeLine> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta, recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('qty_per_batch')) {
      context.handle(_qtyPerBatchMeta, qtyPerBatch.isAcceptableOrUnknown(data['qty_per_batch']!, _qtyPerBatchMeta));
    } else if (isInserting) {
      context.missing(_qtyPerBatchMeta);
    }
    if (data.containsKey('recipe_unit')) {
      context.handle(_recipeUnitMeta, recipeUnit.isAcceptableOrUnknown(data['recipe_unit']!, _recipeUnitMeta));
    } else if (isInserting) {
      context.missing(_recipeUnitMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RecipeLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RecipeLine(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      recipeId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}recipe_id'])!,
      itemId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      qtyPerBatch: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}qty_per_batch'])!,
      recipeUnit: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}recipe_unit'])!,
    );
  }

  @override
  $RecipeLinesTable createAlias(String alias) {
    return $RecipeLinesTable(attachedDatabase, alias);
  }
}

class RecipeLine extends DataClass implements Insertable<RecipeLine> {
  final int id;
  final int recipeId;
  final int itemId;
  final double qtyPerBatch;
  final String recipeUnit;
  const RecipeLine({
    required this.id,
    required this.recipeId,
    required this.itemId,
    required this.qtyPerBatch,
    required this.recipeUnit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['recipe_id'] = Variable<int>(recipeId);
    map['item_id'] = Variable<int>(itemId);
    map['qty_per_batch'] = Variable<double>(qtyPerBatch);
    map['recipe_unit'] = Variable<String>(recipeUnit);
    return map;
  }

  RecipeLinesCompanion toCompanion(bool nullToAbsent) {
    return RecipeLinesCompanion(
      id: Value(id),
      recipeId: Value(recipeId),
      itemId: Value(itemId),
      qtyPerBatch: Value(qtyPerBatch),
      recipeUnit: Value(recipeUnit),
    );
  }

  factory RecipeLine.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RecipeLine(
      id: serializer.fromJson<int>(json['id']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
      itemId: serializer.fromJson<int>(json['itemId']),
      qtyPerBatch: serializer.fromJson<double>(json['qtyPerBatch']),
      recipeUnit: serializer.fromJson<String>(json['recipeUnit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'recipeId': serializer.toJson<int>(recipeId),
      'itemId': serializer.toJson<int>(itemId),
      'qtyPerBatch': serializer.toJson<double>(qtyPerBatch),
      'recipeUnit': serializer.toJson<String>(recipeUnit),
    };
  }

  RecipeLine copyWith({int? id, int? recipeId, int? itemId, double? qtyPerBatch, String? recipeUnit}) => RecipeLine(
    id: id ?? this.id,
    recipeId: recipeId ?? this.recipeId,
    itemId: itemId ?? this.itemId,
    qtyPerBatch: qtyPerBatch ?? this.qtyPerBatch,
    recipeUnit: recipeUnit ?? this.recipeUnit,
  );
  RecipeLine copyWithCompanion(RecipeLinesCompanion data) {
    return RecipeLine(
      id: data.id.present ? data.id.value : this.id,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      qtyPerBatch: data.qtyPerBatch.present ? data.qtyPerBatch.value : this.qtyPerBatch,
      recipeUnit: data.recipeUnit.present ? data.recipeUnit.value : this.recipeUnit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RecipeLine(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('itemId: $itemId, ')
          ..write('qtyPerBatch: $qtyPerBatch, ')
          ..write('recipeUnit: $recipeUnit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, recipeId, itemId, qtyPerBatch, recipeUnit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RecipeLine &&
          other.id == this.id &&
          other.recipeId == this.recipeId &&
          other.itemId == this.itemId &&
          other.qtyPerBatch == this.qtyPerBatch &&
          other.recipeUnit == this.recipeUnit);
}

class RecipeLinesCompanion extends UpdateCompanion<RecipeLine> {
  final Value<int> id;
  final Value<int> recipeId;
  final Value<int> itemId;
  final Value<double> qtyPerBatch;
  final Value<String> recipeUnit;
  const RecipeLinesCompanion({
    this.id = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.itemId = const Value.absent(),
    this.qtyPerBatch = const Value.absent(),
    this.recipeUnit = const Value.absent(),
  });
  RecipeLinesCompanion.insert({
    this.id = const Value.absent(),
    required int recipeId,
    required int itemId,
    required double qtyPerBatch,
    required String recipeUnit,
  }) : recipeId = Value(recipeId),
       itemId = Value(itemId),
       qtyPerBatch = Value(qtyPerBatch),
       recipeUnit = Value(recipeUnit);
  static Insertable<RecipeLine> custom({
    Expression<int>? id,
    Expression<int>? recipeId,
    Expression<int>? itemId,
    Expression<double>? qtyPerBatch,
    Expression<String>? recipeUnit,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (recipeId != null) 'recipe_id': recipeId,
      if (itemId != null) 'item_id': itemId,
      if (qtyPerBatch != null) 'qty_per_batch': qtyPerBatch,
      if (recipeUnit != null) 'recipe_unit': recipeUnit,
    });
  }

  RecipeLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? recipeId,
    Value<int>? itemId,
    Value<double>? qtyPerBatch,
    Value<String>? recipeUnit,
  }) {
    return RecipeLinesCompanion(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      itemId: itemId ?? this.itemId,
      qtyPerBatch: qtyPerBatch ?? this.qtyPerBatch,
      recipeUnit: recipeUnit ?? this.recipeUnit,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (qtyPerBatch.present) {
      map['qty_per_batch'] = Variable<double>(qtyPerBatch.value);
    }
    if (recipeUnit.present) {
      map['recipe_unit'] = Variable<String>(recipeUnit.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RecipeLinesCompanion(')
          ..write('id: $id, ')
          ..write('recipeId: $recipeId, ')
          ..write('itemId: $itemId, ')
          ..write('qtyPerBatch: $qtyPerBatch, ')
          ..write('recipeUnit: $recipeUnit')
          ..write(')'))
        .toString();
  }
}

class $BusinessSettingsTable extends BusinessSettings with TableInfo<$BusinessSettingsTable, BusinessSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => id.equals(1),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OverheadMode, String> overheadMode = GeneratedColumn<String>(
    'overhead_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PERCENT'),
  ).withConverter<OverheadMode>($BusinessSettingsTable.$converteroverheadMode);
  static const VerificationMeta _overheadPercentMeta = const VerificationMeta('overheadPercent');
  @override
  late final GeneratedColumn<double> overheadPercent = GeneratedColumn<double>(
    'overhead_percent',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(10.0),
  );
  static const VerificationMeta _overheadHourlyRateMeta = const VerificationMeta('overheadHourlyRate');
  @override
  late final GeneratedColumn<double> overheadHourlyRate = GeneratedColumn<double>(
    'overhead_hourly_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<PlanTier, String> planTier = GeneratedColumn<String>(
    'plan_tier',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('STANDARD'),
  ).withConverter<PlanTier>($BusinessSettingsTable.$converterplanTier);
  @override
  List<GeneratedColumn> get $columns => [id, overheadMode, overheadPercent, overheadHourlyRate, planTier];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_settings';
  @override
  VerificationContext validateIntegrity(Insertable<BusinessSetting> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('overhead_percent')) {
      context.handle(
        _overheadPercentMeta,
        overheadPercent.isAcceptableOrUnknown(data['overhead_percent']!, _overheadPercentMeta),
      );
    }
    if (data.containsKey('overhead_hourly_rate')) {
      context.handle(
        _overheadHourlyRateMeta,
        overheadHourlyRate.isAcceptableOrUnknown(data['overhead_hourly_rate']!, _overheadHourlyRateMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessSetting(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      overheadMode: $BusinessSettingsTable.$converteroverheadMode.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}overhead_mode'])!,
      ),
      overheadPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overhead_percent'],
      )!,
      overheadHourlyRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}overhead_hourly_rate'],
      )!,
      planTier: $BusinessSettingsTable.$converterplanTier.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}plan_tier'])!,
      ),
    );
  }

  @override
  $BusinessSettingsTable createAlias(String alias) {
    return $BusinessSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<OverheadMode, String> $converteroverheadMode = const OverheadModeConverter();
  static TypeConverter<PlanTier, String> $converterplanTier = const PlanTierConverter();
}

class BusinessSetting extends DataClass implements Insertable<BusinessSetting> {
  final int id;
  final OverheadMode overheadMode;
  final double overheadPercent;
  final double overheadHourlyRate;
  final PlanTier planTier;
  const BusinessSetting({
    required this.id,
    required this.overheadMode,
    required this.overheadPercent,
    required this.overheadHourlyRate,
    required this.planTier,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['overhead_mode'] = Variable<String>($BusinessSettingsTable.$converteroverheadMode.toSql(overheadMode));
    }
    map['overhead_percent'] = Variable<double>(overheadPercent);
    map['overhead_hourly_rate'] = Variable<double>(overheadHourlyRate);
    {
      map['plan_tier'] = Variable<String>($BusinessSettingsTable.$converterplanTier.toSql(planTier));
    }
    return map;
  }

  BusinessSettingsCompanion toCompanion(bool nullToAbsent) {
    return BusinessSettingsCompanion(
      id: Value(id),
      overheadMode: Value(overheadMode),
      overheadPercent: Value(overheadPercent),
      overheadHourlyRate: Value(overheadHourlyRate),
      planTier: Value(planTier),
    );
  }

  factory BusinessSetting.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessSetting(
      id: serializer.fromJson<int>(json['id']),
      overheadMode: serializer.fromJson<OverheadMode>(json['overheadMode']),
      overheadPercent: serializer.fromJson<double>(json['overheadPercent']),
      overheadHourlyRate: serializer.fromJson<double>(json['overheadHourlyRate']),
      planTier: serializer.fromJson<PlanTier>(json['planTier']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'overheadMode': serializer.toJson<OverheadMode>(overheadMode),
      'overheadPercent': serializer.toJson<double>(overheadPercent),
      'overheadHourlyRate': serializer.toJson<double>(overheadHourlyRate),
      'planTier': serializer.toJson<PlanTier>(planTier),
    };
  }

  BusinessSetting copyWith({
    int? id,
    OverheadMode? overheadMode,
    double? overheadPercent,
    double? overheadHourlyRate,
    PlanTier? planTier,
  }) => BusinessSetting(
    id: id ?? this.id,
    overheadMode: overheadMode ?? this.overheadMode,
    overheadPercent: overheadPercent ?? this.overheadPercent,
    overheadHourlyRate: overheadHourlyRate ?? this.overheadHourlyRate,
    planTier: planTier ?? this.planTier,
  );
  BusinessSetting copyWithCompanion(BusinessSettingsCompanion data) {
    return BusinessSetting(
      id: data.id.present ? data.id.value : this.id,
      overheadMode: data.overheadMode.present ? data.overheadMode.value : this.overheadMode,
      overheadPercent: data.overheadPercent.present ? data.overheadPercent.value : this.overheadPercent,
      overheadHourlyRate: data.overheadHourlyRate.present ? data.overheadHourlyRate.value : this.overheadHourlyRate,
      planTier: data.planTier.present ? data.planTier.value : this.planTier,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessSetting(')
          ..write('id: $id, ')
          ..write('overheadMode: $overheadMode, ')
          ..write('overheadPercent: $overheadPercent, ')
          ..write('overheadHourlyRate: $overheadHourlyRate, ')
          ..write('planTier: $planTier')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, overheadMode, overheadPercent, overheadHourlyRate, planTier);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessSetting &&
          other.id == this.id &&
          other.overheadMode == this.overheadMode &&
          other.overheadPercent == this.overheadPercent &&
          other.overheadHourlyRate == this.overheadHourlyRate &&
          other.planTier == this.planTier);
}

class BusinessSettingsCompanion extends UpdateCompanion<BusinessSetting> {
  final Value<int> id;
  final Value<OverheadMode> overheadMode;
  final Value<double> overheadPercent;
  final Value<double> overheadHourlyRate;
  final Value<PlanTier> planTier;
  const BusinessSettingsCompanion({
    this.id = const Value.absent(),
    this.overheadMode = const Value.absent(),
    this.overheadPercent = const Value.absent(),
    this.overheadHourlyRate = const Value.absent(),
    this.planTier = const Value.absent(),
  });
  BusinessSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.overheadMode = const Value.absent(),
    this.overheadPercent = const Value.absent(),
    this.overheadHourlyRate = const Value.absent(),
    this.planTier = const Value.absent(),
  });
  static Insertable<BusinessSetting> custom({
    Expression<int>? id,
    Expression<String>? overheadMode,
    Expression<double>? overheadPercent,
    Expression<double>? overheadHourlyRate,
    Expression<String>? planTier,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (overheadMode != null) 'overhead_mode': overheadMode,
      if (overheadPercent != null) 'overhead_percent': overheadPercent,
      if (overheadHourlyRate != null) 'overhead_hourly_rate': overheadHourlyRate,
      if (planTier != null) 'plan_tier': planTier,
    });
  }

  BusinessSettingsCompanion copyWith({
    Value<int>? id,
    Value<OverheadMode>? overheadMode,
    Value<double>? overheadPercent,
    Value<double>? overheadHourlyRate,
    Value<PlanTier>? planTier,
  }) {
    return BusinessSettingsCompanion(
      id: id ?? this.id,
      overheadMode: overheadMode ?? this.overheadMode,
      overheadPercent: overheadPercent ?? this.overheadPercent,
      overheadHourlyRate: overheadHourlyRate ?? this.overheadHourlyRate,
      planTier: planTier ?? this.planTier,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (overheadMode.present) {
      map['overhead_mode'] = Variable<String>($BusinessSettingsTable.$converteroverheadMode.toSql(overheadMode.value));
    }
    if (overheadPercent.present) {
      map['overhead_percent'] = Variable<double>(overheadPercent.value);
    }
    if (overheadHourlyRate.present) {
      map['overhead_hourly_rate'] = Variable<double>(overheadHourlyRate.value);
    }
    if (planTier.present) {
      map['plan_tier'] = Variable<String>($BusinessSettingsTable.$converterplanTier.toSql(planTier.value));
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessSettingsCompanion(')
          ..write('id: $id, ')
          ..write('overheadMode: $overheadMode, ')
          ..write('overheadPercent: $overheadPercent, ')
          ..write('overheadHourlyRate: $overheadHourlyRate, ')
          ..write('planTier: $planTier')
          ..write(')'))
        .toString();
  }
}

class $OrdersTable extends Orders with TableInfo<$OrdersTable, Order> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta('customerName');
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerContactMeta = const VerificationMeta('customerContact');
  @override
  late final GeneratedColumn<String> customerContact = GeneratedColumn<String>(
    'customer_contact',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<OrderStatus, String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<OrderStatus>($OrdersTable.$converterstatus);
  static const VerificationMeta _totalAmountPkrMeta = const VerificationMeta('totalAmountPkr');
  @override
  late final GeneratedColumn<double> totalAmountPkr = GeneratedColumn<double>(
    'total_amount_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _advancePaidPkrMeta = const VerificationMeta('advancePaidPkr');
  @override
  late final GeneratedColumn<double> advancePaidPkr = GeneratedColumn<double>(
    'advance_paid_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deliveredAtMeta = const VerificationMeta('deliveredAt');
  @override
  late final GeneratedColumn<DateTime> deliveredAt = GeneratedColumn<DateTime>(
    'delivered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerName,
    customerContact,
    status,
    totalAmountPkr,
    advancePaidPkr,
    notes,
    createdAt,
    deliveredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(Insertable<Order> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_name')) {
      context.handle(_customerNameMeta, customerName.isAcceptableOrUnknown(data['customer_name']!, _customerNameMeta));
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('customer_contact')) {
      context.handle(
        _customerContactMeta,
        customerContact.isAcceptableOrUnknown(data['customer_contact']!, _customerContactMeta),
      );
    }
    if (data.containsKey('total_amount_pkr')) {
      context.handle(
        _totalAmountPkrMeta,
        totalAmountPkr.isAcceptableOrUnknown(data['total_amount_pkr']!, _totalAmountPkrMeta),
      );
    } else if (isInserting) {
      context.missing(_totalAmountPkrMeta);
    }
    if (data.containsKey('advance_paid_pkr')) {
      context.handle(
        _advancePaidPkrMeta,
        advancePaidPkr.isAcceptableOrUnknown(data['advance_paid_pkr']!, _advancePaidPkrMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    }
    if (data.containsKey('delivered_at')) {
      context.handle(_deliveredAtMeta, deliveredAt.isAcceptableOrUnknown(data['delivered_at']!, _deliveredAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Order map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Order(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      customerName: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}customer_name'])!,
      customerContact: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_contact'],
      ),
      status: $OrdersTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      ),
      totalAmountPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount_pkr'],
      )!,
      advancePaidPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}advance_paid_pkr'],
      )!,
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      deliveredAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}delivered_at']),
    );
  }

  @override
  $OrdersTable createAlias(String alias) {
    return $OrdersTable(attachedDatabase, alias);
  }

  static TypeConverter<OrderStatus, String> $converterstatus = const OrderStatusConverter();
}

class Order extends DataClass implements Insertable<Order> {
  final int id;
  final String customerName;
  final String? customerContact;
  final OrderStatus status;
  final double totalAmountPkr;
  final double advancePaidPkr;
  final String? notes;
  final DateTime createdAt;
  final DateTime? deliveredAt;
  const Order({
    required this.id,
    required this.customerName,
    this.customerContact,
    required this.status,
    required this.totalAmountPkr,
    required this.advancePaidPkr,
    this.notes,
    required this.createdAt,
    this.deliveredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer_name'] = Variable<String>(customerName);
    if (!nullToAbsent || customerContact != null) {
      map['customer_contact'] = Variable<String>(customerContact);
    }
    {
      map['status'] = Variable<String>($OrdersTable.$converterstatus.toSql(status));
    }
    map['total_amount_pkr'] = Variable<double>(totalAmountPkr);
    map['advance_paid_pkr'] = Variable<double>(advancePaidPkr);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || deliveredAt != null) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt);
    }
    return map;
  }

  OrdersCompanion toCompanion(bool nullToAbsent) {
    return OrdersCompanion(
      id: Value(id),
      customerName: Value(customerName),
      customerContact: customerContact == null && nullToAbsent ? const Value.absent() : Value(customerContact),
      status: Value(status),
      totalAmountPkr: Value(totalAmountPkr),
      advancePaidPkr: Value(advancePaidPkr),
      notes: notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      createdAt: Value(createdAt),
      deliveredAt: deliveredAt == null && nullToAbsent ? const Value.absent() : Value(deliveredAt),
    );
  }

  factory Order.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Order(
      id: serializer.fromJson<int>(json['id']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerContact: serializer.fromJson<String?>(json['customerContact']),
      status: serializer.fromJson<OrderStatus>(json['status']),
      totalAmountPkr: serializer.fromJson<double>(json['totalAmountPkr']),
      advancePaidPkr: serializer.fromJson<double>(json['advancePaidPkr']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      deliveredAt: serializer.fromJson<DateTime?>(json['deliveredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customerName': serializer.toJson<String>(customerName),
      'customerContact': serializer.toJson<String?>(customerContact),
      'status': serializer.toJson<OrderStatus>(status),
      'totalAmountPkr': serializer.toJson<double>(totalAmountPkr),
      'advancePaidPkr': serializer.toJson<double>(advancePaidPkr),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'deliveredAt': serializer.toJson<DateTime?>(deliveredAt),
    };
  }

  Order copyWith({
    int? id,
    String? customerName,
    Value<String?> customerContact = const Value.absent(),
    OrderStatus? status,
    double? totalAmountPkr,
    double? advancePaidPkr,
    Value<String?> notes = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> deliveredAt = const Value.absent(),
  }) => Order(
    id: id ?? this.id,
    customerName: customerName ?? this.customerName,
    customerContact: customerContact.present ? customerContact.value : this.customerContact,
    status: status ?? this.status,
    totalAmountPkr: totalAmountPkr ?? this.totalAmountPkr,
    advancePaidPkr: advancePaidPkr ?? this.advancePaidPkr,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    deliveredAt: deliveredAt.present ? deliveredAt.value : this.deliveredAt,
  );
  Order copyWithCompanion(OrdersCompanion data) {
    return Order(
      id: data.id.present ? data.id.value : this.id,
      customerName: data.customerName.present ? data.customerName.value : this.customerName,
      customerContact: data.customerContact.present ? data.customerContact.value : this.customerContact,
      status: data.status.present ? data.status.value : this.status,
      totalAmountPkr: data.totalAmountPkr.present ? data.totalAmountPkr.value : this.totalAmountPkr,
      advancePaidPkr: data.advancePaidPkr.present ? data.advancePaidPkr.value : this.advancePaidPkr,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      deliveredAt: data.deliveredAt.present ? data.deliveredAt.value : this.deliveredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Order(')
          ..write('id: $id, ')
          ..write('customerName: $customerName, ')
          ..write('customerContact: $customerContact, ')
          ..write('status: $status, ')
          ..write('totalAmountPkr: $totalAmountPkr, ')
          ..write('advancePaidPkr: $advancePaidPkr, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('deliveredAt: $deliveredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerName,
    customerContact,
    status,
    totalAmountPkr,
    advancePaidPkr,
    notes,
    createdAt,
    deliveredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Order &&
          other.id == this.id &&
          other.customerName == this.customerName &&
          other.customerContact == this.customerContact &&
          other.status == this.status &&
          other.totalAmountPkr == this.totalAmountPkr &&
          other.advancePaidPkr == this.advancePaidPkr &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.deliveredAt == this.deliveredAt);
}

class OrdersCompanion extends UpdateCompanion<Order> {
  final Value<int> id;
  final Value<String> customerName;
  final Value<String?> customerContact;
  final Value<OrderStatus> status;
  final Value<double> totalAmountPkr;
  final Value<double> advancePaidPkr;
  final Value<String?> notes;
  final Value<DateTime> createdAt;
  final Value<DateTime?> deliveredAt;
  const OrdersCompanion({
    this.id = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerContact = const Value.absent(),
    this.status = const Value.absent(),
    this.totalAmountPkr = const Value.absent(),
    this.advancePaidPkr = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
  });
  OrdersCompanion.insert({
    this.id = const Value.absent(),
    required String customerName,
    this.customerContact = const Value.absent(),
    required OrderStatus status,
    required double totalAmountPkr,
    this.advancePaidPkr = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.deliveredAt = const Value.absent(),
  }) : customerName = Value(customerName),
       status = Value(status),
       totalAmountPkr = Value(totalAmountPkr);
  static Insertable<Order> custom({
    Expression<int>? id,
    Expression<String>? customerName,
    Expression<String>? customerContact,
    Expression<String>? status,
    Expression<double>? totalAmountPkr,
    Expression<double>? advancePaidPkr,
    Expression<String>? notes,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? deliveredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerName != null) 'customer_name': customerName,
      if (customerContact != null) 'customer_contact': customerContact,
      if (status != null) 'status': status,
      if (totalAmountPkr != null) 'total_amount_pkr': totalAmountPkr,
      if (advancePaidPkr != null) 'advance_paid_pkr': advancePaidPkr,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (deliveredAt != null) 'delivered_at': deliveredAt,
    });
  }

  OrdersCompanion copyWith({
    Value<int>? id,
    Value<String>? customerName,
    Value<String?>? customerContact,
    Value<OrderStatus>? status,
    Value<double>? totalAmountPkr,
    Value<double>? advancePaidPkr,
    Value<String?>? notes,
    Value<DateTime>? createdAt,
    Value<DateTime?>? deliveredAt,
  }) {
    return OrdersCompanion(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerContact: customerContact ?? this.customerContact,
      status: status ?? this.status,
      totalAmountPkr: totalAmountPkr ?? this.totalAmountPkr,
      advancePaidPkr: advancePaidPkr ?? this.advancePaidPkr,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerContact.present) {
      map['customer_contact'] = Variable<String>(customerContact.value);
    }
    if (status.present) {
      map['status'] = Variable<String>($OrdersTable.$converterstatus.toSql(status.value));
    }
    if (totalAmountPkr.present) {
      map['total_amount_pkr'] = Variable<double>(totalAmountPkr.value);
    }
    if (advancePaidPkr.present) {
      map['advance_paid_pkr'] = Variable<double>(advancePaidPkr.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (deliveredAt.present) {
      map['delivered_at'] = Variable<DateTime>(deliveredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersCompanion(')
          ..write('id: $id, ')
          ..write('customerName: $customerName, ')
          ..write('customerContact: $customerContact, ')
          ..write('status: $status, ')
          ..write('totalAmountPkr: $totalAmountPkr, ')
          ..write('advancePaidPkr: $advancePaidPkr, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('deliveredAt: $deliveredAt')
          ..write(')'))
        .toString();
  }
}

class $OrderLinesTable extends OrderLines with TableInfo<$OrderLinesTable, OrderLine> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderLinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _orderIdMeta = const VerificationMeta('orderId');
  @override
  late final GeneratedColumn<int> orderId = GeneratedColumn<int>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES orders (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES recipes (id)'),
  );
  static const VerificationMeta _qtyPortionsMeta = const VerificationMeta('qtyPortions');
  @override
  late final GeneratedColumn<double> qtyPortions = GeneratedColumn<double>(
    'qty_portions',
    aliasedName,
    false,
    check: () => ComparableExpr(qtyPortions).isBiggerThanValue(0),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitPricePkrMeta = const VerificationMeta('unitPricePkr');
  @override
  late final GeneratedColumn<double> unitPricePkr = GeneratedColumn<double>(
    'unit_price_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostSnapshotPkrMeta = const VerificationMeta('unitCostSnapshotPkr');
  @override
  late final GeneratedColumn<double> unitCostSnapshotPkr = GeneratedColumn<double>(
    'unit_cost_snapshot_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, orderId, recipeId, qtyPortions, unitPricePkr, unitCostSnapshotPkr];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_lines';
  @override
  VerificationContext validateIntegrity(Insertable<OrderLine> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order_id')) {
      context.handle(_orderIdMeta, orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta));
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta, recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    if (data.containsKey('qty_portions')) {
      context.handle(_qtyPortionsMeta, qtyPortions.isAcceptableOrUnknown(data['qty_portions']!, _qtyPortionsMeta));
    } else if (isInserting) {
      context.missing(_qtyPortionsMeta);
    }
    if (data.containsKey('unit_price_pkr')) {
      context.handle(_unitPricePkrMeta, unitPricePkr.isAcceptableOrUnknown(data['unit_price_pkr']!, _unitPricePkrMeta));
    } else if (isInserting) {
      context.missing(_unitPricePkrMeta);
    }
    if (data.containsKey('unit_cost_snapshot_pkr')) {
      context.handle(
        _unitCostSnapshotPkrMeta,
        unitCostSnapshotPkr.isAcceptableOrUnknown(data['unit_cost_snapshot_pkr']!, _unitCostSnapshotPkrMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderLine map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderLine(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      orderId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}order_id'])!,
      recipeId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}recipe_id'])!,
      qtyPortions: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}qty_portions'])!,
      unitPricePkr: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}unit_price_pkr'])!,
      unitCostSnapshotPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}unit_cost_snapshot_pkr'],
      )!,
    );
  }

  @override
  $OrderLinesTable createAlias(String alias) {
    return $OrderLinesTable(attachedDatabase, alias);
  }
}

class OrderLine extends DataClass implements Insertable<OrderLine> {
  final int id;
  final int orderId;
  final int recipeId;
  final double qtyPortions;
  final double unitPricePkr;
  final double unitCostSnapshotPkr;
  const OrderLine({
    required this.id,
    required this.orderId,
    required this.recipeId,
    required this.qtyPortions,
    required this.unitPricePkr,
    required this.unitCostSnapshotPkr,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order_id'] = Variable<int>(orderId);
    map['recipe_id'] = Variable<int>(recipeId);
    map['qty_portions'] = Variable<double>(qtyPortions);
    map['unit_price_pkr'] = Variable<double>(unitPricePkr);
    map['unit_cost_snapshot_pkr'] = Variable<double>(unitCostSnapshotPkr);
    return map;
  }

  OrderLinesCompanion toCompanion(bool nullToAbsent) {
    return OrderLinesCompanion(
      id: Value(id),
      orderId: Value(orderId),
      recipeId: Value(recipeId),
      qtyPortions: Value(qtyPortions),
      unitPricePkr: Value(unitPricePkr),
      unitCostSnapshotPkr: Value(unitCostSnapshotPkr),
    );
  }

  factory OrderLine.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderLine(
      id: serializer.fromJson<int>(json['id']),
      orderId: serializer.fromJson<int>(json['orderId']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
      qtyPortions: serializer.fromJson<double>(json['qtyPortions']),
      unitPricePkr: serializer.fromJson<double>(json['unitPricePkr']),
      unitCostSnapshotPkr: serializer.fromJson<double>(json['unitCostSnapshotPkr']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'orderId': serializer.toJson<int>(orderId),
      'recipeId': serializer.toJson<int>(recipeId),
      'qtyPortions': serializer.toJson<double>(qtyPortions),
      'unitPricePkr': serializer.toJson<double>(unitPricePkr),
      'unitCostSnapshotPkr': serializer.toJson<double>(unitCostSnapshotPkr),
    };
  }

  OrderLine copyWith({
    int? id,
    int? orderId,
    int? recipeId,
    double? qtyPortions,
    double? unitPricePkr,
    double? unitCostSnapshotPkr,
  }) => OrderLine(
    id: id ?? this.id,
    orderId: orderId ?? this.orderId,
    recipeId: recipeId ?? this.recipeId,
    qtyPortions: qtyPortions ?? this.qtyPortions,
    unitPricePkr: unitPricePkr ?? this.unitPricePkr,
    unitCostSnapshotPkr: unitCostSnapshotPkr ?? this.unitCostSnapshotPkr,
  );
  OrderLine copyWithCompanion(OrderLinesCompanion data) {
    return OrderLine(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
      qtyPortions: data.qtyPortions.present ? data.qtyPortions.value : this.qtyPortions,
      unitPricePkr: data.unitPricePkr.present ? data.unitPricePkr.value : this.unitPricePkr,
      unitCostSnapshotPkr: data.unitCostSnapshotPkr.present ? data.unitCostSnapshotPkr.value : this.unitCostSnapshotPkr,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderLine(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('recipeId: $recipeId, ')
          ..write('qtyPortions: $qtyPortions, ')
          ..write('unitPricePkr: $unitPricePkr, ')
          ..write('unitCostSnapshotPkr: $unitCostSnapshotPkr')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, orderId, recipeId, qtyPortions, unitPricePkr, unitCostSnapshotPkr);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderLine &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.recipeId == this.recipeId &&
          other.qtyPortions == this.qtyPortions &&
          other.unitPricePkr == this.unitPricePkr &&
          other.unitCostSnapshotPkr == this.unitCostSnapshotPkr);
}

class OrderLinesCompanion extends UpdateCompanion<OrderLine> {
  final Value<int> id;
  final Value<int> orderId;
  final Value<int> recipeId;
  final Value<double> qtyPortions;
  final Value<double> unitPricePkr;
  final Value<double> unitCostSnapshotPkr;
  const OrderLinesCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.recipeId = const Value.absent(),
    this.qtyPortions = const Value.absent(),
    this.unitPricePkr = const Value.absent(),
    this.unitCostSnapshotPkr = const Value.absent(),
  });
  OrderLinesCompanion.insert({
    this.id = const Value.absent(),
    required int orderId,
    required int recipeId,
    required double qtyPortions,
    required double unitPricePkr,
    this.unitCostSnapshotPkr = const Value.absent(),
  }) : orderId = Value(orderId),
       recipeId = Value(recipeId),
       qtyPortions = Value(qtyPortions),
       unitPricePkr = Value(unitPricePkr);
  static Insertable<OrderLine> custom({
    Expression<int>? id,
    Expression<int>? orderId,
    Expression<int>? recipeId,
    Expression<double>? qtyPortions,
    Expression<double>? unitPricePkr,
    Expression<double>? unitCostSnapshotPkr,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (recipeId != null) 'recipe_id': recipeId,
      if (qtyPortions != null) 'qty_portions': qtyPortions,
      if (unitPricePkr != null) 'unit_price_pkr': unitPricePkr,
      if (unitCostSnapshotPkr != null) 'unit_cost_snapshot_pkr': unitCostSnapshotPkr,
    });
  }

  OrderLinesCompanion copyWith({
    Value<int>? id,
    Value<int>? orderId,
    Value<int>? recipeId,
    Value<double>? qtyPortions,
    Value<double>? unitPricePkr,
    Value<double>? unitCostSnapshotPkr,
  }) {
    return OrderLinesCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      recipeId: recipeId ?? this.recipeId,
      qtyPortions: qtyPortions ?? this.qtyPortions,
      unitPricePkr: unitPricePkr ?? this.unitPricePkr,
      unitCostSnapshotPkr: unitCostSnapshotPkr ?? this.unitCostSnapshotPkr,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<int>(orderId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    if (qtyPortions.present) {
      map['qty_portions'] = Variable<double>(qtyPortions.value);
    }
    if (unitPricePkr.present) {
      map['unit_price_pkr'] = Variable<double>(unitPricePkr.value);
    }
    if (unitCostSnapshotPkr.present) {
      map['unit_cost_snapshot_pkr'] = Variable<double>(unitCostSnapshotPkr.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderLinesCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('recipeId: $recipeId, ')
          ..write('qtyPortions: $qtyPortions, ')
          ..write('unitPricePkr: $unitPricePkr, ')
          ..write('unitCostSnapshotPkr: $unitCostSnapshotPkr')
          ..write(')'))
        .toString();
  }
}

class $CampaignsTable extends Campaigns with TableInfo<$CampaignsTable, Campaign> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampaignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 80),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelMeta = const VerificationMeta('channel');
  @override
  late final GeneratedColumn<String> channel = GeneratedColumn<String>(
    'channel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _spendPkrMeta = const VerificationMeta('spendPkr');
  @override
  late final GeneratedColumn<double> spendPkr = GeneratedColumn<double>(
    'spend_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.0),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<DateTime> startDate = GeneratedColumn<DateTime>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<DateTime> endDate = GeneratedColumn<DateTime>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, channel, spendPkr, startDate, endDate, notes];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campaigns';
  @override
  VerificationContext validateIntegrity(Insertable<Campaign> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('channel')) {
      context.handle(_channelMeta, channel.isAcceptableOrUnknown(data['channel']!, _channelMeta));
    } else if (isInserting) {
      context.missing(_channelMeta);
    }
    if (data.containsKey('spend_pkr')) {
      context.handle(_spendPkrMeta, spendPkr.isAcceptableOrUnknown(data['spend_pkr']!, _spendPkrMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta, startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta, endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Campaign map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Campaign(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      channel: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}channel'])!,
      spendPkr: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}spend_pkr'])!,
      startDate: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}end_date'])!,
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes']),
    );
  }

  @override
  $CampaignsTable createAlias(String alias) {
    return $CampaignsTable(attachedDatabase, alias);
  }
}

class Campaign extends DataClass implements Insertable<Campaign> {
  final int id;
  final String name;
  final String channel;
  final double spendPkr;
  final DateTime startDate;
  final DateTime endDate;
  final String? notes;
  const Campaign({
    required this.id,
    required this.name,
    required this.channel,
    required this.spendPkr,
    required this.startDate,
    required this.endDate,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['channel'] = Variable<String>(channel);
    map['spend_pkr'] = Variable<double>(spendPkr);
    map['start_date'] = Variable<DateTime>(startDate);
    map['end_date'] = Variable<DateTime>(endDate);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  CampaignsCompanion toCompanion(bool nullToAbsent) {
    return CampaignsCompanion(
      id: Value(id),
      name: Value(name),
      channel: Value(channel),
      spendPkr: Value(spendPkr),
      startDate: Value(startDate),
      endDate: Value(endDate),
      notes: notes == null && nullToAbsent ? const Value.absent() : Value(notes),
    );
  }

  factory Campaign.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Campaign(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      channel: serializer.fromJson<String>(json['channel']),
      spendPkr: serializer.fromJson<double>(json['spendPkr']),
      startDate: serializer.fromJson<DateTime>(json['startDate']),
      endDate: serializer.fromJson<DateTime>(json['endDate']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'channel': serializer.toJson<String>(channel),
      'spendPkr': serializer.toJson<double>(spendPkr),
      'startDate': serializer.toJson<DateTime>(startDate),
      'endDate': serializer.toJson<DateTime>(endDate),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  Campaign copyWith({
    int? id,
    String? name,
    String? channel,
    double? spendPkr,
    DateTime? startDate,
    DateTime? endDate,
    Value<String?> notes = const Value.absent(),
  }) => Campaign(
    id: id ?? this.id,
    name: name ?? this.name,
    channel: channel ?? this.channel,
    spendPkr: spendPkr ?? this.spendPkr,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    notes: notes.present ? notes.value : this.notes,
  );
  Campaign copyWithCompanion(CampaignsCompanion data) {
    return Campaign(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      channel: data.channel.present ? data.channel.value : this.channel,
      spendPkr: data.spendPkr.present ? data.spendPkr.value : this.spendPkr,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Campaign(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('channel: $channel, ')
          ..write('spendPkr: $spendPkr, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, channel, spendPkr, startDate, endDate, notes);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Campaign &&
          other.id == this.id &&
          other.name == this.name &&
          other.channel == this.channel &&
          other.spendPkr == this.spendPkr &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.notes == this.notes);
}

class CampaignsCompanion extends UpdateCompanion<Campaign> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> channel;
  final Value<double> spendPkr;
  final Value<DateTime> startDate;
  final Value<DateTime> endDate;
  final Value<String?> notes;
  const CampaignsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.channel = const Value.absent(),
    this.spendPkr = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.notes = const Value.absent(),
  });
  CampaignsCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String channel,
    this.spendPkr = const Value.absent(),
    required DateTime startDate,
    required DateTime endDate,
    this.notes = const Value.absent(),
  }) : name = Value(name),
       channel = Value(channel),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<Campaign> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? channel,
    Expression<double>? spendPkr,
    Expression<DateTime>? startDate,
    Expression<DateTime>? endDate,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (channel != null) 'channel': channel,
      if (spendPkr != null) 'spend_pkr': spendPkr,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (notes != null) 'notes': notes,
    });
  }

  CampaignsCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<String>? channel,
    Value<double>? spendPkr,
    Value<DateTime>? startDate,
    Value<DateTime>? endDate,
    Value<String?>? notes,
  }) {
    return CampaignsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      channel: channel ?? this.channel,
      spendPkr: spendPkr ?? this.spendPkr,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (channel.present) {
      map['channel'] = Variable<String>(channel.value);
    }
    if (spendPkr.present) {
      map['spend_pkr'] = Variable<double>(spendPkr.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<DateTime>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<DateTime>(endDate.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampaignsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('channel: $channel, ')
          ..write('spendPkr: $spendPkr, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class $CampaignRecipesTable extends CampaignRecipes with TableInfo<$CampaignRecipesTable, CampaignRecipe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CampaignRecipesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta('campaignId');
  @override
  late final GeneratedColumn<int> campaignId = GeneratedColumn<int>(
    'campaign_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES campaigns (id) ON DELETE CASCADE'),
  );
  static const VerificationMeta _recipeIdMeta = const VerificationMeta('recipeId');
  @override
  late final GeneratedColumn<int> recipeId = GeneratedColumn<int>(
    'recipe_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES recipes (id)'),
  );
  @override
  List<GeneratedColumn> get $columns => [id, campaignId, recipeId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'campaign_recipes';
  @override
  VerificationContext validateIntegrity(Insertable<CampaignRecipe> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('campaign_id')) {
      context.handle(_campaignIdMeta, campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta));
    } else if (isInserting) {
      context.missing(_campaignIdMeta);
    }
    if (data.containsKey('recipe_id')) {
      context.handle(_recipeIdMeta, recipeId.isAcceptableOrUnknown(data['recipe_id']!, _recipeIdMeta));
    } else if (isInserting) {
      context.missing(_recipeIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {campaignId, recipeId},
  ];
  @override
  CampaignRecipe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CampaignRecipe(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      campaignId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}campaign_id'])!,
      recipeId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}recipe_id'])!,
    );
  }

  @override
  $CampaignRecipesTable createAlias(String alias) {
    return $CampaignRecipesTable(attachedDatabase, alias);
  }
}

class CampaignRecipe extends DataClass implements Insertable<CampaignRecipe> {
  final int id;
  final int campaignId;
  final int recipeId;
  const CampaignRecipe({required this.id, required this.campaignId, required this.recipeId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['campaign_id'] = Variable<int>(campaignId);
    map['recipe_id'] = Variable<int>(recipeId);
    return map;
  }

  CampaignRecipesCompanion toCompanion(bool nullToAbsent) {
    return CampaignRecipesCompanion(id: Value(id), campaignId: Value(campaignId), recipeId: Value(recipeId));
  }

  factory CampaignRecipe.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CampaignRecipe(
      id: serializer.fromJson<int>(json['id']),
      campaignId: serializer.fromJson<int>(json['campaignId']),
      recipeId: serializer.fromJson<int>(json['recipeId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'campaignId': serializer.toJson<int>(campaignId),
      'recipeId': serializer.toJson<int>(recipeId),
    };
  }

  CampaignRecipe copyWith({int? id, int? campaignId, int? recipeId}) =>
      CampaignRecipe(id: id ?? this.id, campaignId: campaignId ?? this.campaignId, recipeId: recipeId ?? this.recipeId);
  CampaignRecipe copyWithCompanion(CampaignRecipesCompanion data) {
    return CampaignRecipe(
      id: data.id.present ? data.id.value : this.id,
      campaignId: data.campaignId.present ? data.campaignId.value : this.campaignId,
      recipeId: data.recipeId.present ? data.recipeId.value : this.recipeId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CampaignRecipe(')
          ..write('id: $id, ')
          ..write('campaignId: $campaignId, ')
          ..write('recipeId: $recipeId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, campaignId, recipeId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CampaignRecipe &&
          other.id == this.id &&
          other.campaignId == this.campaignId &&
          other.recipeId == this.recipeId);
}

class CampaignRecipesCompanion extends UpdateCompanion<CampaignRecipe> {
  final Value<int> id;
  final Value<int> campaignId;
  final Value<int> recipeId;
  const CampaignRecipesCompanion({
    this.id = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.recipeId = const Value.absent(),
  });
  CampaignRecipesCompanion.insert({this.id = const Value.absent(), required int campaignId, required int recipeId})
    : campaignId = Value(campaignId),
      recipeId = Value(recipeId);
  static Insertable<CampaignRecipe> custom({
    Expression<int>? id,
    Expression<int>? campaignId,
    Expression<int>? recipeId,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (campaignId != null) 'campaign_id': campaignId,
      if (recipeId != null) 'recipe_id': recipeId,
    });
  }

  CampaignRecipesCompanion copyWith({Value<int>? id, Value<int>? campaignId, Value<int>? recipeId}) {
    return CampaignRecipesCompanion(
      id: id ?? this.id,
      campaignId: campaignId ?? this.campaignId,
      recipeId: recipeId ?? this.recipeId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<int>(campaignId.value);
    }
    if (recipeId.present) {
      map['recipe_id'] = Variable<int>(recipeId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CampaignRecipesCompanion(')
          ..write('id: $id, ')
          ..write('campaignId: $campaignId, ')
          ..write('recipeId: $recipeId')
          ..write(')'))
        .toString();
  }
}

class $TransactionsTable extends Transactions with TableInfo<$TransactionsTable, LedgerTransaction> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TransactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<TxDirection, String> direction = GeneratedColumn<String>(
    'direction',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<TxDirection>($TransactionsTable.$converterdirection);
  @override
  late final GeneratedColumnWithTypeConverter<TxCategory, String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<TxCategory>($TransactionsTable.$convertercategory);
  static const VerificationMeta _amountPkrMeta = const VerificationMeta('amountPkr');
  @override
  late final GeneratedColumn<double> amountPkr = GeneratedColumn<double>(
    'amount_pkr',
    aliasedName,
    false,
    check: () => ComparableExpr(amountPkr).isBiggerThanValue(0),
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<PaymentMethod, String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<PaymentMethod>($TransactionsTable.$converterpaymentMethod);
  static const VerificationMeta _orderIdMeta = const VerificationMeta('orderId');
  @override
  late final GeneratedColumn<int> orderId = GeneratedColumn<int>(
    'order_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES orders (id)'),
  );
  static const VerificationMeta _purchaseLotIdMeta = const VerificationMeta('purchaseLotId');
  @override
  late final GeneratedColumn<int> purchaseLotId = GeneratedColumn<int>(
    'purchase_lot_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES purchase_lots (id)'),
  );
  static const VerificationMeta _campaignIdMeta = const VerificationMeta('campaignId');
  @override
  late final GeneratedColumn<int> campaignId = GeneratedColumn<int>(
    'campaign_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES campaigns (id)'),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _occurredAtMeta = const VerificationMeta('occurredAt');
  @override
  late final GeneratedColumn<DateTime> occurredAt = GeneratedColumn<DateTime>(
    'occurred_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    direction,
    category,
    amountPkr,
    paymentMethod,
    orderId,
    purchaseLotId,
    campaignId,
    notes,
    occurredAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'transactions';
  @override
  VerificationContext validateIntegrity(Insertable<LedgerTransaction> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('amount_pkr')) {
      context.handle(_amountPkrMeta, amountPkr.isAcceptableOrUnknown(data['amount_pkr']!, _amountPkrMeta));
    } else if (isInserting) {
      context.missing(_amountPkrMeta);
    }
    if (data.containsKey('order_id')) {
      context.handle(_orderIdMeta, orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta));
    }
    if (data.containsKey('purchase_lot_id')) {
      context.handle(
        _purchaseLotIdMeta,
        purchaseLotId.isAcceptableOrUnknown(data['purchase_lot_id']!, _purchaseLotIdMeta),
      );
    }
    if (data.containsKey('campaign_id')) {
      context.handle(_campaignIdMeta, campaignId.isAcceptableOrUnknown(data['campaign_id']!, _campaignIdMeta));
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('occurred_at')) {
      context.handle(_occurredAtMeta, occurredAt.isAcceptableOrUnknown(data['occurred_at']!, _occurredAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LedgerTransaction map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LedgerTransaction(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      direction: $TransactionsTable.$converterdirection.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}direction'])!,
      ),
      category: $TransactionsTable.$convertercategory.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}category'])!,
      ),
      amountPkr: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}amount_pkr'])!,
      paymentMethod: $TransactionsTable.$converterpaymentMethod.fromSql(
        attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}payment_method'])!,
      ),
      orderId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}order_id']),
      purchaseLotId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}purchase_lot_id']),
      campaignId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}campaign_id']),
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes']),
      occurredAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}occurred_at'])!,
    );
  }

  @override
  $TransactionsTable createAlias(String alias) {
    return $TransactionsTable(attachedDatabase, alias);
  }

  static TypeConverter<TxDirection, String> $converterdirection = const TxDirectionConverter();
  static TypeConverter<TxCategory, String> $convertercategory = const TxCategoryConverter();
  static TypeConverter<PaymentMethod, String> $converterpaymentMethod = const PaymentMethodConverter();
}

class LedgerTransaction extends DataClass implements Insertable<LedgerTransaction> {
  final int id;
  final TxDirection direction;
  final TxCategory category;
  final double amountPkr;
  final PaymentMethod paymentMethod;
  final int? orderId;
  final int? purchaseLotId;
  final int? campaignId;
  final String? notes;
  final DateTime occurredAt;
  const LedgerTransaction({
    required this.id,
    required this.direction,
    required this.category,
    required this.amountPkr,
    required this.paymentMethod,
    this.orderId,
    this.purchaseLotId,
    this.campaignId,
    this.notes,
    required this.occurredAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    {
      map['direction'] = Variable<String>($TransactionsTable.$converterdirection.toSql(direction));
    }
    {
      map['category'] = Variable<String>($TransactionsTable.$convertercategory.toSql(category));
    }
    map['amount_pkr'] = Variable<double>(amountPkr);
    {
      map['payment_method'] = Variable<String>($TransactionsTable.$converterpaymentMethod.toSql(paymentMethod));
    }
    if (!nullToAbsent || orderId != null) {
      map['order_id'] = Variable<int>(orderId);
    }
    if (!nullToAbsent || purchaseLotId != null) {
      map['purchase_lot_id'] = Variable<int>(purchaseLotId);
    }
    if (!nullToAbsent || campaignId != null) {
      map['campaign_id'] = Variable<int>(campaignId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['occurred_at'] = Variable<DateTime>(occurredAt);
    return map;
  }

  TransactionsCompanion toCompanion(bool nullToAbsent) {
    return TransactionsCompanion(
      id: Value(id),
      direction: Value(direction),
      category: Value(category),
      amountPkr: Value(amountPkr),
      paymentMethod: Value(paymentMethod),
      orderId: orderId == null && nullToAbsent ? const Value.absent() : Value(orderId),
      purchaseLotId: purchaseLotId == null && nullToAbsent ? const Value.absent() : Value(purchaseLotId),
      campaignId: campaignId == null && nullToAbsent ? const Value.absent() : Value(campaignId),
      notes: notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      occurredAt: Value(occurredAt),
    );
  }

  factory LedgerTransaction.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LedgerTransaction(
      id: serializer.fromJson<int>(json['id']),
      direction: serializer.fromJson<TxDirection>(json['direction']),
      category: serializer.fromJson<TxCategory>(json['category']),
      amountPkr: serializer.fromJson<double>(json['amountPkr']),
      paymentMethod: serializer.fromJson<PaymentMethod>(json['paymentMethod']),
      orderId: serializer.fromJson<int?>(json['orderId']),
      purchaseLotId: serializer.fromJson<int?>(json['purchaseLotId']),
      campaignId: serializer.fromJson<int?>(json['campaignId']),
      notes: serializer.fromJson<String?>(json['notes']),
      occurredAt: serializer.fromJson<DateTime>(json['occurredAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'direction': serializer.toJson<TxDirection>(direction),
      'category': serializer.toJson<TxCategory>(category),
      'amountPkr': serializer.toJson<double>(amountPkr),
      'paymentMethod': serializer.toJson<PaymentMethod>(paymentMethod),
      'orderId': serializer.toJson<int?>(orderId),
      'purchaseLotId': serializer.toJson<int?>(purchaseLotId),
      'campaignId': serializer.toJson<int?>(campaignId),
      'notes': serializer.toJson<String?>(notes),
      'occurredAt': serializer.toJson<DateTime>(occurredAt),
    };
  }

  LedgerTransaction copyWith({
    int? id,
    TxDirection? direction,
    TxCategory? category,
    double? amountPkr,
    PaymentMethod? paymentMethod,
    Value<int?> orderId = const Value.absent(),
    Value<int?> purchaseLotId = const Value.absent(),
    Value<int?> campaignId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    DateTime? occurredAt,
  }) => LedgerTransaction(
    id: id ?? this.id,
    direction: direction ?? this.direction,
    category: category ?? this.category,
    amountPkr: amountPkr ?? this.amountPkr,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    orderId: orderId.present ? orderId.value : this.orderId,
    purchaseLotId: purchaseLotId.present ? purchaseLotId.value : this.purchaseLotId,
    campaignId: campaignId.present ? campaignId.value : this.campaignId,
    notes: notes.present ? notes.value : this.notes,
    occurredAt: occurredAt ?? this.occurredAt,
  );
  LedgerTransaction copyWithCompanion(TransactionsCompanion data) {
    return LedgerTransaction(
      id: data.id.present ? data.id.value : this.id,
      direction: data.direction.present ? data.direction.value : this.direction,
      category: data.category.present ? data.category.value : this.category,
      amountPkr: data.amountPkr.present ? data.amountPkr.value : this.amountPkr,
      paymentMethod: data.paymentMethod.present ? data.paymentMethod.value : this.paymentMethod,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      purchaseLotId: data.purchaseLotId.present ? data.purchaseLotId.value : this.purchaseLotId,
      campaignId: data.campaignId.present ? data.campaignId.value : this.campaignId,
      notes: data.notes.present ? data.notes.value : this.notes,
      occurredAt: data.occurredAt.present ? data.occurredAt.value : this.occurredAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LedgerTransaction(')
          ..write('id: $id, ')
          ..write('direction: $direction, ')
          ..write('category: $category, ')
          ..write('amountPkr: $amountPkr, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('orderId: $orderId, ')
          ..write('purchaseLotId: $purchaseLotId, ')
          ..write('campaignId: $campaignId, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    direction,
    category,
    amountPkr,
    paymentMethod,
    orderId,
    purchaseLotId,
    campaignId,
    notes,
    occurredAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LedgerTransaction &&
          other.id == this.id &&
          other.direction == this.direction &&
          other.category == this.category &&
          other.amountPkr == this.amountPkr &&
          other.paymentMethod == this.paymentMethod &&
          other.orderId == this.orderId &&
          other.purchaseLotId == this.purchaseLotId &&
          other.campaignId == this.campaignId &&
          other.notes == this.notes &&
          other.occurredAt == this.occurredAt);
}

class TransactionsCompanion extends UpdateCompanion<LedgerTransaction> {
  final Value<int> id;
  final Value<TxDirection> direction;
  final Value<TxCategory> category;
  final Value<double> amountPkr;
  final Value<PaymentMethod> paymentMethod;
  final Value<int?> orderId;
  final Value<int?> purchaseLotId;
  final Value<int?> campaignId;
  final Value<String?> notes;
  final Value<DateTime> occurredAt;
  const TransactionsCompanion({
    this.id = const Value.absent(),
    this.direction = const Value.absent(),
    this.category = const Value.absent(),
    this.amountPkr = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.orderId = const Value.absent(),
    this.purchaseLotId = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
  });
  TransactionsCompanion.insert({
    this.id = const Value.absent(),
    required TxDirection direction,
    required TxCategory category,
    required double amountPkr,
    required PaymentMethod paymentMethod,
    this.orderId = const Value.absent(),
    this.purchaseLotId = const Value.absent(),
    this.campaignId = const Value.absent(),
    this.notes = const Value.absent(),
    this.occurredAt = const Value.absent(),
  }) : direction = Value(direction),
       category = Value(category),
       amountPkr = Value(amountPkr),
       paymentMethod = Value(paymentMethod);
  static Insertable<LedgerTransaction> custom({
    Expression<int>? id,
    Expression<String>? direction,
    Expression<String>? category,
    Expression<double>? amountPkr,
    Expression<String>? paymentMethod,
    Expression<int>? orderId,
    Expression<int>? purchaseLotId,
    Expression<int>? campaignId,
    Expression<String>? notes,
    Expression<DateTime>? occurredAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (direction != null) 'direction': direction,
      if (category != null) 'category': category,
      if (amountPkr != null) 'amount_pkr': amountPkr,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (orderId != null) 'order_id': orderId,
      if (purchaseLotId != null) 'purchase_lot_id': purchaseLotId,
      if (campaignId != null) 'campaign_id': campaignId,
      if (notes != null) 'notes': notes,
      if (occurredAt != null) 'occurred_at': occurredAt,
    });
  }

  TransactionsCompanion copyWith({
    Value<int>? id,
    Value<TxDirection>? direction,
    Value<TxCategory>? category,
    Value<double>? amountPkr,
    Value<PaymentMethod>? paymentMethod,
    Value<int?>? orderId,
    Value<int?>? purchaseLotId,
    Value<int?>? campaignId,
    Value<String?>? notes,
    Value<DateTime>? occurredAt,
  }) {
    return TransactionsCompanion(
      id: id ?? this.id,
      direction: direction ?? this.direction,
      category: category ?? this.category,
      amountPkr: amountPkr ?? this.amountPkr,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      orderId: orderId ?? this.orderId,
      purchaseLotId: purchaseLotId ?? this.purchaseLotId,
      campaignId: campaignId ?? this.campaignId,
      notes: notes ?? this.notes,
      occurredAt: occurredAt ?? this.occurredAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (direction.present) {
      map['direction'] = Variable<String>($TransactionsTable.$converterdirection.toSql(direction.value));
    }
    if (category.present) {
      map['category'] = Variable<String>($TransactionsTable.$convertercategory.toSql(category.value));
    }
    if (amountPkr.present) {
      map['amount_pkr'] = Variable<double>(amountPkr.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>($TransactionsTable.$converterpaymentMethod.toSql(paymentMethod.value));
    }
    if (orderId.present) {
      map['order_id'] = Variable<int>(orderId.value);
    }
    if (purchaseLotId.present) {
      map['purchase_lot_id'] = Variable<int>(purchaseLotId.value);
    }
    if (campaignId.present) {
      map['campaign_id'] = Variable<int>(campaignId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (occurredAt.present) {
      map['occurred_at'] = Variable<DateTime>(occurredAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TransactionsCompanion(')
          ..write('id: $id, ')
          ..write('direction: $direction, ')
          ..write('category: $category, ')
          ..write('amountPkr: $amountPkr, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('orderId: $orderId, ')
          ..write('purchaseLotId: $purchaseLotId, ')
          ..write('campaignId: $campaignId, ')
          ..write('notes: $notes, ')
          ..write('occurredAt: $occurredAt')
          ..write(')'))
        .toString();
  }
}

class $StockCountsTable extends StockCounts with TableInfo<$StockCountsTable, StockCount> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockCountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _itemIdMeta = const VerificationMeta('itemId');
  @override
  late final GeneratedColumn<int> itemId = GeneratedColumn<int>(
    'item_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES items (id)'),
  );
  static const VerificationMeta _systemQtyInStockUnitMeta = const VerificationMeta('systemQtyInStockUnit');
  @override
  late final GeneratedColumn<double> systemQtyInStockUnit = GeneratedColumn<double>(
    'system_qty_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _physicalQtyInStockUnitMeta = const VerificationMeta('physicalQtyInStockUnit');
  @override
  late final GeneratedColumn<double> physicalQtyInStockUnit = GeneratedColumn<double>(
    'physical_qty_in_stock_unit',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _varianceQtyMeta = const VerificationMeta('varianceQty');
  @override
  late final GeneratedColumn<double> varianceQty = GeneratedColumn<double>(
    'variance_qty',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _varianceCostPkrMeta = const VerificationMeta('varianceCostPkr');
  @override
  late final GeneratedColumn<double> varianceCostPkr = GeneratedColumn<double>(
    'variance_cost_pkr',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countedAtMeta = const VerificationMeta('countedAt');
  @override
  late final GeneratedColumn<DateTime> countedAt = GeneratedColumn<DateTime>(
    'counted_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    itemId,
    systemQtyInStockUnit,
    physicalQtyInStockUnit,
    varianceQty,
    varianceCostPkr,
    notes,
    countedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_counts';
  @override
  VerificationContext validateIntegrity(Insertable<StockCount> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('item_id')) {
      context.handle(_itemIdMeta, itemId.isAcceptableOrUnknown(data['item_id']!, _itemIdMeta));
    } else if (isInserting) {
      context.missing(_itemIdMeta);
    }
    if (data.containsKey('system_qty_in_stock_unit')) {
      context.handle(
        _systemQtyInStockUnitMeta,
        systemQtyInStockUnit.isAcceptableOrUnknown(data['system_qty_in_stock_unit']!, _systemQtyInStockUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_systemQtyInStockUnitMeta);
    }
    if (data.containsKey('physical_qty_in_stock_unit')) {
      context.handle(
        _physicalQtyInStockUnitMeta,
        physicalQtyInStockUnit.isAcceptableOrUnknown(data['physical_qty_in_stock_unit']!, _physicalQtyInStockUnitMeta),
      );
    } else if (isInserting) {
      context.missing(_physicalQtyInStockUnitMeta);
    }
    if (data.containsKey('variance_qty')) {
      context.handle(_varianceQtyMeta, varianceQty.isAcceptableOrUnknown(data['variance_qty']!, _varianceQtyMeta));
    } else if (isInserting) {
      context.missing(_varianceQtyMeta);
    }
    if (data.containsKey('variance_cost_pkr')) {
      context.handle(
        _varianceCostPkrMeta,
        varianceCostPkr.isAcceptableOrUnknown(data['variance_cost_pkr']!, _varianceCostPkrMeta),
      );
    } else if (isInserting) {
      context.missing(_varianceCostPkrMeta);
    }
    if (data.containsKey('notes')) {
      context.handle(_notesMeta, notes.isAcceptableOrUnknown(data['notes']!, _notesMeta));
    }
    if (data.containsKey('counted_at')) {
      context.handle(_countedAtMeta, countedAt.isAcceptableOrUnknown(data['counted_at']!, _countedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockCount map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockCount(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      itemId: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}item_id'])!,
      systemQtyInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}system_qty_in_stock_unit'],
      )!,
      physicalQtyInStockUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}physical_qty_in_stock_unit'],
      )!,
      varianceQty: attachedDatabase.typeMapping.read(DriftSqlType.double, data['${effectivePrefix}variance_qty'])!,
      varianceCostPkr: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}variance_cost_pkr'],
      )!,
      notes: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}notes']),
      countedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}counted_at'])!,
    );
  }

  @override
  $StockCountsTable createAlias(String alias) {
    return $StockCountsTable(attachedDatabase, alias);
  }
}

class StockCount extends DataClass implements Insertable<StockCount> {
  final int id;
  final int itemId;
  final double systemQtyInStockUnit;
  final double physicalQtyInStockUnit;
  final double varianceQty;
  final double varianceCostPkr;
  final String? notes;
  final DateTime countedAt;
  const StockCount({
    required this.id,
    required this.itemId,
    required this.systemQtyInStockUnit,
    required this.physicalQtyInStockUnit,
    required this.varianceQty,
    required this.varianceCostPkr,
    this.notes,
    required this.countedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['item_id'] = Variable<int>(itemId);
    map['system_qty_in_stock_unit'] = Variable<double>(systemQtyInStockUnit);
    map['physical_qty_in_stock_unit'] = Variable<double>(physicalQtyInStockUnit);
    map['variance_qty'] = Variable<double>(varianceQty);
    map['variance_cost_pkr'] = Variable<double>(varianceCostPkr);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['counted_at'] = Variable<DateTime>(countedAt);
    return map;
  }

  StockCountsCompanion toCompanion(bool nullToAbsent) {
    return StockCountsCompanion(
      id: Value(id),
      itemId: Value(itemId),
      systemQtyInStockUnit: Value(systemQtyInStockUnit),
      physicalQtyInStockUnit: Value(physicalQtyInStockUnit),
      varianceQty: Value(varianceQty),
      varianceCostPkr: Value(varianceCostPkr),
      notes: notes == null && nullToAbsent ? const Value.absent() : Value(notes),
      countedAt: Value(countedAt),
    );
  }

  factory StockCount.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockCount(
      id: serializer.fromJson<int>(json['id']),
      itemId: serializer.fromJson<int>(json['itemId']),
      systemQtyInStockUnit: serializer.fromJson<double>(json['systemQtyInStockUnit']),
      physicalQtyInStockUnit: serializer.fromJson<double>(json['physicalQtyInStockUnit']),
      varianceQty: serializer.fromJson<double>(json['varianceQty']),
      varianceCostPkr: serializer.fromJson<double>(json['varianceCostPkr']),
      notes: serializer.fromJson<String?>(json['notes']),
      countedAt: serializer.fromJson<DateTime>(json['countedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'itemId': serializer.toJson<int>(itemId),
      'systemQtyInStockUnit': serializer.toJson<double>(systemQtyInStockUnit),
      'physicalQtyInStockUnit': serializer.toJson<double>(physicalQtyInStockUnit),
      'varianceQty': serializer.toJson<double>(varianceQty),
      'varianceCostPkr': serializer.toJson<double>(varianceCostPkr),
      'notes': serializer.toJson<String?>(notes),
      'countedAt': serializer.toJson<DateTime>(countedAt),
    };
  }

  StockCount copyWith({
    int? id,
    int? itemId,
    double? systemQtyInStockUnit,
    double? physicalQtyInStockUnit,
    double? varianceQty,
    double? varianceCostPkr,
    Value<String?> notes = const Value.absent(),
    DateTime? countedAt,
  }) => StockCount(
    id: id ?? this.id,
    itemId: itemId ?? this.itemId,
    systemQtyInStockUnit: systemQtyInStockUnit ?? this.systemQtyInStockUnit,
    physicalQtyInStockUnit: physicalQtyInStockUnit ?? this.physicalQtyInStockUnit,
    varianceQty: varianceQty ?? this.varianceQty,
    varianceCostPkr: varianceCostPkr ?? this.varianceCostPkr,
    notes: notes.present ? notes.value : this.notes,
    countedAt: countedAt ?? this.countedAt,
  );
  StockCount copyWithCompanion(StockCountsCompanion data) {
    return StockCount(
      id: data.id.present ? data.id.value : this.id,
      itemId: data.itemId.present ? data.itemId.value : this.itemId,
      systemQtyInStockUnit: data.systemQtyInStockUnit.present
          ? data.systemQtyInStockUnit.value
          : this.systemQtyInStockUnit,
      physicalQtyInStockUnit: data.physicalQtyInStockUnit.present
          ? data.physicalQtyInStockUnit.value
          : this.physicalQtyInStockUnit,
      varianceQty: data.varianceQty.present ? data.varianceQty.value : this.varianceQty,
      varianceCostPkr: data.varianceCostPkr.present ? data.varianceCostPkr.value : this.varianceCostPkr,
      notes: data.notes.present ? data.notes.value : this.notes,
      countedAt: data.countedAt.present ? data.countedAt.value : this.countedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockCount(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('systemQtyInStockUnit: $systemQtyInStockUnit, ')
          ..write('physicalQtyInStockUnit: $physicalQtyInStockUnit, ')
          ..write('varianceQty: $varianceQty, ')
          ..write('varianceCostPkr: $varianceCostPkr, ')
          ..write('notes: $notes, ')
          ..write('countedAt: $countedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    itemId,
    systemQtyInStockUnit,
    physicalQtyInStockUnit,
    varianceQty,
    varianceCostPkr,
    notes,
    countedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockCount &&
          other.id == this.id &&
          other.itemId == this.itemId &&
          other.systemQtyInStockUnit == this.systemQtyInStockUnit &&
          other.physicalQtyInStockUnit == this.physicalQtyInStockUnit &&
          other.varianceQty == this.varianceQty &&
          other.varianceCostPkr == this.varianceCostPkr &&
          other.notes == this.notes &&
          other.countedAt == this.countedAt);
}

class StockCountsCompanion extends UpdateCompanion<StockCount> {
  final Value<int> id;
  final Value<int> itemId;
  final Value<double> systemQtyInStockUnit;
  final Value<double> physicalQtyInStockUnit;
  final Value<double> varianceQty;
  final Value<double> varianceCostPkr;
  final Value<String?> notes;
  final Value<DateTime> countedAt;
  const StockCountsCompanion({
    this.id = const Value.absent(),
    this.itemId = const Value.absent(),
    this.systemQtyInStockUnit = const Value.absent(),
    this.physicalQtyInStockUnit = const Value.absent(),
    this.varianceQty = const Value.absent(),
    this.varianceCostPkr = const Value.absent(),
    this.notes = const Value.absent(),
    this.countedAt = const Value.absent(),
  });
  StockCountsCompanion.insert({
    this.id = const Value.absent(),
    required int itemId,
    required double systemQtyInStockUnit,
    required double physicalQtyInStockUnit,
    required double varianceQty,
    required double varianceCostPkr,
    this.notes = const Value.absent(),
    this.countedAt = const Value.absent(),
  }) : itemId = Value(itemId),
       systemQtyInStockUnit = Value(systemQtyInStockUnit),
       physicalQtyInStockUnit = Value(physicalQtyInStockUnit),
       varianceQty = Value(varianceQty),
       varianceCostPkr = Value(varianceCostPkr);
  static Insertable<StockCount> custom({
    Expression<int>? id,
    Expression<int>? itemId,
    Expression<double>? systemQtyInStockUnit,
    Expression<double>? physicalQtyInStockUnit,
    Expression<double>? varianceQty,
    Expression<double>? varianceCostPkr,
    Expression<String>? notes,
    Expression<DateTime>? countedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (itemId != null) 'item_id': itemId,
      if (systemQtyInStockUnit != null) 'system_qty_in_stock_unit': systemQtyInStockUnit,
      if (physicalQtyInStockUnit != null) 'physical_qty_in_stock_unit': physicalQtyInStockUnit,
      if (varianceQty != null) 'variance_qty': varianceQty,
      if (varianceCostPkr != null) 'variance_cost_pkr': varianceCostPkr,
      if (notes != null) 'notes': notes,
      if (countedAt != null) 'counted_at': countedAt,
    });
  }

  StockCountsCompanion copyWith({
    Value<int>? id,
    Value<int>? itemId,
    Value<double>? systemQtyInStockUnit,
    Value<double>? physicalQtyInStockUnit,
    Value<double>? varianceQty,
    Value<double>? varianceCostPkr,
    Value<String?>? notes,
    Value<DateTime>? countedAt,
  }) {
    return StockCountsCompanion(
      id: id ?? this.id,
      itemId: itemId ?? this.itemId,
      systemQtyInStockUnit: systemQtyInStockUnit ?? this.systemQtyInStockUnit,
      physicalQtyInStockUnit: physicalQtyInStockUnit ?? this.physicalQtyInStockUnit,
      varianceQty: varianceQty ?? this.varianceQty,
      varianceCostPkr: varianceCostPkr ?? this.varianceCostPkr,
      notes: notes ?? this.notes,
      countedAt: countedAt ?? this.countedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (itemId.present) {
      map['item_id'] = Variable<int>(itemId.value);
    }
    if (systemQtyInStockUnit.present) {
      map['system_qty_in_stock_unit'] = Variable<double>(systemQtyInStockUnit.value);
    }
    if (physicalQtyInStockUnit.present) {
      map['physical_qty_in_stock_unit'] = Variable<double>(physicalQtyInStockUnit.value);
    }
    if (varianceQty.present) {
      map['variance_qty'] = Variable<double>(varianceQty.value);
    }
    if (varianceCostPkr.present) {
      map['variance_cost_pkr'] = Variable<double>(varianceCostPkr.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (countedAt.present) {
      map['counted_at'] = Variable<DateTime>(countedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockCountsCompanion(')
          ..write('id: $id, ')
          ..write('itemId: $itemId, ')
          ..write('systemQtyInStockUnit: $systemQtyInStockUnit, ')
          ..write('physicalQtyInStockUnit: $physicalQtyInStockUnit, ')
          ..write('varianceQty: $varianceQty, ')
          ..write('varianceCostPkr: $varianceCostPkr, ')
          ..write('notes: $notes, ')
          ..write('countedAt: $countedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ItemsTable items = $ItemsTable(this);
  late final $UnitConversionsTable unitConversions = $UnitConversionsTable(this);
  late final $OpeningBalancesTable openingBalances = $OpeningBalancesTable(this);
  late final $StockMovementsTable stockMovements = $StockMovementsTable(this);
  late final $PurchaseLotsTable purchaseLots = $PurchaseLotsTable(this);
  late final $RecipesTable recipes = $RecipesTable(this);
  late final $RecipeLinesTable recipeLines = $RecipeLinesTable(this);
  late final $BusinessSettingsTable businessSettings = $BusinessSettingsTable(this);
  late final $OrdersTable orders = $OrdersTable(this);
  late final $OrderLinesTable orderLines = $OrderLinesTable(this);
  late final $CampaignsTable campaigns = $CampaignsTable(this);
  late final $CampaignRecipesTable campaignRecipes = $CampaignRecipesTable(this);
  late final $TransactionsTable transactions = $TransactionsTable(this);
  late final $StockCountsTable stockCounts = $StockCountsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    items,
    unitConversions,
    openingBalances,
    stockMovements,
    purchaseLots,
    recipes,
    recipeLines,
    businessSettings,
    orders,
    orderLines,
    campaigns,
    campaignRecipes,
    transactions,
    stockCounts,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName('items', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('unit_conversions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('recipes', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('recipe_lines', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('orders', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('order_lines', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName('campaigns', limitUpdateKind: UpdateKind.delete),
      result: [TableUpdate('campaign_recipes', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ItemsTableCreateCompanionBuilder = ItemsCompanion Function({
  Value<int> id,
  required String name,
  required ItemCategory category,
  required String purchaseUnit,
  required String stockUnit,
  required String recipeUnit,
  Value<double> edibleYieldPct,
  Value<double> lowStockThreshold,
  Value<double> currentStockQty,
  Value<double> weightedAvgCost,
});
typedef $$ItemsTableUpdateCompanionBuilder = ItemsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<ItemCategory> category,
  Value<String> purchaseUnit,
  Value<String> stockUnit,
  Value<String> recipeUnit,
  Value<double> edibleYieldPct,
  Value<double> lowStockThreshold,
  Value<double> currentStockQty,
  Value<double> weightedAvgCost,
});

final class $$ItemsTableReferences extends BaseReferences<_$AppDatabase, $ItemsTable, Item> {
  $$ItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$UnitConversionsTable, List<UnitConversion>> _unitConversionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.unitConversions, aliasName: 'items__id__unit_conversions__item_id');

  $$UnitConversionsTableProcessedTableManager get unitConversionsRefs {
    final manager = $$UnitConversionsTableTableManager(
      $_db,
      $_db.unitConversions,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_unitConversionsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$StockMovementsTable, List<StockMovement>> _stockMovementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.stockMovements, aliasName: 'items__id__stock_movements__item_id');

  $$StockMovementsTableProcessedTableManager get stockMovementsRefs {
    final manager = $$StockMovementsTableTableManager(
      $_db,
      $_db.stockMovements,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stockMovementsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PurchaseLotsTable, List<PurchaseLot>> _purchaseLotsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.purchaseLots, aliasName: 'items__id__purchase_lots__item_id');

  $$PurchaseLotsTableProcessedTableManager get purchaseLotsRefs {
    final manager = $$PurchaseLotsTableTableManager(
      $_db,
      $_db.purchaseLots,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseLotsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$RecipeLinesTable, List<RecipeLine>> _recipeLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.recipeLines, aliasName: 'items__id__recipe_lines__item_id');

  $$RecipeLinesTableProcessedTableManager get recipeLinesRefs {
    final manager = $$RecipeLinesTableTableManager(
      $_db,
      $_db.recipeLines,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeLinesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$StockCountsTable, List<StockCount>> _stockCountsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.stockCounts, aliasName: 'items__id__stock_counts__item_id');

  $$StockCountsTableProcessedTableManager get stockCountsRefs {
    final manager = $$StockCountsTableTableManager(
      $_db,
      $_db.stockCounts,
    ).filter((f) => f.itemId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_stockCountsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$ItemsTableFilterComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<ItemCategory, ItemCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stockUnit =>
      $composableBuilder(column: $table.stockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recipeUnit =>
      $composableBuilder(column: $table.recipeUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get edibleYieldPct =>
      $composableBuilder(column: $table.edibleYieldPct, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get lowStockThreshold =>
      $composableBuilder(column: $table.lowStockThreshold, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get currentStockQty =>
      $composableBuilder(column: $table.currentStockQty, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get weightedAvgCost =>
      $composableBuilder(column: $table.weightedAvgCost, builder: (column) => ColumnFilters(column));

  Expression<bool> unitConversionsRefs(Expression<bool> Function($$UnitConversionsTableFilterComposer f) f) {
    final $$UnitConversionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.unitConversions,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$UnitConversionsTableFilterComposer(
            $db: $db,
            $table: $db.unitConversions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stockMovementsRefs(Expression<bool> Function($$StockMovementsTableFilterComposer f) f) {
    final $$StockMovementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockMovements,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StockMovementsTableFilterComposer(
            $db: $db,
            $table: $db.stockMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> purchaseLotsRefs(Expression<bool> Function($$PurchaseLotsTableFilterComposer f) f) {
    final $$PurchaseLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLots,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PurchaseLotsTableFilterComposer(
            $db: $db,
            $table: $db.purchaseLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> recipeLinesRefs(Expression<bool> Function($$RecipeLinesTableFilterComposer f) f) {
    final $$RecipeLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeLines,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipeLinesTableFilterComposer(
            $db: $db,
            $table: $db.recipeLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stockCountsRefs(Expression<bool> Function($$StockCountsTableFilterComposer f) f) {
    final $$StockCountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockCounts,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StockCountsTableFilterComposer(
            $db: $db,
            $table: $db.stockCounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ItemsTableOrderingComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stockUnit =>
      $composableBuilder(column: $table.stockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recipeUnit =>
      $composableBuilder(column: $table.recipeUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get edibleYieldPct =>
      $composableBuilder(column: $table.edibleYieldPct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get lowStockThreshold =>
      $composableBuilder(column: $table.lowStockThreshold, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get currentStockQty =>
      $composableBuilder(column: $table.currentStockQty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get weightedAvgCost =>
      $composableBuilder(column: $table.weightedAvgCost, builder: (column) => ColumnOrderings(column));
}

class $$ItemsTableAnnotationComposer extends Composer<_$AppDatabase, $ItemsTable> {
  $$ItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ItemCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => column);

  GeneratedColumn<String> get stockUnit => $composableBuilder(column: $table.stockUnit, builder: (column) => column);

  GeneratedColumn<String> get recipeUnit => $composableBuilder(column: $table.recipeUnit, builder: (column) => column);

  GeneratedColumn<double> get edibleYieldPct =>
      $composableBuilder(column: $table.edibleYieldPct, builder: (column) => column);

  GeneratedColumn<double> get lowStockThreshold =>
      $composableBuilder(column: $table.lowStockThreshold, builder: (column) => column);

  GeneratedColumn<double> get currentStockQty =>
      $composableBuilder(column: $table.currentStockQty, builder: (column) => column);

  GeneratedColumn<double> get weightedAvgCost =>
      $composableBuilder(column: $table.weightedAvgCost, builder: (column) => column);

  Expression<T> unitConversionsRefs<T extends Object>(
    Expression<T> Function($$UnitConversionsTableAnnotationComposer a) f,
  ) {
    final $$UnitConversionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.unitConversions,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$UnitConversionsTableAnnotationComposer(
            $db: $db,
            $table: $db.unitConversions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stockMovementsRefs<T extends Object>(
    Expression<T> Function($$StockMovementsTableAnnotationComposer a) f,
  ) {
    final $$StockMovementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockMovements,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StockMovementsTableAnnotationComposer(
            $db: $db,
            $table: $db.stockMovements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> purchaseLotsRefs<T extends Object>(Expression<T> Function($$PurchaseLotsTableAnnotationComposer a) f) {
    final $$PurchaseLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseLots,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PurchaseLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> recipeLinesRefs<T extends Object>(Expression<T> Function($$RecipeLinesTableAnnotationComposer a) f) {
    final $$RecipeLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeLines,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipeLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stockCountsRefs<T extends Object>(Expression<T> Function($$StockCountsTableAnnotationComposer a) f) {
    final $$StockCountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockCounts,
      getReferencedColumn: (t) => t.itemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$StockCountsTableAnnotationComposer(
            $db: $db,
            $table: $db.stockCounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ItemsTable,
          Item,
          $$ItemsTableFilterComposer,
          $$ItemsTableOrderingComposer,
          $$ItemsTableAnnotationComposer,
          $$ItemsTableCreateCompanionBuilder,
          $$ItemsTableUpdateCompanionBuilder,
          (Item, $$ItemsTableReferences),
          Item,
          PrefetchHooks Function({
            bool unitConversionsRefs,
            bool stockMovementsRefs,
            bool purchaseLotsRefs,
            bool recipeLinesRefs,
            bool stockCountsRefs,
          })
        > {
  $$ItemsTableTableManager(_$AppDatabase db, $ItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<ItemCategory> category = const Value.absent(),
                Value<String> purchaseUnit = const Value.absent(),
                Value<String> stockUnit = const Value.absent(),
                Value<String> recipeUnit = const Value.absent(),
                Value<double> edibleYieldPct = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<double> currentStockQty = const Value.absent(),
                Value<double> weightedAvgCost = const Value.absent(),
              }) => ItemsCompanion(
                id: id,
                name: name,
                category: category,
                purchaseUnit: purchaseUnit,
                stockUnit: stockUnit,
                recipeUnit: recipeUnit,
                edibleYieldPct: edibleYieldPct,
                lowStockThreshold: lowStockThreshold,
                currentStockQty: currentStockQty,
                weightedAvgCost: weightedAvgCost,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required ItemCategory category,
                required String purchaseUnit,
                required String stockUnit,
                required String recipeUnit,
                Value<double> edibleYieldPct = const Value.absent(),
                Value<double> lowStockThreshold = const Value.absent(),
                Value<double> currentStockQty = const Value.absent(),
                Value<double> weightedAvgCost = const Value.absent(),
              }) => ItemsCompanion.insert(
                id: id,
                name: name,
                category: category,
                purchaseUnit: purchaseUnit,
                stockUnit: stockUnit,
                recipeUnit: recipeUnit,
                edibleYieldPct: edibleYieldPct,
                lowStockThreshold: lowStockThreshold,
                currentStockQty: currentStockQty,
                weightedAvgCost: weightedAvgCost,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable<$ItemsTable, Item>(table), $$ItemsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback:
              ({
                unitConversionsRefs = false,
                stockMovementsRefs = false,
                purchaseLotsRefs = false,
                recipeLinesRefs = false,
                stockCountsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (unitConversionsRefs) db.unitConversions,
                    if (stockMovementsRefs) db.stockMovements,
                    if (purchaseLotsRefs) db.purchaseLots,
                    if (recipeLinesRefs) db.recipeLines,
                    if (stockCountsRefs) db.stockCounts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (unitConversionsRefs)
                        await $_getPrefetchedDataByColumns<Item, $ItemsTable, UnitConversion, $UnitConversionsTable>(
                          currentTable: table,
                          referencedTable: $$ItemsTableReferences._unitConversionsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ItemsTableReferences(db, table, p0).unitConversionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (stockMovementsRefs)
                        await $_getPrefetchedDataByColumns<Item, $ItemsTable, StockMovement, $StockMovementsTable>(
                          currentTable: table,
                          referencedTable: $$ItemsTableReferences._stockMovementsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ItemsTableReferences(db, table, p0).stockMovementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (purchaseLotsRefs)
                        await $_getPrefetchedDataByColumns<Item, $ItemsTable, PurchaseLot, $PurchaseLotsTable>(
                          currentTable: table,
                          referencedTable: $$ItemsTableReferences._purchaseLotsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ItemsTableReferences(db, table, p0).purchaseLotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (recipeLinesRefs)
                        await $_getPrefetchedDataByColumns<Item, $ItemsTable, RecipeLine, $RecipeLinesTable>(
                          currentTable: table,
                          referencedTable: $$ItemsTableReferences._recipeLinesRefsTable(db),
                          managerFromTypedResult: (p0) => $$ItemsTableReferences(db, table, p0).recipeLinesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                      if (stockCountsRefs)
                        await $_getPrefetchedDataByColumns<Item, $ItemsTable, StockCount, $StockCountsTable>(
                          currentTable: table,
                          referencedTable: $$ItemsTableReferences._stockCountsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ItemsTableReferences(db, table, p0).stockCountsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'item_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ItemsTable,
      Item,
      $$ItemsTableFilterComposer,
      $$ItemsTableOrderingComposer,
      $$ItemsTableAnnotationComposer,
      $$ItemsTableCreateCompanionBuilder,
      $$ItemsTableUpdateCompanionBuilder,
      (Item, $$ItemsTableReferences),
      Item,
      PrefetchHooks Function({
        bool unitConversionsRefs,
        bool stockMovementsRefs,
        bool purchaseLotsRefs,
        bool recipeLinesRefs,
        bool stockCountsRefs,
      })
    >;
typedef $$UnitConversionsTableCreateCompanionBuilder = UnitConversionsCompanion Function({
  Value<int> id,
  required int itemId,
  required String fromUnit,
  required String toUnit,
  required double conversionFactor,
});
typedef $$UnitConversionsTableUpdateCompanionBuilder = UnitConversionsCompanion Function({
  Value<int> id,
  Value<int> itemId,
  Value<String> fromUnit,
  Value<String> toUnit,
  Value<double> conversionFactor,
});

final class $$UnitConversionsTableReferences
    extends BaseReferences<_$AppDatabase, $UnitConversionsTable, UnitConversion> {
  $$UnitConversionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias('unit_conversions__item_id__items__id');

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$UnitConversionsTableFilterComposer extends Composer<_$AppDatabase, $UnitConversionsTable> {
  $$UnitConversionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromUnit =>
      $composableBuilder(column: $table.fromUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get toUnit =>
      $composableBuilder(column: $table.toUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get conversionFactor =>
      $composableBuilder(column: $table.conversionFactor, builder: (column) => ColumnFilters(column));

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableFilterComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnitConversionsTableOrderingComposer extends Composer<_$AppDatabase, $UnitConversionsTable> {
  $$UnitConversionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromUnit =>
      $composableBuilder(column: $table.fromUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get toUnit =>
      $composableBuilder(column: $table.toUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get conversionFactor =>
      $composableBuilder(column: $table.conversionFactor, builder: (column) => ColumnOrderings(column));

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableOrderingComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnitConversionsTableAnnotationComposer extends Composer<_$AppDatabase, $UnitConversionsTable> {
  $$UnitConversionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromUnit => $composableBuilder(column: $table.fromUnit, builder: (column) => column);

  GeneratedColumn<String> get toUnit => $composableBuilder(column: $table.toUnit, builder: (column) => column);

  GeneratedColumn<double> get conversionFactor =>
      $composableBuilder(column: $table.conversionFactor, builder: (column) => column);

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$UnitConversionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UnitConversionsTable,
          UnitConversion,
          $$UnitConversionsTableFilterComposer,
          $$UnitConversionsTableOrderingComposer,
          $$UnitConversionsTableAnnotationComposer,
          $$UnitConversionsTableCreateCompanionBuilder,
          $$UnitConversionsTableUpdateCompanionBuilder,
          (UnitConversion, $$UnitConversionsTableReferences),
          UnitConversion,
          PrefetchHooks Function({bool itemId})
        > {
  $$UnitConversionsTableTableManager(_$AppDatabase db, $UnitConversionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$UnitConversionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$UnitConversionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$UnitConversionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<String> fromUnit = const Value.absent(),
                Value<String> toUnit = const Value.absent(),
                Value<double> conversionFactor = const Value.absent(),
              }) => UnitConversionsCompanion(
                id: id,
                itemId: itemId,
                fromUnit: fromUnit,
                toUnit: toUnit,
                conversionFactor: conversionFactor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required String fromUnit,
                required String toUnit,
                required double conversionFactor,
              }) => UnitConversionsCompanion.insert(
                id: id,
                itemId: itemId,
                fromUnit: fromUnit,
                toUnit: toUnit,
                conversionFactor: conversionFactor,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UnitConversionsTable, UnitConversion>(table),
                  $$UnitConversionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$UnitConversionsTableReferences._itemIdTable(db),
                        referencedColumn: $$UnitConversionsTableReferences._itemIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$UnitConversionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UnitConversionsTable,
      UnitConversion,
      $$UnitConversionsTableFilterComposer,
      $$UnitConversionsTableOrderingComposer,
      $$UnitConversionsTableAnnotationComposer,
      $$UnitConversionsTableCreateCompanionBuilder,
      $$UnitConversionsTableUpdateCompanionBuilder,
      (UnitConversion, $$UnitConversionsTableReferences),
      UnitConversion,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$OpeningBalancesTableCreateCompanionBuilder = OpeningBalancesCompanion Function({
  Value<int> id,
  Value<DateTime> recordedAt,
  required double openingCashPkr,
  Value<String?> notes,
});
typedef $$OpeningBalancesTableUpdateCompanionBuilder = OpeningBalancesCompanion Function({
  Value<int> id,
  Value<DateTime> recordedAt,
  Value<double> openingCashPkr,
  Value<String?> notes,
});

class $$OpeningBalancesTableFilterComposer extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get recordedAt =>
      $composableBuilder(column: $table.recordedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get openingCashPkr =>
      $composableBuilder(column: $table.openingCashPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));
}

class $$OpeningBalancesTableOrderingComposer extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get recordedAt =>
      $composableBuilder(column: $table.recordedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get openingCashPkr =>
      $composableBuilder(column: $table.openingCashPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$OpeningBalancesTableAnnotationComposer extends Composer<_$AppDatabase, $OpeningBalancesTable> {
  $$OpeningBalancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt =>
      $composableBuilder(column: $table.recordedAt, builder: (column) => column);

  GeneratedColumn<double> get openingCashPkr =>
      $composableBuilder(column: $table.openingCashPkr, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $$OpeningBalancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OpeningBalancesTable,
          OpeningBalance,
          $$OpeningBalancesTableFilterComposer,
          $$OpeningBalancesTableOrderingComposer,
          $$OpeningBalancesTableAnnotationComposer,
          $$OpeningBalancesTableCreateCompanionBuilder,
          $$OpeningBalancesTableUpdateCompanionBuilder,
          (OpeningBalance, BaseReferences<_$AppDatabase, $OpeningBalancesTable, OpeningBalance>),
          OpeningBalance,
          PrefetchHooks Function()
        > {
  $$OpeningBalancesTableTableManager(_$AppDatabase db, $OpeningBalancesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$OpeningBalancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$OpeningBalancesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$OpeningBalancesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> recordedAt = const Value.absent(),
            Value<double> openingCashPkr = const Value.absent(),
            Value<String?> notes = const Value.absent(),
          }) => OpeningBalancesCompanion(id: id, recordedAt: recordedAt, openingCashPkr: openingCashPkr, notes: notes),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                required double openingCashPkr,
                Value<String?> notes = const Value.absent(),
              }) => OpeningBalancesCompanion.insert(
                id: id,
                recordedAt: recordedAt,
                openingCashPkr: openingCashPkr,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$OpeningBalancesTable, OpeningBalance>(table),
                  BaseReferences<_$AppDatabase, $OpeningBalancesTable, OpeningBalance>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OpeningBalancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OpeningBalancesTable,
      OpeningBalance,
      $$OpeningBalancesTableFilterComposer,
      $$OpeningBalancesTableOrderingComposer,
      $$OpeningBalancesTableAnnotationComposer,
      $$OpeningBalancesTableCreateCompanionBuilder,
      $$OpeningBalancesTableUpdateCompanionBuilder,
      (OpeningBalance, BaseReferences<_$AppDatabase, $OpeningBalancesTable, OpeningBalance>),
      OpeningBalance,
      PrefetchHooks Function()
    >;
typedef $$StockMovementsTableCreateCompanionBuilder = StockMovementsCompanion Function({
  Value<int> id,
  required int itemId,
  required MovementType movementType,
  required double qtyInStockUnit,
  Value<double> unitCost,
  Value<String?> reason,
  Value<DateTime> createdAt,
});
typedef $$StockMovementsTableUpdateCompanionBuilder = StockMovementsCompanion Function({
  Value<int> id,
  Value<int> itemId,
  Value<MovementType> movementType,
  Value<double> qtyInStockUnit,
  Value<double> unitCost,
  Value<String?> reason,
  Value<DateTime> createdAt,
});

final class $$StockMovementsTableReferences extends BaseReferences<_$AppDatabase, $StockMovementsTable, StockMovement> {
  $$StockMovementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias('stock_movements__item_id__items__id');

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StockMovementsTableFilterComposer extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<MovementType, MovementType, String> get movementType =>
      $composableBuilder(column: $table.movementType, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitCost =>
      $composableBuilder(column: $table.unitCost, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableFilterComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockMovementsTableOrderingComposer extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get movementType =>
      $composableBuilder(column: $table.movementType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitCost =>
      $composableBuilder(column: $table.unitCost, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableOrderingComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockMovementsTableAnnotationComposer extends Composer<_$AppDatabase, $StockMovementsTable> {
  $$StockMovementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<MovementType, String> get movementType =>
      $composableBuilder(column: $table.movementType, builder: (column) => column);

  GeneratedColumn<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => column);

  GeneratedColumn<double> get unitCost => $composableBuilder(column: $table.unitCost, builder: (column) => column);

  GeneratedColumn<String> get reason => $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockMovementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockMovementsTable,
          StockMovement,
          $$StockMovementsTableFilterComposer,
          $$StockMovementsTableOrderingComposer,
          $$StockMovementsTableAnnotationComposer,
          $$StockMovementsTableCreateCompanionBuilder,
          $$StockMovementsTableUpdateCompanionBuilder,
          (StockMovement, $$StockMovementsTableReferences),
          StockMovement,
          PrefetchHooks Function({bool itemId})
        > {
  $$StockMovementsTableTableManager(_$AppDatabase db, $StockMovementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$StockMovementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$StockMovementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$StockMovementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<MovementType> movementType = const Value.absent(),
                Value<double> qtyInStockUnit = const Value.absent(),
                Value<double> unitCost = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StockMovementsCompanion(
                id: id,
                itemId: itemId,
                movementType: movementType,
                qtyInStockUnit: qtyInStockUnit,
                unitCost: unitCost,
                reason: reason,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required MovementType movementType,
                required double qtyInStockUnit,
                Value<double> unitCost = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => StockMovementsCompanion.insert(
                id: id,
                itemId: itemId,
                movementType: movementType,
                qtyInStockUnit: qtyInStockUnit,
                unitCost: unitCost,
                reason: reason,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockMovementsTable, StockMovement>(table),
                  $$StockMovementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$StockMovementsTableReferences._itemIdTable(db),
                        referencedColumn: $$StockMovementsTableReferences._itemIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StockMovementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockMovementsTable,
      StockMovement,
      $$StockMovementsTableFilterComposer,
      $$StockMovementsTableOrderingComposer,
      $$StockMovementsTableAnnotationComposer,
      $$StockMovementsTableCreateCompanionBuilder,
      $$StockMovementsTableUpdateCompanionBuilder,
      (StockMovement, $$StockMovementsTableReferences),
      StockMovement,
      PrefetchHooks Function({bool itemId})
    >;
typedef $$PurchaseLotsTableCreateCompanionBuilder = PurchaseLotsCompanion Function({
  Value<int> id,
  required int itemId,
  required double qtyInPurchaseUnit,
  required String purchaseUnit,
  required double qtyInStockUnit,
  required double remainingQtyInStockUnit,
  required double totalCostPkr,
  required double unitCostInStockUnit,
  Value<String?> supplierName,
  required DateTime purchasedAt,
});
typedef $$PurchaseLotsTableUpdateCompanionBuilder = PurchaseLotsCompanion Function({
  Value<int> id,
  Value<int> itemId,
  Value<double> qtyInPurchaseUnit,
  Value<String> purchaseUnit,
  Value<double> qtyInStockUnit,
  Value<double> remainingQtyInStockUnit,
  Value<double> totalCostPkr,
  Value<double> unitCostInStockUnit,
  Value<String?> supplierName,
  Value<DateTime> purchasedAt,
});

final class $$PurchaseLotsTableReferences extends BaseReferences<_$AppDatabase, $PurchaseLotsTable, PurchaseLot> {
  $$PurchaseLotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias('purchase_lots__item_id__items__id');

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$TransactionsTable, List<LedgerTransaction>> _transactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.transactions, aliasName: 'purchase_lots__id__transactions__purchase_lot_id');

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.purchaseLotId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PurchaseLotsTableFilterComposer extends Composer<_$AppDatabase, $PurchaseLotsTable> {
  $$PurchaseLotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get qtyInPurchaseUnit =>
      $composableBuilder(column: $table.qtyInPurchaseUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get remainingQtyInStockUnit =>
      $composableBuilder(column: $table.remainingQtyInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get totalCostPkr =>
      $composableBuilder(column: $table.totalCostPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitCostInStockUnit =>
      $composableBuilder(column: $table.unitCostInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get supplierName =>
      $composableBuilder(column: $table.supplierName, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get purchasedAt =>
      $composableBuilder(column: $table.purchasedAt, builder: (column) => ColumnFilters(column));

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableFilterComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> transactionsRefs(Expression<bool> Function($$TransactionsTableFilterComposer f) f) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.purchaseLotId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseLotsTableOrderingComposer extends Composer<_$AppDatabase, $PurchaseLotsTable> {
  $$PurchaseLotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qtyInPurchaseUnit =>
      $composableBuilder(column: $table.qtyInPurchaseUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get remainingQtyInStockUnit =>
      $composableBuilder(column: $table.remainingQtyInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalCostPkr =>
      $composableBuilder(column: $table.totalCostPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitCostInStockUnit =>
      $composableBuilder(column: $table.unitCostInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get supplierName =>
      $composableBuilder(column: $table.supplierName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get purchasedAt =>
      $composableBuilder(column: $table.purchasedAt, builder: (column) => ColumnOrderings(column));

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableOrderingComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchaseLotsTableAnnotationComposer extends Composer<_$AppDatabase, $PurchaseLotsTable> {
  $$PurchaseLotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get qtyInPurchaseUnit =>
      $composableBuilder(column: $table.qtyInPurchaseUnit, builder: (column) => column);

  GeneratedColumn<String> get purchaseUnit =>
      $composableBuilder(column: $table.purchaseUnit, builder: (column) => column);

  GeneratedColumn<double> get qtyInStockUnit =>
      $composableBuilder(column: $table.qtyInStockUnit, builder: (column) => column);

  GeneratedColumn<double> get remainingQtyInStockUnit =>
      $composableBuilder(column: $table.remainingQtyInStockUnit, builder: (column) => column);

  GeneratedColumn<double> get totalCostPkr =>
      $composableBuilder(column: $table.totalCostPkr, builder: (column) => column);

  GeneratedColumn<double> get unitCostInStockUnit =>
      $composableBuilder(column: $table.unitCostInStockUnit, builder: (column) => column);

  GeneratedColumn<String> get supplierName =>
      $composableBuilder(column: $table.supplierName, builder: (column) => column);

  GeneratedColumn<DateTime> get purchasedAt =>
      $composableBuilder(column: $table.purchasedAt, builder: (column) => column);

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> transactionsRefs<T extends Object>(Expression<T> Function($$TransactionsTableAnnotationComposer a) f) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.purchaseLotId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseLotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchaseLotsTable,
          PurchaseLot,
          $$PurchaseLotsTableFilterComposer,
          $$PurchaseLotsTableOrderingComposer,
          $$PurchaseLotsTableAnnotationComposer,
          $$PurchaseLotsTableCreateCompanionBuilder,
          $$PurchaseLotsTableUpdateCompanionBuilder,
          (PurchaseLot, $$PurchaseLotsTableReferences),
          PurchaseLot,
          PrefetchHooks Function({bool itemId, bool transactionsRefs})
        > {
  $$PurchaseLotsTableTableManager(_$AppDatabase db, $PurchaseLotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PurchaseLotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PurchaseLotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PurchaseLotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<double> qtyInPurchaseUnit = const Value.absent(),
                Value<String> purchaseUnit = const Value.absent(),
                Value<double> qtyInStockUnit = const Value.absent(),
                Value<double> remainingQtyInStockUnit = const Value.absent(),
                Value<double> totalCostPkr = const Value.absent(),
                Value<double> unitCostInStockUnit = const Value.absent(),
                Value<String?> supplierName = const Value.absent(),
                Value<DateTime> purchasedAt = const Value.absent(),
              }) => PurchaseLotsCompanion(
                id: id,
                itemId: itemId,
                qtyInPurchaseUnit: qtyInPurchaseUnit,
                purchaseUnit: purchaseUnit,
                qtyInStockUnit: qtyInStockUnit,
                remainingQtyInStockUnit: remainingQtyInStockUnit,
                totalCostPkr: totalCostPkr,
                unitCostInStockUnit: unitCostInStockUnit,
                supplierName: supplierName,
                purchasedAt: purchasedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required double qtyInPurchaseUnit,
                required String purchaseUnit,
                required double qtyInStockUnit,
                required double remainingQtyInStockUnit,
                required double totalCostPkr,
                required double unitCostInStockUnit,
                Value<String?> supplierName = const Value.absent(),
                required DateTime purchasedAt,
              }) => PurchaseLotsCompanion.insert(
                id: id,
                itemId: itemId,
                qtyInPurchaseUnit: qtyInPurchaseUnit,
                purchaseUnit: purchaseUnit,
                qtyInStockUnit: qtyInStockUnit,
                remainingQtyInStockUnit: remainingQtyInStockUnit,
                totalCostPkr: totalCostPkr,
                unitCostInStockUnit: unitCostInStockUnit,
                supplierName: supplierName,
                purchasedAt: purchasedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable<$PurchaseLotsTable, PurchaseLot>(table), $$PurchaseLotsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false, transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (transactionsRefs) db.transactions],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$PurchaseLotsTableReferences._itemIdTable(db),
                        referencedColumn: $$PurchaseLotsTableReferences._itemIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      PurchaseLot,
                      $PurchaseLotsTable,
                      LedgerTransaction,
                      $TransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$PurchaseLotsTableReferences._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$PurchaseLotsTableReferences(db, table, p0).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'purchase_lot_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PurchaseLotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchaseLotsTable,
      PurchaseLot,
      $$PurchaseLotsTableFilterComposer,
      $$PurchaseLotsTableOrderingComposer,
      $$PurchaseLotsTableAnnotationComposer,
      $$PurchaseLotsTableCreateCompanionBuilder,
      $$PurchaseLotsTableUpdateCompanionBuilder,
      (PurchaseLot, $$PurchaseLotsTableReferences),
      PurchaseLot,
      PrefetchHooks Function({bool itemId, bool transactionsRefs})
    >;
typedef $$RecipesTableCreateCompanionBuilder = RecipesCompanion Function({
  Value<int> id,
  required String name,
  required double standardBatchYield,
  Value<double> sellingPricePkr,
  Value<OverheadMode?> overheadMode,
  Value<double?> overheadValue,
  Value<double> kitchenHoursPerBatch,
  Value<double> wastageAllowancePct,
  Value<DateTime> updatedAt,
});
typedef $$RecipesTableUpdateCompanionBuilder = RecipesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<double> standardBatchYield,
  Value<double> sellingPricePkr,
  Value<OverheadMode?> overheadMode,
  Value<double?> overheadValue,
  Value<double> kitchenHoursPerBatch,
  Value<double> wastageAllowancePct,
  Value<DateTime> updatedAt,
});

final class $$RecipesTableReferences extends BaseReferences<_$AppDatabase, $RecipesTable, Recipe> {
  $$RecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RecipeLinesTable, List<RecipeLine>> _recipeLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.recipeLines, aliasName: 'recipes__id__recipe_lines__recipe_id');

  $$RecipeLinesTableProcessedTableManager get recipeLinesRefs {
    final manager = $$RecipeLinesTableTableManager(
      $_db,
      $_db.recipeLines,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_recipeLinesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$OrderLinesTable, List<OrderLine>> _orderLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orderLines, aliasName: 'recipes__id__order_lines__recipe_id');

  $$OrderLinesTableProcessedTableManager get orderLinesRefs {
    final manager = $$OrderLinesTableTableManager(
      $_db,
      $_db.orderLines,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderLinesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CampaignRecipesTable, List<CampaignRecipe>> _campaignRecipesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.campaignRecipes, aliasName: 'recipes__id__campaign_recipes__recipe_id');

  $$CampaignRecipesTableProcessedTableManager get campaignRecipesRefs {
    final manager = $$CampaignRecipesTableTableManager(
      $_db,
      $_db.campaignRecipes,
    ).filter((f) => f.recipeId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_campaignRecipesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RecipesTableFilterComposer extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get standardBatchYield =>
      $composableBuilder(column: $table.standardBatchYield, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get sellingPricePkr =>
      $composableBuilder(column: $table.sellingPricePkr, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<OverheadMode?, OverheadMode, String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get overheadValue =>
      $composableBuilder(column: $table.overheadValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get kitchenHoursPerBatch =>
      $composableBuilder(column: $table.kitchenHoursPerBatch, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get wastageAllowancePct =>
      $composableBuilder(column: $table.wastageAllowancePct, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  Expression<bool> recipeLinesRefs(Expression<bool> Function($$RecipeLinesTableFilterComposer f) f) {
    final $$RecipeLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeLines,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipeLinesTableFilterComposer(
            $db: $db,
            $table: $db.recipeLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> orderLinesRefs(Expression<bool> Function($$OrderLinesTableFilterComposer f) f) {
    final $$OrderLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLines,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrderLinesTableFilterComposer(
            $db: $db,
            $table: $db.orderLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> campaignRecipesRefs(Expression<bool> Function($$CampaignRecipesTableFilterComposer f) f) {
    final $$CampaignRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campaignRecipes,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignRecipesTableFilterComposer(
            $db: $db,
            $table: $db.campaignRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableOrderingComposer extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get standardBatchYield =>
      $composableBuilder(column: $table.standardBatchYield, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get sellingPricePkr =>
      $composableBuilder(column: $table.sellingPricePkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get overheadValue =>
      $composableBuilder(column: $table.overheadValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get kitchenHoursPerBatch =>
      $composableBuilder(column: $table.kitchenHoursPerBatch, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get wastageAllowancePct =>
      $composableBuilder(column: $table.wastageAllowancePct, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$RecipesTableAnnotationComposer extends Composer<_$AppDatabase, $RecipesTable> {
  $$RecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<double> get standardBatchYield =>
      $composableBuilder(column: $table.standardBatchYield, builder: (column) => column);

  GeneratedColumn<double> get sellingPricePkr =>
      $composableBuilder(column: $table.sellingPricePkr, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OverheadMode?, String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => column);

  GeneratedColumn<double> get overheadValue =>
      $composableBuilder(column: $table.overheadValue, builder: (column) => column);

  GeneratedColumn<double> get kitchenHoursPerBatch =>
      $composableBuilder(column: $table.kitchenHoursPerBatch, builder: (column) => column);

  GeneratedColumn<double> get wastageAllowancePct =>
      $composableBuilder(column: $table.wastageAllowancePct, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> recipeLinesRefs<T extends Object>(Expression<T> Function($$RecipeLinesTableAnnotationComposer a) f) {
    final $$RecipeLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.recipeLines,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipeLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipeLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> orderLinesRefs<T extends Object>(Expression<T> Function($$OrderLinesTableAnnotationComposer a) f) {
    final $$OrderLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLines,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrderLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> campaignRecipesRefs<T extends Object>(
    Expression<T> Function($$CampaignRecipesTableAnnotationComposer a) f,
  ) {
    final $$CampaignRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campaignRecipes,
      getReferencedColumn: (t) => t.recipeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignRecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.campaignRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipesTable,
          Recipe,
          $$RecipesTableFilterComposer,
          $$RecipesTableOrderingComposer,
          $$RecipesTableAnnotationComposer,
          $$RecipesTableCreateCompanionBuilder,
          $$RecipesTableUpdateCompanionBuilder,
          (Recipe, $$RecipesTableReferences),
          Recipe,
          PrefetchHooks Function({bool recipeLinesRefs, bool orderLinesRefs, bool campaignRecipesRefs})
        > {
  $$RecipesTableTableManager(_$AppDatabase db, $RecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<double> standardBatchYield = const Value.absent(),
                Value<double> sellingPricePkr = const Value.absent(),
                Value<OverheadMode?> overheadMode = const Value.absent(),
                Value<double?> overheadValue = const Value.absent(),
                Value<double> kitchenHoursPerBatch = const Value.absent(),
                Value<double> wastageAllowancePct = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RecipesCompanion(
                id: id,
                name: name,
                standardBatchYield: standardBatchYield,
                sellingPricePkr: sellingPricePkr,
                overheadMode: overheadMode,
                overheadValue: overheadValue,
                kitchenHoursPerBatch: kitchenHoursPerBatch,
                wastageAllowancePct: wastageAllowancePct,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required double standardBatchYield,
                Value<double> sellingPricePkr = const Value.absent(),
                Value<OverheadMode?> overheadMode = const Value.absent(),
                Value<double?> overheadValue = const Value.absent(),
                Value<double> kitchenHoursPerBatch = const Value.absent(),
                Value<double> wastageAllowancePct = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => RecipesCompanion.insert(
                id: id,
                name: name,
                standardBatchYield: standardBatchYield,
                sellingPricePkr: sellingPricePkr,
                overheadMode: overheadMode,
                overheadValue: overheadValue,
                kitchenHoursPerBatch: kitchenHoursPerBatch,
                wastageAllowancePct: wastageAllowancePct,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$RecipesTable, Recipe>(table), $$RecipesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({recipeLinesRefs = false, orderLinesRefs = false, campaignRecipesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (recipeLinesRefs) db.recipeLines,
                if (orderLinesRefs) db.orderLines,
                if (campaignRecipesRefs) db.campaignRecipes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (recipeLinesRefs)
                    await $_getPrefetchedDataByColumns<Recipe, $RecipesTable, RecipeLine, $RecipeLinesTable>(
                      currentTable: table,
                      referencedTable: $$RecipesTableReferences._recipeLinesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RecipesTableReferences(db, table, p0).recipeLinesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'recipe_id',
                      typedResults: items,
                    ),
                  if (orderLinesRefs)
                    await $_getPrefetchedDataByColumns<Recipe, $RecipesTable, OrderLine, $OrderLinesTable>(
                      currentTable: table,
                      referencedTable: $$RecipesTableReferences._orderLinesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RecipesTableReferences(db, table, p0).orderLinesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'recipe_id',
                      typedResults: items,
                    ),
                  if (campaignRecipesRefs)
                    await $_getPrefetchedDataByColumns<Recipe, $RecipesTable, CampaignRecipe, $CampaignRecipesTable>(
                      currentTable: table,
                      referencedTable: $$RecipesTableReferences._campaignRecipesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RecipesTableReferences(db, table, p0).campaignRecipesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'recipe_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipesTable,
      Recipe,
      $$RecipesTableFilterComposer,
      $$RecipesTableOrderingComposer,
      $$RecipesTableAnnotationComposer,
      $$RecipesTableCreateCompanionBuilder,
      $$RecipesTableUpdateCompanionBuilder,
      (Recipe, $$RecipesTableReferences),
      Recipe,
      PrefetchHooks Function({bool recipeLinesRefs, bool orderLinesRefs, bool campaignRecipesRefs})
    >;
typedef $$RecipeLinesTableCreateCompanionBuilder = RecipeLinesCompanion Function({
  Value<int> id,
  required int recipeId,
  required int itemId,
  required double qtyPerBatch,
  required String recipeUnit,
});
typedef $$RecipeLinesTableUpdateCompanionBuilder = RecipeLinesCompanion Function({
  Value<int> id,
  Value<int> recipeId,
  Value<int> itemId,
  Value<double> qtyPerBatch,
  Value<String> recipeUnit,
});

final class $$RecipeLinesTableReferences extends BaseReferences<_$AppDatabase, $RecipeLinesTable, RecipeLine> {
  $$RecipeLinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('recipe_lines__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager = $$RecipesTableTableManager($_db, $_db.recipes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias('recipe_lines__item_id__items__id');

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RecipeLinesTableFilterComposer extends Composer<_$AppDatabase, $RecipeLinesTable> {
  $$RecipeLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get qtyPerBatch =>
      $composableBuilder(column: $table.qtyPerBatch, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get recipeUnit =>
      $composableBuilder(column: $table.recipeUnit, builder: (column) => ColumnFilters(column));

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableFilterComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeLinesTableOrderingComposer extends Composer<_$AppDatabase, $RecipeLinesTable> {
  $$RecipeLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qtyPerBatch =>
      $composableBuilder(column: $table.qtyPerBatch, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get recipeUnit =>
      $composableBuilder(column: $table.recipeUnit, builder: (column) => ColumnOrderings(column));

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableOrderingComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeLinesTableAnnotationComposer extends Composer<_$AppDatabase, $RecipeLinesTable> {
  $$RecipeLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get qtyPerBatch =>
      $composableBuilder(column: $table.qtyPerBatch, builder: (column) => column);

  GeneratedColumn<String> get recipeUnit => $composableBuilder(column: $table.recipeUnit, builder: (column) => column);

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RecipeLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RecipeLinesTable,
          RecipeLine,
          $$RecipeLinesTableFilterComposer,
          $$RecipeLinesTableOrderingComposer,
          $$RecipeLinesTableAnnotationComposer,
          $$RecipeLinesTableCreateCompanionBuilder,
          $$RecipeLinesTableUpdateCompanionBuilder,
          (RecipeLine, $$RecipeLinesTableReferences),
          RecipeLine,
          PrefetchHooks Function({bool recipeId, bool itemId})
        > {
  $$RecipeLinesTableTableManager(_$AppDatabase db, $RecipeLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RecipeLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RecipeLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RecipeLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> recipeId = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<double> qtyPerBatch = const Value.absent(),
                Value<String> recipeUnit = const Value.absent(),
              }) => RecipeLinesCompanion(
                id: id,
                recipeId: recipeId,
                itemId: itemId,
                qtyPerBatch: qtyPerBatch,
                recipeUnit: recipeUnit,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int recipeId,
                required int itemId,
                required double qtyPerBatch,
                required String recipeUnit,
              }) => RecipeLinesCompanion.insert(
                id: id,
                recipeId: recipeId,
                itemId: itemId,
                qtyPerBatch: qtyPerBatch,
                recipeUnit: recipeUnit,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (e.readTable<$RecipeLinesTable, RecipeLine>(table), $$RecipeLinesTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({recipeId = false, itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$RecipeLinesTableReferences._recipeIdTable(db),
                        referencedColumn: $$RecipeLinesTableReferences._recipeIdTable(db).id,
                      ) as T;
                    }
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$RecipeLinesTableReferences._itemIdTable(db),
                        referencedColumn: $$RecipeLinesTableReferences._itemIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RecipeLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RecipeLinesTable,
      RecipeLine,
      $$RecipeLinesTableFilterComposer,
      $$RecipeLinesTableOrderingComposer,
      $$RecipeLinesTableAnnotationComposer,
      $$RecipeLinesTableCreateCompanionBuilder,
      $$RecipeLinesTableUpdateCompanionBuilder,
      (RecipeLine, $$RecipeLinesTableReferences),
      RecipeLine,
      PrefetchHooks Function({bool recipeId, bool itemId})
    >;
typedef $$BusinessSettingsTableCreateCompanionBuilder = BusinessSettingsCompanion Function({
  Value<int> id,
  Value<OverheadMode> overheadMode,
  Value<double> overheadPercent,
  Value<double> overheadHourlyRate,
  Value<PlanTier> planTier,
});
typedef $$BusinessSettingsTableUpdateCompanionBuilder = BusinessSettingsCompanion Function({
  Value<int> id,
  Value<OverheadMode> overheadMode,
  Value<double> overheadPercent,
  Value<double> overheadHourlyRate,
  Value<PlanTier> planTier,
});

class $$BusinessSettingsTableFilterComposer extends Composer<_$AppDatabase, $BusinessSettingsTable> {
  $$BusinessSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<OverheadMode, OverheadMode, String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get overheadPercent =>
      $composableBuilder(column: $table.overheadPercent, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get overheadHourlyRate =>
      $composableBuilder(column: $table.overheadHourlyRate, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PlanTier, PlanTier, String> get planTier =>
      $composableBuilder(column: $table.planTier, builder: (column) => ColumnWithTypeConverterFilters(column));
}

class $$BusinessSettingsTableOrderingComposer extends Composer<_$AppDatabase, $BusinessSettingsTable> {
  $$BusinessSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get overheadPercent =>
      $composableBuilder(column: $table.overheadPercent, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get overheadHourlyRate =>
      $composableBuilder(column: $table.overheadHourlyRate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get planTier =>
      $composableBuilder(column: $table.planTier, builder: (column) => ColumnOrderings(column));
}

class $$BusinessSettingsTableAnnotationComposer extends Composer<_$AppDatabase, $BusinessSettingsTable> {
  $$BusinessSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OverheadMode, String> get overheadMode =>
      $composableBuilder(column: $table.overheadMode, builder: (column) => column);

  GeneratedColumn<double> get overheadPercent =>
      $composableBuilder(column: $table.overheadPercent, builder: (column) => column);

  GeneratedColumn<double> get overheadHourlyRate =>
      $composableBuilder(column: $table.overheadHourlyRate, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PlanTier, String> get planTier =>
      $composableBuilder(column: $table.planTier, builder: (column) => column);
}

class $$BusinessSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessSettingsTable,
          BusinessSetting,
          $$BusinessSettingsTableFilterComposer,
          $$BusinessSettingsTableOrderingComposer,
          $$BusinessSettingsTableAnnotationComposer,
          $$BusinessSettingsTableCreateCompanionBuilder,
          $$BusinessSettingsTableUpdateCompanionBuilder,
          (BusinessSetting, BaseReferences<_$AppDatabase, $BusinessSettingsTable, BusinessSetting>),
          BusinessSetting,
          PrefetchHooks Function()
        > {
  $$BusinessSettingsTableTableManager(_$AppDatabase db, $BusinessSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$BusinessSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$BusinessSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$BusinessSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<OverheadMode> overheadMode = const Value.absent(),
                Value<double> overheadPercent = const Value.absent(),
                Value<double> overheadHourlyRate = const Value.absent(),
                Value<PlanTier> planTier = const Value.absent(),
              }) => BusinessSettingsCompanion(
                id: id,
                overheadMode: overheadMode,
                overheadPercent: overheadPercent,
                overheadHourlyRate: overheadHourlyRate,
                planTier: planTier,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<OverheadMode> overheadMode = const Value.absent(),
                Value<double> overheadPercent = const Value.absent(),
                Value<double> overheadHourlyRate = const Value.absent(),
                Value<PlanTier> planTier = const Value.absent(),
              }) => BusinessSettingsCompanion.insert(
                id: id,
                overheadMode: overheadMode,
                overheadPercent: overheadPercent,
                overheadHourlyRate: overheadHourlyRate,
                planTier: planTier,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BusinessSettingsTable, BusinessSetting>(table),
                  BaseReferences<_$AppDatabase, $BusinessSettingsTable, BusinessSetting>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BusinessSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessSettingsTable,
      BusinessSetting,
      $$BusinessSettingsTableFilterComposer,
      $$BusinessSettingsTableOrderingComposer,
      $$BusinessSettingsTableAnnotationComposer,
      $$BusinessSettingsTableCreateCompanionBuilder,
      $$BusinessSettingsTableUpdateCompanionBuilder,
      (BusinessSetting, BaseReferences<_$AppDatabase, $BusinessSettingsTable, BusinessSetting>),
      BusinessSetting,
      PrefetchHooks Function()
    >;
typedef $$OrdersTableCreateCompanionBuilder = OrdersCompanion Function({
  Value<int> id,
  required String customerName,
  Value<String?> customerContact,
  required OrderStatus status,
  required double totalAmountPkr,
  Value<double> advancePaidPkr,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime?> deliveredAt,
});
typedef $$OrdersTableUpdateCompanionBuilder = OrdersCompanion Function({
  Value<int> id,
  Value<String> customerName,
  Value<String?> customerContact,
  Value<OrderStatus> status,
  Value<double> totalAmountPkr,
  Value<double> advancePaidPkr,
  Value<String?> notes,
  Value<DateTime> createdAt,
  Value<DateTime?> deliveredAt,
});

final class $$OrdersTableReferences extends BaseReferences<_$AppDatabase, $OrdersTable, Order> {
  $$OrdersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OrderLinesTable, List<OrderLine>> _orderLinesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.orderLines, aliasName: 'orders__id__order_lines__order_id');

  $$OrderLinesTableProcessedTableManager get orderLinesRefs {
    final manager = $$OrderLinesTableTableManager(
      $_db,
      $_db.orderLines,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_orderLinesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TransactionsTable, List<LedgerTransaction>> _transactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.transactions, aliasName: 'orders__id__transactions__order_id');

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.orderId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$OrdersTableFilterComposer extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerName =>
      $composableBuilder(column: $table.customerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get customerContact =>
      $composableBuilder(column: $table.customerContact, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<OrderStatus, OrderStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get totalAmountPkr =>
      $composableBuilder(column: $table.totalAmountPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get advancePaidPkr =>
      $composableBuilder(column: $table.advancePaidPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get deliveredAt =>
      $composableBuilder(column: $table.deliveredAt, builder: (column) => ColumnFilters(column));

  Expression<bool> orderLinesRefs(Expression<bool> Function($$OrderLinesTableFilterComposer f) f) {
    final $$OrderLinesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLines,
      getReferencedColumn: (t) => t.orderId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrderLinesTableFilterComposer(
            $db: $db,
            $table: $db.orderLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(Expression<bool> Function($$TransactionsTableFilterComposer f) f) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.orderId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableOrderingComposer extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerName =>
      $composableBuilder(column: $table.customerName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get customerContact =>
      $composableBuilder(column: $table.customerContact, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get totalAmountPkr =>
      $composableBuilder(column: $table.totalAmountPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get advancePaidPkr =>
      $composableBuilder(column: $table.advancePaidPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get deliveredAt =>
      $composableBuilder(column: $table.deliveredAt, builder: (column) => ColumnOrderings(column));
}

class $$OrdersTableAnnotationComposer extends Composer<_$AppDatabase, $OrdersTable> {
  $$OrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customerName =>
      $composableBuilder(column: $table.customerName, builder: (column) => column);

  GeneratedColumn<String> get customerContact =>
      $composableBuilder(column: $table.customerContact, builder: (column) => column);

  GeneratedColumnWithTypeConverter<OrderStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<double> get totalAmountPkr =>
      $composableBuilder(column: $table.totalAmountPkr, builder: (column) => column);

  GeneratedColumn<double> get advancePaidPkr =>
      $composableBuilder(column: $table.advancePaidPkr, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deliveredAt =>
      $composableBuilder(column: $table.deliveredAt, builder: (column) => column);

  Expression<T> orderLinesRefs<T extends Object>(Expression<T> Function($$OrderLinesTableAnnotationComposer a) f) {
    final $$OrderLinesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.orderLines,
      getReferencedColumn: (t) => t.orderId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrderLinesTableAnnotationComposer(
            $db: $db,
            $table: $db.orderLines,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(Expression<T> Function($$TransactionsTableAnnotationComposer a) f) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.orderId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$OrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTable,
          Order,
          $$OrdersTableFilterComposer,
          $$OrdersTableOrderingComposer,
          $$OrdersTableAnnotationComposer,
          $$OrdersTableCreateCompanionBuilder,
          $$OrdersTableUpdateCompanionBuilder,
          (Order, $$OrdersTableReferences),
          Order,
          PrefetchHooks Function({bool orderLinesRefs, bool transactionsRefs})
        > {
  $$OrdersTableTableManager(_$AppDatabase db, $OrdersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$OrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$OrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$OrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String?> customerContact = const Value.absent(),
                Value<OrderStatus> status = const Value.absent(),
                Value<double> totalAmountPkr = const Value.absent(),
                Value<double> advancePaidPkr = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> deliveredAt = const Value.absent(),
              }) => OrdersCompanion(
                id: id,
                customerName: customerName,
                customerContact: customerContact,
                status: status,
                totalAmountPkr: totalAmountPkr,
                advancePaidPkr: advancePaidPkr,
                notes: notes,
                createdAt: createdAt,
                deliveredAt: deliveredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String customerName,
                Value<String?> customerContact = const Value.absent(),
                required OrderStatus status,
                required double totalAmountPkr,
                Value<double> advancePaidPkr = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> deliveredAt = const Value.absent(),
              }) => OrdersCompanion.insert(
                id: id,
                customerName: customerName,
                customerContact: customerContact,
                status: status,
                totalAmountPkr: totalAmountPkr,
                advancePaidPkr: advancePaidPkr,
                notes: notes,
                createdAt: createdAt,
                deliveredAt: deliveredAt,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable<$OrdersTable, Order>(table), $$OrdersTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({orderLinesRefs = false, transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (orderLinesRefs) db.orderLines, if (transactionsRefs) db.transactions],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (orderLinesRefs)
                    await $_getPrefetchedDataByColumns<Order, $OrdersTable, OrderLine, $OrderLinesTable>(
                      currentTable: table,
                      referencedTable: $$OrdersTableReferences._orderLinesRefsTable(db),
                      managerFromTypedResult: (p0) => $$OrdersTableReferences(db, table, p0).orderLinesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'order_id',
                      typedResults: items,
                    ),
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<Order, $OrdersTable, LedgerTransaction, $TransactionsTable>(
                      currentTable: table,
                      referencedTable: $$OrdersTableReferences._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$OrdersTableReferences(db, table, p0).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'order_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$OrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTable,
      Order,
      $$OrdersTableFilterComposer,
      $$OrdersTableOrderingComposer,
      $$OrdersTableAnnotationComposer,
      $$OrdersTableCreateCompanionBuilder,
      $$OrdersTableUpdateCompanionBuilder,
      (Order, $$OrdersTableReferences),
      Order,
      PrefetchHooks Function({bool orderLinesRefs, bool transactionsRefs})
    >;
typedef $$OrderLinesTableCreateCompanionBuilder = OrderLinesCompanion Function({
  Value<int> id,
  required int orderId,
  required int recipeId,
  required double qtyPortions,
  required double unitPricePkr,
  Value<double> unitCostSnapshotPkr,
});
typedef $$OrderLinesTableUpdateCompanionBuilder = OrderLinesCompanion Function({
  Value<int> id,
  Value<int> orderId,
  Value<int> recipeId,
  Value<double> qtyPortions,
  Value<double> unitPricePkr,
  Value<double> unitCostSnapshotPkr,
});

final class $$OrderLinesTableReferences extends BaseReferences<_$AppDatabase, $OrderLinesTable, OrderLine> {
  $$OrderLinesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$AppDatabase db) => db.orders.createAlias('order_lines__order_id__orders__id');

  $$OrdersTableProcessedTableManager get orderId {
    final $_column = $_itemColumn<int>('order_id')!;

    final manager = $$OrdersTableTableManager($_db, $_db.orders).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('order_lines__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager = $$RecipesTableTableManager($_db, $_db.recipes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$OrderLinesTableFilterComposer extends Composer<_$AppDatabase, $OrderLinesTable> {
  $$OrderLinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get qtyPortions =>
      $composableBuilder(column: $table.qtyPortions, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitPricePkr =>
      $composableBuilder(column: $table.unitPricePkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get unitCostSnapshotPkr =>
      $composableBuilder(column: $table.unitCostSnapshotPkr, builder: (column) => ColumnFilters(column));

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderLinesTableOrderingComposer extends Composer<_$AppDatabase, $OrderLinesTable> {
  $$OrderLinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get qtyPortions =>
      $composableBuilder(column: $table.qtyPortions, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitPricePkr =>
      $composableBuilder(column: $table.unitPricePkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get unitCostSnapshotPkr =>
      $composableBuilder(column: $table.unitCostSnapshotPkr, builder: (column) => ColumnOrderings(column));

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderLinesTableAnnotationComposer extends Composer<_$AppDatabase, $OrderLinesTable> {
  $$OrderLinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get qtyPortions =>
      $composableBuilder(column: $table.qtyPortions, builder: (column) => column);

  GeneratedColumn<double> get unitPricePkr =>
      $composableBuilder(column: $table.unitPricePkr, builder: (column) => column);

  GeneratedColumn<double> get unitCostSnapshotPkr =>
      $composableBuilder(column: $table.unitCostSnapshotPkr, builder: (column) => column);

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OrderLinesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderLinesTable,
          OrderLine,
          $$OrderLinesTableFilterComposer,
          $$OrderLinesTableOrderingComposer,
          $$OrderLinesTableAnnotationComposer,
          $$OrderLinesTableCreateCompanionBuilder,
          $$OrderLinesTableUpdateCompanionBuilder,
          (OrderLine, $$OrderLinesTableReferences),
          OrderLine,
          PrefetchHooks Function({bool orderId, bool recipeId})
        > {
  $$OrderLinesTableTableManager(_$AppDatabase db, $OrderLinesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$OrderLinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$OrderLinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$OrderLinesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> orderId = const Value.absent(),
                Value<int> recipeId = const Value.absent(),
                Value<double> qtyPortions = const Value.absent(),
                Value<double> unitPricePkr = const Value.absent(),
                Value<double> unitCostSnapshotPkr = const Value.absent(),
              }) => OrderLinesCompanion(
                id: id,
                orderId: orderId,
                recipeId: recipeId,
                qtyPortions: qtyPortions,
                unitPricePkr: unitPricePkr,
                unitCostSnapshotPkr: unitCostSnapshotPkr,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int orderId,
                required int recipeId,
                required double qtyPortions,
                required double unitPricePkr,
                Value<double> unitCostSnapshotPkr = const Value.absent(),
              }) => OrderLinesCompanion.insert(
                id: id,
                orderId: orderId,
                recipeId: recipeId,
                qtyPortions: qtyPortions,
                unitPricePkr: unitPricePkr,
                unitCostSnapshotPkr: unitCostSnapshotPkr,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$OrderLinesTable, OrderLine>(table), $$OrderLinesTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({orderId = false, recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.orderId,
                        referencedTable: $$OrderLinesTableReferences._orderIdTable(db),
                        referencedColumn: $$OrderLinesTableReferences._orderIdTable(db).id,
                      ) as T;
                    }
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$OrderLinesTableReferences._recipeIdTable(db),
                        referencedColumn: $$OrderLinesTableReferences._recipeIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$OrderLinesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderLinesTable,
      OrderLine,
      $$OrderLinesTableFilterComposer,
      $$OrderLinesTableOrderingComposer,
      $$OrderLinesTableAnnotationComposer,
      $$OrderLinesTableCreateCompanionBuilder,
      $$OrderLinesTableUpdateCompanionBuilder,
      (OrderLine, $$OrderLinesTableReferences),
      OrderLine,
      PrefetchHooks Function({bool orderId, bool recipeId})
    >;
typedef $$CampaignsTableCreateCompanionBuilder = CampaignsCompanion Function({
  Value<int> id,
  required String name,
  required String channel,
  Value<double> spendPkr,
  required DateTime startDate,
  required DateTime endDate,
  Value<String?> notes,
});
typedef $$CampaignsTableUpdateCompanionBuilder = CampaignsCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> channel,
  Value<double> spendPkr,
  Value<DateTime> startDate,
  Value<DateTime> endDate,
  Value<String?> notes,
});

final class $$CampaignsTableReferences extends BaseReferences<_$AppDatabase, $CampaignsTable, Campaign> {
  $$CampaignsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CampaignRecipesTable, List<CampaignRecipe>> _campaignRecipesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.campaignRecipes, aliasName: 'campaigns__id__campaign_recipes__campaign_id');

  $$CampaignRecipesTableProcessedTableManager get campaignRecipesRefs {
    final manager = $$CampaignRecipesTableTableManager(
      $_db,
      $_db.campaignRecipes,
    ).filter((f) => f.campaignId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_campaignRecipesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$TransactionsTable, List<LedgerTransaction>> _transactionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.transactions, aliasName: 'campaigns__id__transactions__campaign_id');

  $$TransactionsTableProcessedTableManager get transactionsRefs {
    final manager = $$TransactionsTableTableManager(
      $_db,
      $_db.transactions,
    ).filter((f) => f.campaignId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_transactionsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CampaignsTableFilterComposer extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get spendPkr =>
      $composableBuilder(column: $table.spendPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));

  Expression<bool> campaignRecipesRefs(Expression<bool> Function($$CampaignRecipesTableFilterComposer f) f) {
    final $$CampaignRecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campaignRecipes,
      getReferencedColumn: (t) => t.campaignId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignRecipesTableFilterComposer(
            $db: $db,
            $table: $db.campaignRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> transactionsRefs(Expression<bool> Function($$TransactionsTableFilterComposer f) f) {
    final $$TransactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.campaignId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableFilterComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CampaignsTableOrderingComposer extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get spendPkr =>
      $composableBuilder(column: $table.spendPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));
}

class $$CampaignsTableAnnotationComposer extends Composer<_$AppDatabase, $CampaignsTable> {
  $$CampaignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get channel => $composableBuilder(column: $table.channel, builder: (column) => column);

  GeneratedColumn<double> get spendPkr => $composableBuilder(column: $table.spendPkr, builder: (column) => column);

  GeneratedColumn<DateTime> get startDate => $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<DateTime> get endDate => $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);

  Expression<T> campaignRecipesRefs<T extends Object>(
    Expression<T> Function($$CampaignRecipesTableAnnotationComposer a) f,
  ) {
    final $$CampaignRecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.campaignRecipes,
      getReferencedColumn: (t) => t.campaignId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignRecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.campaignRecipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> transactionsRefs<T extends Object>(Expression<T> Function($$TransactionsTableAnnotationComposer a) f) {
    final $$TransactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.transactions,
      getReferencedColumn: (t) => t.campaignId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$TransactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.transactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CampaignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampaignsTable,
          Campaign,
          $$CampaignsTableFilterComposer,
          $$CampaignsTableOrderingComposer,
          $$CampaignsTableAnnotationComposer,
          $$CampaignsTableCreateCompanionBuilder,
          $$CampaignsTableUpdateCompanionBuilder,
          (Campaign, $$CampaignsTableReferences),
          Campaign,
          PrefetchHooks Function({bool campaignRecipesRefs, bool transactionsRefs})
        > {
  $$CampaignsTableTableManager(_$AppDatabase db, $CampaignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CampaignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CampaignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CampaignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> channel = const Value.absent(),
                Value<double> spendPkr = const Value.absent(),
                Value<DateTime> startDate = const Value.absent(),
                Value<DateTime> endDate = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => CampaignsCompanion(
                id: id,
                name: name,
                channel: channel,
                spendPkr: spendPkr,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required String channel,
                Value<double> spendPkr = const Value.absent(),
                required DateTime startDate,
                required DateTime endDate,
                Value<String?> notes = const Value.absent(),
              }) => CampaignsCompanion.insert(
                id: id,
                name: name,
                channel: channel,
                spendPkr: spendPkr,
                startDate: startDate,
                endDate: endDate,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable<$CampaignsTable, Campaign>(table), $$CampaignsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({campaignRecipesRefs = false, transactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (campaignRecipesRefs) db.campaignRecipes,
                if (transactionsRefs) db.transactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (campaignRecipesRefs)
                    await $_getPrefetchedDataByColumns<
                      Campaign,
                      $CampaignsTable,
                      CampaignRecipe,
                      $CampaignRecipesTable
                    >(
                      currentTable: table,
                      referencedTable: $$CampaignsTableReferences._campaignRecipesRefsTable(db),
                      managerFromTypedResult: (p0) => $$CampaignsTableReferences(db, table, p0).campaignRecipesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'campaign_id',
                      typedResults: items,
                    ),
                  if (transactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      Campaign,
                      $CampaignsTable,
                      LedgerTransaction,
                      $TransactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$CampaignsTableReferences._transactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$CampaignsTableReferences(db, table, p0).transactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'campaign_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CampaignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampaignsTable,
      Campaign,
      $$CampaignsTableFilterComposer,
      $$CampaignsTableOrderingComposer,
      $$CampaignsTableAnnotationComposer,
      $$CampaignsTableCreateCompanionBuilder,
      $$CampaignsTableUpdateCompanionBuilder,
      (Campaign, $$CampaignsTableReferences),
      Campaign,
      PrefetchHooks Function({bool campaignRecipesRefs, bool transactionsRefs})
    >;
typedef $$CampaignRecipesTableCreateCompanionBuilder = CampaignRecipesCompanion Function({
  Value<int> id,
  required int campaignId,
  required int recipeId,
});
typedef $$CampaignRecipesTableUpdateCompanionBuilder = CampaignRecipesCompanion Function({
  Value<int> id,
  Value<int> campaignId,
  Value<int> recipeId,
});

final class $$CampaignRecipesTableReferences
    extends BaseReferences<_$AppDatabase, $CampaignRecipesTable, CampaignRecipe> {
  $$CampaignRecipesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CampaignsTable _campaignIdTable(_$AppDatabase db) =>
      db.campaigns.createAlias('campaign_recipes__campaign_id__campaigns__id');

  $$CampaignsTableProcessedTableManager get campaignId {
    final $_column = $_itemColumn<int>('campaign_id')!;

    final manager = $$CampaignsTableTableManager($_db, $_db.campaigns).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_campaignIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RecipesTable _recipeIdTable(_$AppDatabase db) =>
      db.recipes.createAlias('campaign_recipes__recipe_id__recipes__id');

  $$RecipesTableProcessedTableManager get recipeId {
    final $_column = $_itemColumn<int>('recipe_id')!;

    final manager = $$RecipesTableTableManager($_db, $_db.recipes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_recipeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CampaignRecipesTableFilterComposer extends Composer<_$AppDatabase, $CampaignRecipesTable> {
  $$CampaignRecipesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  $$CampaignsTableFilterComposer get campaignId {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableFilterComposer get recipeId {
    final $$RecipesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableFilterComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampaignRecipesTableOrderingComposer extends Composer<_$AppDatabase, $CampaignRecipesTable> {
  $$CampaignRecipesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  $$CampaignsTableOrderingComposer get campaignId {
    final $$CampaignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableOrderingComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableOrderingComposer get recipeId {
    final $$RecipesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableOrderingComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampaignRecipesTableAnnotationComposer extends Composer<_$AppDatabase, $CampaignRecipesTable> {
  $$CampaignRecipesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  $$CampaignsTableAnnotationComposer get campaignId {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RecipesTableAnnotationComposer get recipeId {
    final $$RecipesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.recipeId,
      referencedTable: $db.recipes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RecipesTableAnnotationComposer(
            $db: $db,
            $table: $db.recipes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CampaignRecipesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CampaignRecipesTable,
          CampaignRecipe,
          $$CampaignRecipesTableFilterComposer,
          $$CampaignRecipesTableOrderingComposer,
          $$CampaignRecipesTableAnnotationComposer,
          $$CampaignRecipesTableCreateCompanionBuilder,
          $$CampaignRecipesTableUpdateCompanionBuilder,
          (CampaignRecipe, $$CampaignRecipesTableReferences),
          CampaignRecipe,
          PrefetchHooks Function({bool campaignId, bool recipeId})
        > {
  $$CampaignRecipesTableTableManager(_$AppDatabase db, $CampaignRecipesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CampaignRecipesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CampaignRecipesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CampaignRecipesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> campaignId = const Value.absent(),
            Value<int> recipeId = const Value.absent(),
          }) => CampaignRecipesCompanion(id: id, campaignId: campaignId, recipeId: recipeId),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int campaignId,
            required int recipeId,
          }) => CampaignRecipesCompanion.insert(id: id, campaignId: campaignId, recipeId: recipeId),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CampaignRecipesTable, CampaignRecipe>(table),
                  $$CampaignRecipesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({campaignId = false, recipeId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (campaignId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.campaignId,
                        referencedTable: $$CampaignRecipesTableReferences._campaignIdTable(db),
                        referencedColumn: $$CampaignRecipesTableReferences._campaignIdTable(db).id,
                      ) as T;
                    }
                    if (recipeId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.recipeId,
                        referencedTable: $$CampaignRecipesTableReferences._recipeIdTable(db),
                        referencedColumn: $$CampaignRecipesTableReferences._recipeIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$CampaignRecipesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CampaignRecipesTable,
      CampaignRecipe,
      $$CampaignRecipesTableFilterComposer,
      $$CampaignRecipesTableOrderingComposer,
      $$CampaignRecipesTableAnnotationComposer,
      $$CampaignRecipesTableCreateCompanionBuilder,
      $$CampaignRecipesTableUpdateCompanionBuilder,
      (CampaignRecipe, $$CampaignRecipesTableReferences),
      CampaignRecipe,
      PrefetchHooks Function({bool campaignId, bool recipeId})
    >;
typedef $$TransactionsTableCreateCompanionBuilder = TransactionsCompanion Function({
  Value<int> id,
  required TxDirection direction,
  required TxCategory category,
  required double amountPkr,
  required PaymentMethod paymentMethod,
  Value<int?> orderId,
  Value<int?> purchaseLotId,
  Value<int?> campaignId,
  Value<String?> notes,
  Value<DateTime> occurredAt,
});
typedef $$TransactionsTableUpdateCompanionBuilder = TransactionsCompanion Function({
  Value<int> id,
  Value<TxDirection> direction,
  Value<TxCategory> category,
  Value<double> amountPkr,
  Value<PaymentMethod> paymentMethod,
  Value<int?> orderId,
  Value<int?> purchaseLotId,
  Value<int?> campaignId,
  Value<String?> notes,
  Value<DateTime> occurredAt,
});

final class $$TransactionsTableReferences extends BaseReferences<_$AppDatabase, $TransactionsTable, LedgerTransaction> {
  $$TransactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $OrdersTable _orderIdTable(_$AppDatabase db) => db.orders.createAlias('transactions__order_id__orders__id');

  $$OrdersTableProcessedTableManager? get orderId {
    final $_column = $_itemColumn<int>('order_id');
    if ($_column == null) return null;
    final manager = $$OrdersTableTableManager($_db, $_db.orders).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_orderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $PurchaseLotsTable _purchaseLotIdTable(_$AppDatabase db) =>
      db.purchaseLots.createAlias('transactions__purchase_lot_id__purchase_lots__id');

  $$PurchaseLotsTableProcessedTableManager? get purchaseLotId {
    final $_column = $_itemColumn<int>('purchase_lot_id');
    if ($_column == null) return null;
    final manager = $$PurchaseLotsTableTableManager($_db, $_db.purchaseLots).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseLotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $CampaignsTable _campaignIdTable(_$AppDatabase db) =>
      db.campaigns.createAlias('transactions__campaign_id__campaigns__id');

  $$CampaignsTableProcessedTableManager? get campaignId {
    final $_column = $_itemColumn<int>('campaign_id');
    if ($_column == null) return null;
    final manager = $$CampaignsTableTableManager($_db, $_db.campaigns).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_campaignIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$TransactionsTableFilterComposer extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<TxDirection, TxDirection, String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnWithTypeConverterFilters<TxCategory, TxCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<double> get amountPkr =>
      $composableBuilder(column: $table.amountPkr, builder: (column) => ColumnFilters(column));

  ColumnWithTypeConverterFilters<PaymentMethod, PaymentMethod, String> get paymentMethod =>
      $composableBuilder(column: $table.paymentMethod, builder: (column) => ColumnWithTypeConverterFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => ColumnFilters(column));

  $$OrdersTableFilterComposer get orderId {
    final $$OrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableFilterComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseLotsTableFilterComposer get purchaseLotId {
    final $$PurchaseLotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLotId,
      referencedTable: $db.purchaseLots,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PurchaseLotsTableFilterComposer(
            $db: $db,
            $table: $db.purchaseLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableFilterComposer get campaignId {
    final $$CampaignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableFilterComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableOrderingComposer extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amountPkr =>
      $composableBuilder(column: $table.amountPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get paymentMethod =>
      $composableBuilder(column: $table.paymentMethod, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => ColumnOrderings(column));

  $$OrdersTableOrderingComposer get orderId {
    final $$OrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableOrderingComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseLotsTableOrderingComposer get purchaseLotId {
    final $$PurchaseLotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLotId,
      referencedTable: $db.purchaseLots,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PurchaseLotsTableOrderingComposer(
            $db: $db,
            $table: $db.purchaseLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableOrderingComposer get campaignId {
    final $$CampaignsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableOrderingComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableAnnotationComposer extends Composer<_$AppDatabase, $TransactionsTable> {
  $$TransactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TxDirection, String> get direction =>
      $composableBuilder(column: $table.direction, builder: (column) => column);

  GeneratedColumnWithTypeConverter<TxCategory, String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<double> get amountPkr => $composableBuilder(column: $table.amountPkr, builder: (column) => column);

  GeneratedColumnWithTypeConverter<PaymentMethod, String> get paymentMethod =>
      $composableBuilder(column: $table.paymentMethod, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get occurredAt =>
      $composableBuilder(column: $table.occurredAt, builder: (column) => column);

  $$OrdersTableAnnotationComposer get orderId {
    final $$OrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.orderId,
      referencedTable: $db.orders,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$OrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.orders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseLotsTableAnnotationComposer get purchaseLotId {
    final $$PurchaseLotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseLotId,
      referencedTable: $db.purchaseLots,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PurchaseLotsTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseLots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CampaignsTableAnnotationComposer get campaignId {
    final $$CampaignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.campaignId,
      referencedTable: $db.campaigns,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CampaignsTableAnnotationComposer(
            $db: $db,
            $table: $db.campaigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TransactionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TransactionsTable,
          LedgerTransaction,
          $$TransactionsTableFilterComposer,
          $$TransactionsTableOrderingComposer,
          $$TransactionsTableAnnotationComposer,
          $$TransactionsTableCreateCompanionBuilder,
          $$TransactionsTableUpdateCompanionBuilder,
          (LedgerTransaction, $$TransactionsTableReferences),
          LedgerTransaction,
          PrefetchHooks Function({bool orderId, bool purchaseLotId, bool campaignId})
        > {
  $$TransactionsTableTableManager(_$AppDatabase db, $TransactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$TransactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$TransactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$TransactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<TxDirection> direction = const Value.absent(),
                Value<TxCategory> category = const Value.absent(),
                Value<double> amountPkr = const Value.absent(),
                Value<PaymentMethod> paymentMethod = const Value.absent(),
                Value<int?> orderId = const Value.absent(),
                Value<int?> purchaseLotId = const Value.absent(),
                Value<int?> campaignId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
              }) => TransactionsCompanion(
                id: id,
                direction: direction,
                category: category,
                amountPkr: amountPkr,
                paymentMethod: paymentMethod,
                orderId: orderId,
                purchaseLotId: purchaseLotId,
                campaignId: campaignId,
                notes: notes,
                occurredAt: occurredAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required TxDirection direction,
                required TxCategory category,
                required double amountPkr,
                required PaymentMethod paymentMethod,
                Value<int?> orderId = const Value.absent(),
                Value<int?> purchaseLotId = const Value.absent(),
                Value<int?> campaignId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> occurredAt = const Value.absent(),
              }) => TransactionsCompanion.insert(
                id: id,
                direction: direction,
                category: category,
                amountPkr: amountPkr,
                paymentMethod: paymentMethod,
                orderId: orderId,
                purchaseLotId: purchaseLotId,
                campaignId: campaignId,
                notes: notes,
                occurredAt: occurredAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TransactionsTable, LedgerTransaction>(table),
                  $$TransactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({orderId = false, purchaseLotId = false, campaignId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (orderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.orderId,
                        referencedTable: $$TransactionsTableReferences._orderIdTable(db),
                        referencedColumn: $$TransactionsTableReferences._orderIdTable(db).id,
                      ) as T;
                    }
                    if (purchaseLotId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.purchaseLotId,
                        referencedTable: $$TransactionsTableReferences._purchaseLotIdTable(db),
                        referencedColumn: $$TransactionsTableReferences._purchaseLotIdTable(db).id,
                      ) as T;
                    }
                    if (campaignId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.campaignId,
                        referencedTable: $$TransactionsTableReferences._campaignIdTable(db),
                        referencedColumn: $$TransactionsTableReferences._campaignIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$TransactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TransactionsTable,
      LedgerTransaction,
      $$TransactionsTableFilterComposer,
      $$TransactionsTableOrderingComposer,
      $$TransactionsTableAnnotationComposer,
      $$TransactionsTableCreateCompanionBuilder,
      $$TransactionsTableUpdateCompanionBuilder,
      (LedgerTransaction, $$TransactionsTableReferences),
      LedgerTransaction,
      PrefetchHooks Function({bool orderId, bool purchaseLotId, bool campaignId})
    >;
typedef $$StockCountsTableCreateCompanionBuilder = StockCountsCompanion Function({
  Value<int> id,
  required int itemId,
  required double systemQtyInStockUnit,
  required double physicalQtyInStockUnit,
  required double varianceQty,
  required double varianceCostPkr,
  Value<String?> notes,
  Value<DateTime> countedAt,
});
typedef $$StockCountsTableUpdateCompanionBuilder = StockCountsCompanion Function({
  Value<int> id,
  Value<int> itemId,
  Value<double> systemQtyInStockUnit,
  Value<double> physicalQtyInStockUnit,
  Value<double> varianceQty,
  Value<double> varianceCostPkr,
  Value<String?> notes,
  Value<DateTime> countedAt,
});

final class $$StockCountsTableReferences extends BaseReferences<_$AppDatabase, $StockCountsTable, StockCount> {
  $$StockCountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ItemsTable _itemIdTable(_$AppDatabase db) => db.items.createAlias('stock_counts__item_id__items__id');

  $$ItemsTableProcessedTableManager get itemId {
    final $_column = $_itemColumn<int>('item_id')!;

    final manager = $$ItemsTableTableManager($_db, $_db.items).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_itemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$StockCountsTableFilterComposer extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get systemQtyInStockUnit =>
      $composableBuilder(column: $table.systemQtyInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get physicalQtyInStockUnit =>
      $composableBuilder(column: $table.physicalQtyInStockUnit, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get varianceQty =>
      $composableBuilder(column: $table.varianceQty, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get varianceCostPkr =>
      $composableBuilder(column: $table.varianceCostPkr, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get countedAt =>
      $composableBuilder(column: $table.countedAt, builder: (column) => ColumnFilters(column));

  $$ItemsTableFilterComposer get itemId {
    final $$ItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableFilterComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockCountsTableOrderingComposer extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get systemQtyInStockUnit =>
      $composableBuilder(column: $table.systemQtyInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get physicalQtyInStockUnit =>
      $composableBuilder(column: $table.physicalQtyInStockUnit, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get varianceQty =>
      $composableBuilder(column: $table.varianceQty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get varianceCostPkr =>
      $composableBuilder(column: $table.varianceCostPkr, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get countedAt =>
      $composableBuilder(column: $table.countedAt, builder: (column) => ColumnOrderings(column));

  $$ItemsTableOrderingComposer get itemId {
    final $$ItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableOrderingComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockCountsTableAnnotationComposer extends Composer<_$AppDatabase, $StockCountsTable> {
  $$StockCountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get systemQtyInStockUnit =>
      $composableBuilder(column: $table.systemQtyInStockUnit, builder: (column) => column);

  GeneratedColumn<double> get physicalQtyInStockUnit =>
      $composableBuilder(column: $table.physicalQtyInStockUnit, builder: (column) => column);

  GeneratedColumn<double> get varianceQty =>
      $composableBuilder(column: $table.varianceQty, builder: (column) => column);

  GeneratedColumn<double> get varianceCostPkr =>
      $composableBuilder(column: $table.varianceCostPkr, builder: (column) => column);

  GeneratedColumn<String> get notes => $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<DateTime> get countedAt => $composableBuilder(column: $table.countedAt, builder: (column) => column);

  $$ItemsTableAnnotationComposer get itemId {
    final $$ItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.itemId,
      referencedTable: $db.items,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.items,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockCountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockCountsTable,
          StockCount,
          $$StockCountsTableFilterComposer,
          $$StockCountsTableOrderingComposer,
          $$StockCountsTableAnnotationComposer,
          $$StockCountsTableCreateCompanionBuilder,
          $$StockCountsTableUpdateCompanionBuilder,
          (StockCount, $$StockCountsTableReferences),
          StockCount,
          PrefetchHooks Function({bool itemId})
        > {
  $$StockCountsTableTableManager(_$AppDatabase db, $StockCountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$StockCountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$StockCountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$StockCountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> itemId = const Value.absent(),
                Value<double> systemQtyInStockUnit = const Value.absent(),
                Value<double> physicalQtyInStockUnit = const Value.absent(),
                Value<double> varianceQty = const Value.absent(),
                Value<double> varianceCostPkr = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<DateTime> countedAt = const Value.absent(),
              }) => StockCountsCompanion(
                id: id,
                itemId: itemId,
                systemQtyInStockUnit: systemQtyInStockUnit,
                physicalQtyInStockUnit: physicalQtyInStockUnit,
                varianceQty: varianceQty,
                varianceCostPkr: varianceCostPkr,
                notes: notes,
                countedAt: countedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int itemId,
                required double systemQtyInStockUnit,
                required double physicalQtyInStockUnit,
                required double varianceQty,
                required double varianceCostPkr,
                Value<String?> notes = const Value.absent(),
                Value<DateTime> countedAt = const Value.absent(),
              }) => StockCountsCompanion.insert(
                id: id,
                itemId: itemId,
                systemQtyInStockUnit: systemQtyInStockUnit,
                physicalQtyInStockUnit: physicalQtyInStockUnit,
                varianceQty: varianceQty,
                varianceCostPkr: varianceCostPkr,
                notes: notes,
                countedAt: countedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (e.readTable<$StockCountsTable, StockCount>(table), $$StockCountsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({itemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (itemId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.itemId,
                        referencedTable: $$StockCountsTableReferences._itemIdTable(db),
                        referencedColumn: $$StockCountsTableReferences._itemIdTable(db).id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StockCountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockCountsTable,
      StockCount,
      $$StockCountsTableFilterComposer,
      $$StockCountsTableOrderingComposer,
      $$StockCountsTableAnnotationComposer,
      $$StockCountsTableCreateCompanionBuilder,
      $$StockCountsTableUpdateCompanionBuilder,
      (StockCount, $$StockCountsTableReferences),
      StockCount,
      PrefetchHooks Function({bool itemId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ItemsTableTableManager get items => $$ItemsTableTableManager(_db, _db.items);
  $$UnitConversionsTableTableManager get unitConversions =>
      $$UnitConversionsTableTableManager(_db, _db.unitConversions);
  $$OpeningBalancesTableTableManager get openingBalances =>
      $$OpeningBalancesTableTableManager(_db, _db.openingBalances);
  $$StockMovementsTableTableManager get stockMovements => $$StockMovementsTableTableManager(_db, _db.stockMovements);
  $$PurchaseLotsTableTableManager get purchaseLots => $$PurchaseLotsTableTableManager(_db, _db.purchaseLots);
  $$RecipesTableTableManager get recipes => $$RecipesTableTableManager(_db, _db.recipes);
  $$RecipeLinesTableTableManager get recipeLines => $$RecipeLinesTableTableManager(_db, _db.recipeLines);
  $$BusinessSettingsTableTableManager get businessSettings =>
      $$BusinessSettingsTableTableManager(_db, _db.businessSettings);
  $$OrdersTableTableManager get orders => $$OrdersTableTableManager(_db, _db.orders);
  $$OrderLinesTableTableManager get orderLines => $$OrderLinesTableTableManager(_db, _db.orderLines);
  $$CampaignsTableTableManager get campaigns => $$CampaignsTableTableManager(_db, _db.campaigns);
  $$CampaignRecipesTableTableManager get campaignRecipes =>
      $$CampaignRecipesTableTableManager(_db, _db.campaignRecipes);
  $$TransactionsTableTableManager get transactions => $$TransactionsTableTableManager(_db, _db.transactions);
  $$StockCountsTableTableManager get stockCounts => $$StockCountsTableTableManager(_db, _db.stockCounts);
}
