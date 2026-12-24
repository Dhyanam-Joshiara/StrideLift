import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/run_details.dart';
import '../models/run_plan.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/plan_parts.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/svg_icon.dart';
import '../widgets/track_lanes.dart';
import '../widgets/ui_kit.dart';

class RunPlanScreen extends StatefulWidget {
  const RunPlanScreen({super.key});

  @override
  State<RunPlanScreen> createState() => _RunPlanScreenState();
}

class _RunPlanScreenState extends State<RunPlanScreen> {
  bool _choosing = false;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final plan = fit.runProgram;
          final asking = plan == null || _choosing;
          return SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              key: ValueKey(asking),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                ScreenHeader(
                  title: t.rpTitle,
                  titleSize: 22,
                  onBack: asking && plan != null ? () => setState(() => _choosing = false) : fit.popRoute,
                ),
                const SizedBox(height: 18),
                if (asking)
                  _Setup(onDone: () => setState(() => _choosing = false))
                else
                  _Plan(plan: plan, onChange: () => setState(() => _choosing = true)),
              ]),
            ),
          );
        },
      );
}

class _Setup extends StatefulWidget {
  const _Setup({required this.onDone});

  final VoidCallback onDone;

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  RunGoal? _goal;
  List<int> _days = RunPlan.usualDays[3]!;
  DateTime? _race = fit.nextRace?.date;
  bool? _base;

  void _choose(RunGoal? g) {
    HapticFeedback.selectionClick();
    setState(() {
      _goal = g;
      _base = null;
      if (g == RunGoal.first5k) _days = RunPlan.usualDays[3]!;
    });
  }

  void _start(RunGoal goal) {
    final fitted = RunPlan.fitTo(goal, todayDate(), race: _race, days: _days);
    fit.startRunProgram(RunPlan(
        goal: goal,
        days: _days,
        from: fitted.from,
        first: fitted.first,
        race: goal == RunGoal.first5k ? null : _race));
    HapticFeedback.mediumImpact();
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final goal = _goal;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.rpAsk, style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text)),
      const SizedBox(height: 12),
      OptionGroup([
        for (final g in RunGoal.values)
          if (goal == null || goal == g)
            OptionItem(runGoalName(g),
                detail: g == RunGoal.first5k ? t.rpGoal5kHint : t.rpGoalWeeks(g.weeks),
                selected: goal == g,
                onTap: () => _choose(goal == g ? null : g)),
      ]),
      const SizedBox(height: 14),
      if (goal != null) ...[
        ...goal == RunGoal.first5k ? _beginner(gc) : _racing(context, gc, goal),
        const SizedBox(height: 14),
        Text(t.rpCalm, textAlign: TextAlign.center, style: planBody(gc, size: 12.5)),
      ] else
        const RaceList(),
    ]);
  }

  List<Widget> _beginner(GymColors gc) => [
        PlanCard(title: t.rpDays, children: [
          const SizedBox(height: 4),
          RunWeekdays(days: _days, onDays: (d) => setState(() => _days = d)),
          const SizedBox(height: 16),
          Text(t.rpPreview5k, style: planBody(gc)),
        ]),
        const SizedBox(height: 16),
        PrimaryButton(label: t.rpStart, onTap: () => _start(RunGoal.first5k)),
      ];

  List<Widget> _racing(BuildContext context, GymColors gc, RunGoal goal) {
    final today = todayDate();
    final race = _race;
    final fitted = RunPlan.fitTo(goal, today, race: race, days: _days);
    final longest = fit.longestRunBefore(DateTime.now());
    final ready = (longest ?? 0) >= goal.baseKm || _base == true;
    final firstLong = RunPlan.longMinutes(goal, _days.length, kRunFactors[goal]![fitted.first]);
    final longestMin = _longestMinutes();
    final jump = fitted.first > 0 && longestMin > 0 && firstLong > longestMin * 1.4;
    final short = fitted.start == PlanStart.tooShort;
    final easier = goal.shorter!;
    return [
      PlanCard(children: [
        Row(children: [
          Expanded(child: Text(t.rpPerWeek, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text))),
          for (final n in RunPlan.slots.keys) ...[
            if (n > 3) const SizedBox(width: 6),
            ChoicePill('$n',
                on: _days.length == n, onTap: () => setState(() => _days = RunPlan.usualDays[n]!)),
          ],
        ]),
        const SizedBox(height: 10),
        Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: () async {
              final day = await pickRaceDate(context, race);
              if (day != null && mounted) setState(() => _race = day);
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(children: [
                Text(t.rpRaceDate, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(race == null ? t.rpRaceNone : t.shortDateYear(race),
                      textAlign: TextAlign.end,
                      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
                ),
                if (race != null)
                  Semantics(
                    button: true,
                    label: t.rpRaceNone,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() => _race = null),
                      child: SizedBox(
                          width: 44, height: 44, child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary)),
                    ),
                  )
                else ...[
                  const SizedBox(width: 6),
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ],
              ]),
            ),
          ),
        ),
      ]),
      const SizedBox(height: 12),
      PlanCard(title: t.rpDays, children: [
        Text(t.rpDaysHint, style: planBody(gc, size: 12.5)),
        const SizedBox(height: 8),
        RunDaysPicker(days: _days, onDays: (d) => setState(() => _days = d)),
      ]),
      const SizedBox(height: 12),
      if (!ready)
        PlanCard(children: [
          Text(t.rpBaseAsk(runLength(goal.baseKm)),
              style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.35)),
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            ChoicePill(t.rpYes, on: false, onTap: () => setState(() => _base = true)),
            ChoicePill(t.rpNotYet, on: _base == false, onTap: () => setState(() => _base = false)),
          ]),
          if (_base == false) ...[
            const SizedBox(height: 14),
            Text(t.rpBaseMissing(runGoalName(easier)), style: planBody(gc)),
            const SizedBox(height: 14),
            PrimaryButton(label: t.rpChooseGoal(runGoalName(easier)), onTap: () => _choose(easier)),
          ],
        ])
      else ...[
        PlanCard(children: [
          InfoLine(t.rpPreview(_days.length, firstLong, RunPlan.longMinutes(goal, _days.length, 1)),
              icon: PhosphorIconsRegular.path),
          if (fitted.start == PlanStart.later) ...[
            const SizedBox(height: 12),
            InfoLine(t.rpStartsOn(t.longDate(fitted.from)), icon: PhosphorIconsRegular.calendarBlank),
          ],
          if (fitted.start == PlanStart.late) ...[
            const SizedBox(height: 12),
            InfoLine(t.rpStartsLate(goal.weeks - fitted.first, fitted.first + 1),
                icon: PhosphorIconsRegular.calendarBlank),
          ],
          if (short) ...[
            const SizedBox(height: 12),
            InfoLine(t.rpTooShort(goal.weeks - fitted.first, t.shortDateYear(fitted.better!))),
          ] else if (jump) ...[
            const SizedBox(height: 12),
            InfoLine(t.rpBigStep(firstLong)),
          ],
        ]),
        const SizedBox(height: 16),
        if (short || jump) ...[
          PrimaryButton(label: t.rpChooseGoal(runGoalName(easier)), onTap: () => _choose(easier)),
          Center(child: LinkButton(t.rpStartAnyway, onTap: () => _start(goal))),
        ] else
          PrimaryButton(label: t.rpStart, onTap: () => _start(goal)),
      ],
    ];
  }

  int _longestMinutes() {
    final from = shiftDays(todayDate(), -30);
    return fit.runSessions
        .where((s) => !s.dayKey.isBefore(from))
        .fold(0, (m, s) => math.max(m, fit.runSecOf(s) ~/ 60));
  }
}

