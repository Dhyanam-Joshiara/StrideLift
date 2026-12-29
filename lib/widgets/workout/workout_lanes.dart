import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/live_session.dart';
import '../../models/workout.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../liquid_notch.dart';
import '../look/lanes.dart';
import '../look/look_icon.dart';
import '../look/look_kit.dart';
import '../ruler_picker.dart';
import '../set_kind.dart';
import '../timer_panel.dart' show clockLabel;
import '../ui_kit.dart' show Pressable, sentenceCase;
import 'bar_sheet.dart';
import 'bar_words.dart';
import 'set_sheet.dart';
import 'set_words.dart';

String recordText(RecordWord word, int reps) => switch (word) {
      RecordWord.heaviest => t.recHeaviest,
      RecordWord.leastHelp => t.recLeastHelp,
      RecordWord.repsAtWeight => t.recRepsAtWeight,
      RecordWord.bestMax => t.recBestMax,
      RecordWord.biggestSet => t.recBiggestSet,
      RecordWord.weightForReps => t.recWeightForReps(reps),
      RecordWord.mostReps => t.recMostReps,
      RecordWord.longest => t.recLongest,
      RecordWord.farthest => t.recFarthest,
    };

bool showsEffort(String id) => fit.logRpe && fit.modeOf(id) != 'cardio';

class WorkoutLanes extends StatelessWidget {
  const WorkoutLanes(this.exIdx, {super.key, this.locked = false, this.circles = false, this.fits = 3});

