import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/bar_weight.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../dialogs.dart' show askNumber;
import '../glass.dart';
import '../liquid_notch.dart';
import '../look/look_kit.dart';
import '../ui_kit.dart';
import 'bar_words.dart';

String usualBarName(UsualBar bar) => switch (bar) {
      UsualBar.olympic => t.barOlympic,
      UsualBar.womens => t.barWomens,
      UsualBar.short => t.barShort,
      UsualBar.curl => t.barCurl,
      UsualBar.trap => t.barTrap,
    };

class BarChip {
  const BarChip(this.name, this.detail, this.selected, this.onTap);

  final String name;
  final String detail;
  final bool selected;
  final VoidCallback onTap;
}

class BarChips extends StatelessWidget {
  const BarChips(this.chips, {super.key});

  final List<BarChip> chips;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final each = lookBig(context) ? 1 : 2;
    Widget chip(BarChip c) {
      final color = c.selected ? gc.onEmber : gc.text;
      return Semantics(
        button: true,
        selected: c.selected,
        label: [c.name, if (c.detail.isNotEmpty) c.detail].join(', '),
        excludeSemantics: true,
        onTap: c.onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: c.onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(color: c.selected ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(c.name, style: AppTheme.f(14, weight: FontWeight.w700, color: color, height: 1.2)),
              if (c.detail.isNotEmpty)
                Text(c.detail,
                    style: AppTheme.f(13, weight: FontWeight.w500, color: c.selected ? gc.onEmber : gc.textSecondary, height: 1.25)),
            ]),
          ),
        ),
      );
    }

    return Column(mainAxisSize: MainAxisSize.min, children: [
      for (var i = 0; i < chips.length; i += each) ...[
        if (i > 0) const SizedBox(height: 8),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var k = i; k < i + each; k++) ...[
              if (k > i) const SizedBox(width: 8),
              Expanded(child: k < chips.length ? chip(chips[k]) : const SizedBox.shrink()),
            ],
          ]),
        ),
      ],
    ]);
  }
}

List<BarChip> usualBarChips({
  required BuildContext context,
  required bool lb,
  required double kg,
  required void Function(double kg) onPick,
  double share = 1,
  String? title,
}) {
  final unit = lb ? 'lb' : 'kg';
  double shown(double v) => lb ? fit.kgToLb(v) : v;
  double back(double v) => lb ? fit.lbToKg(v) : v;
  bool near(UsualBar b) => (back(b.shown(lb)) * share - kg).abs() < 0.02;
  final usual = [for (final b in UsualBar.values) if (share == 1 || b != UsualBar.curl && b != UsualBar.trap) b];
  final own = !usual.any(near);
  String word(double v) => ltr('${fmt((v * 100).round() / 100)} $unit');
  return [
    for (final b in usual)
      BarChip(
          usualBarName(b),
          b == UsualBar.olympic && share == 1 || b == UsualBar.womens && share == 1 ? word(b.shown(lb)) : t.barAbout(word(b.shown(lb) * share)),
          near(b),
          () => onPick(back(b.shown(lb)) * share)),
    BarChip(t.barOwn, own ? word((shown(kg) * 10).round() / 10) : t.barOwnType, own, () async {
      final v = await askNumber(context, title: title ?? t.barWeight, initial: fmt((shown(kg) * 10).round() / 10), decimal: true);
      if (v != null && v >= 0) onPick(back(v));
    }),
  ];
}

Future<void> showBarSheet(BuildContext context, String id, {double? Function()? kg}) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _BarSheet(id, kg: kg),
    );

class _BarSheet extends StatefulWidget {
  const _BarSheet(this.id, {this.kg});

  final String id;
  final double? Function()? kg;

  @override
  State<_BarSheet> createState() => _BarSheetState();
}

class _BarSheetState extends State<_BarSheet> {
  bool _unsure = false;
  bool _all = false;

  String get _id => widget.id;

  void _change(VoidCallback change) {
    HapticFeedback.selectionClick();
    final undo = fit.changeBar(change);
    if (undo == null) return;
    showNotchToast(context, t.barChanged,
        icon: PhosphorIconsFill.check, accent: context.gc.sage, action: t.undo, onTap: undo, duration: const Duration(seconds: 5));
  }

  void _pick(double kg) {
    _unsure = false;
    _change(() => _all ? fit.shareBar(kg) : fit.setBarKg(_id, kg));
  }

  void _notSure() {
    _unsure = true;
    _change(() => fit.setBarKg(_id, null));
  }

