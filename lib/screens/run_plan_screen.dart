import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/race_data.dart';
import '../models/race_plan.dart';
import '../models/run_plan.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/line_track.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/race_day_sheet.dart';
import '../widgets/race_parts.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/ui_kit.dart';
import 'race_setup.dart';
import 'races_screen.dart';

class _Week {
  const _Week(this.index, this.number, this.monday, this.days, {this.easier = false, this.top = false});

  final int index;
  final int number;
  final DateTime monday;
  final List<ProgDay> days;
  final bool easier;
  final bool top;

  int get longest => days.fold(0, (a, d) => math.max(a, d.longest));
  double get hours => days.fold(0, (a, d) => a + d.minutes) / 60;
  int get done => days.where((d) => d.done).length;
}

class RunPlanScreen extends StatefulWidget {
  const RunPlanScreen({super.key});

  @override
  State<RunPlanScreen> createState() => _RunPlanScreenState();
}

class _RunPlanScreenState extends State<RunPlanScreen> {
  final Set<int> _open = {};
  bool _past = false;
  bool _rows = false;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: fit, builder: (context, _) => fit.hasProgramme ? _view(context) : const RacesScreen());

  RunPlan? get _run => fit.runProgram;
  RacePlan? get _race => fit.racePlan;
  int get _weekCount => _run?.shownWeeks ?? _race!.shownWeeks;
  DateTime? get _raceDate => _run?.race ?? _race?.race;
  bool get _beginner => _run?.beginner ?? false;

  List<_Week> _weeks() {
    final run = _run, race = _race;
    if (race != null) {
      return [
        for (final w in fit.raceWeeks)
          _Week(w.index, race.shownWeek(w.index), w.monday, [
            for (final (i, s) in w.sessions.indexed) ProgDay.race(s.day, s.session, w.done[i]),
          ], easier: race.restWeek(w.index), top: w.index == race.building - 1),
      ];
    }
    final top = _beginner ? -1 : run!.factors.lastIndexOf(1);
    return [
      for (final w in fit.runProgramWeeks)
        _Week(w.index, run!.shownWeek(w.index), w.monday, [
          for (final (i, r) in w.runs.indexed) ProgDay.run(r.day, r.run, w.done[i]),
        ], easier: run.restWeek(w.index), top: w.index == top),
    ];
  }

  Widget _view(BuildContext context) {
    const tone = GroundTone.bib;
    final gc = context.gc;
    final weeks = _weeks();
    final now = runMonday(todayDate());
    final here = weeks.where((w) => w.monday == now).firstOrNull;
    final starts = _run?.from ?? _race!.from;
    final finished = !_beginner && here == null && !todayDate().isBefore(starts);
    final ease = fit.dayEase;
    final eased = fit.easedOn(todayDate());
    const gap = SizedBox(height: 12);
    return Ground(
      tone: tone,
      pinned: RaceChoice.now!.name,
      top: _top(tone, here, finished, starts),
      sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (ease != null) ...[EaseCard(ease), gap],
        if (eased != null) ...[
          RaceNote(lines: [eased ? t.rcLeftOut : t.rcEased], look: eased ? LookIcons.bed : LookIcons.leaf, children: [
            QuietButton(t.rcEaseUndo, onTap: () => fit.undoEase(todayDate())),
          ]),
          gap,
        ],
        if (_beginner && fit.levelDone) ...[_levelUp(gc), gap],
        const LegDayNote(),
        const SizedBox(height: 6),
        _beginner ? _ladder(gc) : _line(gc, weeks, here),
        const SizedBox(height: 18),
        Text('${t.rpSick} ${t.rcMissed}',
            style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        const SizedBox(height: 8),
        RaceCalm(other: _race != null),
        SizedBox(height: MediaQuery.paddingOf(context).bottom),
      ]),
    );
  }

  Widget _top(GroundTone tone, _Week? here, bool finished, DateTime starts) {
    final race = _raceDate;
    final today = todayDate();
    final left = race == null ? null : daysBetween(today, race);
    final count = left != null && left >= 0 && !finished;
    final week = here?.number ?? (_beginner ? _run!.level + 1 : null);
    final big = AppTheme.f(76, weight: FontWeight.w800, color: tone.text, height: 1, letterSpacing: -2.5);
    final unit = AppTheme.f(22, weight: FontWeight.w700, color: tone.text, height: 1.15);
    final head = finished || (!count && week == null)
        ? FitTitle(finished ? programmeEnd() : t.rcFirstWeekSoon(t.longDate(starts)),
            style: AppTheme.f(30, weight: FontWeight.w800, color: tone.text, height: 1.1))
        : DisplayScale(
            child: MergeSemantics(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: count
                        ? [Text('$left', style: big), const SizedBox(width: 9), Text(t.rcDaysToGo(left), style: unit)]
                        : [
                            Text(t.rcWeek(week!), style: big.copyWith(fontSize: 52)),
                            const SizedBox(width: 9),
                            Text(t.rcOfWeeks(_weekCount), style: unit),
                          ]),
              ),
            ),
          );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(
            tone: tone,
            label: MaterialLocalizations.of(context).backButtonTooltip,
            icon: PhosphorIconsBold.caretLeft,
            onTap: fit.popRoute),
        const SizedBox(width: 12),
        Expanded(
          child: Text(RaceChoice.now!.name,
              style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.2)),
        ),
        GroundButton(tone: tone, label: t.rcMenu, icon: PhosphorIconsBold.dotsThree, onTap: _menu),
      ]),
      const SizedBox(height: 12),
      head,
      const SizedBox(height: 14),
      finished
          ? _TodayCard(title: programmeEnd(), line: _endLine, look: mostlyDone ? LookIcons.medal : LookIcons.finish, action: t.rcOther, onAction: fit.goRaces)
          : _today(),
      const SizedBox(height: 14),
    ]);
  }

  String get _endLine {
    final d = fit.programmeDone;
    return mostlyDone ? t.rcFinishedBody : d.done == 0 ? t.rcOverNone : t.rcOverBody(d.done, d.all);
  }

  Widget _today() {
    final today = todayDate();
    final race = fit.raceToday;
    final run = _run == null ? null : fit.runToday;
    if (race != null) {
      final s = race.session;
      final day = ProgDay.race(today, s, race.done);
      if (day.done) return _doneCard(day.log);
      final open = [for (final (i, p) in s.parts.indexed) if (race.done[i] == null) p];
      final only = open.length == 1 && open.single.work != RaceWork.stations ? open.single : null;
      return _TodayCard(
        kicker: t.rcToday,
        title: sessionTitle(s),
        line: s.isRace ? raceDayLine() : s.parts.isEmpty ? t.rcEaseSickBody : feelText(s.parts.first.feel),
        look: day.looks.firstOrNull ?? LookIcons.bed,
        action: s.isRace && _race!.kind.tri || s.parts.isEmpty
            ? null
            : only == null
                ? t.rcOpenDay
                : partAction(only.work),
        quiet: fit.dayEase != null,
        onAction: () => only == null ? showProgDay(context, day) : startPart(context, s, only, today),
        onTap: () => showProgDay(context, day),
      );
    }
    if (run != null) {
      final pace = fit.usualRunPace;
      final km = pace == null || run.minutes == 0 || run.kind == RunKind.walkRun ? null : run.sec / pace;
      final day = ProgDay.run(today, run, null);
      return _TodayCard(
        kicker: t.rcToday,
        title: plannedRunTitle(run),
        line: [
          plannedRunDetail(run),
          if (km != null) sentenceCase(t.rcAboutKm(runLength(km))),
        ].join('\n'),
        look: LookIcons.shoe,
        action: t.rcStartRun,
        quiet: fit.dayEase != null,
        onAction: fit.goRun,
        onTap: () => showProgDay(context, day),
      );
    }
    if (fit.runDoneToday && _run != null) {
      return _doneCard(fit.runSessions.where((s) => s.dayKey == today).lastOrNull);
    }
    final next = _race == null ? fit.nextRun : null;
    final later = fit.nextSession;
    final (day, name) = _race != null
        ? (later?.day, later == null ? '' : sessionTitle(later.session))
        : (next?.day, next == null ? '' : plannedRunTitle(next.run));
    return _TodayCard(
      title: t.rcNone,
      line: day == null
          ? ''
          : t.rpNext(daysBetween(today, day) < 7 ? t.weekday(day.weekday) : t.aheadDate(day), name),
      look: LookIcons.bed,
    );
  }

  Widget _doneCard(LoggedSession? log) => _TodayCard(
      title: _race == null ? t.rpRanToday : t.rcAllDone,
      line: programmeLine(),
      look: LookIcons.medal,
      action: log == null ? null : t.healthSeeAll,
      quiet: true,
      onAction: log == null ? null : () => fit.openWorkout(log));

  Widget _line(GymColors gc, List<_Week> weeks, _Week? here) {
    final today = todayDate();
    final past = [for (final w in weeks) if (w.monday.isBefore(runMonday(today))) w];
    final later = [for (final w in weeks) if (w.monday.isAfter(runMonday(today))) w];
    final race = _raceDate;
    final goal = race == null ? null : fit.raceOn(race);
    String amount(_Week w) => _race != null ? t.rcAbout(hoursText(w.hours)) : t.rcLongest(w.longest);
    StopState kept(int done, int all) => all > 0 && done * 3 >= all * 2 ? StopState.done : StopState.open;
    LineStop stop(_Week w, {bool past = false}) => LineStop(
          id: 'w${w.monday.toIso8601String()}',
          title: !past && w.top
              ? t.rcTop(w.number)
              : w.easier
                  ? t.rcEasier(w.number)
                  : t.rcWeek(w.number),
          time: past ? t.rcDone(w.done, w.days.length) : amount(w),
          past: past,
          state: past ? kept(w.done, w.days.length) : StopState.open,
          body: _open.contains(w.index) ? _weekRows(gc, w, past) : null,
          onTap: () => _toggle(w.index),
        );
    final done = past.fold(0, (a, w) => a + w.done), all = past.fold(0, (a, w) => a + w.days.length);
    return LineTrack(
      highlight: false,
      stops: [
        if (past.length > 1 && !_past)
          LineStop(
              id: 'past',
              title: t.rcWeeksDone(past.first.number, past.last.number),
              time: t.rcDone(done, all),
              state: kept(done, all),
              past: true,
              onTap: () => setState(() => _past = true))
        else
          for (final w in past) stop(w, past: true),
        if (here != null)
          LineStop(
              id: 'now',
              title: t.rpWeekOf(here.number, _weekCount),
              state: StopState.now,
              anchor: 24,
              body: _thisWeek(gc, here)),
        for (final w in later) stop(w),
        if (race != null)
          LineStop(
              id: 'race',
              title: goal == null ? t.rcRaceDay : raceName(goal),
              time: t.shortDate(race),
              icon: LookIcons.finish,
              onTap: goal == null ? null : () => showRaceSheet(context, race: goal)),
      ],
      openEnd: race == null,
    );
  }

  void _toggle(int index) {
    HapticFeedback.selectionClick();
    setState(() => _open.contains(index) ? _open.remove(index) : _open.add(index));
  }

  Widget _weekHead(GymColors gc, String title, String end, {VoidCallback? onTap}) => Semantics(
        button: onTap != null,
        child: Pressable(
          scale: 0.99,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                children: [
                  Text(title, style: AppTheme.f(19, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                  Text(end, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                ]),
          ),
        ),
      );

  Widget _thisWeek(GymColors gc, _Week w) {
    final rows = _rows || lookBig(context) || lookNarrow(context) || w.days.length > 5;
    return Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _weekHead(gc, t.rpWeekOf(w.number, _weekCount), t.rcDone(w.done, w.days.length),
            onTap: () => setState(() => _rows = !_rows)),
        const SizedBox(height: 4),
        if (rows)
          for (final d in w.days) ProgDayRow(d)
        else
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final d in w.days) Expanded(child: _circle(gc, d)),
          ]),
      ]),
    );
  }

  Widget _weekRows(GymColors gc, _Week w, bool past) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _weekHead(gc, w.easier ? t.rcEasier(w.number) : t.rcWeek(w.number),
              past ? t.rcDone(w.done, w.days.length) : t.rcAbout(hoursText(w.hours)),
              onTap: () => _toggle(w.index)),
          for (final d in w.days) ProgDayRow(d),
        ]),
      );

  Widget _circle(GymColors gc, ProgDay d) {
    final today = d.day == todayDate();
    final fill = d.done ? gc.text : today ? kBib : Colors.transparent;
    final on = d.done ? gc.bg : today ? kInk : gc.text;
    return Semantics(
      button: true,
      label: d.said,
      excludeSemantics: true,
      onTap: () => showProgDay(context, d),
      child: Pressable(
        scale: 0.94,
        onTap: () => showProgDay(context, d),
        child: Column(children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(today ? t.rcToday : t.weekdayShort(d.day.weekday),
                style: AppTheme.f(14,
                    weight: FontWeight.w700, color: today ? gc.text : gc.textSecondary, height: 1.3)),
          ),
          const SizedBox(height: 4),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
                color: fill,
                shape: BoxShape.circle,
                border: d.done || today ? null : Border.all(color: gc.textTertiary, width: 2.5)),
            child: Center(
              child: d.done
                  ? Icon(PhosphorIconsBold.check, size: 19, color: on)
                  : Row(mainAxisSize: MainAxisSize.min, children: [
                      for (final look in d.looks.isEmpty ? const [LookIcons.bed] : d.looks.take(2))
                        LookIcon(look, size: d.looks.length > 1 ? 17 : 23, color: on, accent: today ? kInk : null),
                    ]),
            ),
          ),
          const SizedBox(height: 4),
          Text(d.minutes == 0 ? '' : t.rcMin(d.minutes),
              textAlign: TextAlign.center,
              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.2)),
        ]),
      ),
    );
  }

  Widget _levelUp(GymColors gc) {
    final plan = _run!;
    final last = plan.level >= plan.weeks - 1;
    return RaceNote(
      look: LookIcons.medal,
      title: last ? t.rpStepLast : t.rpStepDone(plan.level + 1),
      lines: [last ? t.rpStepLastBody : t.rpStepDoneBody],
      children: [
        if (last)
          GoButton(label: t.rcOther, height: 50, onTap: fit.goRaces)
        else ...[
          GoButton(label: t.rpStepNext(plan.level + 2), height: 50, onTap: () => fit.setRunLevel(plan.level + 1)),
          Center(child: LinkButton(t.rpStepRepeat, onTap: () => fit.setRunLevel(plan.level))),
        ],
      ],
    );
  }

  Widget _ladder(GymColors gc) {
    final plan = _run!;
    final week = fit.runWeekView(runMonday(todayDate()));
    return LineTrack(stops: [
      for (var i = 0; i < plan.weeks; i++)
        if (i == plan.level)
          LineStop(
            id: 'l$i',
            title: t.rcWeek(i + 1),
            state: StopState.now,
            anchor: 24,
            body: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                _weekHead(gc, t.rpWeekOf(i + 1, plan.weeks),
                    t.rpDoneOf(math.min(fit.levelRuns, plan.perWeek), plan.perWeek)),
                Text(plannedRunDetail(RunPlan.ladderRun(i)),
                    style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                const SizedBox(height: 6),
                if (week != null)
                  for (final (k, r) in week.runs.indexed) ProgDayRow(ProgDay.run(r.day, r.run, week.done[k])),
              ]),
            ),
          )
        else
          LineStop(
              id: 'l$i',
              title: t.rcWeek(i + 1),
              tag: plannedRunDetail(RunPlan.ladderRun(i)),
              state: i < plan.level ? StopState.done : StopState.open,
              onTap: () => _jump(i)),
    ]);
  }

  Future<void> _jump(int level) async {
    final ok = await askConfirm(context,
        title: t.rpSwitchTitle(level + 1), body: t.rpSwitchBody, confirmLabel: t.rpSwitch, cancelLabel: t.cancel);
    if (ok) fit.setRunLevel(level);
  }

  Future<void> _end() async {
    final ok = await askConfirm(context,
        title: t.rcEnd, body: t.rcEndBody, confirmLabel: t.rcEnd, cancelLabel: t.cancel, danger: true);
    if (ok) _run != null ? fit.endRunProgram() : fit.endRacePlan();
  }

  void _menu() {
    final page = context;
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        void go(VoidCallback act) {
          Navigator.of(sheet).pop();
          act();
        }

        return AppSheet(children: [
          SheetTitle(RaceChoice.now?.name ?? t.rcTitle),
          const SizedBox(height: 16),
          OptionGroup([
            OptionItem(t.rpChangeDays, icon: PhosphorIconsRegular.calendarDots, onTap: () => go(() => showProgrammeDays(page))),
            if (_race?.kind == RaceKind.stations) ...[
              OptionItem(t.rcGym, icon: PhosphorIconsRegular.barbell, onTap: () => go(() => _kit(page))),
              OptionItem(t.rcTryRace,
                  icon: PhosphorIconsRegular.flagCheckered,
                  detail: t.rcTryRaceHint,
                  onTap: () => go(() => startStations(page, _race!.raceSession.mix!))),
            ],
            OptionItem(t.rcMyRaces, icon: PhosphorIconsRegular.flag, onTap: () => go(() => showMyRaces(page))),
            OptionItem(t.rcOther, icon: PhosphorIconsRegular.swap, onTap: () => go(fit.goRaces)),
            OptionItem(t.rcEnd, icon: PhosphorIconsRegular.x, danger: true, onTap: () => go(_end)),
          ]),
        ]);
      },
    );
  }

  void _kit(BuildContext context) => showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheet) => ListenableBuilder(
          listenable: fit,
          builder: (_, _) => AppSheet(children: [
            StationKit(missing: fit.racePlan?.missing ?? const {}, onChange: fit.setMissing),
            const SizedBox(height: 16),
            GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(sheet).pop()),
          ]),
        ),
      );
}

