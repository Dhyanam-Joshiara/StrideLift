import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import 'ruler_picker.dart';
import 'weight_check.dart';

Future<bool> editAge(BuildContext context) async {
  final picked = await askBirthday(context, fit.profile.birthdayOrGuess);
  if (picked != null) fit.updateProfile(birthday: picked);
  return picked != null;
}

Future<DateTime?> askBirthday(BuildContext context, DateTime guess) {
  final now = DateTime.now();
  final first = DateTime(now.year - 90, now.month, now.day);
  final last = DateTime(now.year - 10, now.month, now.day);
  return showDatePicker(
    context: context,
    initialDate: guess.isBefore(first) ? first : (guess.isAfter(last) ? last : guess),
    firstDate: first,
    lastDate: last,
    initialDatePickerMode: DatePickerMode.year,
    helpText: t.birthDate,
  );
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
