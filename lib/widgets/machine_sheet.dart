import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/machine.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

Future<void> showMachineSheet(BuildContext context, String exerciseId, {required String current, required ValueChanged<String> onPick}) =>
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MachinePick(id: exerciseId, current: current, onPick: onPick),
    );

void showSessionMachineSheet(BuildContext context, int exIdx) {
  final e = fit.session?.exercises.elementAtOrNull(exIdx);
  if (e == null) return;
  showMachineSheet(context, e.id, current: e.machine, onPick: (m) {
    final at = fit.session?.exercises.indexWhere((x) => identical(x, e)) ?? -1;
    if (at >= 0) fit.setSessionMachine(at, m);
  });
}

String machineBest(String id, String machine) {
  LoggedSet? top;
  for (final h in fit.machineHistory(id, machine).take(1)) {
    top = fit.topSetOf(h.ex);
  }
  return top == null ? t.machineNew : t.lwLast(fit.loggedSetLabel(top.main, id: id, unit: true));
}

class _MachinePick extends StatelessWidget {
  const _MachinePick({required this.id, required this.current, required this.onPick});

  final String id;
  final String current;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final ex = fit.exerciseById(id);
          void pick(String machine) {
            HapticFeedback.selectionClick();
            Navigator.of(context).pop();
            onPick(machine);
          }

          Widget row(String machine, String name) {
            final here = current == machine;
            final edit = t.machineEdit(name);
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: gc.bgRaised2,
                borderRadius: BorderRadius.circular(16),
                child: Row(children: [
                  Expanded(
                    child: Semantics(
                      button: true,
                      selected: here,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () => pick(machine),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
                          child: Row(children: [
                            Icon(here ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle,
                                size: 20, color: here ? gc.accent : gc.textTertiary),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(name, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                                const SizedBox(height: 2),
                                Text(machineBest(id, machine),
                                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                              ]),
                            ),
                          ]),
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: edit,
                    constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                    onPressed: () => _showForm(context, id, machine: machine),
                    icon: Icon(PhosphorIconsRegular.pencilSimple, size: 18, color: gc.textSecondary),
                  ),
                ]),
              ),
            );
          }

          return Container(
            padding: sheetPad(context),
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.86),
            decoration: sheetDecoration(gc),
            child: SheetScroll(
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                const SheetHandle(),
                const SizedBox(height: 16),
                SheetTitle(t.machineWhich, subtitle: ex == null ? null : t.machineWhy),
                const SizedBox(height: 14),
                row('', t.machineUsual),
                for (final m in fit.machinesFor(id)) row(m.id, m.name),
                const SizedBox(height: 4),
                GhostButton(
                  label: t.machineAdd,
                  icon: PhosphorIconsRegular.plus,
                  onTap: () async {
                    final made = await _showForm(context, id);
                    if (made != null && context.mounted) pick(made);
                  },
                ),
              ]),
            ),
          );
        },
      );
}

Future<String?> _showForm(BuildContext context, String id, {String? machine}) => showAppSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MachineForm(id: id, machine: machine),
    );

class _MachineForm extends StatefulWidget {
  const _MachineForm({required this.id, this.machine});

  final String id;
  final String? machine;

  @override
  State<_MachineForm> createState() => _MachineFormState();
}

