import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/best_efforts.dart';
import '../models/interval_plan.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../models/race_data.dart';
import '../models/run_details.dart';
import '../models/run_plan.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'race_parts.dart' show raceKindName;
import 'route_view.dart' show routeClock;
import 'split_names.dart' show sportName;
import 'ui_kit.dart';

String runLength(double km, {int digits = 1}) {
  final miles = fit.isMiFor('outdoor-run');
  final shown = (miles ? km / kKmPerMile : km).toStringAsFixed(digits);
  return ltr('${decimalText(shown.endsWith('.0') ? shown.substring(0, shown.length - 2) : shown)} ${miles ? 'mi' : 'km'}');
}

String distanceName(double km) {
  if ((km - kHalfMeters / 1000).abs() < 0.15) return t.rpHalf;
  if ((km - kMarathonMeters / 1000).abs() < 0.25) return t.rpMarathon;
  final near = (km * 1000).round();
  if (near < 1000) return ltr('$near m');
  if (near % 500 == 0) return ltr('${fmt(near % 1000 == 0 ? near ~/ 1000 : near / 1000)} km');
  return runLength(km);
}

String runGoalName(RunGoal g) => switch (g) {
      RunGoal.first5k => t.rpGoal5k,
      RunGoal.faster5k => t.rcFaster5k,
      _ => distanceName(g.km),
    };

String raceName(GoalRace r) => r.name.isNotEmpty
    ? r.name
    : switch (RaceKind.values.asNameMap()[r.kind]) {
        RaceKind.stations => t.rcFitnessRace,
        final k? => raceKindName(k),
        _ => distanceName(r.km),
      };

String raceResultText(GoalRace r, LoggedSession s) => r.kind.isEmpty
    ? runResultText(s)
    : routeClock([for (final x in fit.sessions) if (x.dayKey == r.date) x.durationSec].fold(0, (a, b) => a + b));

String runKindName(RunKind k) => switch (k) {
      RunKind.walkRun => t.rpKindWalkRun,
      RunKind.easy => t.rpKindEasy,
      RunKind.long => t.rpKindLong,
      RunKind.quality => t.rpKindFast,
      RunKind.steady => t.rpKindSteady,
      RunKind.recovery => t.rpKindRecovery,
      RunKind.race => t.rpKindRace,
    };

String plannedRunName(PlannedRun r) => r.kind == RunKind.walkRun && r.work.length == 1 ? t.rpKindRun : runKindName(r.kind);

String plannedRunTitle(PlannedRun r) =>
    r.steps.isEmpty ? runKindName(r.kind) : t.rpRunMinutes(plannedRunName(r), r.minutes);

String plannedRunDetail(PlannedRun r) {
  final work = r.work;
  if (r.kind == RunKind.race) return raceDayLine();
  if (work.isEmpty) return t.rpEasyHint;
  final push = routeClock(work.first.sec);
  if (r.kind == RunKind.steady) return t.rpSteadySteps(work.length, push);
  if (work.length == 1) return t.rpRunSteps(push);
  final easy = routeClock(r.steps.firstWhere((s) => s.kind == RunStepKind.rest).sec);
  return r.kind == RunKind.walkRun
      ? t.rpWalkSteps(work.length, push, easy)
      : t.rpFastSteps(work.length, push, easy);
}

bool get mostlyDone {
  final d = fit.programmeDone;
  return d.all > 0 && d.done * 3 >= d.all * 2;
}

String programmeEnd() => mostlyDone ? t.rcFinished : t.rcOver;

String raceDayLine() => fit.hasProgramme && mostlyDone ? t.grToday : t.rcRaceCalm;

String runPlanPlace() {
  final plan = fit.runProgram;
  if (plan == null) return '';
  final index = fit.runWeekView(runMonday(todayDate()))?.index;
  if (index != null) return t.rpWeekOf(plan.shownWeek(index), plan.shownWeeks);
  return todayDate().isBefore(plan.from) ? t.rpNotStarted(t.aheadDate(plan.from)) : programmeEnd();
}

String runPlanLine() {
  final plan = fit.runProgram;
  if (plan == null) return t.rpHint;
  final next = fit.nextRun;
  if (next == null) return runPlanPlace();
  final title = plannedRunTitle(next.run);
  return next.day == todayDate() ? t.rpToday(title) : t.rpNext(t.weekdayShort(next.day.weekday), title);
}

String joinRun(String plan, PlannedRun run) {
  final own = sportName('outdoor-run');
  return [for (final p in plan.split(', ')) if (p.isNotEmpty && p != own) p, plannedRunTitle(run)].join(', ');
}

String? runCapText() {
  final cap = fit.runJumpAhead;
  return cap == null ? null : t.rpCap(runLength(cap.longest), runLength(cap.cap));
}

