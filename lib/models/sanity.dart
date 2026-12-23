const kKgPerLb = 0.45359237;

bool _oddBmi(double kg, double heightCm) {
  final m = heightCm / 100;
  if (m <= 0) return false;
  final bmi = kg / (m * m);
  return bmi < 15 || bmi > 45;
}

double? unitSlipKg(double kg, double heightCm, {required bool lb}) {
  if (kg <= 0 || !_oddBmi(kg, heightCm)) return null;
  final other = lb ? kg / kKgPerLb : kg * kKgPerLb;
  return _oddBmi(other, heightCm) ? null : other;
}

bool bigJump(double kg, double? last) => last != null && last > 0 && (kg - last).abs() / last > 0.15;
