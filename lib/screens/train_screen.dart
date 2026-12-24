import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/body_map.dart';
import '../widgets/exercise_media.dart';
import '../widgets/exercise_preview.dart';
import '../widgets/svg_icon.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/part_hints.dart';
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

  void _clearSearch() {
    _searchCtrl.clear();
    setState(() => _q = '');
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final asking = fit.askTrained;
    final first = fit.trainKind == 'first';
    final review = fit.trainStep == 'review' && !asking;
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RoundBtn(icon: Ic.closeThin, onTap: fit.closeTrain),
                Text(titleCase(t.train), style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(width: 36),
              ],
            ),
          ),
          if (fit.logDay case final day?)
            Container(
              margin: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Icon(PhosphorIconsRegular.calendarCheck, size: 18, color: gc.accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(t.trainLogging(t.longDate(day)),
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                ),
              ]),
            ),
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(20, 20, 20, review ? (fit.partOfferForPicks == null ? 112 : 180) : 12),
                    child: asking ? _trainedAsk(gc) : first && review ? _firstPlan(context, gc) : review ? _review(context, gc) : _select(context, gc),
                  ),
                ),
                if (review) ...[
                  const Positioned(left: 0, right: 0, bottom: 0, child: EdgeBlur(top: false, height: 112, sigma: 11, shade: 0.35)),
                  Positioned(left: 0, right: 0, bottom: 0, child: _startBar(context, gc)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _trainedAsk(GymColors gc) {
    OptionItem answer(String id, String label, String detail, IconData icon) => OptionItem(label,
        icon: icon,
        detail: detail,
        trailing: Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
        onTap: () => fit.answerTrained(id));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 12),
      Text(t.trainedTitle, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.1)),
      const SizedBox(height: 8),
      Text(t.trainedSub, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      const SizedBox(height: 22),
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
      Text(t.firstPlanDone(math.min(TrainingState.firstWorkouts, fit.liftCount + 1)),
          style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent)),
      const SizedBox(height: 6),
      Text(t.firstPlanTitle, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.1)),
      const SizedBox(height: 8),
      Text(t.firstPlanBody(moves.length),
          style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      const SizedBox(height: 18),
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
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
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
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 14 + MediaQuery.of(context).padding.bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const PartPlanLine(padding: EdgeInsets.only(bottom: 8)),
        PrimaryButton(
          label: n == 0 ? t.pickAnExercise : '${t.startCount(n)} · ${t.pdfMinutes(fit.trainMinutes).toUpperCase()}',
          bg: n == 0 ? gc.bgRaised2 : gc.ember,
          fg: n == 0 ? gc.textTertiary : gc.onEmber,
          onTap: fit.startSession,
        ),
      ]),
    );
  }

  Widget _select(BuildContext context, GymColors gc) {
    final hasSel = fit.selectedMuscles.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(t.step1.toUpperCase(),
            style: AppTheme.f(10.5,
                weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
        const SizedBox(height: 4),
        Text(t.chooseFocus, style: AppTheme.f(28, weight: FontWeight.w800, color: gc.text)),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(16),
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
            textAlign: TextAlign.center, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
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
        PrimaryButton(
          label: t.continueBtn,
          bg: hasSel ? gc.ember : gc.bgRaised2,
          fg: hasSel ? gc.onEmber : gc.textTertiary,
          onTap: fit.trainContinue,
        ),
        const SizedBox(height: 26),
        Text(t.orStartWith.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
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
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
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

    final all = searching ? fit.trainSearchResults(_q) : fit.reviewExercises();
    final focus = searching || fit.trainKind != null ? const <String>[] : fit.selectedMuscles;
    bool hits(Exercise e, String m) => e.primary == m || e.secondary.contains(m);
    final musclesHere = focus.length > 1 ? [for (final m in focus) if (all.any((e) => hits(e, m))) m] : const <String>[];
    final muscle = musclesHere.contains(_muscle) ? _muscle : null;
    final targets = muscle == null ? focus : [muscle];
    final mine = muscle == null ? all : all.where((e) => hits(e, muscle)).toList();
    final gearHere = <String>[
      for (final e in kFilterEquipment)
        if (mine.any((x) => x.equipment == e)) e,
    ];
    final gear = gearHere.contains(_gear) ? _gear : null;
    final exercises = gear == null ? mine : mine.where((e) => e.equipment == gear).toList();
    bool side(Exercise e) => !targets.contains(e.primary) && e.secondary.any(targets.contains);
    final seeded = searching ? const <Exercise>[] : exercises.where((e) => fit.pickSeed.contains(e.id)).toList();
    final rest = searching ? exercises : exercises.where((e) => !fit.pickSeed.contains(e.id)).toList();
    final others = rest.where((e) => !side(e)).toList();
    final secondary = rest.where(side).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Semantics(button: true, label: MaterialLocalizations.of(context).backButtonTooltip, child: GestureDetector(
              onTap: fit.trainBack,
              child: SvgPathIcon(Ic.chevronLeft, size: 20, color: gc.textSecondary),
            )),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.step2.toUpperCase(),
                      style: AppTheme.f(10.5,
                          weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
                  Text(t.buildSession, style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        if (fit.timedPlan) ...[
          _timeRow(gc),
          const SizedBox(height: 12),
        ],
        _searchRow(context, gc),
        const SizedBox(height: 12),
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
        ] else if (musclesHere.length > 1)
          const SizedBox(height: 6),
        if (!searching && all.isNotEmpty && (fit.trainKind != null || fit.selectedMuscles.isNotEmpty)) ...[
          Text(t.pickedHint(all.length),
              style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
          const SizedBox(height: 12),
        ],
        if (exercises.isEmpty)
          _emptyReview(context, gc, searching)
        else ...[
          if (seeded.isNotEmpty) ...[
            if (fit.timedPlan) _suggestedHeader(gc) else _sectionLabel(gc, t.suggestedPicks),
            for (final ex in seeded) ...[
              _pickRow(context, gc, ex, swap: fit.timedPlan),
              const SizedBox(height: 10),
            ],
            if (others.isNotEmpty) ...[
              const SizedBox(height: 10),
              _sectionLabel(gc, t.moreOptions),
            ],
          ],
          for (final ex in others) ...[
            _pickRow(context, gc, ex),
            const SizedBox(height: 10),
          ],
          if (secondary.isNotEmpty) ...[
            if (seeded.isNotEmpty || others.isNotEmpty) const SizedBox(height: 10),
            _sectionLabel(gc, t.alsoWorksMuscles(targets.map(t.muscle).join(', '))),
            for (final ex in secondary) ...[
              _pickRow(context, gc, ex),
              const SizedBox(height: 10),
            ],
          ],
        ],
      ],
    );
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
          child: Text(t.suggestedPicks.toUpperCase(),
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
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
        child: Text(label.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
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
          border: Border.all(color: picked ? gc.ember : gc.border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(children: [
          Semantics(button: true, label: t.a11yHowTo(exerciseName(ex)), child: GestureDetector(
            onTap: () => showExercisePreview(context, ex, suggestions: true),
            child: SizedBox(width: 44, child: ExerciseMedia(ex: ex, height: 44, radius: 12)),
          )),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exerciseName(ex), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 2),
                Text(_pickLine(ex),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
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
              color: picked ? gc.ember : Colors.transparent,
              shape: BoxShape.circle,
              border: Border.all(color: picked ? gc.ember : gc.textTertiary, width: 2),
            ),
            child: picked ? Center(child: SvgPathIcon(Ic.checkBold, size: 13, color: gc.onEmber)) : null,
          ),
        ]),
      ),
    );
  }
}