class _Plan extends StatelessWidget {
  const _Plan({required this.plan, required this.onChange});

  final RunPlan plan;
  final VoidCallback onChange;

  Future<void> _end(BuildContext context) async {
    final ok = await askConfirm(context,
        title: t.rpEnd, body: t.rpEndBody, confirmLabel: t.rpEnd, cancelLabel: t.cancel, danger: true);
    if (ok) fit.endRunProgram();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const gap = SizedBox(height: 12);
    final monday = runMonday(todayDate());
    final week = fit.runWeekView(monday);
    final finished = week == null && !todayDate().isBefore(plan.from);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _top(week, finished),
      if (plan.beginner) ...[
        if (fit.levelDone) ...[gap, _levelUp(gc)],
        if (!fit.levelDone || plan.level < plan.weeks - 1) ...[gap, _ladder(context, gc)],
      ] else ...[
        if (week != null && week.runs.isNotEmpty) ...[gap, _week(gc, week)],
        if (fit.runProgramWeeks.length > 1) ...[gap, _all(gc)],
      ],
      gap,
      const RaceList(),
      gap,
      OptionGroup([
        OptionItem(t.rpChangeDays, icon: PhosphorIconsRegular.calendarDots, onTap: () => showRunDaysSheet(context)),
        OptionItem(t.rpChange, icon: PhosphorIconsRegular.swap, onTap: onChange),
        OptionItem(t.rpEnd, icon: PhosphorIconsRegular.x, danger: true, onTap: () => _end(context)),
      ]),
      const SizedBox(height: 14),
      Text('${t.rpSick} ${t.rpCalm}', textAlign: TextAlign.center, style: planBody(gc, size: 12.5)),
    ]);
  }

  Widget _top(RunWeekView? week, bool finished) {
    final today = fit.runToday;
    final next = fit.nextRun;
    final white = Colors.white.withValues(alpha: 0.9);
    final (title, body) = finished
        ? (t.rpFinished, t.rpFinishedBody)
        : today != null
            ? (plannedRunTitle(today), plannedRunDetail(today))
            : fit.runDoneToday
                ? (fit.runPlannedOn(todayDate()) == null ? t.rpRanToday : t.heroDone, next == null ? '' : _nextText(next))
                : (week == null ? runPlanPlace() : t.rpNoneToday, next == null ? '' : _nextText(next));
    return TrackCard(
      progress: plan.beginner
          ? (plan.level + math.min(1, fit.levelRuns / plan.perWeek)) / plan.weeks
          : finished
              ? 1
              : ((week?.index ?? plan.first) + 1) / plan.weeks,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('${runGoalName(plan.goal)}${week == null ? '' : ' · ${t.rpWeekOf(week.index + 1, plan.weeks)}'}',
            style: AppTheme.f(13, weight: FontWeight.w700, color: white)),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 48),
          child: Text(title, style: AppTheme.f(24, weight: FontWeight.w800, color: Colors.white, height: 1.15)),
        ),
        if (body.isNotEmpty) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 48),
            child: Text(body, style: AppTheme.f(14, weight: FontWeight.w500, color: white, height: 1.4)),
          ),
        ],
        if (today != null) ...[
          const SizedBox(height: 16),
          PrimaryButton(label: t.runStart, icon: Ic.play, bg: kBib, fg: kInk, onTap: fit.goRun),
        ],
      ]),
    );
  }

  String _nextText(({DateTime day, PlannedRun run}) next) =>
      t.rpNext(daysBetween(todayDate(), next.day) < 7 ? t.weekday(next.day.weekday) : t.shortDate(next.day),
          plannedRunTitle(next.run));

  Widget _levelUp(GymColors gc) {
    final last = plan.level >= plan.weeks - 1;
    return PlanCard(title: last ? t.rpStepLast : t.rpStepDone(plan.level + 1), children: [
      Text(last ? t.rpStepLastBody : t.rpStepDoneBody, style: planBody(gc)),
      const SizedBox(height: 14),
      if (last)
        PrimaryButton(label: t.rpChange, onTap: onChange)
      else ...[
        PrimaryButton(label: t.rpStepNext(plan.level + 2), onTap: () => fit.setRunLevel(plan.level + 1)),
        Center(child: LinkButton(t.rpStepRepeat, onTap: () => fit.setRunLevel(plan.level))),
      ],
    ]);
  }

  Widget _ladder(BuildContext context, GymColors gc) => PlanCard(title: t.rpAllWeeks, children: [
        for (var i = 0; i < plan.weeks; i++)
          Semantics(
            button: true,
            selected: i == plan.level,
            child: Pressable(
              scale: 0.98,
              onTap: i == plan.level ? null : () => _jump(context, i),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    SizedBox(
                      width: 30,
                      child: i < plan.level
                          ? Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Icon(PhosphorIconsFill.checkCircle, size: 19, color: gc.sage))
                          : Text('${i + 1}',
                              style: AppTheme.f(15,
                                  weight: FontWeight.w800, color: i == plan.level ? gc.accent : gc.textTertiary)),
                    ),
                    Expanded(
                      child: Text(plannedRunDetail(RunPlan.ladderRun(i)),
                          style: AppTheme.f(13.5,
                              weight: i == plan.level ? FontWeight.w700 : FontWeight.w500,
                              color: i == plan.level ? gc.text : gc.textSecondary,
                              height: 1.35)),
                    ),
                    if (i == plan.level) ...[
                      const SizedBox(width: 8),
                      Text(ltr('${math.min(fit.levelRuns, plan.perWeek)}/${plan.perWeek}'),
                          semanticsLabel: t.rpDoneOf(math.min(fit.levelRuns, plan.perWeek), plan.perWeek),
                          style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
                    ],
                  ]),
                ),
              ),
            ),
          ),
      ]);

  Future<void> _jump(BuildContext context, int level) async {
    final ok = await askConfirm(context,
        title: t.rpSwitchTitle(level + 1), body: t.rpSwitchBody, confirmLabel: t.rpSwitch, cancelLabel: t.cancel);
    if (ok) fit.setRunLevel(level);
  }

  Widget _week(GymColors gc, RunWeekView week) {
    final done = [for (final d in week.done) ?d];
    final minutes = week.runs.fold(0, (a, r) => a + r.run.minutes);
    final ran = done.toSet().fold(0, (a, s) => a + fit.runSecOf(s) ~/ 60);
    return PlanCard(title: t.rpThisWeek, children: [
      Text(
          [t.rpDoneOf(done.length, week.runs.length), if (minutes > 0) t.rpMinutesOf(ran, minutes)].join(' · '),
          style: planBody(gc, size: 13)),
      const SizedBox(height: 6),
      for (final (i, r) in week.runs.indexed) _row(gc, r, week.done[i]?.dayKey, () {
        final s = week.done[i];
        if (s != null) fit.openWorkout(s);
      }),
    ]);
  }

  Widget _row(GymColors gc, DatedRun r, DateTime? ran, VoidCallback open) {
    final today = r.day == todayDate();
    final done = ran != null;
    final other = ran == null || ran == r.day ? null : t.rpDoneOn(t.weekday(ran.weekday));
    return Semantics(
      label: '${t.weekday(r.day.weekday)}, ${plannedRunTitle(r.run)}, ${other ?? (done ? t.rpDone : t.rpPlanned)}',
      button: done,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.98,
        onTap: done ? open : null,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 46),
          child: Row(children: [
            SizedBox(
              width: 48,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(t.weekdayShort(r.day.weekday),
                    style: AppTheme.f(14, weight: FontWeight.w700, color: today ? gc.accent : gc.textSecondary)),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(plannedRunTitle(r.run),
                    style: AppTheme.f(14.5, weight: today ? FontWeight.w800 : FontWeight.w600, color: gc.text)),
                if (other != null) Text(other, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 8),
            Icon(done ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.circle,
                size: 21, color: done ? gc.sage : gc.textTertiary.withValues(alpha: 0.5)),
          ]),
        ),
      ),
    );
  }

  Widget _all(GymColors gc) {
    final weeks = fit.runProgramWeeks;
    final now = runMonday(todayDate());
    int planned(RunWeekView w) => w.runs.fold(0, (a, r) => a + r.run.minutes);
    int ran(RunWeekView w) => {for (final d in w.done) ?d}.fold(0, (a, s) => a + fit.runSecOf(s) ~/ 60);
    final top = weeks.fold(1, (m, w) => math.max(m, math.max(planned(w), ran(w))));
    const height = 84.0;
    Widget key(Color color, String text) => Row(mainAxisSize: MainAxisSize.min, children: [
          Container(
              width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 7),
          Text(text, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
        ]);
    return PlanCard(title: t.rpAllWeeks, children: [
      Wrap(spacing: 18, runSpacing: 6, children: [key(gc.bgRaised2, t.rpPlanned), key(gc.accent, t.rpDone)]),
      const SizedBox(height: 14),
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (final w in weeks)
          Expanded(
            child: Semantics(
              label: '${t.rpWeekOf(w.index + 1, plan.weeks)}, ${t.rpMinutesOf(ran(w), planned(w))}',
              excludeSemantics: true,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  height: height,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  alignment: Alignment.bottomCenter,
                  child: Stack(alignment: Alignment.bottomCenter, children: [
                    _bar(math.max(4, height * planned(w) / top), gc.bgRaised2),
                    if (ran(w) > 0) _bar(math.max(4, height * ran(w) / top), gc.accent),
                  ]),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  child: Text('${w.index + 1}',
                      style: AppTheme.f(12,
                          weight: w.monday == now ? FontWeight.w800 : FontWeight.w600,
                          color: w.monday == now ? gc.accent : gc.textTertiary)),
                ),
              ]),
            ),
          ),
      ]),
    ]);
  }

  Widget _bar(double height, Color color) => Container(
      height: height, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)));
}

