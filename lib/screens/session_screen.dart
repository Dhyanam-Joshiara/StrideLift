import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'breathing_screen.dart' show showBreathSheet;
import '../widgets/machine_sheet.dart';
import '../widgets/beat_line.dart';
import '../widgets/goal_cards.dart';
import '../widgets/race_sheet.dart';
import '../widgets/body_map.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/next_set_advice.dart' show AdviceKind;
import '../models/ready_score.dart' show ReadyTip;
import '../models/exercise.dart';
import '../models/live_session.dart';
import '../models/mobility.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/celebration.dart';
import '../widgets/check_in.dart';
import '../widgets/dialogs.dart';
import '../widgets/form_video.dart';
import '../widgets/entrance.dart';
import '../widgets/exercise_history_sheet.dart';
import '../widgets/exercise_media.dart';
import '../widgets/exercise_preview.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/share_cards.dart';
import '../widgets/stopwatch_card.dart';
import '../widgets/svg_icon.dart';
import '../widgets/photo_source_sheet.dart';
import 'moments_screen.dart' show addMomentsFrom;
import '../widgets/mobility_sheet.dart';
import '../widgets/part_hints.dart';
import '../widgets/ui_kit.dart';
import '../widgets/weight_hint.dart';
import '../widgets/workout_notes.dart';
import '../widgets/lift_done.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/workout/flow_parts.dart';
import '../widgets/workout/set_words.dart';
import '../widgets/workout/workout_ground.dart';
import '../widgets/workout/workout_hints.dart';
import '../widgets/workout/workout_lanes.dart';
import 'exercises_screen.dart';
import 'session_photos.dart';
import 'share_sheet.dart';
import 'social/social_home.dart' show FriendsAfterCard;
import 'sticker_screen.dart';

final _clocks = ValueNotifier<Set<String>>(const {});
int? _clocksOf;

Set<String> _openClocks() {
  final id = identityHashCode(fit.session);
  if (_clocksOf != id) {
    _clocksOf = id;
    _clocks.value = const {};
  }
  return _clocks.value;
}

void _toggleClock(String exId) {
  final open = {..._openClocks()};
  if (!open.remove(exId)) open.add(exId);
  _clocks.value = open;
}

