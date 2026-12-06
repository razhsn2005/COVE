import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import 'opening_balances_screen.dart';

class FirstRunGate extends ConsumerStatefulWidget {
  const FirstRunGate({super.key, required this.child});
  final Widget child;

  @override
  ConsumerState<FirstRunGate> createState() => _FirstRunGateState();
}

class _FirstRunGateState extends ConsumerState<FirstRunGate> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  bool? _empty;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final counts = await Future.wait([
      _db.items.count().getSingle(),
      _db.recipes.count().getSingle(),
      _db.orders.count().getSingle(),
      _db.openingBalances.count().getSingle(),
    ]);
    if (mounted) setState(() => _empty = counts.every((c) => c == 0));
  }

  Future<void> _startSetup() async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => const OpeningBalancesScreen()));
    if (mounted) _check();
  }

  @override
  Widget build(BuildContext context) => switch (_empty) {
    null => const Scaffold(body: Center(child: CircularProgressIndicator())),
    true => WelcomeScreen(onStart: _startSetup, onSkip: () => setState(() => _empty = false)),
    false => widget.child,
  };
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onStart, required this.onSkip});
  final VoidCallback onStart;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    Widget step(IconData icon, String title, String body) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.primarySoft,
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: AppSpacing.lineGap),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: t.titleSmall),
                Text(body, style: t.bodySmall?.copyWith(color: AppColors.textMuted)),
              ],
            ),
          ),
        ],
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, AppSpacing.md),
                children: [
                  Center(child: Image.asset('COVE.png', width: 112, height: 112)),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Welcome to COVE',
                    style: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Know what every plate costs, track orders, and see your real cash and margin.',
                    style: t.bodyMedium?.copyWith(color: AppColors.textMuted),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('First, a 2-minute setup:', style: t.titleMedium),
                  const SizedBox(height: AppSpacing.md),
                  step(Icons.payments_outlined, 'Count your cash', 'How much cash you have in hand right now.'),
                  step(
                    Icons.shelves,
                    'Count your shelves',
                    'Add your ingredients and packaging, and how much you have.',
                  ),
                  step(
                    Icons.restaurant_menu_outlined,
                    'Then add recipes',
                    'COVE works out the cost of every plate for you.',
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
                    onPressed: onStart,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Start Opening Setup'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextButton(onPressed: onSkip, child: const Text('Skip for now')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
