import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/cycle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'cycle_parts.dart';
import 'cycle_sheets.dart';

class CycleCalendar extends StatefulWidget {
  const CycleCalendar({super.key});

  @override
  State<CycleCalendar> createState() => _CycleCalendarState();
}

class _CycleCalendarState extends State<CycleCalendar> {
  late DateTime _month = DateTime.utc(fit.cycleToday.year, fit.cycleToday.month);

  bool get _hasNext => cycleDays(cycleShift(fit.cycleToday, 62), _month) < -30;

  void _shift(int by) {
    if (by > 0 && !_hasNext) return;
    HapticFeedback.selectionClick();
    setState(() => _month = DateTime.utc(_month.year, _month.month + by));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final from = cycleDate(fit.weekStartOf(DateTime(_month.year, _month.month)));
    final last = DateTime.utc(_month.year, _month.month + 1, 0);
    final rows = cycleDays(from, last) ~/ 7 + 1;
    final predicts = fit.cycle.life.predicts;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 300) return;
        final back = Directionality.of(context) == TextDirection.rtl ? v < 0 : v > 0;
        _shift(back ? -1 : 1);
      },
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(t.monthYear(_month),
                  maxLines: 1, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
            ),
          ),
          _arrow(gc, PhosphorIconsBold.caretLeft, t.notePrevMonth, () => _shift(-1)),
          _arrow(gc, PhosphorIconsBold.caretRight, t.noteNextMonth, _hasNext ? () => _shift(1) : null),
        ]),
        const SizedBox(height: 6),
        ExcludeSemantics(
          child: Row(children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(t.weekdayInitial(fit.weekdayAt(i)).toUpperCase(),
                      style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary)),
                ),
              ),
          ]),
        ),
        const SizedBox(height: 4),
        for (var r = 0; r < rows; r++)
          Row(children: [
            for (var c = 0; c < 7; c++) Expanded(child: _day(context, gc, cycleShift(from, r * 7 + c))),
          ]),
        const SizedBox(height: 12),
        Wrap(spacing: 16, runSpacing: 8, children: [
          _legend(gc, _dot(gc, solid: true), predicts ? '${t.cycPeriod}: ${t.cycLogged.toLowerCase()}' : t.cycLogged),
          if (predicts) ...[
            _legend(gc, _dot(gc, solid: false), '${t.cycPeriod}: ${t.cycEstimated}'),
            _legend(gc, Icon(cyclePhaseIcon(CyclePhase.ovulation), size: 14, color: cyclePhaseColor(gc, CyclePhase.ovulation)),
                '${t.cycOvulation}: ${t.cycEstimated}'),
          ],
          _legend(gc, Container(width: 6, height: 6, decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle)),
              t.cycSigns),
        ]),
        const SizedBox(height: 10),
        Text(t.cycOpenDay, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
      ]),
    );
  }

  Widget _legend(GymColors gc, Widget mark, String label) => Row(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(width: 16, child: Center(child: mark)),
        const SizedBox(width: 6),
        Flexible(child: Text(label, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary))),
      ]);

  Widget _dot(GymColors gc, {required bool solid}) => Container(
        width: 14,
        height: 14,
        decoration: _mark(gc, solid: solid),
      );

  BoxDecoration _mark(GymColors gc, {required bool solid}) {
    final red = cyclePhaseColor(gc, CyclePhase.period);
    return BoxDecoration(
      shape: BoxShape.circle,
      color: solid ? red : red.withValues(alpha: 0.14),
      border: solid ? null : Border.all(color: red.withValues(alpha: 0.6), width: 1.2),
    );
  }

  Widget _arrow(GymColors gc, IconData icon, String label, VoidCallback? onTap) => Semantics(
        button: true,
        enabled: onTap != null,
        label: label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(icon, size: 16, color: onTap == null ? gc.textTertiary.withValues(alpha: 0.35) : gc.textSecondary),
          ),
        ),
      );

  Widget _day(BuildContext context, GymColors gc, DateTime day) {
    if (day.month != _month.month) return const SizedBox(height: 50);
    final today = fit.cycleToday;
    final log = fit.cycle;
    final future = day.isAfter(today);
    final solid = !future && log.loggedBleeding(day);
    final phase = log.phaseOn(day, today: today);
    final pale = !solid && (phase == CyclePhase.period || log.expectedOn(day, today: today));
    final egg = phase == CyclePhase.ovulation && !solid;
    final entry = log.days[day];
    final feel = entry != null && (entry.signs.isNotEmpty || entry.note.isNotEmpty);
    final red = cyclePhaseColor(gc, CyclePhase.period);
    final fg = solid
        ? (ThemeData.estimateBrightnessForColor(red) == Brightness.dark ? Colors.white : const Color(0xFF0B1220))
        : future && !pale
            ? gc.textSecondary
            : gc.text;
    final what = [
      if (solid) '${t.cycPeriod}, ${t.cycLogged}' else if (pale) '${t.cycPeriod}, ${t.cycEstimated}',
      if (!solid && !pale && phase != null) '${cyclePhaseName(phase)}, ${t.cycEstimated}',
      if (entry?.flow case final f?) cycleFlowName(f),
      if (feel) ...[for (final s in CycleSign.values) if (entry.has(s)) cycleSignName(s)],
    ];
    return Semantics(
      button: !future,
      label: [t.fullDate(day), ...what].join(', '),
      excludeSemantics: true,
      onTap: future ? null : () => showCycleDaySheet(context, day),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: future ? null : () => showCycleDaySheet(context, day),
        child: SizedBox(
          height: 50,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 36,
              height: 36,
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: day == today ? Border.all(color: gc.text, width: 2) : null,
              ),
              child: Container(
                alignment: Alignment.center,
                decoration: solid || pale ? _mark(gc, solid: solid) : null,
                child: FittedBox(
                  child: Text('${day.day}',
                      style: AppTheme.f(14, weight: solid || day == today ? FontWeight.w800 : FontWeight.w600, color: fg)),
                ),
              ),
            ),
            SizedBox(
              height: 12,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                if (egg) Icon(cyclePhaseIcon(CyclePhase.ovulation), size: 11, color: cyclePhaseColor(gc, CyclePhase.ovulation)),
                if (egg && feel) const SizedBox(width: 3),
                if (feel) Container(width: 5, height: 5, decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