class SessionScreen extends StatelessWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    if (!fit.isSessionComplete && fit.session != null) {
      return ListenableBuilder(listenable: LanePick.instance, builder: (context, _) => _liveScreen(context, gc));
    }
    return KeyedSubtree(
      key: const ValueKey('session-done'),
      child: fit.nothingSaved ? _nothingSaved(context, gc) : _complete(context, gc),
    );
  }

  static final _past = ValueNotifier(false);
  static final _up = ValueNotifier(0);

  Widget _liveScreen(BuildContext context, GymColors gc) {
    final s = fit.session!;
    final locked = fit.sessionLocked && !s.manual;
    final run = fit.flowRun;
    final end = fit.flowAtEnd;
    if (run == null) _warmToast(context, gc);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: gc.bg,
        child: Column(children: [
          WorkoutHead(
            locked: locked,
            past: _past,
            unlock: _lockedChip(gc),
            onMenu: () => _workoutMenu(context),
            onFinish: () => askFinishWorkout(context),
            onUp: () => _up.value++,
          ),
          Expanded(
            child: NotificationListener<ScrollNotification>(
              onNotification: (_) => true,
              child: run != null
                  ? _movePage(context, locked)
                  : end
                      ? _endPage(context, gc, locked)
                      : _CardScroll(
                key: ValueKey(fit.listLayout ? 'list' : 'cards'),
                index: fit.listLayout ? 0 : s.currentIndex,
                fresh: _fresh(s),
                past: _past,
                up: _up,
                builder: (context, warm, room, scroll, clock) => Ground(
                  tone: GroundTone.tartan,
                  inset: false,
                  controller: scroll,
                  sheetPadding: EdgeInsets.only(top: room < 640 ? 12 : 16, bottom: 24),
                  top: fit.listLayout ? _listTop(context, s, locked, clock) : _cardTop(context, s, locked, clock),
                  sheet: fit.listLayout ? _listSheet(context, gc, s, warm, room, locked) : _cardSheet(context, gc, s, warm, room, locked),
                ),
              ),
            ),
          ),
          if (run != null)
            ticking(() => _moveBar(run, locked))
          else if (end)
            FlowBar(
              label: t.hmCoolMin(fit.flowMinutes(warm: false)),
              link: t.flowFinishNow,
              onLink: locked ? () {} : fit.finishSession,
              onTap: locked ? () {} : fit.startCoolDown,
            )
          else
            _actionBar(context, gc, s, locked),
        ]),
      ),
    );
  }

  void _warmToast(BuildContext context, GymColors gc) {
    final minutes = fit.takeWarmToast();
    if (minutes == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) showNotchToast(context, t.flowWarmToast(minutes), icon: PhosphorIconsBold.check, accent: gc.sage);
    });
  }

  Widget _movePage(BuildContext context, bool locked) => Ground(
        key: const ValueKey('flow-move'),
        tone: GroundTone.tartan,
        inset: false,
        sheetPadding: const EdgeInsets.only(top: 12, bottom: 24),
        top: ticking(() {
          final run = fit.flowRun;
          return run == null ? const SizedBox.shrink() : FlowStage(run);
        }),
        sheet: ticking(() {
          final run = fit.flowRun;
          return run == null ? const SizedBox.shrink() : _guard(locked, _side(context, FlowMoves(run)));
        }),
      );

  Widget _moveBar(MobilityRun run, bool locked) => FlowBar(
        label: run.last
            ? (run.warm ? (fit.sessionSetCount.done == 0 ? t.flowStartSet : t.flowStartSets) : t.finishShort)
            : (run.warm ? t.flowNextMove : t.flowNextStretch),
        link: run.warm ? t.flowSkipWarm : t.flowSkipCool,
        onLink: locked ? () {} : fit.skipFlow,
        onTap: locked ? () {} : fit.nextMove,
      );

  Widget _endPage(BuildContext context, GymColors gc, bool locked) => Ground(
        key: const ValueKey('flow-end'),
        tone: GroundTone.tartan,
        inset: false,
        sheetPadding: const EdgeInsets.only(top: 12, bottom: 24),
        top: const FlowEndHead(),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (fit.idleAsking) ...[_side(context, _idleCard(gc)), const SizedBox(height: 12)],
          _guard(locked, _side(context, const FlowEndList())),
          _guard(locked, _side(context, FlowAddSet(onAddExercise: () => showAddToSessionSheet(context)))),
        ]),
      );

  Widget _cardTop(BuildContext context, WorkoutSession s, bool locked, GlobalKey clock) {
    final ex = fit.currentExercise;
    final tiny = workoutTiny(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (s.manual) ManualTimes(),
      if (!tiny) WorkoutStrip(onTap: locked ? null : () => showSessionOverview(context)),
      if (ex != null)
        _ExerciseStage(
          index: s.currentIndex,
          haptic: true,
          autoMoves: fit.autoMoves,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ExerciseHead(ex, locked: locked),
            if (!tiny) ExerciseFacts(s.currentIndex, locked: locked) else const SizedBox(height: 6),
          ]),
        ),
      if (!s.manual) KeyedSubtree(key: clock, child: WorkoutClock(locked: locked)),
    ]);
  }

  Widget _listTop(BuildContext context, WorkoutSession s, bool locked, GlobalKey clock) {
    final count = fit.sessionSetCount;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (s.manual) ManualTimes(),
      if (!workoutTiny(context)) WorkoutStrip(
        line: [
          t.lwSetsOf(count.done, count.total),
          if (fit.sessionVolumeKg > 0) t.liftedSoFar(fit.liftedLabel(fit.sessionVolumeKg)),
        ].join(' · '),
        onTap: locked ? null : () => showSessionOverview(context),
      ),
      if (!s.manual) KeyedSubtree(key: clock, child: WorkoutClock(locked: locked, list: true)),
    ]);
  }

  Widget _side(BuildContext context, Widget child) => Padding(padding: EdgeInsets.symmetric(horizontal: lookSide(context)), child: child);

  bool _asksWarm(WorkoutSession s, bool locked) => !locked && s.flow && fit.warmAskDue;

  List<Widget> _firstRows(BuildContext context, GymColors gc, WorkoutSession s, bool locked) {
    final asking = _asksWarm(s, locked);
    final cells = locked || asking ? const <Widget>[] : _topCells(context, s);
    return [
      if (asking) ...[_side(context, const FlowAskCard(warm: true)), const SizedBox(height: 12)],
      if (fit.idleAsking) ...[_side(context, _idleCard(gc)), SizedBox(height: 12)],
      if (s.deload) ...[_guard(locked, _side(context, _deloadNote(gc))), const SizedBox(height: 12)],
      if (restNote(s) case final note?) ...[_side(context, _calmNote(gc, note, short: lookBig(context) || workoutTiny(context))), const SizedBox(height: 12)],
      if (cells.isNotEmpty) ...[_side(context, Row(children: cells)), const SizedBox(height: 12)],
    ];
  }

  Widget _cardSheet(BuildContext context, GymColors gc, WorkoutSession s, bool warm, double room, bool locked) {
    final ex = fit.currentExercise;
    final at = s.currentIndex;
    if (ex == null) return _side(context, _endButtons(context, gc, null, at, locked));
    final scale = MediaQuery.textScalerOf(context).scale(10) / 10;
    final tiny = workoutTiny(context);
    final wide = MediaQuery.sizeOf(context).width >= 380 && !lookBig(context);
    final asking = _asksWarm(s, locked);
    final cells = !locked && !asking && _topCells(context, s).isNotEmpty;
    final track = fit.flowShows && !tiny ? 6 * math.min(scale, 1.2) : 0.0;
    final free = room -
        track -
        (s.manual ? 200 : 262) * scale -
        (wide ? 118 : 170) * scale -
        math.min(2, math.max(0, ex.sets.length - 1)) * 52 * scale -
        62 -
        (cells ? 60 : 0) -
        (MachineLines.shows(at) ? 48 : 0) -
        (s.deload || restNote(s) != null ? 76 : 0);
    final begun = ex.sets.any((x) => x.done);
    final below = (tiny || room < 560) && begun && fit.hintFor(at)?.kind != AdviceKind.pain;
    final fits = ((room - track - 342 * math.min(scale, 1.1) - (below ? 0 : 76) - (room >= 640 && PartHint.early ? 56 : 0) - (wide ? 118 : 146) * math.min(scale, 1.2)) / 52).floor();
    final hints = locked || asking
        ? null
        : WorkoutHints(
            at,
            key: ValueKey('hints-${identityHashCode(ex)}'),
            slim: free < (fit.hintFor(at)?.kind == AdviceKind.pain ? 30 : 100) * scale,
            beat: tiny,
            tight: room < 640,
            onLeft: (left) => _leftSheet(context, left),
            padding: EdgeInsets.fromLTRB(lookSide(context), below ? 12 : 0, lookSide(context), below ? 0 : 12),
          );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ..._firstRows(context, gc, s, locked),
      if (!below) ?hints,
      if (!locked) _stopwatch(context, ex),
      if (!locked && MachineLines.shows(at)) _side(context, MachineLines(at)),
      _ExerciseStage(
        index: at,
        child: WorkoutLanes(at, locked: locked, circles: s.manual, fits: fits.clamp(1, 5), key: ValueKey('lanes-${identityHashCode(ex)}')),
      ),
      if (below) ?hints,
      _guard(locked, _side(context, _links(context, ex, at, more: () => _exerciseMenu(context, at)))),
      const SizedBox(height: 18),
      _guard(locked, _side(context, _endButtons(context, gc, ex, at, locked))),
    ]);
  }

  Widget _links(BuildContext context, SessionExercise ex, int at, {VoidCallback? more}) {
    final rest = fit.restLighter;
    final lighter = _lighterAt(ex);
    final mode = fit.modeOf(ex.id);
    final fresh = !ex.sets.any((x) => x.done);
    final second = rest != null && (more != null || rest.ex == at)
        ? LaneLink(lighterAsk(rest.ex, rest.set), onTap: () {
            HapticFeedback.selectionClick();
            final st = fit.session!.exercises[rest.ex].sets[rest.set];
            fit.restGoLighter();
            LanePick.instance.open(st);
          })
        : lighter != null
            ? LaneLink(lighterInSet(ex, lighter), onTap: () {
                HapticFeedback.selectionClick();
                fit.goLighter(at, lighter);
                LanePick.instance.open(ex.sets[lighter]);
              })
            : mode != 'cardio' && fit.isRepsOnly(ex.id)
                ? LaneLink(t.addWeightAction, onTap: () => fit.toggleRepsOnly(ex.id))
                : mode.isEmpty && fresh
                    ? fit.hasWarmup(at)
                        ? LaneLink(t.removeWarmup, onTap: () => fit.removeWarmupSets(at))
                        : LaneLink(t.lwWarmSets, onTap: () => fit.addWarmupSets(at))
                    : null;
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 18, children: [
        LaneLink(t.lwAddSet, onTap: () {
          HapticFeedback.selectionClick();
          fit.addSet(at);
        }),
        ?second,
        if (more != null) LaneLink(fit.session!.manual ? t.lwHowMore : t.lwHow, onTap: more),
      ]),
    );
  }

  Widget _stopwatch(BuildContext context, SessionExercise ex) => fit.modeOf(ex.id).isNotEmpty
      ? const SizedBox.shrink()
      : ValueListenableBuilder<Set<String>>(
          valueListenable: _clocks,
          builder: (_, open, _) => _clocksOf == identityHashCode(fit.session) && open.contains(ex.id)
              ? Padding(
                  padding: EdgeInsets.fromLTRB(lookSide(context), 0, lookSide(context), 12),
                  child: StopwatchCard(key: ValueKey('clock-${ex.id}'), compact: true),
                )
              : const SizedBox.shrink(),
        );

  Widget _endButtons(BuildContext context, GymColors gc, SessionExercise? ex, int at, bool locked) {
    final s = fit.session!;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: SheetPill(t.addExercise, icon: PhosphorIconsBold.plus, onTap: () => showAddToSessionSheet(context))),
        if (!fit.listLayout) ...[
          const SizedBox(width: 10),
          SheetPill('', said: t.addNote, icon: PhosphorIconsBold.notePencil,
              onTap: () => ex == null ? fit.openNoteEditor() : showWorkoutNoteEditor(context, ex.id)),
        ],
      ]),
      const SizedBox(height: 6),
      Wrap(alignment: WrapAlignment.spaceBetween, spacing: 18, children: [
        if (!fit.listLayout && ex != null && s.exercises.length > 1)
          LaneLink(t.dropExerciseAction, color: gc.textSecondary, onTap: () => _confirmDrop(context, at, t.catalogName(ex.id, ex.name))),
        LaneLink(t.lwFinish, onTap: () => askFinishWorkout(context)),
      ]),
    ]);
  }

  Widget _listSheet(BuildContext context, GymColors gc, WorkoutSession s, bool warm, double room, bool locked) {
    final coached = s.exercises.where((e) => fit.barWeightNote(e.id) != null).firstOrNull ?? s.exercises.where(coaches).firstOrNull;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ..._firstRows(context, gc, s, locked),
      for (var i = 0; i < s.exercises.length; i++) ...[
        _listExercise(context, gc, s, i, locked, coach: identical(s.exercises[i], coached)),
        SizedBox(height: s.exercises[i].linkedNext && i < s.exercises.length - 1 ? 8 : 26),
      ],
      _guard(locked, _side(context, _endButtons(context, gc, null, s.currentIndex, locked))),
    ]);
  }

  Widget _listExercise(BuildContext context, GymColors gc, WorkoutSession s, int i, bool locked, {bool coach = false}) {
    final ex = s.exercises[i];
    final def = fit.exerciseById(ex.id);
    final linked = i > 0 && s.exercises[i - 1].linkedNext || ex.linkedNext && i < s.exercises.length - 1;
    final done = ex.sets.isNotEmpty && ex.sets.every((st) => st.done);
    final spot = _hintSpot(s) == i;
    final beat = spot && WorkoutHints.speaking(i) ? null : fit.beatFor(i);
    final photo = def != null && fit.mediaFor(ex.id).isNotEmpty;
    final sub = [
      muscleLabel(ex.primary),
      if (fit.blockOf(ex) case (n: final n, of: final of) when of > 1) t.routineRepeatTag(n, of),
    ].join(' · ');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _side(
        context,
        Row(children: [
          if (def != null && !workoutTiny(context))
            _guard(
              locked,
              Semantics(
                button: true,
                label: t.a11yHowTo(exerciseName(def)),
                excludeSemantics: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => showExercisePreview(context, def, details: true),
                  child: SizedBox(
                      width: 56,
                      child: ExerciseMedia(ex: def, height: 56, radius: 14, bordered: false, ink: photo ? null : gc.text)),
                ),
              ),
            ),
          if (!workoutTiny(context)) const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              FitTitle(t.catalogName(ex.id, ex.name),
                  least: 0.8, style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text, height: 1.18)),
              const SizedBox(height: 2),
              Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
                if (linked) ...[
                  Icon(PhosphorIconsBold.link, size: 13, color: gc.brass),
                  const SizedBox(width: 4),
                  Text('${ex.jumpNext ? t.jumpSet : t.superset} · ', style: AppTheme.f(14, weight: FontWeight.w700, color: gc.brass)),
                ],
                Text(sub, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
                if (done) ...[
                  const SizedBox(width: 6),
                  Icon(PhosphorIconsBold.check, size: 14, color: gc.sage, semanticLabel: t.lookDone),
                ],
              ]),
            ]),
          ),
          _guard(
            locked,
            Semantics(
              button: true,
              label: t.moreOptions,
              excludeSemantics: true,
              onTap: () => _exerciseMenu(context, i),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _exerciseMenu(context, i),
                child: SizedBox(width: 48, height: 48, child: Icon(PhosphorIconsBold.dotsThree, size: 24, color: gc.textSecondary)),
              ),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 10),
      if (!locked) _stopwatch(context, ex),
      if (!locked)
        WorkoutHints(
          i,
          key: ValueKey('hints-${identityHashCode(ex)}'),
          slim: true,
          speaks: spot,
          coach: coach,
          onLeft: (left) => _leftSheet(context, left),
          padding: EdgeInsets.fromLTRB(lookSide(context), 0, lookSide(context), 10),
        ),
      if (beat != null && beat.stand != null)
        Padding(
          padding: EdgeInsets.fromLTRB(lookSide(context), 0, lookSide(context), 6),
          child: BeatLine(i, beat, short: true),
        ),
      if (!locked && MachineLines.shows(i)) _side(context, MachineLines(i)),
      WorkoutLanes(i, locked: locked, circles: true),
      _guard(locked, _side(context, _links(context, ex, i))),
    ]);
  }

  Widget _actionBar(BuildContext context, GymColors gc, WorkoutSession s, bool locked) {
    final list = fit.listLayout;
    final here = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    final at = !list || s.exercises.isEmpty || s.exercises[here].hasUndone ? here : fit.pendingAfter(here) ?? here;
    final ex = s.exercises.elementAtOrNull(at);
    final next = !list || !(ex?.hasUndone ?? false) ? null : t.catalogName(ex!.id, ex.name);
    final open = s.manual ? fit.openExercises.length : 0;
    final main = MediaQuery.withClampedTextScaling(
        maxScaleFactor: lookNarrow(context) ? 1.3 : 1.6, child: _mainAction(context, s, ex, at, locked));
    return WorkoutBar(
      foot: open > 1 ? Center(child: LinkButton(t.tickAllExercises(open), size: 15, onTap: () => _tickAll(context, gc))) : null,
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (next != null) ...[
          Text(next,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 7),
        ],
        if (list)
          main
        else
          Row(children: [
            _step(gc, PhosphorIconsBold.caretLeft, t.prevExercise, !locked && here > 0 ? fit.prevExercise : null),
            const SizedBox(width: 10),
            Expanded(child: main),
            const SizedBox(width: 10),
            _step(gc, PhosphorIconsBold.caretRight, t.nextExercise, !locked && here < s.exercises.length - 1 ? fit.nextExercise : null),
          ]),
      ]),
    );
  }

  Widget _step(GymColors gc, IconData icon, String label, VoidCallback? onTap) => Semantics(
        button: true,
        enabled: onTap != null,
        label: sentenceCase(label),
        excludeSemantics: true,
        onTap: onTap,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
            child: Icon(icon, size: 19, color: onTap == null ? gc.textTertiary : gc.text),
          ),
        ),
      );

  Widget _mainAction(BuildContext context, WorkoutSession s, SessionExercise? ex, int exIdx, bool locked) {
    Widget button(String label, VoidCallback action, {IconData? icon}) =>
        GoButton(label: label, icon: icon, height: 58, onTap: () => fit.tapMain(action));
    Widget finish() => _guard(locked, button(t.finishShort, () => askFinishWorkout(context)));

    if (s.manual) {
      final open = fit.openExercises;
      if (open.isEmpty) return finish();
      if (open.contains(exIdx)) return button(t.exerciseDone, () => fit.doneExercise(exIdx));
      return button(sentenceCase(t.nextExercise), () => fit.goToExercise(open.firstWhere((i) => i > exIdx, orElse: () => open.first)));
    }
    final pending = ex == null ? -1 : LanePick.instance.pending(ex);
    if (pending >= 0 && ex != null) {
      final st = ex.sets[pending];
      final byTime = fit.runsClock(ex.id) && (st.sec ?? 30) > 0;
      final byRep = !byTime && fit.repHolds(ex.id) && st.counts && st.reps > 0;
      if ((byTime || byRep) && fit.holding && fit.holdEx == exIdx) {
        return ticking(() => button(
            fit.holdPaused
                ? t.finishHoldNow
                : byRep
                    ? '${t.stopLabel} · ${fit.holdRepLabel ?? ''}'
                    : fit.holdOvertime
                        ? '${t.stopLabel} · +${durationLabel(fit.holdExtra)}'
                        : '${t.stopLabel} · ${durationLabel(fit.holdRemaining ?? 0)}',
            fit.holdPaused ? fit.completeHold : fit.stopHold));
      }
      if (byTime) {
        return button(t.startHold(fit.holdLength(ex, st.sec ?? 30)), () => fit.startHoldAt(exIdx, pending), icon: PhosphorIconsFill.play);
      }
      if (byRep) {
        return button(t.startRepHold(st.reps, fit.repHoldFor(ex.id)), () => fit.startRepHoldAt(exIdx, pending), icon: PhosphorIconsFill.play);
      }
      final n = setNo(ex, pending);
      final side = !st.half && fit.restsBetweenSides(exIdx, st);
      return button(!st.counts ? t.lwWarmDone : (side ? t.lwSideDone(n) : t.lwSetDone(n)), () => fit.toggleSetAt(exIdx, pending));
    }
    if (fit.pendingAfter(exIdx) != null) return button(sentenceCase(t.nextExercise), fit.goNextPending);
    if (fit.coolOffered) return _guard(locked, button(t.hmCoolMin(fit.flowMinutes(warm: false)), fit.startCoolDown));
    return finish();
  }

  void _tickAll(BuildContext context, GymColors gc) {
    final names = [for (final i in fit.openExercises) fit.session!.exercises[i]].map((e) => t.catalogName(e.id, e.name)).toList();
    final undo = fit.doneAllSets();
    if (undo == null) return;
    HapticFeedback.mediumImpact();
    showNotchToast(context, t.tickedExercises(names.length),
        subtitle: names.join(', '),
        icon: PhosphorIconsFill.checkCircle,
        accent: gc.sage,
        action: t.undo,
        onTap: undo,
        duration: const Duration(seconds: 6));
  }

  static bool _fresh(WorkoutSession s) => !s.manual && !s.exercises.any((e) => e.sets.any((x) => x.done));

  void _leftSheet(BuildContext context, List<SessionExercise> left) => showAppSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (sheet) {
          void answer(bool first) {
            Navigator.pop(sheet);
            fit.answerLeftovers(first);
          }

          return AppSheet(children: [
            SheetTitle(t.leftTitle, subtitle: t.leftBody([for (final e in left) t.catalogName(e.id, e.name)].join(', '))),
            const SizedBox(height: 18),
            PrimaryButton(label: t.leftFirst, onTap: () => answer(true)),
            Center(child: LinkButton(t.leftPlan, onTap: () => answer(false))),
          ]);
        },
      );

  List<Widget> _topCells(BuildContext context, WorkoutSession s) {
    final asks = fit.asksEnergyAt(_hintSpot(s));
    final brought = !fit.idleAsking && fit.leftoverAsk.isEmpty && fit.broughtPart != null;
    final cells = [
      if (asks)
        SlimRow(
            cell: true,
            icon: PhosphorIconsRegular.smiley,
            text: t.slimEnergy,
            semantic: t.hintEnergyAsk,
            onTap: () => showEnergySheet(context)),
      if (brought)
        SlimRow(
            cell: true,
            icon: PhosphorIconsRegular.clockClockwise,
            text: t.slimAdded,
            semantic: t.broughtTitle,
            onTap: () => showBroughtSheet(context)),
    ];
    return [
      for (final (i, cell) in cells.indexed) ...[
        if (i > 0) const SizedBox(width: 6),
        Expanded(child: cell),
      ],
    ];
  }

  Widget _idleCard(GymColors gc) => SoftCard(
        radius: 20,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
                padding: const EdgeInsets.only(top: 1), child: Icon(PhosphorIconsRegular.clockCountdown, size: 20, color: gc.accent)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.idleTitle, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 3),
                Text(t.idleBody(fit.idleMinutes),
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
          ]),
          const SizedBox(height: 12),
          SheetPill(t.idleKeep, onTap: () => fit.answerIdle(false)),
          Center(child: LinkButton(t.idleFinish, size: 15, onTap: () => fit.answerIdle(true))),
        ]),
      );

  static String? restNote(WorkoutSession s) {
    if (s.deload || !_fresh(s)) return null;
    return switch (fit.ready?.tip) {
      ReadyTip.walk => t.rdNoteWalk,
      ReadyTip.sick => t.rdNoteSick,
      _ => null,
    };
  }

  Widget _calmNote(GymColors gc, String title, {bool short = false}) => Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Icon(PhosphorIconsRegular.leaf, size: 20, color: gc.sage),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
              if (!short) ...[
                const SizedBox(height: 2),
                Text(t.rdNoteBody, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ],
            ]),
          ),
        ]),
      );

  Widget _deloadNote(GymColors gc) {
    final auto = fit.session?.lightened ?? false;
    final eased = fit.session?.eased ?? false;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 4, 8),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Icon(PhosphorIconsRegular.feather, size: 20, color: gc.sage),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(auto && !eased ? t.deloadNow : t.lightSession, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            const SizedBox(height: 2),
            Text(eased ? t.rdEased : auto ? t.deloadNowHint : t.lightSessionNote,
                style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
        if (fit.canSkipDeload || !auto)
          Flexible(flex: 0, child: LinkButton(auto ? t.deloadSkip : t.lightSessionOff, onTap: fit.toggleLightSession, size: 14)),
      ]),
    );
  }

  void _exerciseMenu(BuildContext context, int i) {
    final gc = context.gc;
    final s = fit.session;
    if (s == null || i >= s.exercises.length) return;
    final ex = s.exercises[i];
    final mode = fit.modeOf(ex.id);
    final repsOnly = fit.isRepsOnly(ex.id);
    final name = t.catalogName(ex.id, ex.name);
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.85),
        decoration: sheetDecoration(gc),
        child: SheetScroll(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(name, subtitle: muscleLabel(ex.primary)),
              const SizedBox(height: 14),
              OptionGroup([
                if (fit.exerciseById(ex.id) case final def?)
                  OptionItem(t.howToDoIt, icon: PhosphorIconsRegular.personSimpleTaiChi, onTap: () {
                    Navigator.pop(sheet);
                    showExercisePreview(context, def, details: true);
                  }),
                if (!fit.sessionPaused && !s.manual)
                  OptionItem(t.swapExercise, icon: PhosphorIconsRegular.arrowsLeftRight, onTap: () {
                    Navigator.pop(sheet);
                    showSwapExerciseSheet(context, i);
                  }),
                if (fit.usesMachines(ex.id))
                  OptionItem(t.machineMenu, icon: PhosphorIconsRegular.barbell, detail: fit.machineName(ex.machine), onTap: () {
                    Navigator.pop(sheet);
                    showSessionMachineSheet(context, i);
                  }),
                if (fit.allHistory(ex.id).isNotEmpty)
                  OptionItem(sentenceCase(t.history), icon: PhosphorIconsRegular.clockCounterClockwise, onTap: () {
                    Navigator.pop(sheet);
                    showExerciseHistorySheet(context, ex.id);
                  }),
                if (fit.exerciseById(ex.id) case final def?)
                  OptionItem(t.youtubeForm,
                      icon: PhosphorIconsRegular.youtubeLogo, detail: t.youtubeFormHint, onTap: () {
                    Navigator.pop(sheet);
                    openFormVideo(context, def);
                  }),
                OptionItem(t.newNote, icon: PhosphorIconsRegular.notePencil, onTap: () {
                  Navigator.pop(sheet);
                  showWorkoutNoteEditor(context, ex.id);
                }),
                if (mode != 'cardio' && repsOnly)
                  OptionItem(sentenceCase(t.addWeightAction), icon: PhosphorIconsRegular.barbell, onTap: () {
                    Navigator.pop(sheet);
                    fit.toggleRepsOnly(ex.id);
                  })
                else if (mode.isEmpty && fit.hasWarmup(i))
                  OptionItem(t.removeWarmup, icon: PhosphorIconsRegular.fire, onTap: () {
                    Navigator.pop(sheet);
                    fit.removeWarmupSets(i);
                  })
                else if (mode.isEmpty)
                  OptionItem(sentenceCase(t.addWarmup), icon: PhosphorIconsRegular.fire, onTap: () {
                    Navigator.pop(sheet);
                    fit.addWarmupSets(i);
                  }),
                if (mode != 'cardio' && !repsOnly)
                  OptionItem(t.exerciseUnitSwitch(fit.isLbFor(ex.id) ? 'kg' : 'lb'),
                      icon: PhosphorIconsRegular.scales, onTap: () {
                    Navigator.pop(sheet);
                    fit.setExerciseUnits(ex.id, fit.isLbFor(ex.id) ? 'kg' : 'lb');
                  }),
                if (mode == 'cardio' && !kNoDistance.contains(ex.id))
                  OptionItem(t.exerciseUnitSwitch(fit.isMiFor(ex.id) ? 'km' : 'mi'),
                      icon: PhosphorIconsRegular.ruler, onTap: () {
                    Navigator.pop(sheet);
                    fit.setExerciseDistance(ex.id, fit.isMiFor(ex.id) ? 'km' : 'mi');
                  }),
                if (mode.isEmpty)
                  OptionItem(t.stopwatch,
                      icon: PhosphorIconsRegular.timer, selected: _clocksOf == identityHashCode(s) && _clocks.value.contains(ex.id), onTap: () {
                    Navigator.pop(sheet);
                    _toggleClock(ex.id);
                  }),
                if (i > 0)
                  OptionItem(t.moveUp, icon: PhosphorIconsRegular.arrowUp, onTap: () {
                    Navigator.pop(sheet);
                    fit.moveSessionExercise(i, -1);
                  }),
                if (i < s.exercises.length - 1)
                  OptionItem(t.moveDown, icon: PhosphorIconsRegular.arrowDown, onTap: () {
                    Navigator.pop(sheet);
                    fit.moveSessionExercise(i, 1);
                  }),
                if (i < s.exercises.length - 1)
                  OptionItem(ex.linkedNext ? t.supersetUnlink : t.supersetLink,
                      icon: ex.linkedNext ? PhosphorIconsRegular.linkBreak : PhosphorIconsRegular.link, onTap: () {
                    Navigator.pop(sheet);
                    fit.toggleSessionLink(i);
                    if (!s.exercises[i].linkedNext) return;
                    HapticFeedback.selectionClick();
                    showNotchToast(context, t.superset,
                        subtitle: t.supersetHint, icon: PhosphorIconsFill.link, accent: gc.brass);
                  }),
                if (i < s.exercises.length - 1 && ex.linkedNext)
                  OptionItem(t.jumpSet, icon: PhosphorIconsRegular.arrowsClockwise, selected: ex.jumpNext, onTap: () {
                    Navigator.pop(sheet);
                    fit.toggleSessionJump(i);
                    if (!s.exercises[i].jumpNext) return;
                    HapticFeedback.selectionClick();
                    showNotchToast(context, t.jumpSet,
                        subtitle: t.jumpSetHint, icon: PhosphorIconsFill.arrowsLeftRight, accent: gc.brass);
                  }),
                OptionItem(t.lightSession,
                    icon: PhosphorIconsRegular.feather,
                    selected: s.deload,
                    onTap: () {
                      Navigator.pop(sheet);
                      fit.toggleLightSession();
                    }),
                if (s.exercises.length > 1)
                  OptionItem(t.dropExerciseAction, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
                    Navigator.pop(sheet);
                    _confirmDrop(context, i, name);
                  }),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  int _hintSpot(WorkoutSession s) {
    final here = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    return s.exercises.isEmpty || s.exercises[here].hasUndone ? here : fit.pendingAfter(here) ?? here;
  }

  Widget _guard(bool locked, Widget child) => _LockGuard(locked: locked, child: child);

  void _setLock(bool on) {
    if (fit.sessionLocked == on) return;
    HapticFeedback.mediumImpact();
    fit.toggleSessionLock();
  }

  Future<void> _confirmDrop(BuildContext context, int exIdx, String name) async {
    final s = fit.session;
    if (s == null || exIdx >= s.exercises.length) return;
    final ex = s.exercises[exIdx];
    final done = ex.sets.where((x) => x.done).length;
    final ok = await askConfirm(
      context,
      title: t.dropExercise,
      body: done == 0 ? t.dropExerciseBody(name) : t.dropExerciseSets(name, done),
      confirmLabel: t.drop,
    );
    if (!ok || !identical(fit.session, s)) return;
    final undo = fit.removeSessionExercise(s.exercises.indexOf(ex));
    if (undo == null || !context.mounted) return;
    showNotchToast(context, t.dropExerciseDone(name),
        icon: PhosphorIconsFill.trash,
        accent: context.gc.textSecondary,
        action: t.undo,
        onTap: undo,
        duration: const Duration(seconds: 6));
  }

  void _workoutMenu(BuildContext context) {
    final gc = context.gc;
    final s = fit.session;
    if (s == null) return;
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) {
        void go(VoidCallback action) {
          Navigator.pop(sheet);
          action();
        }

        return Container(
          padding: sheetPad(sheet),
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.85),
          decoration: sheetDecoration(gc),
          child: SheetScroll(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.workoutMenu),
              const SizedBox(height: 14),
              OptionGroup([
                if (!finishInHead(context))
                  OptionItem(t.lwFinish, icon: PhosphorIconsRegular.flagCheckered, onTap: () => go(() => askFinishWorkout(context))),
                OptionItem(t.brMenu, icon: PhosphorIconsRegular.wind, onTap: () => go(() => showBreathSheet(context, id: 'between'))),
                if (s.flow) ...[
                  OptionItem(t.lwWarm,
                      icon: PhosphorIconsRegular.fire, selected: fit.warmUpOn, onTap: () => go(() => fit.setWarmUp(!fit.warmUpOn))),
                  OptionItem(t.intCool,
                      icon: PhosphorIconsRegular.personSimpleTaiChi,
                      selected: fit.coolDownOn,
                      onTap: () => go(() => fit.setCoolDown(!fit.coolDownOn))),
                ],
                if (!s.manual)
                  OptionItem(t.lockWorkout, icon: PhosphorIconsRegular.fingerprint, onTap: () => go(() => _setLock(true))),
                OptionItem(titleCase(t.workoutOverview),
                    icon: PhosphorIconsRegular.listBullets, onTap: () => go(() => showSessionOverview(context))),
                OptionItem(sentenceCase(t.addExercise),
                    icon: PhosphorIconsRegular.plus, onTap: () => go(() => showAddToSessionSheet(context))),
                OptionItem(t.lightSession,
                    icon: PhosphorIconsRegular.feather, selected: s.deload, onTap: () => go(fit.toggleLightSession)),
                OptionItem(t.stepOutOfWorkout,
                    icon: PhosphorIconsRegular.caretDown, onTap: () => go(fit.stepOutOfSession)),
                OptionItem(t.discardWorkout,
                    icon: PhosphorIconsRegular.trash, danger: true, onTap: () => go(() => _discard(context))),
              ]),
            ]),
          ),
        );
      },
    );
  }

  Future<void> _discard(BuildContext context) async {
    final s = fit.session;
    final ok = await askConfirm(
      context,
      title: t.discardTitle,
      body: t.discardBody,
      cancelLabel: t.keepTraining,
      confirmLabel: t.discard,
      danger: true,
    );
    if (ok && s != null && identical(s, fit.session) && !s.complete) fit.discardSession();
  }

  Widget _lockedChip(GymColors gc) => _HoldToUnlock(onUnlock: () => _setLock(false));

  int? _lighterAt(SessionExercise ex) {
    final at = ex.sets.lastIndexWhere((x) => x.done && x.counts);
    if (at < 0 || !fit.canGoLighter(ex.id, ex.sets[at])) return null;
    final resting = fit.restLighter;
    return resting != null && resting.set == at && identical(fit.session!.exercises[resting.ex], ex) ? null : at;
  }

  Widget _nothingSaved(BuildContext context, GymColors gc) => Ground(
        tone: GroundTone.tartan,
        top: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.nothingSavedTitle, style: AppTheme.d(28, weight: FontWeight.w800, color: Colors.white, height: 1.1)),
            const SizedBox(height: 10),
            Text(t.nothingSavedBody, style: AppTheme.f(16, weight: FontWeight.w500, color: kTartanSoft, height: 1.4)),
          ]),
        ),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          GoButton(label: t.keepTraining, onTap: fit.continueSession),
          const SizedBox(height: 6),
          Center(child: LinkButton(t.finishAskLeave, size: 15, onTap: fit.discardSession)),
        ]),
      );

  Widget _complete(BuildContext context, GymColors gc) {
    final prs = fit.gamification ? fit.summaryPrs : 0;
    final streak = fit.streakWeeks ? 0 : fit.currentStreak;
    final goalHit = fit.goalPct >= 100;
    final first = fit.totalSessions <= 1;
    final vsLast = fit.beatLift ? null : fit.summaryVsLast;
    final vol = fit.summaryVolumeKg;
    final sets = fit.session?.summarySets ?? 0;
    final next = fit.nextRoutineToday;
    final filed = fit.filedSession;
    final manual = fit.session?.manual == true;
    final ids = [for (final e in filed?.exercises ?? const <LoggedExercise>[]) e.id];
    final beat = fit.beatLift && filed != null ? fit.summaryBeat : null;
    final records = prs > 0 ? fit.summaryRecords : const <(LoggedExercise, LoggedSet)>[];
    final facts = [
      if (first || goalHit || streak >= 3)
        DoneLine(
          icon: first ? PhosphorIconsRegular.confetti : (goalHit ? PhosphorIconsRegular.target : PhosphorIconsRegular.flame),
          color: gc.sage,
          title: t.finishHeadline(prs: 0, streak: streak, goalHit: goalHit, first: first),
          body: t.finishBody(prs: 0, streak: streak, goalHit: goalHit),
        ),
      if (beat != null) BeatTotalCard(beat, flat: true),
      if (vsLast != null && prs == 0) _vsLast(gc, vsLast),
      if (fit.summaryFirstTime && !(vsLast != null && prs == 0) && !first)
        DoneLine(icon: PhosphorIconsRegular.flag, title: t.firstTime, body: t.lwFirstMark),
      if (records.isNotEmpty) RecordRow(records),
    ];
    final work = filed == null || manual ? null : fit.workOf([filed]);
    final cool = work != null && filed?.cool == null && movesFor(work, warm: false).isNotEmpty;
    final photos = filed != null && fit.momentsOf(filed).isNotEmpty;
    Widget gap(Widget child, [int index = 2]) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Rise(index: index, child: child));
    Widget folding(Widget? child) => AnimatedSize(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: child == null ? const SizedBox(width: double.infinity) : gap(child),
        );

    return _Celebrate(
      active: sets > 0 && fit.gamification,
      child: Ground(
        tone: GroundTone.tartan,
        pinned: t.sessionComplete.isEmpty ? null : sentenceCase(t.sessionComplete),
        bar: MediaQuery.removePadding(
          context: context,
          removeBottom: true,
          child: DoneBar(
            onDone: fit.saveAndExit,
            onShare: () => showShareSheet(context, initial: ShareKind.streak),
            onPhoto: sets > 0 && fit.sessions.isNotEmpty ? () => showStickerEditor(context, filed ?? fit.sessions.last, prs: prs) : null,
          ),
        ),
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (filed != null && FlowResult.shows(filed)) ...[const FlowTrack(at: FlowPart.done), const SizedBox(height: 14)],
          _countUp(
          vol,
          (v) => LiftDoneHead(
            number: filed == null ? null : workoutNumber(filed),
            manual: manual,
            ids: ids,
            name: filed?.name,
            onName: filed == null || fit.sessionRoutine != null ? null : () => _rename(context, filed),
            onBody: () => showSessionMusclesSheet(context),
            stats: [
              (fit.summaryDurationLabel, t.lwTime),
              ('$sets', t.lwSets(sets)),
              vol > 0 ? (fit.liftedLabel(v.roundToDouble()), t.lwLifted) : ('${ids.length}', t.lwExercises(ids.length)),
            ],
          ),
        ),
        ]),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          folding(fit.forgotEndAt == null ? null : _forgotCard(gc, fit.forgotEndAt!)),
          if (fit.session?.autoEnded == true) gap(_autoEndedNote(gc, fit.session!.lastDoneAt ?? filed?.date ?? DateTime.now())),
          if (filed != null && fit.goalsReachedIn(filed).isNotEmpty) gap(ReachedGoals(filed)),
          folding(fit.summaryLevelUp == null ? null : _levelUpCard(context, gc, fit.summaryLevelUp!)),
          if (filed != null && FlowResult.shows(filed)) gap(FlowResult(filed), 1),
          if (fit.coolAskDue && fit.session?.flow == true) gap(const FlowAskCard(warm: false), 1),
          if (facts.isNotEmpty) gap(DoneCard(facts), 1),
          if (filed != null && FriendsAfterCard.shows(filed.dayKey)) gap(FriendsAfterCard(filed), 1),
          if (filed != null && filed.exercises.any((e) => e.bar != null)) gap(BarIncluded(filed), 1),
          if (filed != null) gap(HardCard(filed)),
          if (filed != null && fit.isCardioSession(filed)) gap(SessionFeelCard(filed, effort: false)),
          if (fit.askCheckIn && filed != null) gap(CheckInCard(filed)),
          if (fit.tuneTargets.isNotEmpty) gap(_TuneCard(fit.tuneTargets)),
          if (fit.sessionExtras.isNotEmpty || identical(_extrasFor, fit.session)) gap(const _ExtrasCard()),
          const Rise(index: 3, child: PartNextCard()),
          gap(
            DoneTiles([
              if (filed != null && !photos)
                (LookIcons.camera, t.lwAddPhotos, () async {
                  final source = await pickPhotoSource(context);
                  if (source != null) await addMomentsFrom(source, date: filed.date);
                }),
              if (cool) (LookIcons.yogaMat, t.mobCool, () => showMobilitySheet(context, work, warm: false)),
              if (fit.sessionRoutine == null)
                (LookIcons.routine, t.lwSaveRoutine, () => _saveRoutine(context))
              else if (fit.sessionEditedRoutine)
                (LookIcons.routine, t.lwSaveChanges, () => _saveRoutine(context)),
              (LookIcons.history, t.keepTraining, fit.continueSession),
            ]),
            3,
          ),
          if (photos) gap(SessionPhotos(filed)),
          if (next != null) gap(_nextRoutineCard(gc, next), 3),
          if (filed != null)
            Center(
              child: LinkButton(t.lwSeeAll, size: 15, onTap: () {
                fit.saveAndExit();
                fit.openWorkout(filed);
              }),
            ),
        ]),
      ),
    );
  }

  Future<void> _rename(BuildContext context, LoggedSession filed) async {
    final v = await askText(context, title: t.sessionName, initial: filed.name ?? '', hint: t.sessionNameHint);
    if (v != null) fit.renameSession(filed, v);
  }

  Widget _vsLast(GymColors gc, int pct) => DoneLine(
        icon: pct > 0 ? PhosphorIconsBold.trendUp : PhosphorIconsBold.equals,
        color: pct > 0 ? gc.sage : gc.textSecondary,
        title: pct == 0 ? t.sameAsLast : '${pct > 0 ? '+' : ''}$pct%',
        body: pct == 0 ? null : sentenceCase(t.vsLastTime),
      );

  Widget _nextRoutineCard(GymColors gc, Routine next) {
    final today = fit.routinesOn(todayDate());
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.nextToday,
              style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
          const SizedBox(height: 7),
          Text(fit.routineTitle(next),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, height: 1.15)),
          const SizedBox(height: 5),
          Text(
              [
                fit.routineSize(next),
                if (today.length > 1) t.routineOfDay(today.indexOf(next) + 1, today.length),
              ].join(' · '),
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
          const SizedBox(height: 16),
          SheetPill(t.startWorkout, icon: PhosphorIconsFill.play, onTap: fit.startNextRoutine),
        ],
      ),
    );
  }

  Future<void> _saveRoutine(BuildContext context) async {
    final accent = context.gc.sage;
    final routine = fit.sessionRoutine;
    if (routine != null) {
      final skip = await _confirmRoutineChanges(context, routine);
      if (skip == null || !context.mounted) return;
      fit.saveSessionIntoRoutine(skip: skip);
      showNotchToast(context, t.routineUpdated, icon: PhosphorIconsFill.listChecks, accent: accent);
      return;
    }
    final name = await askText(context, title: t.routineName, initial: fit.filedSession?.name ?? t.newRoutineName);
    if (name == null || !context.mounted || fit.saveSessionAsRoutine(name).isEmpty) return;
    showNotchToast(context, t.savedAsRoutine, icon: PhosphorIconsFill.listChecks, accent: accent);
  }

  Future<Set<String>?> _confirmRoutineChanges(BuildContext context, Routine routine) async {
    final gc = context.gc;
    final edits = fit.sessionRoutineEdits;
    final skip = {for (final e in edits) if (e.down) e.key};
    String named(Exercise ex, String? slot) {
      if (slot == null) return exerciseName(ex);
      final repeat = fit.routineRepeat(routine, slot);
      return repeat.of > 1
          ? '${exerciseName(ex)} (${t.routineRepeatTag(repeat.n, repeat.of).toLowerCase()})'
          : exerciseName(ex);
    }

    (IconData, Color, String) look(({String key, String kind, Exercise ex, Exercise? was, String? slot, String detail, bool down}) e) =>
        switch (e.kind) {
          'add' => (PhosphorIconsBold.plus, gc.sage, exerciseName(e.ex)),
          'remove' => (PhosphorIconsBold.minus, gc.danger, exerciseName(e.ex)),
          'swap' => (
              PhosphorIconsBold.arrowsLeftRight,
              gc.brass,
              e.was == null ? exerciseName(e.ex) : '${exerciseName(e.was!)} → ${exerciseName(e.ex)}'
            ),
          'order' => (PhosphorIconsBold.arrowsDownUp, gc.brass, t.routineOrderChanged),
          'sets' => (
              PhosphorIconsBold.stack,
              gc.brass,
              '${named(e.ex, e.slot)} · ${e.detail} ${t.statSets.toLowerCase()}'
            ),
          'reps' => (
              PhosphorIconsBold.repeat,
              gc.brass,
              '${named(e.ex, e.slot)} · ${t.repsTitle.toLowerCase()} ${e.detail}'
            ),
          _ => (
              PhosphorIconsBold.barbell,
              gc.brass,
              '${named(e.ex, e.slot)} · ${t.weightLabel.toLowerCase()} ${e.detail}'
            ),
        };

    final ok = await showAppDialog<bool>(
      context: context,
      builder: (dctx) => StatefulBuilder(
        builder: (dctx, setDialog) {
          Widget row(({String key, String kind, Exercise ex, Exercise? was, String? slot, String detail, bool down}) e) {
            final (icon, color, text) = look(e);
            final on = !skip.contains(e.key);
            return Semantics(
              checked: on,
              label: text,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setDialog(() => on ? skip.add(e.key) : skip.remove(e.key));
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 180),
                      opacity: on ? 1 : 0.4,
                      child: Container(
                        width: 26,
                        height: 26,
                        decoration: BoxDecoration(color: color.withValues(alpha: 0.16), shape: BoxShape.circle),
                        child: Icon(icon, size: 13, color: color),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 180),
                        style: AppTheme.f(14, weight: FontWeight.w600, color: on ? gc.text : gc.textTertiary),
                        child: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                    ),
                    const SizedBox(width: 10),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      width: 22,
                      height: 22,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: on ? gc.accent : Colors.transparent,
                        border: Border.all(color: on ? gc.accent : gc.textTertiary, width: 1.5),
                      ),
                      child: on ? Icon(PhosphorIconsBold.check, size: 12, color: gc.onEmber) : null,
                    ),
                  ]),
                ),
              ),
            );
          }

          final any = edits.any((e) => !skip.contains(e.key));
          return appDialog(
            gc,
            title: Text(t.saveChangesTitle(fit.routineTitle(routine)),
                style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
            content: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(dctx).height * 0.45),
              child: SheetScroll(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(edits.length > 1 ? t.saveChangesPickBody : t.saveChangesBody,
                        style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                    const SizedBox(height: 12),
                    for (final e in edits) row(e),
                  ],
                ),
              ),
            ),
            actions: [
              dialogAction(t.cancel, gc.textSecondary, () => Navigator.of(dctx).pop(false), strong: false),
              dialogAction(t.save, any ? gc.accent : gc.textTertiary, () {
                if (any) Navigator.of(dctx).pop(true);
              }),
            ],
          );
        },
      ),
    );
    return ok == true ? skip : null;
  }

  Widget _countUp(double to, Widget Function(double v) builder) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: to),
        duration: Duration(milliseconds: WidgetsBinding.instance.platformDispatcher.accessibilityFeatures.disableAnimations ? 0 : 1100),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => builder(v),
      );

  Widget _autoEndedNote(GymColors gc, DateTime at) => SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(PhosphorIconsRegular.clockCounterClockwise, size: 18, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(t.idleSavedCard(t.clockTime(at)),
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ),
        ]),
      );

  Widget _forgotCard(GymColors gc, DateTime at) {
    final time = t.clockTime(at);
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(PhosphorIconsRegular.clockCounterClockwise, size: 18, color: gc.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.forgotEndTitle, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
              const SizedBox(height: 3),
              Text(t.forgotEndBody(time),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
            ]),
          ),
        ]),
        const SizedBox(height: 12),
        PrimaryButton(
          label: t.forgotEndAction(time),
          height: 44,
          onTap: () {
            HapticFeedback.selectionClick();
            fit.endAtLastSet();
          },
        ),
      ]),
    );
  }

  Widget _levelUpCard(BuildContext context, GymColors gc, ({Exercise from, Exercise to, int reps}) level) {
    final inRoutine = fit.levelUpInRoutine;
    Widget link(String label, VoidCallback onTap) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            child: Text(label, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
          ),
        );
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(children: [
            Semantics(
              button: true,
              label: t.levelUpSee,
              child: GestureDetector(
                onTap: () => showExercisePreview(context, level.to),
                child: SizedBox(width: 64, child: ExerciseMedia(ex: level.to, height: 64, radius: 12)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Icon(PhosphorIconsBold.trendUp, size: 13, color: gc.sage),
                  const SizedBox(width: 6),
                  Text(t.levelUpKicker,
                      style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.sage, letterSpacing: 1.4)),
                ]),
                const SizedBox(height: 4),
                Text(exerciseName(level.to),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 3),
                Text(t.levelUpBody(level.reps, exerciseName(level.from)),
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
          ]),
          const SizedBox(height: 12),
          Pressable(
            onTap: () {
              if (!inRoutine) {
                showExercisePreview(context, level.to);
                return;
              }
              final name = exerciseName(level.to);
              final routine = fit.levelUpSwap();
              if (routine == null) return;
              HapticFeedback.lightImpact();
              showNotchToast(context, t.levelUpSwapped(name, routine),
                  icon: PhosphorIconsFill.checkCircle, accent: gc.sage);
            },
            child: Container(
              height: 46,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: gc.sageSoft, borderRadius: BorderRadius.circular(100)),
              child: Text(inRoutine ? t.levelUpSwap(fit.routineTitle(fit.sessionRoutine!)) : t.levelUpSee,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14, weight: FontWeight.w700, color: gc.sage)),
            ),
          ),
          const SizedBox(height: 2),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            link(t.levelUpLater, fit.levelUpLater),
            Text('·', style: AppTheme.f(13, color: gc.textTertiary)),
            link(t.levelUpStay, () {
              final undo = fit.levelUpStay();
              if (undo == null) return;
              showNotchToast(context, t.levelUpStayed,
                  icon: PhosphorIconsRegular.bellSlash,
                  accent: gc.accent,
                  action: t.undo,
                  onTap: undo,
                  duration: const Duration(milliseconds: 3600));
            }),
          ]),
        ],
      ),
    );
  }

}

