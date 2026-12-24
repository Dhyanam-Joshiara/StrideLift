import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../widgets/beat_line.dart';
import '../widgets/goal_cards.dart';
import '../widgets/race_sheet.dart';
import '../widgets/body_map.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/next_set_advice.dart' show AdviceKind;
import '../models/split.dart';
import '../models/exercise.dart';
import '../models/live_session.dart';
import '../models/workout.dart';
import '../services/librepods_hrm.dart';
import '../services/heart_rate.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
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
import '../widgets/set_kind.dart';
import '../widgets/share_cards.dart';
import '../widgets/stopwatch_card.dart';
import '../widgets/rolling_text.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/svg_icon.dart';
import '../widgets/timer_panel.dart' show clockLabel;
import '../widgets/track_lanes.dart';
import '../widgets/mobility_sheet.dart';
import '../widgets/part_hints.dart';
import '../widgets/ui_kit.dart';
import '../widgets/weight_hint.dart';
import '../widgets/workout_notes.dart';
import 'exercises_screen.dart';
import 'tool_detail_screen.dart';
import 'session_photos.dart';
import 'share_sheet.dart';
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
    if (!fit.isSessionComplete && fit.session != null) return _liveScreen(context, gc);
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        key: const ValueKey('session-done'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: fit.nothingSaved ? _nothingSaved(gc) : _complete(context, gc),
      ),
    );
  }

  Widget _liveScreen(BuildContext context, GymColors gc) {
    final s = fit.session!;
    final locked = fit.sessionLocked && !s.manual;
    return SafeArea(
      bottom: false,
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 6),
          child: s.manual ? _manualBar(context, gc, s) : _liveBar(context, gc, locked),
        ),
        Expanded(
          child: NotificationListener<ScrollNotification>(
            onNotification: (_) => true,
            child: fit.listLayout
                ? _CardScroll(
                    key: const ValueKey('list'),
                    index: 0,
                    fresh: _fresh(s),
                    builder: (context, warm, room) => _listActive(context, gc, s, warm, room),
                  )
                : _CardScroll(
                    key: const ValueKey('cards'),
                    index: s.currentIndex,
                    fresh: _fresh(s),
                    builder: (context, warm, room) => _active(context, gc, warm, room),
                  ),
          ),
        ),
        _dock(context, gc, s),
        _actionBar(context, gc, s, locked),
      ]),
    );
  }

  Widget _dock(BuildContext context, GymColors gc, WorkoutSession s) {
    Widget seat(Widget child) => Padding(padding: const EdgeInsets.fromLTRB(12, 4, 12, 8), child: child);
    final dock = AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, a) => SlideTransition(
          position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(a),
          child: FadeTransition(opacity: a, child: child),
        ),
        child: fit.holding && fit.holdEx >= 0
            ? KeyedSubtree(key: const ValueKey('hold'), child: seat(_ticking(() => _holdDock(gc))))
            : s.restRemaining != null
                ? KeyedSubtree(key: const ValueKey('rest'), child: seat(_restDock(context, gc, s)))
                : const SizedBox(key: ValueKey('none'), width: double.infinity),
      );
    if (MediaQuery.disableAnimationsOf(context)) return dock;
    return AnimatedSize(
        duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic, alignment: Alignment.topCenter, child: dock);
  }

  Widget _actionBar(BuildContext context, GymColors gc, WorkoutSession s, bool locked) {
    final list = fit.listLayout;
    final here = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    final at = !list || s.exercises.isEmpty || s.exercises[here].hasUndone ? here : fit.pendingAfter(here) ?? here;
    final ex = s.exercises.elementAtOrNull(at);
    final next = !list || !(ex?.hasUndone ?? false) ? null : (s.manual ? t.catalogName(ex!.id, ex.name) : fit.nextSetText);
    final open = s.manual ? fit.openExercises.length : 0;
    final main = _mainAction(context, gc, s, ex, at, locked);
    return Container(
      decoration: BoxDecoration(color: gc.bg, border: Border(top: BorderSide(color: gc.border))),
      padding: EdgeInsets.fromLTRB(16, 10, 16, open > 1 ? 2 : 12),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (next != null) ...[
          Text(next,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 8),
        ],
        if (list)
          main
        else
          Row(children: [
            _circleBtn(gc, Ic.chevronLeft, t.prevExercise, fit.prevExercise, enabled: !locked && here > 0),
            const SizedBox(width: 10),
            Expanded(child: main),
            const SizedBox(width: 10),
            _circleBtn(gc, Ic.chevronRightBold, t.nextExercise, fit.nextExercise,
                enabled: !locked && here < s.exercises.length - 1),
          ]),
        if (open > 1) Center(child: LinkButton(t.tickAllExercises(open), onTap: () => _tickAll(context, gc))),
      ]),
    );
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

  static SplitDay _work(WorkoutSession s) => SplitDay(
        muscles: {for (final e in s.exercises) if (fit.countsForMuscles(e.id)) e.primary}.toList(),
        sports: {for (final e in s.exercises) if (!fit.countsForMuscles(e.id)) e.id}.toList(),
      );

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

  List<Widget> _topCells(BuildContext context, WorkoutSession s, bool warm) {
    final work = _work(s);
    final asks = fit.asksEnergyAt(_hintSpot(s));
    final brought = !fit.idleAsking && fit.leftoverAsk.isEmpty && fit.broughtPart != null;
    final warms = warm && movesFor(work, warm: true).isNotEmpty;
    if (warms && !asks && !brought) return [Expanded(child: MobilityRow(work, warm: true))];
    final cells = [
      if (warms)
        SlimRow(cell: true, icon: mobilityIcon(true), text: t.slimWarm, onTap: () => showMobilitySheet(context, work, warm: true)),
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

  List<Widget> _asks(BuildContext context, GymColors gc) {
    if (fit.idleAsking) {
      return [
        _askCard(gc, PhosphorIconsRegular.clockCountdown, t.idleTitle, t.idleBody(fit.idleMinutes),
            (t.idleKeep, () => fit.answerIdle(false)), (t.idleFinish, () => fit.answerIdle(true))),
        const SizedBox(height: 14),
      ];
    }
    final left = fit.leftoverAsk;
    if (left.isEmpty) return const [];
    return [
      SlimRow(
          icon: PhosphorIconsRegular.listChecks,
          text: t.leftSlim([for (final e in left) t.catalogName(e.id, e.name)].join(', ')),
          onTap: () => _leftSheet(context, left)),
      const SizedBox(height: 10),
    ];
  }

  Widget _askCard(GymColors gc, IconData icon, String title, String body, (String, VoidCallback) yes,
          (String, VoidCallback) no) =>
      SoftCard(
        radius: 14,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, size: 18, color: gc.accent)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 3),
                Text(body,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
          ]),
          const SizedBox(height: 12),
          PrimaryButton(label: yes.$1, height: 46, onTap: yes.$2),
          Center(child: LinkButton(no.$1, onTap: no.$2)),
        ]),
      );

  static String recordText(RecordWord word, int reps) => switch (word) {
        RecordWord.heaviest => t.recHeaviest,
        RecordWord.leastHelp => t.recLeastHelp,
        RecordWord.repsAtWeight => t.recRepsAtWeight,
        RecordWord.bestMax => t.recBestMax,
        RecordWord.biggestSet => t.recBiggestSet,
        RecordWord.weightForReps => t.recWeightForReps(reps),
        RecordWord.mostReps => t.recMostReps,
        RecordWord.longest => t.recLongest,
        RecordWord.farthest => t.recFarthest,
      };

  Widget _deloadNote(GymColors gc, {bool tight = false}) {
    final auto = fit.session?.lightened ?? false;
    final eased = fit.session?.eased ?? false;
    return Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Icon(PhosphorIconsRegular.feather, size: 17, color: gc.sage),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(auto && !eased ? t.deloadNow : t.lightSession,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13.5, weight: FontWeight.w800, color: gc.text)),
              if (!tight) ...[
                const SizedBox(height: 2),
                Text(eased ? t.rdEased : auto ? t.deloadNowHint : t.lightSessionNote,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ],
            ]),
          ),
          if (fit.canSkipDeload || !auto)
            LinkButton(auto ? t.deloadSkip : t.lightSessionOff, onTap: fit.toggleLightSession, size: 12.5),
        ]),
      );
  }

  bool _coaches(SessionExercise ex) =>
      fit.barWeightNote(ex.id) != null || fit.session?.manual != true && fit.trained != 'regular' && fit.neverDone(ex.id);

  Widget _firstTimeLine(GymColors gc, SessionExercise ex) {
    final weight = fit.barWeightNote(ex.id);
    final text = [
      if (fit.session?.manual != true) t.firstTimeLight,
      if (weight != null)
        t.barAlready(weight)
      else if (!fit.newToTheBar && fit.exerciseById(ex.id)?.equipment == 'Barbell')
        t.firstTimeBar,
    ].join(' ');
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.only(top: 1),
        child: Icon(PhosphorIconsRegular.feather, size: 15, color: gc.accent),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(text,
            style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ),
    ]);
  }

  Widget _active(BuildContext context, GymColors gc, bool warm, double room) {
    final s = fit.session!;
    final ex = fit.currentExercise;
    final exIdx = s.currentIndex;
    final def = fit.exerciseById(ex?.id ?? '') ?? fit.allExercises.first;
    final repsOnly = ex != null && fit.isRepsOnly(ex.id);
    final locked = fit.sessionLocked && !s.manual;
    final loops = fit.demoLoop == 'short' ? 6 : null;
    final mode = ex == null ? '' : fit.modeOf(ex.id);
    final second = _secondAction(gc, ex, exIdx, mode, repsOnly);
    final tight = room < 540;
    final scale = MediaQuery.textScalerOf(context).scale(10) / 10;
    final cells = locked ? const <Widget>[] : _topCells(context, s, warm);
    final coach = ex != null && _coaches(ex);
    final rows = math.min(3, ex?.sets.length ?? 0) * (tight ? 52.0 : 60.0);
    final hint = ex != null && !locked && _hints(exIdx);
    final notes = ex == null ? 0 : fit.lastSetNotes(ex.id, fit.nthInSession(ex)).length + (WorkoutNoteStrip.offers(ex.id, slot: ex.routineSlot) ? 1 : 0);
    final extra = (cells.isNotEmpty && !tight ? 54 : 0) + (fit.leftoverAsk.isEmpty ? 0 : 58) + (s.deload ? 76 : 0);
    final fixed = room - 236 - 72 * scale - rows - extra - (coach ? 52 * scale : 0);
    final pain = ex != null && fit.hintFor(exIdx)?.kind == AdviceKind.pain;
    final slim = tight || fixed - notes * 56 * scale < (pain ? 80 : 118) * scale;
    final part = !locked && ex != null && !WeightHintCard.shows(exIdx) && fit.partOffer != null;
    final partSlim = tight || fixed - (hint ? 52 * scale : 0) < 150 * scale;
    final free = fixed - (hint ? 150 * scale : 0) - (part ? (partSlim ? 60 : 170) * scale : 0);
    final demo = ex == null
        ? 'off'
        : fit.demoSize == 'large' && free < 100
            ? 'small'
            : fit.demoSize;
    final line = coach ? Padding(padding: const EdgeInsets.symmetric(horizontal: _rowPad), child: _firstTimeLine(gc, ex)) : null;
    final topRow = cells.isEmpty ? null : Row(children: cells);
    Widget picture(double height) => _guard(
          locked,
          Semantics(
            button: true,
            label: t.a11yHowTo(exerciseName(def)),
            child: GestureDetector(
              onTap: () => showExercisePreview(context, def, details: true),
              child: ExerciseMedia(ex: def, height: height, radius: 14, live: true, loops: loops),
            ),
          ),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _progressStrip(context, gc, s, locked),
        SizedBox(height: tight ? 10 : 14),
        ..._asks(context, gc),
        if (topRow != null && !tight) ...[
          topRow,
          const SizedBox(height: 12),
        ],
        if (s.deload) ...[
          _deloadNote(gc, tight: tight),
          SizedBox(height: tight ? 8 : 14),
        ],
        _ExerciseStage(
          index: exIdx,
          haptic: true,
          autoMoves: fit.autoMoves,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (demo == 'small')
                Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(child: _exerciseTitle(gc, ex, tight)),
                  const SizedBox(width: 12),
                  SizedBox(width: tight ? 76 : 96, child: picture(tight ? 76 : 96)),
                ])
              else
                _exerciseTitle(gc, ex, tight),
              const SizedBox(height: 4),
              _exerciseExtras(context, gc, ex, locked, tight, hint),
              if (hint && !(tight && !WeightHintCard.shows(exIdx) && fit.beatFor(exIdx)?.stand != null)) ...[
                SizedBox(height: slim ? 8 : 12),
                WeightHintCard(exIdx, key: ValueKey('hint-${ex.id}'), slim: slim),
              ],
              if (!locked) PartHint(slim: partSlim, padding: EdgeInsets.only(top: slim ? 8 : 12)),
              if (demo == 'large') ...[
                const SizedBox(height: 12),
                picture(free.clamp(100, 170)),
              ],
            ],
          ),
        ),
        SizedBox(height: tight ? 10 : 14),
        _ExerciseStage(
          index: exIdx,
          child: Container(
            padding: EdgeInsets.fromLTRB(_cardPad, tight ? 12 : 16, _cardPad, tight ? 8 : 12),
            decoration: BoxDecoration(
              color: gc.bgRaised,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                if (line != null && !tight) ...[
                  line,
                  const SizedBox(height: 14),
                ],
                Padding(
                  padding: const EdgeInsets.fromLTRB(_rowPad, 0, _rowPad, 6),
                  child: _setsHeader(gc, mode, repsOnly, ex != null && (fit.eachSideIn(ex) || fit.sidedRepsIn(ex)), exId: ex?.id),
                ),
                for (int j = 0; j < (ex?.sets.length ?? 0); j++) ...[
                  _swipeSet(context, gc, exIdx, j, ex!.sets[j], locked,
                      _setRow(gc, exIdx, j, ex.sets[j], repsOnly, locked, tight: tight)),
                ],
                if (line != null && tight) ...[
                  const SizedBox(height: 8),
                  line,
                ],
                if (!repsOnly && mode.isEmpty && ex != null) _guard(locked, _plateRow(context, gc, ex)),
                const SizedBox(height: 6),
                if (ex != null && _lighterAt(ex) != null) _guard(locked, _lighterAction(gc, exIdx, _lighterAt(ex)!)),
                _guard(
                  locked,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: _rowPad),
                    child: Row(
                      children: [
                        Expanded(child: _dashedAction(gc, t.addSet, () => fit.addSet(exIdx))),
                        if (second != null) ...[
                          const SizedBox(width: 8),
                          Expanded(child: second),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (topRow != null && tight) ...[
          const SizedBox(height: 14),
          topRow,
        ],
        const SizedBox(height: 16),
        _guard(
          locked,
          Row(
          children: [
            Expanded(
              child: GhostButton(
                label: t.addExercise,
                icon: PhosphorIconsRegular.plus,
                onTap: () => showAddToSessionSheet(context),
              ),
            ),
            const SizedBox(width: 10),
            Semantics(
              button: true,
              label: t.addNote,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => ex == null ? fit.openNoteEditor() : showWorkoutNoteEditor(context, ex.id),
                child: Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(PhosphorIconsRegular.notePencil, size: 17, color: gc.ember),
                ),
              ),
            ),
          ],
          ),
        ),
        const SizedBox(height: 8),
        _guard(
          locked,
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (ex != null && s.exercises.length > 1) ...[
              Flexible(
                child: _textAction(gc, t.dropExerciseAction,
                    () => _confirmDrop(context, exIdx, t.catalogName(ex.id, ex.name))),
              ),
              Container(width: 1, height: 12, color: gc.border),
            ],
            Flexible(child: _textAction(gc, titleCase(t.finishSession), () => askFinishWorkout(context))),
          ]),
        ),
      ],
    );
  }

  Widget _listActive(BuildContext context, GymColors gc, WorkoutSession s, bool warm, double room) {
    final locked = fit.sessionLocked && !s.manual;
    final tight = room < 540;
    final cells = locked ? const <Widget>[] : _topCells(context, s, warm);
    final coached = s.exercises.where((e) => fit.barWeightNote(e.id) != null).firstOrNull ?? s.exercises.where(_coaches).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _listStats(gc, s),
        SizedBox(height: tight ? 10 : 16),
        ..._asks(context, gc),
        if (cells.isNotEmpty) ...[
          Row(children: cells),
          SizedBox(height: tight ? 10 : 14),
        ],
        if (s.deload) ...[
          _deloadNote(gc, tight: tight),
          const SizedBox(height: 12),
        ],
        for (var i = 0; i < s.exercises.length; i++) ...[
          _listExercise(context, gc, s, i, locked, coach: identical(s.exercises[i], coached), slim: tight),
          SizedBox(height: s.exercises[i].linkedNext && i < s.exercises.length - 1 ? 4 : 12),
        ],
        const SizedBox(height: 6),
        _guard(
          locked,
          GhostButton(
            label: t.addExercise,
            icon: PhosphorIconsRegular.plus,
            onTap: () => showAddToSessionSheet(context),
          ),
        ),
        const SizedBox(height: 12),
        _guard(
          locked,
          Center(child: _textAction(gc, titleCase(t.finishSession), () => askFinishWorkout(context))),
        ),
      ],
    );
  }

  Widget _listStats(GymColors gc, WorkoutSession s) {
    final count = fit.sessionSetCount;
    Widget stat(String label, Widget value) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FitText(label, style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1)),
            const SizedBox(height: 3),
            value,
          ]),
        );
    final style = AppTheme.f(17, weight: FontWeight.w800, color: gc.text);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        stat(
            t.duration,
            FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: _ticking(() => RollingText(fit.elapsedLabel, style: style)))),
        const SizedBox(width: 12),
        stat(t.totalLifted, FitText(fit.liftedLabel(fit.sessionVolumeKg), style: style)),
        const SizedBox(width: 12),
        stat(t.setsCaps, RollingText('${count.done}/${count.total}', style: style)),
      ]),
    );
  }

  Widget _listExercise(BuildContext context, GymColors gc, WorkoutSession s, int i, bool locked, {bool coach = false, bool slim = false}) {
    final ex = s.exercises[i];
    final def = fit.exerciseById(ex.id);
    final mode = fit.modeOf(ex.id);
    final repsOnly = fit.isRepsOnly(ex.id);
    final nth = fit.nthInSession(ex);
    final prev = fit.lastSetsFor(ex.id, nth);
    final linkedIn = i > 0 && s.exercises[i - 1].linkedNext;
    final linked = linkedIn || (ex.linkedNext && i < s.exercises.length - 1);
    final done = ex.sets.isNotEmpty && ex.sets.every((st) => st.done);
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 12, 6, 8),
      decoration: BoxDecoration(
        color: gc.bgRaised,
        borderRadius: BorderRadius.circular(14),
        border: linked ? Border(left: BorderSide(color: gc.brass, width: 3)) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(children: [
              _guard(
                locked,
                GestureDetector(
                  onTap: def == null ? null : () => showExercisePreview(context, def, details: true),
                  child: SizedBox(
                    width: 46,
                    height: 46,
                    child: def == null
                        ? const SizedBox.shrink()
                        : ExerciseMedia(ex: def, height: 46, radius: 12, live: false),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.catalogName(ex.id, ex.name),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(16, weight: FontWeight.w800, color: done ? gc.sage : gc.text, height: 1.15)),
                  const SizedBox(height: 3),
                  Row(children: [
                    if (linked) ...[
                      Icon(PhosphorIconsRegular.link, size: 11, color: gc.brass),
                      const SizedBox(width: 4),
                      Text(t.superset,
                          style: AppTheme.f(11, weight: FontWeight.w700, color: gc.brass, letterSpacing: 0.3)),
                      Text('  ·  ', style: AppTheme.f(11, weight: FontWeight.w500, color: gc.textTertiary)),
                    ],
                    Flexible(
                      child: Text(
                          [
                            muscleLabel(ex.primary),
                            if (fit.blockOf(ex) case (n: final n, of: final of) when of > 1) t.routineRepeatTag(n, of),
                          ].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
                    ),
                  ]),
                  if (def != null && !locked && fit.lastSummaryFor(ex.id) == null)
                    _howTo(context, gc, def, bare: true),
                ]),
              ),
              _guard(
                locked,
                Semantics(
                  button: true,
                  label: t.moreOptions,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _exerciseMenu(context, i),
                    child: SizedBox(
                      width: 40,
                      height: 44,
                      child: Icon(PhosphorIconsBold.dotsThree, size: 20, color: gc.textSecondary),
                    ),
                  ),
                ),
              ),
            ]),
          ),
          if (WorkoutNoteStrip.offers(ex.id, slot: ex.routineSlot))
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
              child: _guard(locked, WorkoutNoteStrip(exerciseId: ex.id, slot: ex.routineSlot, onDark: true)),
            ),
          if (!locked && fit.lastSetNotes(ex.id, nth).isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: LastSetNotes(exerciseId: ex.id, nth: nth),
            ),
          ValueListenableBuilder<Set<String>>(
            valueListenable: _clocks,
            builder: (_, open, _) =>
                !locked && mode.isEmpty && _clocksOf == identityHashCode(fit.session) && open.contains(ex.id)
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(8, 10, 8, 0),
                    child: StopwatchCard(key: ValueKey('clock-${ex.id}'), compact: true),
                  )
                : const SizedBox.shrink(),
          ),
          if (coach)
            Padding(padding: const EdgeInsets.fromLTRB(8, 8, 8, 0), child: _firstTimeLine(gc, ex)),
          if (!locked && _hintSpot(s) == i && _hints(i))
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 12, 8, 0),
              child: WeightHintCard(i, key: ValueKey('hint-${ex.id}'), flat: true, slim: slim),
            ),
          if (!locked && _hintSpot(s) == i)
            PartHint(slim: true, flat: true, padding: const EdgeInsets.fromLTRB(8, 8, 8, 0))
          else if (fit.beatFor(i) case final beat? when beat.stand != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
              child: BeatLine(i, beat, short: true),
            ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
            child: _setsHeader(gc, mode, repsOnly, fit.eachSideIn(ex) || fit.sidedRepsIn(ex), list: true, exId: ex.id),
          ),
          for (var j = 0; j < ex.sets.length; j++)
            _swipeSet(context, gc, i, j, ex.sets[j], locked,
                _setRow(gc, i, j, ex.sets[j], repsOnly, locked, list: true, prev: j < prev.length ? prev[j] : null)),
          const SizedBox(height: 6),
          _guard(
            locked,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(children: [
                Expanded(
                  child: Pressable(
                    scale: 0.98,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      fit.addSet(i);
                    },
                    child: Container(
                      height: 44,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(t.addSet,
                            maxLines: 1,
                            style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary, letterSpacing: 0.4)),
                      ),
                    ),
                  ),
                ),
                if (_lighterAt(ex) case final at?) ...[
                  const SizedBox(width: 8),
                  Expanded(child: _lighterAction(gc, i, at, list: true)),
                ],
              ]),
            ),
          ),
        ],
      ),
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
                if (fit.lastSummaryFor(ex.id) != null)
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
                OptionItem(t.newNote, icon: PhosphorIconsRegular.pushPin, onTap: () {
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
                if (mode == 'cardio')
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
                OptionItem(t.addNote, icon: PhosphorIconsRegular.notePencil, onTap: () {
                  Navigator.pop(sheet);
                  showWorkoutNoteEditor(context, ex.id);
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

  Widget _pillCell(
    GymColors gc,
    String value,
    VoidCallback dec,
    VoidCallback inc,
    double minW, {
    required void Function(BuildContext) onEdit,
  }) =>
      Builder(
        builder: (context) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onEdit(context),
          child: SizedBox(
            height: 44,
            child: Center(
              child: Container(
                height: 34,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(10)),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: RollingText(value, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                ),
              ),
            ),
          ),
        ),
      );

  String _prevLabel(LoggedSet p, int exIdx) {
    final id = fit.session?.exercises[exIdx].id;
    if ((p.km ?? 0) > 0) return fit.loggedSetLabel(p, id: id);
    final timed = p.sec != null && p.reps <= 0;
    final first = timed ? durationLabel(p.sec!) : (p.sided ? t.sidesReps(p.left!, p.right!) : '${p.reps}');
    if (p.weight <= 0) return timed ? first : '×$first';
    final w = id == null ? fit.weightValue(p.weight) : fit.weightValueFor(id, p.weight);
    return timed ? '$first × $w' : '$first×$w';
  }

  Widget _prevCell(GymColors gc, int exIdx, int j, LoggedSet? prev, bool locked) {
    final text = Text(
      prev == null ? '—' : _prevLabel(prev, exIdx),
      maxLines: 1,
      textAlign: TextAlign.center,
      style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary),
    );
    if (prev == null || locked) return Center(child: FittedBox(fit: BoxFit.scaleDown, child: text));
    return Semantics(
      button: true,
      label: t.usePrevious,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          fit.copyPreviousSet(exIdx, j);
        },
        child: SizedBox(
          height: 44,
          child: Center(
            child: Container(
              height: 28,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: gc.border),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(PhosphorIconsBold.arrowBendDownRight, size: 10, color: gc.textSecondary),
                  const SizedBox(width: 3),
                  Text(_prevLabel(prev, exIdx),
                      maxLines: 1, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  bool _holdable(int exIdx, SessionSet st) {
    final ex = fit.session?.exercises[exIdx];
    return ex != null && fit.runsClock(ex.id) && (st.sec ?? 30) > 0;
  }

  Widget _holdCell(GymColors gc, int exIdx, int j) {
    final live = fit.holding && fit.holdEx == exIdx && fit.holdSet == j;
    return Semantics(
      button: true,
      label: live ? t.stopLabel : t.holdLabel,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: live ? fit.stopHold : () => fit.startHoldAt(exIdx, j),
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(color: live ? gc.bgRaised2 : gc.ember, shape: BoxShape.circle),
              child: Icon(live ? PhosphorIconsFill.stop : PhosphorIconsFill.play,
                  size: 13, color: live ? gc.text : gc.onEmber),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dockFrame(GymColors gc, {required double progress, required Color tint, required Widget child, Widget? foot}) => Container(
        height: foot == null ? 68 : 112,
        decoration: BoxDecoration(
          color: gc.bgRaised2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: gc.border),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(children: [
            Positioned.fill(
              child: AnimatedFractionallySizedBox(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                alignment: AlignmentDirectional.centerStart,
                widthFactor: progress.clamp(0.0, 1.0),
                child: ColoredBox(color: tint.withValues(alpha: 0.16)),
              ),
            ),
            Positioned.fill(
              child: foot == null ? child : Column(children: [Expanded(child: child), foot]),
            ),
          ]),
        ),
      );

  Widget _dockButton(GymColors gc, String label, VoidCallback onTap,
          {bool strong = false, String? semantic, IconData? icon}) =>
      Semantics(
        button: true,
        label: semantic ?? label,
        child: Pressable(
          scale: 0.94,
          onTap: onTap,
          child: Container(
            height: 44,
            constraints: const BoxConstraints(minWidth: 44, maxWidth: 84),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: strong ? gc.ember : gc.bgRaised,
              borderRadius: BorderRadius.circular(12),
            ),
            child: icon != null
                ? Icon(icon, size: 16, color: strong ? gc.onEmber : gc.text)
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label,
                        maxLines: 1,
                        style: AppTheme.f(13, weight: FontWeight.w800, color: strong ? gc.onEmber : gc.text)),
                  ),
          ),
        ),
      );

  Widget _restDock(BuildContext context, GymColors gc, WorkoutSession s) => Dismissible(
        key: const ValueKey('rest-dock'),
        resizeDuration: null,
        onDismissed: (_) {
          HapticFeedback.lightImpact();
          fit.skipRest();
        },
        child: _ticking(() {
          final left = s.restRemaining ?? 0;
          final total = fit.restTotal <= 0 ? 1 : fit.restTotal;
          final lighter = fit.restLighter;
          return _dockFrame(
            gc,
            foot: lighter == null ? null : _restLighter(gc, lighterAsk(lighter.ex, lighter.set)),
            progress: left / total,
            tint: gc.accent,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(children: [
                SizedBox(width: 54, child: _dockButton(gc, '−15', () => fit.nudgeRest(-15), semantic: t.decrease)),
                Expanded(
                  child: Semantics(
                    button: true,
                    label: t.restTimer,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _editRest(context, s),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        FitText((s.restSwitch ? t.switchSides : t.liveResting).toUpperCase(),
                            style: AppTheme.f(9.5, weight: FontWeight.w800, color: gc.accent, letterSpacing: 1.2)),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: RollingText(clockLabel(left),
                              style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text, height: 1.1)),
                        ),
                      ]),
                    ),
                  ),
                ),
                SizedBox(width: 54, child: _dockButton(gc, '+15', () => fit.nudgeRest(15), semantic: t.increase)),
                const SizedBox(width: 8),
                SizedBox(width: 68, child: _dockButton(gc, t.skipShort, fit.skipRest, strong: true)),
              ]),
            ),
          );
        }),
      );

  Widget _restLighter(GymColors gc, String label) => Semantics(
        button: true,
        label: label,
        hint: t.wentLighterInfo,
        excludeSemantics: true,
        child: Pressable(
          scale: 0.98,
          onTap: () {
            HapticFeedback.selectionClick();
            fit.restGoLighter();
          },
          child: Container(
            height: 44,
            decoration: BoxDecoration(color: Colors.transparent, border: Border(top: BorderSide(color: gc.border))),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(PhosphorIconsBold.arrowBendDownRight, size: 13, color: gc.accent),
              const SizedBox(width: 7),
              Flexible(
                child: Text(label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent, height: 1.1)),
              ),
            ]),
          ),
        ),
      );

  Widget _holdDock(GymColors gc) {
    final lead = fit.holdLead;
    final over = fit.holdOvertime;
    final left = over ? 0 : (lead > 0 ? lead : fit.holdRemaining ?? 0);
    final total = lead > 0
        ? (fit.holdReps > 0 && fit.holdRep > 0 ? WorkoutState.repMove : WorkoutState.holdLeadIn)
        : (fit.holdTotal <= 0 ? 1 : fit.holdTotal);
    final ex = fit.session?.exercises[fit.holdEx];
    final rep = fit.holdRepLabel;
    final label = over
        ? t.holdOvertime
        : lead > 0
        ? (fit.switchingSides ? t.switchSides : (rep != null && fit.holdRep > 0 ? rep : t.getReady))
        : rep != null
            ? (fit.holdSides > 1 ? '$rep · ${t.sideOfTwo('${fit.holdSide + 1}')}' : rep)
            : fit.holdSides > 1
                ? t.sideOfTwo('${fit.holdSide + 1}')
                : t.holdLabel;
    return _dockFrame(
      gc,
      progress: 1 - left / total,
      tint: gc.ember,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(children: [
          _dockButton(gc, '', fit.toggleHoldPause,
              semantic: fit.holdPaused ? t.resumeWorkout : t.pauseWorkout,
              icon: fit.holdPaused ? PhosphorIconsFill.play : PhosphorIconsFill.pause),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              FitText(
                  [label.toUpperCase(), if (ex != null) t.catalogName(ex.id, ex.name)].join(' · '),
                  style: AppTheme.f(9.5, weight: FontWeight.w800, color: gc.ember, letterSpacing: 1)),
              RollingText(over ? '+${clockLabel(fit.holdExtra)}' : clockLabel(left),
                  style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text, height: 1.1)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget? _secondAction(GymColors gc, SessionExercise? ex, int exIdx, String mode, bool repsOnly) {
    if (mode == 'cardio') return null;
    if (ex != null && repsOnly) {
      return _dashedAction(gc, t.addWeightAction.toUpperCase(), () => fit.toggleRepsOnly(ex.id));
    }
    if (mode.isNotEmpty) return null;
    if (fit.hasWarmup(exIdx)) {
      return _dashedAction(gc, t.removeWarmup.toUpperCase(), () => fit.removeWarmupSets(exIdx));
    }
    return _dashedAction(gc, t.addWarmup, () => fit.addWarmupSets(exIdx));
  }

  Widget _howTo(BuildContext context, GymColors gc, Exercise def, {bool bare = false}) => _chip(
      gc, t.howToDoIt, PhosphorIconsRegular.personSimpleTaiChi, t.howToDoIt, () => showExercisePreview(context, def, details: true),
      tint: gc.accent, bare: bare);

  Widget _chip(GymColors gc, String? label, IconData icon, String semantic, VoidCallback onTap, {Color? tint, bool bare = false}) =>
      Semantics(
        button: true,
        label: semantic,
        excludeSemantics: true,
        child: Pressable(
          scale: 0.94,
          onTap: onTap,
          child: Container(
            height: 44,
            constraints: const BoxConstraints(minWidth: 44),
            color: Colors.transparent,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(
                child: Container(
                  height: 32,
                  padding: EdgeInsets.symmetric(horizontal: bare ? 0 : 11),
                  decoration: bare
                      ? null
                      : BoxDecoration(
                          color: tint == null ? null : gc.accentSoft,
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: tint == null ? gc.border : Colors.transparent),
                        ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(icon, size: 14, color: tint ?? gc.textSecondary),
                    if (label != null) ...[
                      const SizedBox(width: 6),
                      Flexible(child: FitText(label, style: AppTheme.f(12.5, weight: FontWeight.w700, color: tint ?? gc.textSecondary))),
                    ],
                  ]),
                ),
              ),
            ]),
          ),
        ),
      );

  Widget _exerciseTitle(GymColors gc, SessionExercise? ex, bool tight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (fit.inSuperset) ...[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(fit.inJumpSet ? PhosphorIconsRegular.arrowsLeftRight : PhosphorIconsRegular.link,
                  size: 11, color: gc.brass),
              const SizedBox(width: 5),
              Text(fit.inJumpSet ? t.jumpSet : t.superset,
                  style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.brass, letterSpacing: 0.5)),
            ]),
          ),
          const SizedBox(height: 8),
        ],
        if (ex != null)
          if (fit.blockOf(ex) case (n: final n, of: final of) when of > 1) ...[
          Text(t.routineRepeatTag(n, of).toUpperCase(),
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.accent, letterSpacing: 1)),
          const SizedBox(height: 4),
        ],
        Text(ex == null ? '' : t.catalogName(ex.id, ex.name),
            style: AppTheme.f(tight ? 21 : 25, height: 1.12, weight: FontWeight.w700, color: gc.text)),
      ],
    );
  }

  bool _hints(int exIdx) =>
      !fit.idleAsking &&
      (fit.leftoverAsk.isEmpty || fit.hintFor(exIdx)?.kind == AdviceKind.pain) &&
      (WeightHintCard.shows(exIdx) || WeightHintCard.folded(exIdx));

  int _hintSpot(WorkoutSession s) {
    final here = s.currentIndex.clamp(0, math.max(0, s.exercises.length - 1)).toInt();
    return s.exercises.isEmpty || s.exercises[here].hasUndone ? here : fit.pendingAfter(here) ?? here;
  }

  Widget _exerciseExtras(BuildContext context, GymColors gc, SessionExercise? ex, bool locked, bool tight, bool hint) {
    final exIdx = fit.session!.currentIndex;
    final def = ex == null ? null : fit.exerciseById(ex.id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _guard(
          locked,
          Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
            if (!tight)
              Text(muscleLabel(ex?.primary ?? ''),
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
            if (def != null) _howTo(context, gc, def),
            if (ex != null && !fit.sessionPaused && fit.session?.manual != true)
              _chip(gc, tight ? null : t.swapShort, PhosphorIconsRegular.arrowsLeftRight, t.swapExercise,
                  () => showSwapExerciseSheet(context, fit.session!.currentIndex)),
            if (ex != null)
              _chip(gc, null, PhosphorIconsBold.dotsThree, t.moreOptions,
                  () => _exerciseMenu(context, fit.session!.currentIndex)),
          ]),
        ),
        if (ex != null && fit.modeOf(ex.id).isEmpty)
          ValueListenableBuilder<Set<String>>(
            valueListenable: _clocks,
            builder: (_, open, _) => _clocksOf == identityHashCode(fit.session) && open.contains(ex.id)
                ? Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: StopwatchCard(key: ValueKey('clock-${ex.id}'), compact: true),
                  )
                : const SizedBox.shrink(),
          ),
        if (ex != null && WorkoutNoteStrip.offers(ex.id, slot: ex.routineSlot)) ...[
          const SizedBox(height: 12),
          WorkoutNoteStrip(exerciseId: ex.id, slot: ex.routineSlot, onDark: true),
        ],
        if (ex != null && fit.lastSetNotes(ex.id, fit.nthInSession(ex)).isNotEmpty) ...[
          const SizedBox(height: 8),
          LastSetNotes(exerciseId: ex.id, nth: fit.nthInSession(ex)),
        ],
        if (ex != null)
          if (fit.beatFor(exIdx) case final beat? when !hint || beat.stand != null) ...[
            const SizedBox(height: 6),
            BeatLine(exIdx, beat),
          ],
        if (ex != null && !hint && fit.beatFor(exIdx) == null && fit.lastSummaryFor(ex.id, fit.nthInSession(ex)) != null) ...[
          const SizedBox(height: 10),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => showExerciseHistorySheet(context, ex.id),
            child: Row(children: [
              Text(t.last,
                  style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textTertiary, letterSpacing: 0.4)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(fit.lastWordsFor(ex.id, fit.nthInSession(ex))!,
                    style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
              ),
              const SizedBox(width: 4),
              Icon(PhosphorIconsRegular.caretRight, size: 11, color: gc.textTertiary),
            ]),
          ),
        ],
        if (ex != null && !hint && !fit.hintSpeaksFor(ex.id) && fit.lastSummaryFor(ex.id, fit.nthInSession(ex)) != null && fit.nextTargetLabel(ex.id) != null)
          _nextRow(gc, ex.id),
      ],
    );
  }

  Widget _progressStrip(BuildContext context, GymColors gc, WorkoutSession s, bool locked) {
    final n = s.exercises.length;
    return Semantics(
      button: true,
      label: t.workoutOverview,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: locked ? null : () => showSessionOverview(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Text(fit.sessionProgressLabel,
                        maxLines: 1,
                        style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
                    if (fit.sessionVolumeKg > 0) ...[
                      Text('  ·  ', style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
                      RollingText(t.liftedSoFar(fit.liftedLabel(fit.sessionVolumeKg)),
                          style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text, letterSpacing: 0.2)),
                    ],
                    if (fit.fairRaceDelta case final delta?) ...[
                      const SizedBox(width: 8),
                      RaceChip(delta: delta, onTap: locked ? null : () => showRaceSheet(context)),
                    ],
                  ]),
                ),
              ),
              if (!locked && fit.showMiniBody)
                Semantics(
                  button: true,
                  label: t.sessionMuscles,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => showSessionMusclesSheet(context),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8, right: 10),
                      child: MiniBody(
                        sets: fit.sessionMuscleSets.planned,
                        done: fit.sessionMuscleSets.done,
                        height: 28,
                      ),
                    ),
                  ),
                ),
              if (!locked)
                Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(PhosphorIconsRegular.listBullets, size: 14, color: gc.textSecondary),
                  const SizedBox(width: 5),
                  Text(t.allExercisesShort,
                      style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
            ]),
            const SizedBox(height: 9),
            Row(children: [
              for (var i = 0; i < n; i++) ...[
                if (i > 0) SizedBox(width: n > 12 ? 2 : 4),
                Expanded(child: _stripSegment(gc, s, i)),
              ],
            ]),
          ],
        ),
      ),
    );
  }

  Widget _stripSegment(GymColors gc, WorkoutSession s, int i) {
    final sets = s.exercises[i].sets;
    final count = sets.where((st) => st.done).length;
    final part = sets.isEmpty ? 0.0 : count / sets.length;
    final current = i == s.currentIndex;
    final fill = gc.sage;
    final track = current || count > 0 ? Color.lerp(gc.bgRaised2, gc.sage, 0.3)! : gc.bgRaised2;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
      height: current ? 6 : 4,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: track, borderRadius: BorderRadius.circular(3)),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: part),
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
        builder: (_, v, _) => FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: v.clamp(0.0, 1.0),
          heightFactor: 1,
          child: ColoredBox(color: fill),
        ),
      ),
    );
  }

  Widget _swipeSet(BuildContext context, GymColors gc, int exIdx, int j, SessionSet st,
      bool locked, Widget child) {
    if (locked) return child;
    return Dismissible(
      key: ObjectKey(st),
      dismissThresholds: const {DismissDirection.startToEnd: 0.5},
      background: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.only(left: 18),
        alignment: Alignment.centerLeft,
        decoration: BoxDecoration(
          color: gc.sage.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(PhosphorIconsRegular.copy, size: 18, color: gc.sage),
      ),
      secondaryBackground: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: const EdgeInsets.only(right: 18),
        alignment: Alignment.centerRight,
        decoration: BoxDecoration(
          color: gc.danger.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(PhosphorIconsRegular.trash, size: 18, color: gc.danger),
      ),
      confirmDismiss: (dir) async {
        if (dir != DismissDirection.startToEnd) return true;
        _duplicateSet(context, exIdx, j);
        return false;
      },
      onDismissed: (_) => _deleteSet(context, exIdx, j),
      child: child,
    );
  }

  void _duplicateSet(BuildContext context, int exIdx, int j) {
    final copy = fit.duplicateSet(exIdx, j);
    if (copy == null) return;
    HapticFeedback.lightImpact();
    showNotchToast(
      context,
      t.setDuplicated,
      icon: PhosphorIconsFill.copy,
      accent: context.gc.sage,
      action: t.undo,
      onTap: () => fit.removeSetObject(exIdx, copy),
      duration: const Duration(milliseconds: 3200),
    );
  }

  void _deleteSet(BuildContext context, int exIdx, int j) {
    final gone = fit.removeSet(exIdx, j);
    if (gone == null) return;
    HapticFeedback.mediumImpact();
    showNotchToast(
      context,
      t.setDeleted,
      icon: PhosphorIconsFill.trash,
      accent: context.gc.danger,
      action: t.undo,
      onTap: () => fit.insertSet(exIdx, j, gone),
      duration: const Duration(milliseconds: 3200),
    );
  }

  Widget _guard(bool locked, Widget child) => _LockGuard(locked: locked, child: child);

  void _setLock(bool on) {
    if (fit.sessionLocked == on) return;
    HapticFeedback.mediumImpact();
    fit.toggleSessionLock();
  }

  Widget _nextRow(GymColors gc, String id) {
    final up = fit.nextTarget(id)?.up ?? fit.holdGoesUp(id);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.nextTime,
              style: AppTheme.f(11, weight: FontWeight.w600, color: gc.brass, letterSpacing: 0.4)),
          const SizedBox(width: 8),
          Expanded(
            child: LayoutBuilder(builder: (context, box) {
              final main = TextSpan(
                text: fit.nextTargetLabel(id),
                style: AppTheme.f(12,
                    weight: FontWeight.w600, color: up ? gc.ember : gc.textSecondary),
              );
              final why = fit.nextWhy(id);
              if (why == null) return Text.rich(main);
              final holdStyle = AppTheme.f(11.5, weight: FontWeight.w400, color: gc.textTertiary);
              final both = TextSpan(children: [main, TextSpan(text: ' · $why', style: holdStyle)]);
              final painter = TextPainter(
                text: both,
                textDirection: Directionality.of(context),
                textScaler: MediaQuery.textScalerOf(context),
                maxLines: 1,
              )..layout(maxWidth: box.maxWidth);
              final fits = !painter.didExceedMaxLines;
              painter.dispose();
              if (fits) return Text.rich(both);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(main),
                  const SizedBox(height: 2),
                  Text(why, style: holdStyle),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmDrop(BuildContext context, int exIdx, String name) async {
    final ok = await askConfirm(
      context,
      title: t.dropExercise,
      body: t.dropExerciseBody(name),
      confirmLabel: t.drop,
    );
    if (ok) fit.removeSessionExercise(exIdx);
  }

  static const _numCol = 26.0;
  static const _checkCol = 40.0;
  static const _gap = 10.0;
  static const _tightGap = 6.0;
  static const _effortCol = 36.0;
  static const _cardPad = 8.0;
  static const _rowPad = 14.0;
  static const _prevFlex = 6;
  static const _cellFlex = 5;

  Widget _setsHeader(GymColors gc, String mode, bool repsOnly, bool sided, {bool list = false, String? exId}) {
    final s = AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4);

    Widget label(String t) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.center,
          child: Text(t, maxLines: 1, softWrap: false, style: s),
        );
    final effort = _showsEffort(mode);
    final gap = effort ? _tightGap : _gap;
    return Row(children: [
      SizedBox(width: _numCol, child: label(t.setCol)),
      if (list) ...[
        SizedBox(width: gap),
        Expanded(flex: _prevFlex, child: label(t.previousCol)),
      ],
      for (final h in _headers(mode, repsOnly, sided, exId == null ? fit.units : fit.unitsFor(exId),
          exId == null ? fit.distanceUnit : fit.distanceUnitFor(exId))) ...[
        SizedBox(width: gap),
        Expanded(flex: _cellFlex, child: label(h)),
      ],
      if (effort) ...[
        SizedBox(width: gap),
        SizedBox(width: _effortCol, child: label(fit.usesRir ? 'RIR' : 'RPE')),
      ],
      SizedBox(width: gap),
      const SizedBox(width: _checkCol),
    ]);
  }

  Widget _liveBpm(GymColors gc) => ListenableBuilder(
        listenable: Listenable.merge([HeartRate.strap.bpm, LiveHeartRate.bpm]),
        builder: (_, _) {
          final bpm = HeartRate.strap.bpm.value ?? LiveHeartRate.bpm.value;
          return bpm == null
            ? const SizedBox.shrink()
            : Semantics(
                label: '$bpm ${t.healthBpm}',
                excludeSemantics: true,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(PhosphorIconsRegular.heart, size: 15, color: gc.textSecondary),
                    const SizedBox(width: 6),
                    RollingText('$bpm', style: AppTheme.f(15, weight: FontWeight.w700, color: gc.textSecondary)),
                  ]),
                ),
              );
        },
      );

  Widget _liveBar(BuildContext context, GymColors gc, bool locked) {
    final clock = _ticking(() => RollingText(fit.elapsedLabel,
        style: AppTheme.f(18, weight: FontWeight.w700, color: fit.sessionPaused ? gc.textSecondary : gc.text)));
    if (locked) {
      return SizedBox(
        height: 48,
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Flexible(child: _lockedChip(gc)),
          const SizedBox(width: 10),
          Row(mainAxisSize: MainAxisSize.min, children: [_liveBpm(gc), clock]),
        ]),
      );
    }
    final wide = MediaQuery.sizeOf(context).width / MediaQuery.textScalerOf(context).scale(10) * 10 >= 380;
    return SizedBox(
      height: 48,
      child: Row(children: [
        _stepOutButton(gc),
        const SizedBox(width: 10),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Semantics(
              label: titleCase(fit.sessionPaused ? t.paused : t.inProgress),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(color: fit.sessionPaused ? gc.textTertiary : gc.sage, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                clock,
                const SizedBox(width: 12),
                _liveBpm(gc),
              ]),
            ),
          ),
        ),
        if (wide) _barButton(gc, PhosphorIconsRegular.fingerprint, t.lockWorkout, () => _setLock(true)),
        _barButton(gc, fit.sessionPaused ? PhosphorIconsFill.play : PhosphorIconsFill.pause,
            fit.sessionPaused ? t.resumeWorkout : t.pauseWorkout, fit.toggleSessionPause,
            strong: fit.sessionPaused),
        _barButton(gc, PhosphorIconsBold.dotsThree, t.workoutMenu, () => _workoutMenu(context)),
        const SizedBox(width: 6),
        _finishPill(context, gc),
      ]),
    );
  }

  Widget _barButton(GymColors gc, IconData icon, String label, VoidCallback onTap, {bool strong = false}) => Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 48,
            child: Center(
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: strong ? gc.ember : gc.bgRaised2,
                  shape: BoxShape.circle,
                  border: Border.all(color: strong ? gc.ember : gc.border),
                ),
                child: Icon(icon, size: 16, color: strong ? gc.onEmber : gc.text),
              ),
            ),
          ),
        ),
      );

  Widget _finishPill(BuildContext context, GymColors gc) => Semantics(
        button: true,
        label: titleCase(t.finishSession),
        excludeSemantics: true,
        child: Pressable(
          scale: 0.94,
          onTap: () => askFinishWorkout(context),
          child: Container(
            height: 48,
            color: Colors.transparent,
            alignment: Alignment.center,
            child: Container(
              height: 36,
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(100)),
              child: Text(t.finishShort,
                  maxLines: 1, style: AppTheme.f(13, weight: FontWeight.w800, color: gc.accent)),
            ),
          ),
        ),
      );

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
                OptionItem(titleCase(t.workoutOverview),
                    icon: PhosphorIconsRegular.listBullets, onTap: () => go(() => showSessionOverview(context))),
                OptionItem(sentenceCase(t.addExercise),
                    icon: PhosphorIconsRegular.plus, onTap: () => go(() => showAddToSessionSheet(context))),
                if (!s.manual)
                  OptionItem(t.lockWorkout, icon: PhosphorIconsRegular.fingerprint, onTap: () => go(() => _setLock(true))),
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

  Widget _stepOutButton(GymColors gc) => RoundAction(
        label: t.stepOutOfWorkout,
        onTap: fit.stepOutOfSession,
        child: Icon(PhosphorIconsBold.caretDown, size: 15, color: gc.text),
      );

  Widget _manualBar(BuildContext context, GymColors gc, WorkoutSession s) {
    final start = fit.manualStart ?? s.loggedAt ?? DateTime.now();
    final minutes = fit.manualMinutes;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        _stepOutButton(gc),
        const SizedBox(width: 12),
        Icon(PhosphorIconsRegular.calendarPlus, size: 15, color: gc.brass),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            '${t.logging} · ${t.longDate(start)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.brass, letterSpacing: 0.6),
          ),
        ),
        const SizedBox(width: 8),
        _finishPill(context, gc),
      ]),
      const SizedBox(height: 4),
      Row(children: [
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(children: [
        _manualChip(
          gc,
          PhosphorIconsRegular.clock,
          TimeOfDay.fromDateTime(start).format(context),
          t.manualStartTime,
          () async {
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
          },
        ),
        const SizedBox(width: 8),
        _manualChip(
          gc,
          PhosphorIconsRegular.timer,
          minutes == 0 ? t.manualDurationUnset : '$minutes min',
          t.manualDuration,
          () async {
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
          },
        ),
            ]),
          ),
        ),
        _barButton(gc, PhosphorIconsBold.dotsThree, t.workoutMenu, () => _workoutMenu(context)),
      ]),
    ]);
  }

  Widget _manualChip(GymColors gc, IconData icon, String value, String label, VoidCallback onTap) => Semantics(
        button: true,
        label: label,
        child: Pressable(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: gc.bgRaised,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: gc.border),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 15, color: gc.brass),
              const SizedBox(width: 8),
              Text(value, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
            ]),
          ),
        ),
      );

  List<Widget> _cells(GymColors gc, int exIdx, int j, SessionSet st, String mode, bool repsOnly, {bool list = false}) {
    final cardio = mode == 'cardio';
    final exId = fit.session!.exercises[exIdx].id;
    final sided = fit.sidedRepsIn(fit.session!.exercises[exIdx]);
    final count = switch (mode) {
      'cardio' => 2,
      'time' => repsOnly ? 1 : 2,
      _ => (sided ? 2 : 1) + (repsOnly ? 0 : 1),
    };
    final big = !list && !_showsEffort(mode) && count <= 2;
    Widget step(
      GymColors gc,
      String value,
      VoidCallback dec,
      VoidCallback inc,
      double minW, {
      required void Function(BuildContext) onEdit,
      String? what,
    }) =>
        list
            ? _pillCell(gc, value, dec, inc, minW, onEdit: onEdit)
            : _miniStepper(gc, value, dec, inc, big ? minW * 1.25 : minW, onEdit: onEdit, big: big, what: what);
    Widget repsStep() => step(
          gc,
          '${st.reps}',
          () => fit.bumpSessionReps(exIdx, j, -1),
          () => fit.bumpSessionReps(exIdx, j, 1),
          22,
          what: t.repsTitle.toLowerCase(),
          onEdit: (context) => _ruler(
            context,
            title: t.repsTitle,
            value: st.reps.toDouble(),
            max: 100,
            step: 1,
            majorEvery: 5,
            typeFirst: true,
            onSave: (v) => fit.setSessionReps(exIdx, j, v.round()),
          ),
        );
    Widget reps() {
      final goal = st.goal;
      if (goal == null || st.done) return repsStep();
      return Column(mainAxisSize: MainAxisSize.min, children: [
        repsStep(),
        Text(goal, style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary)),
      ]);
    }

    Widget repsLeft() => step(
          gc,
          '${st.reps}',
          () => fit.bumpSessionReps(exIdx, j, -1),
          () => fit.bumpSessionReps(exIdx, j, 1),
          18,
          what: t.repsLeftTitle.toLowerCase(),
          onEdit: (context) => _ruler(
            context,
            title: t.repsLeftTitle,
            value: st.reps.toDouble(),
            max: 100,
            step: 1,
            majorEvery: 5,
            typeFirst: true,
            onSave: (v) => fit.setSessionReps(exIdx, j, v.round()),
          ),
        );
    Widget repsRight() => step(
          gc,
          '${st.repsR ?? st.reps}',
          () => fit.bumpSessionRepsRight(exIdx, j, -1),
          () => fit.bumpSessionRepsRight(exIdx, j, 1),
          18,
          what: t.repsRightTitle.toLowerCase(),
          onEdit: (context) => _ruler(
            context,
            title: t.repsRightTitle,
            value: (st.repsR ?? st.reps).toDouble(),
            max: 100,
            step: 1,
            majorEvery: 5,
            typeFirst: true,
            onSave: (v) => fit.setSessionRepsRight(exIdx, j, v.round()),
          ),
        );
    Widget weight() => step(
          gc,
          fit.weightValueFor(exId, st.weight),
          () => fit.bumpSessionWeight(exIdx, j, -1),
          () => fit.bumpSessionWeight(exIdx, j, 1),
          26,
          what: t.weightLabel.toLowerCase(),
          onEdit: (context) => _ruler(
            context,
            title: t.weightTitle(fit.unitsFor(exId).toUpperCase()),
            value: fit.toShownFor(exId, st.weight),
            max: fit.isLbFor(exId) ? 1540 : 700,
            step: fit.rulerStepFor(exId),
            majorEvery: 10,
            unit: fit.unitsFor(exId),
            typedDecimals: true,
            typeFirst: true,
            units: [
              RulerUnit('kg', max: 700, step: fit.rulerStepIn(false), toBase: (v) => v, fromBase: (v) => v),
              RulerUnit('lb', max: 1540, step: fit.rulerStepIn(true), toBase: fit.lbToKg, fromBase: fit.kgToLb),
            ],
            onUnit: (u) => fit.setExerciseUnits(exId, u),
            onSave: (v) => fit.setSessionWeightShown(exIdx, j, v),
          ),
        );
    Widget time() => step(
          gc,
          durationLabel(st.sec ?? 0),
          () => fit.bumpSessionSeconds(exIdx, j, cardio ? -60 : -15),
          () => fit.bumpSessionSeconds(exIdx, j, cardio ? 60 : 15),
          34,
          onEdit: (context) => cardio
              ? _ruler(
                  context,
                  title: t.timeMinutesTitle,
                  value: ((st.sec ?? 0) / 60).roundToDouble(),
                  max: 300,
                  step: 1,
                  majorEvery: 5,
                  unit: 'min',
                  onSave: (v) => fit.setSessionSeconds(exIdx, j, (v * 60).round()),
                )
              : _ruler(
                  context,
                  title: t.timeSecondsTitle,
                  value: (st.sec ?? 0).toDouble(),
                  max: 3600,
                  step: 5,
                  majorEvery: 6,
                  format: (v) => clockLabel(v.round()),
                  onSave: (v) => fit.setSessionSeconds(exIdx, j, v.round()),
                ),
        );
    Widget distance() => step(
          gc,
          fit.distanceValueFor(exId, st.km ?? 0),
          () => fit.bumpSessionDistance(exIdx, j, -1),
          () => fit.bumpSessionDistance(exIdx, j, 1),
          30,
          onEdit: (context) => _ruler(
            context,
            title: t.distanceTitle(fit.distanceUnitFor(exId)),
            value: fit.toDisplayKmFor(exId, st.km ?? 0),
            max: 100,
            step: 0.1,
            majorEvery: 10,
            unit: fit.distanceUnitFor(exId),
            onSave: (v) => fit.setSessionDistanceShown(exIdx, j, v),
          ),
        );
    return switch (mode) {
      'cardio' => [distance(), time()],
      'time' => [time(), if (!repsOnly) weight()],
      _ => sided ? [repsLeft(), repsRight(), if (!repsOnly) weight()] : [reps(), if (!repsOnly) weight()],
    };
  }

  List<String> _headers(String mode, bool repsOnly, bool sided, String unit, String dist) => switch (mode) {
        'cardio' => [t.distanceCol(dist.toUpperCase()), t.timeCol],
        'time' => [sided ? t.timePerSideCol : t.timeCol, if (!repsOnly) t.weightCol(unit.toUpperCase())],
        _ => [
            if (sided) ...[t.repsLeftCol, t.repsRightCol] else t.repsCol,
            if (!repsOnly) t.weightCol(unit.toUpperCase()),
          ],
      };

  Widget _setRow(GymColors gc, int exIdx, int j, SessionSet st, bool repsOnly, bool locked,
      {bool list = false, bool tight = false, LoggedSet? prev}) {
    final mode = fit.modeOf(fit.session?.exercises[exIdx].id ?? '');
    return Builder(
      builder: (ctx) => Semantics(container: true, label: t.a11ySet(j + 1), child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onLongPress: locked
            ? null
            : () {
                HapticFeedback.mediumImpact();
                _kindSheet(ctx, exIdx, j, st.kind);
              },
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _setRowBody(gc, exIdx, j, st, repsOnly, locked, mode, list: list, tight: tight, prev: prev),
          for (var p = 0; p < st.parts.length; p++) _partRow(ctx, gc, exIdx, j, p, st, locked, mode, list: list),
        ]),
      )),
    );
  }

  int? _lighterAt(SessionExercise ex) {
    final at = ex.sets.lastIndexWhere((x) => x.done && x.counts);
    if (at < 0 || !fit.canGoLighter(ex.id, ex.sets[at])) return null;
    final resting = fit.restLighter;
    return resting != null && resting.set == at && identical(fit.session!.exercises[resting.ex], ex) ? null : at;
  }

  static String lighterWord(String id, bool again) => fit.isAssisted(id)
      ? (again ? t.moreHelpAgain : t.moreHelpPart)
      : (again ? t.wentLighterAgain : t.wentLighter);

  static String lighterInSet(String id, int n) => fit.isAssisted(id) ? t.moreHelpInSet(n) : t.wentLighterInSet(n);

  static String lighterAsk(int exIdx, int j) {
    final e = fit.session!.exercises[exIdx];
    final ask = fit.isAssisted(e.id)
        ? t.helpAsk(j + 1)
        : (e.sets[j].parts.isEmpty ? t.lighterAsk(j + 1) : t.lighterAskAgain(j + 1));
    return exIdx == fit.session!.currentIndex ? ask : '${t.catalogName(e.id, e.name)}: $ask';
  }

  Widget _lighterAction(GymColors gc, int exIdx, int j, {bool list = false}) {
    final label = lighterInSet(fit.session!.exercises[exIdx].id, j + 1);
    final color = list ? gc.textSecondary : gc.accent;
    return Semantics(
      button: true,
      label: label,
      hint: t.wentLighterInfo,
      excludeSemantics: true,
      child: Pressable(
        scale: 0.98,
        onTap: () {
          HapticFeedback.selectionClick();
          fit.goLighter(exIdx, j);
        },
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: list ? gc.bgRaised2 : Colors.transparent, borderRadius: BorderRadius.circular(12)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(PhosphorIconsBold.arrowBendDownRight, size: 13, color: color),
            const SizedBox(width: 6),
            Flexible(
              child: Text(label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(list ? 12 : 13, weight: FontWeight.w700, color: color, height: 1.1)),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _partRow(BuildContext context, GymColors gc, int exIdx, int j, int p, SessionSet st, bool locked, String mode,
      {bool list = false}) {
    final part = st.parts[p];
    final id = fit.session!.exercises[exIdx].id;
    final gap = _showsEffort(mode) ? _tightGap : _gap;
    Widget step(String value, VoidCallback dec, VoidCallback inc, double minW, void Function(BuildContext) edit) =>
        list ? _pillCell(gc, value, dec, inc, minW, onEdit: edit) : _miniStepper(gc, value, dec, inc, minW, onEdit: edit);
    return Semantics(
      container: true,
      label: t.partGroup(j + 1, p + 1),
      child: Container(
        margin: const EdgeInsets.only(bottom: 2),
        padding: EdgeInsets.symmetric(horizontal: list ? 8 : _rowPad),
        decoration: BoxDecoration(color: st.done ? gc.sageSoft : Colors.transparent, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          SizedBox(
            width: _numCol,
            child: list
                ? Icon(PhosphorIconsBold.arrowBendDownRight, size: 12, color: gc.textTertiary)
                : FitText(t.partThen, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
          ),
          if (list) ...[
            SizedBox(width: gap),
            Expanded(
              flex: _prevFlex,
              child: Center(child: FitText(t.partThen, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary))),
            ),
          ],
          SizedBox(width: gap),
          Expanded(
            flex: (list ? _cellFlex : 1) * (st.repsR != null ? 2 : 1),
            child: step(
              '${part.reps}',
              () => fit.setPart(exIdx, j, p, reps: part.reps - 1),
              () => fit.setPart(exIdx, j, p, reps: part.reps + 1),
              22,
              (context) => _ruler(
                context,
                title: st.repsR != null ? t.partEachSide : t.repsTitle,
                value: part.reps.toDouble(),
                max: 100,
                step: 1,
                majorEvery: 5,
                typeFirst: true,
                onSave: (v) => fit.setPart(exIdx, j, p, reps: v.round()),
              ),
            ),
          ),
          SizedBox(width: gap),
          Expanded(
            flex: list ? _cellFlex : 1,
            child: step(
              fit.weightValueFor(id, part.weight),
              () => fit.bumpPartWeight(exIdx, j, p, -1),
              () => fit.bumpPartWeight(exIdx, j, p, 1),
              26,
              (context) => _ruler(
                context,
                title: t.weightTitle(fit.unitsFor(id).toUpperCase()),
                value: fit.toShownFor(id, part.weight),
                max: fit.isLbFor(id) ? 1540 : 700,
                step: fit.rulerStepFor(id),
                majorEvery: 10,
                unit: fit.unitsFor(id),
                typedDecimals: true,
                typeFirst: true,
                onSave: (v) {
                  final kg = fit.fromShownFor(id, v);
                  fit.setPart(exIdx, j, p, kg: kg);
                  final got = st.parts.elementAtOrNull(p)?.weight ?? kg;
                  if ((got - kg).abs() < 0.01 || !context.mounted) return;
                  final most = ltr('${fit.weightValueFor(id, got)} ${fit.unitsFor(id)}');
                  showNotchToast(context, fit.isAssisted(id) ? t.partCappedHelp(most) : t.partCapped(most),
                      icon: PhosphorIconsRegular.info, accent: gc.accent);
                },
              ),
            ),
          ),
          if (_showsEffort(mode)) ...[
            SizedBox(width: gap),
            const SizedBox(width: _effortCol),
          ],
          SizedBox(width: gap),
          Semantics(
            button: true,
            label: t.removePart,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: locked
                  ? null
                  : () {
                      final undo = fit.removePart(exIdx, j, p);
                      if (undo == null) return;
                      HapticFeedback.selectionClick();
                      showNotchToast(context, t.partRemoved,
                          icon: PhosphorIconsFill.trash,
                          accent: gc.danger,
                          action: t.undo,
                          onTap: undo,
                          duration: const Duration(milliseconds: 3200));
                    },
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(PhosphorIconsRegular.x, size: 15, color: gc.textTertiary),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _setRowBody(GymColors gc, int exIdx, int j, SessionSet st, bool repsOnly, bool locked, String mode,
      {bool list = false, bool tight = false, LoggedSet? prev}) {
    final effort = _showsEffort(mode);
    final gap = effort ? _tightGap : _gap;
    final word = st.done ? fit.recordWord(exIdx, j) : null;
    final more = st.done || locked ? null : fit.closeToRecord(exIdx, j);
    final line = word != null ? recordText(word, st.weakReps) : (more == null ? null : t.recClose(more));
    return Container(
      margin: const EdgeInsets.only(bottom: 2),
      padding: EdgeInsets.symmetric(horizontal: list ? 8 : _rowPad, vertical: list || tight ? 4 : 8),
      decoration: BoxDecoration(
        color: st.done ? gc.sageSoft : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: _underRow(gc, line, word != null, Row(children: [
        SizedBox(
          width: _numCol,
          child: Builder(
            builder: (ctx) => Semantics(
              button: true,
              label: '${t.setNumber(j + 1)}, ${t.moreOptions}',
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: locked ? null : () => _kindSheet(ctx, exIdx, j, st.kind),
                child: SizedBox(height: 44, child: Center(child: _setBadge(gc, exIdx, j, st))),
              ),
            ),
          ),
        ),
        if (list) ...[
          SizedBox(width: gap),
          Expanded(flex: _prevFlex, child: _prevCell(gc, exIdx, j, prev, locked)),
        ],
        for (final cell in _cells(gc, exIdx, j, st, mode, repsOnly, list: list)) ...[
          SizedBox(width: gap),
          Expanded(flex: list ? _cellFlex : 1, child: cell),
        ],
        if (effort) ...[
          SizedBox(width: gap),
          SizedBox(width: _effortCol, child: _effortCell(gc, exIdx, j, st, mode, locked)),
        ],
        SizedBox(width: gap),
        if (list && !st.done && _holdable(exIdx, st))
          _holdCell(gc, exIdx, j)
        else
        Semantics(
          button: true,
          checked: st.done,
          label: t.markSet(j + 1),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => fit.tapSet(exIdx, j),
            child: SizedBox(
              width: 44,
              height: 44,
              child: Center(
                child: Stack(clipBehavior: Clip.none, children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: st.done ? gc.sage : Colors.transparent,
                      shape: BoxShape.circle,
                      border: Border.all(color: st.done || st.half ? gc.sage : gc.textTertiary, width: 2),
                    ),
                    child: st.done
                        ? Center(child: SvgPathIcon(Ic.checkBold, size: 14, color: Colors.white))
                        : st.half
                            ? Padding(
                                padding: const EdgeInsets.all(2),
                                child: ClipOval(
                                  child: FractionallySizedBox(
                                    alignment: AlignmentDirectional.centerStart,
                                    widthFactor: 0.5,
                                    child: ColoredBox(color: gc.sage),
                                  ),
                                ),
                              )
                            : null,
                  ),
                  if (fit.liveSetIsRecord(exIdx, j))
                    Positioned(top: -6, right: -8, child: RecordBadge(label: sentenceCase(t.personalRecord))),
                ]),
              ),
            ),
          ),
        ),
      ])),
    );
  }

  Widget _underRow(GymColors gc, String? line, bool record, Widget row) {
    if (line == null) return row;
    return Column(mainAxisSize: MainAxisSize.min, children: [
      row,
      Padding(
        padding: const EdgeInsets.only(top: 2, bottom: 4),
        child: Text(line,
            textAlign: TextAlign.center,
            style: AppTheme.f(11.5,
                weight: record ? FontWeight.w700 : FontWeight.w500, color: record ? gc.brass : gc.textSecondary)),
      ),
    ]);
  }

  Widget? _trendIcon(GymColors gc, int exIdx, int j) {
    final trend = fit.setTrend(exIdx, j);
    if (trend == null) return null;
    return Icon(
      trend > 0
          ? PhosphorIconsBold.arrowUp
          : trend < 0
              ? PhosphorIconsBold.arrowDown
              : PhosphorIconsBold.equals,
      size: 10,
      semanticLabel: trend > 0 ? t.trendUpSet : (trend < 0 ? t.trendDownSet : t.trendSameSet),
      color: trend > 0 ? gc.sage : (trend < 0 ? gc.textSecondary : gc.textTertiary),
    );
  }

  bool _asksEffort(SessionExercise ex, int j, String mode) {
    if (!fit.logRpe || mode == 'cardio') return false;
    final st = ex.sets[j];
    return st.done && st.counts && st.rpe == null && ex.sets.lastIndexWhere((x) => x.done) == j;
  }

  bool _showsEffort(String mode) => fit.logRpe && mode != 'cardio';

  Widget _effortCell(GymColors gc, int exIdx, int j, SessionSet st, String mode, bool locked) {
    final ex = fit.session?.exercises[exIdx];
    final waiting = ex != null && _asksEffort(ex, j, mode);
    final rpe = st.rpe;
    return Builder(
      builder: (ctx) => Semantics(
        button: true,
        label: fit.usesRir ? 'RIR' : 'RPE',
        value: rpe == null ? null : fmt(fit.usesRir ? 10 - rpe : rpe),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: locked ? null : () => _editEffort(ctx, exIdx, j, rpe),
          child: SizedBox(
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                height: 30,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: rpe == null ? Colors.transparent : gc.bgRaised2,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: waiting ? gc.ember : (rpe == null ? gc.border : Colors.transparent),
                    width: waiting ? 1.6 : 1,
                  ),
                ),
                child: Text(
                  rpe == null ? '–' : fmt(fit.usesRir ? 10 - rpe : rpe),
                  style: AppTheme.f(14,
                      weight: FontWeight.w700, color: rpe == null ? gc.textTertiary : gc.text),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _editEffort(BuildContext context, int exIdx, int j, double? rpe) async {
    final rir = fit.usesRir;
    final v = await askRuler(context,
        title: rir ? 'RIR' : 'RPE',
        value: rir ? 10 - (rpe ?? 8) : rpe ?? 8,
        min: rir ? 0 : 1,
        max: rir ? 9 : 10,
        step: 0.5,
        majorEvery: 2,
        format: (v) => fmt(v),
        hint: rir ? t.rirHint : t.rpeHint,
        clearLabel: rpe == null ? null : t.none);
    if (v == null) return;
    fit.setSessionRpe(exIdx, j, v.isNaN ? null : (rir ? 10 - v : v));
  }

  Widget _dashedAction(GymColors gc, String label, VoidCallback onTap) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(label,
                maxLines: 1,
                style: AppTheme.f(13,
                    weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
          ),
        ),
      );

  Widget _plateRow(BuildContext context, GymColors gc, SessionExercise ex) {
    final exercise = fit.exerciseById(ex.id);
    if (exercise == null || ex.sets.isEmpty) return const SizedBox.shrink();
    final next = ex.sets.firstWhere((s) => !s.done, orElse: () => ex.sets.last);
    final hint = fit.plateHint(exercise.equipment, next.weight, id: ex.id);
    if (hint == null) return const SizedBox.shrink();

    return Semantics(
      button: true,
      label: t.toolTitle('plate'),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => showPlateSheet(context, fit.toDisplayWeight(next.weight),
            startBar: fit.barFor(ex.id, equipment: exercise.equipment)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(_rowPad, 8, _rowPad, 0),
          child: Row(
            children: [
              Icon(PhosphorIconsRegular.circlesThree, size: 13, color: gc.textTertiary),
              const SizedBox(width: 7),
              Expanded(
                child: Text(t.platesPerSide(hint),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIconsRegular.caretRight, size: 12, color: gc.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  Color _kindColor(GymColors gc, SetKind kind) => setKindColor(gc, kind);

  Widget _setBadge(GymColors gc, int exIdx, int j, SessionSet st) {
    final sets = fit.session?.exercises[exIdx].sets ?? const <SessionSet>[];
    var working = 0;
    for (var i = 0; i <= j && i < sets.length; i++) {
      if (sets[i].counts) working++;
    }
    final tag = setKindTag(st.kind);
    final base = st.kind == SetKind.warmup
        ? tag
        : tag.isEmpty
            ? '$working'
            : '$working·$tag';
    final text = st.rpe == null || fit.logRpe ? base : '$base${fit.effortTag(st.rpe!)}';
    final trend = _trendIcon(gc, exIdx, j);
    final noted = st.note.trim().isNotEmpty;
    return Stack(clipBehavior: Clip.none, children: [
      Container(
        width: _numCol,
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 3),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(8)),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(text,
              maxLines: 1,
              softWrap: false,
              style: AppTheme.f(14, weight: FontWeight.w700, color: _kindColor(gc, st.kind))),
        ),
      ),
      if (trend != null) PositionedDirectional(end: -6, top: -5, child: trend),
      if (noted)
        PositionedDirectional(
            end: -6, bottom: -5, child: Icon(PhosphorIconsFill.notePencil, size: 10, color: gc.accent)),
    ]);
  }

  Widget _setRestRow(BuildContext context, GymColors gc, int exIdx, int j, int? own, VoidCallback changed) {
    final normal = fit.normalRestAfter(exIdx, j);
    final value = own == null ? null : (own == 0 ? t.noRestTimer : clockLabel(own));
    Future<void> pick() async {
      final start = own ?? (normal > 0 ? normal : 90);
      final v = await askRuler(context,
          title: t.restAfterThisSet,
          value: ((start / 5).round() * 5).clamp(5, 900).toDouble(),
          min: 5,
          max: 900,
          step: 5,
          majorEvery: 6,
          format: (v) => clockLabel(v.round()),
          tickLabel: (v) => clockLabel(v.round()),
          clearLabel: t.noRestTimer);
      if (v == null) return;
      fit.setSetRest(exIdx, j, v.isNaN ? 0 : v.round());
      changed();
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(PhosphorIconsRegular.timer, size: 17, color: own == null ? gc.textSecondary : gc.accent),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.restAfterThisSet, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
            const SizedBox(height: 1),
            Text(
                own == null
                    ? t.restUsual(normal > 0 ? clockLabel(normal) : t.noRestTimer)
                    : t.restJustToday,
                style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
          ]),
        ),
        if (own != null)
          IconButton(
            tooltip: t.restUseUsual,
            visualDensity: VisualDensity.compact,
            onPressed: () {
              HapticFeedback.selectionClick();
              fit.setSetRest(exIdx, j, null);
              changed();
            },
            icon: Icon(PhosphorIconsBold.arrowCounterClockwise, size: 14, color: gc.textSecondary),
          ),
        Pressable(
          scale: 0.94,
          onTap: pick,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: own == null ? gc.bgRaised : gc.accentSoft,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(value ?? t.restChange,
                style: AppTheme.f(12.5, weight: FontWeight.w700, color: own == null ? gc.text : gc.accent)),
          ),
        ),
      ]),
    );
  }

  Future<void> _kindSheet(BuildContext context, int exIdx, int j, SetKind current) async {
    final gc = context.gc;
    await showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) {
          final live = fit.session?.exercises[exIdx].sets[j];
          final kindNow = live?.kind ?? current;
          return Container(
            padding: sheetPad(sheet),
            decoration: sheetDecoration(gc),
            child: SheetScroll(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SheetHandle(),
                  const SizedBox(height: 16),
                  SheetTitle(t.setNumber(j + 1),
                      subtitle: switch (fit.session?.exercises[exIdx]) { final e? => t.catalogName(e.id, e.name), _ => null }),
                  const SizedBox(height: 14),
                  OptionGroup([
                    if (live != null && fit.canGoLighter(fit.session!.exercises[exIdx].id, live))
                      OptionItem(lighterWord(fit.session!.exercises[exIdx].id, live.parts.isNotEmpty),
                          icon: PhosphorIconsRegular.arrowBendDownRight, detail: t.wentLighterInfo, onTap: () {
                        Navigator.of(sheet).pop();
                        fit.goLighter(exIdx, j);
                      }),
                    OptionItem(t.deleteSet, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
                      Navigator.of(sheet).pop();
                      _deleteSet(context, exIdx, j);
                    }),
                    OptionItem(t.setCopy, icon: PhosphorIconsRegular.copy, onTap: () {
                      Navigator.of(sheet).pop();
                      _duplicateSet(context, exIdx, j);
                    }),
                  ]),
                  const SizedBox(height: 14),
                  SetKindOptions(
                    current: kindNow,
                    onPick: (kind) => setSheet(() => fit.setSetKind(exIdx, j, kind)),
                  ),
                  const SizedBox(height: 14),
                  _setRestRow(sheet, gc, exIdx, j, live?.rest, () => setSheet(() {})),
                  const SizedBox(height: 18),
                  SetNoteField(
                    initial: live?.note ?? '',
                    last: fit.previousSet(fit.session?.exercises[exIdx].id ?? '', j)?.note,
                    onChanged: (v) => fit.setSetNote(exIdx, j, v),
                  ),
                  const SizedBox(height: 18),
                  PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  Widget _miniStepper(
    GymColors gc,
    String value,
    VoidCallback dec,
    VoidCallback inc,
    double minW, {
    required void Function(BuildContext) onEdit,
    bool big = false,
    String? what,
  }) {
    Widget b(String g, String semantic, VoidCallback t) => Semantics(
          button: true,
          label: semantic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: t,
            child: SizedBox(
              width: 34,
              height: 44,
              child: Center(
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(8)),
                  alignment: Alignment.center,
                  child: Text(g, style: TextStyle(color: gc.text, fontSize: 17, height: 1)),
                ),
              ),
            ),
          ),
        );
    return Builder(
      builder: (context) => FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            b('–', what == null ? t.decrease : t.stepLess(what), dec),
            const SizedBox(width: 3),
            GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onEdit(context),
            child: Container(
              constraints: BoxConstraints(minWidth: minW),
              padding: const EdgeInsets.symmetric(vertical: 4),
              alignment: Alignment.center,
              child: RollingText(value,
                  style: AppTheme.f(big ? 19 : 15, weight: big ? FontWeight.w800 : FontWeight.w700, color: gc.text)),
            ),
          ),
          const SizedBox(width: 3),
          b('+', what == null ? t.increase : t.stepMore(what), inc),
        ],
        ),
      ),
    );
  }

  Future<void> _ruler(
    BuildContext context, {
    required String title,
    required double value,
    required double max,
    required double step,
    required void Function(double) onSave,
    int majorEvery = 10,
    String unit = '',
    String Function(double)? format,
    bool typedDecimals = false,
    bool typeFirst = false,
    List<RulerUnit> units = const [],
    ValueChanged<String>? onUnit,
  }) async {
    final v = await askRuler(context,
        units: units,
        onUnit: onUnit,
        title: title,
        value: value,
        min: 0,
        max: max,
        step: step,
        unit: unit,
        majorEvery: majorEvery,
        format: format,
        tickLabel: format,
        typedDecimals: typedDecimals,
        typeFirst: typeFirst);
    if (v != null) onSave(v);
  }

  Widget _ticking(Widget Function() build) =>
      ValueListenableBuilder<int>(valueListenable: fit.clock, builder: (_, _, _) => build());

  Future<void> _editRest(BuildContext context, WorkoutSession s) async {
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

  Widget _mainAction(BuildContext context, GymColors gc, WorkoutSession s, SessionExercise? ex, int exIdx, bool locked) {
    PrimaryButton button(String label, VoidCallback action, {List<IconPath>? icon}) =>
        PrimaryButton(label: label, icon: icon, height: 54, onTap: () => fit.tapMain(action));
    Widget finish() => _guard(locked, button(t.finishSession, () => askFinishWorkout(context)));

    if (s.manual) {
      final open = fit.openExercises;
      if (open.isEmpty) return finish();
      if (open.contains(exIdx)) return button(t.exerciseDone, () => fit.doneExercise(exIdx));
      return button(t.nextExercise, () => fit.goToExercise(open.firstWhere((i) => i > exIdx, orElse: () => open.first)));
    }
    final pending = ex == null ? -1 : ex.sets.indexWhere((st) => !st.done);
    if (pending >= 0 && ex != null) {
      final st = ex.sets[pending];
      final byTime = fit.runsClock(ex.id) && (st.sec ?? 30) > 0;
      final byRep = !byTime && fit.repHolds(ex.id) && st.counts && st.reps > 0;
      if ((byTime || byRep) && fit.holding && fit.holdEx == exIdx) {
        return _ticking(() => button(
            fit.holdPaused
                ? t.finishHoldNow
                : byRep
                    ? '${t.stopLabel} · ${fit.holdRepLabel ?? ''}'
                    : fit.holdOvertime
                        ? '${t.stopLabel} · +${durationLabel(fit.holdExtra)}'
                        : '${t.stopLabel} · ${durationLabel(fit.holdRemaining ?? 0)}',
            fit.holdPaused ? fit.completeHold : fit.stopHold));
      }
      if (byTime) return button(t.startHold(fit.holdLength(ex, st.sec ?? 30)), () => fit.startHoldAt(exIdx, pending), icon: Ic.play);
      if (byRep) {
        return button(t.startRepHold(st.reps, fit.repHoldFor(ex.id)), () => fit.startRepHoldAt(exIdx, pending), icon: Ic.play);
      }
      return button(t.setDone, () => fit.toggleSetAt(exIdx, pending));
    }
    if (fit.pendingAfter(exIdx) != null) return button(t.nextExercise, fit.goNextPending);
    return finish();
  }

  Widget _textAction(GymColors gc, String label, VoidCallback onTap) => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Text(label,
                textAlign: TextAlign.center,
                style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
          ),
        ),
      );

  Widget _circleBtn(GymColors gc, List<IconPath> icon, String label, VoidCallback onTap, {bool enabled = true}) {
    return Semantics(
      button: true,
      label: titleCase(label),
      enabled: enabled,
      child: GestureDetector(
        onTap: enabled ? onTap : null,
        child: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: enabled ? gc.bgRaised : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: SvgPathIcon(icon, size: 18, color: enabled ? gc.text : gc.textTertiary),
          ),
        ),
      ),
    );
  }

  Widget _nothingSaved(GymColors gc) => Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SoftCard(
            radius: 16,
            padding: const EdgeInsets.all(22),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.nothingSavedTag,
                  style: AppTheme.f(11, weight: FontWeight.w700, color: gc.brass, letterSpacing: 1.4)),
              const SizedBox(height: 8),
              Text(t.nothingSavedTitle,
                  style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.08)),
              const SizedBox(height: 8),
              Text(t.nothingSavedBody,
                  style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            ]),
          ),
          const SizedBox(height: 18),
          PrimaryButton(label: t.keepTraining, onTap: fit.continueSession),
          const SizedBox(height: 6),
          Center(child: LinkButton(t.finishAskLeave, onTap: fit.discardSession)),
        ]),
      );

  Widget _complete(BuildContext context, GymColors gc) {
    final prs = fit.gamification ? fit.summaryPrs : 0;
    final streak = fit.streakWeeks ? 0 : fit.currentStreak;
    final goalHit = fit.goalPct >= 100;
    final vsLast = fit.beatLift ? null : fit.summaryVsLast;
    final vol = fit.summaryVolumeKg;
    final sets = fit.session?.summarySets ?? 0;
    final next = fit.nextRoutineToday;

    return _Celebrate(
      active: sets > 0 && fit.gamification,
      child: Padding(
        padding: const EdgeInsets.only(top: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Rise(index: 0, child: _finishHero(context, gc, prs: prs, streak: streak, goalHit: goalHit)),
            const SizedBox(height: 18),
            Rise(
              index: 1,
              child: IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Expanded(child: _sumCard(gc, t.duration, fit.summaryDurationLabel)),
                const SizedBox(width: 10),
                Expanded(child: _countUp(sets.toDouble(), (v) => _sumCard(gc, t.setsCaps, '${v.round()}'))),
                const SizedBox(width: 10),
                Expanded(child: _countUp(vol, (v) => _sumCard(gc, t.totalLifted, fit.liftedLabel(v.roundToDouble())))),
              ])),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: fit.forgotEndAt == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Rise(index: 2, child: _forgotCard(gc, fit.forgotEndAt!)),
                    ),
            ),
            if (fit.session?.autoEnded == true) ...[
              const SizedBox(height: 10),
              Rise(index: 2, child: _autoEndedNote(gc, fit.session!.lastDoneAt ?? fit.filedSession?.date ?? DateTime.now())),
            ],
            if (fit.beatLift && fit.summaryBeat != null && fit.filedSession != null) ...[
              const SizedBox(height: 10),
              Rise(index: 2, child: BeatTotalCard(fit.summaryBeat!)),
            ],
            if (fit.filedSession case final filed?) ReachedGoals(filed),
            if ((vsLast != null && prs == 0) || fit.summaryFirstTime) ...[
              const SizedBox(height: 10),
              Rise(
                index: 2,
                child: vsLast != null && prs == 0 ? _vsLastCard(gc, vsLast) : _firstTimeCard(gc),
              ),
            ],
            if (prs > 0 && fit.summaryRecords.isNotEmpty) ...[
              const SizedBox(height: 10),
              Rise(index: 2, child: _recordsCard(context, gc, fit.summaryRecords)),
            ],
            AnimatedSize(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: fit.summaryLevelUp == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Rise(index: 3, child: _levelUpCard(context, gc, fit.summaryLevelUp!)),
                    ),
            ),
            if (fit.filedSession != null && fit.isCardioSession(fit.filedSession!)) ...[
              const SizedBox(height: 10),
              Rise(index: 3, child: SessionFeelCard(fit.filedSession!)),
            ],
            if (fit.askCheckIn && fit.filedSession != null) ...[
              const SizedBox(height: 10),
              Rise(index: 3, child: CheckInCard(fit.filedSession!)),
            ],
            if (fit.tuneTargets.isNotEmpty) ...[
              const SizedBox(height: 10),
              Rise(index: 3, child: _TuneCard(fit.tuneTargets)),
            ],
            if (fit.sessionExtras.isNotEmpty || identical(_extrasFor, fit.session)) ...[
              const SizedBox(height: 10),
              const Rise(index: 3, child: _ExtrasCard()),
            ],
            const Rise(index: 3, child: PartNextCard()),
            if (fit.filedSession case final filed?) ...[
              const SizedBox(height: 10),
              Rise(index: 3, child: SessionPhotos(filed)),
            ],
            if (fit.filedSession case final filed? when fit.session?.manual != true) ...[
              const SizedBox(height: 10),
              Rise(index: 3, child: MobilityRow(fit.workOf([filed]), warm: false)),
            ],
            if (next != null) ...[
              const SizedBox(height: 18),
              Rise(index: 3, child: _nextRoutineCard(gc, next)),
            ],
            const SizedBox(height: 18),
            Rise(
              index: 3,
              child: Row(children: [
                Expanded(
                  child: next == null
                      ? PrimaryButton(label: t.done, onTap: fit.saveAndExit)
                      : PrimaryButton(label: t.done, bg: gc.bgRaised, fg: gc.text, onTap: fit.saveAndExit),
                ),
                const SizedBox(width: 10),
                Semantics(
                  button: true,
                  label: t.share,
                  child: GestureDetector(
                    onTap: () => showShareSheet(context, initial: ShareKind.streak),
                    child: Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(color: gc.bgRaised, shape: BoxShape.circle),
                      child: Icon(PhosphorIconsRegular.shareNetwork, size: 20, color: gc.text),
                    ),
                  ),
                ),
              ]),
            ),
            if (fit.sessionRoutine != null && fit.sessionEditedRoutine) ...[
              const SizedBox(height: 10),
              Rise(
                index: 4,
                child: GhostButton(
                  label: t.saveToRoutine,
                  icon: PhosphorIconsRegular.listChecks,
                  highlight: true,
                  onTap: () => _saveRoutine(context),
                ),
              ),
            ],
            const SizedBox(height: 10),
            Rise(
              index: 4,
              child: GhostButton(
                label: t.keepTraining,
                icon: PhosphorIconsRegular.arrowCounterClockwise,
                onTap: fit.continueSession,
              ),
            ),
            if (sets > 0 && fit.sessions.isNotEmpty) ...[
              const SizedBox(height: 10),
              Rise(
                index: 5,
                child: GhostButton(
                  label: t.stickerOpen,
                  icon: PhosphorIconsRegular.imageSquare,
                  onTap: () => showStickerEditor(context, fit.sessions.last, prs: prs),
                ),
              ),
            ],
            if (fit.sessionRoutine == null) ...[
              const SizedBox(height: 10),
              Rise(
                index: 6,
                child: GhostButton(
                  label: t.saveAsRoutine,
                  icon: PhosphorIconsRegular.listChecks,
                  onTap: () => _saveRoutine(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _nextRoutineCard(GymColors gc, Routine next) {
    final today = fit.routinesOn(todayDate());
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      decoration: BoxDecoration(
        color: gc.bgRaised,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: gc.accent.withValues(alpha: 0.35), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.nextToday.toUpperCase(),
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.accent, letterSpacing: 1.4)),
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
          PrimaryButton(label: t.startWorkout, icon: Ic.play, height: 52, onTap: fit.startNextRoutine),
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
        duration: const Duration(milliseconds: 1100),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => builder(v),
      );

  Widget _finishHero(BuildContext context, GymColors gc,
      {required int prs, required int streak, required bool goalHit}) {
    final filed = fit.sessionRoutine == null ? fit.filedSession : null;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: kTrack,

          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: TrackLanes(progress: fit.goalPct / 100)),
            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Text(t.sessionComplete.toUpperCase(),
                        style: AppTheme.f(11, weight: FontWeight.w600, color: kBib, letterSpacing: 1.4)),
                    if (prs > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration:
                            BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(100)),
                        child: Text(t.prCount(prs),
                            style: AppTheme.f(10, weight: FontWeight.w700, color: kInk)),
                      ),
                    ],
                  ]),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 210),
                    child: Text(t.finishHeadline(prs: prs, streak: streak, goalHit: goalHit, first: fit.totalSessions <= 1),
                        style: AppTheme.f(28, weight: FontWeight.w800, color: Colors.white, height: 1.05)),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 230),
                    child: Text(t.finishBody(prs: prs, streak: streak, goalHit: goalHit),
                        style: AppTheme.f(13, weight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.85), height: 1.35)),
                  ),
                  if (filed != null) ...[
                    const SizedBox(height: 14),
                    _namePill(context, gc, filed),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _namePill(BuildContext context, GymColors gc, LoggedSession filed) {
    final name = filed.name;
    return Semantics(
      button: true,
      label: t.sessionName,
      child: GestureDetector(
        onTap: () async {
          final v = await askText(context, title: t.sessionName, initial: name ?? '', hint: t.sessionNameHint);
          if (v != null) fit.renameSession(filed, v);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 230),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: name == null ? gc.bgRaised2 : gc.accentSoft,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(PhosphorIconsRegular.pencilSimple, size: 13, color: name == null ? gc.textSecondary : gc.accent),
              const SizedBox(width: 6),
              Flexible(
                child: Text(name ?? t.nameWorkout,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12.5,
                        weight: FontWeight.w700, color: name == null ? gc.textSecondary : gc.accent)),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _vsLastCard(GymColors gc, int pct) {
    final up = pct >= 0;
    return SoftCard(
      radius: 12,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        SvgPathIcon(Ic.trendUp, size: 16, color: up ? gc.sage : gc.textTertiary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(pct == 0 ? t.sameAsLast : t.vsLastTime,
              style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
        ),
        if (pct != 0)
          Text('${up ? '+' : ''}$pct%',
              style: AppTheme.f(16, weight: FontWeight.w700, color: up ? gc.sage : gc.textSecondary)),
      ]),
    );
  }

  Widget _autoEndedNote(GymColors gc, DateTime at) => SoftCard(
        radius: 14,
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
      radius: 16,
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
      radius: 16,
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

  Widget _recordsCard(BuildContext context, GymColors gc, List<(LoggedExercise, LoggedSet)> records) {
    const shown = 5;
    Widget row((LoggedExercise, LoggedSet) r) {
      final (e, st) = r;
      final ex = fit.exerciseById(e.id);
      return Semantics(
        button: ex != null,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: ex == null ? null : () => showExercisePreview(context, ex),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Expanded(
                child: Text(t.catalogName(e.id, e.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
              ),
              const SizedBox(width: 12),
              Ltr(
                child: Text(fit.loggedSetLabel(fit.bestPiece(e.id, st), id: e.id),
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent)),
              ),
            ]),
          ),
        ),
      );
    }

    return SoftCard(
      radius: 12,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(PhosphorIconsRegular.trophy, size: 16, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(t.reportRecords.toUpperCase(),
                style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
          ),
          if (records.length > shown)
            Text('+${records.length - shown}',
                style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary)),
        ]),
        const SizedBox(height: 6),
        for (final r in records.take(shown)) row(r),
      ]),
    );
  }

  Widget _firstTimeCard(GymColors gc) {
    return SoftCard(
      radius: 12,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(children: [
        SvgPathIcon(Ic.flame, size: 16, color: gc.accent),
        const SizedBox(width: 12),
        Expanded(child: Text(t.firstTime, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary))),
      ]),
    );
  }

  Widget _sumCard(GymColors gc, String label, String value) {
    return SoftCard(
      radius: 12,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FitText(label,
              style: AppTheme.f(10, weight: FontWeight.w600, color: gc.textSecondary, letterSpacing: 0.4)),
          const SizedBox(height: 4),
          FitText(value, style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text)),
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
                        Text(q.isEmpty ? t.suggested.toUpperCase() : t.results.toUpperCase(),
                            style: AppTheme.f(11,
                                weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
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
                        for (final ex in list) _addRow(sheetCtx, gc, ex),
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
    t.equipment(ex.equipment),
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
            GestureDetector(
              onTap: () => showExercisePreview(sheetCtx, ex),
              child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 10)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exerciseName(ex),
                      maxLines: 1,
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
            GestureDetector(
              onTap: () => showExercisePreview(sheetCtx, ex),
              child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 10)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exerciseName(ex),
                      maxLines: 1,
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
  const _CardScroll({super.key, required this.index, required this.fresh, required this.builder});

  final int index;
  final bool fresh;
  final Widget Function(BuildContext context, bool warm, double room) builder;

  @override
  State<_CardScroll> createState() => _CardScrollState();
}

class _CardScrollState extends State<_CardScroll> {
  final _scroll = ScrollController();
  late bool _warm = widget.fresh;
  double _room = 0;
  Widget? _page;
  Size? _screen;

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
    _warm = widget.fresh;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients || _scroll.offset <= 0) return;
      MediaQuery.disableAnimationsOf(context)
          ? _scroll.jumpTo(0)
          : _scroll.animateTo(0, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        _room = math.max(_room, box.maxHeight);
        if (fit.sessionOpen) _page = widget.builder(context, _warm, _room);
        return SingleChildScrollView(
          controller: _scroll,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          child: _page,
        );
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
    final gc = context.gc;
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
                padding: const EdgeInsets.fromLTRB(6, 6, 14, 6),
                decoration: BoxDecoration(
                  color: gc.emberSoft,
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
                          color: gc.ember,
                          backgroundColor: gc.ember.withValues(alpha: 0.15),
                        ),
                      ),
                      Icon(PhosphorIconsFill.fingerprint, size: 14, color: gc.ember),
                    ]),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      t.holdToUnlock,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12, weight: FontWeight.w800, color: gc.ember),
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
      radius: 16,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.tuneTitle.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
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
      radius: 16,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.newInWorkout.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.brass, letterSpacing: 1.4)),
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
