import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/patterns.dart';
import '../screens/wellness_screen.dart' show hoursText;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

String _night() => hoursText(fit.patternNight ?? 7);

String patternText(Pattern p) {
  final r = p.result;
  final gap = r.gap.name;
  final n = '${r.difference.abs().round()}';
  return switch (p.kind) {
    PatternKind.sleepLift => t.patSleepLift(gap, _night(), n),
    PatternKind.sleepRun => t.patSleepRun(gap, _night(), n),
    PatternKind.trainMood => t.patTrainMood(gap),
    PatternKind.timeLift => t.patTimeLift(gap, n),
    PatternKind.restLift => t.patRestLift(gap, n),
    PatternKind.proteinLift => t.patProteinLift(gap, n),
    PatternKind.waterMood => t.patWaterMood(gap),
  };
}

String patternAsk(PatternKind kind) => switch (kind) {
      PatternKind.sleepLift => t.patAskSleepLift,
      PatternKind.sleepRun => t.patAskSleepRun,
      PatternKind.trainMood => t.patAskTrainMood,
      PatternKind.timeLift => t.patAskTimeLift,
      PatternKind.restLift => t.patAskRestLift,
      PatternKind.proteinLift => t.patAskProteinLift,
      PatternKind.waterMood => t.patAskWaterMood,
    };

IconData _icon(PatternKind kind) => switch (kind) {
      PatternKind.sleepLift || PatternKind.sleepRun => PhosphorIconsRegular.moon,
      PatternKind.trainMood => PhosphorIconsRegular.smiley,
      PatternKind.timeLift => PhosphorIconsRegular.clock,
      PatternKind.restLift => PhosphorIconsRegular.bed,
      PatternKind.proteinLift => PhosphorIconsRegular.forkKnife,
      PatternKind.waterMood => PhosphorIconsRegular.drop,
    };

(String, String) _sides(PatternKind kind) => switch (kind) {
      PatternKind.sleepLift || PatternKind.sleepRun => (t.patOnNight(_night()), t.patOffNight(_night())),
      PatternKind.trainMood => (t.patOnTrain, t.patOffTrain),
      PatternKind.timeLift => (t.patOnLate, t.patOffLate),
      PatternKind.restLift => (t.patOnRest, t.patOffRest),
      PatternKind.proteinLift => (t.patOnProtein, t.patOffProtein),
      PatternKind.waterMood => (t.patOnWater, t.patOffWater),
    };

String _average(PatternKind kind, double v) {
  if (kind.mood) return t.patMoodAvg(decimalText(v.toStringAsFixed(1)));
  final sign = v.abs() < 0.05 ? 'even' : v > 0 ? 'up' : 'down';
  return t.patLiftAvg(sign, decimalText(v.abs().toStringAsFixed(1)));
}

class PatternsCard extends StatelessWidget {
  const PatternsCard({super.key});

  static bool get due => fit.patterns.isNotEmpty || fit.patternNext != null;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final all = fit.patterns;
    final soon = fit.patternNext;
    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: EdgeInsets.fromLTRB(18, 16, 14, all.isEmpty ? 16 : 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.patTitle, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
        if (all.isEmpty && soon != null) ...[
          const SizedBox(height: 6),
          Text(t.patSoon(soon.days, patternAsk(soon.kind)),
              style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        ],
        if (all.isNotEmpty) const SizedBox(height: 4),
        for (final p in all) _row(context, gc, p),
      ]),
    );
  }

  Widget _row(BuildContext context, GymColors gc, Pattern p) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () => showPatternSheet(context, p),
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            color: Colors.transparent,
            padding: const EdgeInsets.symmetric(vertical: 9),
            child: Row(children: [
              Icon(_icon(p.kind), size: 20, color: p.result.clear ? gc.accent : gc.textTertiary),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(patternText(p),
                      style: AppTheme.f(14,
                          weight: p.result.clear ? FontWeight.w700 : FontWeight.w600,
                          color: p.result.clear ? gc.text : gc.textSecondary,
                          height: 1.35)),
                  const SizedBox(height: 2),
                  Text(t.patDays(p.result.withDays, p.result.withoutDays),
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
            ]),
          ),
        ),
      );
}

void showPatternSheet(BuildContext context, Pattern p) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        final r = p.result;
        final (on, off) = _sides(p.kind);
        final soft = AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
        Widget side(String label, double avg, int days) => Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                  const SizedBox(height: 8),
                  Text(_average(p.kind, avg), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text, height: 1.25)),
                  const SizedBox(height: 4),
                  Text(t.patDayCount(days), style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                ]),
              ),
            );
        return AppSheet(children: [
          SheetTitle(patternText(p)),
          const SizedBox(height: 18),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              side(on, r.withAvg, r.withDays),
              const SizedBox(width: 10),
              side(off, r.withoutAvg, r.withoutDays),
            ]),
          ),
          const SizedBox(height: 16),
          Text(t.patOther, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.4)),
          const SizedBox(height: 8),
          Text(t.patHow, style: soft),
        ]);
      },
    );
