import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/next_set_advice.dart';
import '../models/ready_score.dart';
import '../models/soreness.dart';
import '../models/split.dart';
import '../screens/split_screen.dart' show showDayPickSheet, startSport;
import '../screens/start_sheet.dart';
import '../screens/wellness_screen.dart' show hoursText, showSleepSheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'log_sheet.dart' show showMoodSheet;
import 'split_names.dart';
import 'ui_kit.dart';

String _list(List<String> names) =>
    names.length < 2 ? names.join() : t.partAnd(names.take(names.length - 1).join(', '), names.last);

String readyMuscles(List<String> muscles) {
  final groups = {for (final m in muscles) ?BodyGroup.of(m)};
  if (muscles.length < 3) return _list([for (final m in muscles) t.muscle(m).toLowerCase()]);
  return _list([for (final g in groups) t.soreGroup(g.name)]);
}

String _workName() {
  final split = fit.activeSplit;
  if (split != null) return splitDayTitle(split);
  final routine = fit.todayRoutine;
  if (routine != null && routine.exerciseIds.isNotEmpty) return fit.routineTitle(routine);
  return fit.firstWorkoutDue ? t.heroFirst : _list(fit.suggestedFocus.muscles.map(t.muscle).toList());
}

String readyTipText(ReadyScore r) {
  final plan = fit.readyWork.work;
  final open = plan == ReadyWork.open;
  return switch (r.tip) {
    ReadyTip.train => plan == ReadyWork.run
        ? t.rdTrainRun
        : open
        ? t.rdTrainOpen(_workName())
        : t.rdTrain(_workName()),
    ReadyTip.same when fit.sessions.isEmpty && plan != ReadyWork.sport => t.rdNew(_workName()),
    ReadyTip.same => plan == ReadyWork.sport
        ? t.rdSameSport(_workName())
        : open
        ? t.rdSameOpen(_workName())
        : t.rdSame(_workName()),
    ReadyTip.goEasyOn => t.rdEasyOn(readyMuscles(r.easyOn)),
    ReadyTip.careful => t.rdCareful,
    ReadyTip.comeBack => t.rdComeBack(_workName()),
    ReadyTip.lightWeek => t.rdLightWeek(_workName()),
    ReadyTip.lighter => plan == ReadyWork.sport ? t.rdLighterSport : t.rdLighter,
    ReadyTip.swap => t.rdSwap(readyMuscles(r.easyOn)),
    ReadyTip.runShort => t.rdRunShort,
    ReadyTip.runEasy => t.rdRunEasy,
    ReadyTip.freeDay => t.rdFree,
    ReadyTip.walk => t.rdWalk,
    ReadyTip.sick => t.rdSick,
    ReadyTip.fasting => t.rdFast,
  };
}

String readyShort(ReadyScore r) => switch (r.tip) {
      ReadyTip.train => fit.readyWork.work == ReadyWork.run ? t.rdShortRun : t.rdShortTrain,
      ReadyTip.same => fit.sessions.isEmpty ? t.rdShortNew : t.rdShortSame,
      ReadyTip.goEasyOn => t.rdShortEasyOn(readyMuscles(r.easyOn)),
      ReadyTip.careful => t.rdShortCareful,
      ReadyTip.comeBack => t.rdShortBack,
      ReadyTip.lightWeek => t.rdShortLightWeek,
      ReadyTip.lighter => t.rdShortLighter,
      ReadyTip.swap => t.rdShortSwap,
      ReadyTip.runShort => t.rdShortRunShort,
      ReadyTip.runEasy => t.rdShortRunEasy,
      ReadyTip.freeDay => t.rdShortFree,
      ReadyTip.walk => t.rdShortWalk,
      ReadyTip.sick => t.rdShortSick,
      ReadyTip.fasting => t.rdShortFast,
    };

String _noDot(String s) => s.endsWith('.') ? s.substring(0, s.length - 1) : s;

