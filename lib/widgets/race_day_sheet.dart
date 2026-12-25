import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/interval_plan.dart';
import '../models/race_plan.dart';
import '../models/run_plan.dart';
import '../models/workout.dart';
import '../screens/log_sport_sheet.dart';
import '../screens/run_screen.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'race_parts.dart';
import 'run_plan_parts.dart';
import 'ui_kit.dart';

class ProgDay {
  const ProgDay.race(this.day, RaceSession this.session, this.logs) : run = null;
  ProgDay.run(this.day, PlannedRun this.run, LoggedSession? log)
      : session = null,
        logs = [log];

  final DateTime day;
  final RaceSession? session;
  final PlannedRun? run;
  final List<LoggedSession?> logs;

  bool get isRace => session?.isRace ?? run!.kind == RunKind.race;
  bool get done => isRace ? logs.any((l) => l != null) : logs.isNotEmpty && !logs.contains(null);
  bool get partly => !done && logs.any((l) => l != null);
  LoggedSession? get log => logs.nonNulls.lastOrNull;
  int get minutes => session?.minutes ?? run!.minutes;
  int get longest => session == null ? run!.minutes : session!.parts.fold(0, (a, p) => p.minutes > a ? p.minutes : a);
  String get title => session == null ? plannedRunTitle(run!) : sessionTitle(session!);
  String get name => session == null ? plannedRunName(run!) : sessionName(session!);
  String? get doneOn {
    final l = log;
    return l == null || l.dayKey == day ? null : t.rpDoneOn(t.weekday(l.dayKey.weekday));
  }

  List<LookIconData> get looks => isRace
      ? [LookIcons.finish]
      : session == null
          ? [LookIcons.shoe]
          : {for (final p in session!.parts) workLook(p.work)}.toList();

  String get state => doneOn ?? (done ? t.rpDone : day.isBefore(todayDate()) ? t.rpOpen : t.rpPlanned);
  String get said => '${t.weekday(day.weekday)}, $title, $state';
}

class ProgDayRow extends StatelessWidget {
  const ProgDayRow(this.d, {super.key});

  final ProgDay d;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = d.day == todayDate();
    return Semantics(
      button: true,
      label: d.said,
      excludeSemantics: true,
      onTap: () => showProgDay(context, d),
      child: Pressable(
        scale: 0.98,
        onTap: () => showProgDay(context, d),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(children: [
              SizedBox(
                width: 46,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(t.weekdayShort(d.day.weekday),
                      style: AppTheme.f(14.5, weight: FontWeight.w700, color: today ? gc.accent : gc.textSecondary)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text(d.title,
                      style: AppTheme.f(15,
                          weight: today ? FontWeight.w800 : FontWeight.w600, color: gc.text, height: 1.25)),
                  if (d.doneOn case final on?)
                    Text(on, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
              ),
              const SizedBox(width: 8),
              Icon(
                  d.done
                      ? PhosphorIconsFill.checkCircle
                      : d.partly
                          ? PhosphorIconsRegular.circleHalf
                          : PhosphorIconsRegular.circle,
                  size: 22,
                  color: d.done || d.partly ? gc.sage : gc.textTertiary),
            ]),
          ),
        ),
      ),
    );
  }
}

String partAction(RaceWork w) => switch (w) {
      RaceWork.swim => t.rcLogSwim,
      RaceWork.ride => t.rcStartRide,
      RaceWork.run => t.rcStartRun,
      RaceWork.strength => t.rcStartStrength,
      RaceWork.stations => t.rcStartStations,
    };

String? _sportOf(RaceWork w) => switch (w) {
      RaceWork.swim => 'swim',
      RaceWork.ride => 'outdoor-cycling',
      RaceWork.run => 'outdoor-run',
      _ => null,
    };

void startPart(BuildContext context, RaceSession session, RacePart part, DateTime day) {
  switch (part.work) {
    case RaceWork.swim:
      showLogSportSheet(context, sport: 'swim', day: day, minutes: part.minutes);
    case RaceWork.ride:
      RunScreen.next = RunActivity.ride;
      fit.goRun();
    case RaceWork.run:
      RunScreen.next = RunActivity.run;
      fit
        ..followRunPlan(true)
        ..goRun();
    case RaceWork.strength:
      fit.startRaceStrength(session);
    case RaceWork.stations:
      startStations(context, part.mix!);
  }
}

