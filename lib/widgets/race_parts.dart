import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart' show exerciseName;
import '../models/interval_plan.dart';
import '../models/race_data.dart';
import '../models/race_plan.dart';
import '../models/run_plan.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'route_view.dart' show routeClock;
import 'run_plan_parts.dart';
import 'split_names.dart' show sportName;
import 'ui_kit.dart' show sentenceCase;

const kSwimBlue = Color(0xFF5CC8D9);
const kRideGreen = Color(0xFF58C48A);
const kLiftBlue = Color(0xFF86ABFF);

class RaceChoice {
  const RaceChoice.run(RunGoal this.goal) : kind = null;
  const RaceChoice.race(RaceKind this.kind) : goal = null;

  final RunGoal? goal;
  final RaceKind? kind;

  static final running = [for (final g in RunGoal.values) RaceChoice.run(g)];
  static final more = [for (final k in RaceKind.values) RaceChoice.race(k)];

  static RaceChoice? get now => switch ((fit.runProgram, fit.racePlan)) {
        (final p?, _) => RaceChoice.run(p.goal),
        (_, final p?) => RaceChoice.race(p.kind),
        _ => null,
      };

  String get name => goal != null ? runGoalName(goal!) : raceKindName(kind!);

  LookIconData get icon => switch (goal) {
        RunGoal.first5k => LookIcons.shoe,
        RunGoal.faster5k => LookIcons.stopwatch,
        RunGoal.tenK => LookIcons.run,
        RunGoal.half => LookIcons.track,
        RunGoal.marathon => LookIcons.medal,
        null => switch (kind!) {
            RaceKind.stations => LookIcons.sled,
            RaceKind.sprint || RaceKind.olympic => LookIcons.swim,
            _ => LookIcons.bike,
          },
      };

  String get detail {
    final g = goal, k = kind;
    if (g != null) return g == RunGoal.first5k ? t.rcRowFirst(g.weeks) : t.rcRowFrom(g.weeks, runLength(g.baseKm));
    return t.rcRowRange(k!.weekChoices.first, k.weekChoices.last, k.tri ? triLengths(k) : t.rcStationsShort);
  }

  String get what => switch (goal) {
        RunGoal.first5k => t.rcWhatFirst5k,
        RunGoal.faster5k => t.rcWhatFaster5k,
        RunGoal.tenK => t.rcWhatTenK,
        RunGoal.half => t.rcWhatHalf,
        RunGoal.marathon => t.rcWhatMarathon,
        null => switch (kind!) {
            RaceKind.stations => t.rcWhatStations,
            RaceKind.sprint => t.rcWhatSprint,
            RaceKind.olympic => t.rcWhatOlympic,
            RaceKind.halfTri => t.rcWhatHalfTri,
            RaceKind.fullTri => t.rcWhatFullTri,
          },
      };

  @override
  bool operator ==(Object other) => other is RaceChoice && other.goal == goal && other.kind == kind;

  @override
  int get hashCode => Object.hash(goal, kind);
}

String raceKindName(RaceKind k) => switch (k) {
      RaceKind.stations => t.rcStations,
      RaceKind.sprint => t.rcSprint,
      RaceKind.olympic => t.rcOlympic,
      RaceKind.halfTri => t.rcHalfTri,
      RaceKind.fullTri => t.rcFullTri,
    };

String _short(double v) => decimalText(v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(v < 1 ? 2 : 1));

String triLengths(RaceKind k) => ltr(t.rcTriShort(_short(k.swimM / 1000), _short(k.rideKm), _short(k.runKm)));

String swimLength(int meters) => ltr(t.rcAmountMetres(groupedInt(meters)));

String baseText(RaceKind k, int weeks) {
  final b = k.baseFor(weeks);
  if (k == RaceKind.sprint) return t.rcBaseSprint;
  return k.tri
      ? t.rcBaseTri(swimLength(b.swimM), runLength(b.rideKm, digits: 0), runLength(b.runKm))
      : t.rcBaseRun(runLength(b.runKm));
}

