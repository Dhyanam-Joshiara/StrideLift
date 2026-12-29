import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/exercise.dart';
import '../../models/live_session.dart';
import '../../services/heart_rate.dart';
import '../../services/librepods_hrm.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../beat_line.dart';
import '../exercise_history_sheet.dart';
import '../exercise_media.dart';
import '../exercise_preview.dart';
import '../look/big_clock.dart';
import '../look/ground.dart';
import '../look/look_icon.dart';
import '../look/look_kit.dart';
import '../ruler_picker.dart';
import '../timer_panel.dart' show clockLabel;
import '../ui_kit.dart' show Pressable, sentenceCase;
import '../workout_notes.dart';
import 'bar_words.dart';
import 'flow_parts.dart';
import 'set_words.dart';
import 'workout_hints.dart';

const _tone = GroundTone.tartan;

Widget ticking(Widget Function() build) =>
    ValueListenableBuilder<int>(valueListenable: fit.clock, builder: (_, _, _) => build());

bool workoutTiny(BuildContext context) => lookNarrow(context) && lookBig(context);

bool finishInHead(BuildContext context) =>
    !workoutTiny(context) && MediaQuery.sizeOf(context).width / MediaQuery.textScalerOf(context).scale(10) * 10 >= 240;

class WorkoutBar extends StatelessWidget {
  const WorkoutBar({super.key, required this.child, this.foot});

  final Widget child;
  final Widget? foot;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final below = MediaQuery.viewPaddingOf(context).bottom;
    return DecoratedBox(
      decoration: BoxDecoration(color: gc.barBg, boxShadow: [if (below > 0) BoxShadow(color: gc.barBg, offset: Offset(0, below))]),
      child: MediaQuery.removePadding(
        context: context,
        removeBottom: true,
        child: GroundBar(
          child: foot == null ? child : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [child, foot!]),
        ),
      ),
    );
  }
}

class WorkoutHead extends StatelessWidget {
  const WorkoutHead({
    super.key,
    required this.locked,
    required this.past,
    required this.unlock,
    required this.onMenu,
    required this.onFinish,
    required this.onUp,
  });