  void _type(bool plates) {
    HapticFeedback.selectionClick();
    if (!plates) return fit.setPlatesOnly(false);
    final undo = fit.startTypingPlates();
    if (undo == null) return;
    showNotchToast(context, t.barChanged,
        icon: PhosphorIconsFill.check, accent: context.gc.sage, action: t.undo, onTap: undo, duration: const Duration(seconds: 5));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _sheet(context, context.gc));

  Widget _sheet(BuildContext context, GymColors gc) {
    final kind = fit.barKindFor(_id);
    final ex = fit.exerciseById(_id);
    final machine = kind == BarKind.none;
    final loose = machine || kind == BarKind.smith;
    final bar = fit.barKgOf(_id);
    final counted = bar > 0 && fit.showsBar(_id);
    final kg = widget.kg?.call();
    final load = kg == null ? null : fit.barLoad(_id, kg);
    final old = fit.oldBarLift(_id);
    final undo = fit.oldBarUndo;
    final soft = AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    final note = switch (kind) {
      BarKind.none => t.barMachineNote,
      BarKind.smith => t.barSmithNote,
      BarKind.landmine => t.barEndNote,
      _ => t.barUsual,
    };
    return AppSheet(close: true, children: [
      SheetTitle(machine ? t.barTitleMachine : t.barTitle, subtitle: ex == null ? null : t.catalogName(ex.id, ex.name)),
      if (kg != null) ...[
        const SizedBox(height: 14),
        BarTotal(_id, kg, load),
      ],
      const SizedBox(height: 18),
      _head(gc, machine ? t.barWhichMachine : t.barWhich),
      const SizedBox(height: 8),
      if (loose)
        BarChips([
          BarChip(t.barNotCounted, '', bar <= 0, () => _change(() => fit.setBarKg(_id, null))),
          BarChip(t.barOwn, bar > 0 ? kgWord(_id, bar) : t.barOwnType, bar > 0, () async {
            final v = await askNumber(context,
                title: machine ? t.barWeightExercise : t.barWeight, initial: bar > 0 ? fit.weightValueFor(_id, bar) : '', decimal: true);
            if (v != null && v >= 0 && context.mounted) _pick(fit.fromShownFor(_id, v));
          }),
        ])
      else
        BarChips([
          ...usualBarChips(context: context, lb: fit.isLbFor(_id), kg: bar, share: barOneEnd(_id) ? kLandmineShare : 1, onPick: _pick),
          BarChip(t.barUnsure, t.barUnsureUse, false, _notSure),
        ]),
      const SizedBox(height: 8),
      Text(_unsure ? [t.barUnsureOn(kgWord(_id, bar)), if (kind == BarKind.landmine) note].join(' ') : note, style: soft),
      if (kind == BarKind.straight) ...[const SizedBox(height: 6), _forAll(gc, bar)],
      if (counted || !loose) ...[
        const SizedBox(height: 18),
        _head(gc, t.barHow),
        const SizedBox(height: 8),
        BarTyping(onPick: _type),
        const SizedBox(height: 8),
        Text(t.barHowNote, style: soft),
      ],
      if (old != null && old.low > 0 || undo != null) ...[
        const SizedBox(height: 18),
        OptionGroup([
          if (old != null && old.low > 0)
            OptionItem(t.barOldLink, detail: t.barOldLinkInfo, onTap: () => showOldBarSheet(context, first: _id)),
          if (undo != null)
            OptionItem(t.barOldUndo,
                icon: PhosphorIconsRegular.arrowCounterClockwise,
                detail: t.barOldUndoInfo(undo.sets, t.shortDate(undo.at)),
                onTap: () => undoOldBars(context)),
        ]),
      ],
      const SizedBox(height: 18),
      PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop()),
    ]);
  }

  Widget _head(GymColors gc, String text) =>
      Semantics(header: true, child: Text(text, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text, height: 1.25)));

  Widget _forAll(GymColors gc, double bar) {
    final place = fit.activePlace;
    void flip() {
      setState(() => _all = !_all);
      if (_all) _change(() => fit.shareBar(bar));
    }

    return Semantics(
      toggled: _all,
      label: t.barForAll,
      excludeSemantics: true,
      onTap: flip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: flip,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(t.barForAll, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text, height: 1.25)),
                if (place != null && place.bar != null)
                  Text(t.barForAllAt(place.name), style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ]),
            ),
            const SizedBox(width: 12),
            TinySwitch(on: _all),
          ]),
        ),
      ),
    );
  }
}

class BarTyping extends StatelessWidget {
  const BarTyping({super.key, required this.onPick});

