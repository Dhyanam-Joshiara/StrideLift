import 'dart:math' as math;

const double kFullFatigue = 8;
const double kSpeedStep = 0.15;
const double kSpeedSlowest = 1.6;
const double kSpeedFastest = 0.65;
const double kOddest = 2;
const int kAnswersKept = 40;
const int kSaidDays = 3;
const int kAskFirstDay = 1;
const int kAskLastDay = 2;
const int kAskRestHours = 10;
const int kAskFromHour = 8;
const int kAskToHour = 22;
const int kAskGroups = 3;
const double kAskSets = 2;

enum Soreness {
  fresh(1.0),
  little(0.65),
  sore(0.35),
  very(0.15);

  const Soreness(this.recovered);

  final double recovered;

  double get fatigue => (1 - recovered) * kFullFatigue;

  static Soreness? byName(Object? name) => values.where((s) => s.name == name).firstOrNull;

  static Soreness near(double recovered) => recovered >= 0.8
      ? fresh
      : recovered >= 0.5
          ? little
          : recovered >= 0.25
              ? sore
              : very;
}

enum BodyGroup {
  chest(['chest']),
  back(['back', 'trapezius', 'lowerback']),
  shoulders(['shoulders']),
  arms(['biceps', 'triceps', 'forearm']),
  legs(['quads', 'hamstrings', 'glutes', 'calves']),
  core(['abdomen', 'obliques']);

  const BodyGroup(this.muscles);

  final List<String> muscles;

  static BodyGroup? of(String muscle) => values.where((g) => g.muscles.contains(muscle)).firstOrNull;
}

class SoreAnswer {
  const SoreAnswer({required this.muscle, required this.at, required this.value, this.off = 1});

  final String muscle;
  final DateTime at;
  final Soreness value;
  final double off;

  Map<String, dynamic> toJson() => {
        'm': muscle,
        'at': at.toIso8601String(),
        'v': value.name,
        if (off != 1) 'k': double.parse(off.toStringAsFixed(3)),
      };

  static SoreAnswer? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final at = DateTime.tryParse('${raw['at']}');
    final value = Soreness.byName(raw['v']);
    final muscle = raw['m'];
    if (at == null || value == null || muscle is! String) return null;
    final k = raw['k'];
    return SoreAnswer(muscle: muscle, at: at, value: value, off: k is num && k > 0 ? k.toDouble().clamp(1 / kOddest, kOddest) : 1);
  }
}

typedef MuscleLoad = ({DateTime at, double dose});

double doseHours(double usualHours, double dose) => usualHours / 3 * (0.8 + 0.04 * dose).clamp(0.8, 1.5);

double fatigueLeft(
  DateTime at, {
  required Iterable<MuscleLoad> loads,
  required double usualHours,
  double speed = 1,
  SoreAnswer? said,
}) {
  double left(double dose, DateTime from) =>
      dose * math.exp(-at.difference(from).inMinutes / 60 / (doseHours(usualHours, dose) * speed));
  final base = said != null && !said.at.isAfter(at) ? said : null;
  var out = base == null ? 0.0 : left(base.value.fatigue, base.at);
  for (final l in loads) {
    if (l.at.isAfter(at) || (base != null && !l.at.isAfter(base.at))) continue;
    out += left(l.dose, l.at);
  }
  return out;
}

double recoveredFrom(double fatigue) => (1 - fatigue / kFullFatigue).clamp(0.0, 1.0);

double learnedSpeed(Iterable<SoreAnswer> answers) {
  var speed = 1.0;
  for (final a in answers) {
    speed = (speed * math.pow(a.off, kSpeedStep)).clamp(kSpeedFastest, kSpeedSlowest).toDouble();
  }
  return speed;
}

double answerOff(double Function(double factor) recoveredWith, Soreness said) {
  if (Soreness.near(recoveredWith(1)) == said) return 1;
  var lo = 1 / kOddest, hi = kOddest;
  final slower = recoveredWith(1) > said.recovered;
  if (slower ? recoveredWith(hi) >= said.recovered : recoveredWith(lo) <= said.recovered) return slower ? hi : lo;
  for (var i = 0; i < 24; i++) {
    final mid = math.sqrt(lo * hi);
    if (recoveredWith(mid) > said.recovered) {
      lo = mid;
    } else {
      hi = mid;
    }
  }
  return math.sqrt(lo * hi);
}
