import 'dart:math' as math;

class AutoFix {
  const AutoFix(this.lat, this.lon, this.time, {this.accuracy = 0, this.speed});

  final double lat;
  final double lon;
  final DateTime time;
  final double accuracy;
  final double? speed;
}

class AutoPauseRules {
  const AutoPauseRules({required this.stopSpeed, required this.goSpeed, required this.usualSpeed, this.goFixes = 2});

  final double stopSpeed;
  final double goSpeed;
  final double usualSpeed;
  final int goFixes;

  static const run = AutoPauseRules(stopSpeed: 0.7, goSpeed: 1.1, usualSpeed: 2.8);
  static const walk = AutoPauseRules(stopSpeed: 0.35, goSpeed: 0.48, usualSpeed: 1.3, goFixes: 3);
  static const hike = AutoPauseRules(stopSpeed: 0.25, goSpeed: 0.35, usualSpeed: 1.0, goFixes: 3);
  static const ride = AutoPauseRules(stopSpeed: 1.0, goSpeed: 1.8, usualSpeed: 4.5);

  static AutoPauseRules of(String activity) => switch (activity) {
        'walk' => walk,
        'hike' => hike,
        'ride' => ride,
        _ => run,
      };
}

sealed class AutoChange {
  const AutoChange(this.since);
  final DateTime since;
}

class AutoStopped extends AutoChange {
  const AutoStopped(super.since);
}

class AutoMoving extends AutoChange {
  const AutoMoving(super.since, this.fixes);
  final List<AutoFix> fixes;
}

typedef _Point = ({double x, double y, AutoFix fix});

class AutoPause {
  AutoPause(this.rules);

  final AutoPauseRules rules;

  static const maxAccuracy = 35.0;
  static const stillSec = 9;
  static const maxGapSec = 5;
  static const keepSec = 90;
  static const slowCircle = 5.0;
  static const _windows = [12, 16, 22, 30, 40, 50, 60];

  bool stopped = false;
  bool _held = false;
  final List<_Point> _points = [];
  AutoFix? _origin;
  double _ax = 0;
  double _ay = 0;
  double _spread = 0;
  int _still = 0;

  int get kept => _points.length;

  void reset() {
    stopped = false;
    _held = false;
    _points.clear();
    _still = 0;
  }

  void goOn() {
    reset();
    _held = true;
  }

  AutoChange? add(AutoFix fix) {
    if (!fix.lat.isFinite || !fix.lon.isFinite || !(fix.accuracy <= maxAccuracy)) return null;
    final last = _points.lastOrNull?.fix.time;
    if (last != null && !fix.time.isAfter(last)) return null;
    final origin = _origin ??= fix;
    final point = (
      x: (fix.lon - origin.lon) * 111195 * math.cos(origin.lat * math.pi / 180),
      y: (fix.lat - origin.lat) * 111195,
      fix: fix,
    );
    final gap = last != null && _sec(last, fix.time) > maxGapSec;
    if (gap && !stopped) _points.clear();
    _points.add(point);
    while (_sec(_points.first.fix.time, fix.time) > keepSec) {
      _points.removeAt(0);
    }
    return stopped ? _checkGo(gap) : _checkStop();
  }

  static double _sec(DateTime a, DateTime b) => b.difference(a).inMilliseconds / 1000;

  bool get _hasSpeed => _points.last.fix.speed != null;

  int _from(int seconds) {
    final end = _points.last.fix.time;
    var i = _points.length - 1;
    while (i > 0 && _sec(_points[i - 1].fix.time, end) <= seconds) {
      i--;
    }
    return _sec(_points[i].fix.time, end) >= seconds - 0.5 && _points.length - i >= 4 ? i : -1;
  }

  ({double speed, double error, double x, double y}) _fit(int from) {
    final n = _points.length - from;
    var t = 0.0, x = 0.0, y = 0.0;
    final start = _points[from].fix.time;
    for (var i = from; i < _points.length; i++) {
      t += _sec(start, _points[i].fix.time);
      x += _points[i].x;
      y += _points[i].y;
    }
    t /= n;
    x /= n;
    y /= n;
    var tt = 0.0, tx = 0.0, ty = 0.0;
    for (var i = from; i < _points.length; i++) {
      final dt = _sec(start, _points[i].fix.time) - t;
      tt += dt * dt;
      tx += dt * (_points[i].x - x);
      ty += dt * (_points[i].y - y);
    }
    final vx = tx / tt, vy = ty / tt;
    var left = 0.0;
    for (var i = from; i < _points.length; i++) {
      final dt = _sec(start, _points[i].fix.time) - t;
      final dx = _points[i].x - x - vx * dt, dy = _points[i].y - y - vy * dt;
      left += dx * dx + dy * dy;
    }
    return (speed: math.sqrt(vx * vx + vy * vy), error: math.sqrt(left / (2 * math.max(1, n - 2)) / tt), x: x, y: y);
  }

