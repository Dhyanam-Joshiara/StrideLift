import 'dart:math' as math;

const kHalfMeters = 21097.5;
const kMarathonMeters = 42195.0;

const kEffortMeters = <int>[400, 1000, 1500, 3000, 5000, 10000, 15000, 21098, 42195];

const _fastestEver = <int, double>{
  400: 43.03,
  1000: 131.96,
  1500: 206,
  3000: 437.55,
  5000: 755.36,
  10000: 1571,
  15000: 2465,
  21098: 3450,
  42195: 7235,
};

double effortLength(int meters) => meters == 21098 ? kHalfMeters : meters.toDouble();

bool effortPossible(int meters, double sec) => sec >= (_fastestEver[meters] ?? meters / 9.5) * 0.97;

double? bestOver(List<double> dist, List<double> sec, double length) {
  if (dist.length < 2 || dist.length != sec.length || dist.last - dist.first < length) return null;
  double at(double d, int hi) {
    final a = dist[hi - 1], b = dist[hi];
    return b <= a ? sec[hi] : sec[hi - 1] + (sec[hi] - sec[hi - 1]) * (d - a) / (b - a);
  }

  double? best;
  void take(double t) {
    if (t > 0 && (best == null || t < best!)) best = t;
  }

  var from = 1;
  for (var end = 1; end < dist.length; end++) {
    final start = dist[end] - length;
    if (start < dist.first) continue;
    while (dist[from] < start) {
      from++;
    }
    take(sec[end] - at(start, from));
  }
  var to = 1;
  for (var start = 0; start < dist.length; start++) {
    final end = dist[start] + length;
    if (end > dist.last) break;
    while (dist[to] < end) {
      to++;
    }
    take(at(end, to) - sec[start]);
  }
  return best;
}

Map<int, double> bestEfforts(List<double> dist, List<double> sec) => {
      for (final m in kEffortMeters)
        if (bestOver(dist, sec, effortLength(m)) case final t? when effortPossible(m, t)) m: (t * 10).round() / 10,
    };

class RunFitness {
  RunFitness(this.meters, this.sec);

  final double meters;
  final double sec;

  static double _oxygen(double v) => -4.6 + 0.182258 * v + 0.000104 * v * v;

  late final double index = () {
    final t = sec / 60;
    final share = 0.8 + 0.1894393 * math.exp(-0.012778 * t) + 0.2989558 * math.exp(-0.1932605 * t);
    return _oxygen(meters / t) / share;
  }();

  double paceAt(double share) {
    const a = 0.000104, b = 0.182258;
    final c = -4.6 - index * share;
    final v = (-b + math.sqrt(b * b - 4 * a * c)) / (2 * a);
    return 60000 / v;
  }

  ({double slow, double fast}) get easy => (slow: paceAt(0.59), fast: paceAt(0.74));
  double get threshold => paceAt(0.88);
  double get interval => paceAt(0.975);

  ({double low, double high})? predict(double target) {
    if (target <= meters * 1.01) return null;
    final (a, b) = target >= kMarathonMeters ? (1.07, 1.15) : (1.04, 1.08);
    final ratio = target / meters;
    return (low: sec * math.pow(ratio, a), high: sec * math.pow(ratio, b));
  }
}
