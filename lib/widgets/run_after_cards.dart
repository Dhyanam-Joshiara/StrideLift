import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/best_efforts.dart';
import '../models/interval_plan.dart';
import '../models/run_details.dart';
import '../models/run_plan.dart';
import '../models/workout.dart';
import '../screens/interval_sheet.dart' show runStepName;
import '../services/run_tracker.dart' show RunActivity;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'check_in.dart';
import 'look/look_icon.dart';
import 'plan_parts.dart';
import 'race_parts.dart';
import 'route_view.dart' show RouteStats, routeClock;
import 'run_plan_parts.dart';
import 'shoe_sheet.dart';
import 'ui_kit.dart';

const _tabular = [ui.FontFeature.tabularFigures()];

String effortName(int meters) => distanceName(effortLength(meters) / 1000);

String effortTime(RunBest b) {
  final time = routeClock(b.sec.round());
  return b.approx ? t.beAbout(time) : time;
}

String paceText(double secPerKm) {
  final miles = fit.isMiFor('outdoor-run');
  final per = (miles ? secPerKm * 1.609344 : secPerKm).round();
  return ltr('${per ~/ 60}:${(per % 60).toString().padLeft(2, '0')} /${miles ? 'mi' : 'km'}');
}

bool _wearsShoes(LoggedSession s) =>
    s.exercises.any((e) => [RunActivity.run, RunActivity.walk, RunActivity.hike].any((a) => a.exerciseId == e.id) || e.id == 'running');

List<Widget> runCards(LoggedSession s, {bool rate = true}) {
  final run = fit.isRunSession(s);
  return [
    if (run && planRunWeek(s) != null) RunWeekCard(s),
    if (run || (_wearsShoes(s) && (fit.shoes.isNotEmpty || s.run?.shoe != null))) RunFeelCard(s, rate: rate && run),
    if (fit.withStations(s)) StationPartsCard(s) else if (s.run?.laps.isNotEmpty ?? false) RunLapsCard(s),
    if (raceWeekOf(s) != null) RaceWeekCard(s),
    if (RunBestsCard.shows(s)) RunBestsCard(s),
  ];
}

RunWeekView? planRunWeek(LoggedSession s) {
  final plan = fit.runProgram;
  if (plan == null || s.dayKey.isBefore(plan.from)) return null;
  if (fit.runSessions.lastOrNull != s || runMonday(s.dayKey) != runMonday(todayDate())) return null;
  return fit.runWeekView(runMonday(s.dayKey));
}