class _MachineFormState extends State<_MachineForm> {
  late final Machine? _was = fit.machineById(widget.machine);
  bool get _adding => widget.machine == null;
  bool get _usual => widget.machine == '';
  late final _name = TextEditingController(text: _was?.name ?? fit.nextMachineName());
  late int? _pulleys = _usual ? fit.usualPulleys[widget.id] : _was?.pulleys;
  late final bool _askUsual = _adding && fit.pulleysOf(widget.id, fit.baseMachine(widget.id)) == null && fit.usualTop(widget.id) != null;
  int? _usualPick;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final ex = fit.exerciseById(widget.id);
    if (_usual) {
      fit.setUsualPulleys(widget.id, _pulleys);
      Navigator.of(context).pop();
      return;
    }
    if (!_adding) {
      fit.editMachine(widget.machine!, name: _name.text, pulleys: _pulleys);
      Navigator.of(context).pop();
      return;
    }
    if (ex == null) return;
    final base = fit.baseMachine(widget.id);
    if (_askUsual && _usualPick != null) {
      if (base.isEmpty) {
        fit.setUsualPulleys(widget.id, _usualPick);
      } else if (fit.machineById(base) case final m?) {
        fit.editMachine(base, name: m.name, pulleys: _usualPick);
      }
    }
    Navigator.of(context).pop(fit.addMachine(_name.text, equipment: ex.equipment, pulleys: _pulleys));
  }

  void _remove() {
    final undo = fit.deleteMachine(widget.machine!);
    Navigator.of(context).pop();
    if (undo == null) return;
    showNotchToast(context, t.machineRemoved,
        icon: PhosphorIconsFill.trash, accent: context.gc.danger, action: t.undo, onTap: undo, duration: const Duration(seconds: 4));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final base = fit.baseMachine(widget.id);
    final usual = fit.usualTop(widget.id);
    final from = _askUsual ? _usualPick : fit.pulleysOf(widget.id, base);
    final there = !_adding || usual == null || fit.isAssisted(widget.id) ? null : sameFeel(usual, from: from, to: _pulleys);
    Widget words(String text) =>
        Text(text, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4));
    Widget ask(String text) => Text(text, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.3));
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        padding: sheetPad(context),
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(_usual ? t.machineUsual : _adding ? t.machineAdd : t.machineEdit(_was?.name ?? '')),
            const SizedBox(height: 14),
            if (!_usual) ...[
              Semantics(
                label: t.machineNameLabel,
                child: TextField(
                  controller: _name,
                  maxLength: 40,
                  textCapitalization: TextCapitalization.sentences,
                  style: AppTheme.f(16, weight: FontWeight.w600, color: gc.text),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: t.machineNameHint,
                    filled: true,
                    fillColor: gc.bgRaised2,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            ask(t.machinePulleyAsk),
            const SizedBox(height: 4),
            words(t.machinePulleyHow),
            const SizedBox(height: 10),
            PulleyChoices(value: _pulleys, onPick: (v) => setState(() => _pulleys = v)),
            if (_askUsual && _pulleys != null) ...[
              const SizedBox(height: 14),
              ask(t.machineUsualAsk),
              const SizedBox(height: 10),
              PulleyChoices(value: _usualPick, art: false, onPick: (v) => setState(() => _usualPick = v)),
            ],
            if (there != null) ...[
              const SizedBox(height: 12),
              words(t.machineEstimate(ltr('${fit.weightValueFor(widget.id, _rounded(there))} ${fit.unitsFor(widget.id)}'))),
            ],
            const SizedBox(height: 16),
            PrimaryButton(label: _adding ? t.machineUse : t.save, onTap: _save),
            if (!_adding && !_usual) ...[
              const SizedBox(height: 8),
              GhostButton(label: t.machineRemove, icon: PhosphorIconsRegular.trash, onTap: _remove),
              const SizedBox(height: 6),
              words(t.machineRemoveHint),
            ],
          ]),
        ),
      ),
    );
  }

  double _rounded(double kg) {
    final step = fit.weightStepFor(widget.id);
    return fit.fromShownFor(widget.id, (fit.toShownFor(widget.id, kg) / step).round() * step);
  }
}

class PulleyChoices extends StatelessWidget {
  const PulleyChoices({super.key, required this.value, required this.onPick, this.art = true});

  final int? value;
  final ValueChanged<int?> onPick;
  final bool art;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final choices = <(int?, String)>[(0, t.pulleyNone), (1, t.pulleyOne), (2, t.pulleyTwo), (null, t.pulleyUnknown)];
    Widget cell((int?, String) c) {
      final on = value == c.$1;
      return Semantics(
        button: true,
        selected: on,
        label: c.$2,
        excludeSemantics: true,
        onTap: () => onPick(c.$1),
        child: Pressable(
          scale: 0.97,
          onTap: () {
            HapticFeedback.selectionClick();
            onPick(c.$1);
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: gc.bgRaised2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: on ? gc.accent : Colors.transparent, width: 2),
            ),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              if (art) ...[
                SizedBox(width: 96, height: 76, child: CustomPaint(painter: _PulleyPainter(gc, c.$1))),
                const SizedBox(height: 6),
              ],
              Text(c.$2,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(13, weight: on ? FontWeight.w800 : FontWeight.w600, color: gc.text, height: 1.25)),
            ]),
          ),
        ),
      );
    }

    return Column(children: [
      for (var row = 0; row < 2; row++)
        Padding(
          padding: EdgeInsets.only(top: row == 0 ? 0 : 8),
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(child: cell(choices[row * 2])),
              const SizedBox(width: 8),
              Expanded(child: cell(choices[row * 2 + 1])),
            ]),
          ),
        ),
    ]);
  }
}

class _PulleyPainter extends CustomPainter {
  const _PulleyPainter(this.gc, this.moving);