  final bool locked;
  final ValueNotifier<bool> past;
  final Widget unlock;
  final VoidCallback onMenu;
  final VoidCallback onFinish;
  final VoidCallback onUp;

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final side = lookSide(context);
    final paused = fit.sessionPaused;
    final clock = ticking(() => Text(fit.elapsedLabel,
        maxLines: 1,
        style: AppTheme.f(18, weight: FontWeight.w700, color: paused ? _tone.soft : Colors.white).copyWith(fontFeatures: kTabular)));
    Widget box(List<Widget> children) => Container(
          color: _tone.color,
          padding: EdgeInsets.fromLTRB(side, MediaQuery.paddingOf(context).top + 10, side, 0),
          child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 48), child: Row(children: children)),
        );
    if (locked) {
      return box([Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: unlock)), const SizedBox(width: 10), _bpm(), const SizedBox(width: 10), clock]);
    }
    final leave = GroundButton(tone: _tone, label: t.stepOutOfWorkout, icon: PhosphorIconsBold.caretDown, onTap: fit.stepOutOfSession);
    final menu = GroundButton(tone: _tone, label: t.workoutMenu, icon: PhosphorIconsBold.dotsThree, onTap: onMenu);
    final finish = finishInHead(context)
        ? [const SizedBox(width: 6), GroundButton(tone: _tone, label: t.lwFinish, text: t.finishShort, onTap: onFinish)]
        : const <Widget>[];
    if (s.manual) {
      return box([
        leave,
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
            Text(sentenceCase(t.logging), style: AppTheme.f(13, weight: FontWeight.w600, color: _tone.soft, height: 1.2)),
            Text(t.longDate(fit.manualStart ?? s.loggedAt ?? DateTime.now()),
                maxLines: 2, style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.15)),
          ]),
        ),
        const SizedBox(width: 6),
        menu,
        ...finish,
      ]);
    }
    return box([
      leave,
      const SizedBox(width: 10),
      Expanded(
        child: ValueListenableBuilder<bool>(
          valueListenable: past,
          builder: (context, past, _) => ticking(() {
            final left = s.restRemaining;
            return FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: past && left != null
                  ? _smallRest(left)
                  : Semantics(
                      label: sentenceCase(paused ? t.paused : t.inProgress),
                      child: Row(mainAxisSize: MainAxisSize.min, children: [clock, const SizedBox(width: 10), _bpm()]),
                    ),
            );
          }),
        ),
      ),
      const SizedBox(width: 6),
      if (paused)
        Semantics(
          button: true,
          label: t.resumeWorkout,
          excludeSemantics: true,
          onTap: fit.toggleSessionPause,
          child: Pressable(
            onTap: fit.toggleSessionPause,
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(color: kBib, shape: BoxShape.circle),
              child: const Icon(PhosphorIconsFill.play, size: 19, color: kInk),
            ),
          ),
        )
      else
        GroundButton(tone: _tone, label: t.pauseWorkout, icon: PhosphorIconsFill.pause, onTap: fit.toggleSessionPause),
      const SizedBox(width: 6),
      menu,
      ...finish,
    ]);
  }

  Widget _smallRest(int left) => Semantics(
        button: true,
        label: t.lwResting(clockLabel(left)),
        excludeSemantics: true,
        onTap: onUp,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onUp,
          child: SizedBox(
            height: 44,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(t.lwRest, style: AppTheme.f(15, weight: FontWeight.w600, color: _tone.soft)),
              const SizedBox(width: 6),
              Text(clockLabel(left),
                  style: AppTheme.f(20, weight: FontWeight.w800, color: Colors.white).copyWith(fontFeatures: kTabular)),
            ]),
          ),
        ),
      );

  Widget _bpm() => ListenableBuilder(
        listenable: Listenable.merge([HeartRate.strap.bpm, LiveHeartRate.bpm]),
        builder: (_, _) {
          final bpm = HeartRate.strap.bpm.value ?? LiveHeartRate.bpm.value;
          if (bpm == null) return const SizedBox.shrink();
          return Semantics(
            label: '$bpm ${t.healthBpm}',
            excludeSemantics: true,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(PhosphorIconsFill.heart, size: 15, color: _tone.soft),
              const SizedBox(width: 5),
              Text('$bpm', style: AppTheme.f(16, weight: FontWeight.w700, color: Colors.white).copyWith(fontFeatures: kTabular)),
            ]),
          );
        },
      );
}

class ManualTimes extends StatelessWidget {
  const ManualTimes({super.key});

  @override
  Widget build(BuildContext context) {
    final start = fit.manualStart ?? fit.session!.loggedAt ?? DateTime.now();
    final minutes = fit.manualMinutes;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Wrap(spacing: 8, runSpacing: 8, children: [
        _chip(PhosphorIconsBold.clock, TimeOfDay.fromDateTime(start).format(context), t.manualStartTime, () async {
          final v = await askRuler(context,
              title: t.manualStartTime,
              value: (start.hour * 60 + start.minute).toDouble(),
              min: 0,
              max: 24 * 60 - 5,
              step: 5,
              majorEvery: 12,
              format: (v) => TimeOfDay(hour: v.round() ~/ 60, minute: v.round() % 60).format(context),
              tickLabel: (v) => '${v.round() ~/ 60}');
          if (v != null) fit.setManualStart(v.round());
        }),
        _chip(PhosphorIconsBold.timer, minutes == 0 ? t.manualDurationUnset : '$minutes min', t.manualDuration, () async {
          final v = await askRuler(context,
              title: t.manualDuration,
              value: (minutes == 0 ? 60 : minutes).toDouble(),
              min: 5,
              max: 240,
              step: 5,
              majorEvery: 6,
              format: (v) => '${v.round()} min',
              tickLabel: (v) => '${v.round()}');
          if (v != null) fit.setManualMinutes(v.round());
        }),
      ]),
    );
  }

  Widget _chip(IconData icon, String value, String label, VoidCallback onTap) =>
      GroundButton(tone: _tone, icon: icon, text: value, label: '$label, $value', onTap: onTap);
}