  final int exIdx;
  final bool locked;
  final bool circles;
  final int fits;

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final ex = s.exercises[exIdx];
    final pick = LanePick.instance;
    final next = s.manual || circles && exIdx != _here(s) ? -1 : pick.pending(ex);
    final sets = ex.sets;
    final small = lookNarrow(context) && lookBig(context);
    final first = sets.indexed.takeWhile((x) => x.$2.done && !pick.isOpen(exIdx, x.$1)).length;
    final most = sets.length > 5 ? math.min(2, fits) : fits;
    final keep = showsEffort(ex.id) ? 1 : (most - 1).clamp(0, 1);
    final folds = !circles && !pick.spread(ex) && first > math.max(1, most);
    final hidden = folds ? math.max(0, first - keep) : 0;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hidden > 0)
          LaneRow(
            Lane(
              id: 'fold',
              number: '',
              text: foldedSets(ex, hidden),
              state: LaneState.done,
              said: '${foldedSets(ex, hidden)}. ${t.lwShowSets}',
              onTap: locked ? null : () => pick.unfold(ex),
              tail: Row(mainAxisSize: MainAxisSize.min, children: const [
                Icon(PhosphorIconsBold.caretDown, size: 16, color: kTartanSoft),
                SizedBox(width: 10),
                Icon(PhosphorIconsBold.check, size: 22, color: kBib),
              ]),
            ),
            key: const ValueKey('lane-fold'),
            tight: true,
          ),
        for (var j = hidden; j < sets.length; j++)
          KeyedSubtree(key: ObjectKey(sets[j]), child: _swipe(context, ex, j, _row(context, ex, j, next == j, small))),
        if (sets.isNotEmpty) ColoredBox(color: context.gc.textSecondary, child: const SizedBox(height: 2)),
      ],
    );
  }

  static int _here(WorkoutSession s) {
    final at = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    return s.exercises.isEmpty || s.exercises[at].hasUndone ? at : fit.pendingAfter(at) ?? at;
  }

  Widget _swipe(BuildContext context, SessionExercise ex, int j, Widget child) {
    if (locked) return child;
    final gc = context.gc;
    Widget back(Color color, IconData icon, AlignmentGeometry side) => Container(
          alignment: side,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          color: Color.alphaBlend(color.withValues(alpha: 0.2), gc.bg),
          child: Icon(icon, size: 22, color: color),
        );
    return Dismissible(
      key: ObjectKey(ex.sets[j]),
      dismissThresholds: const {DismissDirection.startToEnd: 0.5},
      background: back(gc.sage, PhosphorIconsRegular.copy, AlignmentDirectional.centerStart),
      secondaryBackground: back(gc.danger, PhosphorIconsRegular.trash, AlignmentDirectional.centerEnd),
      confirmDismiss: (way) async {
        if (way != DismissDirection.startToEnd) return true;
        duplicateSet(context, exIdx, j);
        return false;
      },
      onDismissed: (_) => deleteSet(context, exIdx, j),
      child: GestureDetector(
        excludeFromSemantics: true,
        onLongPress: () {
          HapticFeedback.mediumImpact();
          showSetSheet(context, exIdx, j);
        },
        child: child,
      ),
    );
  }

  Widget _row(BuildContext context, SessionExercise ex, int j, bool now, bool small) {
    final st = ex.sets[j];
    final pick = LanePick.instance;
    final open = !locked && pick.isOpen(exIdx, j);
    final gc = context.gc;
    final number = st.counts ? '${setNo(ex, j)}' : setKindTag(SetKind.warmup);
    final name = setName(ex, j);
    if (open || now) {
      return LaneRow(
        Lane(
          id: j,
          number: number,
          state: LaneState.now,
          said: '$name, ${st.done ? t.lookDone : t.lookNow}',
          color: st.kind == SetKind.normal ? null : setKindColor(gc, st.kind),
          onNumber: locked ? null : () => showSetSheet(context, exIdx, j),
          numberSaid: '$name, ${t.moreOptions}',
          body: AbsorbPointer(
            absorbing: locked,
            child: _SetEditor(exIdx, j, open: open, circle: circles ? _circle(context, j, st) : null),
          ),
        ),
        key: ValueKey('lane-$exIdx-$j'),
      );
    }
    final words = setWords(ex.id, st.logged.main, short: small);
    final word = st.done ? fit.recordWord(exIdx, j) : null;
    final detail = [
      if (word != null) recordText(word, st.weakReps),
      if (st.half && !st.done) t.lwHalf,
      if (st.kind != SetKind.normal) setKindLabel(st.kind),
      if (saysBarIncluded(ex.id, st.logged.main.weight)) t.barIncluded,
      if (st.goal != null && !st.done) t.lwGoal(st.goal!),
      if (st.parts.isNotEmpty) t.setThen(fit.lighterLine(st.parts, id: ex.id)),
      if (st.rpe != null && !fit.logRpe) fit.effortTag(st.rpe!).trim(),
      if (st.note.trim().isNotEmpty) st.note.trim().replaceAll(RegExp(r'\s*\n\s*'), ' '),
    ].join(' · ');
    final marks = st.done ? _marks(context, ex, j, st) : null;
    return LaneRow(
      Lane(
        id: j,
        number: number,
        text: words,
        detail: detail,
        state: st.done ? LaneState.done : LaneState.open,
        said: ['$name, $words', if (detail.isNotEmpty) detail, st.done ? t.lookDone : t.lookOpen, if (!locked) st.done || fit.session!.manual ? t.lwOpenSet : t.lwPickSet]
            .join('. '),
        onTap: locked
            ? null
            : () {
                if (fit.justTicked && !fit.session!.manual) return;
                HapticFeedback.selectionClick();
                if (st.done || fit.session!.manual) return pick.open(st);
                pick.pick(st);
                fit.goToExercise(exIdx);
              },
        tail: circles
            ? Row(mainAxisSize: MainAxisSize.min, children: [?marks, _circle(context, j, st)])
            : marks == null
                ? null
                : Row(mainAxisSize: MainAxisSize.min, children: [
                    marks,
                    const SizedBox(width: 8),
                    const Icon(PhosphorIconsBold.check, size: 22, color: kBib),
                  ]),
      ),
      key: ValueKey('lane-$exIdx-$j'),
      tight: ex.sets.length > 5,
    );
  }

  Widget? _marks(BuildContext context, SessionExercise ex, int j, SessionSet st) {
    final trend = fit.setTrend(exIdx, j);
    final record = fit.liveSetIsRecord(exIdx, j);
    final effort = showsEffort(ex.id);
    if (trend == null && !record && !effort) return null;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      if (trend != null) ...[
        const SizedBox(width: 8),
        Icon(
          trend > 0
              ? PhosphorIconsBold.arrowUp
              : trend < 0
                  ? PhosphorIconsBold.arrowDown
                  : PhosphorIconsBold.equals,
          size: 15,
          semanticLabel: trend > 0 ? t.trendUpSet : (trend < 0 ? t.trendDownSet : t.trendSameSet),
          color: trend > 0 ? kBib : kTartanSoft,
        ),
      ],
      if (record) ...[
        const SizedBox(width: 8),
        LookIcon(LookIcons.medal, size: 22, color: Colors.white, accent: kBib, label: sentenceCase(t.personalRecord)),
      ],
      if (effort) ...[const SizedBox(width: 8), EffortPill(exIdx, j, locked: locked)],
    ]);
  }

  Widget _circle(BuildContext context, int j, SessionSet st) {
    final gc = context.gc;
    if (!st.done && _holdable(st)) return _holdButton(gc, j);
    void tick() {
      if (!st.done && fit.justTicked && !fit.session!.manual) return;
      fit.tapSet(exIdx, j);
    }

    return Semantics(
      button: true,
      checked: st.done,
      label: st.counts ? t.markSet(setNo(fit.session!.exercises[exIdx], j)) : '${t.lwWarm}, ${t.markSet(j + 1)}',
      excludeSemantics: true,
      onTap: tick,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tick,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: st.done
                ? Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(color: kBib, shape: BoxShape.circle),
                    child: const Icon(PhosphorIconsBold.check, size: 18, color: kInk),
                  )
                : Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: st.half ? gc.go : gc.textSecondary, width: 2),
                    ),
                    child: st.half
                        ? ClipOval(
                            child: FractionallySizedBox(
                              alignment: AlignmentDirectional.centerStart,
                              widthFactor: 0.5,
                              child: ColoredBox(color: gc.go),
                            ),
                          )
                        : null,
                  ),
          ),
        ),
      ),
    );
  }

  bool _holdable(SessionSet st) => !fit.session!.manual && fit.runsClock(fit.session!.exercises[exIdx].id) && (st.sec ?? 30) > 0;

  Widget _holdButton(GymColors gc, int j) {
    final live = fit.holding && fit.holdEx == exIdx && fit.holdSet == j;
    void go() => live ? fit.stopHold() : fit.startHoldAt(exIdx, j);
    return Semantics(
      button: true,
      label: live ? t.stopLabel : t.holdLabel,
      excludeSemantics: true,
      onTap: go,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: go,
        child: SizedBox(
          width: 48,
          height: 48,
          child: Center(
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: live ? gc.bgRaised2 : gc.go, shape: BoxShape.circle),
              child: Icon(live ? PhosphorIconsFill.stop : PhosphorIconsFill.play, size: 15, color: live ? gc.text : gc.onGo),
            ),
          ),
        ),
      ),
    );
  }
}

