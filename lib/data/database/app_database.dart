import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../domain/costing_engine.dart';
import '../../domain/unit_converter.dart';

part 'app_database.g.dart';

enum ItemCategory { ingredient, packaging }

enum MovementType { opening, purchase, consumption, wastage, varianceAdjustment }

class MovementTypeConverter extends TypeConverter<MovementType, String> {
  const MovementTypeConverter();
  @override
  MovementType fromSql(String fromDb) => MovementType.values.firstWhere((v) => toSql(v) == fromDb);
  @override
  String toSql(MovementType value) => value.name.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]}').toUpperCase();
}

enum OverheadMode { percent, hourly }

class OverheadModeConverter extends TypeConverter<OverheadMode, String> {
  const OverheadModeConverter();
  @override
  OverheadMode fromSql(String fromDb) => OverheadMode.values.byName(fromDb.toLowerCase());
  @override
  String toSql(OverheadMode value) => value.name.toUpperCase();
}

enum OrderStatus {
  pending('PENDING'),
  inPrep('IN_PREP'),
  delivered('DELIVERED'),
  cancelled('CANCELLED');

  const OrderStatus(this.sql);
  final String sql;
  bool get isActive => this == pending || this == inPrep;
}

class OrderStatusConverter extends TypeConverter<OrderStatus, String> {
  const OrderStatusConverter();
  @override
  OrderStatus fromSql(String fromDb) => OrderStatus.values.firstWhere((s) => s.sql == fromDb);
  @override
  String toSql(OrderStatus value) => value.sql;
}

abstract interface class SqlEnum {
  String get sql;
}

class _SqlEnumConverter<T extends SqlEnum> extends TypeConverter<T, String> {
  const _SqlEnumConverter(this.values);
  final List<T> values;
  @override
  T fromSql(String fromDb) => values.firstWhere((v) => v.sql == fromDb);
  @override
  String toSql(T value) => value.sql;
}

T _parseSql<T extends SqlEnum>(List<T> values, String raw, String name) =>
    values.where((v) => v.sql == raw).firstOrNull ?? (throw ArgumentError.value(raw, name, 'Unknown value'));

enum TxDirection implements SqlEnum {
  inflow('INFLOW'),
  outflow('OUTFLOW');

  const TxDirection(this.sql);
  @override
  final String sql;
}

enum TxCategory implements SqlEnum {
  orderPayment('ORDER_PAYMENT', 'Order Payment'),
  supplierPayment('SUPPLIER_PAYMENT', 'Supplier Payment'),
  operatingExpense('OPERATING_EXPENSE', 'Operating Expense'),
  marketingExpense('MARKETING_EXPENSE', 'Marketing Expense'),
  other('OTHER', 'Other');

  const TxCategory(this.sql, this.label);
  @override
  final String sql;
  final String label;

  bool allows(TxDirection d) => switch (this) {
    orderPayment => d == TxDirection.inflow,
    supplierPayment || operatingExpense || marketingExpense => d == TxDirection.outflow,
    other => true,
  };
}

enum PaymentMethod implements SqlEnum {
  cash('CASH', 'Cash'),
  bankTransfer('BANK_TRANSFER', 'Bank'),
  mobileWallet('MOBILE_WALLET', 'Mobile Wallet');

  const PaymentMethod(this.sql, this.label);
  @override
  final String sql;
  final String label;
}

enum PlanTier implements SqlEnum {
  basic('BASIC'),
  standard('STANDARD');

  const PlanTier(this.sql);
  @override
  final String sql;
}

class TxDirectionConverter extends _SqlEnumConverter<TxDirection> {
  const TxDirectionConverter() : super(TxDirection.values);
}

class TxCategoryConverter extends _SqlEnumConverter<TxCategory> {
  const TxCategoryConverter() : super(TxCategory.values);
}

class PaymentMethodConverter extends _SqlEnumConverter<PaymentMethod> {
  const PaymentMethodConverter() : super(PaymentMethod.values);
}

class PlanTierConverter extends _SqlEnumConverter<PlanTier> {
  const PlanTierConverter() : super(PlanTier.values);
}

class Items extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80).unique()();
  TextColumn get category => textEnum<ItemCategory>()();
  TextColumn get purchaseUnit => text()();
  TextColumn get stockUnit => text()();
  TextColumn get recipeUnit => text()();
  RealColumn get edibleYieldPct => real().withDefault(const Constant(100.0))();
  RealColumn get lowStockThreshold => real().withDefault(const Constant(0.0))();
  RealColumn get currentStockQty => real().withDefault(const Constant(0.0))();
  RealColumn get weightedAvgCost => real().withDefault(const Constant(0.0))();
}

