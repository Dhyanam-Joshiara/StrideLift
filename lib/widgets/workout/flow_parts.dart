import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../models/mobility.dart';
import '../../models/workout.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../exercise_media.dart';
import '../exercise_preview.dart';
import '../look/look_kit.dart';
import '../route_view.dart' show routeClock;
import '../ui_kit.dart';
import 'workout_ground.dart';
import 'workout_lanes.dart' show LaneLink;

const _tone = GroundTone.tartan;

enum FlowPart { warm, work, cool, done }

class FlowTrack extends StatelessWidget {
  const FlowTrack({super.key, required this.at, this.share = 0, this.work});

  final FlowPart at;
  final double share;
  final Widget? work;

  @override
  Widget build(BuildContext context) {
    final s = fit.session;
    final filed = s == null || s.complete ? fit.filedSession : null;
    final warm = s?.run?.warm == true || s?.warmDone != null || filed?.warm != null || (at != FlowPart.done && fit.warmUpOn && !fit.warmedToday);
    final cool = s?.coolDone != null || filed?.cool != null || (at != FlowPart.done && fit.coolDownOn);
    final warmFull = at.index > 0 && (s?.warmDone != null || filed?.warm != null);
    final parts = [
      if (warm) (part: FlowPart.warm, name: t.lwWarm, flex: 11, fill: warmFull ? 1.0 : (at == FlowPart.warm ? share : 0.0)),
      (part: FlowPart.work, name: t.flowWork, flex: 17, fill: at.index > 1 ? 1.0 : 0.0),
      if (cool) (part: FlowPart.cool, name: t.intCool, flex: 11, fill: at == FlowPart.done ? (s?.coolDone != null || filed?.cool != null ? 1.0 : 0.0) : (at == FlowPart.cool ? share : 0.0)),
    ];
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.2,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        for (final (i, p) in parts.indexed) ...[
          if (i > 0) const SizedBox(width: 7),
          Expanded(
            flex: p.flex,
            child: Semantics(
              container: true,
              selected: p.part == at,
              label: t.flowPartSaid(i + 1, p.name),
              excludeSemantics: true,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                SizedBox(height: 7, child: p.part == FlowPart.work && at == FlowPart.work && work != null ? work : _bar(p.fill)),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(p.name,
                      maxLines: 1,
                      style: AppTheme.f(13, weight: FontWeight.w700, color: p.part == at ? Colors.white : _tone.soft, height: 1.15)),
                ),
              ]),
            ),
          ),
        ],
      ]),
    );
  }

  Widget _bar(double fill) => Container(
        width: double.infinity,
        height: 7,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: _tone.deep, borderRadius: BorderRadius.circular(4)),
        child: FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: fill.clamp(0.0, 1.0),
          heightFactor: 1,
          child: const ColoredBox(color: Colors.white),
        ),
      );
}

String flowMoveName(MobilityMove m) {
  final ex = fit.exerciseById(m.id);
  return ex == null ? m.id : exerciseName(ex);
}

String nowDoing() {
  final run = fit.flowRun, ex = fit.currentExercise;
  return run != null ? flowMoveName(run.move) : (ex == null ? '' : t.catalogName(ex.id, ex.name));
}

class FlowStage extends StatelessWidget {
  const FlowStage(this.run, {super.key});

  final MobilityRun run;

