import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/next_set_advice.dart';
import '../screens/session_screen.dart' show showSwapExerciseSheet;
import '../screens/wellness_screen.dart' show MoodPicker, hoursText, sleepWord;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_history_sheet.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'ui_kit.dart';
import 'workout/bar_words.dart';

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
    AdviceKind.pain => t.hintPain,
    AdviceKind.firstUp when a.sets.length > 1 && a.mixed => t.hintFirstUpMixed(hintWeight(id, first.kg), first.reps),
    AdviceKind.firstUp when a.sets.length == 1 => t.hintOnlyUp(hintWeight(id, first.kg), first.reps),
    AdviceKind.firstUp => t.hintFirstUp(hintWeight(id, first.kg), first.reps, hintWeight(id, a.sets[1].kg)),
    AdviceKind.allUp => t.hintAllUp(hintWeight(id, first.kg), first.reps),
    AdviceKind.moreReps when body => t.hintMoreRepsBody,
    AdviceKind.moreReps => a.mixed ? t.hintMoreRepsMixed : t.hintMoreReps(base),
    AdviceKind.same when fit.hasProgress(id) => body || a.mixed || fit.nextTarget(id)?.weightKg == a.base ? t.hintRuleSameReps : t.hintRuleSame(base),
    AdviceKind.same => t.hintSame,
    AdviceKind.lighter when a.fewerReps => body ? t.hintFewerBody : t.hintFewer,
    AdviceKind.lighter => a.mixed ? t.hintLighterMixed : t.hintLighter(hintWeight(id, first.kg)),
    AdviceKind.back when a.fewerReps => t.hintBackReps,
    AdviceKind.back => a.mixed ? t.hintBackMixed : t.hintBack(hintWeight(id, first.kg)),
  };
}

String hintShort(String id, NextSetAdvice a) {
  final first = a.sets.first;
  final kg = hintWeight(id, first.kg);
  return switch (a.kind) {
    AdviceKind.pain => t.hintShortPain,
    AdviceKind.firstUp when a.sets.length > 1 && !a.mixed => t.hintShortFirst(kg, first.reps, hintWeight(id, a.sets[1].kg)),
    AdviceKind.firstUp => t.hintShortSet(kg, first.reps),
    AdviceKind.allUp => t.hintShortAll(kg, first.reps),
    AdviceKind.moreReps => t.hintShortReps,
    AdviceKind.same => t.hintShortSame,
    AdviceKind.lighter when a.fewerReps => t.hintShortFewer,
    AdviceKind.lighter => a.mixed ? t.hintShortLighterMixed : t.hintShortLighter(kg),
    AdviceKind.back => a.fewerReps || a.mixed ? t.hintShortBackEasy : t.hintShortBack(kg),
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
    AdviceFactKind.tryShort => t.factTryShort(n, hintWeight(id, f.a)),
    AdviceFactKind.twoTries => t.factTwoTries(hintWeight(id, f.a)),
    AdviceFactKind.bigStep => a.kind == AdviceKind.firstUp ? t.factBigStep(f.a.round()) : t.factBigStepReps(f.a.round()),
    AdviceFactKind.noStep => t.factNoStep,
    AdviceFactKind.sleptLess => !fit.knowsUsualSleep
        ? t.factSleptLessNoUsual(slept)
        : fit.nightsKnown > 1 && f.a != fit.sleepHoursOn(todayDate())
            ? t.factSleptLessAvg(slept, usual)
            : t.factSleptLess(slept, usual),
    AdviceFactKind.sleptFine => t.factSleptFine(slept),
    AdviceFactKind.badNight => t.factBadNight(sleepWord(f.a.round())),
    AdviceFactKind.lowEnergy => f.b > 0 ? t.factLowEnergyBefore : t.factLowEnergy,
    AdviceFactKind.goodEnergy => f.b > 0 ? t.factGoodEnergyBefore : t.factGoodEnergy,
    AdviceFactKind.lowMood => f.b > 0 ? t.factLowMoodBefore : t.factLowMood,
    AdviceFactKind.goodMood => f.b > 0 ? t.factGoodMoodBefore : t.factGoodMood,
    AdviceFactKind.feltTired => t.factFeltTired,
    AdviceFactKind.muscleTired => fit.saidFor(fit.exerciseById(id)?.primary ?? '') != null ? t.factMuscleSaid(muscle) : t.factMuscleTired(muscle),
    AdviceFactKind.muscleRested => t.factMuscleRested(f.a.round(), muscle),
    AdviceFactKind.legsBusy => t.factLegsBusy,
    AdviceFactKind.hardRow => t.factHardRow(f.a.round()),
    AdviceFactKind.hardWeek => t.factHardWeek,
    AdviceFactKind.losingFast => t.factLosingFast,
    AdviceFactKind.ateLittle => t.factAteLittle,
    AdviceFactKind.breakLong => t.factBreakLong(f.a.round()),
    AdviceFactKind.liftLongAgo => t.factLiftLongAgo(f.a.round()),
    AdviceFactKind.later => t.factLater,
    AdviceFactKind.offSick => t.factOffSick,
    AdviceFactKind.offInjury => t.factOffInjury,
    AdviceFactKind.planSteady => t.factPlanSteady,
    AdviceFactKind.painNote => t.factPainNote,
    AdviceFactKind.habits => t.factHabits,
  };
}

