import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/run_plan.dart' show runMonday;
import '../models/split.dart';
import '../models/workout.dart';
import '../screens/progress_screen.dart' show showDaySheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'calendar_card.dart';
import 'day_off_sheet.dart';
import 'exercise_art.dart' show sportIcon;
import 'look/look_icon.dart';
import 'look/week_lines.dart';
import 'run_plan_parts.dart' show raceName;
import 'split_names.dart' show sportName;
import 'ui_kit.dart';

typedef HomeWeek = ({
  List<DateTime> dates,
  List<WeekLine> lines,
  List<WeekLineDay> days,
  int today,
  String summary,
  bool empty,
});

const kWeekGym = 'gym';
const kWeekRun = 'run';
const kWeekLines = 4;
const _sportOrder = [kWeekRun, 'badminton', 'cricket', 'swim', 'outdoor-cycling', 'outdoor-walk', 'outdoor-hike', 'yoga', 'jump-rope', kStationSport];

typedef _Kind = ({DayStop stop, bool planned});

bool _ran(SplitDay d) => d.sports.any(kRunIds.contains);

String _kindOf(String sport) => kRunIds.contains(sport) ? kWeekRun : sport;

int _rank(String id) {
  final at = _sportOrder.indexOf(id);
  return at < 0 ? _sportOrder.length : at;
}

LookIconData? _lookFor(String id) => switch (id) {
      kWeekGym => LookIcons.barbell,
      kWeekRun => LookIcons.shoe,
      kStationSport => LookIcons.sled,
      _ => sportLook(id),
    };

IconData? _glyphFor(String id) => _lookFor(id) != null ? null : sportIcon(id) ?? PhosphorIconsRegular.timer;

Set<String> _doneKinds(List<LoggedSession> logs, {required bool runPlanned}) {
  final stations = [for (final s in logs) if (fit.withStations(s)) s];
  return {
    for (final id in fit.workOf(logs.where((s) => !fit.withStations(s))).sports) _kindOf(id),
    if (stations.isNotEmpty) kStationSport,
    if (runPlanned && fit.workOf(stations).sports.any(kRunIds.contains)) kWeekRun,
  };
}

List<String> _sorted(Map<String, int> days) =>
    days.keys.where((id) => id != kWeekGym).toList()
      ..sort((a, b) {
        final more = days[b]! - days[a]!;
        if (more != 0) return more;
        final order = _rank(a) - _rank(b);
        return order != 0 ? order : a.compareTo(b);
      });

