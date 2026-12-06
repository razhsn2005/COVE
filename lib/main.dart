import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/database/app_database.dart';
import 'ui/screens/dashboard_screen.dart';
import 'ui/screens/inventory_screen.dart';
import 'ui/screens/money_screen.dart';
import 'ui/screens/orders_screen.dart';
import 'ui/screens/recipes_screen.dart';
import 'ui/screens/welcome_screen.dart';
import 'ui/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();
  if (kDebugMode) await db.seedSampleData();
  runApp(ProviderScope(overrides: [appDatabaseProvider.overrideWithValue(db)], child: const KaizenApp()));
}

class KaizenApp extends StatelessWidget {
  const KaizenApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'COVE',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.lightTheme,
    home: const FirstRunGate(child: _Shell()),
  );
}

class _Shell extends StatefulWidget {
  const _Shell();

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(
      index: _tab,
      children: [
        DashboardScreen(onNavigate: (i) => setState(() => _tab = i)),
        const InventoryScreen(),
        const RecipesScreen(),
        const OrdersScreen(),
        const MoneyScreen(),
      ],
    ),
    bottomNavigationBar: NavigationBar(
      selectedIndex: _tab,
      onDestinationSelected: (i) => setState(() => _tab = i),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.space_dashboard_outlined),
          selectedIcon: Icon(Icons.space_dashboard),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.inventory_2_outlined),
          selectedIcon: Icon(Icons.inventory_2),
          label: 'Stock',
        ),
        NavigationDestination(
          icon: Icon(Icons.restaurant_menu_outlined),
          selectedIcon: Icon(Icons.restaurant_menu),
          label: 'Recipes',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Orders',
        ),
        NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments), label: 'Money'),
      ],
    ),
  );
}
