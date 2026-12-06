import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/database/app_database.dart';
import '../theme/app_theme.dart';
import 'status_widgets.dart';

const campaignChannels = ['Instagram/Threads', 'WhatsApp', 'Print/Stickers', 'Other'];

String fmtDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year % 100}';

class AddCampaignSheet extends StatefulWidget {
  const AddCampaignSheet({super.key, required this.db});
  final AppDatabase db;

  static Future<bool?> show(BuildContext context, {required AppDatabase db}) => showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
      child: SafeArea(top: false, child: AddCampaignSheet(db: db)),
    ),
  );

  @override
  State<AddCampaignSheet> createState() => _AddCampaignSheetState();
}

class _AddCampaignSheetState extends State<AddCampaignSheet> {
  final _name = TextEditingController();
  final _spend = TextEditingController();
  final _notes = TextEditingController();
  String _channel = campaignChannels.first;
  late DateTime _start = DateUtils.dateOnly(DateTime.now());
  late DateTime _end = _start.add(const Duration(days: 7));
  List<Recipe> _recipes = const [];
  final _selected = <int>{};
  bool _saving = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    (widget.db.select(widget.db.recipes)..orderBy([(r) => OrderingTerm.asc(r.name)])).get().then((rs) {
      if (mounted) setState(() => _recipes = rs);
    });
  }

  @override
  void dispose() {
    for (final c in [_name, _spend, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pick(bool start) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: start ? _start : _end,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (start) {
        _start = picked;
        if (_end.isBefore(_start)) _end = _start;
      } else {
        _end = picked;
        if (_end.isBefore(_start)) _start = _end;
      }
    });
  }

  Future<void> _save() async {
    final spend = _spend.text.trim().isEmpty ? 0.0 : double.tryParse(_spend.text.trim().replaceAll(',', ''));
    if (_name.text.trim().isEmpty) return setState(() => _error = 'Give the campaign a name.');
    if (spend == null || spend < 0) return setState(() => _error = 'Enter the spend (0 if free).');
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.db.createCampaignWithSpend(
        name: _name.text,
        channel: _channel,
        spendPkr: spend,
        startDate: _start,
        endDate: DateTime(_end.year, _end.month, _end.day, 23, 59, 59),
        recipeIds: _selected.toList(),
        notes: _notes.text,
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
    return ListView(
      shrinkWrap: true,
      padding: AppSpacing.sheet,
      children: [
        Text('New Campaign', style: t.titleLarge),
        gap,
        if (_error != null) ...[ErrorBanner(_error!), gap],
        TextField(
          controller: _name,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(labelText: 'Campaign name', hintText: 'e.g. Eid puff box offer'),
        ),
        gap,
        Text('Channel', style: t.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final c in campaignChannels)
              ChoiceChip(label: Text(c), selected: _channel == c, onSelected: (_) => setState(() => _channel = c)),
          ],
        ),
        gap,
        Row(
          spacing: AppSpacing.sm,
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pick(true),
                icon: const Icon(Icons.event_outlined),
                label: Text('Start ${fmtDate(_start)}'),
              ),
            ),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _pick(false),
                icon: const Icon(Icons.event_available_outlined),
                label: Text('End ${fmtDate(_end)}'),
              ),
            ),
          ],
        ),
        gap,
        TextField(
          controller: _spend,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Spend',
            prefixText: 'PKR ',
            helperText: 'Logged as a marketing expense (money out) today',
          ),
        ),
        gap,
        Text('Promoted items', style: t.titleSmall),
        const SizedBox(height: AppSpacing.sm),
        if (_recipes.isEmpty)
          Text('No recipes yet.', style: t.bodySmall?.copyWith(color: AppColors.textMuted))
        else
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final r in _recipes)
                FilterChip(
                  label: Text(r.name),
                  selected: _selected.contains(r.id),
                  onSelected: (on) => setState(() => on ? _selected.add(r.id) : _selected.remove(r.id)),
                ),
            ],
          ),
        gap,
        TextField(
          controller: _notes,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(labelText: 'Notes (optional)'),
        ),
        gap,
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(AppSpacing.ctaHeight)),
          onPressed: _saving ? null : _save,
          icon: const Icon(Icons.campaign_outlined),
          label: const Text('Save Campaign'),
        ),
      ],
    );
  }
}