class RunWeekCard extends StatelessWidget {
  const RunWeekCard(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final plan = fit.runProgram!;
    final week = planRunWeek(session)!;
    final done = plan.beginner ? fit.levelRuns : [for (final d in week.done) ?d].length;
    final of = plan.beginner ? plan.perWeek : week.runs.length;
    final up = plan.beginner && fit.levelDone;
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: fit.goRunPlan,
        child: SoftCard(
          borderColor: Colors.transparent,
          padding: const EdgeInsets.fromLTRB(18, 14, 16, 14),
          child: Row(children: [
            Icon(up ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.path, size: 22, color: up ? gc.sage : gc.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${t.rpWeekOf(plan.shownWeek(week.index), plan.shownWeeks)} · ${t.rpDoneOf(done > of ? of : done, of)}',
                    style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 2),
                Text(up ? t.rpStepDoneBody : runPlanLine(), style: planBody(gc, size: 13)),
              ]),
            ),
            const SizedBox(width: 8),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

RaceWeekView? raceWeekOf(LoggedSession s) {
  if (fit.racePlan == null || runMonday(s.dayKey) != runMonday(todayDate())) return null;
  final week = fit.raceWeekView(runMonday(s.dayKey));
  return week != null && week.done.any((d) => d.contains(s)) ? week : null;
}

class RaceWeekCard extends StatelessWidget {
  const RaceWeekCard(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final week = raceWeekOf(session)!;
    final done = week.done.where((d) => d.isNotEmpty && !d.contains(null)).length;
    return OptionGroup([
      OptionItem('${t.rpWeekOf(fit.racePlan!.shownWeek(week.index), fit.racePlan!.shownWeeks)} · ${t.rcDone(done, week.sessions.length)}',
          icon: PhosphorIconsRegular.flagCheckered, detail: programmeLine(), onTap: fit.goRunPlan),
    ]);
  }
}

class StationPartsCard extends StatelessWidget {
  const StationPartsCard(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final run = session.run!;
    final runs = [for (final l in run.laps) if (l.kind == RunStepKind.work && l.meters >= 20) l];
    final stations = [for (final l in run.laps) if (l.kind == RunStepKind.station) l];
    int sum(Iterable<RunLap> all) => all.fold(0.0, (a, l) => a + l.sec).round();
    final even = runs.length > 1 && runs.every((l) => (l.meters - runs.first.meters).abs() < runs.first.meters * .1);
    final fastest = even ? runs.reduce((a, b) => b.sec < a.sec ? b : a) : null;
    Widget row(LookIconData look, String name, String time, {String? tag, bool strong = false}) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: MergeSemantics(
            child: Row(children: [
              LookIcon(look, size: 21),
              const SizedBox(width: 10),
              Expanded(
                child: Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  Text(name,
                      style: AppTheme.f(14.5,
                          weight: strong ? FontWeight.w800 : FontWeight.w600, color: gc.text, height: 1.3)),
                  if (tag != null) Text(tag, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.sage)),
                ]),
              ),
              const SizedBox(width: 10),
              Text(time,
                  style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: _tabular)),
            ]),
          ),
        );
    String clock(num sec) => ltr(routeClock(sec.round()));
    return PlanCard(title: t.rcPartsTitle, children: [
      row(LookIcons.stopwatch, t.rcTotal, clock(sum(run.laps)), strong: true),
      if (runs.isNotEmpty) row(LookIcons.run, t.rcRunning, clock(sum(runs)), strong: true),
      if (stations.isNotEmpty) row(LookIcons.sled, t.rcStationsWord, clock(sum(stations)), strong: true),
      Divider(height: 18, thickness: 1, color: gc.border),
      for (final l in run.laps)
        if (l.kind == RunStepKind.work)
          row(LookIcons.run, '${t.rcRun} ${l.rep}, ${stationMeters((l.meters / 10).round() * 10)}', clock(l.sec),
              tag: l == fastest ? t.rcFastest : null)
        else if (l.kind == RunStepKind.station && l.rep >= 1 && l.rep <= run.stations.length)
          if (run.stations[l.rep - 1] case final s when s.meters + s.reps + s.sec > 0)
            row(stationLook(s.id), '${stationName(s.id)}, ${stationAmount(s)}', clock(l.sec)),
    ]);
  }
}

class RunFeelCard extends StatelessWidget {
  const RunFeelCard(this.session, {super.key, required this.rate});

  final LoggedSession session;
  final bool rate;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final shoe = fit.shoeById(session.run?.shoe);
    final race = fit.races.where((r) => fit.raceResult(r) == session).firstOrNull;
    final worn = wornShoeText(shoe);
    return PlanCard(children: [
      if (race != null) ...[
        InfoLine(t.grWas(raceName(race)), icon: PhosphorIconsRegular.flagCheckered),
        const SizedBox(height: 14),
      ],
      if (rate) ...[
        CheckInRow(
          icon: PhosphorIconsRegular.heartbeat,
          label: t.rfHard,
          value: session.strain,
          color: gc.accent,
          words: strainWord,
          onPick: (v) => fit.feelSession(session, stars: false, value: v),
        ),
        if (session.strain == null) ...[
          const SizedBox(height: 4),
          Text(t.rfHardHint, style: planBody(gc, size: 12)),
        ],
        const SizedBox(height: 8),
      ],
      Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () => fit.shoes.isEmpty ? _first(context) : showShoePick(context, session),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(children: [
              Icon(PhosphorIconsRegular.sneaker, size: 17, color: gc.textSecondary),
              const SizedBox(width: 9),
              Expanded(
                child: Text(shoe == null ? t.shTitle : shoeLine(shoe),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
              ),
              if (shoe == null)
                Text(fit.shoes.isEmpty ? t.addTitle : t.shNone,
                    style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              const SizedBox(width: 6),
              Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
            ]),
          ),
        ),
      ),
      if (worn != null) ...[const SizedBox(height: 6), InfoLine(worn)],
    ]);
  }

  Future<void> _first(BuildContext context) async {
    final made = await showShoeEdit(context);
    if (made != null) fit.setSessionShoe(session, made.id);
  }
}