String runResultText(LoggedSession s) => t.grResult(routeClock(fit.runSecOf(s)), runLength(fit.runKmOf(s), digits: 2));

class InfoLine extends StatelessWidget {
  const InfoLine(this.text, {super.key, this.icon = PhosphorIconsRegular.info});

  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, size: 18, color: gc.accent)),
      const SizedBox(width: 10),
      Expanded(
        child: Text(text, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.text, height: 1.4)),
      ),
    ]);
  }
}

class RaceCard extends StatelessWidget {
  const RaceCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final race = fit.raceCard;
    if (race == null) return const SizedBox.shrink();
    final left = daysBetween(todayDate(), race.date);
    final today = left == 0;
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 4, 4, 4),
      child: Row(children: [
        Expanded(
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: fit.goRunPlan,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(children: [
                  Icon(PhosphorIconsFill.flagCheckered, size: 22, color: gc.accent),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(today ? t.grTodayTitle(raceName(race)) : raceName(race),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                      const SizedBox(height: 2),
                      Text(today ? raceDayLine() : '${t.grIn(left)} · ${t.shortDate(race.date)}',
                          style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
        ),
        if (today)
          const SizedBox(width: 12)
        else
          Semantics(
            button: true,
            label: t.grHide,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.saveRace(race.hide()),
              child: SizedBox(
                  width: 44, height: 44, child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary)),
            ),
          ),
      ]),
    );
  }
}

Future<GoalRace?> showRaceSheet(BuildContext context, {GoalRace? race, double? km}) => showAppSheet<GoalRace>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _RaceSheet(race: race, km: km),
    );

Future<DateTime?> pickRaceDate(BuildContext context, DateTime? now) async {
  final today = todayDate();
  final day = await showDatePicker(
    context: context,
    initialDate: now == null || now.isBefore(today) ? shiftDays(runMonday(today), 90) : now,
    firstDate: today,
    lastDate: DateTime(today.year + 3),
  );
  return day == null ? null : DateTime(day.year, day.month, day.day);
}

int? parseGoalTime(String text) {
  final m = RegExp(r'^\s*(\d{1,2})[:.](\d{2})(?:[:.](\d{2}))?\s*$').firstMatch(text);
  if (m == null) return null;
  final min = int.parse(m.group(2)!), sec = int.parse(m.group(3) ?? '0');
  if (min > 59 || sec > 59) return null;
  final all = int.parse(m.group(1)!) * 3600 + min * 60 + sec;
  return all < 300 ? null : all;
}

String goalClock(int sec) => '${sec ~/ 3600}:${(sec % 3600 ~/ 60).toString().padLeft(2, '0')}'
    '${sec % 60 == 0 ? '' : ':${(sec % 60).toString().padLeft(2, '0')}'}';

class _RaceSheet extends StatefulWidget {
  const _RaceSheet({this.race, this.km});

  final GoalRace? race;
  final double? km;

  @override
  State<_RaceSheet> createState() => _RaceSheetState();
}

class _RaceSheetState extends State<_RaceSheet> {
  static const _usual = [5.0, 10.0, kHalfMeters / 1000, kMarathonMeters / 1000];

  late final _name = TextEditingController(text: widget.race?.name ?? '');
  late double _km = widget.race?.km ?? widget.km ?? 10;
  late DateTime _date = widget.race?.date ?? shiftDays(todayDate(), 84);
  late int? _goal = widget.race?.goalSec;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _other() async {
    final id = 'outdoor-run';
    final typed = await askNumber(context,
        title: '${t.grDistance} (${fit.distanceUnitFor(id)})', initial: fit.distanceValueFor(id, _km), decimal: true);
    if (typed == null || typed <= 0 || !mounted) return;
    setState(() => _km = fit.fromDisplayKmFor(id, typed).clamp(0.4, 1000.0));
  }

  Future<void> _time() async {
    final typed = await askText(context,
        title: t.grGoal,
        initial: _goal == null ? '' : goalClock(_goal!),
        hint: t.grGoalHint,
        allowEmpty: true);
    if (typed == null || !mounted) return;
    setState(() => _goal = typed.isEmpty ? null : parseGoalTime(typed) ?? _goal);
  }

