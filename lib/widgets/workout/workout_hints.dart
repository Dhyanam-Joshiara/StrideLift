import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/live_session.dart';
import '../../models/next_set_advice.dart' show AdviceKind;
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../beat_line.dart';
import '../exercise_history_sheet.dart';
import '../exercise_preview.dart';
import '../look/look_kit.dart';
import '../part_hints.dart';
import '../ui_kit.dart' show Pressable;
import '../weight_hint.dart';
import '../workout_notes.dart';
import 'bar_sheet.dart';
import 'set_words.dart' show noteLine;

bool coaches(SessionExercise ex) =>
    fit.barWeightNote(ex.id) != null || fit.session?.manual != true && fit.trained != 'regular' && fit.neverDone(ex.id);

final lastTimeSaid = ValueNotifier<String?>(null);

class WorkoutHints extends StatefulWidget {
  const WorkoutHints(
    this.exIdx, {
    super.key,
    this.slim = false,
    this.speaks = true,
    this.coach = true,
    this.beat = false,
    this.tight = false,
    this.onLeft,
    this.padding = EdgeInsets.zero,
  });

  final int exIdx;
  final bool slim;
  final bool speaks;
  final bool coach;
  final bool beat;
  final bool tight;
  final void Function(List<SessionExercise> left)? onLeft;
  final EdgeInsets padding;

  static bool speaking(int i) =>
      !fit.idleAsking &&
      (fit.leftoverAsk.isEmpty || fit.hintFor(i)?.kind == AdviceKind.pain) &&
      (WeightHintCard.shows(i) || fit.oldBarAsk(i) != null || PartHint.offers);

  static bool pinned(SessionExercise ex) => WorkoutNoteStrip.offers(ex.id, slot: ex.routineSlot);

  @override
  State<WorkoutHints> createState() => _WorkoutHintsState();
}

class _WorkoutHintsState extends State<WorkoutHints> {
  bool _all = false;
  bool _early = false;

