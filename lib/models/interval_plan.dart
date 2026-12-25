import 'dart:math' as math;

import 'run_details.dart';

enum RunStepKind { warmup, work, rest, cooldown, station }

class StationTarget {
  const StationTarget(this.id, {this.meters = 0, this.reps = 0, this.sec = 0, this.kg = 0});

  final String id;
  final int meters;
  final int reps;
  final int sec;
  final double kg;

  List<Object> toJson() => [id, meters, reps, sec, kg];

  static StationTarget? fromJson(Object? raw) {
    if (raw is! List || raw.length < 5 || raw[0] is! String || raw.skip(1).take(4).any((x) => x is! num)) return null;
    int read(int i) => (raw[i] as num).toInt().clamp(0, 100000);
    return StationTarget(raw[0] as String,
        meters: read(1), reps: read(2), sec: read(3), kg: (raw[4] as num).toDouble().clamp(0, 1000).toDouble());
  }
}

class RunStep {
  const RunStep(this.kind, {this.sec = 0, this.meters = 0, this.rep = 0});

  final RunStepKind kind;
  final int sec;
  final int meters;
  final int rep;

  bool get open => meters <= 0 && sec <= 0;
}

class IntervalPlan {
  const IntervalPlan({
    required this.id,
    this.warmSec = 600,
    this.reps = 6,
    this.workSec = 60,
    this.workMeters = 0,
    this.restSec = 60,
    this.coolSec = 300,
    this.parts = const [],
    this.walks = false,
    this.stations = const [],
    this.indoor = false,
  });

  const IntervalPlan.guided(this.parts, {this.walks = false, this.stations = const [], this.indoor = false})
      : id = guidedId,
        warmSec = 0,
        reps = 0,
        workSec = 0,
        workMeters = 0,
        restSec = 0,
        coolSec = 0;

  static const guidedId = 'plan';

  final List<RunStep> parts;
  final bool walks;
  final List<StationTarget> stations;
  final bool indoor;
  final String id;
  final int warmSec;
  final int reps;
  final int workSec;
  final int workMeters;
  final int restSec;
  final int coolSec;

  static const presets = [
    IntervalPlan(id: 'walkrun', warmSec: 300, reps: 8, workSec: 60, restSec: 90, coolSec: 300),
    IntervalPlan(id: 'speed', warmSec: 600, reps: 6, workSec: 0, workMeters: 400, restSec: 90, coolSec: 600),
    IntervalPlan(id: 'long', warmSec: 600, reps: 4, workSec: 0, workMeters: 1000, restSec: 120, coolSec: 600),
    IntervalPlan(id: 'tempo', warmSec: 600, reps: 3, workSec: 480, restSec: 120, coolSec: 300),
  ];

  bool get byDistance => workMeters > 0;
  bool get isGuided => id == guidedId;
  int get rounds => isGuided ? parts.where((s) => s.kind == RunStepKind.work).length : reps;

  List<RunStep> get steps => isGuided
      ? parts
      : [
          if (warmSec > 0) RunStep(RunStepKind.warmup, sec: warmSec),
          for (var i = 1; i <= reps; i++) ...[
            RunStep(RunStepKind.work, sec: byDistance ? 0 : workSec, meters: workMeters, rep: i),
            if (i < reps && restSec > 0) RunStep(RunStepKind.rest, sec: restSec, rep: i),
          ],
          if (coolSec > 0) RunStep(RunStepKind.cooldown, sec: coolSec),
        ];

  IntervalPlan copyWith({int? warmSec, int? reps, int? work, int? restSec, int? coolSec}) => isGuided
      ? this
      : IntervalPlan(
          id: id,
          warmSec: (warmSec ?? this.warmSec).clamp(0, 3600),
          reps: (reps ?? this.reps).clamp(1, 30),
          workSec: byDistance ? 0 : (work ?? workSec).clamp(10, 3600),
          workMeters: byDistance ? (work ?? workMeters).clamp(100, 10000) : 0,
          restSec: (restSec ?? this.restSec).clamp(0, 1800),
          coolSec: (coolSec ?? this.coolSec).clamp(0, 3600),
          );

  Map<String, dynamic> toJson() => isGuided
      ? {
          'id': id,
          'p': [for (final s in parts) [s.kind.index, s.sec, s.meters, s.rep]],
          if (walks) 'walk': true,
          if (stations.isNotEmpty) 'st': [for (final s in stations) s.toJson()],
          if (indoor) 'in': true,
        }
      : {
          'id': id,
          'w': warmSec,
          'n': reps,
          if (byDistance) 'm': workMeters else 's': workSec,
          'r': restSec,
          'c': coolSec,
        };

