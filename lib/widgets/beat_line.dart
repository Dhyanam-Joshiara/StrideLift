import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/beat_last.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_history_sheet.dart';
import 'ui_kit.dart';

String startsBig(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

String beatDay(DateTime day) => switch (daysBetween(dayOf(day), todayDate())) {
      <= 0 => t.beatToday,
      < 7 => t.weekdayInline(dayOf(day).weekday),
      _ => t.beatLastTime,
    };

String beatText(String id, BeatLast b, DateTime on) {
  final day = beatDay(on);
  final n = b.by.abs();
  switch (b.unit) {
    case BeatUnit.reps:
      return b.by == 0 ? t.beatLevel(day) : b.by > 0 ? t.beatRepsAhead(n, day) : startsBig(t.beatRepsBehind(n, day));
    case BeatUnit.seconds:
      return b.by == 0 ? t.beatLevel(day) : b.by > 0 ? t.beatSecAhead(n, day) : startsBig(t.beatSecBehind(n, day));
    case BeatUnit.weight:
      final by = fit.weightValueFor(id, b.kg.abs());
      if (b.sets > 1 && by == '0') {
        return b.by == 0 ? t.beatLevel(day) : b.by > 0 ? t.beatAhead(day) : startsBig(t.beatBehind(day));
      }
      final kg = ltr('$by ${fit.unitsFor(id)}');
      final more = b.kg > 0;
      final change = fit.isAssisted(id) ? (more ? t.beatLessHelp(kg) : t.beatMoreHelp(kg)) : (more ? t.beatHeavier(kg) : t.beatLighter(kg));
      return b.by > 0
          ? t.beatAheadBy(day, change)
          : b.by == 0
              ? t.beatLevelBy(day, change)
              : more
                  ? t.beatHeavierFewer(day, change)
                  : t.beatOnlyBy(day, change);
  }
}

IconData standIcon(int sign) => sign > 0
    ? PhosphorIconsBold.arrowUp
    : sign == 0
        ? PhosphorIconsBold.equals
        : PhosphorIconsBold.clockCounterClockwise;

class BeatLine extends StatelessWidget {
  const BeatLine(this.exIdx, this.view, {super.key, this.short = false});

  final int exIdx;
  final BeatView view;
  final bool short;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final id = fit.session!.exercises[exIdx].id;
    final stand = view.stand;
    final ahead = (stand?.sign ?? 0) > 0;
    final quiet = AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary);
    if (stand == null) {
      return _tap(context, id, [
        Text(startsBig(beatDay(view.day)), style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
        const SizedBox(width: 8),
        Flexible(child: Text(fit.lastWordsFor(id, fit.nthInSession(fit.session!.exercises[exIdx])) ?? '', style: quiet)),
      ]);
    }
    final text = beatText(id, stand, view.day);
    final next = view.next;
    final then = next == null || short ? null : t.beatThisSet(next.n, fit.loggedSetLabel(next.set.main, id: id, unit: true));
    return _tap(context, id, [
      Icon(standIcon(stand.sign), size: 11, color: ahead ? gc.sage : gc.textTertiary),
      const SizedBox(width: 6),
      Flexible(
        child: LayoutBuilder(builder: (context, box) {
          final main = TextSpan(text: text, style: AppTheme.f(12.5, weight: FontWeight.w700, color: ahead ? gc.text : gc.textSecondary));
          if (then == null) return Text.rich(main);
          final both = TextSpan(children: [main, TextSpan(text: ' · $then', style: quiet)]);
          final painter = TextPainter(
              text: both, textDirection: Directionality.of(context), textScaler: MediaQuery.textScalerOf(context), maxLines: 1)
            ..layout(maxWidth: box.maxWidth * 0.94);
          final fits = !painter.didExceedMaxLines;
          painter.dispose();
          return fits ? Text.rich(both, maxLines: 1, overflow: TextOverflow.ellipsis) : Text.rich(main);
        }),
      ),
    ]);
  }

  Widget _tap(BuildContext context, String id, List<Widget> children) => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => showExerciseHistorySheet(context, id),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              ...children,
              const SizedBox(width: 4),
              Icon(PhosphorIconsRegular.caretRight, size: 11, color: context.gc.textTertiary),
            ]),
          ),
        ),
      );
}

class BeatTotalCard extends StatelessWidget {
  const BeatTotalCard(this.total, {super.key, this.flat = false});

  final BeatTotal total;
  final bool flat;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final reps = total.reps;
    final up = total.sign > 0 || total.ahead > 0 && reps == null;
    final text = reps != null
        ? (reps > 0 ? t.beatTotalReps(reps) : reps == 0 ? t.beatTotalLevel : t.beatTotalBehind(-reps))
        : total.ahead > 0
            ? t.beatTotalSome(total.ahead, total.count)
            : total.behind > 0
                ? t.beatTotalLess
                : t.beatTotalLevel;
    final row = Row(children: [
        SizedBox(width: 40, child: Icon(up ? PhosphorIconsBold.arrowUp : standIcon(total.sign), size: 24, color: up ? gc.sage : gc.textSecondary)),
        const SizedBox(width: 8),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(text, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
            const SizedBox(height: 2),
            Text(total.sign < 0 ? t.beatTotalCalm : t.beatTotalSub,
                style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      ]);
    if (flat) return row;
    return SoftCard(radius: 20, padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13), child: row);
  }
}
