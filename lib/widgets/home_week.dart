import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/run_plan.dart' show runMonday;
import '../models/split.dart';
import '../screens/progress_screen.dart' show showDaySheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'calendar_card.dart';
import 'day_off_sheet.dart';
import 'look/look_icon.dart';
import 'look/week_lines.dart';
import 'run_plan_parts.dart' show raceName;
import 'ui_kit.dart';

typedef HomeWeek = ({
  List<DateTime> dates,
  List<WeekLineDay> days,
  int today,
  String summary,
  bool lift,
  bool run,
  bool empty,
});

bool _ran(SplitDay d) => d.sports.any(kRunIds.contains);

bool _other(SplitDay d) => d.sports.any((s) => !kRunIds.contains(s));

HomeWeek homeWeek() {
  final today = todayDate();
  final from = fit.weekStartOf(today);
  final dates = [for (var i = 0; i < 7; i++) shiftDays(from, i)];
  final runDays = {
    for (final m in {runMonday(from), runMonday(dates.last)}) ...?fit.runWeekView(m)?.runs.map((r) => dayOf(r.day)),
  };
  var lifts = 0, liftPlans = 0, liftsLeft = 0, moves = 0, movePlans = 0, movesLeft = 0;
  var runs = false, sports = false;
  final days = <WeekLineDay>[];
  for (final (i, day) in dates.indexed) {
    final logs = fit.sessionsOn(day);
    final did = fit.workOf(logs);
    final offReason = fit.dayOffOn(day);
    final ahead = !day.isBefore(today);
    final race = ahead ? fit.raceOn(day) : null;
    final plan = offReason != null || (fit.rotating && (day != today || !fit.trainsOn(day)))
        ? SplitDay.rest
        : fit.workPlannedOn(day);
    final planRun = offReason == null && (runDays.contains(day) || _ran(plan) || race != null);
    final lifted = did.muscles.isNotEmpty || (did.sports.isEmpty && fit.dayLevel(day) > 0);
    final moved = did.sports.isNotEmpty;
    final liftLeft = ahead && !lifted && plan.muscles.isNotEmpty;
    final runLeft = ahead && planRun && !_ran(did) && (race != null || fit.runPlannedOn(day) != null || _ran(plan));
    final sportLeft = ahead && !moved && _other(plan);
    final gone = day.isBefore(today);
    final liftGone = gone && !lifted && plan.muscles.isNotEmpty;
    final runGone = gone && planRun && !moved;
    final sportGone = gone && !moved && _other(plan);
    if (lifted) lifts++;
    if (liftLeft) liftsLeft++;
    if (plan.muscles.isNotEmpty) liftPlans++;
    if (moved) moves++;
    if (runLeft || sportLeft) movesLeft++;
    if (planRun || _other(plan)) movePlans++;
    runs = runs || _ran(did) || planRun;
    sports = sports || _other(did) || _other(plan);
    final said = [
      if (lifted) t.hmLiftDone else if (liftLeft) t.hmLiftPlan else if (liftGone) t.hmLiftMissed,
      if (_ran(did)) t.hmRunDone,
      if (_other(did)) t.hmSportDone,
      if (race != null) raceName(race) else if (runLeft) t.hmRunPlan else if (runGone) t.hmRunMissed,
      if (sportLeft) t.hmSportPlan else if (sportGone) t.hmSportMissed,
      if (offReason != null) dayOffLabel(offReason),
      if (fit.nutritionBeta && fit.entriesOn(day).isNotEmpty) t.hmFoodDone,
      if (fit.nutritionBeta && fit.waterOn(day) > 0) t.hmWaterDone,
    ];
    days.add(WeekLineDay(
      t.weekdayInitial(fit.weekdayAt(i)).toUpperCase(),
      said: [t.fullDate(day), if (said.isEmpty) t.heatNothing, ...said].join(', '),
      lift: lifted ? DayStop.done : liftLeft ? DayStop.planned : liftGone ? DayStop.missed : DayStop.none,
      run: moved && !runLeft ? DayStop.done : runLeft || sportLeft ? DayStop.planned : runGone || sportGone ? DayStop.missed : DayStop.none,
      runLook: race != null
          ? LookIcons.finish
          : sportLeft
              ? [for (final id in plan.sports) if (!kRunIds.contains(id)) id == kStationSport ? LookIcons.sled : sportLook(id)].first ?? LookIcons.run
              : null,
    ));
  }
  final planned = liftPlans + movePlans > 0;
  final started = fit.sessions.isNotEmpty;
  var lift = lifts + liftPlans > 0, run = moves + movePlans > 0;
  if (!lift && !run) {
    final lately = fit.workOf(fit.sessions.where((s) => !s.dayKey.isBefore(shiftDays(today, -28))));
    lift = lately.muscles.isNotEmpty || lately.sports.isEmpty;
    run = lately.sports.isNotEmpty || lately.muscles.isEmpty;
  }
  final liftGoal = math.max(liftPlans, lifts + liftsLeft), moveGoal = math.max(movePlans, moves + movesLeft);
  final summary = [
    if (liftPlans > 0) t.hmLiftsOf(lifts, liftGoal) else if (lifts > 0) t.hmLifts(lifts),
    if (movePlans > 0)
      runs && sports
          ? t.hmMovesOf(moves, moveGoal)
          : runs
              ? t.hmRunsOf(moves, moveGoal)
              : t.hmSportsOf(moves, moveGoal)
    else if (moves > 0)
      runs && sports
          ? t.hmMoves(moves)
          : runs
              ? t.hmRuns(moves)
              : t.hmSports(moves),
  ].join(', ');
  return (
    dates: dates,
    days: days,
    today: daysBetween(from, today),
    summary: summary.isNotEmpty
        ? summary
        : fit.rotating
            ? t.rotationTitle
            : started && fit.hasWeeklyGoal
                ? t.goalDaysShort(fit.daysDoneThisWeek, fit.weeklyTarget)
                : t.hmNoPlan,
    lift: lift,
    run: run,
    empty: !planned && !started && !fit.rotating,
  );
}