class WorkoutStrip extends StatelessWidget {
  const WorkoutStrip({super.key, required this.onTap, this.line});

  final VoidCallback? onTap;
  final String? line;

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final ex = fit.currentExercise;
    final n = s.exercises.length;
    final block = ex == null ? null : fit.blockOf(ex);
    final words = line ??
        [
          sentenceCase(fit.sessionProgressLabel),
          if (fit.inJumpSet) t.jumpSet else if (fit.inSuperset) t.superset,
          if (block != null && block.of > 1) t.routineRepeatTag(block.n, block.of),
        ].join(' · ');
    return Semantics(
      button: true,
      label: '${t.workoutOverview}, $words',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
            if (fit.flowShows)
              FlowTrack(at: FlowPart.work, work: _pieces(context, s))
            else if (n > 0)
              _pieces(context, s),
            SizedBox(height: fit.flowShows ? 4 : 10),
            Row(children: [
              if (line == null && fit.inSuperset) ...[
                const Icon(PhosphorIconsBold.link, size: 13, color: kBib),
                const SizedBox(width: 5),
              ],
              Flexible(child: Text(words, style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.25))),
              const SizedBox(width: 4),
              Icon(PhosphorIconsBold.caretRight, size: 11, color: _tone.soft),
            ]),
          ]),
        ),
      ),
    );
  }

  Widget _pieces(BuildContext context, WorkoutSession s) {
    final n = s.exercises.length;
    return Row(children: [
      for (var i = 0; i < n; i++) ...[
        if (i > 0) SizedBox(width: n > 12 ? 2 : (fit.flowShows ? 3 : 6)),
        Expanded(child: _piece(context, s.exercises[i], i == s.currentIndex)),
      ],
    ]);
  }

  Widget _piece(BuildContext context, SessionExercise ex, bool here) {
    final done = ex.sets.where((x) => x.done).length;
    return SizedBox(
      height: 7,
      child: Center(
        child: Container(
          width: double.infinity,
          height: here ? 7 : 5,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: _tone.deep, borderRadius: BorderRadius.circular(4)),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: ex.sets.isEmpty ? 0 : done / ex.sets.length),
            duration: Duration(milliseconds: lookStill(context) ? 0 : 380),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: v.clamp(0.0, 1.0),
              heightFactor: 1,
              child: const ColoredBox(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}

class ExerciseHead extends StatelessWidget {
  const ExerciseHead(this.ex, {super.key, required this.locked});

  final SessionExercise ex;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final def = fit.exerciseById(ex.id);
    final size = workoutTiny(context) || def == null ? 'off' : fit.demoSize;
    final name = FitTitle(t.catalogName(ex.id, ex.name),
        lines: 2, least: 0.8, style: AppTheme.d(24, weight: FontWeight.w800, color: Colors.white, height: 1.12));
    if (size == 'off') return Padding(padding: const EdgeInsets.only(top: 2), child: DisplayScale(child: name));
    final side = size == 'large' ? 88.0 : 60.0;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: side),
      child: Row(children: [
        Expanded(child: DisplayScale(child: name)),
        const SizedBox(width: 10),
        SizedBox(width: side, child: _art(context, def!, side)),
      ]),
    );
  }

  Widget _art(BuildContext context, Exercise def, double height) {
    void show() => showExercisePreview(context, def, details: true);
    return Semantics(
      button: true,
      label: t.a11yHowTo(exerciseName(def)),
      excludeSemantics: true,
      onTap: locked ? null : show,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: locked ? null : show,
        child: ExerciseMedia(
            ex: def, height: height, radius: 16, bordered: false, live: true, loops: fit.demoLoop == 'short' ? 6 : null, ink: Colors.white),
      ),
    );
  }
}

class ExerciseFacts extends StatelessWidget {
  const ExerciseFacts(this.exIdx, {super.key, required this.locked});

