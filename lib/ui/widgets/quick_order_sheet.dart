import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import 'status_widgets.dart';

String _pkr(double v) => 'PKR ${v.toStringAsFixed(v == v.roundToDouble() ? 0 : 2)}';
String _qty(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

class QuickOrderSheet extends StatefulWidget {
  const QuickOrderSheet({super.key, required this.db, required this.recipes});
  final AppDatabase db;
  final List<Recipe> recipes;

  static Future<bool?> show(BuildContext context, {required AppDatabase db, required List<Recipe> recipes}) =>
      showModalBottomSheet<bool>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (ctx) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
          child: SafeArea(
            top: false,
            child: QuickOrderSheet(db: db, recipes: recipes),
          ),
        ),
      );

  @override
  State<QuickOrderSheet> createState() => _QuickOrderSheetState();
}

class _QuickOrderSheetState extends State<QuickOrderSheet> {
  final _name = TextEditingController();
  final _contact = TextEditingController();
  final _advance = TextEditingController();
  final _notes = TextEditingController();
  final _portions = <int, double>{};
  OrderStatus _status = OrderStatus.pending;
  bool _saving = false;
  String? _error;

  double get _total => widget.recipes.fold(0.0, (s, r) => s + (_portions[r.id] ?? 0) * r.sellingPricePkr);
  double get _advanceValue => double.tryParse(_advance.text.trim().replaceAll(',', '')) ?? 0;

  @override
  void dispose() {
    for (final c in [_name, _contact, _advance, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  void _step(Recipe r, double d) => setState(() {
    final next = ((_portions[r.id] ?? 0) + d).clamp(0, double.infinity).toDouble();
    next == 0 ? _portions.remove(r.id) : _portions[r.id] = next;
  });

  Future<void> _save() async {
    final total = _total;
    final advance = _advanceValue;
    if (_name.text.trim().isEmpty) return setState(() => _error = 'Enter the customer name.');
    if (_portions.isEmpty) return setState(() => _error = 'Add at least one portion.');
    if (advance < 0 || advance > total + 1e-9) {
      return setState(() => _error = 'Advance must be between PKR 0 and the order total.');
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.db.createOrder(
        customerName: _name.text,
        customerContact: _contact.text,
        status: _status,
        advancePaidPkr: advance,
        notes: _notes.text,
        lines: [
          for (final r in widget.recipes)
            if (_portions[r.id] case final q?) (recipeId: r.id, qtyPortions: q, unitPricePkr: r.sellingPricePkr),
        ],
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) setState(() => _error = 'Nothing saved: $e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    const gap = SizedBox(height: AppSpacing.md);
    final total = _total;
    final advance = _advanceValue;
    final balance = total - advance;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: ListView(
            shrinkWrap: true,
            padding: AppSpacing.sheet,
            children: [
              Text('New Order', style: t.titleLarge),
              gap,
              if (_error != null) ...[ErrorBanner(_error!), gap],
              TextField(
                controller: _name,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Customer name', prefixIcon: Icon(Icons.person_outline)),
              ),
              gap,
              TextField(
                controller: _contact,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Phone / WhatsApp (optional)',
                  prefixIcon: Icon(Icons.chat_outlined),
                ),
              ),
              gap,
              SegmentedButton<OrderStatus>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(value: OrderStatus.pending, label: Text('Pending')),
                  ButtonSegment(value: OrderStatus.inPrep, label: Text('In Prep')),
                ],
                selected: {_status},
                onSelectionChanged: (s) => setState(() => _status = s.first),
              ),
              gap,
              Text('Items', style: t.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              if (widget.recipes.isEmpty) const ErrorBanner('No recipes yet. Add one in the Recipes tab first.'),
              for (final r in widget.recipes)
                _RecipeStepper(
                  key: ValueKey(r.id),
                  recipe: r,
                  portions: _portions[r.id] ?? 0,
                  onStep: (d) => _step(r, d),
                ),
              gap,
              TextField(
                controller: _advance,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(labelText: 'Advance Received (PKR)', prefixText: 'PKR '),
              ),
              gap,
              TextField(
                controller: _notes,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(labelText: 'Notes (optional)', hintText: 'e.g. Deliver Friday 6pm'),
              ),
            ],
          ),
        ),
        DecoratedBox(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(AppSpacing.sheetH, AppSpacing.lineGap, AppSpacing.sheetH, AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Expanded(child: LabeledValue('Order Total', _pkr(total))),
                    Expanded(child: LabeledValue('Advance', _pkr(advance))),
                    Expanded(
                      child: LabeledValue(
                        'Balance Due',
                        _pkr(balance),
                        alignEnd: true,
                        color: balance < 0 ? AppColors.danger : AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lineGap),
                FilledButton.icon(
                  style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
                  onPressed: _saving || widget.recipes.isEmpty ? null : _save,
                  icon: const Icon(Icons.save_alt),
                  label: const Text('Save Order'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _RecipeStepper extends StatelessWidget {
  const _RecipeStepper({super.key, required this.recipe, required this.portions, required this.onStep});
  final Recipe recipe;
  final double portions;
  final ValueChanged<double> onStep;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(recipe.name, style: t.bodyLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(
                  '${_pkr(recipe.sellingPricePkr)} / portion',
                  style: t.bodySmall?.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          IconButton.outlined(
            tooltip: '-1',
            style: IconButton.styleFrom(minimumSize: const Size.square(AppSpacing.minTouchTarget)),
            onPressed: portions > 0 ? () => onStep(-1) : null,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: AppSpacing.xl + AppSpacing.md,
            child: Text(_qty(portions), textAlign: TextAlign.center, style: t.titleMedium),
          ),
          IconButton.filledTonal(
            tooltip: '+1',
            style: IconButton.styleFrom(minimumSize: const Size.square(AppSpacing.minTouchTarget)),
            onPressed: () => onStep(1),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
