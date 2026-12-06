import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/app_database.dart';
import '../../domain/costing_engine.dart';
import '../theme/app_theme.dart';
import '../widgets/status_widgets.dart';
import '../widgets/wastage_log_sheet.dart';
import 'recipe_editor_screen.dart';

String pkr(double v) => 'PKR ${v.toStringAsFixed(2)}';

class RecipesScreen extends ConsumerStatefulWidget {
  const RecipesScreen({super.key});

  @override
  ConsumerState<RecipesScreen> createState() => _RecipesScreenState();
}

class _RecipesScreenState extends ConsumerState<RecipesScreen> {
  late final AppDatabase _db = ref.read(appDatabaseProvider);
  late final Stream<CostingSnapshot> _stream = _db.watchCostingSnapshot();
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  Future<void> _editDefault(BusinessSetting s) async {
    final percent = s.overheadMode == OverheadMode.percent;
    final v = await showDialog<double>(
      context: context,
      builder: (_) => _OverheadDialog(percent: percent, initial: percent ? s.overheadPercent : s.overheadHourlyRate),
    );
    if (v == null || v < 0) return;
    await _db.updateBusinessSettings(
      percent
          ? BusinessSettingsCompanion(overheadPercent: Value(v))
          : BusinessSettingsCompanion(overheadHourlyRate: Value(v)),
    );
  }

  Future<void> _logWastage(CostingSnapshot data) async {
    final items = data.items.values.toList()..sort((a, b) => a.name.compareTo(b.name));
    final ok = await WastageLogSheet.show(context, db: _db, items: items);
    if (ok == true && mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Wastage recorded.')));
    }
  }

  void _open([Recipe? r]) => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeEditorScreen(recipe: r)));

  @override
  Widget build(BuildContext context) => StreamBuilder<CostingSnapshot>(
    stream: _stream,
    builder: (context, snap) {
      final data = snap.data;
      final recipes = [
        for (final r in data?.recipes ?? const <Recipe>[])
          if (matchesQuery(_query, [r.name])) r,
      ];
      return Scaffold(
        appBar: AppBar(title: const Text('Recipes')),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: null,
          onPressed: data == null ? null : _open,
          icon: const Icon(Icons.add),
          label: const Text('New Recipe'),
        ),
        body: snap.hasError
            ? Padding(padding: AppSpacing.screen, child: ErrorBanner('Could not load costs: ${snap.error}'))
            : data == null
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  _Header(
                    settings: data.settings,
                    onMode: (m) => _db.updateBusinessSettings(BusinessSettingsCompanion(overheadMode: Value(m))),
                    onEditDefault: () => _editDefault(data.settings),
                    onWastage: data.items.isEmpty ? null : () => _logWastage(data),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.sm, AppSpacing.md, 0),
                    child: SearchField(
                      controller: _search,
                      hint: 'Search recipes',
                      onChanged: (q) => setState(() => _query = q),
                    ),
                  ),
                  Expanded(
                    child: recipes.isEmpty
                        ? Center(
                            child: Text(
                              data.recipes.isEmpty ? 'No recipes yet.' : 'No recipes match "${_query.trim()}".',
                            ),
                          )
                        : ListView.separated(
                            padding: AppSpacing.screen,
                            itemCount: recipes.length,
                            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (_, n) {
                              final r = recipes[n];
                              return _RecipeCard(key: ValueKey(r.id), recipe: r, data: data, onTap: () => _open(r));
                            },
                          ),
                  ),
                ],
              ),
      );
    },
  );
}

class _Header extends StatelessWidget {
  const _Header({required this.settings, required this.onMode, required this.onEditDefault, required this.onWastage});
  final BusinessSetting settings;
  final ValueChanged<OverheadMode> onMode;
  final VoidCallback onEditDefault;
  final VoidCallback? onWastage;

  @override
  Widget build(BuildContext context) {
    final percent = settings.overheadMode == OverheadMode.percent;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<OverheadMode>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: OverheadMode.percent, label: Text('% of Prime Cost')),
              ButtonSegment(value: OverheadMode.hourly, label: Text('Hourly Kitchen Rate')),
            ],
            selected: {settings.overheadMode},
            onSelectionChanged: (s) => onMode(s.first),
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            children: [
              TextButton.icon(
                onPressed: onEditDefault,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: Text(
                  percent
                      ? 'Default overhead: ${settings.overheadPercent.toStringAsFixed(1)}%'
                      : 'Default rate: ${pkr(settings.overheadHourlyRate)} / hr',
                ),
              ),
              OutlinedButton.icon(
                onPressed: onWastage,
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.danger),
                icon: const Icon(Icons.delete_sweep_outlined),
                label: const Text('Kitchen Wastage'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({super.key, required this.recipe, required this.data, required this.onTap});
  final Recipe recipe;
  final CostingSnapshot data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    PlateCostBreakdown? b;
    String? error;
    try {
      b = data.cost(recipe);
    } catch (e) {
      error = 'Cannot cost: $e';
    }
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.card,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(recipe.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: AppSpacing.lineGap),
              if (b == null)
                ErrorBanner(error!)
              else
                Row(
                  spacing: AppSpacing.sm,
                  children: [
                    Expanded(child: LabeledValue('Plate Cost', pkr(b.totalPlateCost))),
                    Expanded(child: LabeledValue('Selling Price', pkr(b.sellingPricePkr))),
                    Expanded(
                      child: LabeledValue(
                        'Margin',
                        pkr(b.contributionMarginPkr),
                        color: b.contributionMarginPkr < 0 ? AppColors.danger : AppColors.primary,
                      ),
                    ),
                    LabeledValue(
                      'Food Cost',
                      b.sellingPricePkr > 0 ? '${b.foodCostPct.toStringAsFixed(1)}%' : '—',
                      alignEnd: true,
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OverheadDialog extends StatefulWidget {
  const _OverheadDialog({required this.percent, required this.initial});
  final bool percent;
  final double initial;

  @override
  State<_OverheadDialog> createState() => _OverheadDialogState();
}

class _OverheadDialogState extends State<_OverheadDialog> {
  late final _ctrl = TextEditingController(text: widget.initial.toStringAsFixed(2));

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _submit() => Navigator.pop(context, double.tryParse(_ctrl.text.trim().replaceAll(',', '')));

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.percent ? 'Overhead % of prime cost' : 'Kitchen rate per hour'),
    content: TextField(
      controller: _ctrl,
      autofocus: true,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _submit(),
      decoration: InputDecoration(
        prefixText: widget.percent ? null : 'PKR ',
        suffixText: widget.percent ? '%' : '/ hr',
      ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      FilledButton(onPressed: _submit, child: const Text('Save')),
    ],
  );
}
