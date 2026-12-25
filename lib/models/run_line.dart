import 'dart:math' as math;

import 'interval_plan.dart';

const kRunLineAhead = 2;
const kRunLineFirst = 100.0;

enum RunMarkKind { unit, step, finish }

class RunTarget {
  const RunTarget.distance(double this.meters) : sec = null;
  const RunTarget.time(int this.sec) : meters = null;

  final double? meters;
  final int? sec;

  @override
  bool operator ==(Object other) => other is RunTarget && other.meters == meters && other.sec == sec;

  @override
  int get hashCode => Object.hash(meters, sec);
}

class RunMark {
  const RunMark(this.kind, {this.n = 0, this.meters = 0, this.sec, this.done = false, this.best = false, this.step});

  final RunMarkKind kind;
  final int n;
  final double meters;
  final int? sec;
  final bool done;
  final bool best;
  final RunStep? step;
}

class RunLine {
  const RunLine({
    required this.done,
    required this.ahead,
    required this.at,
    required this.from,
    required this.to,
    required this.open,
    this.end,
    this.step,
  });

  final List<RunMark> done;
  final List<RunMark> ahead;
  final double at;
  final double from;
  final double to;
  final bool open;
  final double? end;
  final RunStep? step;

  bool get steps => step != null;
  RunMark? get next => ahead.firstOrNull;

  static bool stepped(IntervalGuide? guide) => guide != null && guide.steps.length > 1;

  static List<int> grouped(List<int> splits, int every) => [
        for (var i = every; i <= splits.length; i += every) splits.sublist(i - every, i).fold(0, (a, b) => a + b),
      ];

  static int? fastest(List<int> times) {
    if (times.length < 2) return null;
    final low = times.reduce(math.min);
    return low == times.reduce(math.max) ? null : times.indexOf(low);
  }

  static double steadyEnd(double? before, double next, double meters) =>
      before != null && before > meters && (next - before).abs() <= 0.2 * math.max(0.0, next - meters) + 10 ? before : next;

  factory RunLine.of({
    required double meters,
    required int sec,
    required List<int> splits,
    required double unit,
    int every = 1,
    RunTarget? target,
    double? pace,
    double? endBefore,
    ({double meters, int? sec})? finished,
    IntervalGuide? guide,
    double? exactSec,
  }) {
    if (stepped(guide)) return RunLine._steps(guide!, exactSec ?? sec.toDouble(), meters);
    final length = unit * every;
    final times = grouped(splits, every);
    final best = fastest(times);
    final done = [
      for (final (i, s) in times.indexed)
        RunMark(RunMarkKind.unit, n: (i + 1) * every, meters: (i + 1) * length, sec: s, done: true, best: i == best),
    ];
    if (finished != null) {
      final at = done.where((m) => m.meters <= finished.meters).length;
      done.insert(at, RunMark(RunMarkKind.finish, meters: finished.meters, sec: finished.sec, done: true));
    }
    final aim = finished == null ? target : null;
    double? end = aim?.meters;
    final seconds = aim?.sec;
    if (seconds != null && pace != null && pace > 0) {
      end = steadyEnd(endBefore, meters + math.max(0, seconds - sec) / pace * 1000, meters);
    }
    final from = times.length * length;
    final ahead = <RunMark>[];
    if (aim == null) {
      final n = meters < kRunLineFirst && finished == null ? 1 : kRunLineAhead;
      for (var i = 1; i <= n; i++) {
        ahead.add(RunMark(RunMarkKind.unit, n: (times.length + i) * every, meters: from + i * length));
      }
    } else if (end == null) {
      for (var i = 1; i <= kRunLineAhead; i++) {
        ahead.add(RunMark(RunMarkKind.unit, n: (times.length + i) * every, meters: from + i * length));
      }
      ahead.add(RunMark(RunMarkKind.finish, meters: from + (kRunLineAhead + 1) * length));
    } else {
      for (var i = 1; from + i * length < end - length * 0.05; i++) {
        ahead.add(RunMark(RunMarkKind.unit, n: (times.length + i) * every, meters: from + i * length));
      }
      ahead.add(RunMark(RunMarkKind.finish, meters: end));
    }
    final start = finished == null ? from : math.max(from, finished.meters);
    final to = ahead.first.meters;
    return RunLine(
      done: done,
      ahead: ahead,
      at: to <= start ? 1 : ((meters - start) / (to - start)).clamp(0.0, 1.0),
      from: start,
      to: to,
      open: aim == null,
      end: end,
    );
  }

  factory RunLine._steps(IntervalGuide guide, double sec, double meters) {
    var beforeSec = 0.0, beforeMeters = 0.0;
    final done = <RunMark>[];
    for (var i = 0; i < guide.index; i++) {
      final e = guide.ends.where((e) => e.step == i + 1).firstOrNull;
      done.add(RunMark(RunMarkKind.step,
          n: i + 1,
          step: guide.steps[i],
          done: true,
          sec: e == null ? null : (e.sec - beforeSec).round(),
          meters: e == null ? 0 : e.meters - beforeMeters));
      if (e != null) {
        beforeSec = e.sec;
        beforeMeters = e.meters;
      }
    }
    if (guide.finished) {
      done.add(RunMark(RunMarkKind.finish, meters: beforeMeters, sec: beforeSec.round(), done: true));
      return RunLine(done: done, ahead: const [], at: 0.5, from: beforeMeters, to: beforeMeters, open: true);
    }
    return RunLine(
      done: done,
      ahead: [
        for (var i = guide.index + 1; i < guide.steps.length; i++) RunMark(RunMarkKind.step, n: i + 1, step: guide.steps[i]),
        const RunMark(RunMarkKind.finish),
      ],
      at: guide.progress(sec, meters),
      from: guide.fromMeters,
      to: guide.fromMeters,
      open: false,
      step: guide.step,
    );
  }
}

double? ghostOffset(RunLine line, double mine, double theirs) {
  final length = line.to - line.from;
  return length <= 0 ? null : ((theirs - mine) / length).clamp(-1.0, 1.0);
}

double barShare(num value, num slowest, num fastest) =>
    fastest == slowest ? 0.7 : 0.35 + 0.65 * ((value - slowest) / (fastest - slowest)).clamp(0.0, 1.0);

({int units, int gap})? splitGap(List<int> mine, double otherMeters, double Function(double meters) otherSecAt, double unit) {
  final n = math.min(mine.length, ((otherMeters + 1) / unit).floor());
  if (n < 1) return null;
  final ours = mine.take(n).fold(0, (a, b) => a + b);
  return (units: n, gap: otherSecAt(n * unit).round() - ours);
}
