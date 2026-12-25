const kKgPerLb = 0.45359237;
const kMinBodyKg = 25.0;
const kMaxBodyKg = 350.0;

bool bodyWeightOk(double kg) => kg >= kMinBodyKg - 0.1 && kg <= kMaxBodyKg + 0.1;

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

enum SportSlip { long, fast, short }

const _sportLimits = <String, (double, double)>{
  'swim': (12, 6.5),
  'outdoor-run': (110, 22),
  'outdoor-walk': (60, 9),
  'outdoor-hike': (60, 9),
  'outdoor-cycling': (320, 50),
  'skiing': (150, 60),
};

SportSlip? sportSlip(String id, double km, int sec) {
  if (km <= 0) return null;
  final (far, kmh) = _sportLimits[id] ?? (320, 60);
  if (km > far) return SportSlip.long;
  if (sec > 0 && km / (sec / 3600) > kmh) return SportSlip.fast;
  return km < 0.025 ? SportSlip.short : null;
}