Future<void> startStations(BuildContext context, StationMix mix) async {
  if (RunTracker.instance.active) return fit.goRun();
  final inside = await showAppSheet<bool>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(children: [
      SheetTitle(t.rcWhere),
      const SizedBox(height: 16),
      OptionGroup([
        OptionItem(t.rcInside,
            icon: PhosphorIconsRegular.warehouse,
            detail: t.rcInsideHint,
            onTap: () => Navigator.of(sheet).pop(true)),
        OptionItem(t.rcOutside,
            icon: PhosphorIconsRegular.mapPin,
            detail: t.rcOutsideHint,
            onTap: () => Navigator.of(sheet).pop(false)),
      ]),
    ]),
  );
  if (inside == null) return;
  RunScreen.mix = mix.guide(indoor: inside);
  fit.goRun();
}

Future<void> showProgDay(BuildContext context, ProgDay day) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => _DaySheet(day, page: context),
    );

class _DaySheet extends StatelessWidget {
  const _DaySheet(this.d, {required this.page});

  final ProgDay d;
  final BuildContext page;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = todayDate();
    final session = d.session;
    final past = d.day.isBefore(today);
    final canChange = !d.done && !d.partly && !past && !d.isRace;
    final eased = fit.easedOn(d.day);
    void go(VoidCallback act) {
      Navigator.of(context).pop();
      act();
    }

    return AppSheet(close: true, children: [
      SheetTitle(d.name, subtitle: [t.longDate(d.day), if (d.minutes > 0) t.rcMin(d.minutes)].join(' · ')),
      const SizedBox(height: 16),
      if (session != null)
        for (final (i, p) in session.parts.indexed) ...[
          _part(context, gc, session, p, d.logs.elementAtOrNull(i), past),
          const SizedBox(height: 10),
        ]
      else
        _run(context, gc, past),
      if (session != null && !session.isRace) ..._hints(gc, session),
      if (d.day.isAfter(today) && !d.isRace) ...[
        Text(t.rcLater, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        const SizedBox(height: 12),
      ],
      if (canChange)
        OptionGroup([
          if (fit.moveChoices(d.day).isNotEmpty)
            OptionItem(t.rcMove,
                icon: PhosphorIconsRegular.calendarDots, onTap: () => go(() => _move(page))),
          if (eased == null) ...[
            if (session == null || (session.easier?.parts.isNotEmpty ?? false))
              OptionItem(t.rcMakeEasier,
                  icon: PhosphorIconsRegular.leaf, onTap: () => go(() => fit.easeDay(d.day, rest: false))),
            OptionItem(t.rcMakeRest, icon: PhosphorIconsRegular.bed, onTap: () => go(() => fit.easeDay(d.day, rest: true))),
          ] else
            OptionItem(t.rcEaseUndo,
                icon: PhosphorIconsRegular.arrowUUpLeft, onTap: () => go(() => fit.undoEase(d.day))),
        ]),
    ]);
  }

