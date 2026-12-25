import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/food_rules.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_rulers.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'plan_parts.dart';
import 'ui_kit.dart';
import 'weight_check.dart';

Future<void> tellLimit(BuildContext context, String body, {String? title}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(title ?? t.limTitle),
        const SizedBox(height: 10),
        Text(body,
            textAlign: TextAlign.center,
            style: AppTheme.f(14, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.45)),
        const SizedBox(height: 18),
        PrimaryButton(label: t.apGotIt, onTap: () => Navigator.of(sheet).pop()),
      ]),
    );

String kcalLimitText({bool now = true}) {
  final rules = fit.foodRules;
  if (!rules.mayTypeCalories) return t.limGone;
  final energy = planEnergy(fit.lowestCalories);
  if (rules.minor) return now ? t.limGrowingGoal(energy) : t.limGrowing;
  if (rules.holdsWeight && rules.bodyKnown) return now ? t.limHold(energy) : t.limHoldLine(energy);
  return now ? t.limFloor(energy) : t.limFloorLine(energy);
}

Future<void> typeCalories(BuildContext context, int kcal, void Function(int kcal) apply) async {
  final low = !fit.foodRules.mayTypeCalories || kcal < fit.lowestCalories;
  final text = low ? kcalLimitText() : '';
  apply(kcal.clamp(fit.lowestCalories, 9000));
  if (low && context.mounted) await tellLimit(context, text);
}

Future<void> askWeightGoal(BuildContext context) async {
  final rules = fit.foodRules;
  if (!rules.mayAimWeight) {
    return tellLimit(context, rules.minor ? t.limWeightGrown : t.limWeightRest, title: t.weightGoalLabel);
  }
  final goal = fit.weightGoalKg;
  final v = await askNumber(
    context,
    title: t.weightGoalTitle(fit.units),
    initial: goal > 0 ? fit.weightValue(goal) : '',
    decimal: true,
  );
  if (v == null || !context.mounted) return;
  if (v <= 0) return fit.setWeightGoal(0);
  final kg = fit.fromDisplayWeight(v);
  if (!bodyWeightOk(kg)) return refuseBodyWeight(context);
  switch (rules.judge(kg)) {
    case GoalWeight.low:
      return tellLimit(context, t.epTargetLow(fit.weightLabel(rules.lowestWeight!)), title: t.weightGoalLabel);
    case GoalWeight.needsHeight:
      return tellLimit(context, t.limWeightHeight, title: t.weightGoalLabel);
    default:
      fit.setWeightGoal(kg);
  }
}

Future<bool> oldEnoughToFast(BuildContext context) async {
  if (!fit.foodRules.minor && fit.lacks('age')) {
    final go = await askConfirm(context,
        title: t.limFastTitle, body: t.limFastAge, confirmLabel: t.epNext, cancelLabel: t.todayNotNow);
    if (!go || !context.mounted || !await editAge(context)) return false;
  }
  if (!fit.foodRules.minor) return !fit.lacks('age');
  if (context.mounted) await tellLimit(context, t.limFastMinor, title: t.fastTracker);
  return false;
}

class LimitNotes extends StatelessWidget {
  const LimitNotes({super.key, this.weightOnly = false});

  final bool weightOnly;

  static List<String> texts({bool weightOnly = false}) {
    final notes = fit.limitNotes;
    final rules = fit.foodRules;
    return [
      if (!weightOnly && notes.contains('kcal')) fit.showEnergy ? kcalLimitText() : t.limQuiet,
      if (notes.contains('weight') && fit.showWeight)
        rules.minor
            ? t.limWeightGone
            : fit.weightGoalKg > 0
                ? t.limWeightLow(fit.weightLabel(fit.weightGoalKg))
                : t.limWeightRest,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final lines = texts(weightOnly: weightOnly);
    if (lines.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: PlanCard(children: [
        for (final (i, text) in lines.indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          Text(text, style: planBody(context.gc, color: context.gc.text)),
        ],
        const SizedBox(height: 12),
        GhostButton(label: t.apGotIt, icon: PhosphorIconsBold.check, onTap: () => fit.closeLimitNotes(weightOnly: weightOnly)),
      ]),
    );
  }
}