String _factText(AdviceFact f) {
  switch (f.kind) {
    case AdviceFactKind.sleptLess:
      final last = fit.sleepHoursOn(todayDate());
      return last != null && last <= f.b - kShortSleepBy
          ? fit.knowsUsualSleep
              ? t.rdWhyShort(hoursText(last), hoursText(f.b))
              : t.rdWhyShortOnly(hoursText(last))
          : t.rdWhyShortNights(hoursText(f.a));
    case AdviceFactKind.badNight:
      return t.rdWhyRough;
    case AdviceFactKind.lowEnergy || AdviceFactKind.lowMood:
      return f.b > 0 ? t.rdWhyLowBefore : t.rdWhyLow;
    case AdviceFactKind.feltTired:
      return t.rdWhyTired;
    case AdviceFactKind.hardRow:
      return t.rdWhyRow(f.a.round());
    case AdviceFactKind.hardWeek:
      return t.rdWhyWeek;
    case AdviceFactKind.habits:
      return t.rdWhyHabits;
    case AdviceFactKind.losingFast:
      return _noDot(t.factLosingFast);
    case AdviceFactKind.ateLittle:
      return _noDot(t.factAteLittle);
    case AdviceFactKind.offSick:
      return t.rdWhySickLately;
    case AdviceFactKind.offInjury:
      return t.rdWhyInjury;
    case AdviceFactKind.breakLong:
      return t.rdWhyBack(f.a.round());
    default:
      return '';
  }
}

String readyReasonText(ReadyReason r) => switch (r.why) {
      ReadyWhy.sick => t.rdWhySick,
      ReadyWhy.careful => t.rdWhyAnswer,
      ReadyWhy.pain => r.id.isEmpty ? t.rdWhyPainOnly : t.rdWhyPain(t.catalogName(r.id, fit.exerciseById(r.id)?.name ?? '')),
      ReadyWhy.fact => _factText(r.fact!),
      ReadyWhy.sore => t.rdWhySore(readyMuscles(r.muscles)),
      ReadyWhy.soreSaid => t.rdWhySaid(readyMuscles(r.muscles)),
      ReadyWhy.runLimit => t.rdWhyRunOver,
      ReadyWhy.runJump => t.rdWhyRunJump,
      ReadyWhy.goodSleep => t.rdWhyGoodSleep(hoursText(r.hours)),
      ReadyWhy.slept => t.rdWhySlept(hoursText(r.hours)),
      ReadyWhy.sleptBroken => t.rdWhyBroken(hoursText(r.hours)),
      ReadyWhy.goodMood => t.rdWhyGoodMood,
      ReadyWhy.okayMood => t.rdWhyOkayMood,
      ReadyWhy.rested => t.rdWhyRested,
      ReadyWhy.nearlyRested => t.rdWhyNearly,
      ReadyWhy.calmLoad => t.rdWhyCalm,
      ReadyWhy.fullLoad => t.rdWhyFull,
      ReadyWhy.fasting => t.rdWhyFast,
      ReadyWhy.habits => t.rdWhyHabits,
    };

String? readyAsk(ReadyScore r) {
  if (r.number != null) return null;
  if (r.missing.contains(ReadyPart.muscles)) return t.rdNeedWork;
  final sleep = r.missing.contains(ReadyPart.sleep), mood = r.missing.contains(ReadyPart.mood);
  return sleep && mood ? t.rdNeedOne : mood ? t.rdNeedMood : t.rdNeedSleep;
}

typedef ReadyAction = ({String label, IconData icon, void Function(BuildContext context) run});

void _startPlanned(BuildContext context) {
  final split = fit.activeSplit;
  final routine = fit.todayRoutine;
  if (split != null && split.muscles.isNotEmpty) {
    fit.startMuscles(split.muscles);
  } else if (split != null && split.sports.isNotEmpty) {
    startSport(context, split.sports.first);
  } else if (routine != null && routine.exerciseIds.isNotEmpty) {
    fit.startRoutine(routine);
  } else {
    fit.startSuggested();
  }
}

void _walk(BuildContext context) => startSport(context, 'outdoor-walk');

