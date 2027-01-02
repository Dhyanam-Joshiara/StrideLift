
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/workout.dart';
import '../services/exercise_match.dart';
import 'breathing_screen.dart' show BreathCueLine;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/charts.dart';
import '../widgets/detailed_targets.dart';
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/exercise_history_sheet.dart';
import '../widgets/machine_sheet.dart';
import '../widgets/exercise_media.dart';
import '../widgets/form_video.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/progression_sheet.dart';
import '../widgets/stopwatch_card.dart';
import '../widgets/goal_cards.dart';
import '../widgets/strength_level_card.dart';
import '../widgets/svg_icon.dart';
import '../widgets/timer_panel.dart';
import '../widgets/muscle_target_card.dart';
import '../theme/ground_tone.dart';
import '../widgets/exercise_parts.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/ui_kit.dart';
import '../widgets/zoom_view.dart';
import '../widgets/weight_stack_sheet.dart';
import '../widgets/workout/bar_sheet.dart';
import '../widgets/workout/bar_words.dart';
import 'exercises_screen.dart' show showCreateExerciseSheet;

class ExerciseDetailScreen extends StatefulWidget {
  const ExerciseDetailScreen({super.key});

  @override
  State<ExerciseDetailScreen> createState() => _ExerciseDetailScreenState();
}

class _ExerciseDetailScreenState extends State<ExerciseDetailScreen> {
  String get _exId => fit.activeExercise.id;
  String? _foldFor;
  bool _howOpen = true;
  bool _similarOpen = false;

  String _fmtDate(DateTime d) => t.shortDate(d);