  final void Function(bool plates) onPick;

  @override
  Widget build(BuildContext context) => OptionGroup([
        OptionItem(t.barWhole, detail: t.barWholeInfo, selected: !fit.platesOnly, onTap: () => onPick(false)),
        OptionItem(t.barPlates, detail: t.barPlatesInfo, selected: fit.platesOnly, onTap: () => onPick(true)),
      ]);
}

class BarTotal extends StatelessWidget {
  const BarTotal(this.id, this.kg, this.load, {super.key});

  final String id;
  final double kg;
  final BarLoad? load;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final load = this.load;
    final line = barLine(id, kg);
    return Column(children: [
      if (load != null) ...[
        Text(kgWord(id, load.bar == 0 ? kg : fit.fromShownFor(id, load.bar + load.plates)),
            textAlign: TextAlign.center, style: AppTheme.d(30, weight: FontWeight.w800, color: gc.text, height: 1.1)),
        const SizedBox(height: 10),
        BarPicture(load),
        const SizedBox(height: 8),
        if (load.parts.isNotEmpty)
          Text(load.oneEnd ? t.barOnEnd(platesWord(load, ' + ')) : t.barEachSide(platesWord(load, ' + ')),
              textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.3)),
      ],
      if (line != null)
        Text(line, textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
    ]);
  }
}

class BarPicture extends StatelessWidget {
  const BarPicture(this.load, {super.key});

  final BarLoad load;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ExcludeSemantics(
      child: SizedBox(
        height: 64,
        width: double.infinity,
        child: CustomPaint(painter: _BarPainter(load, gc.textSecondary, gc.iconSolid)),
      ),
    );
  }
}

class _BarPainter extends CustomPainter {
  const _BarPainter(this.load, this.steel, this.plate);

  final BarLoad load;
  final Color steel;
  final Color plate;

  @override
  void paint(Canvas canvas, Size size) {
    final mid = size.height / 2;
    final wide = math.min(size.width, 300.0);
    final rod = Paint()..color = steel;
    void block(double x, double w, double h, Paint p, double r) => canvas.drawRRect(
        RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, mid), width: w, height: h), Radius.circular(r)), p);
    block(size.width / 2, wide, 5, rod, 2.5);
    final sides = load.oneEnd ? const [1] : const [-1, 1];
    final collar = wide * 0.24;
    for (final s in const [-1, 1]) {
      block(size.width / 2 + s * collar, 5, 16, rod, 2);
    }
    final biggest = load.parts.isEmpty ? 1.0 : math.max(load.parts.first.weight, load.bar >= 44 ? 45.0 : 20.0);
    final all = [for (final p in load.parts) for (var i = 0; i < p.count; i++) p.weight];
    final room = wide / 2 - collar - 8;
    final thick = all.isEmpty ? 0.0 : math.min(13.0, room / all.length - 3);
    if (thick <= 0) return;
    final paint = Paint()..color = plate;
    for (final s in sides) {
      var x = collar + 8 + thick / 2;
      for (final w in all) {
        block(size.width / 2 + s * x, thick, 18 + (size.height - 20) * math.sqrt(math.min(1, w / biggest)), paint, math.min(4, thick / 2));
        x += thick + 3;
      }
    }
  }

  @override
  bool shouldRepaint(_BarPainter old) => old.load != load || old.steel != steel || old.plate != plate;
}

class OldBarAsk extends StatelessWidget {
  const OldBarAsk(this.id, this.kg, {super.key, this.whole});

  final String id;
  final double kg;
  final double? Function()? whole;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget button(String label, VoidCallback onTap, {bool strong = false}) => Semantics(
          button: true,
          child: Pressable(
            scale: 0.96,
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
              color: Colors.transparent,
              child: Align(
                widthFactor: 1,
                heightFactor: 1,
                alignment: AlignmentDirectional.centerStart,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: strong ? 16 : 8, vertical: 8),
                  decoration: BoxDecoration(color: strong ? gc.accentSoft : null, borderRadius: BorderRadius.circular(100)),
                  child: Text(label,
                      style: AppTheme.f(13.5, weight: strong ? FontWeight.w800 : FontWeight.w700, color: strong ? gc.accent : gc.textSecondary)),
                ),
              ),
            ),
          ),
        );
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(padding: const EdgeInsets.only(top: 1), child: Icon(PhosphorIconsRegular.barbell, size: 20, color: gc.accent)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(t.barAsk(kgWord(id, kg), kgWord(id, fit.barKgOf(id))),
                style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
          ),
        ]),
        const SizedBox(height: 4),
        Wrap(spacing: 6, children: [
          button(t.barAskYes, () => showOldBarSheet(context, first: id), strong: true),
          button(t.barAskNo, () {
            fit.answeredOldBar([id]);
            showBarSheet(context, id, kg: whole);
          }),
          button(t.barAskLater, () => fit.answeredOldBar([id], later: true)),
        ]),
      ]),
    );
  }
}

