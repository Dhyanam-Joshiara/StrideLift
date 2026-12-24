import 'package:flutter/material.dart';

import '../catalog/program_templates.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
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