  final int exIdx;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    final ex = fit.session!.exercises[exIdx];
    final beat = fit.beatFor(exIdx);
    final stand = beat?.stand;
    final muscle = muscleLook(ex.primary);
    final style = AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.25);
    void history() => showExerciseHistorySheet(context, ex.id);
    void notes() => showWorkoutNotesSheet(context, ex.id, slot: ex.routineSlot);
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 14,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (muscle != null) ...[LookIcon(muscle, size: 21, color: Colors.white, accent: kBib), const SizedBox(width: 7)],
            Flexible(child: Text(muscleLabel(ex.primary), style: style)),
            if (WorkoutHints.pinned(ex))
              Semantics(
                button: true,
                label: t.lwPinned,
                excludeSemantics: true,
                onTap: locked ? null : notes,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: locked ? null : notes,
                  child: const SizedBox(width: 44, height: 40, child: Icon(PhosphorIconsFill.pushPin, size: 17, color: kBib)),
                ),
              ),
          ]),
        ),
        if (stand != null)
          Semantics(
            button: true,
            label: beatText(ex.id, stand, beat!.day),
            excludeSemantics: true,
            onTap: locked ? null : history,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: locked ? null : history,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 40),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(standIcon(stand.sign), size: 15, color: stand.sign > 0 ? kBib : _tone.soft),
                  const SizedBox(width: 6),
                  Flexible(child: Text(beatText(ex.id, stand, beat.day), style: style)),
                ]),
              ),
            ),
          ),
      ],
    );
  }
}

class WorkoutClock extends StatelessWidget {
  const WorkoutClock({super.key, required this.locked, this.list = false});

  final bool locked;
  final bool list;

  @override
  Widget build(BuildContext context) {
    final s = fit.session!;
    final child = fit.holding && fit.holdEx >= 0
        ? KeyedSubtree(key: const ValueKey('hold'), child: ticking(() => _hold(context)))
        : s.restRemaining != null
            ? Dismissible(
                key: const ValueKey('rest-dock'),
                resizeDuration: null,
                onDismissed: (_) {
                  HapticFeedback.lightImpact();
                  fit.skipRest();
                },
                child: ticking(() => _rest(context, s)),
              )
            : KeyedSubtree(key: const ValueKey('turn'), child: _turn(context, s));
    if (lookStill(context)) return child;
    return AnimatedSize(duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic, alignment: Alignment.topCenter, child: child);
  }

  Widget _rest(BuildContext context, WorkoutSession s) {
    final left = s.restRemaining ?? 0;
    final total = fit.restTotal <= 0 ? 1 : fit.restTotal;
    final label = fit.sessionPaused ? sentenceCase(t.paused) : (s.restSwitch ? t.switchSides : t.lwRest);
    return BigClock(
      label: label,
      time: clockLabel(left),
      share: 1 - left / total,
      said: '$label, ${clockLabel(left)}. ${t.restTimer}',
      running: !fit.sessionPaused,
      onTap: () => editRest(context, s),
      buttons: [
        ClockButton('−15', t.restLess(15), () => fit.nudgeRest(-15)),
        ClockButton('+15', t.restMore(15), () => fit.nudgeRest(15)),
        ClockButton(t.skipShort, t.liveSkipRest, fit.skipRest),
      ],
    );
  }

  Widget _hold(BuildContext context) {
    final lead = fit.holdLead;
    final over = fit.holdOvertime;
    final left = over ? 0 : (lead > 0 ? lead : fit.holdRemaining ?? 0);
    final total = lead > 0
        ? (fit.holdReps > 0 && fit.holdRep > 0 ? WorkoutState.repMove : WorkoutState.holdLeadIn)
        : (fit.holdTotal <= 0 ? 1 : fit.holdTotal);
    final ex = fit.session?.exercises.elementAtOrNull(fit.holdEx);
    final rep = fit.holdRepLabel;
    final side = fit.holdSides > 1 ? t.sideOfTwo('${fit.holdSide + 1}') : null;
    final label = over
        ? t.holdOvertime
        : lead > 0
            ? (fit.switchingSides ? t.switchSides : (rep != null && fit.holdRep > 0 ? rep : t.getReady))
            : rep != null
                ? [rep, ?side].join(' · ')
                : side ?? t.holdLabel;
    return BigClock(
      label: list && ex != null ? '$label · ${t.catalogName(ex.id, ex.name)}' : label,
      time: over ? '+${clockLabel(fit.holdExtra)}' : clockLabel(left),
      share: over ? 1 : 1 - left / total,
      running: !fit.holdPaused,
      buttons: [
        ClockButton(fit.holdPaused ? t.lwGoOn : t.lwPause, fit.holdPaused ? t.resumeWorkout : t.pauseWorkout, fit.toggleHoldPause),
      ],
    );
  }

