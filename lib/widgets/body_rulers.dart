import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'dialogs.dart';
import 'liquid_notch.dart';
import 'ruler_picker.dart';
import 'weight_check.dart';

Future<bool> editAge(BuildContext context) async {
  final picked = await askBirthday(context, fit.profile.birthday);
  if (picked != null) fit.updateProfile(birthday: picked);
  return picked != null;
}

Future<DateTime?> askBirthday(BuildContext context, DateTime? known) async {
  final now = DateTime.now();
  final first = DateTime(now.year - 90, now.month, now.day);
  final last = DateTime(now.year - 10, now.month, now.day);
  final year = await askNumber(context, title: t.birthYear, initial: known == null ? '' : '${known.year}', decimal: false);
  if (year == null || !context.mounted) return null;
  if (year < first.year || year > last.year || year != year.roundToDouble()) {
    showNotchToast(context, t.typedRange('${first.year}', '${last.year}'),
        icon: PhosphorIconsRegular.warningCircle, accent: context.gc.warn);
    return null;
  }
  final y = year.toInt();
  final guess = known != null
      ? DateTime(y, known.month, known.day)
      : now.year - y == 18
          ? DateTime(y, 12, 31)
          : DateTime(y, 6, 15);
  final start = guess.isBefore(first) ? first : (guess.isAfter(last) ? last : guess);
  final day = await showDatePicker(
    context: context,
    initialDate: start,
    firstDate: first,
    lastDate: last,
    helpText: t.birthDate,
    cancelText: t.birthYearOnly,
  );
  return day ?? start;
}

Future<bool> editHeight(BuildContext context) async {
  final cm = fit.profile.heightCm;
  final next = await askHeight(context, cm);
  if (next != null) fit.updateProfile(heightDelta: next - cm);
  return next != null;
}

Future<double?> askHeight(BuildContext context, double cm) async {
  if (fit.isInches) {
    String feet(double v) => '${v.round() ~/ 12}′${v.round() % 12}″';
    final v = await askRuler(context,
        title: t.heightLabel,
        value: (cm / 2.54).roundToDouble(),
        min: 40,
        max: 96,
        step: 1,
        majorEvery: 12,
        format: feet,
        tickLabel: feet,
        vertical: true);
    return v == null ? null : v * 2.54;
  }
  final v = await askRuler(context,
      title: t.heightLabel,
      value: cm.roundToDouble(),
      min: 100,
      max: 250,
      step: 1,
      majorEvery: 10,
      unit: 'cm',
      vertical: true);
  return v;
}

Future<void> editBodyWeight(BuildContext context) async {
  final kg = fit.profile.weightKg;
  final next = await askBodyWeight(context, kg);
  if (next != null) fit.updateProfile(weightDelta: next - kg);
}

Future<double?> askBodyWeight(BuildContext context, double kg) async {
  final v = await askRuler(context,
      title: t.weightLabel,
      value: (fit.toDisplayWeight(kg) * 2).round() / 2,
      min: fit.isLb ? 55 : kMinBodyKg,
      max: fit.isLb ? 772 : kMaxBodyKg,
      step: fit.isLb ? 1 : 0.5,
      majorEvery: 10,
      unit: fit.units);
  if (v == null || !context.mounted) return null;
  return checkedWeight(context, fit.fromDisplayWeight(v));
}