  void _save() {
    final was = widget.race;
    final race = GoalRace(was?.id ?? 'r${DateTime.now().microsecondsSinceEpoch}',
        name: _name.text.trim(), date: _date, km: _km, goalSec: _goal, kind: was?.kind ?? '');
    fit.saveRace(race);
    HapticFeedback.lightImpact();
    Navigator.of(context).pop(race);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final other = !_usual.any((k) => (k - _km).abs() < 0.05);
    return AppSheet(children: [
      SheetTitle(t.grTitle),
      const SizedBox(height: 18),
      TextField(
        controller: _name,
        textCapitalization: TextCapitalization.words,
        inputFormatters: [LengthLimitingTextInputFormatter(40)],
        style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
        decoration: InputDecoration(
          labelText: t.grName,
          labelStyle: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          filled: true,
          fillColor: gc.bgRaised2,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        ),
      ),
      if (widget.race?.kind.isEmpty ?? true) ...[
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final km in _usual)
            ChoicePill(distanceName(km), on: (km - _km).abs() < 0.05, onTap: () => setState(() => _km = km)),
          ChoicePill(other ? runLength(_km) : t.grOther, on: other, onTap: _other),
        ]),
      ],
      const SizedBox(height: 14),
      OptionGroup([
        OptionItem(t.grDate,
            icon: PhosphorIconsRegular.calendarBlank,
            detail: t.fullDate(_date),
            onTap: () async {
              final day = await pickRaceDate(context, _date);
              if (day != null && mounted) setState(() => _date = day);
            }),
        OptionItem(t.grGoal,
            icon: PhosphorIconsRegular.target,
            detail: _goal == null ? t.grGoalNone : ltr(goalClock(_goal!)),
            onTap: _time),
        if (widget.race != null)
          OptionItem(t.grDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
            fit.deleteRace(widget.race!);
            Navigator.of(context).pop();
          }),
      ]),
      const SizedBox(height: 18),
      PrimaryButton(label: sentenceCase(t.save), onTap: _save),
    ]);
  }
}

class ChoicePill extends StatelessWidget {
  const ChoicePill(this.label, {super.key, required this.on, required this.onTap});

  final String label;
  final bool on;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: on ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(label, style: AppTheme.f(14, weight: FontWeight.w700, color: on ? gc.onEmber : gc.text)),
          ),
        ),
      ),
    );
  }
}

class RunDaysPicker extends StatelessWidget {
  const RunDaysPicker({super.key, required this.days, required this.onDays});

  final List<int> days;
  final ValueChanged<List<int>> onDays;

  static List<int> moved(List<int> days, int slot, int by) {
    var next = days[slot];
    do {
      next = (next - 1 + by + 7) % 7 + 1;
    } while (days.contains(next) && next != days[slot]);
    return [...days]..[slot] = next;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final kinds = RunPlan.slots[days.length]!;
    return Column(children: [
      for (final (i, d) in days.indexed)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(children: [
            Expanded(
                child: Text(runKindName(kinds[i]), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text))),
            StepperControl(
              value: t.weekdayShort(d),
              btnSize: 44,
              btnRadius: 12,
              gap: 4,
              minWidth: 52,
              onDec: () => onDays(moved(days, i, -1)),
              onInc: () => onDays(moved(days, i, 1)),
            ),
          ]),
        ),
    ]);
  }
}

class RunWeekdays extends StatelessWidget {
  const RunWeekdays({super.key, required this.days, required this.onDays});

  final List<int> days;
  final ValueChanged<List<int>> onDays;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(children: [
      for (var i = 0; i < 7; i++) ...[
        if (i > 0) const SizedBox(width: 5),
        Expanded(child: _day(gc, fit.weekdayAt(i))),
      ],
    ]);
  }

  Widget _day(GymColors gc, int d) {
    final on = days.contains(d);
    return Semantics(
      button: true,
      selected: on,
      label: t.weekday(d),
      excludeSemantics: true,
      child: Pressable(
        onTap: () {
          if (on) return;
          HapticFeedback.selectionClick();
          int gap(int a) => ((a - d + 10) % 7 - 3).abs();
          final near = [...days]..sort((a, b) => gap(a).compareTo(gap(b)));
          onDays([for (final x in days) x == near.first ? d : x]..sort());
        },
        child: Container(
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: on ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
          child: FittedBox(
            child: Text(t.weekdayInitial(d).toUpperCase(),
                style: AppTheme.f(14, weight: FontWeight.w800, color: on ? gc.onEmber : gc.textSecondary)),
          ),
        ),
      ),
    );
  }
}

Future<void> showRunDaysSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) {
          final plan = fit.runProgram;
          return AppSheet(children: [
            SheetTitle(t.rpDays, subtitle: plan?.beginner ?? true ? null : t.rpDaysHint),
            const SizedBox(height: 18),
            if (plan != null)
              plan.beginner
                  ? RunWeekdays(days: plan.days, onDays: fit.setRunDays)
                  : RunDaysPicker(days: plan.days, onDays: fit.setRunDays),
            const SizedBox(height: 18),
            PrimaryButton(label: sentenceCase(t.done), onTap: () => Navigator.of(sheet).pop()),
          ]);
        },
      ),
    );