  AutoChange? _checkStop() {
    if (_held) {
      final from = _from(stillSec);
      if (from < 0) return null;
      final speeds = _speeds(from);
      final moved = speeds.isEmpty
          ? _fit(from).speed - _fit(from).error > rules.goSpeed
          : speeds[speeds.length ~/ 2] >= rules.goSpeed;
      if (!moved) return null;
      _held = false;
    }
    return _hasSpeed ? _stopBySpeed() : _stopByPlace();
  }

  List<double> _speeds(int from) => [
        for (var i = from; i < _points.length; i++)
          ?_points[i].fix.speed,
      ]..sort();

  AutoChange? _stopBySpeed() {
    final from = _from(stillSec);
    if (from < 0) return null;
    final speeds = _speeds(from);
    final slow = speeds.where((v) => v < rules.stopSpeed).length;
    if (slow < (_points.length - from) * 0.75) return null;
    final fit = _fit(from);
    if (fit.speed - 2.5 * fit.error > rules.stopSpeed * 1.5) return null;
    var first = from;
    var misses = 0;
    for (var i = _points.length - 1; i >= 0 && misses < 2; i--) {
      final v = _points[i].fix.speed;
      if (v != null && v < rules.stopSpeed) {
        first = i;
        misses = 0;
      } else {
        misses++;
      }
      if (i > 0 && _sec(_points[i - 1].fix.time, _points[i].fix.time) > maxGapSec) break;
    }
    return _stopAt(first);
  }

  AutoChange? _stopByPlace() {
    var tried = -1;
    final slowPace = rules.stopSpeed < 0.5;
    for (final window in _windows) {
      if (slowPace && window < _windows.last) continue;
      final from = _from(window);
      if (from < 0) return null;
      if (from == tried) continue;
      tried = from;
      final fit = _fit(from);
      if (fit.speed + 2 * fit.error >= rules.stopSpeed) continue;
      final away = [for (var i = from; i < _points.length; i++) _away(i, fit.x, fit.y)]..sort();
      if (slowPace && away[away.length * 9 ~/ 10] > slowCircle) continue;
      final radius = math.max(4.0, away[away.length ~/ 2] * 1.5);
      var first = _points.length - 1;
      var misses = 0;
      for (var i = _points.length - 1; i >= 0 && misses < 3; i--) {
        if (_away(i, fit.x, fit.y) <= radius) {
          first = i;
          misses = 0;
        } else {
          misses++;
        }
        if (i > 0 && _sec(_points[i - 1].fix.time, _points[i].fix.time) > maxGapSec) break;
      }
      return _stopAt(first);
    }
    return null;
  }

  double _away(int i, double x, double y) {
    final dx = _points[i].x - x, dy = _points[i].y - y;
    return math.sqrt(dx * dx + dy * dy);
  }

  AutoChange _stopAt(int first) {
    stopped = true;
    _still = 0;
    _ax = 0;
    _ay = 0;
    _spread = 0;
    for (var i = first; i < _points.length; i++) {
      _settle(i);
    }
    return AutoStopped(_points[first].fix.time);
  }

  void _settle(int i) {
    _still++;
    final w = 1 / math.min(_still, _still <= 30 ? 30 : 300);
    _ax += (_points[i].x - _ax) * w;
    _ay += (_points[i].y - _ay) * w;
    if (_still > 1 && _still <= 30) _spread += (_away(i, _ax, _ay) - _spread) / math.min(_still - 1, 60);
  }

  bool _lastAll(int count, bool Function(int i) test) {
    if (_points.length < count) return false;
    for (var i = _points.length - count; i < _points.length; i++) {
      if (!test(i)) return false;
    }
    return true;
  }

  AutoChange? _checkGo(bool gap) {
    final end = _points.length - 1;
    final reach = math.min(25.0, math.max(7.0, _spread * 2.5));
    final far = reach * (_hasSpeed ? 2 : 1);
    final fast = _hasSpeed && _lastAll(rules.goFixes, (i) => (_points[i].fix.speed ?? 0) >= rules.goSpeed);
    final away = _lastAll(3, (i) => _away(i, _ax, _ay) > far);
    if (!fast && !away) {
      if (_away(end, _ax, _ay) <= (_still < 30 ? reach : reach / 2) && (_points[end].fix.speed ?? 0) < rules.goSpeed) {
        _settle(end);
      }
      return null;
    }
    var first = end;
    if (fast) {
      while (first > 0 && (_points[first - 1].fix.speed ?? 0) >= rules.stopSpeed) {
        first--;
      }
    } else {
      final near = math.max(2.5, _spread * 1.2);
      while (first > 0 && _away(first - 1, _ax, _ay) > near) {
        first--;
      }
    }
    var since = _points[first].fix.time;
    if (first > 0) {
      final before = _points[first - 1].fix.time;
      if (_sec(before, since) > maxGapSec) {
        final guess = since.subtract(Duration(seconds: (_away(first, _ax, _ay) / rules.usualSpeed).round()));
        since = guess.isAfter(before) ? guess : before;
      }
    }
    final fixes = [for (var i = first; i <= end; i++) _points[i].fix];
    stopped = false;
    _points.removeRange(0, first);
    return AutoMoving(since, fixes);
  }
}
