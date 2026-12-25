import 'dart:math' as math;

import 'energy_plan.dart';

enum GoalWeight { fine, low, needsHeight, notNow }

class FoodRules {
  const FoodRules({
    this.age,
    this.male,
    this.heightCm,
    this.weightKg,
    this.eating = false,
    this.pregnant = false,
  });

  final int? age;
  final bool? male;
  final double? heightCm;
  final double? weightKg;
  final bool eating;
  final bool pregnant;

  bool get minor => age != null && age! < EnergyInput.adultAge;

  bool get bodyKnown => age != null && male != null && heightCm != null && weightKg != null;

  bool get mayFast => !minor && !eating;

  bool get mayAimWeight => !minor && !eating && !pregnant;

  bool get offersSupplements => !minor;

  bool get holdsWeight {
    final kg = weightKg, cm = heightCm;
    return !mayAimWeight || (kg != null && cm != null && kg / (cm * cm / 10000) < EnergyInput.lowBmi);
  }

  bool get mayTypeCalories => !minor || bodyKnown;

  int get _least => EnergyInput.leastKcal(male: male ?? false);

  int lowestKcal(EnergyInput body) {
    if (!bodyKnown) return _least;
    final need = holdsWeight ? math.max(body.maintenance, body.floor) : body.floor;
    return (need / 10 - 1e-9).ceil() * 10;
  }

  bool kcalTooLow(int kcal, EnergyInput body) =>
      kcal < _least || kcal < lowestKcal(body) * (holdsWeight ? 0.9 : 0.95);

  double? get lowestWeight => heightCm == null ? null : EnergyInput.lowestTarget(heightCm!);

  GoalWeight judge(double goal) {
    if (!mayAimWeight) return GoalWeight.notNow;
    final low = lowestWeight;
    if (low != null) return goal >= low - 0.05 ? GoalWeight.fine : GoalWeight.low;
    return weightKg == null || goal < weightKg! ? GoalWeight.needsHeight : GoalWeight.fine;
  }

  double safeWeight(double goal) => switch (judge(goal)) {
        GoalWeight.notNow => 0,
        GoalWeight.low => lowestWeight!,
        _ => goal,
      };
}