String hoursText(double h) => decimalText(((h * 2).round() / 2).toStringAsFixed((h * 2).round().isEven ? 0 : 1));

String workName(RaceWork w) => switch (w) {
      RaceWork.swim => t.rcSwim,
      RaceWork.ride => t.rcRide,
      RaceWork.run => t.rcRun,
      RaceWork.strength => t.rcStrength,
      RaceWork.stations => t.rcStationsWord,
    };

LookIconData workLook(RaceWork w) => switch (w) {
      RaceWork.swim => LookIcons.swim,
      RaceWork.ride => LookIcons.bike,
      RaceWork.run => LookIcons.shoe,
      RaceWork.strength => LookIcons.dumbbell,
      RaceWork.stations => LookIcons.sled,
    };

String slotName(RaceSlot s) => switch (s) {
      RaceSlot.swimSkill || RaceSlot.swimLong => t.rcSwim,
      RaceSlot.swimStrength => t.rcSwimStrength,
      RaceSlot.swimRun => t.rcSwimRun,
      RaceSlot.ride => t.rcRide,
      RaceSlot.run => t.rcRun,
      RaceSlot.easyRun => t.rpKindEasy,
      RaceSlot.runStrength => t.rcRunStrength,
      RaceSlot.longRun => t.rpKindLong,
      RaceSlot.brick => t.rcBrick,
      RaceSlot.gym => t.rcStrength,
      RaceSlot.skill => t.rcRunSkill,
      RaceSlot.mix => t.rcMix,
    };

String sessionName(RaceSession s) => switch (s.kind) {
      RaceDayKind.swim => t.rcSwim,
      RaceDayKind.swimStrength => t.rcSwimStrength,
      RaceDayKind.swimRun => t.rcSwimRun,
      RaceDayKind.ride => t.rcRide,
      RaceDayKind.run => s.run == null ? t.rcRun : runKindName(s.run!.kind),
      RaceDayKind.runStrength => t.rcRunStrength,
      RaceDayKind.longRun => t.rpKindLong,
      RaceDayKind.brick => t.rcBrick,
      RaceDayKind.strength => t.rcStrength,
      RaceDayKind.runSkill => t.rcRunSkill,
      RaceDayKind.mix => t.rcMix,
      RaceDayKind.rehearsal => t.rcRehearsal,
      RaceDayKind.race => t.rcRaceDay,
      RaceDayKind.easier => switch (s.parts.firstOrNull?.work) {
          null => t.rcRest,
          RaceWork.swim => t.rcEasySwim,
          RaceWork.ride => t.rcEasyRide,
          _ => t.rpKindEasy,
        },
    };

String sessionTitle(RaceSession s) => s.minutes == 0 ? sessionName(s) : t.rcNameMin(sessionName(s), s.minutes);

String joinSession(String plan, RaceSession s) {
  final parts = {for (final p in s.parts) p.work};
  final own = {
    if (parts.contains(RaceWork.swim)) 'swim',
    if (parts.contains(RaceWork.ride)) 'outdoor-cycling',
    if (parts.contains(RaceWork.run)) 'outdoor-run',
    if (parts.contains(RaceWork.stations)) kStationSport,
  }.map(sportName).toSet();
  return [for (final p in plan.split(', ')) if (p.isNotEmpty && !own.contains(p)) p, sessionTitle(s)].join(', ');
}

String feelText(RaceFeel f) => switch (f) {
      RaceFeel.easy => t.rcFeelEasy,
      RaceFeel.steady => t.rcFeelSteady,
      RaceFeel.hard => t.rcFeelHard,
    };

String partName(RacePart p) => switch (p.work) {
      RaceWork.run when p.run != null => runKindName(p.run!.kind),
      RaceWork.stations when p.tag == RaceTag.skill => t.rcRunSkill,
      RaceWork.stations when p.tag == RaceTag.dress => t.rcRehearsal,
      RaceWork.stations => t.rcMix,
      _ => workName(p.work),
    };