void undoOldBars(BuildContext context) {
  HapticFeedback.selectionClick();
  fit.undoOldBars();
  showNotchToast(context, t.barOldBack, icon: PhosphorIconsFill.check, accent: context.gc.sage);
}

Future<void> showOldBarSheet(BuildContext context, {String? first}) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _OldBarSheet(first),
    );

class _OldBarSheet extends StatefulWidget {
  const _OldBarSheet(this.first);

  final String? first;

  @override
  State<_OldBarSheet> createState() => _OldBarSheetState();
}

class _OldBarSheetState extends State<_OldBarSheet> {
  late final List<OldBarLift> _lifts = [
    ...fit.oldBarLifts.where((l) => l.id == widget.first),
    ...fit.oldBarLifts.where((l) => l.id != widget.first),
  ];
  late final Set<String> _ticked = {for (final l in _lifts) if (l.low > 0) l.id};
  final Set<String> _wholeTime = {};

  DateTime? _until(OldBarLift l) => _wholeTime.contains(l.id) ? null : l.until;

  void _add() {
    final picked = {for (final l in _lifts) if (_ticked.contains(l.id)) l.id: _until(l)};
    final before = fit.oldBarUndo?.sets ?? 0;
    final undo = fit.countOldBars(picked);
    final n = fit.oldBarUndo?.sets ?? before;
    HapticFeedback.mediumImpact();
    final gc = context.gc;
    showNotchToast(context, t.barOldDone(n),
        icon: PhosphorIconsFill.check, accent: gc.sage, action: t.undo, onTap: undo, duration: const Duration(seconds: 8));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final bars = {for (final l in _lifts) if (_ticked.contains(l.id)) kgWord(l.id, l.bar)};
    return AppSheet(close: true, children: [
      SheetTitle(t.barOldTitle, subtitle: t.barOldBody),
      const SizedBox(height: 14),
      for (final (i, l) in _lifts.indexed) ...[if (i > 0) const SizedBox(height: 8), _row(gc, l)],
      const SizedBox(height: 18),
      Text(t.barOldNext, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
      const SizedBox(height: 8),
      ListenableBuilder(
        listenable: fit,
        builder: (_, _) => BarTyping(onPick: (plates) {
          HapticFeedback.selectionClick();
          fit.setPlatesOnly(plates);
        }),
      ),
      const SizedBox(height: 18),
      PrimaryButton(
          label: bars.length == 1 ? t.barOldAdd(bars.first) : t.barOldAddEach, onTap: _ticked.isEmpty ? null : _add),
    ]);
  }

  String _range(OldBarLift l, double by) {
    final from = kgWord(l.id, l.least + by), to = kgWord(l.id, l.most + by);
    return from == to ? from : t.barOldRange(fit.weightValueFor(l.id, l.least + by), to);
  }

  Widget _row(GymColors gc, OldBarLift l) {
    final on = _ticked.contains(l.id);
    final until = l.until;
    final early = until != null && !_wholeTime.contains(l.id);
    final text = l.bare
        ? t.barOldZero(l.sets)
        : l.low == 0
            ? t.barOldHigh(l.sets, _range(l, 0))
            : early
                ? t.barOldUntil(t.shortDate(until))
                : t.barOldRow(l.sets, _range(l, 0), _range(l, l.bar));
    void flip() => setState(() => on ? _ticked.remove(l.id) : _ticked.add(l.id));
    final name = t.catalogName(l.id, l.name);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 6),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          checked: on,
          label: '$name. $text',
          excludeSemantics: true,
          onTap: flip,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: flip,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(children: [
                Icon(on ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle, size: 26, color: on ? gc.ember : gc.textSecondary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(name, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                    const SizedBox(height: 2),
                    Text(text, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ]),
                ),
              ]),
            ),
          ),
        ),
        if (on && until != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 38),
              child: LinkButton(early ? t.barOldAll : t.barOldEarly(t.shortDate(until)),
                  size: 14, onTap: () => setState(() => early ? _wholeTime.add(l.id) : _wholeTime.remove(l.id))),
            ),
          ),
      ]),
    );
  }
}