class EffortPill extends StatelessWidget {
  const EffortPill(this.exIdx, this.j, {super.key, this.locked = false, this.onSheet = false});

  final int exIdx;
  final int j;
  final bool locked;
  final bool onSheet;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final sets = fit.session!.exercises[exIdx].sets;
    final st = sets[j];
    final rpe = st.rpe;
    final asks = st.done && st.counts && rpe == null && sets.lastIndexWhere((x) => x.done) == j;
    final name = fit.usesRir ? 'RIR' : 'RPE';
    final value = rpe == null ? null : fmt(fit.usesRir ? 10 - rpe : rpe);
    final soft = onSheet ? gc.textSecondary : kTartanSoft;
    void go() => editEffort(context, exIdx, j);
    return Semantics(
      button: true,
      label: name,
      value: value,
      excludeSemantics: true,
      onTap: locked ? null : go,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: locked ? null : go,
        child: SizedBox(
          height: 44,
          child: Center(
            widthFactor: 1,
            child: Container(
              constraints: const BoxConstraints(minWidth: 44, minHeight: 34),
              padding: const EdgeInsets.symmetric(horizontal: 9),
              decoration: BoxDecoration(
                color: value == null ? null : (onSheet ? gc.bgRaised2 : kTartan),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: asks ? kBib : (value == null ? soft.withValues(alpha: 0.5) : Colors.transparent), width: asks ? 2 : 1.2),
              ),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(value == null ? name : '$name $value',
                    maxLines: 1,
                    style: AppTheme.f(13, weight: FontWeight.w700, color: value == null && !asks ? soft : (onSheet ? gc.text : Colors.white))),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SetEditor extends StatelessWidget {
  const _SetEditor(this.exIdx, this.j, {required this.open, this.circle});

  final int exIdx;
  final int j;
  final bool open;
  final Widget? circle;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final s = fit.session!;
    final ex = s.exercises[exIdx];
    final st = ex.sets[j];
    final word = st.done ? fit.recordWord(exIdx, j) : null;
    final more = st.done || fit.hintFor(exIdx) != null ? null : fit.closeToRecord(exIdx, j);
    final prev = s.manual ? fit.previousFor(exIdx, j) : null;
    final note = st.note.trim();
    final bar = barLine(ex.id, st.weight);
    final effort = showsEffort(ex.id);
    final lines = <Widget>[
      if (bar != null)
        _line(gc, barIsMachine(ex.id) ? LookIcons.plate : LookIcons.barbell, bar,
            said: '$bar. ${barIsMachine(ex.id) ? t.barTitleMachine : t.barTitle}',
            onTap: () => showBarSheet(context, ex.id, kg: () => st.weight)),
      if (st.kind != SetKind.normal) _line(gc, null, setKindLabel(st.kind), color: setKindColor(gc, st.kind)),
      if (st.half && !st.done) _line(gc, LookIcons.swap, t.lwHalf),
      if (st.goal != null && !st.done) _line(gc, LookIcons.target, t.lwGoal(st.goal!)),
      if (word != null)
        _line(gc, LookIcons.medal,
            ex.machine.isEmpty ? recordText(word, st.weakReps) : t.machineOn(recordText(word, st.weakReps), fit.machineName(ex.machine))),
      if (more != null) _line(gc, LookIcons.medal, t.recClose(more)),
      if (note.isNotEmpty) _line(gc, LookIcons.journal, note, onTap: () => showSetSheet(context, exIdx, j)),
      if (prev != null)
        _line(gc, LookIcons.history, '${t.lwLast(setWords(ex.id, prev.main, short: true))}${saysBarIncluded(ex.id, prev.weight) ? '. ${t.barIncluded}' : ''}',
            said: '${t.lwLast(setWords(ex.id, prev.main))}. ${t.usePrevious}', onTap: () {
          HapticFeedback.selectionClick();
          fit.copyPreviousSet(exIdx, j);
        }),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        _Steps(_steps(context, ex, st)),
        for (var p = 0; p < st.parts.length; p++) _part(context, gc, ex, st, p),
        for (final line in lines.take(math.max(0, lines.length - 1))) line,
        if (lines.isNotEmpty || effort || circle != null)
          Row(children: [
            Expanded(
              child: lines.isNotEmpty
                  ? lines.last
                  : open && circle != null
                      ? LaneLink(t.lwFold, onTap: () => LanePick.instance.close(ex))
                      : const SizedBox.shrink(),
            ),
            if (effort) ...[const SizedBox(width: 4), EffortPill(exIdx, j, onSheet: true)],
            if (circle != null) ...[const SizedBox(width: 4), circle!],
          ])
        else
          const SizedBox(height: 6),
        if (open && circle != null && lines.isNotEmpty) LaneLink(t.lwFold, onTap: () => LanePick.instance.close(ex)),
        if (open && circle == null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(children: [
              if (st.done)
                Flexible(
                  child: LaneLink(t.lwNotYet, onTap: () {
                    LanePick.instance.close(ex);
                    fit.tapSet(exIdx, j);
                  }),
                ),
              const Spacer(),
              LaneLink(t.lwFold, onTap: () => LanePick.instance.close(ex)),
            ]),
          ),
      ]),
    );
  }

  Widget _line(GymColors gc, LookIconData? icon, String text, {Color? color, String? said, VoidCallback? onTap}) {
    final row = Container(
      constraints: BoxConstraints(minHeight: onTap == null ? 26 : 44),
      alignment: AlignmentDirectional.centerStart,
      child: Row(children: [
        if (icon != null) ...[LookIcon(icon, size: 21, color: gc.textSecondary), const SizedBox(width: 8)],
        Flexible(child: Text(text, style: AppTheme.f(14, weight: FontWeight.w600, color: color ?? gc.text, height: 1.25))),
        if (onTap != null) ...[const SizedBox(width: 5), Icon(PhosphorIconsRegular.caretRight, size: 13, color: gc.textSecondary)],
      ]),
    );
    if (onTap == null) return row;
    return Semantics(
      button: true,
      label: said ?? text,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: row),
    );
  }

