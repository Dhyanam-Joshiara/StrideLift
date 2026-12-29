import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/home_day.dart';
import '../models/race_plan.dart' show RaceSession;
import '../models/ready_score.dart';
import '../models/run_details.dart' show GoalRace;
import '../models/run_plan.dart' show PlannedRun, RunKind;
import '../models/split.dart';
import '../models/workout.dart';
import '../screens/log_sport_sheet.dart' show loggableSportIcon;
import '../screens/routines_screen.dart' show showTodayPlanMenu;
import '../screens/split_screen.dart' show showDayPickSheet, startSport;
import '../screens/start_sheet.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'calendar_card.dart' show planTitleOn;
import 'glass.dart' show showAppSheet;
import 'liquid_notch.dart' show showNotchToast;
import 'look/bib_card.dart';
import 'look/look_icon.dart';
import 'mobility_sheet.dart' show mobilityMinutes, showMobilitySheet;
import 'race_parts.dart' show partName, sessionName, sessionTitle;
import 'ready_card.dart' show readyAction, readyMove;
import 'run_plan_parts.dart';
import 'split_names.dart';
import 'ui_kit.dart';

GoalRace? get raceToday => switch (fit.raceCard) {
      final r? when r.date == todayDate() => r,
      _ => null,
    };

RaceSession? get programmeToday {
  final race = fit.raceToday;
  if (race == null || race.done.every((d) => d != null) || fit.dayPick != null) return null;
  if (fit.todayRoutine != null || (fit.weekPlanOn(todayDate())?.muscles.isNotEmpty ?? false)) return null;
  return race.session;
}

int get nextWorkoutNumber => fit.totalSessions + 1;

String nthWorkout(int n) => n == 1 ? t.heroFirst : t.hmNth(ordinal(n));

class HomeBib extends StatelessWidget {
  const HomeBib({super.key});

  static const _ofProgramme = 'programme';

