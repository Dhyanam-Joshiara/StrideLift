import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

Future<bool?> _ask(BuildContext context, {required String title, String body = '', required String yes, required String no}) =>
    showAppSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(title),
        if (body.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(body,
              textAlign: TextAlign.center,
              style: AppTheme.f(14, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.45)),
        ],
        const SizedBox(height: 18),
        PrimaryButton(label: yes, onTap: () => Navigator.of(sheet).pop(true)),
        const SizedBox(height: 8),
        PrimaryButton(label: no, bg: sheet.gc.bgRaised2, fg: sheet.gc.text, onTap: () => Navigator.of(sheet).pop(false)),
      ]),
    );

Future<bool> looksRight(BuildContext context, {required String title, String body = ''}) async =>
    await _ask(context, title: title, body: body, yes: t.wrongFix, no: t.wrongKeep) == false;

Future<void> refuseBodyWeight(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(t.weightCheckTitle),
        const SizedBox(height: 10),
        Text(t.weightRange(fit.weightLabel(kMinBodyKg), fit.weightLabel(kMaxBodyKg)),
            textAlign: TextAlign.center,
            style: AppTheme.f(14, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.45)),
        const SizedBox(height: 18),
        PrimaryButton(label: t.wrongFix, onTap: () => Navigator.of(sheet).pop()),
      ]),
    );

Future<double?> checkedWeight(BuildContext context, double kg, {bool weighIn = false}) async {
  final possible = bodyWeightOk(kg);
  if (possible && fit.weightConfirmed(kg)) return kg;
  final other = fit.lacks('height') ? null : unitSlipKg(kg, fit.profile.heightCm, lb: fit.isLb);
  if (other != null && bodyWeightOk(other)) {
    final typed = fit.weightValue(kg);
    final meant = '$typed ${fit.isLb ? 'kg' : 'lb'}';
    final yes = await _ask(context,
        title: t.wrongUnit(meant), yes: t.wrongUnitYes(meant), no: t.wrongUnitNo('$typed ${fit.units}'));
    if (yes == null) return null;
    if (yes) return other;
    if (possible) {
      fit.keepWeight(kg);
      return kg;
    }
  }
  if (!context.mounted) return null;
  if (!possible) {
    await refuseBodyWeight(context);
    return null;
  }
  if (kg > 250) {
    final sure = await looksRight(context, title: t.highTitle, body: fit.weightLabel(kg));
    if (!sure) return null;
    fit.keepWeight(kg);
    return kg;
  }
  final last = fit.latestBodyweight?.kg;
  if (weighIn && bigJump(kg, last)) {
    final fix = await _ask(context,
        title: t.wrongJumpTitle,
        body: t.wrongJump(fit.weightLabel(kg), fit.weightLabel(last!)),
        yes: t.wrongFix,
        no: t.wrongKeep);
    if (fix != false) return null;
    fit.keepWeight(kg);
  }
  return kg;
}
