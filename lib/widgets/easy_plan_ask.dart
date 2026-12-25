import 'package:flutter/material.dart';

import '../catalog/program_templates.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'dialogs.dart' show askConfirm;
import 'glass.dart';
import 'ui_kit.dart';

Future<bool?> askEasyPlan(BuildContext context, ProgramTemplate plan) async {
  if (!fit.newToTheBar || fit.barbellsIn(plan) == 0) return false;
  return showAppSheet<bool>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => AppSheet(children: [
      SheetTitle(t.easyPlanTitle, subtitle: t.easyPlanBody),
      const SizedBox(height: 18),
      PrimaryButton(label: t.easyPlanYes, onTap: () => Navigator.pop(sheet, true)),
      Center(child: LinkButton(t.easyPlanNo, color: sheet.gc.textSecondary, onTap: () => Navigator.pop(sheet, false))),
    ]),
  );
}

Future<void> askPlanGoal(BuildContext context) async {
  final days = fit.plannedWeekDays;
  if (!fit.hasWeeklyGoal || days == 0 || days == fit.profile.weeklyGoal) return;
  final yes = await askConfirm(context,
      title: t.planGoalTitle(days),
      body: t.planGoalBody(days, fit.profile.weeklyGoal),
      confirmLabel: t.planGoalYes,
      cancelLabel: t.planGoalNo(fit.profile.weeklyGoal));
  if (yes) fit.updateProfile(weeklyGoalDelta: days - fit.profile.weeklyGoal);
}
