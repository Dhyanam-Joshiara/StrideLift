import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/week_streak.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart' show showAppSheet;
import 'ui_kit.dart';

Future<void> showStreakSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const StreakSheet(),
    );

class StreakSheet extends StatefulWidget {
  const StreakSheet({super.key});

  @override
  State<StreakSheet> createState() => _StreakSheetState();
}

class _StreakSheetState extends State<StreakSheet> {
  DateTime? _picked;

  String _what(WeekMark mark) {
    switch (mark.state) {
      case WeekMarkState.trained:
        final days = [for (var i = 0; i < 7; i++) shiftDays(mark.start, i)]
            .where((d) => fit.sessionsOn(d).isNotEmpty || fit.isCheckedIn(d))
            .length;
        return t.streakDotTrained(days);
      case WeekMarkState.pass:
        return t.streakDotPass;
      case WeekMarkState.excused:
        return t.streakDotExcused;
      case WeekMarkState.missed:
        return t.streakDotMissed;
      case WeekMarkState.open:
        return t.streakDotOpen;
      case WeekMarkState.before:
        return t.streakDotBefore;
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final streak = fit.weekStreak;
          final marks = [
            for (var i = 11; i >= 0; i--) streak.markOf(shiftDays(fit.weekStartDate, -7 * i)),
          ];
          final picked = _picked == null ? null : streak.markOf(_picked!);
          final left = fit.weeklyTarget - fit.daysDoneThisWeek;
          return AppSheet(children: [
            SheetTitle(t.streakSheetTitle, subtitle: t.streakHow),
            const SizedBox(height: 20),
            Row(children: [
              _stat(gc, t.streakCurrent, '${streak.current}', fit.streakUnit(streak.current)),
              _stat(gc, t.streakBest, '${streak.best}', fit.streakUnit(streak.best)),
              _stat(gc, t.streakPasses, '${streak.passes}', ''),
            ]),
            const SizedBox(height: 22),
            Text(t.streakLast12, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textTertiary)),
            const SizedBox(height: 6),
            for (var row = 0; row < 2; row++)
              Row(children: [
                for (final mark in marks.sublist(row * 6, row * 6 + 6)) Expanded(child: _dot(gc, mark)),
              ]),
            const SizedBox(height: 6),
            Text(
              picked == null ? t.streakTapWeek : t.streakWeekLine(t.shortDate(picked.start), _what(picked)),
              textAlign: TextAlign.center,
              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.4),
            ),
            const SizedBox(height: 18),
            Text(
              !fit.hasWeeklyGoal
                  ? t.noWeeklyGoal
                  : left > 0 ? t.streakLeftWeek(left, fit.weeklyTarget) : t.streakWeekDone,
              textAlign: TextAlign.center,
              style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text),
            ),
          ]);
        },
      );

  Widget _stat(GymColors gc, String label, String value, String unit) => Expanded(
        child: MergeSemantics(
          child: Column(children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value, style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, height: 1.1)),
            ),
            Text(unit, style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textSecondary)),
            const SizedBox(height: 3),
            Text(label,
                textAlign: TextAlign.center,
                style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.textTertiary)),
          ]),
        ),
      );

  Widget _dot(GymColors gc, WeekMark mark) {
    final (Color fill, Color ring, IconData? icon) = switch (mark.state) {
      WeekMarkState.trained => (gc.accent, gc.accent, PhosphorIconsBold.check),
      WeekMarkState.pass => (Colors.transparent, gc.accent, PhosphorIconsBold.umbrella),
      WeekMarkState.excused => (Colors.transparent, gc.textSecondary, PhosphorIconsBold.bed),
      WeekMarkState.missed => (gc.bgRaised2, gc.bgRaised2, PhosphorIconsBold.minus),
      WeekMarkState.open => (Colors.transparent, gc.text, null),
      WeekMarkState.before => (Colors.transparent, gc.border, null),
    };
    final on = _picked == mark.start;
    return Semantics(
      button: true,
      selected: on,
      label: t.streakWeekLine(t.shortDate(mark.start), _what(mark)),
      excludeSemantics: true,
      onTap: () => setState(() => _picked = mark.start),
      child: GestureDetector(
        key: ValueKey('week-${mark.start.toIso8601String()}'),
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _picked = mark.start);
        },
        child: SizedBox(
          height: 46,
          child: Center(
            child: Container(
              width: 34,
              height: 34,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: on ? gc.text : Colors.transparent, width: 1.5),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: fill,
                  border: Border.all(color: ring, width: 1.6),
                ),
                child: icon == null
                    ? null
                    : Icon(icon,
                        size: 13,
                        color: mark.state == WeekMarkState.trained
                            ? gc.onEmber
                            : mark.state == WeekMarkState.pass
                                ? gc.accent
                                : gc.textSecondary),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