  @override
  Widget build(BuildContext context) {
    final part = run.warm ? t.lwWarm : t.intCool;
    final step = run.warm ? t.flowMove(run.at + 1, run.moves.length) : t.flowStretch(run.at + 1, run.moves.length);
    final ex = fit.exerciseById(run.move.id);
    final name = flowMoveName(run.move);
    final paused = fit.sessionPaused;
    final screen = MediaQuery.sizeOf(context);
    final tiny = workoutTiny(context);
    final art = tiny ? 112.0 : (screen.height * 0.27).clamp(130.0, 250.0).toDouble();
    final wide = math.min(art * 1.05, screen.width * (lookBig(context) ? 0.4 : 0.55));
    final side = run.move.sides ? (run.secondSide ? t.mobSideTwo : t.mobSideOne) : null;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      FlowTrack(at: run.warm ? FlowPart.warm : FlowPart.cool, share: (run.at + 1 - run.left / run.move.seconds) / run.moves.length),
      const SizedBox(height: 14),
      Semantics(
        container: true,
        liveRegion: true,
        label: [part, step, name, ?side, if (paused) sentenceCase(t.paused)].join(', '),
        excludeSemantics: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text([step, if (paused) sentenceCase(t.paused)].join(' · '),
              style: AppTheme.f(15, weight: FontWeight.w600, color: _tone.soft, height: 1.3)),
          const SizedBox(height: 4),
          DisplayScale(child: FitTitle(name, lines: 2, least: 0.7, style: AppTheme.d(27, weight: FontWeight.w800, color: Colors.white, height: 1.1))),
          if (side != null) ...[
            const SizedBox(height: 4),
            Text(side, style: AppTheme.f(15, weight: FontWeight.w700, color: kBib, height: 1.3)),
          ],
        ]),
      ),
      const SizedBox(height: 6),
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: Semantics(
            label: t.flowLeft(run.left),
            excludeSemantics: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.bottomStart,
              child: DisplayScale(
                child: Text(routeClock(run.left),
                    maxLines: 1,
                    style: AppTheme.d(62, weight: FontWeight.w800, color: paused ? _tone.soft : Colors.white, height: 1.1)
                        .copyWith(fontFeatures: kTabular)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: wide,
          height: art,
          child: ex == null
              ? null
              : Semantics(
                  button: true,
                  label: t.a11yHowTo(name),
                  excludeSemantics: true,
                  onTap: () => showExercisePreview(context, ex, details: true),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => showExercisePreview(context, ex, details: true),
                    child: ExerciseMedia(key: ValueKey(ex.id), ex: ex, height: art, radius: 16, bordered: false, live: true, ink: Colors.white),
                  ),
                ),
        ),
      ]),
      const SizedBox(height: 10),
    ]);
  }
}

enum FlowMark { done, now, next }

class FlowRow extends StatelessWidget {
  const FlowRow(this.name, this.detail, this.mark, {super.key, this.onTap});

  final String name;
  final String detail;
  final FlowMark mark;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final done = mark == FlowMark.done;
    final color = done ? gc.textSecondary : gc.text;
    return Semantics(
      container: true,
      button: onTap != null,
      label: [name, detail, if (done) t.lookDone].join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 46),
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(border: Border(bottom: BorderSide(color: gc.border, width: 1.5))),
          child: Row(children: [
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? gc.text : (mark == FlowMark.now ? kBib : null),
                border: Border.all(color: mark == FlowMark.now ? (gc.bright ? kInk : Colors.white) : gc.text, width: 2.5),
              ),
              child: done ? Icon(PhosphorIconsBold.check, size: 12, color: gc.bg) : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: lookBig(context)
                  ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_name(color), _detail(gc)])
                  : _name(color),
            ),
            if (!lookBig(context)) ...[const SizedBox(width: 8), _detail(gc)],
          ]),
        ),
      ),
    );
  }

  Widget _name(Color color) => Text(name, style: AppTheme.f(16, weight: FontWeight.w700, color: color, height: 1.25));

  Widget _detail(GymColors gc) => Text(detail, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3));
}

class FlowMoves extends StatelessWidget {
  const FlowMoves(this.run, {super.key});

  final MobilityRun run;

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, m) in run.moves.indexed)
          FlowRow(
            flowMoveName(m),
            i == run.at ? t.flowNow : (m.sides ? t.flowEach(m.seconds ~/ 2) : t.flowSecs(m.seconds)),
            i < run.at ? FlowMark.done : (i == run.at ? FlowMark.now : FlowMark.next),
            onTap: fit.exerciseById(m.id) == null ? null : () => showExercisePreview(context, fit.exerciseById(m.id)!, details: true),
          ),
      ]);
}

class FlowBar extends StatelessWidget {
  const FlowBar({super.key, required this.label, required this.onTap, this.link, this.onLink});

  final String label;
  final VoidCallback onTap;
  final String? link;
  final VoidCallback? onLink;

  @override
  Widget build(BuildContext context) => WorkoutBar(
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: lookNarrow(context) ? 1.3 : 1.6,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (link != null) ...[
              Center(child: LinkButton(link!, size: 16, onTap: onLink!)),
              const SizedBox(height: 4),
            ],
            GoButton(label: label, height: 58, onTap: () => fit.tapMain(onTap)),
          ]),
        ),
      );
}