void showAddToSessionSheet(BuildContext context) {
  final gc = context.gc;
  final search = TextEditingController();
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: gc.bgRaised,
    shape: sheetShape(gc),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(sheetCtx).viewInsets.bottom),
      child: StatefulBuilder(
        builder: (sheetCtx, setSheet) {
          final q = search.text.trim();
          final list = q.isEmpty ? fit.sessionSuggestions() : fit.trainSearchResults(q);
          final done = q.isEmpty ? fit.doneForSession().length : 0;
          Widget head(String text) =>
              Text(text.toUpperCase(), style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5));
          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(sheetCtx).size.height * 0.82),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(t.addExercise,
                            style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, letterSpacing: 0.4)),
                        const SizedBox(height: 14),
                        SearchField(
                          controller: search,
                          hint: t.searchExercises,
                          color: gc.bgRaised2,
                          onChanged: (_) => setSheet(() {}),
                        ),
                        const SizedBox(height: 12),
                        head(q.isNotEmpty ? t.results : (done > 0 ? t.usualBefore : t.suggested)),
                      ],
                    ),
                  ),
                  Flexible(
                    child: ScrollFade(child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 8),
                      shrinkWrap: true,
                      children: [
                        if (q.isEmpty) PartHint(adding: true, onTaken: () => Navigator.pop(sheetCtx)),
                        if (list.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            child: Text(t.noMatches, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                          ),
                        for (final (i, ex) in list.indexed) ...[
                          if (done > 0 && i == done)
                            Padding(padding: const EdgeInsets.only(top: 10, bottom: 10), child: head(t.suggested)),
                          _addRow(sheetCtx, gc, ex),
                        ],
                      ],
                    )),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
                    child: GhostButton(
                      label: t.newExercise,
                      icon: PhosphorIconsRegular.plus,
                      onTap: () {
                        Navigator.pop(sheetCtx);
                        showCreateExerciseSheet(context, initialName: q, onCreated: fit.addExerciseToSession);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

void showSwapExerciseSheet(BuildContext context, int exIdx) {
  final gc = context.gc;
  final from = fit.session?.exercises[exIdx];
  if (from == null) return;
  final search = TextEditingController();
  final started = from.sets.any((st) => st.done);
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: gc.bgRaised,
    shape: sheetShape(gc),
    builder: (sheetCtx) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(sheetCtx).viewInsets.bottom),
      child: StatefulBuilder(
        builder: (sheetCtx, setSheet) {
          final q = search.text.trim();
          final alts = q.isEmpty ? fit.sessionAltsFor(exIdx) : const <Exercise>[];
          final skip = {for (final a in alts) a.id};
          final list = q.isEmpty
              ? fit.swapOptions(from.id).where((e) => !skip.contains(e.id)).toList()
              : fit.trainSearchResults(q).where((e) => !fit.inSession(e.id)).toList();
          Widget label(String text) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(text.toUpperCase(),
                    style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
              );
          void pick(Exercise ex) {
            Navigator.pop(sheetCtx);
            fit.swapSessionExercise(exIdx, ex.id);
          }

          return SafeArea(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: MediaQuery.of(sheetCtx).size.height * 0.82),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(titleCase(t.swapExercise),
                            style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
                        const SizedBox(height: 4),
                        Text(started ? t.swapKeepsDone : t.swapHint(t.catalogName(from.id, from.name)),
                            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                        const SizedBox(height: 14),
                        SearchField(
                          controller: search,
                          hint: t.searchExercises,
                          color: gc.bgRaised2,
                          onChanged: (_) => setSheet(() {}),
                        ),
                      ],
                    ),
                  ),
                  Flexible(
                    child: ScrollFade(child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
                      shrinkWrap: true,
                      children: [
                        if (alts.isNotEmpty) ...[
                          label(t.altsTitle),
                          for (final ex in alts) _swapRow(sheetCtx, gc, ex, () => pick(ex)),
                          const SizedBox(height: 12),
                        ],
                        label(q.isEmpty ? t.swapSameMuscle(muscleLabel(from.primary)) : t.results),
                        if (list.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            child: Text(t.noMatches,
                                style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                          ),
                        for (final ex in list) _swapRow(sheetCtx, gc, ex, () => pick(ex)),
                      ],
                    )),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
}

Widget _swapRow(BuildContext sheetCtx, GymColors gc, Exercise ex, VoidCallback onTap) {
  final away = !fit.fitsHere(ex);
  final detail = [
    away ? t.notWithYou(t.equipment(fit.gearMissing(ex)).toLowerCase()) : t.equipment(ex.equipment),
    if (fit.lastSetsFor(ex.id).isNotEmpty) t.swapDoneBefore,
  ].join(' · ');
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Pressable(
      scale: 0.98,
      onTap: onTap,
      onLongPress: () => showExercisePreview(sheetCtx, ex),
      child: Opacity(
        opacity: away ? 0.55 : 1,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Semantics(
              button: true,
              label: t.a11yHowTo(exerciseName(ex)),
              excludeSemantics: true,
              onTap: () => showExercisePreview(sheetCtx, ex),
              child: GestureDetector(
                onTap: () => showExercisePreview(sheetCtx, ex),
                child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 10)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exerciseName(ex),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(detail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(11, weight: FontWeight.w500, color: gc.textSecondary)),
                ],
              ),
            ),
            if (fit.favorites[ex.id] == true) ...[
              Icon(PhosphorIconsFill.star, size: 13, color: gc.accent),
              const SizedBox(width: 8),
            ],
            Icon(PhosphorIconsRegular.arrowsLeftRight, size: 15, color: gc.textSecondary),
          ]),
        ),
      ),
    ),
  );
}