void showProgrammeDays(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (_, _) {
          final run = fit.runProgram, race = fit.racePlan;
          final clash = race?.closeBigDays ?? (run == null || run.beginner ? const [] : runClashes(run.days));
          return AppSheet(children: [
            SheetTitle(t.rcWhichDay),
            const SizedBox(height: 14),
            if (run != null && run.beginner)
              RunWeekdays(days: run.days, onDays: fit.setRunDays)
            else if (run != null)
              SlotDays(
                  names: [for (final s in RunPlan.slots[run.days.length]!) runKindName(s)],
                  days: run.days,
                  onDays: fit.setRunDays)
            else if (race != null)
              SlotDays(names: [for (final s in race.slots) slotName(s)], days: race.days, onDays: fit.setRaceDays),
            if (fit.programmeDone.done > 0) ...[
              const SizedBox(height: 10),
              Text(t.rcDaysKept,
                  style: AppTheme.f(14, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.4)),
            ],
            for (final (a, b) in clash.take(1)) ...[
              const SizedBox(height: 10),
              Text(t.rcClose(t.weekday(a), t.weekday(b)),
                  style: AppTheme.f(14, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.4)),
            ],
            const SizedBox(height: 18),
            GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(sheet).pop()),
          ]);
        },
      ),
    );