  Widget _part(BuildContext context, GymColors gc, SessionExercise ex, SessionSet st, int p) {
    final part = st.parts[p];
    final id = ex.id;
    final plated = fit.showsPlates(id, part.weight);
    void remove() {
      final undo = fit.removePart(exIdx, j, p);
      if (undo == null) return;
      HapticFeedback.selectionClick();
      showNotchToast(context, t.partRemoved,
          icon: PhosphorIconsFill.trash, accent: gc.danger, action: t.undo, onTap: undo, duration: const Duration(milliseconds: 3200));
    }

    return Semantics(
      container: true,
      label: t.partGroup(setNo(ex, j), p + 1),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text(t.partThen, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary))),
          Semantics(
            button: true,
            label: t.removePart,
            excludeSemantics: true,
            onTap: remove,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: remove,
              child: SizedBox(width: 48, height: 44, child: Icon(PhosphorIconsRegular.x, size: 18, color: gc.textSecondary)),
            ),
          ),
        ]),
        _Steps([
          (
            _step(
              '${part.reps}',
              st.repsR != null ? t.lwUnitSide : t.lwUnitReps,
              t.repsTitle.toLowerCase(),
              () => fit.setPart(exIdx, j, p, reps: part.reps - 1),
              () => fit.setPart(exIdx, j, p, reps: part.reps + 1),
              () => _ruler(context,
                  title: st.repsR != null ? t.partEachSide : t.repsTitle,
                  value: part.reps.toDouble(),
                  max: 100,
                  step: 1,
                  majorEvery: 5,
                  typeFirst: true,
                  onSave: (v) => fit.setPart(exIdx, j, p, reps: v.round())),
            ),
            '88',
          ),
          (
            _step(
              fit.weightValueFor(id, fit.typedKg(id, part.weight)),
              fit.showsPlates(id, part.weight) ? platesUnit(id) : fit.unitsFor(id),
              t.weightLabel.toLowerCase(),
              () => fit.setPart(exIdx, j, p, kg: fit.lessKg(id, part.weight)),
              () => fit.bumpPartWeight(exIdx, j, p, 1),
              () => _ruler(context,
                  title: plated ? platesTitle(id) : t.weightTitle(fit.unitsFor(id).toUpperCase()),
                  value: fit.toShownFor(id, fit.typedKg(id, part.weight)),
                  max: fit.isLbFor(id) ? 1540 : 700,
                  step: fit.rulerStepFor(id),
                  majorEvery: 10,
                  unit: fit.unitsFor(id),
                  typedDecimals: true,
                  typeFirst: true, onSave: (v) {
                final kg = fit.wholeKg(id, fit.fromShownFor(id, v), plates: plated);
                fit.setPart(exIdx, j, p, kg: kg);
                final got = st.parts.elementAtOrNull(p)?.weight ?? kg;
                if ((got - kg).abs() < 0.01 || !context.mounted) return;
                final most = ltr('${fit.weightValueFor(id, got)} ${fit.unitsFor(id)}');
                showNotchToast(context, fit.isAssisted(id) ? t.partCappedHelp(most) : t.partCapped(most),
                    icon: PhosphorIconsRegular.info, accent: gc.accent);
              }),
            ),
            _roomy(ex),
          ),
        ]),
      ]),
    );
  }

  static String _roomy(SessionExercise ex) {
    final shown = [for (final s in ex.sets) fit.weightValueFor(ex.id, s.weight)];
    final whole = shown.map((v) => v.split('.').first.length).fold(2, math.max);
    final split = shown.any((v) => v.contains('.')) || fit.weightStepFor(ex.id) % 1 != 0;
    return '8' * whole + (split ? '.5' : '');
  }

  LaneStepper _step(String value, String unit, String? what, VoidCallback less, VoidCallback more, VoidCallback type) => LaneStepper(
        value: value,
        unit: unit,
        less: what == null ? t.decrease : t.stepLess(what),
        more: what == null ? t.increase : t.stepMore(what),
        onLess: less,
        onMore: more,
        onType: type,
      );

  List<(LaneStepper, String)> _steps(BuildContext context, SessionExercise ex, SessionSet st) {
    final id = ex.id;
    final mode = fit.modeOf(id);
    final cardio = mode == 'cardio';
    final plated = fit.showsPlates(id, st.weight);
    (LaneStepper, String) reps(String title, String unit, int value, void Function(int) bump, void Function(int) save) => (
          _step(
            '$value',
            unit,
            title.toLowerCase(),
            () => bump(-1),
            () => bump(1),
            () => _ruler(context,
                title: title, value: value.toDouble(), max: 100, step: 1, majorEvery: 5, typeFirst: true, onSave: (v) => save(v.round())),
          ),
          '88',
        );
    final weight = (
      _step(
        fit.weightValueFor(id, fit.typedKg(id, st.weight)),
        plated ? platesUnit(id) : fit.unitsFor(id),
        t.weightLabel.toLowerCase(),
        () => fit.setSessionWeight(exIdx, j, fit.lessKg(id, st.weight)),
        () => fit.bumpSessionWeight(exIdx, j, 1),
        () => _ruler(
          context,
          title: plated ? platesTitle(id) : t.weightTitle(fit.unitsFor(id).toUpperCase()),
          value: fit.toShownFor(id, fit.typedKg(id, st.weight)),
          max: fit.isLbFor(id) ? 1540 : 700,
          step: fit.rulerStepFor(id),
          majorEvery: 10,
          unit: fit.unitsFor(id),
          typedDecimals: true,
          typeFirst: true,
          units: [
            RulerUnit('kg', max: 700, step: fit.rulerStepIn(false), toBase: (v) => v, fromBase: (v) => v),
            RulerUnit('lb', max: 1540, step: fit.rulerStepIn(true), toBase: fit.lbToKg, fromBase: fit.kgToLb),
          ],
          onUnit: (u) => fit.setExerciseUnits(id, u),
          onSave: (v) => fit.setSessionWeight(exIdx, j, fit.wholeKg(id, fit.fromShownFor(id, v), plates: plated)),
        ),
      ),
      _roomy(ex),
    );
    final time = (
      _step(
        durationLabel(st.sec ?? 0),
        fit.eachSideIn(ex) ? t.lwUnitSide : t.lwUnitTime,
        t.lwUnitTime,
        () => fit.bumpSessionSeconds(exIdx, j, cardio ? -60 : -15),
        () => fit.bumpSessionSeconds(exIdx, j, cardio ? 60 : 15),
        () => cardio
            ? _ruler(context,
                title: t.timeMinutesTitle,
                value: ((st.sec ?? 0) / 60).roundToDouble(),
                max: 300,
                step: 1,
                majorEvery: 5,
                unit: 'min',
                onSave: (v) => fit.setSessionSeconds(exIdx, j, (v * 60).round()))
            : _ruler(context,
                title: t.timeSecondsTitle,
                value: (st.sec ?? 0).toDouble(),
                max: 3600,
                step: 5,
                majorEvery: 6,
                format: (v) => clockLabel(v.round()),
                onSave: (v) => fit.setSessionSeconds(exIdx, j, v.round())),
      ),
      cardio ? '88:88' : '8:88',
    );
    final distance = (
      _step(
        fit.distanceValueFor(id, st.km ?? 0),
        fit.distanceUnitFor(id),
        null,
        () => fit.bumpSessionDistance(exIdx, j, -1),
        () => fit.bumpSessionDistance(exIdx, j, 1),
        () => _ruler(context,
            title: t.distanceTitle(fit.distanceUnitFor(id)),
            value: fit.toDisplayKmFor(id, st.km ?? 0),
            max: 100,
            step: 0.1,
            majorEvery: 10,
            unit: fit.distanceUnitFor(id),
            onSave: (v) => fit.setSessionDistanceShown(exIdx, j, v)),
      ),
      '88.8',
    );
    final only = fit.isRepsOnly(id);
    void bump(int d) => fit.bumpSessionReps(exIdx, j, d);
    void save(int v) => fit.setSessionReps(exIdx, j, v);
    return switch (mode) {
      'cardio' => [if (!kNoDistance.contains(id) || (st.km ?? 0) > 0) distance, time],
      'time' => [time, if (!only) weight],
      _ => [
          if (fit.sidedRepsIn(ex)) ...[
            reps(t.repsLeftTitle, t.lwUnitLeft, st.reps, bump, save),
            reps(t.repsRightTitle, t.lwUnitRight, st.repsR ?? st.reps, (d) => fit.bumpSessionRepsRight(exIdx, j, d),
                (v) => fit.setSessionRepsRight(exIdx, j, v)),
          ] else
            reps(t.repsTitle, t.lwUnitReps, st.reps, bump, save),
          if (!only) weight,
        ],
    };
  }
}