Widget _addRow(BuildContext sheetCtx, GymColors gc, Exercise ex) {
  final already = fit.inSession(ex.id);
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: already
          ? null
          : () {
              fit.addExerciseToSession(ex.id);
              Navigator.pop(sheetCtx);
            },
      onLongPress: () => showExercisePreview(sheetCtx, ex),
      child: Opacity(
        opacity: already ? 0.45 : 1,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: gc.bgRaised2,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(children: [
            Semantics(
              button: true,
              label: t.a11yHowTo(exerciseName(ex)),
              excludeSemantics: true,
              onTap: () => showExercisePreview(sheetCtx, ex),
              child: GestureDetector(
                onTap: () => showExercisePreview(sheetCtx, ex),
                child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 10)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exerciseName(ex),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(muscleLabel(ex.primary), style: AppTheme.f(11, weight: FontWeight.w500, color: gc.textSecondary)),
                ],
              ),
            ),
            Icon(already ? PhosphorIconsRegular.check : PhosphorIconsRegular.plus,
                size: 16, color: gc.textSecondary),
          ]),
        ),
      ),
    ),
  );
}

Future<void> askFinishWorkout(BuildContext context) async {
  final s = fit.session;
  if (s == null || s.complete) return;
  final open = fit.openSets;
  final some = fit.anySetDone;
  if (some && open == 0) return fit.finishSession();
  final gc = context.gc;
  final names = [for (final e in fit.untouchedExercises) t.catalogName(e.id, e.name)];
  final answer = await showAppSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) {
      void pick(String v) => Navigator.of(sheet).pop(v);
      return AppSheet(children: [
        SheetTitle(open == 0 ? t.nothingSavedTitle : (some ? t.finishAskOpen : t.finishAskTitle),
            subtitle: some ? t.finishAskSome(open) : t.finishAskNone),
        const SizedBox(height: 18),
        if (some) ...[
          PrimaryButton(label: t.finishAskTicked, onTap: () => pick('ticked')),
          const SizedBox(height: 10),
        ] else if (open > 0) ...[
          PrimaryButton(label: t.finishAllSets(open), onTap: () => pick('all')),
          const SizedBox(height: 10),
        ],
        GhostButton(label: t.keepTraining, icon: PhosphorIconsRegular.arrowCounterClockwise, onTap: () => pick('back')),
        if (some) ...[
          const SizedBox(height: 6),
          Center(child: LinkButton(t.finishOtherSets(open), color: gc.textSecondary, onTap: () => pick('all'))),
          if (names.isNotEmpty)
            Text(t.finishUntouched(names.join(', ')),
                textAlign: TextAlign.center,
                style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        ],
        if (!some) Center(child: LinkButton(t.finishAskLeave, color: gc.danger, onTap: () => pick('leave'))),
      ]);
    },
  );
  if (!identical(s, fit.session) || s.complete) return;
  switch (answer) {
    case 'all':
      fit.doneAllSets();
      fit.finishSession();
    case 'ticked':
      fit.finishSession();
    case 'leave':
      fit.discardSession();
  }
}