class UnitConversions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(Items, #id, onDelete: KeyAction.cascade)();
  TextColumn get fromUnit => text()();
  TextColumn get toUnit => text()();
  RealColumn get conversionFactor => real().check(conversionFactor.isBiggerThanValue(0))();

  @override
  List<Set<Column>> get uniqueKeys => [
    {itemId, fromUnit, toUnit},
  ];
}

class OpeningBalances extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get recordedAt => dateTime().withDefault(currentDateAndTime)();
  RealColumn get openingCashPkr => real()();
  TextColumn get notes => text().nullable()();
}

class StockMovements extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(Items, #id)();
  TextColumn get movementType => text().map(const MovementTypeConverter())();
  RealColumn get qtyInStockUnit => real()();
  RealColumn get unitCost => real().withDefault(const Constant(0.0))();
  TextColumn get reason => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class PurchaseLots extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(Items, #id)();
  RealColumn get qtyInPurchaseUnit => real()();
  TextColumn get purchaseUnit => text()();
  RealColumn get qtyInStockUnit => real()();
  RealColumn get remainingQtyInStockUnit => real()();
  RealColumn get totalCostPkr => real()();
  RealColumn get unitCostInStockUnit => real()();
  TextColumn get supplierName => text().nullable()();
  DateTimeColumn get purchasedAt => dateTime()();
}

class Recipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80).unique()();
  RealColumn get standardBatchYield => real().check(standardBatchYield.isBiggerThanValue(0))();
  RealColumn get sellingPricePkr => real().withDefault(const Constant(0.0))();
  TextColumn get overheadMode => text().map(const OverheadModeConverter()).nullable()();
  RealColumn get overheadValue => real().nullable()();
  RealColumn get kitchenHoursPerBatch => real().withDefault(const Constant(0.0))();
  RealColumn get wastageAllowancePct => real().withDefault(const Constant(0.0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class RecipeLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get recipeId => integer().references(Recipes, #id, onDelete: KeyAction.cascade)();
  IntColumn get itemId => integer().references(Items, #id)();
  RealColumn get qtyPerBatch => real().check(qtyPerBatch.isBiggerThanValue(0))();
  TextColumn get recipeUnit => text()();
}

class BusinessSettings extends Table {
  IntColumn get id => integer().check(id.equals(1))();
  TextColumn get overheadMode => text().map(const OverheadModeConverter()).withDefault(const Constant('PERCENT'))();
  RealColumn get overheadPercent => real().withDefault(const Constant(10.0))();
  RealColumn get overheadHourlyRate => real().withDefault(const Constant(0.0))();
  TextColumn get planTier => text().map(const PlanTierConverter()).withDefault(const Constant('STANDARD'))();

  @override
  Set<Column> get primaryKey => {id};
}

class Orders extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get customerName => text().withLength(min: 1, max: 80)();
  TextColumn get customerContact => text().nullable()();
  TextColumn get status => text().map(const OrderStatusConverter())();
  RealColumn get totalAmountPkr => real()();
  RealColumn get advancePaidPkr => real().withDefault(const Constant(0.0))();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get deliveredAt => dateTime().nullable()();
}

class OrderLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get orderId => integer().references(Orders, #id, onDelete: KeyAction.cascade)();
  IntColumn get recipeId => integer().references(Recipes, #id)();
  RealColumn get qtyPortions => real().check(qtyPortions.isBiggerThanValue(0))();
  RealColumn get unitPricePkr => real()();
  RealColumn get unitCostSnapshotPkr => real().withDefault(const Constant(0.0))();
}

class Campaigns extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 80)();
  TextColumn get channel => text()();
  RealColumn get spendPkr => real().withDefault(const Constant(0.0))();
  DateTimeColumn get startDate => dateTime()();
  DateTimeColumn get endDate => dateTime()();
  TextColumn get notes => text().nullable()();
}

class CampaignRecipes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get campaignId => integer().references(Campaigns, #id, onDelete: KeyAction.cascade)();
  IntColumn get recipeId => integer().references(Recipes, #id)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {campaignId, recipeId},
  ];
}

@DataClassName('LedgerTransaction')
class Transactions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get direction => text().map(const TxDirectionConverter())();
  TextColumn get category => text().map(const TxCategoryConverter())();
  RealColumn get amountPkr => real().check(amountPkr.isBiggerThanValue(0))();
  TextColumn get paymentMethod => text().map(const PaymentMethodConverter())();
  IntColumn get orderId => integer().nullable().references(Orders, #id)();
  IntColumn get purchaseLotId => integer().nullable().references(PurchaseLots, #id)();
  IntColumn get campaignId => integer().nullable().references(Campaigns, #id)();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get occurredAt => dateTime().withDefault(currentDateAndTime)();
}

class CashAndMarginSummary {
  const CashAndMarginSummary({
    required this.openingCashPkr,
    required this.totalInflowsPkr,
    required this.totalOutflowsPkr,
    required this.cashInHandPkr,
    required this.deliveredSalesPkr,
    required this.deliveredCogsPkr,
    required this.periodExpensesPkr,
  });

  final double openingCashPkr;
  final double totalInflowsPkr;
  final double totalOutflowsPkr;
  final double cashInHandPkr;
  final double deliveredSalesPkr;
  final double deliveredCogsPkr;
  final double periodExpensesPkr;
  double get estimatedMarginPkr => deliveredSalesPkr - deliveredCogsPkr - periodExpensesPkr;
}

class StockCounts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get itemId => integer().references(Items, #id)();
  RealColumn get systemQtyInStockUnit => real()();
  RealColumn get physicalQtyInStockUnit => real()();
  RealColumn get varianceQty => real()();
  RealColumn get varianceCostPkr => real()();
  TextColumn get notes => text().nullable()();
  DateTimeColumn get countedAt => dateTime().withDefault(currentDateAndTime)();
}

typedef CampaignView = ({Campaign campaign, List<String> recipeNames});

typedef OrderLineDraft = ({int recipeId, double qtyPortions, double unitPricePkr});
typedef OrderView = ({Order order, List<({OrderLine line, String recipeName})> lines});

typedef RecipeLineDraft = ({int itemId, double qtyPerBatch, String recipeUnit});

typedef ConversionSpec = (String from, String to, double factor);

@DriftDatabase(
  tables: [
    Items,
    UnitConversions,
    OpeningBalances,
    StockMovements,
    PurchaseLots,
    Recipes,
    RecipeLines,
    BusinessSettings,
    Orders,
    OrderLines,
    Campaigns,
    CampaignRecipes,
    Transactions,
    StockCounts,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  @override
  int get schemaVersion => 6;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(purchaseLots);
      if (from < 3) {
        await m.createTable(recipes);
        await m.createTable(recipeLines);
        await m.createTable(businessSettings);
      }
      if (from < 4) {
        await m.createTable(orders);
        await m.createTable(orderLines);
      }
      if (from < 5) {
        await m.createTable(campaigns);
        await m.createTable(campaignRecipes);
        await m.createTable(transactions);
        if (from >= 3) await m.addColumn(businessSettings, businessSettings.planTier);
      }
      if (from < 6) await m.createTable(stockCounts);
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      await into(businessSettings)
          .insert(const BusinessSettingsCompanion(id: Value(1)), mode: InsertMode.insertOrIgnore);
    },
  );

  Future<void> recordWastageEvent({
    required int itemId,
    required double qty,
    required String unit,
    required String reason,
  }) {
    final why = reason.trim();
    if (qty <= 0) throw ArgumentError.value(qty, 'qty', 'Must be > 0');
    if (why.isEmpty) throw ArgumentError.value(reason, 'reason', 'Reason is required');
    return transaction(() async {
      final stockQty = await UnitConverter(this).convertToStockUnit(itemId: itemId, qty: qty, fromUnit: unit);
      final item = await (select(items)..where((i) => i.id.equals(itemId))).getSingle();
      await into(stockMovements).insert(
        StockMovementsCompanion.insert(
          itemId: itemId,
          movementType: MovementType.wastage,
          qtyInStockUnit: -stockQty,
          unitCost: Value(item.weightedAvgCost),
          reason: Value(why),
        ),
      );
      await (update(items)..where((i) => i.id.equals(itemId))).write(
        ItemsCompanion(currentStockQty: Value(item.currentStockQty - stockQty)),
      );
    });
  }

  Future<int> saveRecipe(RecipesCompanion recipe, List<RecipeLineDraft> lines) => transaction(() async {
    final converter = UnitConverter(this);
    for (final l in lines) {
      await converter.convertToStockUnit(itemId: l.itemId, qty: l.qtyPerBatch, fromUnit: l.recipeUnit);
    }
    final row = recipe.copyWith(updatedAt: Value(DateTime.now()));
    final int id;
    if (row.id.present) {
      id = row.id.value;
      await (update(recipes)..where((r) => r.id.equals(id))).write(row);
      await (delete(recipeLines)..where((l) => l.recipeId.equals(id))).go();
    } else {
      id = await into(recipes).insert(row);
    }
    for (final l in lines) {
      await into(recipeLines).insert(
        RecipeLinesCompanion.insert(
          recipeId: id,
          itemId: l.itemId,
          qtyPerBatch: l.qtyPerBatch,
          recipeUnit: l.recipeUnit.trim(),
        ),
      );
    }
    return id;
  });

  Future<void> updateBusinessSettings(BusinessSettingsCompanion patch) =>
      (update(businessSettings)..where((s) => s.id.equals(1))).write(patch);

  Future<CostingSnapshot> loadCostingSnapshot() => transaction(_readCostingSnapshot);

  Future<CostingSnapshot> _readCostingSnapshot() async {
    final its = await select(items).get();
    final convs = await select(unitConversions).get();
    final rs = await (select(recipes)..orderBy([(r) => OrderingTerm.asc(r.name)])).get();
    final ls = await select(recipeLines).get();
    final settings = await (select(businessSettings)..where((s) => s.id.equals(1))).getSingle();
    return CostingSnapshot(
      items: {for (final i in its) i.id: i},
      conversions: {for (final i in its) i.id: convs.where((c) => c.itemId == i.id).toList()},
      settings: settings,
      recipes: rs,
      lines: {for (final r in rs) r.id: ls.where((l) => l.recipeId == r.id).toList()},
    );
  }

  Stream<CostingSnapshot> watchCostingSnapshot() async* {
    yield await loadCostingSnapshot();
    await for (final _ in tableUpdates(
      TableUpdateQuery.onAllTables([items, unitConversions, recipes, recipeLines, businessSettings]),
    )) {
      yield await loadCostingSnapshot();
    }
  }

  Future<int> createOrder({
    required String customerName,
    String? customerContact,
    OrderStatus status = OrderStatus.pending,
    double advancePaidPkr = 0.0,
    String? notes,
    required List<OrderLineDraft> lines,
  }) {
    final name = customerName.trim();
    String? opt(String? v) => (v == null || v.trim().isEmpty) ? null : v.trim();
    if (name.isEmpty) throw ArgumentError.value(customerName, 'customerName', 'Required');
    if (!status.isActive) throw ArgumentError.value(status, 'status', 'New orders must be PENDING or IN_PREP');
    if (lines.isEmpty) throw ArgumentError.value(lines, 'lines', 'At least one line is required');
    if (lines.any((l) => l.qtyPortions <= 0 || l.unitPricePkr < 0)) {
      throw ArgumentError.value(lines, 'lines', 'Portions must be > 0 and prices >= 0');
    }
    final total = lines.fold(0.0, (sum, l) => sum + l.qtyPortions * l.unitPricePkr);
    if (advancePaidPkr < 0 || advancePaidPkr > total + 1e-9) {
      throw ArgumentError.value(advancePaidPkr, 'advancePaidPkr', 'Must be between 0 and the order total');
    }
    return transaction(() async {
      final id = await into(orders).insert(
        OrdersCompanion.insert(
          customerName: name,
          customerContact: Value(opt(customerContact)),
          status: status,
          totalAmountPkr: total,
          advancePaidPkr: Value(advancePaidPkr),
          notes: Value(opt(notes)),
        ),
      );
      for (final l in lines) {
        await into(orderLines).insert(
          OrderLinesCompanion.insert(
            orderId: id,
            recipeId: l.recipeId,
            qtyPortions: l.qtyPortions,
            unitPricePkr: l.unitPricePkr,
          ),
        );
      }
      return id;
    });
  }

  Future<void> fulfilOrder(int orderId) => transaction(() async {
    await _activeOrder(orderId);

    final snap = await _readCostingSnapshot();
    final recipeById = {for (final r in snap.recipes) r.id: r};
    final lines = await (select(orderLines)..where((l) => l.orderId.equals(orderId))).get();
    final drawdown = <int, double>{};

    for (final line in lines) {
      final recipe = recipeById[line.recipeId]!;
      final portionFactor = line.qtyPortions / recipe.standardBatchYield;
      for (final rl in snap.lines[recipe.id] ?? const <RecipeLine>[]) {
        final item = snap.items[rl.itemId]!;
        if (item.edibleYieldPct <= 0) {
          throw ArgumentError.value(item.edibleYieldPct, '${item.name}.edibleYieldPct', 'Must be > 0');
        }
        final stockQty = UnitConverter.convert(
          item: item,
          conversions: snap.conversions[item.id] ?? const [],
          qty: rl.qtyPerBatch * portionFactor,
          fromUnit: rl.recipeUnit,
        );
        drawdown.update(
          item.id,
          (q) => q + stockQty / (item.edibleYieldPct / 100.0),
          ifAbsent: () => stockQty / (item.edibleYieldPct / 100.0),
        );
      }
      await (update(orderLines)..where((l) => l.id.equals(line.id))).write(
        OrderLinesCompanion(unitCostSnapshotPkr: Value(snap.cost(recipe).totalPlateCost)),
      );
    }

    for (final MapEntry(key: itemId, value: qty) in drawdown.entries) {
      final item = snap.items[itemId]!;
      await into(stockMovements).insert(
        StockMovementsCompanion.insert(
          itemId: itemId,
          movementType: MovementType.consumption,
          qtyInStockUnit: -qty,
          unitCost: Value(item.weightedAvgCost),
          reason: Value('Order #$orderId'),
        ),
      );
      await (update(
        items,
      )..where((i) => i.id.equals(itemId))).write(ItemsCompanion(currentStockQty: Value(item.currentStockQty - qty)));
    }

    await (update(orders)..where((o) => o.id.equals(orderId))).write(
      OrdersCompanion(status: const Value(OrderStatus.delivered), deliveredAt: Value(DateTime.now())),
    );
  });

  Future<Order> _activeOrder(int orderId) async {
    final order = await (select(orders)..where((o) => o.id.equals(orderId))).getSingleOrNull();
    if (order == null) throw ArgumentError.value(orderId, 'orderId', 'Order not found');
    if (!order.status.isActive) throw StateError('Order #$orderId is already ${order.status.sql}');
    return order;
  }

  Future<void> updateOrderPrepStatus({required int orderId, required String targetStatus}) => transaction(() async {
    final target = OrderStatus.values.where((s) => s.sql == targetStatus && s.isActive).firstOrNull;
    if (target == null) throw StateError('Invalid prep status "$targetStatus": use PENDING or IN_PREP');
    await _activeOrder(orderId);
    await (update(orders)..where((o) => o.id.equals(orderId))).write(OrdersCompanion(status: Value(target)));
  });

  Future<void> cancelOrder(int orderId) => transaction(() async {
    await _activeOrder(orderId);
    await (update(
      orders,
    )..where((o) => o.id.equals(orderId))).write(const OrdersCompanion(status: Value(OrderStatus.cancelled)));
  });

  Future<List<OrderView>> _readOrders() => transaction(() async {
    final os = await (select(
      orders,
    )..orderBy([(o) => OrderingTerm.desc(o.createdAt), (o) => OrderingTerm.desc(o.id)])).get();
    final ls = await select(orderLines).get();
    final names = {for (final r in await select(recipes).get()) r.id: r.name};
    return [
      for (final o in os)
        (
          order: o,
          lines: [
            for (final l in ls)
              if (l.orderId == o.id) (line: l, recipeName: names[l.recipeId] ?? 'Recipe #${l.recipeId}'),
          ],
        ),
    ];
  });

  Stream<List<OrderView>> watchOrders() async* {
    yield await _readOrders();
    await for (final _ in tableUpdates(TableUpdateQuery.onAllTables([orders, orderLines, recipes]))) {
      yield await _readOrders();
    }
  }

  Future<int> recordTransaction({
    required TxDirection direction,
    required TxCategory category,
    required double amountPkr,
    PaymentMethod paymentMethod = PaymentMethod.cash,
    int? orderId,
    int? purchaseLotId,
    int? campaignId,
    String? notes,
    DateTime? occurredAt,
  }) {
    if (amountPkr <= 0) throw ArgumentError.value(amountPkr, 'amountPkr', 'Must be > 0');
    if (!category.allows(direction)) {
      throw ArgumentError.value(category, 'category', '${category.sql} cannot be ${direction.sql}');
    }
    final note = notes?.trim();
    return into(transactions).insert(
      TransactionsCompanion.insert(
        direction: direction,
        category: category,
        amountPkr: amountPkr,
        paymentMethod: paymentMethod,
        orderId: Value(orderId),
        purchaseLotId: Value(purchaseLotId),
        campaignId: Value(campaignId),
        notes: Value(note == null || note.isEmpty ? null : note),
        occurredAt: Value(occurredAt ?? DateTime.now()),
      ),
    );
  }

  Future<double> recordOrderPayment({
    required int orderId,
    required double amountPkr,
    String paymentMethod = 'CASH',
    String? notes,
  }) {
    if (amountPkr <= 0) throw ArgumentError.value(amountPkr, 'amountPkr', 'Must be > 0');
    final method = _parseSql(PaymentMethod.values, paymentMethod, 'paymentMethod');
    return transaction(() async {
      final order = await (select(orders)..where((o) => o.id.equals(orderId))).getSingleOrNull();
      if (order == null) throw ArgumentError.value(orderId, 'orderId', 'Order not found');
      if (order.status == OrderStatus.cancelled) throw StateError('Order #$orderId is CANCELLED');
      final applied = amountPkr.clamp(0.0, order.totalAmountPkr - order.advancePaidPkr).toDouble();
      if (applied <= 0) throw StateError('Order #$orderId is already fully paid');
      await (update(orders)..where((o) => o.id.equals(orderId))).write(
        OrdersCompanion(advancePaidPkr: Value(order.advancePaidPkr + applied)),
      );
      await recordTransaction(
        direction: TxDirection.inflow,
        category: TxCategory.orderPayment,
        amountPkr: applied,
        paymentMethod: method,
        orderId: orderId,
        notes: notes,
      );
      return applied;
    });
  }

  Future<int> createCampaignWithSpend({
    required String name,
    required String channel,
    required double spendPkr,
    required DateTime startDate,
    required DateTime endDate,
    required List<int> recipeIds,
    String? notes,
  }) {
    final n = name.trim();
    final note = notes?.trim();
    if (n.isEmpty) throw ArgumentError.value(name, 'name', 'Required');
    if (channel.trim().isEmpty) throw ArgumentError.value(channel, 'channel', 'Required');
    if (spendPkr < 0) throw ArgumentError.value(spendPkr, 'spendPkr', 'Must be >= 0');
    if (endDate.isBefore(startDate)) throw ArgumentError.value(endDate, 'endDate', 'Must be on or after startDate');
    return transaction(() async {
      final id = await into(campaigns).insert(
        CampaignsCompanion.insert(
          name: n,
          channel: channel.trim(),
          spendPkr: Value(spendPkr),
          startDate: startDate,
          endDate: endDate,
          notes: Value(note == null || note.isEmpty ? null : note),
        ),
      );
      for (final r in recipeIds.toSet()) {
        await into(campaignRecipes).insert(CampaignRecipesCompanion.insert(campaignId: id, recipeId: r));
      }
      if (spendPkr > 0) {
        await recordTransaction(
          direction: TxDirection.outflow,
          category: TxCategory.marketingExpense,
          amountPkr: spendPkr,
          campaignId: id,
          notes: 'Campaign: $n',
        );
      }
      return id;
    });
  }

  Future<CashAndMarginSummary> getCashAndMarginSummary({DateTime? from, DateTime? to}) => transaction(() async {
    final opening =
        await (select(openingBalances)
              ..orderBy([(o) => OrderingTerm.desc(o.recordedAt), (o) => OrderingTerm.desc(o.id)])
              ..limit(1))
            .getSingleOrNull();
    bool inRange(DateTime d) => (from == null || !d.isBefore(from)) && (to == null || !d.isAfter(to));
    final txs = await select(transactions).get();
    final sinceOpening = [
      for (final t in txs)
        if ((opening == null || !t.occurredAt.isBefore(opening.recordedAt)) &&
            (to == null || !t.occurredAt.isAfter(to)))
          t,
    ];
    double sum(Iterable<LedgerTransaction> ts, TxDirection d) =>
        ts.where((t) => t.direction == d).fold(0.0, (s, t) => s + t.amountPkr);
    final windowed = sinceOpening.where((t) => inRange(t.occurredAt));
    final openingCash = opening?.openingCashPkr ?? 0.0;

    final delivered = [
      for (final o in await (select(orders)..where((o) => o.status.equalsValue(OrderStatus.delivered))).get())
        if (o.deliveredAt != null && inRange(o.deliveredAt!)) o,
    ];
    final ids = {for (final o in delivered) o.id};
    final lines = ids.isEmpty
        ? const <OrderLine>[]
        : await (select(orderLines)..where((l) => l.orderId.isIn(ids))).get();
    const expenseCats = {TxCategory.operatingExpense, TxCategory.marketingExpense};

    return CashAndMarginSummary(
      openingCashPkr: openingCash,
      totalInflowsPkr: sum(windowed, TxDirection.inflow),
      totalOutflowsPkr: sum(windowed, TxDirection.outflow),
      cashInHandPkr: openingCash + sum(sinceOpening, TxDirection.inflow) - sum(sinceOpening, TxDirection.outflow),
      deliveredSalesPkr: delivered.fold(0.0, (s, o) => s + o.totalAmountPkr),
      deliveredCogsPkr: lines.fold(0.0, (s, l) => s + l.qtyPortions * l.unitCostSnapshotPkr),
      periodExpensesPkr: txs
          .where((t) => t.direction == TxDirection.outflow && expenseCats.contains(t.category) && inRange(t.occurredAt))
          .fold(0.0, (s, t) => s + t.amountPkr),
    );
  });

  Future<StockCount> recordPhysicalStockCount({
    required int itemId,
    required double physicalQtyInStockUnit,
    String? notes,
  }) {
    if (physicalQtyInStockUnit < 0) {
      throw ArgumentError.value(physicalQtyInStockUnit, 'physicalQtyInStockUnit', 'Must be >= 0');
    }
    final note = notes?.trim();
    return transaction(() async {
      final item = await (select(items)..where((i) => i.id.equals(itemId))).getSingleOrNull();
      if (item == null) throw ArgumentError.value(itemId, 'itemId', 'Item not found');
      final variance = physicalQtyInStockUnit - item.currentStockQty;
      final count = await into(stockCounts).insertReturning(
        StockCountsCompanion.insert(
          itemId: itemId,
          systemQtyInStockUnit: item.currentStockQty,
          physicalQtyInStockUnit: physicalQtyInStockUnit,
          varianceQty: variance,
          varianceCostPkr: variance * item.weightedAvgCost,
          notes: Value(note == null || note.isEmpty ? null : note),
        ),
      );
      await (update(
        items,
      )..where((i) => i.id.equals(itemId))).write(ItemsCompanion(currentStockQty: Value(physicalQtyInStockUnit)));
      if (variance.abs() > 1e-9) {
        await into(stockMovements).insert(
          StockMovementsCompanion.insert(
            itemId: itemId,
            movementType: MovementType.varianceAdjustment,
            qtyInStockUnit: variance,
            unitCost: Value(item.weightedAvgCost),
            reason: Value('Physical count #${count.id}${count.notes == null ? '' : ': ${count.notes}'}'),
          ),
        );
      }
      return count;
    });
  }

  Stream<T> watchWhen<T>(Future<T> Function() load, List<TableInfo> tables) => _watch(load, tables);

  Stream<T> _watch<T>(Future<T> Function() load, List<TableInfo> tables) async* {
    yield await load();
    await for (final _ in tableUpdates(TableUpdateQuery.onAllTables(tables))) {
      yield await load();
    }
  }

  Stream<CashAndMarginSummary> watchCashAndMarginSummary() =>
      _watch(getCashAndMarginSummary, [transactions, orders, orderLines, openingBalances]);

  Stream<List<CampaignView>> watchCampaigns() => _watch(
    () => transaction(() async {
      final cs = await (select(
        campaigns,
      )..orderBy([(c) => OrderingTerm.desc(c.startDate), (c) => OrderingTerm.desc(c.id)])).get();
      final links = await select(campaignRecipes).get();
      final names = {for (final r in await select(recipes).get()) r.id: r.name};
      return [
        for (final c in cs)
          (
            campaign: c,
            recipeNames: [
              for (final l in links)
                if (l.campaignId == c.id) names[l.recipeId] ?? 'Recipe #${l.recipeId}',
            ],
          ),
      ];
    }),
    [campaigns, campaignRecipes, recipes],
  );

  Future<PurchaseLot> recordPurchaseLot({
    required int itemId,
    required double qtyInPurchaseUnit,
    required String purchaseUnit,
    required double totalCostPkr,
    String? supplierName,
    DateTime? purchasedAt,
  }) {
    if (qtyInPurchaseUnit <= 0) throw ArgumentError.value(qtyInPurchaseUnit, 'qtyInPurchaseUnit', 'Must be > 0');
    if (totalCostPkr < 0) throw ArgumentError.value(totalCostPkr, 'totalCostPkr', 'Must be >= 0');
    return transaction(() async {
      final stockQty = await UnitConverter(this)
          .convertToStockUnit(itemId: itemId, qty: qtyInPurchaseUnit, fromUnit: purchaseUnit);
      final item = await (select(items)..where((i) => i.id.equals(itemId))).getSingle();
      final unitCost = totalCostPkr / stockQty;
      final oldQty = item.currentStockQty;
      final newQty = oldQty + stockQty;
      final newAvg = (oldQty <= 0 || newQty <= 0)
          ? unitCost
          : ((oldQty * item.weightedAvgCost) + totalCostPkr) / newQty;
      final supplier = supplierName?.trim();

      final lot = await into(purchaseLots).insertReturning(
        PurchaseLotsCompanion.insert(
          itemId: itemId,
          qtyInPurchaseUnit: qtyInPurchaseUnit,
          purchaseUnit: purchaseUnit,
          qtyInStockUnit: stockQty,
          remainingQtyInStockUnit: stockQty,
          totalCostPkr: totalCostPkr,
          unitCostInStockUnit: unitCost,
          supplierName: Value(supplier == null || supplier.isEmpty ? null : supplier),
          purchasedAt: purchasedAt ?? DateTime.now(),
        ),
      );
      await into(stockMovements).insert(
        StockMovementsCompanion.insert(
          itemId: itemId,
          movementType: MovementType.purchase,
          qtyInStockUnit: stockQty,
          unitCost: Value(unitCost),
          reason: Value('Purchase lot #${lot.id}'),
        ),
      );
      await (update(items)..where((i) => i.id.equals(itemId))).write(
        ItemsCompanion(currentStockQty: Value(newQty), weightedAvgCost: Value(newAvg)),
      );
      return lot;
    });
  }

  Future<PurchaseLot?> getLastPurchaseForItem(int itemId) =>
      (select(purchaseLots)
            ..where((l) => l.itemId.equals(itemId))
            ..orderBy([(l) => OrderingTerm.desc(l.purchasedAt), (l) => OrderingTerm.desc(l.id)])
            ..limit(1))
          .getSingleOrNull();

  Future<int> addItemWithConversions(ItemsCompanion item, List<ConversionSpec> conversions) => transaction(() async {
    final id = await into(items).insert(item);
    for (final (from, to, factor) in conversions) {
      await into(unitConversions)
          .insert(UnitConversionsCompanion.insert(itemId: id, fromUnit: from, toUnit: to, conversionFactor: factor));
    }
    return id;
  });

  Future<void> seedSampleData() async {
    if (await items.count().getSingle() > 0) return;
    await transaction(() async {
      await addItemWithConversions(
        ItemsCompanion.insert(
          name: 'Flour',
          category: ItemCategory.ingredient,
          purchaseUnit: 'kg',
          stockUnit: 'kg',
          recipeUnit: 'g',
          lowStockThreshold: const Value(25),
        ),
        [('kg', 'g', 1000)],
      );
      await addItemWithConversions(
        ItemsCompanion.insert(
          name: 'Chicken',
          category: ItemCategory.ingredient,
          purchaseUnit: 'kg',
          stockUnit: 'kg',
          recipeUnit: 'g',
          edibleYieldPct: const Value(70),
          lowStockThreshold: const Value(5),
        ),
        [('kg', 'g', 1000)],
      );
      await addItemWithConversions(
        ItemsCompanion.insert(
          name: 'Packaging Box',
          category: ItemCategory.packaging,
          purchaseUnit: 'pcs',
          stockUnit: 'pcs',
          recipeUnit: 'pcs',
          lowStockThreshold: const Value(50),
        ),
        const [],
      );
    });
  }
}

QueryExecutor _open() => LazyDatabase(() async {
  final dir = await getApplicationDocumentsDirectory();
  return NativeDatabase.createInBackground(File(p.join(dir.path, 'kaizen.sqlite')));
});

final appDatabaseProvider = Provider<AppDatabase>((ref) => throw UnimplementedError('Override in main()'));