  List<Widget> _hints(GymColors gc, RaceSession s) {
    final lines = [
      if (s.minutes >= 90) t.rcFuel,
      if (s.parts.any((p) => p.work == RaceWork.ride && p.minutes >= 60) || s.minutesOf(RaceWork.run) >= 60) t.rcHeat,
      if (s.parts.any((p) => p.work == RaceWork.swim)) t.rcWater,
    ];
    return [
      for (final l in lines) ...[
        Text(l, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        const SizedBox(height: 8),
      ],
      if (lines.isNotEmpty) const SizedBox(height: 6),
    ];
  }

  Widget _card(GymColors gc, LookIconData look, String title, List<String> lines, {List<Widget> below = const []}) =>
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            LookIcon(look, size: 26),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(16.5, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                for (final l in lines) ...[
                  const SizedBox(height: 4),
                  Text(l, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                ],
              ]),
            ),
          ]),
          ...below,
        ]),
      );

  Widget _part(BuildContext context, GymColors gc, RaceSession s, RacePart p, LoggedSession? log, bool past) {
    void go(VoidCallback act) {
      Navigator.of(context).pop();
      act();
    }

    final sport = _sportOf(p.work);
    final today = d.day == todayDate();
    final race = s.isRace;
    return _card(
      gc,
      workLook(p.work),
      p.minutes == 0 ? workName(p.work) : t.rcNameMin(partName(p), p.minutes),
      race && p.mix == null ? const [] : partLines(p),
      below: [
        if (p.mix case final m?) ...[
          const SizedBox(height: 10),
          for (final r in m.rounds)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [
                LookIcon(stationLook(r.target.id), size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text('${stationName(r.target.id)}, ${stationAmount(r.target)}',
                      style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text, height: 1.35)),
                ),
              ]),
            ),
        ],
        const SizedBox(height: 12),
        if (log != null)
          Semantics(
            button: true,
            child: Pressable(
              onTap: () => go(() => fit.openWorkout(log)),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(children: [
                  Icon(PhosphorIconsFill.checkCircle, size: 22, color: gc.sage),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(log.dayKey == d.day ? t.rpDone : t.rpDoneOn(t.weekday(log.dayKey.weekday)),
                        style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                  ),
                  Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textTertiary),
                ]),
              ),
            ),
          )
        else ...[
          if (today)
            GoButton(
                label: partAction(p.work),
                height: 48,
                onTap: () => go(() => p.work == RaceWork.run && race
                    ? fit.goRun()
                    : startPart(page, s, p, d.day))),
          if (sport != null && sport != 'swim' && (today || past) || (sport == 'swim' && past))
            Center(
              child: LinkButton(
                  switch (p.work) { RaceWork.swim => t.rcLogSwim, RaceWork.ride => t.rcLogRide, _ => t.rcLogRun },
                  onTap: () => go(() => showLogSportSheet(page, sport: sport, day: d.day, minutes: p.minutes))),
            ),
        ],
      ],
    );
  }

  Widget _run(BuildContext context, GymColors gc, bool past) {
    final r = d.run!;
    final log = d.log;
    void go(VoidCallback act) {
      Navigator.of(context).pop();
      act();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: _card(gc, LookIcons.shoe, d.title, [
        plannedRunDetail(r),
        if (r.steps.any((s) => s.kind == RunStepKind.work) && r.kind != RunKind.walkRun) t.rcFeelHard else if (r.minutes > 0) t.rcFeelEasy,
        if (r.minutes >= 90) t.rcFuel,
      ], below: [
        const SizedBox(height: 12),
        if (log != null)
          QuietButton(d.doneOn ?? t.rpDone, onTap: () => go(() => fit.openWorkout(log)))
        else ...[
          if (d.day == todayDate())
            GoButton(
                label: t.rcStartRun,
                height: 48,
                onTap: () => go(() {
                      RunScreen.next = RunActivity.run;
                      fit
                        ..followRunPlan(true)
                        ..goRun();
                    })),
          if (!d.day.isAfter(todayDate()))
            Center(
              child: LinkButton(t.rcLogRun,
                  onTap: () => go(() => showLogSportSheet(page, sport: 'outdoor-run', day: d.day, minutes: r.minutes))),
            ),
        ],
      ]),
    );
  }

  Future<void> _move(BuildContext context) async {
    final to = await showAppSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(t.rcMoveTitle, subtitle: d.title),
        const SizedBox(height: 16),
        OptionGroup([
          for (final day in fit.moveChoices(d.day))
            OptionItem(t.longDate(day),
                detail: switch (programmeTitleOn(day)) { final s? => t.rcTrades(s), _ => t.rcFree },
                onTap: () => Navigator.of(sheet).pop(day)),
        ]),
      ]),
    );
    if (to == null) return;
    HapticFeedback.lightImpact();
    fit.moveSession(d.day, to);
    if (context.mounted) {
      showNotchToast(context, t.rcMovedTo(t.weekday(to.weekday)),
          icon: PhosphorIconsRegular.check,
          accent: context.gc.sage,
          action: t.rcUndo,
          onTap: () => fit.moveSession(to, d.day));
    }
  }
}

String? programmeTitleOn(DateTime day) {
  final run = fit.runProgram == null ? null : fit.runPlannedOn(day);
  final race = fit.raceSessionOn(day);
  return race != null ? sessionTitle(race) : run == null ? null : plannedRunTitle(run);
}