  final GymColors gc;
  final int? moving;

  @override
  void paint(Canvas canvas, Size size) {
    Paint line(Color c, [double w = 2]) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (moving == null) {
      canvas.drawCircle(const Offset(48, 38), 26, line(gc.textTertiary));
      final mark = TextPainter(
        text: TextSpan(text: '?', style: AppTheme.d(28, weight: FontWeight.w800, color: gc.textSecondary)),
        textDirection: TextDirection.ltr,
      )..layout();
      mark.paint(canvas, Offset(48 - mark.width / 2, 38 - mark.height / 2));
      mark.dispose();
      return;
    }
    final rope = line(gc.text, 1.8);
    void wheel(Offset c, {bool moves = false}) {
      canvas.drawCircle(c, 6.5, Paint()..color = moves ? gc.ember : gc.bgRaised2);
      canvas.drawCircle(c, 6.5, line(moves ? gc.ember : gc.textSecondary, 2));
      canvas.drawCircle(c, 1.8, Paint()..color = moves ? gc.bgRaised2 : gc.textSecondary);
    }

    void stack(double left, double width, double top) {
      for (var y = top; y < 74; y += 6) {
        canvas.drawRRect(RRect.fromLTRBR(left, y, left + width, math.min(74, y + 4.5), const Radius.circular(1.5)),
            Paint()..color = gc.textTertiary);
      }
    }

    void handle(double x, double y) {
      canvas.drawLine(Offset(x - 8, y), Offset(x + 8, y), line(gc.text, 4.5));
    }

    void arrow(double x) {
      final p = line(gc.ember, 2);
      canvas.drawLine(Offset(x, 56), Offset(x, 38), p);
      canvas.drawPath(
          Path()
            ..moveTo(x - 3.5, 42)
            ..lineTo(x, 38)
            ..lineTo(x + 3.5, 42),
          p);
    }

    canvas.drawLine(const Offset(2, 3), const Offset(94, 3), line(gc.textSecondary, 3));
    void hang(double x, double y) => canvas.drawLine(Offset(x, 3), Offset(x, y), line(gc.textSecondary, 1.5));

    if (moving == 0) {
      hang(20, 14);
      hang(76, 14);
      canvas.drawPath(
          Path()
            ..moveTo(13.5, 56)
            ..lineTo(13.5, 14)
            ..arcToPoint(const Offset(20, 7.5), radius: const Radius.circular(6.5))
            ..lineTo(76, 7.5)
            ..arcToPoint(const Offset(82.5, 14), radius: const Radius.circular(6.5))
            ..lineTo(82.5, 44),
          rope);
      stack(3, 26, 56);
      wheel(const Offset(20, 14));
      wheel(const Offset(76, 14));
      handle(82.5, 46);
    } else if (moving == 1) {
      hang(52, 14);
      hang(76, 14);
      canvas.drawPath(
          Path()
            ..moveTo(15.5, 3)
            ..lineTo(15.5, 48)
            ..arcToPoint(const Offset(28.5, 48), radius: const Radius.circular(6.5), clockwise: false)
            ..lineTo(45.5, 14)
            ..arcToPoint(const Offset(58.5, 14), radius: const Radius.circular(6.5))
            ..lineTo(69.5, 14)
            ..arcToPoint(const Offset(82.5, 14), radius: const Radius.circular(6.5))
            ..lineTo(82.5, 44),
          rope);
      canvas.drawLine(const Offset(22, 48), const Offset(22, 58), line(gc.ember, 2));
      stack(9, 26, 58);
      wheel(const Offset(22, 48), moves: true);
      wheel(const Offset(52, 14));
      wheel(const Offset(76, 14));
      arrow(45);
      handle(82.5, 46);
    } else {
      hang(33, 14);
      hang(72, 14);
      canvas.drawPath(
          Path()
            ..moveTo(7.5, 3)
            ..lineTo(7.5, 48)
            ..arcToPoint(const Offset(20.5, 48), radius: const Radius.circular(6.5), clockwise: false)
            ..lineTo(26.5, 14)
            ..arcToPoint(const Offset(39.5, 14), radius: const Radius.circular(6.5))
            ..lineTo(45.5, 48)
            ..arcToPoint(const Offset(58.5, 48), radius: const Radius.circular(6.5), clockwise: false)
            ..lineTo(65.5, 14)
            ..arcToPoint(const Offset(78.5, 14), radius: const Radius.circular(6.5))
            ..lineTo(85.5, 44),
          rope);
      canvas.drawLine(const Offset(14, 48), const Offset(14, 58), line(gc.ember, 2));
      canvas.drawLine(const Offset(52, 48), const Offset(52, 58), line(gc.ember, 2));
      stack(5, 56, 58);
      wheel(const Offset(14, 48), moves: true);
      wheel(const Offset(52, 48), moves: true);
      wheel(const Offset(33, 14));
      wheel(const Offset(72, 14));
      arrow(70);
      handle(85.5, 46);
    }
  }