Future<void> _ruler(
  BuildContext context, {
  required String title,
  required double value,
  required double max,
  required double step,
  required void Function(double) onSave,
  int majorEvery = 10,
  String unit = '',
  String Function(double)? format,
  bool typedDecimals = false,
  bool typeFirst = false,
  List<RulerUnit> units = const [],
  ValueChanged<String>? onUnit,
}) async {
  final v = await askRuler(context,
      units: units,
      onUnit: onUnit,
      title: title,
      value: value,
      min: 0,
      max: max,
      step: step,
      unit: unit,
      majorEvery: majorEvery,
      format: format,
      tickLabel: format,
      typedDecimals: typedDecimals,
      typeFirst: typeFirst);
  if (v != null) onSave(v);
}

class _Steps extends StatelessWidget {
  const _Steps(this.steps);

  final List<(LaneStepper, String)> steps;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        const gap = 8.0;
        final base = DefaultTextStyle.of(context).style.merge(AppTheme.d(26, weight: FontWeight.w800));
        double wide(String text) {
          final p = TextPainter(text: TextSpan(text: text, style: base), textDirection: TextDirection.ltr)..layout();
          final w = p.width;
          p.dispose();
          return w;
        }

        final room = (box.maxWidth - gap) / 2 - 100;
        bool beside(int i) =>
            !lookBig(context) && i + 1 < steps.length && [steps[i], steps[i + 1]].every((s) => wide(s.$2) * 0.66 <= room);
        final rows = <Widget>[];
        for (var i = 0; i < steps.length; i++) {
          if (rows.isNotEmpty) rows.add(const SizedBox(height: 6));
          if (beside(i)) {
            rows.add(Row(children: [Expanded(child: steps[i].$1), const SizedBox(width: gap), Expanded(child: steps[i + 1].$1)]));
            i++;
          } else {
            rows.add(steps[i].$1);
          }
        }
        return Column(mainAxisSize: MainAxisSize.min, children: rows);
      });
}

class LaneLink extends StatelessWidget {
  const LaneLink(this.label, {super.key, required this.onTap, this.said, this.color});

  final String label;
  final String? said;
  final Color? color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: said ?? label,
        excludeSemantics: true,
        onTap: onTap,
        child: Pressable(
          scale: 0.96,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            child: Align(
              widthFactor: 1,
              heightFactor: 1,
              alignment: AlignmentDirectional.centerStart,
              child: Text(label, style: AppTheme.f(15, weight: FontWeight.w700, color: color ?? context.gc.accent, height: 1.25)),
            ),
          ),
        ),
      );
}