  void _tell(String? id) {
    if (lastTimeSaid.value == id) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => lastTimeSaid.value = mounted ? id : null);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) => lastTimeSaid.value = null);
    super.dispose();
  }

  List<Widget> _rows(BuildContext context, SessionExercise ex) {
    final i = widget.exIdx;
    final id = ex.id;
    final nth = fit.nthInSession(ex);
    final left = fit.leftoverAsk;
    final hint = fit.hintFor(i);
    final pain = hint?.kind == AdviceKind.pain;
    final quiet = fit.idleAsking || !widget.speaks;
    final ask = !quiet && left.isEmpty && hint == null ? fit.oldBarAsk(i) : null;
    final weight = !quiet && (left.isEmpty || pain) && hint != null;
    final folded = !quiet && left.isEmpty && hint == null && WeightHintCard.folded(i);
    final beat = fit.beatFor(i);
    final early = _early = weight && !pain && !widget.tight && left.isEmpty && PartHint.early;
    Widget card() => WeightHintCard(i, key: ValueKey('hint-$id'), slim: widget.slim || !weight || early);
    _tell(weight && !pain && !widget.slim && !early ? id : null);
    return [
      if (weight && pain) card(),
      if (!quiet && left.isNotEmpty && widget.onLeft != null)
        SlimRow(
            icon: PhosphorIconsRegular.listChecks,
            text: t.leftSlim([for (final e in left) t.catalogName(e.id, e.name)].join(', ')),
            onTap: () => widget.onLeft!(left)),
      if (weight && !pain) card(),
      if (ask != null) OldBarAsk(id, ask, key: ValueKey('bar-$id'), whole: () => ex.sets.where((s) => !s.done).firstOrNull?.weight),
      if (early) const PartHint(slim: true, beside: true),
      if (!quiet && ask == null && PartHint.offers) PartHint(slim: true, lines: widget.tight || lookNarrow(context) && lookBig(context) ? 3 : 6),
      if (!weight && !folded && ask == null && !fit.lastUnderBar(id) && !fit.hintSpeaksFor(id) && fit.lastSummaryFor(id, nth) != null)
        if (fit.nextTargetLabel(id) case final next?)
          HintRow(
            icon: PhosphorIconsRegular.trendUp,
            title: t.lwPlan(next),
            body: fit.nextWhy(id) ?? '',
            onTap: () => showExerciseHistorySheet(context, id),
          ),
      if (widget.coach && coaches(ex))
        _coach(context, id, !ex.sets.any((x) => x.done))
      else if (fit.session?.manual != true && fit.lastSummaryFor(id, nth) == null && fit.exerciseById(id) != null)
        _coach(context, id, false),
      if (WorkoutNoteStrip.offers(id, slot: ex.routineSlot)) WorkoutNoteStrip(exerciseId: id, slot: ex.routineSlot),
      if (fit.lastSetNotes(id, nth) case final notes when notes.isNotEmpty)
        HintRow(
          icon: PhosphorIconsRegular.clockCounterClockwise,
          title: t.lastTimeNotes,
          body: [for (final (n, note) in notes) noteLine(n, note.replaceAll(RegExp(r'\s*\n\s*'), ' '))].join('\n'),
          onTap: () => showExerciseHistorySheet(context, id),
        ),
      if (widget.beat && beat != null && beat.stand != null) BeatLine(i, beat, short: true),
      if (folded) card(),
    ];
  }

  Widget _coach(BuildContext context, String id, bool words) {
    final def = fit.exerciseById(id);
    final bar = fit.barWeightNote(id);
    final live = fit.session?.manual != true;
    final fresh = !fit.didBefore(id);
    return HintRow(
      icon: PhosphorIconsRegular.personSimpleTaiChi,
      title: live ? t.howToDoIt : null,
      body: [
        if (words && live && fresh) t.firstTimeLight,
        if (words && bar != null) t.barAlready(bar) else if (words && !fit.newToTheBar && fit.barSaid(id)) t.firstTimeBar,
      ].join(' '),
      onTap: def == null ? null : () => showExercisePreview(context, def, details: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ex = fit.session?.exercises.elementAtOrNull(widget.exIdx);
    if (ex == null) return const SizedBox.shrink();
    final gc = context.gc;
    final rows = _rows(context, ex);
    if (rows.isEmpty) return const SizedBox(width: double.infinity);
    final shown = _early ? 2 : 1;
    final more = rows.length - shown;
    final tiny = lookNarrow(context) && lookBig(context);
    final all = Padding(
      padding: widget.padding,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
        Row(children: [
          Expanded(child: rows.first),
          if (more > 0) ...[
            const SizedBox(width: 6),
            Semantics(
              button: true,
              expanded: _all,
              label: t.lwMoreHints(more),
              excludeSemantics: true,
              onTap: () => setState(() => _all = !_all),
              child: Pressable(
                scale: 0.94,
                onTap: () => setState(() => _all = !_all),
                child: Container(
                  constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: _all
                        ? Icon(PhosphorIconsBold.caretUp, size: 16, color: gc.textSecondary)
                        : Text('+$more', style: AppTheme.f(15, weight: FontWeight.w700, color: gc.textSecondary)),
                  ),
                ),
              ),
            ),
          ],
        ]),
        for (final row in _all ? rows.skip(1) : rows.take(shown).skip(1)) ...[const SizedBox(height: 8), row],
      ]),
    );
    return tiny ? MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: all) : all;
  }
}

class HintRow extends StatelessWidget {
  const HintRow({super.key, required this.icon, required this.body, this.title, this.onTap});

  final IconData icon;
  final String? title;
  final String body;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final head = title;
    return Semantics(
      button: onTap != null,
      child: Pressable(
        scale: 0.98,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsetsDirectional.fromSTEB(14, 9, 12, 10),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            Icon(icon, size: 22, color: gc.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (head != null) Text(head, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                if (body.isNotEmpty) ...[
                  if (head != null) const SizedBox(height: 2),
                  Text(body,
                      maxLines: lookNarrow(context) && lookBig(context) ? 5 : null,
                      overflow: lookNarrow(context) && lookBig(context) ? TextOverflow.ellipsis : null,
                      style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ],
              ]),
            ),
            if (onTap != null) ...[
              const SizedBox(width: 6),
              Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textSecondary),
            ],
          ]),
        ),
      ),
    );
  }
}