class WeightHintCard extends StatelessWidget {
  const WeightHintCard(this.exIdx, {super.key, this.flat = false, this.slim = false});

  final int exIdx;
  final bool flat;
  final bool slim;

  static bool shows(int exIdx) => fit.hintFor(exIdx) != null;

  static bool folded(int exIdx) => fit.usedHintFor(exIdx) != null;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final id = fit.session!.exercises[exIdx].id;
    final advice = fit.hintFor(exIdx);
    final color = flat ? gc.bgRaised2 : gc.bgRaised;
    if (slim || advice == null) {
      final line = advice ?? fit.usedHintFor(exIdx);
      if (line == null) return const SizedBox.shrink();
      return SlimRow(
        icon: _icon(line),
        tint: line.kind == AdviceKind.pain ? gc.warn : gc.accent,
        text: hintShort(id, line),
        semantic: '${hintSentence(id, line)} ${t.hintWhy}',
        color: color,
        onTap: () => showHintSheet(context, exIdx),
      );
    }
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: _hint(context, gc, id, advice)),
    );
  }

  List<Widget> _hint(BuildContext context, GymColors gc, String id, NextSetAdvice advice) {
    final changes = fit.hintChanges(exIdx, advice);
    final pain = advice.kind == AdviceKind.pain;
    return [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(_icon(advice), size: 18, color: pain ? gc.warn : gc.accent),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (!pain) ...[
              Text([t.hintLast(hintLastText(id)), if (saysBarIncluded(id, advice.base)) '${t.barIncluded}.'].join(' '),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              const SizedBox(height: 3),
            ],
            Text(hintSentence(id, advice), style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
            if (advice.reason case final why? when !pain) ...[
              const SizedBox(height: 3),
              Text(hintFactText(id, advice, why),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            ],
          ]),
        ),
      ]),
      const SizedBox(height: 4),
      Wrap(spacing: 6, children: [
        if (pain) ...[
          if (changes) _button(gc, advice.fewerReps ? t.hintDoFewer : t.hintGoLighter, () => useHintFrom(context, exIdx), strong: true),
          _button(gc, t.swapShort, () => showSwapExerciseSheet(context, exIdx), strong: true),
          _button(gc, t.hintOk, () => fit.hideHint(exIdx)),
        ] else ...[
          if (changes) _button(gc, t.hintUse, () => useHintFrom(context, exIdx), strong: true),
          _button(gc, changes ? t.hintNotToday : t.hintOk, () => fit.hideHint(exIdx), strong: !changes),
          _button(gc, t.hintWhy, () => showHintSheet(context, exIdx)),
        ],
      ]),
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
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: strong ? 16 : 8, vertical: 8),
                decoration: BoxDecoration(color: strong ? gc.accentSoft : null, borderRadius: BorderRadius.circular(100)),
                child: Text(label,
                    maxLines: 1,
                    style: AppTheme.f(13, weight: strong ? FontWeight.w800 : FontWeight.w700, color: strong ? gc.accent : gc.textSecondary)),
              ),
            ),
          ),
        ),
      );
}

IconData _icon(NextSetAdvice a) => a.kind == AdviceKind.pain ? PhosphorIconsRegular.firstAid : PhosphorIconsRegular.lightbulb;

void useHintFrom(BuildContext context, int exIdx) {
  final undo = fit.useHint(exIdx);
  if (undo == null) return;
  HapticFeedback.selectionClick();
  showNotchToast(context, t.hintUsed,
      icon: PhosphorIconsFill.check, accent: context.gc.sage, action: t.undo, onTap: undo, duration: const Duration(seconds: 5));
}

class SlimRow extends StatelessWidget {
  const SlimRow({super.key, required this.icon, required this.text, required this.onTap, this.tint, this.color, this.semantic, this.cell = false, this.lines = 2, this.look});

  final IconData icon;
  final LookIconData? look;
  final String text;
  final String? semantic;
  final Color? tint;
  final Color? color;
  final bool cell;
  final int lines;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final style = AppTheme.f(cell ? 14 : 15, weight: FontWeight.w700, color: gc.text, height: 1.2);
    return Semantics(
      button: true,
      label: semantic ?? text,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.98,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: EdgeInsetsDirectional.fromSTEB(cell ? 10 : 14, 7, cell ? 8 : 12, 7),
          decoration: BoxDecoration(color: color ?? gc.bgRaised, borderRadius: BorderRadius.circular(cell ? 24 : 20)),
          child: Row(children: [
            if (look case final look?) LookIcon(look, size: 26, color: gc.text) else Icon(icon, size: cell ? 18 : 22, color: tint ?? gc.accent),
            SizedBox(width: cell ? 7 : 12),
            Expanded(child: cell ? FitText(text, style: style) : Text(text, maxLines: lines, overflow: TextOverflow.ellipsis, style: style)),
            if (!cell) ...[
              const SizedBox(width: 6),
              Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textSecondary),
            ],
          ]),
        ),
      ),
    );
  }
}