List<String> partLines(RacePart p) => [
      ...switch (p.work) {
        RaceWork.swim => [p.tag == RaceTag.long ? t.rcSwimLong : p.tag == RaceTag.skill ? t.rcSwimSkill : t.rcFeelEasy],
        RaceWork.ride => [
            if (p.tag == RaceTag.blocks) ...[t.rcRideBlocks, t.rcFeelSteady] else if (p.minutes >= 60) t.rcRideLong else t.rcRidePlain,
            if (p.tag != RaceTag.blocks) t.rcFeelEasy,
          ],
        RaceWork.run => [
            if (p.tag == RaceTag.afterRide)
              t.rcRunAfter
            else if (p.run case final r? when r.work.isNotEmpty) ...[plannedRunDetail(r), t.rcFeelHard] else
              t.rcFeelEasy,
          ],
        RaceWork.strength => [t.rcStrengthText, t.rcStrengthOwn],
        RaceWork.stations => p.tag == RaceTag.skill
            ? [t.rcSkillText]
            : [
                if (p.mix case final m?) t.rcMixText(m.rounds.length, stationMeters(m.rounds.first.meters)),
                feelText(p.feel),
              ],
      },
      if (p.work == RaceWork.run && p.minutes > 0 && (p.run?.work.isEmpty ?? false))
        if (fit.usualRunPace case final pace?) sentenceCase(t.rcAboutKm(runLength(p.minutes * 60 / pace))),
      if (p.tag == RaceTag.dress) t.rcDress,
    ];

String stationMeters(int m) => m >= 1000 && m % 1000 == 0 ? ltr('${m ~/ 1000} km') : swimLength(m);

Station? stationById(String id) => Station.values.where((s) => s.id == id).firstOrNull;

String stationName(String id) => switch (stationById(id)) {
      Station.ski => t.rcSki,
      Station.sledPush => t.rcSledPush,
      Station.sledPull => t.rcSledPull,
      Station.burpeeJump => t.rcBurpee,
      Station.row => t.rcRower,
      Station.carry => t.rcCarry,
      Station.lunge => t.rcLunge,
      Station.wallBall => t.rcWallBall,
      null => fit.exerciseById(id) == null ? id : exerciseName(fit.exerciseById(id)!),
    };

LookIconData stationLook(String id) => switch (stationById(id)) {
      Station.ski => LookIcons.ski,
      Station.sledPush || Station.sledPull => LookIcons.sled,
      Station.burpeeJump => LookIcons.jump,
      Station.row => LookIcons.rower,
      Station.carry => LookIcons.carry,
      Station.lunge => LookIcons.lunge,
      Station.wallBall => LookIcons.wallball,
      null => LookIcons.kettlebell,
    };

String stationAmount(StationTarget s, {bool weight = true}) => [
      if (s.meters > 0) swimLength(s.meters),
      if (s.reps > 0) t.rcAmountTimes(s.reps),
      if (s.meters == 0 && s.reps == 0 && s.sec > 0) ltr(routeClock(s.sec)),
      if (weight && s.kg > 0) ltr('${s.id == Station.carry.id ? '2 x ' : ''}${fit.weightLabel(s.kg)}'),
    ].join(', ');

String programmePlace() {
  final plan = fit.racePlan;
  if (plan == null) return runPlanPlace();
  final week = fit.raceWeekView(runMonday(todayDate()));
  if (week != null) return t.rpWeekOf(plan.shownWeek(week.index), plan.shownWeeks);
  return todayDate().isBefore(plan.from) ? t.rpNotStarted(t.shortDate(plan.from)) : programmeEnd();
}

String programmeLine() {
  if (fit.racePlan == null) return fit.runProgram == null ? t.rcTileHint : runPlanLine();
  final next = fit.nextSession;
  if (next == null) return programmePlace();
  final title = sessionTitle(next.session);
  return next.day == todayDate() ? t.rpToday(title) : t.rpNext(t.weekdayShort(next.day.weekday), title);
}

class QuietButton extends StatelessWidget {
  const QuietButton(this.label, {super.key, required this.onTap, this.icon});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => GoButton(
      label: label, icon: icon, onTap: onTap, height: 48, color: context.gc.bgRaised2, onColor: context.gc.text);
}