void _run(BuildContext context) => startSport(context, 'outdoor-run');

ReadyAction? readyMove() {
  final to = fit.moveTarget(fit.workPlannedOn(todayDate()), SplitDay.rest);
  if (to == null) return null;
  return (
    label: t.rdGoMove(t.weekday(to.weekday)),
    icon: PhosphorIconsRegular.calendarPlus,
    run: (context) {
      final undo = fit.planUndo();
      fit.swapToday(SplitDay.rest, planTo: to);
      showNotchToast(context, t.rdMoved(t.weekday(to.weekday)),
          icon: PhosphorIconsBold.check, accent: context.gc.sage, action: t.undo, onTap: undo);
    }
  );
}

ReadyAction? readyAction(ReadyScore r) {
  final sport = fit.readyWork.work == ReadyWork.sport;
  return switch (r.tip) {
    ReadyTip.fasting when fit.readyWork.work == ReadyWork.run => (label: t.rdGoRun, icon: PhosphorIconsRegular.personSimpleRun, run: _run),
    ReadyTip.lighter || ReadyTip.fasting when !sport => (
        label: t.rdGoLighter,
        icon: PhosphorIconsFill.play,
        run: (context) => fit.startLighter(() => _startPlanned(context))
      ),
    ReadyTip.swap => (label: t.rdGoSwap, icon: PhosphorIconsBold.swap, run: (context) => showDayPickSheet(context)),
    ReadyTip.runShort || ReadyTip.runEasy => (label: t.rdGoRun, icon: PhosphorIconsRegular.personSimpleRun, run: _run),
    ReadyTip.freeDay || ReadyTip.walk => (label: t.rdGoWalk, icon: PhosphorIconsRegular.personSimpleWalk, run: _walk),
    ReadyTip.sick => readyMove(),
    ReadyTip.careful => (label: t.rdGoStart, icon: PhosphorIconsFill.play, run: (context) => showStartSheet(context)),
    _ => (label: t.rdGoStart, icon: PhosphorIconsFill.play, run: _startPlanned),
  };
}

(IconData, Color) _look(GymColors gc, ReadyLevel level) => switch (level) {
      ReadyLevel.rest => (PhosphorIconsFill.bed, gc.info),
      ReadyLevel.easy => (PhosphorIconsFill.feather, gc.warn),
      ReadyLevel.steady => (PhosphorIconsFill.equals, gc.accent),
      ReadyLevel.go => (PhosphorIconsFill.lightning, gc.sage),
    };

class ReadyRing extends StatelessWidget {
  const ReadyRing(this.score, {super.key, this.size = 58});

  final ReadyScore score;
  final double size;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final (icon, tint) = _look(gc, score.level);
    final n = score.number;
    if (n == null) {
      return ExcludeSemantics(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
          child: Icon(icon, size: size * 0.4, color: tint),
        ),
      );
    }
    return Semantics(
      label: score.rough ? t.rdAboutOf(n) : t.rdOf(n),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: Stack(fit: StackFit.expand, children: [
          CircularProgressIndicator(
            value: n / 100,
            strokeWidth: size * 0.085,
            strokeCap: StrokeCap.round,
            backgroundColor: gc.bgRaised2,
            color: tint,
          ),
          Padding(
            padding: EdgeInsets.all(size * 0.2),
            child: FittedBox(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                if (score.rough) Text(t.rdAbout, style: AppTheme.f(9, weight: FontWeight.w700, color: gc.textSecondary, height: 1)),
                Text('$n', style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, height: 1.1)),
              ]),
            ),
          ),
        ]),
      ),
    );
  }
}

class ReadyLine extends StatelessWidget {
  const ReadyLine({
    super.key,
    this.square = Colors.white,
    this.onSquare = kTrack,
    this.text = Colors.white,
    this.soft = const Color(0xFFDCE5FF),
  });

