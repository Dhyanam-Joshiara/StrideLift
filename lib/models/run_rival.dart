import 'dart:math' as math;

import 'route_track.dart';

const kRivalNear = 0.15;
const kRivalLastDays = 90;
const kRivalBestDays = 365;
const kRivalLeastMeters = 1000.0;

class RunRival {
  RunRival({required this.date, required this.meters, required this.sec, List<double>? dist, List<double>? time, this.best = false})
      : _dist = dist ?? [0, meters],
        _time = time ?? [0, sec.toDouble()],
        even = dist == null;

  final DateTime date;
  final double meters;
  final int sec;
  final bool best;
  final bool even;
  final List<double> _dist;
  final List<double> _time;

  factory RunRival.of(DateTime date, double meters, int sec, RouteTrack? track, {bool best = false}) {
    if (track == null || !track.hasTime || track.points.length < 3) {
      return RunRival(date: date, meters: meters, sec: sec, best: best);
    }
    final dist = [0.0], time = [0.0];
    for (var i = 1; i < track.points.length; i++) {
      final a = track.points[i - 1], b = track.points[i];
      final d = geoMeters(a.lat, a.lon, b.lat, b.lon);
      final s = (b.t! - a.t!).toDouble();
      final rests = s <= 0 || d / s < 0.4;
      if (rests) continue;
      dist.add(dist.last + d);
      time.add(time.last + math.max(0, s));
    }
    if (dist.last <= 0 || time.last <= 0) return RunRival(date: date, meters: meters, sec: sec, best: best);
    final kd = meters / dist.last, kt = sec / time.last;
    return RunRival(
        date: date, meters: meters, sec: sec, best: best, dist: [for (final d in dist.take(dist.length - 1)) d * kd, meters], time: [for (final s in time.take(time.length - 1)) s * kt, sec.toDouble()]);
  }

  double get secPerKm => sec / (meters / 1000);

  double _at(List<double> x, List<double> y, double v) {
    if (v <= 0) return 0;
    if (v >= x.last) return y.last;
    var lo = 0, hi = x.length - 1;
    while (hi - lo > 1) {
      final mid = (lo + hi) ~/ 2;
      x[mid] <= v ? lo = mid : hi = mid;
    }
    final w = x[hi] - x[lo];
    return w <= 0 ? y[hi] : y[lo] + (y[hi] - y[lo]) * (v - x[lo]) / w;
  }

  double metersAt(num at) => _at(_time, _dist, at.toDouble());

  double secAt(double at) => _at(_dist, _time, at);
}

class RivalStand {
  const RivalStand({required this.meters, required this.mine, required this.theirs, this.finishedBy});

  final int meters;
  final double mine;
  final double theirs;
  final int? finishedBy;

  int get sign => finishedBy?.sign ?? meters.sign;
}

class RivalRace {
  RivalRace(this.rival);

  final RunRival rival;
  RivalStand? _last;
  int? _finish;
  double _before = 0;
  int _beforeSec = 0;

  RivalStand? get stand => _last;

  RivalStand update(double meters, int sec, {bool lost = false}) {
    final held = _last;
    if (lost && held != null) return held;
    if (_finish != null && meters < rival.meters) _finish = null;
    if (_finish == null && meters >= rival.meters) {
      final step = meters - _before;
      final share = step <= 0 ? 1.0 : ((rival.meters - _before) / step).clamp(0.0, 1.0);
      _finish = (_beforeSec + (sec - _beforeSec) * share).round();
    }
    _before = meters;
    _beforeSec = sec;
    final there = rival.metersAt(sec);
    final gap = meters - there;
    final slack = math.max(10.0, meters * 0.01);
    final shown = gap.abs() < slack ? 0 : (gap / 10).round() * 10;
    return _last = RivalStand(meters: shown, mine: meters, theirs: there, finishedBy: _finish == null ? null : rival.sec - _finish!);
  }
}