class RaceList extends StatelessWidget {
  const RaceList({super.key});

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final next = fit.nextRace;
    final past = [for (final r in fit.races.reversed) if (r.date.isBefore(today)) r];
    String when(GoalRace r) => [
          if (r.date == today) t.grToday else t.grIn(daysBetween(today, r.date)),
          t.shortDateYear(r.date),
          if (r.goalSec != null) t.grGoalLine(ltr(goalClock(r.goalSec!))),
        ].join(' · ');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OptionGroup([
        if (next != null)
          OptionItem(raceName(next),
              icon: PhosphorIconsRegular.flagCheckered,
              detail: when(next),
              onTap: () => showRaceSheet(context, race: next))
        else
          OptionItem(t.grAdd,
              icon: PhosphorIconsRegular.flagCheckered,
              detail: t.grAddHint,
              onTap: () => showRaceSheet(context, km: fit.runProgram?.goal.km)),
      ]),
      if (past.isNotEmpty) ...[
        const SizedBox(height: 18),
        SectionLabel(t.grPast),
        const SizedBox(height: 8),
        OptionGroup([
          for (final r in past.take(6))
            OptionItem(raceName(r),
                detail: [
                  t.shortDateYear(r.date),
                  if (fit.raceResult(r) case final s?) runResultText(s) else t.grNoResult,
                ].join(' · '),
                onTap: () => switch (fit.raceResult(r)) {
                      final s? => fit.openWorkout(s),
                      _ => showRaceSheet(context, race: r),
                    }),
        ]),
      ],
    ]);
  }
}