class _CardScroll extends StatefulWidget {
  const _CardScroll({
    super.key,
    required this.index,
    required this.fresh,
    required this.past,
    required this.up,
    required this.builder,
  });

  final int index;
  final bool fresh;
  final ValueNotifier<bool> past;
  final Listenable up;
  final Widget Function(BuildContext context, bool warm, double room, ScrollController scroll, GlobalKey clock) builder;

  @override
  State<_CardScroll> createState() => _CardScrollState();
}

class _CardScrollState extends State<_CardScroll> {
  final _scroll = ScrollController();
  final _clock = GlobalKey();
  double _room = 0;
  Widget? _page;
  Size? _screen;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_moved);
    widget.up.addListener(_top);
    WidgetsBinding.instance.addPostFrameCallback((_) => _moved());
  }

  void _moved() {
    if (!mounted) return;
    final clock = _clock.currentContext?.findRenderObject();
    final here = context.findRenderObject();
    if (clock is! RenderBox || here is! RenderBox || !clock.attached || !clock.hasSize || !here.hasSize) {
      widget.past.value = false;
      return;
    }
    widget.past.value = clock.localToGlobal(Offset(0, clock.size.height * 0.6), ancestor: here).dy < 0;
  }

  void _top() {
    if (!mounted || !_scroll.hasClients || _scroll.offset <= 0) return;
    MediaQuery.disableAnimationsOf(context)
        ? _scroll.jumpTo(0)
        : _scroll.animateTo(0, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final screen = MediaQuery.sizeOf(context);
    if (screen != _screen) _room = 0;
    _screen = screen;
  }

  @override
  void didUpdateWidget(_CardScroll old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _top());
  }

  @override
  void dispose() {
    widget.up.removeListener(_top);
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        _room = math.max(_room, box.maxHeight);
        if (fit.sessionOpen) _page = widget.builder(context, widget.fresh, _room, _scroll, _clock);
        return _page ?? const SizedBox.shrink();
      });
}