class FlowEndHead extends StatelessWidget {
  const FlowEndHead({super.key});

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final sets = s.exercises.fold(0, (a, e) => a + e.sets.where((x) => x.done && x.counts).length);
    final n = s.exercises.length;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const FlowTrack(at: FlowPart.cool),
      const SizedBox(height: 14),
      Semantics(
        container: true,
        liveRegion: true,
        label: '${t.flowLastKicker(n, n)}, ${t.flowLastTitle}, ${t.setCount(sets)}',
        excludeSemantics: true,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t.flowLastKicker(n, n), style: AppTheme.f(15, weight: FontWeight.w600, color: _tone.soft, height: 1.3)),
          const SizedBox(height: 4),
          DisplayScale(child: Text(t.flowLastTitle, style: AppTheme.d(27, weight: FontWeight.w800, color: Colors.white, height: 1.1))),
          SizedBox(height: workoutTiny(context) ? 8 : (MediaQuery.sizeOf(context).height * 0.1).clamp(16.0, 110.0)),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: DisplayScale(
              child: Text(t.setCount(sets),
                  maxLines: 1, style: AppTheme.d(56, weight: FontWeight.w800, color: Colors.white, height: 1.1)),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 10),
    ]);
  }
}

class FlowEndList extends StatelessWidget {
  const FlowEndList({super.key});

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final list = s.exercises;
    final shown = list.length > 4 ? 3 : list.length;
    int done(int from, [int? to]) => list.sublist(from, to).fold(0, (a, e) => a + e.sets.where((x) => x.done && x.counts).length);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (var i = 0; i < shown; i++)
        FlowRow(t.catalogName(list[i].id, list[i].name), t.setCount(done(i, i + 1)), FlowMark.done, onTap: () => fit.reviewFromEnd(i)),
      if (list.length > shown)
        FlowRow(t.flowMore(list.length - shown), t.setCount(done(shown)), FlowMark.done, onTap: () => fit.reviewFromEnd(shown)),
    ]);
  }
}

class FlowAddSet extends StatelessWidget {
  const FlowAddSet({super.key, required this.onAddExercise});

  final VoidCallback onAddExercise;

  @override
  Widget build(BuildContext context) => Wrap(alignment: WrapAlignment.spaceBetween, spacing: 18, children: [
        LaneLink(t.lwAddSet, onTap: () {
          HapticFeedback.selectionClick();
          final at = fit.session!.exercises.length - 1;
          fit.addSet(at);
          fit.reviewFromEnd(at);
        }),
        LaneLink(sentenceCase(t.addExercise), onTap: onAddExercise),
      ]);
}

class FlowAskCard extends StatelessWidget {
  const FlowAskCard({super.key, required this.warm});

  final bool warm;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    void answer(bool leaveOut) {
      HapticFeedback.selectionClick();
      fit.answerFlowAsk(warm: warm, leaveOut: leaveOut);
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 8),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(warm ? t.flowAskWarm : t.flowAskCool, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
        const SizedBox(height: 3),
        Text(t.flowAskHint, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 4),
        Wrap(alignment: WrapAlignment.spaceBetween, spacing: 18, children: [
          LaneLink(t.flowLeaveOut, onTap: () => answer(true)),
          LaneLink(t.flowKeep, onTap: () => answer(false)),
        ]),
      ]),
    );
  }
}

class FlowResult extends StatelessWidget {
  const FlowResult(this.session, {super.key});

  final LoggedSession session;

  static bool shows(LoggedSession s) => s.warm != null || s.cool != null;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final rows = [
      if (session.warm case final w?) (t.lwWarm, t.flowMovesDone(w.moves, w.minutes)),
      (t.flowWork, '${t.exerciseCount(session.exercises.length)}, ${t.setCount(session.shownSetCount)}'),
      if (session.cool case final c?) (t.intCool, t.flowStretchesDone(c.moves, c.minutes)),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, (name, detail)) in rows.indexed)
          MergeSemantics(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 11),
              decoration: i == 0 ? null : BoxDecoration(border: Border(top: BorderSide(color: gc.border, width: 1.5))),
              child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 14, children: [
                Text(name, style: AppTheme.f(16.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                Text(detail, style: AppTheme.f(15, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
              ]),
            ),
          ),
      ]),
    );
  }
}