HomeWeek homeWeek() {
  final today = todayDate();
  final from = fit.weekStartOf(today);
  final dates = [for (var i = 0; i < 7; i++) shiftDays(from, i)];
  final runDays = {
    for (final m in {runMonday(from), runMonday(dates.last)}) ...?fit.runWeekView(m)?.runs.map((r) => dayOf(r.day)),
  };
  final week = <Map<String, _Kind>>[];
  final said = <String>[];
  final finish = <int>{};
  for (final (i, day) in dates.indexed) {
    final logs = fit.sessionsOn(day);
    final did = fit.workOf(logs);
    final offReason = fit.dayOffOn(day);
    final ahead = !day.isBefore(today);
    final gone = !ahead;
    final race = ahead ? fit.raceOn(day) : null;
    final plan = offReason != null || (fit.rotating && (day != today || !fit.trainsOn(day)))
        ? SplitDay.rest
        : fit.workPlannedOn(day);
    final planRun = offReason == null && (runDays.contains(day) || _ran(plan) || race != null);
    final lifted = did.muscles.isNotEmpty || (did.sports.isEmpty && fit.dayLevel(day) > 0);
    final done = _doneKinds(logs, runPlanned: planRun);
    final planned = {
      if (plan.muscles.isNotEmpty) kWeekGym,
      if (planRun) kWeekRun,
      for (final id in plan.sports) _kindOf(id),
    };
    final kinds = <String, _Kind>{};
    for (final id in {if (lifted) kWeekGym, ...done, ...planned}) {
      final did = id == kWeekGym ? lifted : done.contains(id);
      final left = ahead &&
          !did &&
          planned.contains(id) &&
          (id != kWeekRun || race != null || fit.runPlannedOn(day) != null || _ran(plan));
      final stop = left
          ? DayStop.planned
          : did
              ? DayStop.done
              : gone && planned.contains(id)
                  ? DayStop.missed
                  : DayStop.none;
      kinds[id] = (stop: stop, planned: planned.contains(id));
    }
    if (race != null) finish.add(i);
    week.add(kinds);

    final gym = kinds[kWeekGym]?.stop;
    final run = kinds[kWeekRun]?.stop;
    final words = [
      if (gym == DayStop.done) t.hmLiftDone else if (gym == DayStop.planned) t.hmLiftPlan else if (gym == DayStop.missed) t.hmLiftMissed,
      if (run == DayStop.done) t.hmRunDone,
      if (race != null) raceName(race) else if (run == DayStop.planned) t.hmRunPlan else if (run == DayStop.missed) t.hmRunMissed,
      for (final id in _sorted({for (final id in kinds.keys) id: 1}))
        if (id != kWeekRun)
          if (kinds[id]!.stop == DayStop.done)
            t.hmNamedDone(sportName(id))
          else if (kinds[id]!.stop == DayStop.planned)
            t.hmNamedPlan(sportName(id))
          else if (kinds[id]!.stop == DayStop.missed)
            t.hmNamedMissed(sportName(id)),
      if (offReason != null) dayOffLabel(offReason),
      if (fit.nutritionBeta && fit.entriesOn(day).isNotEmpty) t.hmFoodDone,
      if (fit.nutritionBeta && fit.waterOn(day) > 0) t.hmWaterDone,
    ];
    said.add([t.fullDate(day), if (words.isEmpty) t.heatNothing, ...words].join(', '));
  }

  final count = <String, int>{};
  for (final kinds in week) {
    for (final e in kinds.entries) {
      if (e.value.stop != DayStop.none || e.value.planned) count[e.key] = (count[e.key] ?? 0) + 1;
    }
  }
  final planned = week.any((d) => d.values.any((k) => k.planned));
  final started = fit.sessions.isNotEmpty;
  if (count.isEmpty) {
    final lately = [for (final s in fit.sessions) if (!s.dayKey.isBefore(shiftDays(today, -28))) s];
    final work = fit.workOf(lately);
    for (final s in lately) {
      for (final id in _doneKinds([s], runPlanned: false)) {
        count[id] = (count[id] ?? 0) + 1;
      }
    }
    if (work.muscles.isNotEmpty || work.sports.isEmpty) count[kWeekGym] = 1;
    if (work.sports.isEmpty && work.muscles.isEmpty) count[kWeekRun] = 1;
  }

  final gym = count.containsKey(kWeekGym);
  final sports = _sorted(count);
  final slots = kWeekLines - (gym ? 1 : 0);
  final own = sports.length > slots ? sports.sublist(0, slots - 1) : sports;
  final rest = sports.sublist(own.length);
  final groups = [
    if (gym) [kWeekGym],
    for (final id in own) [id],
    if (rest.isNotEmpty) rest,
  ];
  final lines = [
    for (final g in groups)
      g.length > 1
          ? const WeekLine('more', more: true)
          : WeekLine(g.first, look: _lookFor(g.first), glyph: _glyphFor(g.first), gym: g.first == kWeekGym),
  ];

  WeekStop stopOf(List<String> group, int day) {
    for (final stop in const [DayStop.planned, DayStop.done, DayStop.missed]) {
      for (final id in group) {
        if (week[day][id]?.stop != stop) continue;
        final race = id == kWeekRun && finish.contains(day);
        return WeekStop(stop, look: race ? LookIcons.finish : _lookFor(id), glyph: race ? null : _glyphFor(id));
      }
    }
    return WeekStop.none;
  }

  final summary = <String>[];
  for (final (n, g) in groups.indexed) {
    var done = 0, plans = 0, left = 0;
    for (var i = 0; i < 7; i++) {
      final stop = stopOf(g, i).stop;
      if (g.any((id) => week[i][id]?.stop == DayStop.done)) done++;
      if (stop == DayStop.planned) left++;
      if (g.any((id) => week[i][id]?.planned ?? false)) plans++;
    }
    final goal = math.max(plans, done + left);
    if (plans == 0 && done == 0) continue;
    final id = g.first;
    final name = lines[n].more ? t.hmOtherKind : id == kWeekRun || id == kWeekGym ? '' : sportName(id).toLowerCase();
    summary.add(plans > 0
        ? id == kWeekGym
            ? t.hmGymOf(done, goal)
            : id == kWeekRun && !lines[n].more
                ? t.hmRunsOf(done, goal)
                : t.hmNamedOf(done, goal, name)
        : id == kWeekGym
            ? t.hmGymDone(done)
            : id == kWeekRun && !lines[n].more
                ? t.hmRuns(done)
                : t.hmNamedCount(done, name));
  }

  return (
    dates: dates,
    lines: lines,
    days: [
      for (var i = 0; i < 7; i++)
        WeekLineDay(t.weekdayInitial(fit.weekdayAt(i)).toUpperCase(), said: said[i], stops: [for (final g in groups) stopOf(g, i)]),
    ],
    today: daysBetween(from, today),
    summary: summary.isNotEmpty
        ? summary.join(', ')
        : fit.rotating
            ? t.rotationTitle
            : started && fit.hasWeeklyGoal
                ? t.goalDaysShort(fit.daysDoneThisWeek, fit.weeklyTarget)
                : t.hmNoPlan,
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
      lines: w.lines,
      days: w.days,
      today: w.today,
      todayWord: t.nutritionToday,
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
