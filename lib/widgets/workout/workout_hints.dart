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
import '../part_hints.dart';
import '../ui_kit.dart' show Pressable;
import '../weight_hint.dart';
import '../workout_notes.dart';

bool coaches(SessionExercise ex) =>
    fit.barWeightNote(ex.id) != null || fit.session?.manual != true && fit.trained != 'regular' && fit.neverDone(ex.id);

class WorkoutHints extends StatefulWidget {
  const WorkoutHints(
    this.exIdx, {
    super.key,
    this.slim = false,
    this.speaks = true,
    this.coach = true,
    this.beat = false,
    this.onLeft,
    this.padding = EdgeInsets.zero,
  });

  final int exIdx;
  final bool slim;
  final bool speaks;
  final bool coach;
  final bool beat;
  final void Function(List<SessionExercise> left)? onLeft;
  final EdgeInsets padding;

  static bool speaking(int i) =>
      !fit.idleAsking &&
      (fit.leftoverAsk.isEmpty || fit.hintFor(i)?.kind == AdviceKind.pain) &&
      (WeightHintCard.shows(i) || PartHint.offers);

  static bool pinned(SessionExercise ex) => WorkoutNoteStrip.offers(ex.id, slot: ex.routineSlot);

  @override
  State<WorkoutHints> createState() => _WorkoutHintsState();
}

class _WorkoutHintsState extends State<WorkoutHints> {
  bool _all = false;

  List<Widget> _rows(BuildContext context, SessionExercise ex) {
    final i = widget.exIdx;
    final id = ex.id;
    final nth = fit.nthInSession(ex);
    final left = fit.leftoverAsk;
    final hint = fit.hintFor(i);
    final pain = hint?.kind == AdviceKind.pain;
    final quiet = fit.idleAsking || !widget.speaks;
    final weight = !quiet && (left.isEmpty || pain) && hint != null;
    final folded = !quiet && left.isEmpty && hint == null && WeightHintCard.folded(i);
    final beat = fit.beatFor(i);
    Widget card() => WeightHintCard(i, key: ValueKey('hint-$id'), slim: widget.slim || !weight);
    return [
      if (weight && pain) card(),
      if (!quiet && left.isNotEmpty && widget.onLeft != null)
        SlimRow(
            icon: PhosphorIconsRegular.listChecks,
            text: t.leftSlim([for (final e in left) t.catalogName(e.id, e.name)].join(', ')),
            onTap: () => widget.onLeft!(left)),
      if (weight && !pain) card(),
      if (!quiet && PartHint.offers) const PartHint(slim: true),
      if (!weight && !folded && !fit.hintSpeaksFor(id) && fit.lastSummaryFor(id, nth) != null)
        if (fit.nextTargetLabel(id) case final next?)
          HintRow(
            icon: PhosphorIconsRegular.trendUp,
            title: t.lwPlan(next),
            body: fit.nextWhy(id) ?? '',
            onTap: () => showExerciseHistorySheet(context, id),
          ),
      if (widget.coach && coaches(ex)) _coach(context, id),
      if (WorkoutNoteStrip.offers(id, slot: ex.routineSlot)) WorkoutNoteStrip(exerciseId: id, slot: ex.routineSlot),
      if (fit.lastSetNotes(id, nth).isNotEmpty) LastSetNotes(exerciseId: id, nth: nth),
      if (widget.beat && beat != null && beat.stand != null) BeatLine(i, beat, short: true),
      if (folded) card(),
    ];
  }

  Widget _coach(BuildContext context, String id) {
    final def = fit.exerciseById(id);
    final bar = fit.barWeightNote(id);
    final live = fit.session?.manual != true;
    return HintRow(
      icon: PhosphorIconsRegular.personSimpleTaiChi,
      title: live ? t.howToDoIt : null,
      body: [
        if (live) t.firstTimeLight,
        if (bar != null) t.barAlready(bar) else if (!fit.newToTheBar && def?.equipment == 'Barbell') t.firstTimeBar,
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
    final more = rows.length - 1;
    return Padding(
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
        if (_all)
          for (final row in rows.skip(1)) ...[const SizedBox(height: 8), row],
      ]),
    );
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
                  Text(body, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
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
