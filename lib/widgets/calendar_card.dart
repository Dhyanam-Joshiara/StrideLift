import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/progress_screen.dart' show showDaySheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart' show heatLevelColor;
import 'day_off_sheet.dart';
import 'race_parts.dart' show joinSession;
import 'run_plan_parts.dart' show joinRun, raceName;
import 'split_names.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key, this.week = false, this.onFold});

  final bool week;
  final VoidCallback? onFold;

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  late bool _month = !widget.week;
  DateTime _at = todayDate();

  DateTime get _weekStart => fit.weekStartOf(_at);

  DateTime _shifted(int by) => _month ? DateTime(_at.year, _at.month + by) : shiftDays(_weekStart, 7 * by);

  bool get _hasNext => !_shifted(1).isAfter(shiftDays(todayDate(), 7));

  void _shift(int by) {
    if (by > 0 && !_hasNext) return;
    HapticFeedback.selectionClick();
    setState(() => _at = _shifted(by));
  }

  void _toggle() {
    HapticFeedback.selectionClick();
    final today = todayDate();
    final middle = _month ? _at : shiftDays(_weekStart, 3);
    final here = _month ? _at.year == today.year && _at.month == today.month : _weekStart == fit.weekStartOf(today);
    setState(() {
      _month = !_month;
      _at = here ? today : middle;
    });
  }

  String get _title {
    if (_month) return t.monthYear(_at);
    return t.monthYear(shiftDays(_weekStart, 3));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final from = _month ? fit.weekStartOf(DateTime(_at.year, _at.month)) : _weekStart;
    final last = _month ? DateTime(_at.year, _at.month + 1, 0) : shiftDays(_weekStart, 6);
    final rows = daysBetween(from, last) ~/ 7 + 1;
    final title = Row(mainAxisSize: MainAxisSize.min, children: [
      Flexible(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(_title, maxLines: 1, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
        ),
      ),
      if (widget.week || widget.onFold != null) ...[
        const SizedBox(width: 6),
        Icon(_month ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown, size: 13, color: gc.textSecondary),
      ],
    ]);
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
            child: widget.week || widget.onFold != null
                ? Semantics(
                    button: true,
                    label: _month ? t.calShowWeek : t.calShowMonth,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onFold ?? _toggle,
                      child: SizedBox(height: 44, child: Align(alignment: AlignmentDirectional.centerStart, child: title)),
                    ),
                  )
                : title,
          ),
          _arrow(gc, PhosphorIconsBold.caretLeft, _month ? t.notePrevMonth : t.calPrevWeek, () => _shift(-1)),
          _arrow(gc, PhosphorIconsBold.caretRight, _month ? t.noteNextMonth : t.calNextWeek,
              _hasNext ? () => _shift(1) : null),
        ]),
        const SizedBox(height: 4),
        ExcludeSemantics(
          child: Row(children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Text(t.weekdayInitial(fit.weekdayAt(i)).toUpperCase(),
                    textAlign: TextAlign.center,
                    style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary)),
              ),
          ]),
        ),
        const SizedBox(height: 4),
        AnimatedSize(
          duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Column(children: [
            for (var r = 0; r < rows; r++)
              Row(children: [
                for (var c = 0; c < 7; c++) Expanded(child: _day(context, gc, shiftDays(from, r * 7 + c))),
              ]),
          ]),
        ),
      ]),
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
    if (_month && day.month != _at.month) return const SizedBox(height: 48);
    final today = todayDate();
    final level = fit.dayLevel(day);
    final done = level > 0;
    final isToday = day == today;
    final future = day.isAfter(today);
    final off = fit.dayOffOn(day);
    final race = future || isToday ? fit.raceOn(day) : null;
    final planned = !done && off == null && !day.isBefore(today) && planTitleOn(day).isNotEmpty && fit.trainsOn(day);
    final fill = heatLevelColor(gc, level);
    final fg = done
        ? (ThemeData.estimateBrightnessForColor(fill) == Brightness.dark ? Colors.white : const Color(0xFF0B1220))
        : future
            ? gc.textTertiary
            : gc.text;
    final state = done
        ? t.heatTrained
        : off != null
            ? dayOffLabel(off)
            : planned
                ? t.calPlanned
                : t.heatNothing;
    return Semantics(
      button: true,
      label: '${t.fullDate(day)}, ${race == null ? state : raceName(race)}',
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => showDaySheet(context, day),
        onLongPress: () => showDayOffSheet(context, day),
        child: SizedBox(
          height: 48,
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: done ? fill : Colors.transparent,
                shape: BoxShape.circle,
                border: isToday ? Border.all(color: gc.ember, width: 2) : null,
              ),
              child: FittedBox(
                child: Text('${day.day}',
                    style: AppTheme.f(14, weight: done || isToday ? FontWeight.w800 : FontWeight.w600, color: fg)),
              ),
            ),
            SizedBox(
              height: 11,
              child: off != null
                  ? Icon(dayOffIcon(off), size: 11, color: gc.textSecondary)
                  : race != null
                  ? Icon(PhosphorIconsFill.flagCheckered, size: 11, color: gc.accent)
                  : planned
                      ? Center(
                          child: Container(
                              width: 5, height: 5, decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle)))
                      : null,
            ),
          ]),
        ),
      ),
    );
  }
}

String planTitleOn(DateTime day) {
  final pick = fit.dayPickOn(day);
  final race = fit.raceSessionOn(day);
  final run = race == null ? fit.runPlannedOn(day) : null;
  if (pick != null) {
    final title = splitDayTitle(pick);
    return run != null && pick.sports.contains('outdoor-run') ? joinRun(title, run) : title;
  }
  final rotated = fit.rotating && day.isAfter(todayDate());
  final routine = rotated ? null : fit.routineOn(day);
  if (race != null) {
    final week = rotated ? null : fit.weekPlanOn(day);
    return joinSession(
        routine != null ? fit.routineTitle(routine) : week == null || week.isRest ? '' : splitDayTitle(week), race);
  }
  if (run != null) {
    final week = rotated ? null : fit.weekPlanOn(day);
    return joinRun(routine != null
        ? fit.routineTitle(routine)
        : week == null || week.isRest
            ? ''
            : splitDayTitle(week), run);
  }
  if (rotated) return '';
  if (routine != null) return fit.routineTitle(routine);
  final split = fit.splitOn(day);
  return split == null ? '' : splitDayTitle(split);
}