class RunLapsCard extends StatelessWidget {
  const RunLapsCard(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final run = session.run!;
    final average = run.workAverage;
    final miles = fit.isMiFor('outdoor-run');
    String length(double meters) =>
        meters < 1000 && !miles ? ltr('${meters.round()} m') : runLength(meters / 1000, digits: 2);
    TableRow row(String name, RunLap l, {bool strong = false}) {
      final style = AppTheme.f(13.5, weight: strong ? FontWeight.w800 : FontWeight.w500, color: strong ? gc.text : gc.textSecondary)
          .copyWith(fontFeatures: _tabular);
      Widget cell(String text, [TextAlign align = TextAlign.end]) => Padding(
            padding: const EdgeInsetsDirectional.only(top: 6, bottom: 6, end: 2, start: 6),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: align == TextAlign.start ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
              child: Text(text, maxLines: 1, style: style),
            ),
          );
      return TableRow(children: [
        cell(name, TextAlign.start),
        cell(routeClock(l.sec.round())),
        cell(length(l.meters)),
        cell(l.secPerKm == null || l.secPerKm! > 3600 ? '–' : paceText(l.secPerKm!).split(' ').first),
      ]);
    }

    return PlanCard(title: t.rfLaps, children: [
      Table(
        columnWidths: const {
          0: FlexColumnWidth(1.5),
          1: FlexColumnWidth(1),
          2: FlexColumnWidth(1.25),
          3: FlexColumnWidth(1),
        },
        children: [
          for (final l in run.laps)
            row(
                l.kind == RunStepKind.work
                    ? '${runStepName(l.kind, walks: run.walks)} ${l.rep}'
                    : runStepName(l.kind, walks: run.walks),
                l,
                strong: l.kind == RunStepKind.work),
          if (average != null && average.rep > 1)
            row(run.walks ? t.rfLapsAverageWalk : t.rfLapsAverage, average, strong: true),
        ],
      ),
    ]);
  }
}

class RunBestsCard extends StatelessWidget {
  const RunBestsCard(this.session, {super.key});

  final LoggedSession session;

  static bool shows(LoggedSession s) => fit.routesOn && fit.effortsOf(s).isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final marks = fit.effortsOf(session).keys.toList()..sort();
    final first = fit.runSessions.where((s) => fit.effortsOf(s).isNotEmpty).length == 1;
    final longest = fit.longestRunBefore(session.day, days: 4000, except: session);
    final far = longest != null && fit.runKmOf(session) > longest + 0.005;
    return PlanCard(title: t.beTitle, children: [
      for (final m in marks) _row(context, gc, m, first),
      _line(gc, t.routeLongest, ltr('${RouteStats.of(session).distance} ${RouteStats.of(session).unit}'),
          far ? _badge(gc) : null),
      if (!fit.effortsExact(session)) ...[
        const SizedBox(height: 6),
        Text(t.beAboutNote, style: planBody(gc, size: 12)),
      ],
    ]);
  }

  Widget _badge(GymColors gc) => Container(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 9, 4),
        decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(100)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(PhosphorIconsFill.trophy, size: 11, color: gc.accent),
          const SizedBox(width: 4),
          Text(t.routeRecord, style: AppTheme.f(11.5, weight: FontWeight.w800, color: gc.accent)),
        ]),
      );

  Widget _line(GymColors gc, String label, String value, Widget? end) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(children: [
          Expanded(
            flex: 4,
            child: Text(label, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
          ),
          Expanded(
            flex: 4,
            child: Text(value,
                style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: _tabular)),
          ),
          if (end != null)
            Expanded(
              flex: 5,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: FittedBox(fit: BoxFit.scaleDown, child: end),
              ),
            ),
        ]),
      );

  Widget _row(BuildContext context, GymColors gc, int m, bool first) {
    final mine = fit.effortIn(session, m);
    final name = effortName(m);
    if (mine == null) {
      return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 6),
        Text(t.beLeftOut(name), style: planBody(gc, size: 13)),
        LinkButton(t.beBack, onTap: () => fit.judgeEffort(session, m, keep: true)),
      ]);
    }
    final other = fit.runBest(m, except: session);
    final best = other != null && mine.sec < other.sec;
    final time = effortTime(mine);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _line(
          gc,
          name,
          time,
          mine.check
              ? Text(t.beCheck, style: AppTheme.f(12.5, weight: FontWeight.w800, color: gc.accent))
              : best
                  ? _badge(gc)
                  : first || other == null
                      ? null
                      : Text(t.routeYourBest(routeClock(other.sec.round())),
                          style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary))),
      if (mine.check) ...[
        Text(t.beCheckBody(time, name), style: planBody(gc, size: 13)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          ChoicePill(t.beKeep, on: false, onTap: () => _judge(m, true)),
          ChoicePill(t.beLeave, on: false, onTap: () => _judge(m, false)),
        ]),
        const SizedBox(height: 10),
      ],
    ]);
  }

  void _judge(int m, bool keep) {
    HapticFeedback.selectionClick();
    fit.judgeEffort(session, m, keep: keep);
  }
}

