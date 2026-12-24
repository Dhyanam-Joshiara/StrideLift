import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/next_set_advice.dart';
import '../screens/wellness_screen.dart' show MoodPicker, hoursText, sleepWord;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_history_sheet.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

String hintWeight(String id, double kg) {
  if (fit.isAssisted(id)) return t.hintHelp(ltr('${fit.weightValueFor(id, kg)} ${fit.unitsFor(id)}'));
  return kg <= 0 ? t.hintNoWeight : ltr('${fit.weightValueFor(id, kg)} ${fit.unitsFor(id)}');
}

String hintLastText(String id) {
  final all = [for (final s in fit.lastSetsFor(id)) if (s.counts) s.main];
  final first = all.first;
  final same = all.every((s) => s.reps == first.reps && s.weight == first.weight);
  if (same && first.weight > 0 && !fit.isRepsOnly(id)) return t.hintLastSets(hintWeight(id, first.weight), all.length, first.reps);
  return fit.lastWordsFor(id) ?? '';
}

String hintSentence(String id, NextSetAdvice a) {
  final base = hintWeight(id, a.base);
  final body = fit.isRepsOnly(id);
  final first = a.sets.first;
  return switch (a.kind) {
    AdviceKind.firstUp when a.sets.length == 1 => t.hintOnlyUp(hintWeight(id, first.kg), first.reps),
    AdviceKind.firstUp => t.hintFirstUp(hintWeight(id, first.kg), first.reps, hintWeight(id, a.sets[1].kg)),
    AdviceKind.allUp => t.hintAllUp(hintWeight(id, first.kg), first.reps),
    AdviceKind.moreReps => body ? t.hintMoreRepsBody : t.hintMoreReps(base),
    AdviceKind.same when fit.hasProgress(id) => body || fit.nextTarget(id)?.weightKg == a.base ? t.hintRuleSameReps : t.hintRuleSame(base),
    AdviceKind.same => t.hintSame,
    AdviceKind.lighter when a.fewerReps => body ? t.hintFewerBody : t.hintFewer,
    AdviceKind.lighter => t.hintLighter(hintWeight(id, first.kg)),
    AdviceKind.back when a.fewerReps => t.hintBackReps,
    AdviceKind.back => t.hintBack(hintWeight(id, first.kg)),
  };
}

String hintFactText(String id, NextSetAdvice a, AdviceFact f) {
  final n = f.b.round();
  final muscle = muscleLabel(fit.exerciseById(id)?.primary ?? '');
  final slept = hoursText(f.a), usual = hoursText(f.b);
  return switch (f.kind) {
    AdviceFactKind.allReps => t.factAllReps(f.a.round()),
    AdviceFactKind.roomLeft => t.factRoomLeft,
    AdviceFactKind.notAllReps => t.factNotAllReps(f.a.round()),
    AdviceFactKind.tryWorked => t.factTryWorked(hintWeight(id, f.a), n),
    AdviceFactKind.tryAgain => t.factTryAgain(hintWeight(id, f.a), n),
    AdviceFactKind.twoTries => t.factTwoTries(hintWeight(id, f.a)),
    AdviceFactKind.bigStep => a.kind == AdviceKind.firstUp ? t.factBigStep(f.a.round()) : t.factBigStepReps(f.a.round()),
    AdviceFactKind.noStep => t.factNoStep,
    AdviceFactKind.sleptLess => !fit.knowsUsualSleep
        ? t.factSleptLessNoUsual(slept)
        : fit.nightsKnown > 1
            ? t.factSleptLessAvg(slept, usual)
            : t.factSleptLess(slept, usual),
    AdviceFactKind.sleptFine => t.factSleptFine(slept),
    AdviceFactKind.badNight => t.factBadNight(sleepWord(f.a.round())),
    AdviceFactKind.lowEnergy => t.factLowEnergy,
    AdviceFactKind.goodEnergy => t.factGoodEnergy,
    AdviceFactKind.lowMood => t.factLowMood,
    AdviceFactKind.goodMood => t.factGoodMood,
    AdviceFactKind.feltTired => t.factFeltTired,
    AdviceFactKind.muscleTired => t.factMuscleTired(muscle),
    AdviceFactKind.muscleRested => t.factMuscleRested(f.a.round(), muscle),
    AdviceFactKind.legsBusy => t.factLegsBusy,
    AdviceFactKind.losingFast => t.factLosingFast,
    AdviceFactKind.ateLittle => t.factAteLittle,
    AdviceFactKind.breakLong => t.factBreakLong(f.a.round()),
    AdviceFactKind.liftLongAgo => t.factLiftLongAgo(f.a.round()),
    AdviceFactKind.later => t.factLater,
    AdviceFactKind.offSick => t.factOffSick,
    AdviceFactKind.offInjury => t.factOffInjury,
    AdviceFactKind.planSteady => t.factPlanSteady,
    AdviceFactKind.painNote => t.factPainNote,
  };
}

class WeightHintCard extends StatelessWidget {
  const WeightHintCard(this.exIdx, {super.key, this.flat = false});