class _TodayCard extends StatelessWidget {
  const _TodayCard(
      {this.kicker, required this.title, required this.line, required this.look, this.action, this.onAction, this.onTap, this.quiet = false});

  final String? kicker;
  final String title;
  final String line;
  final LookIconData look;
  final String? action;
  final VoidCallback? onAction;
  final VoidCallback? onTap;
  final bool quiet;

  @override
  Widget build(BuildContext context) {
    const soft = Color(0xFFC6D0E2);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: kInk, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: onTap != null,
          child: Pressable(
            scale: 0.99,
            onTap: onTap,
            child: Row(children: [
              LookIcon(look, size: 32, color: Colors.white, accent: kBib),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (kicker != null)
                    Text(kicker!, style: AppTheme.f(14, weight: FontWeight.w600, color: soft, height: 1.3)),
                  Text(title, style: AppTheme.f(19, weight: FontWeight.w700, color: Colors.white, height: 1.25)),
                  if (line.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(line, style: AppTheme.f(14, weight: FontWeight.w500, color: soft, height: 1.35)),
                  ],
                ]),
              ),
              if (onTap != null) const Icon(PhosphorIconsBold.caretRight, size: 15, color: soft),
            ]),
          ),
        ),
        if (action != null) ...[
          const SizedBox(height: 12),
          GoButton(
              label: action!,
              height: 50,
              onTap: onAction,
              color: quiet ? const Color(0xFF1F2B42) : kBib,
              onColor: quiet ? Colors.white : kInk),
        ],
      ]),
    );
  }
}