class _ExerciseStage extends StatefulWidget {
  const _ExerciseStage({required this.index, required this.child, this.haptic = false, this.autoMoves});

  final int index;
  final Widget child;
  final bool haptic;
  final int? autoMoves;

  @override
  State<_ExerciseStage> createState() => _ExerciseStageState();
}

class _ExerciseStageState extends State<_ExerciseStage> {
  double _dir = 1;

  @override
  void didUpdateWidget(_ExerciseStage old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    _dir = widget.index > old.index ? 1 : -1;
    if (!widget.haptic) return;
    HapticFeedback.selectionClick();
    if (widget.autoMoves != old.autoMoves) WidgetsBinding.instance.addPostFrameCallback((_) => _announce());
  }

  void _announce() {
    final ex = fit.currentExercise;
    if (ex == null || !mounted) return;
    final gc = context.gc;
    final kind = fit.inJumpSet ? t.jumpSet : t.superset;
    final where = fit.inSuperset ? '$kind · ${fit.sessionProgressLabel}' : fit.sessionProgressLabel;
    HapticFeedback.mediumImpact();
    showNotchToast(context, t.catalogName(ex.id, ex.name),
        subtitle: where,
        icon: fit.inSuperset ? PhosphorIconsBold.link : PhosphorIconsBold.arrowRight,
        accent: fit.inSuperset ? gc.brass : gc.ember,
        duration: const Duration(milliseconds: 1900));
  }