  Widget _turn(BuildContext context, WorkoutSession s) {
    final here = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    final at = !list || s.exercises.isEmpty || s.exercises[here].hasUndone ? here : fit.pendingAfter(here) ?? here;
    final ex = s.exercises.elementAtOrNull(at);
    if (ex == null) return const SizedBox.shrink();
    final j = LanePick.instance.pending(ex);
    final name = t.catalogName(ex.id, ex.name);
    if (j < 0) {
      final next = fit.pendingAfter(at);
      final then = next == null ? null : s.exercises[next];
      return BigClock(
        label: next == null ? t.lwAllDoneSub : t.exerciseDone,
        time: next == null ? t.lwAllDone : t.setCount(ex.sets.where((x) => x.counts).length),
        aside: then == null
            ? null
            : _aside(t.lwNext, t.catalogName(then.id, then.name), () => fit.goToExercise(next!)),
      );
    }
    final st = ex.sets[j];
    final last = st.counts ? fit.previousFor(at, j) : null;
    return ValueListenableBuilder<String?>(valueListenable: lastTimeSaid, builder: (context, said, _) => BigClock(
      label: fit.sessionPaused ? sentenceCase(t.paused) : (list && !lookBig(context) ? name : t.lwYourTurn),
      time: setName(ex, j),
      aside: last == null || said == ex.id && !list
          ? null
          : _aside(saysBarIncluded(ex.id, last.weight) ? t.barLastIncluded : t.lastTimeNotes, setWords(ex.id, last, short: list || lookBig(context) || lookNarrow(context)),
              locked ? null : () => showExerciseHistorySheet(context, ex.id)),
    ));
  }

  Widget _aside(String top, String text, VoidCallback? onTap) => Semantics(
        button: onTap != null,
        label: '$top, $text',
        excludeSemantics: true,
        onTap: onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.end, children: [
              Text(top, textAlign: TextAlign.end, style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.3)),
              Text(text,
                  textAlign: TextAlign.end, style: AppTheme.f(16, weight: FontWeight.w700, color: Colors.white, height: 1.25)),
            ]),
          ),
        ),
      );
}

Future<void> editRest(BuildContext context, WorkoutSession s) async {
  final v = await askRuler(context,
      title: t.restTimer,
      value: (((s.restRemaining ?? fit.restTotal) / 5).round() * 5).toDouble(),
      min: 5,
      max: 600,
      step: 5,
      majorEvery: 6,
      format: (v) => clockLabel(v.round()),
      tickLabel: (v) => clockLabel(v.round()),
      hint: t.swipeToSkipHint,
      clearLabel: t.liveSkipRest);
  if (v == null || fit.session != s) return;
  if (v.isNaN) {
    fit.skipRest();
  } else {
    fit.setRest(v.round());
  }
}

class SheetPill extends StatelessWidget {
  const SheetPill(this.label, {super.key, required this.onTap, this.icon, this.said});

  final String label;
  final String? said;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: said ?? label,
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        scale: 0.98,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          padding: EdgeInsets.symmetric(horizontal: label.isEmpty ? 0 : 18, vertical: 8),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(24)),
          child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
            if (icon != null) Icon(icon, size: 18, color: gc.text),
            if (icon != null && label.isNotEmpty) const SizedBox(width: 9),
            if (label.isNotEmpty)
              Flexible(
                child: Text(sentenceCase(label),
                    textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.2)),
              ),
          ]),
        ),
      ),
    );
  }
}