  static IntervalPlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    if (raw['id'] == guidedId) {
      final parts = [
        for (final p in raw['p'] is List ? raw['p'] as List : const [])
          if (p is List && p.length > 3 && p.every((x) => x is int) && p[0] >= 0 && p[0] < RunStepKind.values.length)
            if ((p[1] as int) > 0 || (p[2] as int) > 0 || p[0] == RunStepKind.station.index)
              RunStep(RunStepKind.values[p[0] as int], sec: p[1] as int, meters: p[2] as int, rep: p[3] as int),
      ];
      final stations = [for (final s in raw['st'] is List ? raw['st'] as List : const []) ?StationTarget.fromJson(s)];
      final known = parts.every((s) => s.kind != RunStepKind.station || (s.rep > 0 && s.rep <= stations.length));
      return parts.isEmpty || !known
          ? null
          : IntervalPlan.guided(parts, walks: raw['walk'] == true, stations: stations, indoor: raw['in'] == true);
    }
    final base = presets.where((p) => p.id == raw['id']).firstOrNull;
    if (base == null) return null;
    int? read(String k) => raw[k] is num ? (raw[k] as num).toInt() : null;
    return base.copyWith(
        warmSec: read('w'), reps: read('n'), work: read(base.byDistance ? 'm' : 's'), restSec: read('r'), coolSec: read('c'));
  }
}

class IntervalGuide {
  IntervalGuide(IntervalPlan plan)
      : steps = plan.steps,
        reps = plan.rounds,
        walks = plan.walks,
        stations = [...plan.stations],
        indoor = plan.indoor,
        planned = plan.isGuided;

  final List<RunStep> steps;
  final int reps;
  final bool walks;
  final List<StationTarget> stations;
  final bool indoor;
  final bool planned;
  final List<({int step, double sec, double meters})> ends = [];
  int index = 0;
  double _fromSec = 0;
  double _fromMeters = 0;

  double get fromSec => _fromSec;
  double get fromMeters => _fromMeters;

  void restore(int at, double sec, double meters, [List<({int step, double sec, double meters})> before = const []]) {
    index = at.clamp(0, steps.length);
    _fromSec = sec;
    _fromMeters = meters;
    ends
      ..clear()
      ..addAll(before);
  }

  bool get finished => index >= steps.length;
  RunStep? get step => finished ? null : steps[index];
  StationTarget? stationOf(RunStep? s) =>
      s?.kind == RunStepKind.station ? stations.elementAtOrNull(s!.rep - 1) : null;
  RunStep? get next => index + 1 < steps.length ? steps[index + 1] : null;

  double leftSec(double sec) => math.max(0, (step?.sec ?? 0) - (sec - _fromSec));
  bool get hasStations => stations.isNotEmpty;
  bool get byClock => (step?.sec ?? 0) > 0 && steps.any((s) => s.kind == RunStepKind.work);

  double leftMeters(double meters) => math.max(0, (step?.meters ?? 0) - (meters - _fromMeters));

  double progress(double sec, double meters) {
    final s = step;
    if (s == null) return 1;
    if (s.open) return 0;
    final done = s.meters > 0 ? (meters - _fromMeters) / s.meters : (sec - _fromSec) / s.sec;
    return done.clamp(0.0, 1.0);
  }

  bool advance(double sec, double meters) {
    final before = index;
    while (!finished) {
      final s = steps[index];
      if (s.open || (indoor && s.meters > 0)) break;
      if (s.meters > 0) {
        if (meters - _fromMeters < s.meters) break;
        _fromMeters += s.meters;
        _fromSec = sec;
      } else {
        if (sec - _fromSec < s.sec) break;
        _fromMeters += (meters - _fromMeters) * s.sec / (sec - _fromSec);
        _fromSec += s.sec;
      }
      _close();
    }
    return index != before;
  }

  void skip(double sec, double meters) {
    if (finished) return;
    _fromSec = sec;
    _fromMeters = meters;
    _close();
  }

  bool back() {
    if (ends.isEmpty) return false;
    ends.removeLast();
    index = ends.lastOrNull?.step ?? 0;
    _fromSec = ends.lastOrNull?.sec ?? 0;
    _fromMeters = ends.lastOrNull?.meters ?? 0;
    return true;
  }

  void _close() {
    index++;
    ends.add((step: index, sec: _fromSec, meters: _fromMeters));
  }

  List<RunLap> laps({double? sec, double? meters}) {
    final all = [
      ...ends,
      if (!finished && sec != null && meters != null && sec - _fromSec >= 5) (step: index + 1, sec: sec, meters: meters),
    ];
    var before = (step: 0, sec: 0.0, meters: 0.0);
    final out = <RunLap>[];
    for (final e in all) {
      if (e.step == before.step + 1 && e.step <= steps.length) {
        final s = steps[e.step - 1];
        out.add(RunLap(s.kind, s.rep, math.max(0, e.sec - before.sec), math.max(0, e.meters - before.meters)));
      }
      before = e;
    }
    return out;
  }
}