  @override
  Widget build(BuildContext context) {
    final current = widget.index;
    final dir = _dir;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 520),
      switchInCurve: const Interval(0.3, 1, curve: Curves.easeOutCubic),
      switchOutCurve: const Interval(0.55, 1, curve: Curves.easeInCubic),
      transitionBuilder: (child, animation) {
        final incoming = (child.key as ValueKey?)?.value == current;
        final from = Offset(incoming ? 0.5 * dir : -0.5 * dir, 0);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(begin: from, end: Offset.zero).animate(animation),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.94, end: 1).animate(animation),
              child: child,
            ),
          ),
        );
      },
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: Alignment.topCenter,
        children: [
          ...previousChildren,
          ?currentChild,
        ],
      ),
      child: KeyedSubtree(key: ValueKey(current), child: widget.child),
    );
  }
}

void showSessionOverview(BuildContext context) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AnimatedBuilder(
      animation: fit,
      builder: (sheet, _) {
        final s = fit.session;
        if (s == null || s.complete) return const SizedBox.shrink();
        return Container(
          padding: sheetPad(sheet),
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.86),
          decoration: sheetDecoration(gc),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 18),
              Text(titleCase(t.workoutOverview),
                  style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
              const SizedBox(height: 4),
              ValueListenableBuilder<int>(
                valueListenable: fit.clock,
                builder: (_, _, _) => Text('${t.exerciseCount(s.exercises.length)} · ${fit.elapsedLabel}',
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ),
              const SizedBox(height: 16),
              if (fit.sessionVolumeKg > 0 || fit.fairRaceDelta != null || fit.showMiniBody) ...[
                _sofar(context, gc),
                const SizedBox(height: 14),
              ],
              Flexible(child: _OverviewList(sheet: sheet, session: s)),
              const SizedBox(height: 10),
              OptionGroup([
                OptionItem(t.lightSession,
                    icon: PhosphorIconsRegular.feather,
                    detail: t.lightSessionHint,
                    trailing: TinySwitch(on: s.deload),
                    onTap: fit.toggleLightSession),
              ]),
              const SizedBox(height: 10),
              Text(t.dragToReorder,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(11, weight: FontWeight.w500, color: gc.textTertiary)),
            ],
          ),
        );
      },
    ),
  );
}

Widget _sofar(BuildContext context, GymColors gc) => Row(children: [
      Expanded(
        child: Wrap(spacing: 10, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
          if (fit.sessionVolumeKg > 0)
            Text(t.liftedSoFar(fit.liftedLabel(fit.sessionVolumeKg)),
                style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
          if (fit.fairRaceDelta case final delta?)
            SizedBox(height: 44, child: Center(widthFactor: 1, child: RaceChip(delta: delta, onTap: () => showRaceSheet(context)))),
        ]),
      ),
      if (fit.showMiniBody)
        Semantics(
          button: true,
          label: t.sessionMuscles,
          excludeSemantics: true,
          onTap: () => showSessionMusclesSheet(context),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => showSessionMusclesSheet(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              child: MiniBody(sets: fit.sessionMuscleSets.planned, done: fit.sessionMuscleSets.done, height: 48),
            ),
          ),
        ),
    ]);

class _OverviewList extends StatefulWidget {
  const _OverviewList({required this.sheet, required this.session});

  final BuildContext sheet;
  final WorkoutSession session;

  @override
  State<_OverviewList> createState() => _OverviewListState();
}

class _OverviewListState extends State<_OverviewList> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.session;
    final gc = context.gc;
    return ScrollFade(
      controller: _scroll,
      fade: 48,
      child: ReorderableListView.builder(
        scrollController: _scroll,
        shrinkWrap: true,
        buildDefaultDragHandles: false,
        itemCount: s.exercises.length,
        onReorder: fit.reorderSessionExercise,
        onReorderStart: reorderPicked,
        onReorderEnd: reorderDropped,
        proxyDecorator: liftedRow(16),
        itemBuilder: (context, i) => _overviewRow(widget.sheet, gc, s, i),
      ),
    );
  }
}

Widget _overviewRow(BuildContext sheet, GymColors gc, WorkoutSession s, int i) {
  final e = s.exercises[i];
  final def = fit.exerciseById(e.id);
  final done = e.sets.where((st) => st.done).length;
  final all = e.sets.isNotEmpty && done == e.sets.length;
  final current = i == s.currentIndex;
  final linked = e.linkedNext || (i > 0 && s.exercises[i - 1].linkedNext);
  return Container(
    key: ObjectKey(e),
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(
      color: current ? gc.bgRaised2 : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
          color: current ? gc.ember.withValues(alpha: 0.6) : gc.border.withValues(alpha: 0.6)),
    ),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        fit.goToExercise(i);
        Navigator.of(sheet).pop();
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
        child: Row(children: [
          Container(
            width: 26,
            height: 26,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: all ? gc.sage : (current ? gc.ember : gc.bgRaised2),
              shape: BoxShape.circle,
            ),
            child: all
                ? SvgPathIcon(Ic.checkBold, size: 12, color: Colors.white)
                : Text('${i + 1}',
                    style: AppTheme.f(11.5,
                        weight: FontWeight.w700, color: current ? gc.onEmber : gc.textSecondary)),
          ),
          const SizedBox(width: 10),
          if (def != null) ...[
            SizedBox(width: 40, child: ExerciseMedia(ex: def, height: 40, radius: 10, bordered: false)),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.catalogName(e.id, e.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 2),
                Row(children: [
                  Text(t.setsDoneOf(done, e.sets.length),
                      style: AppTheme.f(11.5,
                          weight: FontWeight.w500, color: all ? gc.sage : gc.textSecondary)),
                  if (fit.blockOf(e) case (n: final n, of: final of) when of > 1) ...[
                    Text(' · ', style: AppTheme.f(11.5, color: gc.textTertiary)),
                    Semantics(
                      label: t.routineRepeatTag(n, of),
                      excludeSemantics: true,
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        Icon(PhosphorIconsRegular.copySimple, size: 11, color: gc.accent),
                        const SizedBox(width: 3),
                        Text('$n/$of', style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.accent)),
                      ]),
                    ),
                  ],
                  if (current) ...[
                    Text(' · ', style: AppTheme.f(11.5, color: gc.textTertiary)),
                    Text(t.nowLabel,
                        style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.ember)),
                  ],
                  if (linked) ...[
                    const SizedBox(width: 6),
                    Icon(PhosphorIconsRegular.link, size: 12, color: gc.brass),
                  ],
                ]),
                if (i < s.exercises.length - 1)
                  Semantics(
                    button: true,
                    toggled: e.linkedNext,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        fit.toggleSessionLink(i);
                        if (e.linkedNext) HapticFeedback.selectionClick();
                      },
                      child: SizedBox(
                        height: 44,
                        child: Row(children: [
                          Icon(e.linkedNext ? PhosphorIconsRegular.linkBreak : PhosphorIconsRegular.link,
                              size: 14, color: e.linkedNext ? gc.brass : gc.textTertiary),
                          const SizedBox(width: 6),
                          Flexible(
                            child: FitText(e.linkedNext ? t.supersetUnlink : t.supersetLink,
                                style: AppTheme.f(12,
                                    weight: FontWeight.w700, color: e.linkedNext ? gc.brass : gc.textSecondary)),
                          ),
                        ]),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          ReorderableDragStartListener(
            index: i,
            child: SizedBox(
              width: 40,
              height: 44,
              child: Icon(PhosphorIconsRegular.dotsSixVertical, size: 18, color: gc.textTertiary),
            ),
          ),
        ]),
      ),
    ),
  );
}