  final Color square;
  final Color onSquare;
  final Color text;
  final Color soft;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final r = fit.ready;
    if (r == null) return const SizedBox.shrink();
    final n = r.number;
    final tight = MediaQuery.textScalerOf(context).scale(10) >= 13 && MediaQuery.sizeOf(context).width < 360;
    final under = readyAsk(r) ?? r.reasons.take(2).map(readyReasonText).join(' · ');
    return Semantics(
      button: true,
      hint: t.rdHow,
      child: Pressable(
        scale: 0.98,
        onTap: () => showReadySheet(context),
        child: Row(children: [
          Semantics(
            label: n == null ? t.rdNoNumber : r.rough ? t.rdAboutOf(n) : t.rdOf(n),
            excludeSemantics: true,
            child: Container(
              width: 54,
              height: 54,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: square, borderRadius: BorderRadius.circular(16)),
              child: n == null
                  ? Icon(_look(context.gc, r.level).$1, size: 24, color: onSquare)
                  : FittedBox(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        if (r.rough) Text(t.rdAbout, style: AppTheme.f(12, weight: FontWeight.w700, color: onSquare, height: 1)),
                        Text('$n', style: AppTheme.f(26, weight: FontWeight.w800, color: onSquare, height: 1.1)),
                      ]),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(readyShort(r), style: AppTheme.f(17, weight: FontWeight.w700, color: text, height: 1.25)),
              if (!tight || n == null) ...[
                const SizedBox(height: 2),
                Text(under, style: AppTheme.f(14, weight: FontWeight.w500, color: soft, height: 1.3)),
              ],
            ]),
          ),
          const SizedBox(width: 8),
          Icon(PhosphorIconsBold.caretRight, size: 14, color: text),
        ]),
      ),
    );
  }
}

class ReadyCard extends StatelessWidget {
  const ReadyCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final r = fit.ready;
    if (r == null) return const SizedBox.shrink();
    final ask = readyAsk(r);
    final go = readyAction(r);
    final wide = MediaQuery.textScalerOf(context).scale(10) >= 13;
    final why = Text(r.reasons.map(readyReasonText).join(' · '),
        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35));
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          hint: t.rdHow,
          child: Pressable(
            scale: 0.98,
            onTap: () => showReadySheet(context),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                ReadyRing(r),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(readyTipText(r), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text, height: 1.25)),
                    if (!wide) ...[const SizedBox(height: 3), why],
                  ]),
                ),
              ]),
              if (wide) ...[const SizedBox(height: 8), why],
            ]),
          ),
        ),
        if (ask != null) ...[
          const SizedBox(height: 10),
          Text(ask, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        ],
        const SizedBox(height: 4),
        Wrap(spacing: 8, children: [
          if (go != null) _Pill(go.label, icon: go.icon, strong: true, onTap: () => go.run(context)),
          if (ask != null) ...[
            if (r.missing.contains(ReadyPart.sleep)) _Pill(t.rdLogSleep, onTap: () => showSleepSheet(context)),
            if (r.missing.contains(ReadyPart.mood)) _Pill(t.rdLogMood, onTap: () => showMoodSheet(context, todayDate())),
          ],
        ]),
      ]),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill(this.label, {required this.onTap, this.icon, this.strong = false});

  final String label;
  final IconData? icon;
  final bool strong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final color = strong ? gc.accent : gc.text;
    return Semantics(
      button: true,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          color: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Container(
            constraints: const BoxConstraints(minHeight: 36),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(color: strong ? gc.accentSoft : gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 7)],
              Flexible(child: Text(label, style: AppTheme.f(13, weight: FontWeight.w700, color: color, height: 1.25))),
            ]),
          ),
        ),
      ),
    );
  }
}

void showReadySheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) => switch (fit.ready) {
          final r? => AppSheet(children: _explain(context, sheet, r)),
          null => const SizedBox.shrink(),
        },
      ),
    );