class AllBestsCard extends StatelessWidget {
  const AllBestsCard({super.key});

  static List<(int, RunBest)> rows() => [
        for (final m in kEffortMeters)
          if (fit.runBest(m) case final b?) (m, b),
      ];

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final all = rows();
    return SoftCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (m, b) in all)
          Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: () => fit.openWorkout(b.session),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
                child: Row(children: [
                  Expanded(
                    flex: 5,
                    child: Text(effortName(m), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
                  ),
                  Expanded(
                    flex: 6,
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(effortTime(b),
                            maxLines: 1,
                            style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: _tabular)),
                      ),
                      if (b.check) Text(t.beCheck, style: AppTheme.f(12, weight: FontWeight.w700, color: gc.accent)),
                    ]),
                  ),
                  Text(t.shortDate(b.session.dayKey),
                      style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary)),
                  const SizedBox(width: 6),
                  Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
                ]),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 6, 10, 10),
          child: Text([t.beHint, if (all.any((r) => r.$2.approx)) t.beAboutNote].join(' '),
              style: planBody(gc, size: 12)),
        ),
      ]),
    );
  }
}

class PacesCard extends StatelessWidget {
  const PacesCard({super.key});

  static String _span(String a, String b) => a == b ? a : t.tpRange(a, b);

  static String _about(double sec) {
    final step = sec < 3600 ? 5 : 60;
    return routeClock((sec / step).round() * step);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = fit.runFitness;
    if (now == null) return const SizedBox.shrink();
    final f = now.fitness;
    final from = distanceName(f.meters / 1000);
    final time = routeClock(f.sec.round());
    final targets = [
      for (final m in const [5000.0, 10000.0, kHalfMeters, kMarathonMeters])
        if (f.predict(m) case final p?) (distanceName(m / 1000), _span(_about(p.low), _about(p.high))),
    ];
    Widget row(String name, String? hint, String value) => Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                if (hint != null) Text(hint, style: planBody(gc, size: 12.5)),
              ]),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(value,
                  textAlign: TextAlign.end,
                  style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: _tabular)),
            ),
          ]),
        );
    final easy = f.easy;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      PlanCard(title: t.tpTitle, children: [
        Text(t.tpFrom(from, now.approx ? t.beAbout(time) : time, t.shortDate(now.session.dayKey)), style: planBody(gc, size: 13)),
        row(t.tpEasy, t.tpEasyHint, t.tpRange(paceText(easy.fast).split(' ').first, paceText(easy.slow))),
        row(t.tpThreshold, t.tpThresholdHint, paceText(f.threshold)),
        row(t.tpInterval, t.tpIntervalHint, paceText(f.interval)),
      ]),
      if (targets.isNotEmpty) ...[
        const SizedBox(height: 14),
        PlanCard(title: t.tpRaces, children: [
          Text(t.tpRacesHint, style: planBody(gc, size: 13)),
          for (final (name, value) in targets) row(name, null, value),
        ]),
      ],
    ]);
  }
}