class HomeWeekCard extends StatefulWidget {
  const HomeWeekCard({super.key});

  @override
  State<HomeWeekCard> createState() => _HomeWeekCardState();
}

class _HomeWeekCardState extends State<HomeWeekCard> {
  bool _month = false;

  void _toggle() {
    HapticFeedback.selectionClick();
    setState(() => _month = !_month);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    if (_month) {
      return SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(14, 4, 10, 8),
        child: CalendarView(onFold: _toggle),
      );
    }
    final w = homeWeek();
    return WeekLines(
      title: sentenceCase(t.thisWeek),
      summary: w.summary,
      days: w.days,
      today: w.today,
      todayWord: t.nutritionToday,
      showLift: w.lift,
      showRun: w.run,
      empty: w.empty,
      titleHint: t.calShowMonth,
      onTitle: _toggle,
      onDay: (i) => showDaySheet(context, w.dates[i]),
      onDayHold: (i) => showDayOffSheet(context, w.dates[i]),
      foot: !w.empty
          ? null
          : Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 12, runSpacing: 8, children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: Text(t.hmStops,
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ),
              SmallPill(t.hmPlanWeek, onTap: fit.goSplit),
            ]),
    );
  }
}

class SmallPill extends StatelessWidget {
  const SmallPill(this.label, {super.key, required this.onTap, this.onHold, this.said, this.holdHint});

  final String label;
  final VoidCallback onTap;
  final VoidCallback? onHold;
  final String? said;
  final String? holdHint;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: said ?? label,
      excludeSemantics: true,
      onTap: onTap,
      onLongPress: onHold,
      onLongPressHint: holdHint,
      child: Pressable(
        onTap: onTap,
        onLongPress: onHold,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 64),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(label,
                textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.15)),
          ),
        ),
      ),
    );
  }
}