void _showLockHint(BuildContext context) {
  HapticFeedback.heavyImpact();
  showNotchToast(
    context,
    t.screenLocked,
    subtitle: t.lockedHint,
    icon: PhosphorIconsFill.fingerprint,
    accent: context.gc.accent,
  );
}

class _LockGuard extends StatefulWidget {
  const _LockGuard({required this.locked, required this.child});

  final bool locked;
  final Widget child;

  @override
  State<_LockGuard> createState() => _LockGuardState();
}

class _LockGuardState extends State<_LockGuard> {
  DateTime? _last;
  int _taps = 0;

  void _tap() {
    final now = DateTime.now();
    if (_last == null || now.difference(_last!) > const Duration(milliseconds: 1500)) _taps = 0;
    _last = now;
    if (++_taps >= 2) {
      _taps = 0;
      _showLockHint(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: widget.locked ? HitTestBehavior.opaque : HitTestBehavior.deferToChild,
      onTap: widget.locked ? _tap : null,
      child: IgnorePointer(
        ignoring: widget.locked,
        child: AnimatedOpacity(
          opacity: widget.locked ? 0.35 : 1,
          duration: const Duration(milliseconds: 220),
          child: widget.child,
        ),
      ),
    );
  }
}

class _HoldToUnlock extends StatefulWidget {
  const _HoldToUnlock({required this.onUnlock});

  final VoidCallback onUnlock;

  @override
  State<_HoldToUnlock> createState() => _HoldToUnlockState();
}

class _HoldToUnlockState extends State<_HoldToUnlock> with SingleTickerProviderStateMixin {
  late final AnimationController _hold = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
    reverseDuration: const Duration(milliseconds: 220),
  )..addStatusListener((s) {
      if (s == AnimationStatus.completed) {
        HapticFeedback.mediumImpact();
        widget.onUnlock();
      }
    });
  DateTime? _last;
  int _taps = 0;

  void _down() {
    HapticFeedback.selectionClick();
    _hold.forward();
  }

  void _up() {
    if (_hold.isCompleted) return;
    _hold.reverse();
    final now = DateTime.now();
    if (_last == null || now.difference(_last!) > const Duration(milliseconds: 1500)) _taps = 0;
    _last = now;
    if (++_taps >= 2) {
      _taps = 0;
      _showLockHint(context);
    }
  }

  @override
  void dispose() {
    _hold.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: t.unlockWorkout,
      hint: t.holdToUnlock,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _down(),
        onTapUp: (_) => _up(),
        onTapCancel: _up,
        child: AnimatedBuilder(
          animation: _hold,
          builder: (context, _) {
            final v = _hold.value;
            return Transform.scale(
              scale: 1 - 0.04 * v,
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding: const EdgeInsets.fromLTRB(10, 6, 16, 6),
                decoration: BoxDecoration(
                  color: kTartanDeep,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  SizedBox(
                    width: 26,
                    height: 26,
                    child: Stack(alignment: Alignment.center, children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: v,
                          strokeWidth: 2.4,
                          strokeCap: StrokeCap.round,
                          color: kBib,
                          backgroundColor: kBib.withValues(alpha: 0.2),
                        ),
                      ),
                      Icon(PhosphorIconsFill.fingerprint, size: 15, color: kBib),
                    ]),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      t.holdToUnlock,
                      style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.2),
                    ),
                  ),
                ]),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Celebrate extends StatefulWidget {
  const _Celebrate({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  State<_Celebrate> createState() => _CelebrateState();
}

class _CelebrateState extends State<_Celebrate> {
  static Object? _shownFor;

  @override
  void initState() {
    super.initState();
    final s = fit.session;
    if (!widget.active || s == null || identical(_shownFor, s)) return;
    _shownFor = s;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final gc = context.gc;
      celebrate(context, colors: [gc.accent, gc.brass, gc.sage, gc.text]);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

Object? _extrasFor;

class _TuneCard extends StatelessWidget {
  const _TuneCard(this.targets);

  final List<({String muscle, String exId})> targets;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final routine = fit.sessionRoutine;
    if (routine == null) return const SizedBox.shrink();
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.tuneTitle,
            style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 4),
        Text(t.tuneHint,
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 6),
        for (final m in targets) _row(gc, routine, m),
      ]),
    );
  }

  Widget _row(GymColors gc, Routine routine, ({String muscle, String exId}) m) {
    final vote = fit.muscleVote(m.muscle);
    final ex = fit.exerciseById(slotExercise(m.exId));
    final sets = fit.routineSets(routine, m.exId);
    void pick(int v) => fit.voteMuscle(m.muscle, vote == v ? null : v);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(muscleLabel(m.muscle),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topLeft,
          child: vote == null || ex == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(vote == 0 ? t.tuneSame : t.tuneNext(t.setCount(sets), exerciseName(ex)),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(11.5,
                          weight: FontWeight.w600, color: vote == 0 ? gc.textSecondary : gc.sage, height: 1.3)),
                ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: SegToggle([
              SegOption(t.tuneLess, vote == 1, () => pick(1)),
              SegOption(t.tuneRight, vote == 0, () => pick(0)),
              SegOption(t.tuneMore, vote == -1, () => pick(-1)),
            ], hPad: 16),
          ),
        ),
      ]),
    );
  }
}

class _ExtrasCard extends StatefulWidget {
  const _ExtrasCard();

  @override
  State<_ExtrasCard> createState() => _ExtrasCardState();
}

class _ExtrasCardState extends State<_ExtrasCard> {
  late final List<SessionExercise> _extras = fit.sessionExtras;
  final Set<String> _added = {};

  @override
  void initState() {
    super.initState();
    _extrasFor = fit.session;
  }

  String _summary(SessionExercise e) {
    final working = e.sets.where((st) => st.done && st.counts).toList();
    final done = working.isEmpty ? e.sets.where((st) => st.done).toList() : working;
    return fit.setsSummary([for (final st in done) st.logged]);
  }

  String _name(SessionExercise e) {
    final ex = fit.exerciseById(e.id);
    return ex == null ? e.name : exerciseName(ex);
  }

  void _add(SessionExercise e) {
    if (!fit.addExtraToRoutine(e.id)) return;
    HapticFeedback.mediumImpact();
    setState(() => _added.add(e.id));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final routine = fit.sessionRoutine;
    if (_extras.isEmpty || routine == null) return const SizedBox.shrink();
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.newInWorkout,
            style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 4),
        Text(t.newInWorkoutHint(fit.routineTitle(routine)),
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 8),
        for (final e in _extras)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(children: [
              if (fit.exerciseById(e.id) case final ex?)
                SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 12)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(_name(e),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(_summary(e),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                ]),
              ),
              const SizedBox(width: 10),
              Pressable(
                scale: 0.94,
                onTap: _added.contains(e.id) ? null : () => _add(e),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: _added.contains(e.id) ? gc.sageSoft : gc.bgRaised2,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: _added.contains(e.id)
                        ? Row(key: const ValueKey('done'), mainAxisSize: MainAxisSize.min, children: [
                            Icon(PhosphorIconsBold.check, size: 13, color: gc.sage),
                            const SizedBox(width: 5),
                            Text(t.addedToRoutine, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.sage)),
                          ])
                        : Row(key: const ValueKey('add'), mainAxisSize: MainAxisSize.min, children: [
                            Icon(PhosphorIconsBold.plus, size: 13, color: gc.text),
                            const SizedBox(width: 5),
                            Text(t.addShort, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.text)),
                          ]),
                  ),
                ),
              ),
            ]),
          ),
      ]),
    );
  }
}

void showSessionMusclesSheet(BuildContext context) {
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AnimatedBuilder(
      animation: fit,
      builder: (sheet, _) {
        final gc = sheet.gc;
        final m = fit.sessionMuscleSets;
        final ids = m.planned.keys.toList()..sort((a, b) => m.planned[b]!.compareTo(m.planned[a]!));
        String n(double v) => v == v.roundToDouble() ? '${v.round()}' : fmt((v * 10).round() / 10);
        return Container(
          padding: sheetPad(sheet),
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.86),
          decoration: sheetDecoration(gc),
          child: SheetScroll(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(),
                const SizedBox(height: 18),
                Text(t.sessionMuscles, style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 4),
                Text(t.sessionMusclesHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                const SizedBox(height: 18),
                LayoutBuilder(
                  builder: (context, box) => Center(
                    child: MiniBody(sets: m.planned, done: m.done, height: box.maxWidth * kBodyAspect),
                  ),
                ),
                const SizedBox(height: 18),
                for (final id in ids)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    child: Row(children: [
                      SizedBox(
                        width: 110,
                        child: Text(t.muscle(id),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text)),
                      ),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(end: ((m.done[id] ?? 0) / m.planned[id]!).clamp(0.0, 1.0)),
                            duration: const Duration(milliseconds: 420),
                            curve: Curves.easeOutCubic,
                            builder: (_, v, _) => LinearProgressIndicator(
                              value: v,
                              minHeight: 8,
                              backgroundColor: gc.bgRaised2,
                              color: bodyRamp(gc, id)[heatLevels - 1],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 52,
                        child: Text('${n(m.done[id] ?? 0)}/${n(m.planned[id]!)}',
                            textAlign: TextAlign.right,
                            style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)
                                .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                      ),
                    ]),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