class RaceStrip extends StatelessWidget {
  const RaceStrip(this.choice, {super.key});

  final RaceChoice choice;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final light = gc.bg.computeLuminance() > 0.5;
    Widget bar(double width, Color color) => Container(
          width: width,
          height: 10,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(5),
              border: light ? Border.all(color: kInk, width: 1.2) : null),
        );
    final kind = choice.kind;
    return ExcludeSemantics(
      child: SizedBox(
        width: 88,
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: 1,
          child: kind == null
              ? bar(
                  switch (choice.goal!) {
                    RunGoal.first5k || RunGoal.faster5k => 12,
                    RunGoal.tenK => 22,
                    RunGoal.half => 46,
                    RunGoal.marathon => 88,
                  },
                  kBib)
              : Row(mainAxisSize: MainAxisSize.min, children: [
                  if (kind.tri) ...[
                    bar(8, kSwimBlue),
                    const SizedBox(width: 2),
                    bar(45, kRideGreen),
                    const SizedBox(width: 2),
                    bar(31, kBib),
                  ] else
                    for (var i = 0; i < 8; i++) ...[
                      if (i > 0) const SizedBox(width: 1),
                      bar(10, i.isEven ? kBib : kLiftBlue),
                    ],
                ]),
        ),
      ),
    );
  }
}

class RaceNote extends StatelessWidget {
  const RaceNote({super.key, this.title, required this.lines, this.look, this.icon, this.children = const []});

  final String? title;
  final List<String> lines;
  final LookIconData? look;
  final IconData? icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (look != null)
            LookIcon(look!, size: 26)
          else
            Icon(icon ?? PhosphorIconsRegular.info, size: 24, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (title != null) ...[
                Text(title!, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                const SizedBox(height: 3),
              ],
              for (final (i, l) in lines.indexed) ...[
                if (i > 0) const SizedBox(height: 6),
                Text(l, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
              ],
            ]),
          ),
        ]),
        if (children.isNotEmpty) ...[const SizedBox(height: 12), ...children],
      ]),
    );
  }
}

class BarsByWeek extends StatelessWidget {
  const BarsByWeek({super.key, required this.title, required this.values, required this.text, this.color = kInk, this.now, this.first = 1});

  final String title;
  final List<double> values;
  final String Function(double value) text;
  final Color color;
  final int? now;
  final int first;

  @override
  Widget build(BuildContext context) {
    final top = values.fold(0.0, (a, b) => b > a ? b : a);
    final at = values.lastIndexOf(top);
    final style = AppTheme.f(15, weight: FontWeight.w700, color: color, height: 1.25);
    final most = t.rcInWeek(text(top), at + first);
    final every = values.length <= 12 ? 1 : values.length <= 20 ? 2 : 3;
    return Semantics(
      label: t.rcBarsSaid(title, text(values.first), text(top), at + first),
      container: true,
      child: ExcludeSemantics(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (lookBig(context)) ...[Text(title, style: style), Text(most, style: style)] else
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Text(title, style: style)),
              const SizedBox(width: 10),
              Text(most, style: style),
            ]),
          const SizedBox(height: 10),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (final (i, v) in values.indexed) ...[
              if (i > 0) const SizedBox(width: 3),
              Expanded(
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    height: top <= 0 ? 14 : (92 * v / top).clamp(14, 92),
                    decoration: BoxDecoration(color: i == at ? kTrack : color, borderRadius: BorderRadius.circular(6)),
                  ),
                  const SizedBox(height: 5),
                  SizedBox(
                    height: 18,
                    child: (i == at || i % every == 0 && (i - at).abs() >= every)
                        ? OverflowBox(
                            maxWidth: 40,
                            child: Text('${i + first}',
                                maxLines: 1,
                                textScaler: TextScaler.noScaling,
                                style: AppTheme.f(13, weight: FontWeight.w700, color: color)),
                          )
                        : null,
                  ),
                ]),
              ),
            ],
          ]),
        ]),
      ),
    );
  }
}
