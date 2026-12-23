import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/run_details.dart';
import '../models/workout.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'run_plan_parts.dart';
import 'ui_kit.dart';

const _shoeUses = [RunActivity.run, RunActivity.walk, RunActivity.hike];

String _useName(RunActivity a) => switch (a) {
      RunActivity.run => t.runRun,
      RunActivity.walk => t.runWalk,
      _ => t.runHike,
    };

String shoeLine(Shoe s) => t.shWorks(s.name, runLength(fit.shoeKm(s.id)));

String? wornShoeText(Shoe? s) =>
    s == null || !fit.shoeWorn(s) ? null : t.shWorn(s.name, runLength(fit.shoeKm(s.id)));

Future<void> showShoesSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final active = [for (final s in fit.shoes) if (!s.retired) s];
          final retired = [for (final s in fit.shoes) if (s.retired) s];
          OptionItem item(Shoe s) => OptionItem(s.name,
              icon: PhosphorIconsRegular.sneaker,
              detail: [
                runLength(fit.shoeKm(s.id)),
                for (final a in _shoeUses) if (s.uses.contains(a.exerciseId)) _useName(a),
              ].join(' · '),
              trailing: Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
              onTap: () => showShoeEdit(sheet, shoe: s));
          return AppSheet(children: [
            SheetTitle(t.shTitle, subtitle: t.shHint),
            const SizedBox(height: 18),
            for (final s in active)
              if (wornShoeText(s) case final text?)
                Padding(padding: const EdgeInsets.only(bottom: 12), child: InfoLine(text)),
            OptionGroup([
              for (final s in active) item(s),
              OptionItem(t.shAdd, icon: PhosphorIconsRegular.plus, onTap: () => showShoeEdit(sheet)),
            ]),
            if (retired.isNotEmpty) ...[
              const SizedBox(height: 18),
              SectionLabel(t.shRetired),
              const SizedBox(height: 8),
              OptionGroup([for (final s in retired) item(s)]),
            ],
          ]);
        },
      ),
    );

Future<void> showShoePick(BuildContext context, LoggedSession session) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final now = session.run?.shoe;
        void pick(String? id) {
          HapticFeedback.selectionClick();
          fit.setSessionShoe(session, id);
          Navigator.of(sheet).pop();
        }

        return AppSheet(children: [
          SheetTitle(t.shWhich),
          const SizedBox(height: 16),
          OptionGroup([
            for (final s in fit.shoes)
              if (!s.retired || s.id == now)
                OptionItem(s.name,
                    detail: runLength(fit.shoeKm(s.id)), selected: s.id == now, onTap: () => pick(s.id)),
            OptionItem(t.shNone, selected: now == null, onTap: () => pick(null)),
            OptionItem(t.shAdd, icon: PhosphorIconsRegular.plus, onTap: () async {
              final made = await showShoeEdit(sheet);
              if (made != null && sheet.mounted) pick(made.id);
            }),
          ]),
        ]);
      },
    );

Future<Shoe?> showShoeEdit(BuildContext context, {Shoe? shoe}) => showAppSheet<Shoe>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ShoeEdit(shoe: shoe),
    );

class _ShoeEdit extends StatefulWidget {
  const _ShoeEdit({this.shoe});

  final Shoe? shoe;

  @override
  State<_ShoeEdit> createState() => _ShoeEditState();
}

class _ShoeEditState extends State<_ShoeEdit> {
  late final _name = TextEditingController(text: widget.shoe?.name ?? '')..addListener(() => setState(() {}));
  late final Set<String> _uses = {...widget.shoe?.uses ?? const {'outdoor-run'}};
  late bool _main = widget.shoe?.main ?? fit.shoeFor('outdoor-run') == null;
  late int? _remind = widget.shoe?.remindKm;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Shoe _built({bool? retired}) => Shoe(widget.shoe?.id ?? 's${DateTime.now().microsecondsSinceEpoch}',
      name: _name.text.trim(),
      uses: {..._uses},
      main: _main && retired != true,
      remindKm: _remind,
      retired: retired ?? widget.shoe?.retired ?? false);

  void _close(Shoe shoe) {
    fit.saveShoe(shoe);
    Navigator.of(context).pop(shoe);
  }

  Future<void> _askDistance() async {
    const id = 'outdoor-run';
    final typed = await askNumber(context,
        title: '${t.shRemind} (${fit.distanceUnitFor(id)})',
        initial: fmt(fit.toDisplayKmFor(id, (_remind ?? 600).toDouble()).round()),
        decimal: false);
    if (typed == null || !mounted) return;
    setState(() => _remind = typed <= 0 ? null : fit.fromDisplayKmFor(id, typed).round().clamp(1, 20000));
  }

  Widget _switch(GymColors gc, String label, String? detail, bool on, VoidCallback onTap, {VoidCallback? edit}) =>
      Semantics(
        toggled: on,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 50),
            child: Row(children: [
              Expanded(child: Text(label, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text))),
              if (detail != null)
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: edit,
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 44),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(detail, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.accent)),
                  ),
                ),
              TinySwitch(on: on),
            ]),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final shoe = widget.shoe;
    final ok = _name.text.trim().isNotEmpty && _uses.isNotEmpty;
    return AppSheet(children: [
      SheetTitle(shoe == null ? t.shAdd : shoe.name, subtitle: shoe == null ? null : runLength(fit.shoeKm(shoe.id))),
      const SizedBox(height: 18),
      TextField(
        controller: _name,
        textCapitalization: TextCapitalization.sentences,
        inputFormatters: [LengthLimitingTextInputFormatter(40)],
        style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
        decoration: InputDecoration(
          labelText: t.shName,
          labelStyle: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          filled: true,
          fillColor: gc.bgRaised2,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
      const SizedBox(height: 16),
      Text(t.shFor, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
      const SizedBox(height: 9),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final a in _shoeUses)
          ChoicePill(_useName(a), on: _uses.contains(a.exerciseId), onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _uses.contains(a.exerciseId) ? _uses.remove(a.exerciseId) : _uses.add(a.exerciseId));
          }),
      ]),
      const SizedBox(height: 12),
      _switch(gc, t.shMain, null, _main, () => setState(() => _main = !_main)),
      _switch(gc, t.shRemind, _remind == null ? null : runLength(_remind!.toDouble()), _remind != null, () {
        if (_remind != null) return setState(() => _remind = null);
        _askDistance();
      }, edit: _askDistance),
      const SizedBox(height: 14),
      Opacity(
        opacity: ok ? 1 : 0.45,
        child: PrimaryButton(label: sentenceCase(t.save), onTap: ok ? () => _close(_built()) : null),
      ),
      if (shoe != null) ...[
        const SizedBox(height: 14),
        OptionGroup([
          OptionItem(shoe.retired ? t.shUnretire : t.shRetire,
              icon: PhosphorIconsRegular.archive,
              detail: shoe.retired ? null : t.shRetireHint,
              onTap: () => _close(shoe.copyWith(retired: !shoe.retired, main: false))),
          if (fit.shoeKm(shoe.id) <= 0)
            OptionItem(t.shDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
              fit.deleteShoe(shoe);
              Navigator.of(context).pop();
            }),
        ]),
      ],
    ]);
  }
}