void showEnergySheet(BuildContext context) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) {
        void pick(int? v) {
          Navigator.pop(sheet);
          fit.setSessionEnergy(v);
        }

        return AppSheet(children: [
          SheetTitle(t.hintEnergyAsk),
          const SizedBox(height: 12),
          MoodPicker(value: null, onPick: pick),
          Center(child: LinkButton(t.hintEnergySkip, color: context.gc.textSecondary, onTap: () => pick(null))),
        ]);
      },
    );

void showHintSheet(BuildContext context, int exIdx) {
  final e = fit.session?.exercises.elementAtOrNull(exIdx);
  if (e == null) return;
  final session = fit.session;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => ListenableBuilder(
      listenable: fit,
      builder: (sheet, _) {
        final here = identical(session, fit.session) && identical(fit.session?.exercises.elementAtOrNull(exIdx), e);
        return _HintSheet(page: context, exIdx: here ? exIdx : null, id: e.id);
      },
    ),
  );
}

class _HintSheet extends StatelessWidget {
  const _HintSheet({required this.page, required this.exIdx, required this.id});

  final BuildContext page;
  final int? exIdx;
  final String id;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final at = exIdx;
    final live = at == null ? null : fit.hintFor(at);
    final advice = live ?? (at == null ? null : fit.usedHintFor(at));
    final asks = at != null && fit.asksEnergyAt(at);
    final pain = advice?.kind == AdviceKind.pain;
    final use = at != null && live != null && !pain && fit.hintChanges(at, live);
    void leave([VoidCallback? then]) {
      Navigator.pop(context);
      if (then != null && page.mounted) then();
    }

    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    return AppSheet(maxHeight: 0.85, children: [
      SheetTitle(pain ? t.catalogName(id, fit.exerciseById(id)?.name ?? '') : t.hintWhyTitle, subtitle: advice == null ? null : hintSentence(id, advice)),
      const SizedBox(height: 16),
      if (use) ...[
        PrimaryButton(label: t.hintUse, onTap: () => leave(() => useHintFrom(page, at))),
        Center(child: LinkButton(t.hintNotToday, color: gc.textSecondary, onTap: () => leave(() => fit.hideHint(at)))),
        const SizedBox(height: 6),
      ],
      if (advice != null && !pain) ...[
        for (final line in [
          t.hintLast(hintLastText(id)),
          for (final f in advice.facts) hintFactText(id, advice, f),
        ])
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
        if (_unknown(advice) case final list when list.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(t.hintUnknown(list.join(', ')), style: small),
        ],
      ],
      if (asks && !pain) ...[
        const SizedBox(height: 12),
        Text(t.hintEnergyAsk, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 4),
        MoodPicker(
            value: null,
            onPick: (v) {
              fit.setSessionEnergy(v);
              if (fit.hintFor(at) == null) Navigator.pop(context);
            }),
      ],
      if (advice != null && !pain) ...[
        const SizedBox(height: 10),
        Text(t.hintWhyFoot, style: small),
      ],
      const SizedBox(height: 14),
      if (live != null && pain) ...[
        if (fit.hintChanges(at!, live)) ...[
          PrimaryButton(label: live.fewerReps ? t.hintDoFewer : t.hintGoLighter, onTap: () => leave(() => useHintFrom(page, at))),
          const SizedBox(height: 10),
        ],
        GhostButton(
            label: t.swapExercise, icon: PhosphorIconsRegular.arrowsLeftRight, onTap: () => leave(() => showSwapExerciseSheet(page, at))),
        Center(child: LinkButton(t.hintOk, color: gc.textSecondary, onTap: () => leave(() => fit.hideHint(at)))),
      ] else if (live != null && !use)
        PrimaryButton(label: t.hintOk, onTap: () => leave(() => fit.hideHint(at!)))
      else if (!use)
        PrimaryButton(label: t.done, onTap: leave),
      if (advice != null) ...[
        Center(child: LinkButton(sentenceCase(t.history), onTap: () => leave(() => showExerciseHistorySheet(page, id)))),
        Center(
          child: LinkButton(t.hintTurnOff, color: gc.textSecondary, onTap: () => leave(() {
                if (fit.weightHints) fit.toggleWeightHints();
                showNotchToast(page, t.hintsOffToast,
                    subtitle: t.hintsOffToastSub,
                    icon: PhosphorIconsFill.lightbulb,
                    accent: gc.accent,
                    action: t.undo,
                    onTap: fit.toggleWeightHints,
                    duration: const Duration(seconds: 5));
              })),
        ),
      ],
    ]);
  }

  List<String> _unknown(NextSetAdvice advice) => [
        for (final u in advice.unknown)
          switch (u) {
            Unknown.sleep => t.hintUnknownSleep,
            Unknown.energy => t.hintUnknownEnergy,
            Unknown.food => t.hintUnknownFood,
            Unknown.bodyWeight => t.hintUnknownWeight,
          },
      ];
}