  static bool get shown => fit.showFocus || (fit.todayRoutine?.exerciseIds.isNotEmpty ?? false) || raceToday != null;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: fit, builder: (context, _) => fit.sessionParked ? _live() : _today(context));

  Widget _live() {
    final s = fit.session;
    final routine = fit.routines.where((r) => r.id == s?.routineId).firstOrNull;
    final ex = fit.currentExercise;
    final name = s?.name?.trim() ?? '';
    return BibCard(
      number: s?.manual ?? false ? null : nextWorkoutNumber,
      kicker: s?.manual ?? false ? '' : nthWorkout(nextWorkoutNumber),
      title: name.isNotEmpty
          ? name
          : routine != null
              ? fit.routineTitle(routine)
              : t.hmLive,
      detail: ex == null ? '' : t.catalogName(ex.id, ex.name),
      action: t.hmBack,
      onAction: fit.stepBackIntoSession,
    );
  }

  Widget _today(BuildContext context) {
    final split = fit.activeSplit;
    final resting = split == null && fit.restingToday;
    final next = resting && !fit.rotating ? fit.nextPlannedAfter(todayDate()) : null;
    final rest = !resting ? null : next?.routine ?? fit.rotationUpcoming;
    final routine = split != null
        ? null
        : fit.rotating
            ? rest ?? fit.todayRoutine
            : fit.todayRoutine;
    final focus = fit.suggestedFocus;
    final isRoutine = routine != null && routine.exerciseIds.isNotEmpty;
    final off = split?.isRest ?? false;
    final sportOnly = split != null && split.muscles.isEmpty && !off;
    final run = fit.runToday;
    final runOnly = run != null && sportOnly && split.sports.first == 'outdoor-run';
    final logs = fit.sessionsOn(todayDate());
    final did = fit.workOf(logs);
    final other = isRoutine && rest == null && fit.didOtherThanPlanned(did);
    final free = other || !isRoutine &&
        (did.muscles.isNotEmpty || (did.sports.isNotEmpty && (split?.muscles.isEmpty ?? rest != null)));
    final done = free || (rest == null && isRoutine && fit.pendingRoutinesOn(todayDate()).isEmpty);
    final first = fit.firstWorkoutDue && !isRoutine && !done && split == null && rest == null;
    final planTitle = planTitleOn(todayDate());

    final race = raceToday;
    if (race != null) return _race(context, race, routine: isRoutine && !done ? routine : null);

    final programme = done ? null : programmeToday;
    if (programme != null && (programme.parts.length != 1 || programme.run == null)) {
      return _programme(context, programme);
    }

    final work = done
        ? did
        : first
            ? SplitDay(muscles: {for (final id in fit.firstMoveIds) ?fit.exerciseById(id)?.primary}.toList())
            : split ?? SplitDay(muscles: isRoutine ? fit.routineMuscleSets(routine).keys.toList() : focus.muscles);
    final plan0 = fit.dayPick == null ? fit.raceToday : null;
    final session = plan0 == null || plan0.done.every((d) => d != null) ? null : plan0.session;
    final more = session != null && (!sportOnly || done)
        ? [_ofProgramme]
        : split == null
        ? [if (run != null) 'outdoor-run']
        : [for (final id in split.sports.skip(sportOnly && !done ? 1 : 0)) if (!did.sports.contains(id)) id];
    final openRun = session != null && session.parts.length == 1 && session.run != null;
    String sport(String id) => id == _ofProgramme ? sessionTitle(session!) : run != null && id == 'outdoor-run' ? plannedRunTitle(run) : sportName(id);
    void go(String id) => id != _ofProgramme
        ? startSport(context, id)
        : openRun
            ? startSport(context, 'outdoor-run')
            : fit.goRunPlan();
    List<OptionItem> sportItems() => [
          for (final id in more)
            OptionItem(sport(id),
                icon: id == _ofProgramme ? PhosphorIconsRegular.flagCheckered : loggableSportIcon(id), onTap: () => go(id)),
        ];

    if (done) {
      final own = [for (final s in logs) if (routine != null && s.routineId == routine.id) s].firstOrNull ?? logs.firstOrNull;
      final plan = other ? fit.workPlannedOn(todayDate()) : split != null && did.muscles.isNotEmpty ? split : null;
      final moveTo = plan == null ? null : fit.moveTarget(plan, did);
      final summary = fit.daySummary(todayDate());
      final cool = mobilityMinutes(did, warm: false);
      void again() => free ? showStartSheet(context) : fit.startRoutine(routine!);
      final sportNext = more.firstOrNull;
      return BibCard(
        number: fit.totalSessions,
        kicker: t.hmNthDone(ordinal(fit.totalSessions)),
        title: free ? didTitle(did) : fit.routineTitle(routine!),
        detail: [
          if (did.muscles.isNotEmpty && summary != null) t.exerciseCount(summary.exercises),
          if ((summary?.durationSec ?? 0) >= 60) t.mobMinutes(fit.minutesOf(summary!.durationSec)),
        ].join(', '),
        action: sportNext != null
            ? (sportNext == _ofProgramme && !openRun
                ? t.hmSession
                : sportNext == 'outdoor-run' || sportNext == _ofProgramme
                    ? t.hmStartRun
                    : t.splitStartSport(sportName(sportNext)))
            : own == null
                ? t.trainAgain
                : t.hmView,
        actionIcon: null,
        onAction: sportNext != null
            ? () => go(sportNext)
            : own == null
                ? again
                : () => fit.openWorkout(own),
        done: true,
        onTap: own == null ? null : () => fit.openWorkout(own),
        links: [
          if (cool > 0 && !logs.any((s) => s.cool != null))
            BibLink(t.hmCoolMin(cool), () => showMobilitySheet(context, did, warm: false), look: LookIcons.yogaMat),
          if (moveTo != null)
            BibLink(t.heroMove(planTitle, t.weekdayShort(moveTo.weekday)), () {
              fit.swapToday(did, planTo: moveTo);
              showNotchToast(context, t.heroMoved(planTitle, t.weekday(moveTo.weekday)),
                  icon: PhosphorIconsBold.check, accent: context.gc.sage);
            }),
          if (own != null) BibLink(t.trainAgain, again),
        ],
      );
    }

    final advice = fit.readyKnown && !fit.trainedToday ? fit.ready : null;
    final sick = fit.dayOffOn(todayDate()) == 'sick';
    final idle = sick || off || rest != null;

    void start() => sportOnly
        ? startSport(context, split.sports.first)
        : off || next != null
            ? showStartSheet(context)
            : isRoutine
                ? fit.startRoutine(routine)
                : split == null
                    ? fit.startSuggested()
                    : fit.startMuscles(split.muscles);

    if (idle) {
      final planned = sick && !off && rest == null && fit.trainsOn(todayDate());
      final move = planned ? readyMove() : null;
      final upNext = _upNext(next);
      return BibCard(
        title: sick ? t.hmRest : t.hmFree,
        detail: sick
            ? (planned ? t.hmRestWaits(planTitle) : '')
            : upNext ?? (rest != null ? t.rotationRestUpNext(fit.routineTitle(rest)) : t.splitRestHint),
        action: move?.label ?? t.trainAnyway,
        quiet: true,
        onAction: move == null ? start : () => move.run(context),
        links: [
          BibLink(t.pickChange, () => showDayPickSheet(context)),
          BibLink(t.homeMore, () => _menu(context, isRoutine ? routine : null, planTitle, [
                if (move != null) OptionItem(t.hmPlanned, icon: PhosphorIconsRegular.play, onTap: start),
                ...sportItems(),
              ])),
        ],
      );
    }

    final advised = advice == null
        ? null
        : switch (advice.tip) {
            ReadyTip.lighter || ReadyTip.swap || ReadyTip.walk || ReadyTip.careful => readyAction(advice),
            _ => null,
          };
    final plain = first
        ? t.hmStart
        : sportOnly
            ? (runOnly || split.sports.first == 'outdoor-run' ? t.hmStartRun : t.splitStartSport(sportName(split.sports.first)))
            : t.hmStart;
    final warm = mobilityMinutes(work, warm: true);
    final move = readyMove();
    final minutes = isRoutine ? fit.routineMinutes(routine) : 0;
    final today = fit.routinesOn(todayDate());
    final title = split != null
        ? (split.muscles.isEmpty ? (session != null ? sessionTitle(session) : runOnly ? plannedRunTitle(run) : split.sports.map(sportName).join(' + ')) : musclesTitle(split.muscles))
        : isRoutine
            ? fit.routineTitle(routine)
            : first
                ? (fit.totalSessions == 0 ? t.heroFirst : t.hmEasyMoves(fit.firstMoveIds.length))
                : sentenceCase(focus.title);
    final detail = [
      if (runOnly)
        _runLine(run)
      else if (isRoutine) ...[
        [
          t.exerciseCount(routine.exerciseIds.length),
          if (minutes > 0) t.mobMinutes(minutes),
        ].join(', '),
        if (fit.rotating)
          t.rotationPlace(fit.rotationStep + 1, fit.rotationSteps.length)
        else if (today.length > 1)
          t.routineOfDay(today.indexOf(routine) + 1, today.length),
      ] else if (first)
        fit.totalSessions == 0 ? t.heroFirstMoves(fit.firstMoveIds.length) : t.hmEasyBody
      else if (split != null)
        split.muscles.length > 2 && more.isEmpty ? split.muscles.map(t.muscle).join(', ') : ''
      else if (!sportOnly)
        fit.hasData ? focus.subtitle.replaceAll(' · ', ', ') : t.firstSessionHint,
      if (more.isNotEmpty) t.hmThen(more.map(sport).join(', ')),
    ].where((x) => x.isNotEmpty).join('\n');
    final options = [
      if (advised != null) OptionItem(t.hmPlanned, icon: PhosphorIconsRegular.play, onTap: start),
      if (first)
        OptionItem(t.heroNormal, icon: PhosphorIconsRegular.listBullets, onTap: () => fit.startMuscles(focus.muscles)),
      ...sportItems(),
      if (first) ...[
        OptionItem(t.pickTitle, icon: PhosphorIconsRegular.swap, onTap: () => showDayPickSheet(context)),
        if (warm > 0)
          OptionItem(t.hmWarmMin(warm),
              icon: PhosphorIconsRegular.flame, onTap: () => showMobilitySheet(context, work, warm: true)),
      ],
      if (move != null && !isRoutine)
        OptionItem(move.label, icon: move.icon, onTap: () => move.run(context)),
    ];
    void menu() => _menu(context, isRoutine ? routine : null, title, options);
    return BibCard(
      number: nextWorkoutNumber,
      kicker: first && fit.totalSessions == 0 ? '' : nthWorkout(nextWorkoutNumber),
      title: title,
      detail: detail,
      action: advised?.label ?? plain,
      actionIcon: advised?.icon ?? PhosphorIconsFill.play,
      onAction: advised == null ? start : () => advised.run(context),
      links: first
          ? [
              BibLink(t.hmElse, menu),
              BibLink(t.hmWalkRun, fit.goRun, look: LookIcons.run),
            ]
          : [
              if (fit.totalSessions == 0 && !sportOnly)
                BibLink(t.hmWalkRun, fit.goRun, look: LookIcons.run)
              else if (warm > 0 && (sportOnly || !fit.warmUpOn || fit.sessions.isEmpty))
                BibLink(t.hmWarmMin(warm), () => showMobilitySheet(context, work, warm: true), look: LookIcons.streak),
              BibLink(t.pickChange, () => showDayPickSheet(context)),
              BibLink(t.homeMore, menu),
            ],
    );
  }

  Widget _programme(BuildContext context, RaceSession session) => BibCard(
        number: nextWorkoutNumber,
        kicker: nthWorkout(nextWorkoutNumber),
        title: sessionTitle(session),
        detail: session.parts.length < 2 ? '' : [for (final p in session.parts) partName(p)].join(', '),
        action: t.hmSession,
        actionIcon: null,
        onAction: fit.goRunPlan,
        links: [
          BibLink(t.pickChange, () => showDayPickSheet(context)),
          BibLink(t.homeMore, () => _menu(context, null, sessionName(session), const [])),
        ],
      );

  Widget _race(BuildContext context, GoalRace race, {Routine? routine}) => BibCard(
        number: nextWorkoutNumber,
        kicker: nthWorkout(nextWorkoutNumber),
        title: raceName(race),
        detail: fit.raceToday != null
            ? '${sessionTitle(fit.raceToday!.session)}. ${raceDayLine()}'
            : race.name.isEmpty || race.kind.isNotEmpty ? raceDayLine() : t.hmRaceDay(distanceName(race.km)),
        action: race.kind.isEmpty ? t.hmStartRun : t.hmSession,
        actionIcon: race.kind.isEmpty ? PhosphorIconsFill.play : null,
        onAction: race.kind.isEmpty ? () => startSport(context, 'outdoor-run') : fit.hasProgramme ? fit.goRunPlan : fit.goRaces,
        links: [
          BibLink(t.hmWarmMin(mobilityMinutes(const SplitDay(sports: ['outdoor-run']), warm: true)),
              () => showMobilitySheet(context, const SplitDay(sports: ['outdoor-run']), warm: true),
              look: LookIcons.streak),
          BibLink(t.grTitle, fit.hasProgramme ? fit.goRunPlan : fit.goRaces),
          BibLink(
              t.homeMore,
              () => _menu(context, routine, raceName(race), [
                    OptionItem(t.pickTitle, icon: PhosphorIconsRegular.swap, onTap: () => showDayPickSheet(context)),
                  ])),
        ],
      );

  String _runLine(PlannedRun run) {
    final pace = fit.usualRunPace;
    if (pace == null || run.minutes == 0 || run.kind == RunKind.walkRun) return plannedRunDetail(run);
    return t.hmPace(runLength(run.sec / pace));
  }

  String? _upNext(({Routine routine, DateTime day})? next) {
    if (fit.rotating) return null;
    for (var i = 1; i <= 7; i++) {
      final day = shiftDays(todayDate(), i);
      final title = planTitleOn(day);
      if (fit.trainsOn(day) && fit.dayOffOn(day) == null && title.isNotEmpty) {
        return t.hmFreeNext(title, t.weekday(day.weekday));
      }
    }
    return next == null ? null : t.rotationRestUpNext(fit.routineTitle(next.routine));
  }

  void _menu(BuildContext context, Routine? routine, String title, List<OptionItem> items) {
    final all = [
      ...items,
      OptionItem(t.addOtherWorkout, icon: PhosphorIconsRegular.barbell, onTap: () => showStartSheet(context)),
    ];
    if (routine != null) return showTodayPlanMenu(context, routine, more: all);
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(title.isEmpty ? t.hmFree : title),
        const SizedBox(height: 14),
        OptionGroup([
          for (final item in [
            ...all,
            OptionItem(t.splitTitle, icon: PhosphorIconsRegular.calendarDots, onTap: fit.goSplit),
          ])
            OptionItem(item.label, icon: item.icon, detail: item.detail, onTap: () {
              Navigator.pop(sheet);
              item.onTap();
            }),
        ]),
      ]),
    );
  }
}