  final int exIdx;
  final bool flat;

  static bool shows(int exIdx) => fit.asksEnergyAt(exIdx) || fit.hintFor(exIdx) != null;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final advice = fit.hintFor(exIdx);
    final asks = fit.asksEnergyAt(exIdx);
    if (advice == null && !asks) return const SizedBox.shrink();
    return Container(
      padding: EdgeInsets.fromLTRB(16, advice == null ? 6 : 14, 16, asks ? 6 : 4),
      decoration: BoxDecoration(color: flat ? gc.bgRaised2 : gc.bgRaised, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        if (advice != null) ..._hint(context, gc, advice),
        if (advice != null && asks) Container(height: 1, color: gc.border),
        if (asks) ...[
          Row(children: [
            Expanded(child: Text(t.hintEnergyAsk, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text))),
            LinkButton(t.hintEnergySkip, color: gc.textSecondary, size: 12.5, onTap: () => fit.setSessionEnergy(null)),
          ]),
          MoodPicker(value: null, onPick: fit.setSessionEnergy),
        ],
      ]),
    );
  }

  List<Widget> _hint(BuildContext context, GymColors gc, NextSetAdvice advice) {
    final id = fit.session!.exercises[exIdx].id;
    final changes = fit.hintChanges(exIdx, advice);
    return [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(PhosphorIconsRegular.lightbulb, size: 18, color: gc.accent),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.hintLast(hintLastText(id)),
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            const SizedBox(height: 3),
            Text(hintSentence(id, advice), style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
            if (advice.reason case final why?) ...[
              const SizedBox(height: 3),
              Text(hintFactText(id, advice, why),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            ],
          ]),
        ),
      ]),
      const SizedBox(height: 6),
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          if (changes) ...[
            _button(gc, t.hintUse, () => _use(context, gc), strong: true),
            const SizedBox(width: 6),
          ],
          _button(gc, changes ? t.hintNotToday : t.hintOk, () => fit.hideHint(exIdx), strong: !changes),
          const SizedBox(width: 6),
          _button(gc, t.hintWhy, () => showWeightHintWhy(context, id, advice)),
        ]),
      ),
    ];
  }

  Widget _button(GymColors gc, String label, VoidCallback onTap, {bool strong = false}) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.96,
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            color: Colors.transparent,
            alignment: Alignment.center,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: strong ? 16 : 8, vertical: 8),
              decoration: BoxDecoration(color: strong ? gc.accentSoft : null, borderRadius: BorderRadius.circular(100)),
              child: Text(label,
                  maxLines: 1,
                  style: AppTheme.f(13, weight: strong ? FontWeight.w800 : FontWeight.w700, color: strong ? gc.accent : gc.textSecondary)),
            ),
          ),
        ),
      );

  void _use(BuildContext context, GymColors gc) {
    final undo = fit.useHint(exIdx);
    if (undo == null) return;
    HapticFeedback.selectionClick();
    showNotchToast(context, t.hintUsed,
        icon: PhosphorIconsFill.check, accent: gc.sage, action: t.undo, onTap: undo, duration: const Duration(seconds: 5));
  }
}

void showWeightHintWhy(BuildContext context, String id, NextSetAdvice advice) {
  final gc = context.gc;
  final unknown = [
    for (final u in advice.unknown)
      switch (u) {
        Unknown.sleep => t.hintUnknownSleep,
        Unknown.energy => t.hintUnknownEnergy,
        Unknown.food => t.hintUnknownFood,
        Unknown.bodyWeight => t.hintUnknownWeight,
      },
  ];
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => Container(
      padding: sheetPad(sheet),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.85),
      decoration: sheetDecoration(gc),
      child: SheetScroll(
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(t.hintWhyTitle, subtitle: hintSentence(id, advice)),
          const SizedBox(height: 16),
          for (final line in [t.hintLast(hintLastText(id)), for (final f in advice.facts) hintFactText(id, advice, f)])
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: Container(width: 5, height: 5, decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle)),
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(line, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.35))),
              ]),
            ),
          if (unknown.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(t.hintUnknown(unknown.join(', ')),
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ],
          const SizedBox(height: 10),
          Text(t.hintWhyFoot, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          const SizedBox(height: 14),
          PrimaryButton(label: t.done, onTap: () => Navigator.pop(sheet)),
          Center(
            child: LinkButton(sentenceCase(t.history), onTap: () {
              Navigator.pop(sheet);
              showExerciseHistorySheet(context, id);
            }),
          ),
          Center(
            child: LinkButton(t.hintTurnOff, color: gc.textSecondary, onTap: () {
              Navigator.pop(sheet);
              if (fit.weightHints) fit.toggleWeightHints();
              showNotchToast(context, t.hintsOffToast,
                  subtitle: t.hintsOffToastSub,
                  icon: PhosphorIconsFill.lightbulb,
                  accent: gc.accent,
                  action: t.undo,
                  onTap: fit.toggleWeightHints,
                  duration: const Duration(seconds: 5));
            }),
          ),
        ]),
      ),
    ),
  );
}