  Future<void> _pickMedia() async {
    try {
      final res = await FilePicker.platform.pickFiles(type: FileType.media);
      final path = res?.files.single.path;
      if (path != null) await fit.attachExerciseMedia(_exId, path);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ex = fit.activeExercise;
    final fav = fit.favorites[ex.id] ?? false;
    final steps = fit.activeExerciseSteps(ex);
    final pr = fit.exerciseRecord(ex.id);
    final guess = pr != null && pr.kind == PrKind.weight && !fit.isAssisted(ex.id);
    final oneRm = fit.oneRmSeries(ex.id);
    final bestReps = fit.bestRepsSeries(ex.id);
    final history = fit.allHistory(ex.id);
    final hasMedia = fit.hasCustomMedia(ex.id);
    final mode = fit.modeOf(ex.id);
    final custom = fit.isCustom(ex.id);
    final archived = fit.isArchived(ex.id);
    final desktop = DesktopScope.of(context);
    if (_foldFor != ex.id) {
      _foldFor = ex.id;
      _howOpen = history.isEmpty;
      _similarOpen = false;
    }
    final bar = Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RoundBtn(icon: Ic.chevronLeft, onTap: fit.closeExerciseDetail),
          Row(children: [
            if (custom) ...[
              RoundAction(
                label: t.delete,
                onTap: () => _confirmDelete(context, ex),
                child: Icon(PhosphorIconsRegular.trash, size: 16, color: gc.textSecondary),
              ),
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: t.editExercise,
                child: RoundAction(
                  onTap: () => showCreateExerciseSheet(context, editing: ex),
                  child: Icon(PhosphorIconsRegular.pencilSimple, size: 16, color: gc.textSecondary),
                ),
              ),
              const SizedBox(width: 10),
              if (history.isNotEmpty) ...[
                RoundAction(
                  label: t.mergeExercise,
                  onTap: () => _merge(context, ex),
                  child: Icon(PhosphorIconsRegular.gitMerge, size: 16, color: gc.textSecondary),
                ),
                const SizedBox(width: 10),
              ],
            ],
            RoundAction(
              label: t.duplicateExercise,
              onTap: () => showCreateExerciseSheet(context, copyOf: ex),
              child: Icon(PhosphorIconsRegular.copy, size: 16, color: gc.textSecondary),
            ),
            const SizedBox(width: 10),
            RoundAction(
              label: archived ? t.restoreExercise : t.archiveExercise,
              onTap: () => _toggleArchived(context, ex),
              child: Icon(archived ? PhosphorIconsFill.archive : PhosphorIconsRegular.archive,
                  size: 16, color: archived ? gc.accent : gc.textSecondary),
            ),
            const SizedBox(width: 10),
            RoundAction(
              label: fav ? t.favouriteRemove : t.favouriteAdd,
              onTap: () => fit.toggleFavorite(ex.id),
              child: _star(gc, fav),
            ),
          ]),
        ],
      ),
    );
    final media = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        children: [
          Semantics(
            button: true,
            label: t.zoomPicture,
            child: GestureDetector(
            onTap: () => openExercisePicture(context, ex),
            onLongPress: () => openExercisePicture(context, ex),
            child: SizedBox(
              width: double.infinity,
              child: ExerciseMedia(
                  ex: ex, height: 220, radius: 16, live: true, bordered: false),
            ),
          )),
          Positioned(
            bottom: 10,
            right: 10,
            child: Row(
              children: [
                if (hasMedia) ...[
                  _mediaBtn(gc, PhosphorIconsRegular.arrowCounterClockwise, t.useDefaultArt,
                      () => fit.clearExerciseMedia(ex.id)),
                  const SizedBox(width: 8),
                ],
                _mediaBtn(
                  gc,
                  hasMedia ? PhosphorIconsRegular.pencilSimple : PhosphorIconsRegular.uploadSimple,
                  hasMedia ? t.changeMedia : t.addMedia,
                  _pickMedia,
                ),
              ],
            ),
          ),
        ],
      ),
    );
    final partA = <Widget>[
      AnimatedSize(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: archived
            ? Padding(padding: const EdgeInsets.only(bottom: 16), child: _archivedBanner(gc, ex))
            : const SizedBox(width: double.infinity),
      ),
      Text(exerciseName(ex),
          style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.1)),
      if (ex.aliases.isNotEmpty) ...[
        const SizedBox(height: 6),
        Text(t.alsoCalled(ex.aliases.join(', ')),
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ],
      const SizedBox(height: 16),
      MuscleTargetCard(
          primary: ex.primary, secondary: ex.secondary, shares: fit.shownShares(ex), targets: fit.detailedTargetsOf(ex.id), onEdit: () => _editSecondary(context, ex.id)),
      const SizedBox(height: 16),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _meta(gc, t.equipmentLabel, t.equipment(ex.equipment)),
        ],
      ),
      if (fit.countsForMuscles(ex.id)) ...[
        const SizedBox(height: 16),
        DetailedTargetField(
          targets: fit.detailedTargetsOf(ex.id),
          labels: fit.detailedLabels,
          onTap: () async {
            final defaults = kDetailedDefaults[ex.id];
            final selection = await showDetailedTargets(
              context,
              targets: fit.detailedTargetsOf(ex.id),
              defaults: !fit.isCustom(ex.id) && (defaults != null || fit.hasDetailedOverride(ex.id))
                  ? [for (final target in defaults ?? const <DetailedTarget>[]) target.id]
                  : null,
              title: exerciseName(ex),
            );
            if (selection != null && context.mounted) fit.setDetailedTargets(ex.id, selection);
          },
        ),
      ],
      const SizedBox(height: 18),
      if (fit.kindOf(ex) == 'stretch') ...[
        _startNowRow(gc, ex),
        const SizedBox(height: 10),
      ],
      _addToRoutineRow(context, gc, ex),
      const SizedBox(height: 10),
      FormVideoRow(ex),
      if (!desktop) ...[
        const SizedBox(height: 10),
        _settingsRow(context, gc, ex),
      ],
      const SizedBox(height: 20),
      if (pr != null) ...[
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _cardLabel(gc, t.personalRecord),
                        const SizedBox(height: 8),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(fit.recordLabel(pr),
                              maxLines: 1,
                              style: AppTheme.f(30,
                                  weight: FontWeight.w800, color: gc.text, height: 1)),
                        ),
                      ],
                    ),
                  ),
                  if (!guess) ...[
                    const SizedBox(width: 10),
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text(fit.recordDetail(pr),
                            maxLines: 1,
                            style: AppTheme.f(12,
                                weight: FontWeight.w500, color: gc.textSecondary)),
                      ),
                    ),
                  ],
                ],
              ),
              if (guess) ...[
                const SizedBox(height: 10),
                Text(fit.recordDetail(pr),
                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                const SizedBox(height: 3),
                Text(t.bestLiftWhat,
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary, height: 1.35)),
              ],
              if (fit.strengthToWeight(ex.id, pr) case final ratio?) ...[
                const SizedBox(height: 10),
                Text(t.bodyweightRatio(fmt(ratio)),
                    style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ],
              if (history.length > 1) _bests(gc, ex.id, pr.kind),
              if (pr.kind == PrKind.weight && oneRm.length > 2) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => showExerciseHistorySheet(context, ex.id),
                  child: TrendChart(values: [for (final v in oneRm) fit.toDisplayWeight(v)], height: 84, scale: fmt),
                ),
              ],
              if (pr.kind == PrKind.reps && bestReps.length > 2) ...[
                const SizedBox(height: 16),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => showExerciseHistorySheet(context, ex.id),
                  child: TrendChart(values: bestReps, height: 84, scale: (v) => '${v.round()}'),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
      if (fit.strengthLevelOf(ex.id) != null) ...[
        StrengthLevelCard(ex.id),
        const SizedBox(height: 20),
      ],
      if (ExerciseGoal.fits(ex.id)) ...[
        ExerciseGoal(ex.id),
        const SizedBox(height: 20),
      ],
      if (!fit.hintSpeaksFor(ex.id) && fit.nextTargetLabel(ex.id) != null) ...[
        _nextCard(gc, ex.id),
        const SizedBox(height: 20),
      ],
    ];
    final historyPart = <Widget>[
      _heading(gc, t.history, onMore: history.isEmpty ? null : () => showExerciseHistorySheet(context, ex.id)),
      const SizedBox(height: 4),
      if (history.isEmpty)
        Text(t.noHistory,
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary))
      else
        for (int i = 0; i < history.length && i < 5; i++)
          _historyRow(gc, history[i], i < history.length - 1 && i < 4, mode),
      const SizedBox(height: 24),
      _notesRow(gc, ex.id),
      const SizedBox(height: 24),
    ];
    final howTo = <Widget>[
      if (steps.isNotEmpty || custom) ...[
        _fold(
          gc,
          t.howTo,
          _howOpen,
          () => setState(() => _howOpen = !_howOpen),
          trailing: custom && steps.isNotEmpty && _howOpen
              ? Semantics(
                  button: true,
                  label: t.editExercise,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => showCreateExerciseSheet(context, editing: ex),
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Icon(PhosphorIconsRegular.pencilSimple, size: 17, color: gc.textTertiary),
                    ),
                  ),
                )
              : null,
          [
            if (steps.isEmpty) ...[
              Text(t.noStepsYet,
                  style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Pill(
                  label: t.addSteps,
                  bg: gc.bgRaised2,
                  fg: gc.accent,
                  onTap: () => showCreateExerciseSheet(context, editing: ex),
                ),
              ),
            ],
            for (int i = 0; i < steps.length; i++) ...[
              _step(gc, i + 1, steps[i]),
              if (i < steps.length - 1) const SizedBox(height: 14),
            ],
            if (fit.breathCueOf(ex) case final cue?) ...[const SizedBox(height: 16), BreathCueLine(cue)],
          ],
        ),
        const SizedBox(height: 24),
      ],
    ];
    final similar = fit.similarExercises(ex, 4);
    final tail = <Widget>[
      if (desktop) ...[
        _section(gc, t.exerciseSettings),
        const SizedBox(height: 12),
        _group(gc, _settingsRows(context, gc, ex)),
        const SizedBox(height: 24),
      ],
      if (fit.runsClock(ex.id)) ...[
        _section(gc, t.stopwatch),
        const SizedBox(height: 10),
        const StopwatchCard(),
        const SizedBox(height: 24),
      ],
      if (fit.alternativesHere(ex, 3).isNotEmpty) ...[
        _notHere(gc, ex),
        const SizedBox(height: 24),
      ],
      if (similar.isNotEmpty)
        _fold(gc, t.similar, _similarOpen, () => setState(() => _similarOpen = !_similarOpen), [
          for (final s in similar) _similarRow(gc, s),
        ]),
    ];
    if (desktop) {
      return RiseScope(
        key: ValueKey(ex.id),
        id: 'exercise',
        once: false,
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          padding: const EdgeInsets.fromLTRB(12, 30, 12, 48),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Rise(index: 0, child: bar),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Rise(index: 1, child: media),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Rise(index: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [...partA, ...historyPart])),
                  ),
                ]),
              ),
              SizedBox(
                width: 460,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 20, 20),
                  child: Rise(index: 3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [...howTo, ...tail])),
                ),
              ),
            ]),
          ]),
        ),
      );
    }

    return _phonePage(context, gc, ex, archived: archived, custom: custom, fav: fav, tail: tail, historyPart: historyPart);
  }

  Widget _phonePage(BuildContext context, GymColors gc, Exercise ex,
      {required bool archived, required bool custom, required bool fav, required List<Widget> tail, required List<Widget> historyPart}) {
    const tone = GroundTone.tartan;
    final history = fit.allHistory(ex.id);
    final photo = fit.hasCustomMedia(ex.id);
    final big = lookBig(context);
    Widget gap(Widget child) => Padding(padding: const EdgeInsets.only(bottom: 12), child: child);
    Widget action(IconData icon, String label, VoidCallback onTap) => Padding(
          padding: const EdgeInsetsDirectional.only(start: 6),
          child: GroundButton(tone: tone, label: label, icon: icon, onTap: onTap),
        );
    return RiseScope(
      key: ValueKey(ex.id),
      id: 'exercise',
      once: false,
      child: Ground(
        tone: tone,
        pinned: exerciseName(ex),
        bar: archived ? null : MediaQuery.removePadding(context: context, removeBottom: true, child: _startButton(ex)),
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            GroundButton(
                tone: tone,
                label: MaterialLocalizations.of(context).backButtonTooltip,
                icon: PhosphorIconsBold.caretLeft,
                onTap: fit.closeExerciseDetail),
            const Spacer(),
            if (custom) ...[
              action(PhosphorIconsRegular.pencilSimple, t.editExercise, () => showCreateExerciseSheet(context, editing: ex)),
              action(PhosphorIconsBold.dotsThree, t.moreOptions, () => _customMenu(context, ex, archived, history.isNotEmpty)),
            ] else ...[
              action(PhosphorIconsRegular.copy, t.duplicateExercise, () => showCreateExerciseSheet(context, copyOf: ex)),
              action(archived ? PhosphorIconsFill.archive : PhosphorIconsRegular.archive,
                  archived ? t.restoreExercise : t.archiveExercise, () => _toggleArchived(context, ex)),
            ],
            action(fav ? PhosphorIconsFill.star : PhosphorIconsRegular.star, fav ? t.favouriteRemove : t.favouriteAdd,
                () => fit.toggleFavorite(ex.id)),
          ]),
          const SizedBox(height: 10),
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                DisplayScale(
                  child: FitTitle(exerciseName(ex),
                      lines: 4, style: AppTheme.d(25, weight: FontWeight.w800, color: Colors.white, height: 1.1)),
                ),
                if (ex.aliases.isNotEmpty) ...[
                  const SizedBox(height: 5),
                  Text(t.alsoCalled(ex.aliases.join(', ')),
                      style: AppTheme.f(14, weight: FontWeight.w500, color: kTartanSoft, height: 1.3)),
                ],
                const SizedBox(height: 7),
                Row(children: [
                  LookIcon(_gear(ex.equipment), size: 21, color: Colors.white, accent: kBib),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(t.equipment(ex.equipment),
                        style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.2)),
                  ),
                ]),
                const SizedBox(height: 10),
                GroundButton(
                    tone: tone, label: t.howToDoIt, text: t.howToDoIt, icon: PhosphorIconsFill.play, onTap: () => _howSheet(context, ex)),
              ]),
            ),
            if (!big) ...[
              const SizedBox(width: 10),
              Semantics(
                button: true,
                label: t.zoomPicture,
                excludeSemantics: true,
                onTap: () => openExercisePicture(context, ex),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => openExercisePicture(context, ex),
                  onLongPress: () => openExercisePicture(context, ex),
                  child: SizedBox(
                    width: lookNarrow(context) ? 104 : 132,
                    child: ExerciseMedia(
                        ex: ex, height: lookNarrow(context) ? 116 : 146, radius: 16, live: true, bordered: false, ink: photo ? null : Colors.white),
                  ),
                ),
              ),
            ],
          ]),
        ]),
        sheet: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: riseAll([
            AnimatedSize(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: archived ? gap(_archivedBanner(gc, ex)) : const SizedBox(width: double.infinity),
            ),
            gap(ExercisePartsCard(ex: ex, key: ValueKey('parts-${ex.id}'), onEdit: () => _editSecondary(context, ex.id))),
            ..._numbers(context, gc, ex, history.length).map(gap),
            gap(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
                child: Column(children: [
                  PageRow(
                      icon: LookIcons.routine,
                      title: t.exRoutines,
                      body: t.inRoutines(fit.routinesWith(ex.id)),
                      onTap: () => _pickRoutine(context, ex)),
                  if (history.isNotEmpty) ...[
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: ColoredBox(color: gc.border, child: const SizedBox(height: 1, width: double.infinity))),
                    PageRow(
                        icon: LookIcons.history,
                        title: t.history == t.history.toUpperCase() ? sentenceCase(t.history) : t.history,
                        body: t.exTimes(history.length, _fmtDate(history.last.date)),
                        onTap: () => showExerciseHistorySheet(context, ex.id)),
                  ],
                ]),
              ),
            ),
            gap(_settingsRow(context, gc, ex)),
            ..._chart(context, gc, ex, history.length).map(gap),
            if (fit.strengthLevelOf(ex.id) != null) gap(StrengthLevelCard(ex.id)),
            if (ExerciseGoal.fits(ex.id)) gap(ExerciseGoal(ex.id)),
            if (!fit.hintSpeaksFor(ex.id) && fit.nextTargetLabel(ex.id) != null) gap(_nextCard(gc, ex.id)),
            const SizedBox(height: 12),
            ...historyPart,
            if (fit.countsForMuscles(ex.id)) ...[_detailField(context, ex), const SizedBox(height: 24)],
            ...tail,
          ]),
        ),
      ),
    );
  }

  static LookIconData _gear(String equipment) => switch (equipment) {
        'Barbell' => LookIcons.barbell,
        'Dumbbell' => LookIcons.dumbbell,
        'Kettlebell' => LookIcons.kettlebell,
        'Bodyweight' => LookIcons.pullUp,
        _ => LookIcons.bench,
      };

  Widget _startButton(Exercise ex) {
    final open = fit.sessionOpen;
    final there = open && fit.inSession(ex.id);
    return GoButton(
      label: there ? t.exBack : (open ? t.exAdd : t.exStart),
      height: 56,
      onTap: () {
        HapticFeedback.selectionClick();
        fit.startWithExercise(ex.id);
      },
    );
  }

  void _customMenu(BuildContext context, Exercise ex, bool archived, bool history) => showAppSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (sheet) {
          void go(VoidCallback action) {
            Navigator.pop(sheet);
            action();
          }

          return AppSheet(children: [
            SheetTitle(exerciseName(ex)),
            const SizedBox(height: 12),
            OptionGroup([
              OptionItem(t.duplicateExercise,
                  icon: PhosphorIconsRegular.copy, onTap: () => go(() => showCreateExerciseSheet(context, copyOf: ex))),
              if (history)
                OptionItem(t.mergeExercise, icon: PhosphorIconsRegular.gitMerge, onTap: () => go(() => _merge(context, ex))),
              OptionItem(archived ? t.restoreExercise : t.archiveExercise,
                  icon: PhosphorIconsRegular.archive, onTap: () => go(() => _toggleArchived(context, ex))),
              OptionItem(t.delete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () => go(() => _confirmDelete(context, ex))),
            ]),
          ]);
        },
      );

  void _howSheet(BuildContext context, Exercise first) => showAppSheet<void>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        builder: (sheet) => ListenableBuilder(
          listenable: fit,
          builder: (sheet, _) {
            final gc = sheet.gc;
            final ex = fit.exerciseById(first.id) ?? first;
            final steps = fit.activeExerciseSteps(ex);
            final custom = fit.isCustom(ex.id);
            final own = fit.hasCustomMedia(ex.id);
            return AppSheet(maxHeight: 0.9, children: [
              SheetTitle(t.howToDoIt, subtitle: exerciseName(ex)),
              const SizedBox(height: 14),
              Stack(children: [
                Semantics(
                  button: true,
                  label: t.zoomPicture,
                  child: GestureDetector(
                    onTap: () => openExercisePicture(context, ex),
                    child: SizedBox(width: double.infinity, child: ExerciseMedia(ex: ex, height: 200, radius: 20, live: true, bordered: false)),
                  ),
                ),
                PositionedDirectional(
                  bottom: 10,
                  end: 10,
                  child: Row(children: [
                    if (own) ...[
                      _mediaBtn(gc, PhosphorIconsRegular.arrowCounterClockwise, t.useDefaultArt, () => fit.clearExerciseMedia(ex.id)),
                      const SizedBox(width: 8),
                    ],
                    _mediaBtn(gc, own ? PhosphorIconsRegular.pencilSimple : PhosphorIconsRegular.uploadSimple,
                        own ? t.changeMedia : t.addMedia, _pickMedia),
                  ]),
                ),
              ]),
              const SizedBox(height: 18),
              for (final (i, step) in steps.indexed) ...[_step(gc, i + 1, step), const SizedBox(height: 14)],
              if (fit.breathCueOf(ex) case final cue?) ...[BreathCueLine(cue), const SizedBox(height: 14)],
              if (steps.isEmpty) ...[
                Text(t.noStepsYet, style: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                const SizedBox(height: 14),
              ],
              if (custom) ...[
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Pill(
                      label: steps.isEmpty ? t.addSteps : t.editExercise,
                      bg: gc.bgRaised2,
                      fg: gc.accent,
                      onTap: () => showCreateExerciseSheet(context, editing: ex)),
                ),
                const SizedBox(height: 14),
              ],
              FormVideoRow(ex, color: gc.bgRaised2),
            ]);
          },
        ),
      );

  Widget _detailField(BuildContext context, Exercise ex) => DetailedTargetField(
        targets: fit.detailedTargetsOf(ex.id),
        labels: fit.detailedLabels,
        onTap: () async {
          final defaults = kDetailedDefaults[ex.id];
          final selection = await showDetailedTargets(
            context,
            targets: fit.detailedTargetsOf(ex.id),
            defaults: !fit.isCustom(ex.id) && (defaults != null || fit.hasDetailedOverride(ex.id))
                ? [for (final target in defaults ?? const <DetailedTarget>[]) target.id]
                : null,
            title: exerciseName(ex),
          );
          if (selection != null && context.mounted) fit.setDetailedTargets(ex.id, selection);
        },
      );

  List<Widget> _numbers(BuildContext context, GymColors gc, Exercise ex, int days) {
    final pr = fit.exerciseRecord(ex.id);
    final elsewhere = [if (MachineRecords.others(ex.id).isNotEmpty) MachineRecords(ex)];
    if (pr == null) return elsewhere;
    final guess = pr.kind == PrKind.weight && !fit.isAssisted(ex.id);
    final set = pr.kind == PrKind.weight ? fit.bestSet(ex.id) : null;
    final kind = pr.kind == PrKind.weight && fit.isAssisted(ex.id) ? PrKind.reps : pr.kind;
    final work = fit.bestWorkout(ex.id, kind);
    final oneRm = fit.oneRmSeries(ex.id);
    final tiles = [
      if (set != null)
        NumberTile(label: t.prBestSet, value: ltr('${fit.weightLabel(set.set.weight)} × ${set.set.reps}'), note: _fmtDate(set.date))
      else
        NumberTile(label: sentenceCase(t.personalRecord), value: fit.recordLabel(pr), note: fit.recordDetail(pr)),
      if (guess && oneRm.isNotEmpty)
        NumberTile(
            label: t.exOneRep, value: ltr(fit.weightLabel(oneRm.reduce((a, b) => a > b ? a : b))), note: t.exOurEstimate)
      else if (work != null && days > 1)
        NumberTile(label: t.prBestWorkout, value: fit.bestWorkoutLabel(work.score, kind), note: _fmtDate(work.date)),
    ];
    return [
      if (lookBig(context))
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, tile) in tiles.indexed) ...[if (i > 0) const SizedBox(height: 10), tile],
        ])
      else
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final (i, tile) in tiles.indexed) ...[if (i > 0) const SizedBox(width: 10), Expanded(child: tile)],
          ]),
        ),
      ...elsewhere,
    ];
  }

  List<Widget> _chart(BuildContext context, GymColors gc, Exercise ex, int days) {
    final pr = fit.exerciseRecord(ex.id);
    if (pr == null) return const [];
    final guess = pr.kind == PrKind.weight && !fit.isAssisted(ex.id);
    final kind = pr.kind == PrKind.weight && fit.isAssisted(ex.id) ? PrKind.reps : pr.kind;
    final work = fit.bestWorkout(ex.id, kind);
    final oneRm = fit.oneRmSeries(ex.id);
    final best = fit.bestRepsSeries(ex.id);
    final ratio = fit.strengthToWeight(ex.id, pr);
    final soft = AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    Widget chart(TrendChart c) => GestureDetector(
        behavior: HitTestBehavior.opaque, onTap: () => showExerciseHistorySheet(context, ex.id), child: c);
    final top = pr.kind == PrKind.weight ? fit.bestSet(ex.id)?.set.weight : null;
    final rows = [
      if (top != null && barIsIn(ex.id, top)) Text(t.barIncludedAll, style: soft),
      if (guess) Text('${t.exOneRep}: ${t.bestLiftWhat}', style: soft),
      if (ratio != null) Text(t.bodyweightRatio(fmt(ratio)), style: soft),
      if (guess && work != null && days > 1)
        Text('${t.prBestWorkout}: ${fit.bestWorkoutLabel(work.score, kind)}, ${_fmtDate(work.date)}', style: soft),
      if (pr.kind == PrKind.weight && oneRm.length > 2)
        chart(TrendChart(values: [for (final v in oneRm) fit.toDisplayWeight(v)], height: 84, scale: fmt)),
      if (pr.kind == PrKind.reps && best.length > 2) chart(TrendChart(values: best, height: 84, scale: (v) => '${v.round()}')),
    ];
    if (rows.isEmpty) return const [];
    return [
      Container(
        padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, row) in rows.indexed) ...[if (i > 0) const SizedBox(height: 8), row],
        ]),
      ),
    ];
  }

  List<Widget> _settingsRows(BuildContext context, GymColors gc, Exercise ex) {
    final mode = fit.modeOf(ex.id);
    final repsOnly = fit.isRepsOnly(ex.id);
    return [
      _modeRow(context, gc, ex.id, mode),
      if (mode != 'cardio') _repsOnlyRow(gc, ex.id, repsOnly),
      if (mode == 'time') ...[
        _switchRow(
          gc,
          PhosphorIconsRegular.arrowsLeftRight,
          t.eachSide,
          t.eachSideHint,
          fit.isEachSide(ex.id),
          () => fit.toggleEachSide(ex.id),
        ),
        if (!fit.isEachSide(ex.id)) _keepCountingRow(gc, ex.id),
        _holdProgressRow(gc, ex.id),
      ] else if (mode.isEmpty) ...[
        _switchRow(
          gc,
          PhosphorIconsRegular.arrowsLeftRight,
          t.eachSide,
          t.eachSideRepsHint,
          fit.isSidedReps(ex.id),
          () => fit.toggleSidedReps(ex.id),
        ),
        _repHoldRow(gc, ex.id),
      ],
      if (mode == 'cardio') _keepCountingRow(gc, ex.id),
      _restRow(gc, ex.id),
      if (mode.isEmpty && !repsOnly && (ex.equipment == 'Barbell' || ex.equipment == 'Machine')) _barRow(context, gc, ex),
      if ((ex.equipment == 'Machine' || ex.equipment == 'Cable') && mode.isEmpty && !repsOnly)
        _stackRow(context, gc, ex.id),
      _switchRow(
        gc,
        PhosphorIconsRegular.sparkle,
        t.suggestInWorkouts,
        t.suggestInWorkoutsHint,
        fit.suggests(ex.id),
        () => fit.toggleSuggest(ex.id),
      ),
      if (fit.canCarryBody(ex.id))
        _switchRow(
          gc,
          PhosphorIconsRegular.personSimple,
          t.bodyLoadSetting,
          t.bodyLoadSettingHint,
          fit.carriesBody(ex.id),
          () => fit.toggleCarriesBody(ex.id),
        ),
      if (fit.canCarryBody(ex.id) && fit.carriesBody(ex.id)) _bodyShareRow(gc, ex.id),
      if (!repsOnly && mode.isEmpty) ...[
        _switchRow(
          gc,
          PhosphorIconsRegular.arrowFatLinesDown,
          t.assistedSetting,
          t.assistedSettingHint,
          fit.isAssisted(ex.id),
          () => fit.toggleAssisted(ex.id),
        ),
        if (fit.canPair(ex.id))
          _switchRow(
            gc,
            PhosphorIconsRegular.barbell,
            t.pairSetting,
            t.pairSettingHint,
            fit.isPaired(ex.id),
            () => fit.togglePaired(ex.id),
          ),
        _progressRow(context, gc, ex.id),
        _switchRow(
          gc,
          PhosphorIconsRegular.fire,
          t.autoWarmup,
          t.autoWarmupHint,
          fit.warmsUp(ex.id),
          () => fit.toggleAutoWarmup(ex.id),
        ),
      ],
    ];
  }

  Widget _settingsRow(BuildContext context, GymColors gc, Exercise ex) {
    final mode = fit.modeOf(ex.id);
    final values = [
      (t.restTimer, fit.restFor(ex.id) == 0 ? t.restOff : clockLabel(fit.restFor(ex.id))),
      if (mode.isEmpty)
        (t.progression, progressRuleName(fit.progressRule(ex.id)))
      else
        (t.exerciseTypeLabel, _modeName(mode)),
    ];
    return Semantics(
      button: true,
      label: t.exerciseSettings,
      child: Pressable(
        onTap: () => _openSettings(context, ex.id),
        scale: 0.98,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  _rowIcon(gc, PhosphorIconsRegular.slidersHorizontal, true),
                  Expanded(
                    child: Text(t.exerciseSettings,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                  ),
                  const SizedBox(width: 12),
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < values.length; i++) ...[
                    if (i > 0) const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
                        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _cardLabel(gc, values[i].$1),
                            const SizedBox(height: 4),
                            Text(values[i].$2,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openSettings(BuildContext context, String id) {
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final ex = fit.exerciseById(id);
          if (ex == null) return const SizedBox.shrink();
          return Container(
            padding: sheetPad(sheet),
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.86),
            decoration: sheetDecoration(gc),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(),
                const SizedBox(height: 16),
                SheetTitle(t.exerciseSettings, subtitle: exerciseName(ex)),
                const SizedBox(height: 14),
                Flexible(
                  child: SheetScroll(
                    child: _group(gc, _settingsRows(sheet, gc, ex)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _fold(GymColors gc, String label, bool open, VoidCallback onToggle, List<Widget> children,
      {Widget? trailing}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: open,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              onToggle();
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(children: [
                Expanded(child: _section(gc, label)),
                ?trailing,
                const SizedBox(width: 6),
                AnimatedRotation(
                  turns: open ? 0.5 : 0,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  child: Icon(PhosphorIconsBold.caretDown, size: 14, color: gc.textTertiary),
                ),
              ]),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: open
              ? Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: children),
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }

  Widget _heading(GymColors gc, String title, {VoidCallback? onMore}) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(children: [
        Expanded(child: _section(gc, title)),
        if (onMore != null)
          Semantics(
            button: true,
            child: Pressable(
              onTap: onMore,
              child: Container(
                height: 30,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                alignment: Alignment.center,
                decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(12)),
                child: Text(t.healthSeeAll, style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text)),
              ),
            ),
          ),
      ]),
    );
  }

  Widget _notHere(GymColors gc, Exercise ex) {
    final place = fit.activePlace!;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: gc.bgRaised,
        border: Border.all(color: gc.warn.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(PhosphorIconsRegular.mapPin, size: 16, color: gc.warn),
              const SizedBox(width: 10),
              Expanded(
                child: Text(t.notHere(t.equipment(fit.gearMissing(ex)).toLowerCase(), place.name),
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 26),
            child: Text(t.notHereWhy, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          ),
          const SizedBox(height: 14),
          Text(t.altHere,
              style: AppTheme.f(10.5,
                  weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
          const SizedBox(height: 6),
          for (final alt in fit.alternativesHere(ex, 3)) _similarRow(gc, alt),
        ],
      ),
    );
  }

  String _setsLine(LoggedExercise e) {
    final rpe = e.sets.map((s) => s.rpe).whereType<double>().toList();
    final warm = e.sets.isNotEmpty && e.workingSets.isEmpty;
    final sets = warm ? '${t.setCount(e.sets.length)} · ${t.setTypeWarmup}' : t.setCount(e.sets.length);
    if (rpe.isEmpty) return sets;
    return '$sets · ${fit.effortLabel(rpe.reduce((a, b) => a > b ? a : b))}';
  }

  String _bestOf(LoggedExercise e, String mode) {
    final working = e.workingSets;
    if (working.isEmpty) return '';
    if (mode == 'cardio') {
      final km = working.fold<double>(0, (s, x) => s + (x.km ?? 0));
      return km > 0
          ? fit.distanceLabelFor(e.id, km)
          : durationLabel(working.fold<int>(0, (s, x) => s + (x.sec ?? 0)));
    }
    return durationLabel(working.fold<int>(0, (s, x) => (x.sec ?? 0) > s ? x.sec! : s));
  }

  Widget _historyRow(GymColors gc, ({DateTime date, LoggedExercise ex}) h, bool border, String mode) {
    final e = h.ex;
    if (mode.isNotEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          border: border ? Border(bottom: BorderSide(color: gc.border.withValues(alpha: 0.55))) : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_fmtDate(h.date), style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                  const SizedBox(height: 3),
                  Text(fit.setsSummary(e.sets, unit: true),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                  if (MachineTag.shows(e.id, e)) MachineTag(e.id, e),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(_bestOf(e, mode), style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
          ],
        ),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: border
            ? Border(bottom: BorderSide(color: gc.border.withValues(alpha: 0.55)))
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_fmtDate(h.date),
                    style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 3),
                Text(_setsLine(e),
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                if (MachineTag.shows(e.id, e)) MachineTag(e.id, e),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (e.sets.isNotEmpty && e.workingSets.isEmpty)
                Text(fit.weightLabel(e.sets.fold(0.0, (m, s) => s.weight > m ? s.weight : m)),
                    style: AppTheme.f(17, weight: FontWeight.w700, color: gc.textSecondary))
              else ...[
                Text(fit.weightLabel(fit.headlineWeight(e)),
                    style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 3),
                Text(t.volumeSuffix(fit.liftedLabel(e.volume)),
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _notesRow(GymColors gc, String exId) {
    final n = fit.notesFor(exId).length;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => fit.goNotes(exerciseId: exId, all: true),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              _rowIcon(gc, PhosphorIconsRegular.notebook, n > 0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titleCase(t.notes),
                        style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(n == 0 ? t.noteNoneForExercise : t.noteCount(n),
                        style: AppTheme.f(11.5,
                            weight: FontWeight.w500, color: gc.textSecondary)),
                  ],
                ),
              ),
              Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  Widget _startNowRow(GymColors gc, Exercise ex) {
    final open = fit.sessionOpen;
    return Semantics(
      button: true,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          fit.startWithExercise(ex.id);
        },
        scale: 0.98,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              _rowIcon(gc, PhosphorIconsRegular.personSimpleTaiChi, true),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(open ? t.stretchAddToSession : t.stretchStartNow,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(open ? t.stretchAddHint : t.stretchStartHint,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle),
                child: Icon(open ? PhosphorIconsBold.plus : PhosphorIconsFill.play, size: 14, color: gc.onEmber),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addToRoutineRow(BuildContext context, GymColors gc, Exercise ex) {
    final n = fit.routinesWith(ex.id);
    return Semantics(
      button: true,
      child: Pressable(
        onTap: () => _pickRoutine(context, ex),
        scale: 0.98,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              _rowIcon(gc, PhosphorIconsRegular.listPlus, n > 0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.addToRoutine, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(t.inRoutines(n),
                        style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                child: Icon(PhosphorIconsBold.plus, size: 14, color: gc.onEmber),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _pickRoutine(BuildContext context, Exercise ex) {
    final gc = context.gc;
    final routines = [
      for (final group in fit.routineGroups) ...fit.routinesInGroup(group),
      ...fit.routinesInGroup(''),
    ];
    void pick(BuildContext sheet, String? id) {
      Navigator.pop(sheet);
      fit.addToRoutineAndEdit(id, ex.id);
    }

    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.72),
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(titleCase(t.addToRoutine)),
            const SizedBox(height: 4),
            Text(exerciseName(ex),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            const SizedBox(height: 14),
            Flexible(
              child: OptionGroup(
                scroll: true,
                [
                  OptionItem(
                    t.newRoutineName,
                    icon: PhosphorIconsRegular.plus,
                    onTap: () => pick(sheet, null),
                  ),
                  for (final r in routines)
                    OptionItem(
                      fit.routineTitle(r),
                      detail: fit.routineHas(r.id, ex.id)
                          ? t.alreadyInRoutine
                          : (r.group.isEmpty ? null : r.group),
                      selected: fit.routineHas(r.id, ex.id),
                      onTap: () => pick(sheet, r.id),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _similarRow(GymColors gc, Exercise s) {
    return GestureDetector(
      onTap: () => fit.openExercise(s.id),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.fromLTRB(12, 9, 14, 9),
        decoration: BoxDecoration(
          color: gc.bgRaised,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 48,
              child: ExerciseMedia(ex: s, height: 48, radius: 12, bordered: false),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(exerciseName(s),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                  const SizedBox(height: 4),
                  Text(t.equipment(s.equipment),
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                ],
              ),
            ),
            SvgPathIcon(Ic.chevronRight, size: 15, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _meta(GymColors gc, String label, String value, {VoidCallback? onTap}) {
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          Flexible(child: _cardLabel(gc, label)),
          if (onTap != null) ...[
            const SizedBox(width: 4),
            Icon(PhosphorIconsRegular.pencilSimple, size: 11, color: gc.textTertiary),
          ],
        ]),
        const SizedBox(height: 5),
        Text(value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
      ],
    );
    return Flexible(
      child: onTap == null
          ? column
          : Semantics(
              button: true,
              child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: column),
            ),
    );
  }

  void _editSecondary(BuildContext context, String id) {
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final ex = fit.exerciseById(id);
          if (ex == null) return const SizedBox.shrink();
          return Container(
            padding: sheetPad(sheet),
            decoration: sheetDecoration(gc),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(),
                const SizedBox(height: 16),
                SheetTitle(exerciseName(ex), subtitle: t.secondaryPickHint),
                const SizedBox(height: 16),
                Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final m in kMuscles)
                    if (m.id != ex.primary)
                      Pill(
                        label: t.muscle(m.id),
                        bg: ex.secondary.contains(m.id) ? gc.ember : gc.bgRaised2,
                        fg: ex.secondary.contains(m.id) ? gc.onEmber : gc.textSecondary,
                        vPad: 7,
                        onTap: () => fit.setSecondary(
                            id,
                            ex.secondary.contains(m.id)
                                ? [...ex.secondary.where((s) => s != m.id)]
                                : [...ex.secondary, m.id]),
                      ),
                ]),
                if (fit.hasSecondaryOverride(id))
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => fit.resetSecondary(id),
                    child: Container(
                      height: 44,
                      margin: const EdgeInsets.only(top: 8),
                      alignment: Alignment.center,
                      child: Text(t.alarmReset,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: gc.accent)),
                    ),
                  )
                else
                  const SizedBox(height: 18),
                PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Exercise ex) async {
    final ok = await askConfirm(
      context,
      title: t.deleteExerciseTitle,
      body: t.deleteExerciseBody(exerciseName(ex)),
      confirmLabel: t.delete,
      danger: true,
    );
    if (!ok) return;
    fit.closeExerciseDetail();
    fit.deleteCustomExercise(ex.id);
  }

  Future<void> _merge(BuildContext context, Exercise ex) async {
    final toId = await showAppSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _MergeTargetSheet(from: ex),
    );
    if (toId == null || !context.mounted) return;
    final to = fit.exerciseById(toId);
    if (to == null) return;
    final ok = await askConfirm(
      context,
      title: t.mergeExerciseTitle,
      body: t.mergeExerciseBody(exerciseName(ex), exerciseName(to)),
      confirmLabel: t.mergeExercise,
    );
    if (!ok || !context.mounted) return;
    fit.mergeExerciseInto(ex.id, to.id);
    showNotchToast(
      context,
      t.mergedToast,
      subtitle: exerciseName(to),
      icon: PhosphorIconsRegular.gitMerge,
      accent: context.gc.accent,
    );
  }

  void _toggleArchived(BuildContext context, Exercise ex) {
    fit.toggleArchived(ex.id);
    if (!fit.isArchived(ex.id)) return;
    showNotchToast(
      context,
      t.archivedToast,
      subtitle: t.archivedToastHint,
      icon: PhosphorIconsFill.archive,
      accent: context.gc.accent,
      action: t.undo,
      onTap: () => fit.toggleArchived(ex.id),
      duration: const Duration(milliseconds: 3600),
    );
  }

  Widget _archivedBanner(GymColors gc, Exercise ex) => Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Icon(PhosphorIconsFill.archive, size: 17, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(t.archivedBanner,
                style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.text, height: 1.35)),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => fit.toggleArchived(ex.id),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Text(t.restoreExercise,
                  style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent)),
            ),
          ),
        ]),
      );

  Widget _bests(GymColors gc, String id, PrKind record) {
    final set = record == PrKind.weight ? fit.bestSet(id) : null;
    final kind = record == PrKind.weight && fit.isAssisted(id) ? PrKind.reps : record;
    final work = fit.bestWorkout(id, kind);
    if (work == null) return const SizedBox.shrink();
    Widget cell(String label, String value, DateTime date) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _cardLabel(gc, label),
            const SizedBox(height: 6),
            FitText(value, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1)),
            const SizedBox(height: 4),
            Text(_fmtDate(date), style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
          ]),
        );
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(children: [
        if (set != null) cell(t.prBestSet, ltr('${fit.weightLabel(set.set.weight)} × ${set.set.reps}'), set.date),
        if (set != null) const SizedBox(width: 12),
        cell(t.prBestWorkout, fit.bestWorkoutLabel(work.score, kind), work.date),
      ]),
    );
  }

  Widget _cardLabel(GymColors gc, String label) => FitText(label.toUpperCase(),
      style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4));

  Widget _section(GymColors gc, String label) => Text(titleCase(label),
      style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text));

  Widget _group(GymColors gc, List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (int i = 0; i < rows.length; i++) ...[
            rows[i],
            if (i < rows.length - 1)
              Container(
                height: 1,
                margin: const EdgeInsetsDirectional.only(start: 16),
                color: gc.border.withValues(alpha: 0.55),
              ),
          ],
        ],
      ),
    );
  }

  Widget _step(GymColors gc, int n, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(color: gc.emberSoft, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text('$n', style: AppTheme.f(12, weight: FontWeight.w700, color: gc.ember)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text,
              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.5)),
        ),
      ],
    );
  }

  Widget _star(GymColors gc, bool fav) => FavoriteStar(on: fav);

  Widget _stackRow(BuildContext context, GymColors gc, String id) {
    final stack = fit.ownStackFor(id);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => showWeightStackSheet(context, id),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(children: [
          _rowIcon(gc, PhosphorIconsRegular.stack, stack != null),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.weightStack, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
              const SizedBox(height: 3),
              Text(
                  stack == null
                      ? t.weightStackOff
                      : '${fit.weightValueFor(id, stack.first)}–${fit.weightValueFor(id, stack.last)} ${fit.unitsFor(id)} · ${t.stackCount(stack.length)}',
                  style: AppTheme.f(11.5, weight: FontWeight.w500, color: stack != null ? gc.accent : gc.textSecondary)),
            ]),
          ),
          Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
        ]),
      ),
    );
  }

  Widget _repHoldRow(GymColors gc, String id) {
    final secs = fit.repHoldFor(id);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        _rowIcon(gc, PhosphorIconsRegular.hourglassMedium, secs > 0),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.repHold, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
            const SizedBox(height: 3),
            Text(secs > 0 ? t.repHoldOn : t.repHoldHint,
                style: AppTheme.f(11.5, weight: FontWeight.w500, color: secs > 0 ? gc.accent : gc.textSecondary)),
          ]),
        ),
        const SizedBox(width: 12),
        StepperControl(
          value: secs == 0 ? t.restOff : '$secs s',
          minWidth: 44,
          btnSize: 30,
          onDec: () => fit.cycleRepHold(id, -1),
          onInc: () => fit.cycleRepHold(id, 1),
        ),
      ]),
    );
  }

  Widget _holdProgressRow(GymColors gc, String id) {
    final step = fit.holdStepFor(id);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        _rowIcon(gc, PhosphorIconsRegular.trendUp, step > 0),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t.holdProgress, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
            const SizedBox(height: 3),
            Text(step > 0 ? t.holdProgressOn(step) : t.holdProgressHint,
                style: AppTheme.f(11.5, weight: FontWeight.w500, color: step > 0 ? gc.accent : gc.textSecondary)),
          ]),
        ),
        const SizedBox(width: 12),
        StepperControl(
          value: step == 0 ? t.restOff : '+$step s',
          minWidth: 44,
          btnSize: 30,
          onDec: () => fit.cycleHoldStep(id, -1),
          onInc: () => fit.cycleHoldStep(id, 1),
        ),
      ]),
    );
  }

  Widget _restRow(GymColors gc, String id) {
    final custom = fit.hasCustomRest(id);
    final seconds = fit.restFor(id);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _rowIcon(gc, PhosphorIconsRegular.timer, custom),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titleCase(t.restForExercise),
                    style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                const SizedBox(height: 3),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: custom ? () => fit.setExerciseRest(id, null) : null,
                  child: Text(custom ? t.restCustom : t.restUsingDefault,
                      style: AppTheme.f(11.5,
                          weight: FontWeight.w500,
                          color: custom ? gc.accent : gc.textSecondary)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StepperControl(
            value: seconds == 0 ? t.restOff : clockLabel(seconds),
            minWidth: 44,
            btnSize: 30,
            gap: 3,
            fontSize: 14,
            btnRadius: 10,
            onDec: () => fit.setExerciseRest(id, seconds - 15),
            onInc: () => fit.setExerciseRest(id, seconds + 15),
            onEdit: () async {
              final v = await askRuler(context,
                  title: t.restForExercise,
                  value: seconds.toDouble(),
                  min: 0,
                  max: 600,
                  step: 5,
                  majorEvery: 6,
                  format: (v) => clockLabel(v.round()),
                  tickLabel: (v) => clockLabel(v.round()));
              if (v != null) fit.setExerciseRest(id, v.round());
            },
          ),
        ],
      ),
    );
  }

  Widget _bodyShareRow(GymColors gc, String id) {
    final own = fit.hasOwnBodyShare(id);
    final pct = fit.bodyShareOf(id);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _rowIcon(gc, PhosphorIconsRegular.percent, own),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titleCase(t.bodyShareSetting), style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                const SizedBox(height: 3),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: own ? () => fit.setBodyShare(id, null) : null,
                  child: Text(own ? t.bodyShareCustom(fit.bodyShareDefault(id)) : t.bodyShareHint,
                      style: AppTheme.f(11.5, weight: FontWeight.w500, color: own ? gc.accent : gc.textSecondary, height: 1.3)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StepperControl(
            value: ltr('$pct %'),
            minWidth: 52,
            btnSize: 30,
            gap: 3,
            fontSize: 14,
            btnRadius: 10,
            onDec: () => fit.setBodyShare(id, pct - 5),
            onInc: () => fit.setBodyShare(id, pct + 5),
            onEdit: () async {
              final v = await askNumber(context, title: t.bodyShareSetting, initial: '$pct', decimal: false);
              if (v != null) fit.setBodyShare(id, v.round());
            },
          ),
        ],
      ),
    );
  }

  Widget _barRow(BuildContext context, GymColors gc, Exercise ex) {
    final own = fit.hasOwnBar(ex.id);
    final bar = fit.barKgOf(ex.id);
    void open() => showBarSheet(context, ex.id);
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: open,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(children: [
            _rowIcon(gc, PhosphorIconsRegular.barbell, own),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(titleCase(t.barWeightExercise), style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                const SizedBox(height: 3),
                Text(t.barWeightHint, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ]),
            ),
            const SizedBox(width: 12),
            Text(bar > 0 ? kgWord(ex.id, bar) : t.barNotCounted,
                style: AppTheme.f(14, weight: FontWeight.w700, color: own ? gc.accent : gc.text)),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }

  Widget _rowIcon(GymColors gc, IconData icon, bool on) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 14),
        child: SizedBox(
          width: 22,
          child: Icon(icon, size: 19, color: on ? gc.text : gc.textSecondary),
        ),
      );

  Widget _nextCard(GymColors gc, String id) {
    final up = fit.nextTarget(id)?.up ?? fit.holdGoesUp(id);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: gc.bgRaised,
        border: Border.all(color: up ? gc.ember : gc.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          SvgPathIcon(Ic.trendUp, size: 18, color: up ? gc.ember : gc.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.nextTime,
                    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
                if (fit.nextWhy(id) case final why?) ...[
                  const SizedBox(height: 2),
                  Text(why, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(fit.nextTargetLabel(id)!,
              style: AppTheme.f(20, weight: FontWeight.w800, color: up ? gc.ember : gc.text)),
        ],
      ),
    );
  }

  Widget _keepCountingRow(GymColors gc, String id) => _switchRow(
        gc,
        PhosphorIconsRegular.timer,
        t.keepCounting,
        t.keepCountingHint,
        fit.keepsCounting(id),
        () => fit.toggleKeepCounting(id),
      );

  Widget _switchRow(GymColors gc, IconData icon, String title, String hint, bool on,
      VoidCallback onTap) {
    return Semantics(
      button: true,
      toggled: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _rowIcon(gc, icon, on),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(hint,
                        style: AppTheme.f(11.5,
                            weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              TinySwitch(on: on),
            ],
          ),
        ),
      ),
    );
  }

  Widget _progressRow(BuildContext context, GymColors gc, String id) {
    final on = fit.hasProgress(id);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => showProgressionSheet(context, id),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 14),
              child: SizedBox(
                width: 22,
                child: SvgPathIcon(Ic.trendUp, size: 19, color: on ? gc.text : gc.textSecondary),
              ),
            ),
            Expanded(
              child: Text(t.progression, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(progressRuleName(fit.progressRule(id)),
                  textAlign: TextAlign.end,
                  style: AppTheme.f(13, weight: FontWeight.w600, color: on ? gc.accent : gc.textSecondary)),
            ),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _repsOnlyRow(GymColors gc, String id, bool on) {
    return Semantics(
      button: true,
      toggled: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => fit.toggleRepsOnly(id),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _rowIcon(gc, PhosphorIconsRegular.scales, on),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fit.isTimed(id) ? t.timeOnly : t.repsOnly,
                        style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(t.repsOnlyHint,
                        style: AppTheme.f(11.5,
                            weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              TinySwitch(on: on),
            ],
          ),
        ),
      ),
    );
  }

  String _modeName(String mode) => switch (mode) {
        'cardio' => t.typeCardio,
        'time' => t.typeTime,
        _ => t.typeReps,
      };

  Widget _modeRow(BuildContext context, GymColors gc, String id, String mode) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _pickMode(context, id),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            _rowIcon(gc, mode == 'cardio' ? PhosphorIconsRegular.personSimpleRun : PhosphorIconsRegular.listNumbers,
                mode.isNotEmpty),
            Expanded(
              child: Text(t.exerciseTypeLabel,
                  style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
            ),
            const SizedBox(width: 12),
            Flexible(
              child: Text(_modeName(mode),
                  textAlign: TextAlign.end, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
            ),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  void _pickMode(BuildContext context, String id) {
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final now = fit.modeOf(id);
          return Container(
            padding: sheetPad(sheet),
            decoration: sheetDecoration(gc),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(),
                const SizedBox(height: 16),
                SheetTitle(t.exerciseTypeLabel),
                const SizedBox(height: 14),
                OptionGroup([
                  for (final (value, icon) in [
                    ('', PhosphorIconsRegular.barbell),
                    ('time', PhosphorIconsRegular.timer),
                    ('cardio', PhosphorIconsRegular.personSimpleRun),
                  ])
                    OptionItem(
                      _modeName(value),
                      icon: icon,
                      selected: now == value,
                      onTap: () {
                        fit.setExerciseMode(id, value);
                        Navigator.of(sheet).pop();
                      },
                    ),
                ]),
                const SizedBox(height: 12),
                Text(t.exerciseTypeHint,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _mediaBtn(GymColors gc, IconData icon, String semantic, VoidCallback onTap) {
    return Semantics(
      button: true,
      label: semantic,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: gc.bg.withValues(alpha: 0.82),
            shape: BoxShape.circle,
            border: Border.all(color: gc.border),
          ),
          child: Icon(icon, size: 16, color: gc.text),
        ),
      ),
    );
  }
}

class _MergeTargetSheet extends StatefulWidget {
  const _MergeTargetSheet({required this.from});

  final Exercise from;

  @override
  State<_MergeTargetSheet> createState() => _MergeTargetSheetState();
}

class _MergeTargetSheetState extends State<_MergeTargetSheet> {
  final TextEditingController _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final all = fit.mergeTargets(widget.from.id);
    final results = _q.text.trim().isEmpty ? all.take(40).toList() : all.where(exerciseSearch(_q.text)).take(60).toList();

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.72,
        padding: sheetPad(context, bottom: 16),
        decoration: sheetDecoration(gc),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.mergeExerciseInto(exerciseName(widget.from))),
            const SizedBox(height: 14),
            SearchField(
              controller: _q,
              hint: t.searchAllExercises,
              color: gc.bgRaised2,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Flexible(
              child: OptionGroup(
                scroll: true,
                [
                  for (final ex in results)
                    OptionItem(
                      exerciseName(ex),
                      detail: muscleLabel(ex.primary),
                      onTap: () => Navigator.of(context).pop(ex.id),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