class EaseCard extends StatelessWidget {
  const EaseCard(this.ease, {super.key});

  final DayEase ease;

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final session = fit.raceToday?.session.easier;
    final run = fit.runProgram == null ? null : fit.runToday;
    final easier = session != null
        ? sessionTitle(session)
        : run == null
            ? ''
            : plannedRunTitle(fit.runProgram!.lighterRun(run, fit.runWeekView(runMonday(today))?.index ?? 0));
    final rest = ease != DayEase.tired || (session?.parts.isEmpty ?? false);
    void take(bool r) {
      HapticFeedback.lightImpact();
      fit.easeDay(today, rest: r);
    }

    return RaceNote(
      look: ease == DayEase.tired ? LookIcons.leaf : LookIcons.bed,
      title: switch (ease) {
        DayEase.sick => t.rcEaseSick,
        DayEase.pain => t.rcEasePain,
        DayEase.tired => t.rcEaseTired,
      },
      lines: [
        switch (ease) {
          DayEase.sick => t.rcEaseSickBody,
          DayEase.pain => t.rcEasePainBody,
          DayEase.tired => rest ? t.rcEaseSickBody : t.rcEaseTiredBody(easier),
        },
      ],
      children: [
        GoButton(label: rest ? t.rcEaseRest : t.rcEaseTake, height: 50, onTap: () => take(rest)),
        const SizedBox(height: 4),
        Center(child: LinkButton(t.rcEaseKeep, onTap: () => fit.keepDay(today))),
      ],
    );
  }
}
