import 'dart:math' as math;

import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../models/muscle_parts.dart';
import '../models/exercise.dart';
import '../models/split.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/part_filter.dart';
import '../widgets/body_map.dart';
import '../widgets/exercise_media.dart';
import '../widgets/exercise_preview.dart';
import '../widgets/svg_icon.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/part_hints.dart';
import '../widgets/split_names.dart';
import '../theme/ground_tone.dart';
import '../widgets/lift_done.dart' show WorkedBody;
import '../widgets/look/ground.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/ui_kit.dart';
import 'exercises_screen.dart' show showCreateExerciseSheet;

class TrainScreen extends StatefulWidget {
  const TrainScreen({super.key});

  @override
  State<TrainScreen> createState() => _TrainScreenState();
}

class _TrainScreenState extends State<TrainScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _q = '';
  String? _gear;
  String? _muscle;
  MusclePart? _part;
  final FocusNode _searchFocus = FocusNode();

  void _clearSearch() {
    _searchCtrl.clear();
    setState(() => _q = '');
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final asking = fit.askTrained;
    final first = fit.trainKind == 'first';
    final review = fit.trainStep == 'review' && !asking;
    const tone = GroundTone.tartan;
    final day = fit.logDay;
    final done = math.min(TrainingState.firstWorkouts, fit.liftCount + 1);
    final (String? small, String title, String? sub) = asking
        ? (null, t.trainedTitle, t.trainedSub)
        : first && review
            ? (t.firstPlanDone(done), t.firstPlanTitle, t.firstPlanBody(fit.pickSeed.length))
            : review
                ? (sentenceCase(t.step2), sentenceCase(t.buildSession), null)
                : (sentenceCase(t.step1), sentenceCase(t.chooseFocus), null);
    final body = review && WorkedBody.shows([...fit.sessionPicks]) && !lookBig(context) ? WorkedBody([...fit.sessionPicks], height: 118) : null;
    final back = review && !first;
    return Ground(
      key: ValueKey(asking ? 'ask' : fit.trainStep),
      tone: tone,
      pinned: title,
      bar: review ? MediaQuery.removePadding(context: context, removeBottom: true, child: _startBar(context, gc)) : null,
      top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          GroundButton(
              tone: tone,
              label: MaterialLocalizations.of(context).closeButtonLabel,
              icon: PhosphorIconsBold.x,
              onTap: fit.closeTrain),
          const SizedBox(width: 10),
          Expanded(child: Text(titleCase(t.train), style: AppTheme.f(18, weight: FontWeight.w700, color: Colors.white))),
          if (back)
            GroundButton(
                tone: tone,
                label: MaterialLocalizations.of(context).backButtonTooltip,
                icon: PhosphorIconsBold.caretLeft,
                text: t.trainMuscles,
                onTap: fit.trainBack),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (small != null) Text(small, style: AppTheme.f(14, weight: FontWeight.w600, color: kTartanSoft, height: 1.3)),
              const SizedBox(height: 2),
              DisplayScale(child: FitTitle(title, lines: 3, style: AppTheme.d(27, weight: FontWeight.w800, color: Colors.white, height: 1.1))),
              if (sub != null) ...[
                const SizedBox(height: 7),
                Text(sub, style: AppTheme.f(15, weight: FontWeight.w500, color: kTartanSoft, height: 1.35)),
              ],
              if (day != null) ...[
                const SizedBox(height: 10),
                Row(children: [
                  const Icon(PhosphorIconsRegular.calendarCheck, size: 20, color: kBib),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(t.trainLogging(t.longDate(day)),
                        style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.25)),
                  ),
                ]),
              ],
            ]),
          ),
          if (body != null) ...[const SizedBox(width: 10), body],
        ]),
      ]),
      sheet: asking ? _trainedAsk(gc) : first && review ? _firstPlan(context, gc) : review ? _review(context, gc) : _select(context, gc),
    );
  }

  Widget _trainedAsk(GymColors gc) {
    OptionItem answer(String id, String label, String detail, IconData icon) => OptionItem(label,
        icon: icon,
        detail: detail,
        trailing: Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
        onTap: () => fit.answerTrained(id));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OptionGroup([
        answer('never', t.trainedNever, t.trainedNeverSub, PhosphorIconsRegular.plant),
        answer('bit', t.trainedBit, t.trainedBitSub, PhosphorIconsRegular.personSimpleRun),
        answer('regular', t.trainedRegular, t.trainedRegularSub, PhosphorIconsRegular.barbell),
      ]),
    ]);
  }

  Widget _firstPlan(BuildContext context, GymColors gc) {
    final moves = [for (final id in fit.pickSeed) ?fit.exerciseById(id)];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final ex in moves) ...[
        _firstMove(context, gc, ex),
        const SizedBox(height: 10),
      ],
      Center(child: LinkButton(t.firstPlanNormal, onTap: fit.showNormalPlan)),
    ]);
  }

  Widget _firstMove(BuildContext context, GymColors gc, Exercise ex) {
    void how() => showExercisePreview(context, ex);
    return Semantics(
      button: true,
      label: '${exerciseName(ex)}, ${t.howToDoIt}',
      excludeSemantics: true,
      child: Pressable(
        scale: 0.98,
        onTap: how,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            SizedBox(width: 64, child: ExerciseMedia(ex: ex, height: 64, radius: 12, bordered: false)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(exerciseName(ex), style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text, height: 1.2)),
                const SizedBox(height: 3),
                Text(_pickLine(ex), style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                const SizedBox(height: 5),
                Row(children: [
                  Icon(PhosphorIconsRegular.personSimpleTaiChi, size: 14, color: gc.accent),
                  const SizedBox(width: 6),
                  Flexible(
                      child: FitText(t.howToDoIt, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent))),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _startBar(BuildContext context, GymColors gc) {
    final n = fit.sessionPicks.length;
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PartPlanLine(padding: EdgeInsets.only(bottom: 10)),
      GoButton(
        label: n == 0 ? sentenceCase(t.pickAnExercise) : '${sentenceCase(t.startCount(n))} · ${t.pdfMinutes(fit.trainMinutes).replaceAll(' ', '\u00a0')}',
        height: 58,
        onTap: n == 0 ? null : fit.startSession,
      ),
    ]);
  }

  Widget _select(BuildContext context, GymColors gc) {
    final hasSel = fit.selectedMuscles.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            label: t.trainBody,
            child: BodyMap(
            selected: fit.selectedMuscles.toSet(),
            onToggle: fit.toggleMuscle,
          )),
        ),
        const SizedBox(height: 6),
        Text(t.tapMuscles,
            textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
        const SizedBox(height: 14),
        Container(
          constraints: const BoxConstraints(minHeight: 38),
          alignment: Alignment.centerLeft,
          child: hasSel
              ? Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final id in fit.selectedMuscles) _chip(gc, id)],
                )
              : const SizedBox.shrink(),
        ),
        const SizedBox(height: 18),
        GoButton(label: sentenceCase(t.continueBtn), onTap: hasSel ? fit.trainContinue : null),
        const SizedBox(height: 26),
        Text(t.orStartWith, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
              child: _kindCard(gc, 'warmup', PhosphorIconsRegular.fire, t.warmupFocus, t.warmupFocusHint),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _kindCard(gc, 'cardio', PhosphorIconsRegular.heartbeat, t.cardioFocus, t.cardioFocusHint),
            ),
          ]),
        ),
      ],
    );
  }

  Widget _kindCard(GymColors gc, String kind, IconData icon, String title, String hint) => Pressable(
        onTap: () => fit.startKindWorkout(kind),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(12)),
              child: Icon(icon, size: 19, color: gc.accent),
            ),
            const SizedBox(height: 14),
            Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            const SizedBox(height: 3),
            Text(hint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      );

  Widget _chip(GymColors gc, String id) {
    return Semantics(
      button: true,
      label: t.trainRemove(t.muscle(id)),
      excludeSemantics: true,
      child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => fit.toggleMuscle(id),
      child: Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: gc.emberSoft, borderRadius: BorderRadius.circular(12)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(t.muscle(id), style: AppTheme.f(13, weight: FontWeight.w600, color: gc.ember)),
        const SizedBox(width: 6),
        SvgPathIcon(Ic.closeThin, size: 13, color: gc.ember),
      ]),
    )));
  }

  Widget _review(BuildContext context, GymColors gc) {
    final searching = _q.trim().isNotEmpty;
    final planning = fit.trainKind == null && fit.selectedMuscles.isNotEmpty;
    final mine = planning && fit.pickMode == 'usual';

    final all = searching ? fit.trainSearchResults(_q) : fit.reviewExercises();
    final focus = searching || fit.trainKind != null ? const <String>[] : fit.selectedMuscles;
    bool hits(Exercise e, String m) => e.primary == m || e.secondary.contains(m);
    final musclesHere = focus.length > 1 ? [for (final m in focus) if (all.any((e) => hits(e, m))) m] : const <String>[];
    final muscle = musclesHere.contains(_muscle) ? _muscle : null;
    final targets = muscle == null ? focus : [muscle];
    final inMuscle = muscle == null ? all : all.where((e) => hits(e, muscle)).toList();
    final parts = targets.length == 1
        ? [for (final p in fit.partsIn(targets)) if (inMuscle.any((e) => fit.mainForPart(e, p))) p]
        : const <MusclePart>[];
    final part = parts.length > 1 && parts.contains(_part) ? _part : null;
    final here = part == null ? inMuscle : inMuscle.where((e) => fit.trainsPart(e, part)).toList();
    final gearHere = <String>[
      for (final e in kFilterEquipment)
        if (here.any((x) => x.equipment == e)) e,
    ];
    final gear = gearHere.contains(_gear) ? _gear : null;
    bool geared(Exercise e) => gear == null || e.equipment == gear;
    final exercises = here.where(geared).toList();
    bool side(Exercise e) => part != null ? !fit.mainForPart(e, part) : !targets.contains(e.primary) && e.secondary.any(targets.contains);
    final chosen = planning && !searching && fit.pickMode == 'empty'
        ? [for (final id in fit.sessionPicks) ?fit.exerciseById(id)]
        : const <Exercise>[];
    final seeded = searching ? const <Exercise>[] : (mine ? all : exercises).where((e) => fit.pickSeed.contains(e.id)).toList();
    final rest = searching ? exercises : exercises.where((e) => !fit.pickSeed.contains(e.id) && !chosen.contains(e)).toList();
    final plain = rest.where((e) => !side(e)).toList();
    final before = planning && !searching ? fit.doneFirst(plain).where((e) => fit.didBefore(e.id)).toList() : const <Exercise>[];
    final others = plain.where((e) => !before.contains(e)).toList();
    final secondary = planning && !searching ? fit.doneFirst(rest.where(side)) : rest.where(side).toList();
    final filters = <Widget>[
      if (musclesHere.length > 1) ...[
        SingleChildScrollView(
          key: const PageStorageKey('h-train_screen-muscles'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(children: [
            for (final m in musclesHere)
              _gearChip(gc, t.muscle(m), muscle == m, () => _muscle = muscle == m ? null : m),
          ]),
        ),
        const SizedBox(height: 8),
      ],
      if (parts.length > 1) ...[
        PartFilter(
          parts: parts,
          picked: part,
          onPick: (p) => setState(() => _part = part == p ? null : p),
        ),
        const SizedBox(height: 8),
      ],
      if (gearHere.length > 1) ...[
        SingleChildScrollView(
          key: const PageStorageKey('h-train_screen-232'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          child: Row(children: [
            _gearChip(gc, t.allExercisesShort, gear == null, () => _gear = null),
            for (final e in gearHere) _gearChip(gc, t.equipment(e), gear == e, () => _gear = e),
          ]),
        ),
        const SizedBox(height: 14),
      ] else if (musclesHere.length > 1 || parts.length > 1)
        const SizedBox(height: 6),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (planning) ..._choice(gc),
        if (fit.timedPlan) ...[
          _timeRow(gc),
          const SizedBox(height: 12),
        ],
        _searchRow(context, gc),
        const SizedBox(height: 12),
        if (chosen.isNotEmpty) ...[
          _sectionLabel(gc, t.usualPicked),
          for (final ex in chosen) ...[
            _pickRow(context, gc, ex),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
        ],
        if (mine && !searching) ...[
          for (final ex in seeded) ...[
            _pickRow(context, gc, ex, swap: true),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 6),
        ],
        ...filters,
        if (!searching && all.isNotEmpty && (fit.trainKind != null || fit.timedPlan)) ...[
          Text(fit.trainKind == 'cardio' && fit.pickSeed.isEmpty ? t.cardioPickHint : t.pickedHint(all.length),
              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
          const SizedBox(height: 12),
        ],
        if (exercises.isEmpty && !(mine && seeded.isNotEmpty && !searching))
          _emptyReview(context, gc, searching)
        else ...[
          if (seeded.isNotEmpty && !mine) ...[
            if (fit.timedPlan) _suggestedHeader(gc) else _sectionLabel(gc, t.suggestedPicks),
            for (final ex in seeded) ...[
              _pickRow(context, gc, ex, swap: fit.timedPlan),
              const SizedBox(height: 10),
            ],
            if (before.isNotEmpty || others.isNotEmpty) const SizedBox(height: 10),
          ],
          if (before.isNotEmpty) ...[
            _sectionLabel(gc, t.usualBefore),
            for (final ex in before) ...[
              _pickRow(context, gc, ex),
              const SizedBox(height: 10),
            ],
            if (others.isNotEmpty) const SizedBox(height: 10),
          ],
          if (others.isNotEmpty && (before.isNotEmpty || (seeded.isNotEmpty && !mine) || mine)) _sectionLabel(gc, t.moreOptions),
          for (final ex in others) ...[
            _pickRow(context, gc, ex),
            const SizedBox(height: 10),
          ],
          if (secondary.isNotEmpty) ...[
            if (seeded.isNotEmpty || before.isNotEmpty || others.isNotEmpty) const SizedBox(height: 10),
            _sectionLabel(gc, t.alsoWorksMuscles(part == null ? targets.map(t.muscle).join(', ') : partName(part))),
            for (final ex in secondary) ...[
              _pickRow(context, gc, ex),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ],
    );
  }

  String _muscleWords() {
    final muscles = fit.selectedMuscles;
    for (final e in kMuscleSets.entries) {
      if (e.value.length > 2 && setEquals(e.value.toSet(), muscles.toSet())) return muscleSetName(e.key).toLowerCase();
    }
    final names = [for (final m in muscles) t.muscle(m).toLowerCase()];
    return names.length < 2 ? names.join() : t.partAnd(names.take(names.length - 1).join(', '), names.last);
  }

  List<Widget> _choice(GymColors gc) {
    final usual = fit.usual;
    final mode = fit.pickMode;
    final line = switch (mode) {
      'usual' when usual != null => t.usualFrom(usual.days, _muscleWords()),
      'empty' when fit.sessionPicks.isEmpty => t.usualEmpty,
      _ => null,
    };
    return [
      if (usual != null) ...[
        SegToggle([
          SegOption(t.usualMine, mode == 'usual', () => fit.choosePicks('usual')),
          SegOption(t.usualSuggested, mode == 'suggested', () => fit.choosePicks('suggested')),
        ], vPad: 13),
        const SizedBox(height: 4),
      ],
      Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 12, children: [
        if (line != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(line, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ),
        if (mode != 'empty')
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: LinkButton(t.usualStartEmpty, size: 13, onTap: () {
              fit.choosePicks('empty');
              _searchFocus.requestFocus();
            }),
          ),
      ]),
      const SizedBox(height: 8),
    ];
  }

  Widget _timeRow(GymColors gc) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            container: true,
            label: t.planTimeLabel,
            child: SegToggle([
              for (final n in TrainingState.planChoices)
                SegOption(t.planTimeChoice(n), fit.planMinutes == n, () => fit.setPlanMinutes(n)),
            ], vPad: 13),
          ),
          for (final m in fit.tiredMuscles)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Row(children: [
                Icon(PhosphorIconsRegular.moon, size: 16, color: gc.textTertiary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t.planTired(t.muscle(m)),
                      style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ),
                const SizedBox(width: 8),
                LinkButton(t.planTiredAnyway, onTap: () => fit.trainTiredAnyway(m), size: 12.5),
              ]),
            ),
          if (fit.allTired)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Row(children: [
                Icon(PhosphorIconsRegular.moon, size: 16, color: gc.textTertiary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t.planGoEasy,
                      style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ),
              ]),
            ),
        ],
      );

  Widget _suggestedHeader(GymColors gc) => Row(children: [
        Expanded(
          child: Text(sentenceCase(t.suggestedPicks), style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        ),
        Semantics(
          button: true,
          child: Pressable(
            scale: 0.94,
            onTap: () {
              HapticFeedback.selectionClick();
              fit.shufflePicks();
            },
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(PhosphorIconsRegular.shuffle, size: 15, color: gc.accent),
                const SizedBox(width: 6),
                Text(t.planShuffle, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent)),
              ]),
            ),
          ),
        ),
      ]);

  Widget _swapButton(BuildContext context, GymColors gc, Exercise ex) => Semantics(
        button: true,
        label: t.planSwap(exerciseName(ex)),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            if (!fit.swapPick(ex.id)) {
              showNotchToast(context, t.planNoSwap, icon: PhosphorIconsRegular.arrowsLeftRight, accent: gc.accent);
            }
          },
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(PhosphorIconsRegular.arrowsLeftRight, size: 18, color: gc.textSecondary),
          ),
        ),
      );

  String _pickLine(Exercise ex) {
    final line = _pickWords(ex);
    return fit.nextParts.any((n) => n.id == ex.id) ? '${t.partFromLast} · $line' : line;
  }

  String _pickWords(Exercise ex) {
    final last = fit.lastWordsFor(ex.id);
    if (last != null) return last;
    final plan = fit.pickPlans[ex.id];
    if (plan == null) return muscleLabel(ex.primary);
    final each = plan.sec == null ? '${plan.reps}' : durationLabel(plan.sec!);
    return '${ltr('${plan.sets} × $each')} · ${muscleLabel(ex.primary)}';
  }

  Widget _sectionLabel(GymColors gc, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 10, left: 2),
        child: Text(sentenceCase(label), style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
      );

  Widget _gearChip(GymColors gc, String label, bool on, VoidCallback pick) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: Pill(
          label: label,
          bg: on ? gc.ember : gc.bgRaised2,
          fg: on ? gc.onEmber : gc.textSecondary,
          onTap: () => setState(pick),
          hPad: 12,
          vPad: 6,
          fontSize: 12,
        ),
      );

  Widget _searchRow(BuildContext context, GymColors gc) {
    final hasQuery = _q.isNotEmpty;
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: gc.bgRaised,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(children: [
              SvgPathIcon(Ic.search, size: 16, color: gc.textSecondary),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  focusNode: _searchFocus,
                  onChanged: (v) => setState(() => _q = v),
                  style: AppTheme.f(14, weight: FontWeight.w500, color: gc.text),
                  cursorColor: gc.accent,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: t.searchAllExercises,
                    hintStyle: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary),
                  ),
                ),
              ),
              if (hasQuery)
                Semantics(button: true, label: t.a11yClearSearch, child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _clearSearch,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 6),
                    child: SvgPathIcon(Ic.closeThin, size: 14, color: gc.textSecondary),
                  ),
                )),
            ]),
          ),
        ),
        const SizedBox(width: 10),
        Semantics(button: true, label: t.a11yResetPicks, child: GestureDetector(
          onTap: () => setState(() => fit.toggleResetPicks()),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: fit.sessionPicks.isNotEmpty ? gc.emberSoft : gc.bgRaised,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: fit.sessionPicks.isNotEmpty ? gc.ember.withValues(alpha: 0.3) : gc.border,
              ),
            ),
            child: Icon(
              PhosphorIconsRegular.arrowCounterClockwise,
              size: 20,
              color: fit.sessionPicks.isNotEmpty ? gc.ember : gc.textTertiary,
            ),
          ),
        )),
        const SizedBox(width: 10),
        Semantics(button: true, label: t.a11yNewExercise, child: GestureDetector(
          onTap: () => showCreateExerciseSheet(context, initialName: _q, onCreated: (id) {
            fit.togglePick(id);
            _clearSearch();
          }),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: gc.emberSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(PhosphorIconsRegular.plus, size: 20, color: gc.ember),
          ),
        )),
      ],
    );
  }

  Widget _emptyReview(BuildContext context, GymColors gc, bool searching) {
    if (searching) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 8),
        child: Column(
          children: [
            Text(t.noExercisesMatch,
                style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text)),
            const SizedBox(height: 10),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => showCreateExerciseSheet(context, initialName: _q, onCreated: (id) {
                fit.togglePick(id);
                _clearSearch();
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Text(t.createItInstead,
                    style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent)),
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 8),
      child: Column(
        children: [
          Text(t.nothingForFocus,
              style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text)),
          const SizedBox(height: 4),
          Text(t.goBackPick,
              textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
        ],
      ),
    );
  }

  Widget _pickRow(BuildContext context, GymColors gc, Exercise ex, {bool swap = false}) {
    final picked = fit.isPicked(ex.id);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => fit.togglePick(ex.id),
      onLongPress: () => showExercisePreview(context, ex, suggestions: true),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: gc.bgRaised,
          border: Border.all(color: picked ? gc.go : Colors.transparent, width: 1.5),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(children: [
          Semantics(button: true, label: t.a11yHowTo(exerciseName(ex)), child: GestureDetector(
            onTap: () => showExercisePreview(context, ex, suggestions: true),
            child: SizedBox(width: 48, child: ExerciseMedia(ex: ex, height: 48, radius: 12, bordered: false)),
          )),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exerciseName(ex), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.2)),
                const SizedBox(height: 2),
                Text(_pickLine(ex),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
              ],
            ),
          ),
          SizedBox(width: swap ? 2 : 10),
          if (swap) ...[
            _swapButton(context, gc, ex),
            const SizedBox(width: 4),
          ],
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: picked ? gc.go : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: picked ? gc.go : gc.textSecondary, width: 2),
            ),
            child: picked ? Center(child: SvgPathIcon(Ic.checkBold, size: 13, color: gc.onGo)) : null,
          ),
        ]),
      ),
    );
  }
}