List<Widget> _explain(BuildContext host, BuildContext sheet, ReadyScore r) {
  final gc = sheet.gc;
  final soft = AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
  void act(ReadyAction a) {
    Navigator.of(sheet).pop();
    if (host.mounted) a.run(host);
  }

  final go = readyAction(r);
  final move = r.level == ReadyLevel.rest && r.tip != ReadyTip.sick ? readyMove() : null;
  return [
    SheetTitle(t.rdTitle),
    const SizedBox(height: 18),
    Center(child: ReadyRing(r, size: 104)),
    const SizedBox(height: 16),
    Text(readyTipText(r),
        textAlign: TextAlign.center, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text, height: 1.3)),
    const SizedBox(height: 8),
    for (final why in r.reasons)
      Padding(
        padding: const EdgeInsets.only(top: 3),
        child: Text(readyReasonText(why),
            textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ),
    if (readyAsk(r) case final ask?) ...[
      const SizedBox(height: 12),
      Text(ask, textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.35)),
    ],
    const SizedBox(height: 18),
    if (go != null) PrimaryButton(label: go.label, onTap: () => act(go)),
    if (move != null) ...[
      const SizedBox(height: 6),
      Center(child: LinkButton(move.label, onTap: () => act(move))),
    ],
    const SizedBox(height: 22),
    Text(t.rdHow, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
    const SizedBox(height: 6),
    for (final p in ReadyPart.values) _part(host, sheet, r, p),
    if (r.habitsOff > 0)
      Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () {
            Navigator.of(sheet).pop();
            fit.goLifestyle();
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            color: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 7),
            child: Row(children: [
              Icon(PhosphorIconsRegular.leaf, size: 19, color: gc.textSecondary),
              const SizedBox(width: 12),
              Expanded(child: Text(t.rdHabits, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.3))),
              const SizedBox(width: 14),
              Text(ltr('−${r.habitsOff}'), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
            ]),
          ),
        ),
      ),
    const SizedBox(height: 14),
    if (r.missing.isNotEmpty) ...[Text(t.rdMissing, style: soft), const SizedBox(height: 8)],
    if (r.number != null) ...[Text(r.held ? t.rdHeld(r.raw) : t.rdBands, style: soft), const SizedBox(height: 8)],
    Text(t.rdNoHealth, style: soft),
  ];
}

Widget _part(BuildContext host, BuildContext sheet, ReadyScore r, ReadyPart p) {
  final gc = sheet.gc;
  final v = r.parts[p];
  final (label, icon) = switch (p) {
    ReadyPart.sleep => (t.rdPartSleep, PhosphorIconsRegular.moon),
    ReadyPart.mood => (t.rdPartMood, PhosphorIconsRegular.smiley),
    ReadyPart.muscles => (t.rdPartMuscles, PhosphorIconsRegular.barbell),
    ReadyPart.load => (t.rdPartLoad, PhosphorIconsRegular.chartBar),
  };
  final VoidCallback? log = switch (p) {
    _ when v != null => null,
    ReadyPart.sleep => () => showSleepSheet(sheet),
    ReadyPart.mood => () => showMoodSheet(sheet, todayDate()),
    _ => null,
  };
  return MergeSemantics(
    child: Pressable(
      scale: 0.98,
      onTap: log,
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(children: [
          Icon(icon, size: 19, color: gc.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text.rich(TextSpan(children: [
                TextSpan(text: label, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                TextSpan(
                    text: '  ${t.rdPartShare(kReadyWeights[p]!)}',
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ])),
              if (v != null) ...[
                const SizedBox(height: 6),
                ExcludeSemantics(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(value: v / 100, minHeight: 6, backgroundColor: gc.bgRaised2, color: gc.accent),
                  ),
                ),
              ],
            ]),
          ),
          const SizedBox(width: 14),
          if (v != null)
            ConstrainedBox(
              constraints: BoxConstraints(minWidth: MediaQuery.textScalerOf(sheet).scale(30)),
              child: Text('$v', textAlign: TextAlign.end, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
            )
          else
            Text(log == null ? t.rdPartOpen : t.addTitle,
                style: AppTheme.f(13, weight: FontWeight.w700, color: log == null ? gc.textSecondary : gc.accent)),
        ]),
      ),
    ),
  );
}