  @override
  bool shouldRepaint(_PulleyPainter old) => old.gc != gc || old.moving != moving;
}

class MachineLines extends StatelessWidget {
  const MachineLines(this.exIdx, {super.key});

  final int exIdx;

  static bool shows(int exIdx) {
    final e = fit.session?.exercises.elementAtOrNull(exIdx);
    return e != null && (fit.showsMachine(e) || fit.offersMachine(exIdx));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final e = fit.session!.exercises[exIdx];
    final offer = fit.offersMachine(exIdx);
    final line = fit.showsMachine(e);
    final estimate = e.machine.isEmpty && fit.baseMachine(e.id).isEmpty || e.sets.any((s) => s.done)
        ? null
        : fit.estimateFor(e.id, e.machine);
    final name = t.machineLine(fit.machineName(e.machine));
    void change() => showSessionMachineSheet(context, exIdx);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      if (line)
        Semantics(
          button: true,
          label: '$name. ${t.machineChange}',
          excludeSemantics: true,
          onTap: change,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: change,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(children: [
                Flexible(child: Text(name, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.25))),
                const SizedBox(width: 8),
                Text(t.machineChange, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
              ]),
            ),
          ),
        ),
      if (estimate != null)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(t.machineEstimate(ltr('${fit.weightValueFor(e.id, estimate)} ${fit.unitsFor(e.id)}')),
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        ),
      if (offer)
        Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            Expanded(
              child: Semantics(
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    showMachineSheet(context, e.id, current: e.machine, onPick: (m) {
                      final at = fit.session?.exercises.indexWhere((x) => identical(x, e)) ?? -1;
                      if (at >= 0) fit.setSessionMachine(at, m, keep: true);
                    });
                  },
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t.machineAnother, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent, height: 1.3)),
                          const SizedBox(height: 2),
                          Text(t.machineAnotherHint,
                              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                        ]),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: t.machineNotNow,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              onPressed: () => fit.dismissMachineOffer(exIdx),
              icon: Icon(PhosphorIconsRegular.x, size: 18, color: gc.textSecondary),
            ),
          ]),
        ),
    ]);
  }
}

class MachineTag extends StatelessWidget {
  const MachineTag(this.id, this.entry, {super.key});

  final String id;
  final LoggedExercise entry;

  static bool shows(String id, LoggedExercise e) => e.machine != null || fit.machines.any((m) => !m.gone) && fit.usesMachines(id);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final name = t.machineLine(fit.machineName(entry.machine));
    void change() => showMachineSheet(context, id, current: entry.machine ?? '', onPick: (m) => fit.moveToMachine(entry, m));
    return Semantics(
      button: true,
      label: '$name. ${t.machineChange}',
      excludeSemantics: true,
      onTap: change,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: change,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            Flexible(child: Text(name, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3))),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 12, color: gc.textSecondary),
          ]),
        ),
      ),
    );
  }
}

class MachineRecords extends StatelessWidget {
  const MachineRecords(this.ex, {super.key});

  final Exercise ex;

  static List<String> others(String id) {
    final base = fit.baseMachine(id);
    final seen = <String>[];
    for (final h in fit.allHistory(id)) {
      final m = h.ex.machine ?? '';
      if (m != base && !seen.contains(m) && h.ex.workingSets.isNotEmpty) seen.add(m);
    }
    return seen;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final base = fit.baseMachine(ex.id);
    String best(String machine) {
      LoggedSet? top;
      for (final h in fit.machineHistory(ex.id, machine)) {
        final s = fit.topSetOf(h.ex);
        if (s == null) continue;
        if (top == null || s.weight > top.weight || s.weight == top.weight && s.reps > top.reps) top = s;
      }
      return top == null ? '' : fit.loggedSetLabel(top.main, id: ex.id, unit: true);
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(header: true, child: Text(t.machineRecords, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text))),
        for (final m in others(ex.id))
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 12, children: [
              Text(fit.machineName(m), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
              Text(best(m), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
            ]),
          ),
        const SizedBox(height: 8),
        Text(t.machineRecordsHint(fit.machineName(base)),
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ]),
    );
  }
}
