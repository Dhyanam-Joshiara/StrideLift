import 'dart:math' as math;

enum RunStepKind { warmup, work, rest, cooldown }

class RunStep {
  const RunStep(this.kind, {this.sec = 0, this.meters = 0, this.rep = 0});

  final RunStepKind kind;
  final int sec;
  final int meters;
  final int rep;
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
  });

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

  List<RunStep> get steps => [
        if (warmSec > 0) RunStep(RunStepKind.warmup, sec: warmSec),
        for (var i = 1; i <= reps; i++) ...[
          RunStep(RunStepKind.work, sec: byDistance ? 0 : workSec, meters: workMeters, rep: i),
          if (i < reps && restSec > 0) RunStep(RunStepKind.rest, sec: restSec, rep: i),
        ],
        if (coolSec > 0) RunStep(RunStepKind.cooldown, sec: coolSec),
      ];

  IntervalPlan copyWith({int? warmSec, int? reps, int? work, int? restSec, int? coolSec}) => IntervalPlan(
        id: id,
        warmSec: (warmSec ?? this.warmSec).clamp(0, 3600),
        reps: (reps ?? this.reps).clamp(1, 30),
        workSec: byDistance ? 0 : (work ?? workSec).clamp(10, 3600),
        workMeters: byDistance ? (work ?? workMeters).clamp(100, 10000) : 0,
        restSec: (restSec ?? this.restSec).clamp(0, 1800),
        coolSec: (coolSec ?? this.coolSec).clamp(0, 3600),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'w': warmSec,
        'n': reps,
        if (byDistance) 'm': workMeters else 's': workSec,
        'r': restSec,
        'c': coolSec,
      };

  static IntervalPlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final base = presets.where((p) => p.id == raw['id']).firstOrNull;
    if (base == null) return null;
    int? read(String k) => raw[k] is num ? (raw[k] as num).toInt() : null;
    return base.copyWith(
        warmSec: read('w'), reps: read('n'), work: read(base.byDistance ? 'm' : 's'), restSec: read('r'), coolSec: read('c'));
  }
}

class IntervalGuide {
  IntervalGuide(IntervalPlan plan) : steps = plan.steps, reps = plan.reps;

  final List<RunStep> steps;
  final int reps;
  int index = 0;
  double _fromSec = 0;
  double _fromMeters = 0;

  double get fromSec => _fromSec;
  double get fromMeters => _fromMeters;

  void restore(int at, double sec, double meters) {
    index = at.clamp(0, steps.length);
    _fromSec = sec;
    _fromMeters = meters;
  }

  bool get finished => index >= steps.length;
  RunStep? get step => finished ? null : steps[index];
  RunStep? get next => index + 1 < steps.length ? steps[index + 1] : null;

  double leftSec(double sec) => math.max(0, (step?.sec ?? 0) - (sec - _fromSec));
  double leftMeters(double meters) => math.max(0, (step?.meters ?? 0) - (meters - _fromMeters));

  double progress(double sec, double meters) {
    final s = step;
    if (s == null) return 1;
    final done = s.meters > 0 ? (meters - _fromMeters) / s.meters : (sec - _fromSec) / s.sec;
    return done.clamp(0.0, 1.0);
  }

  bool advance(double sec, double meters) {
    final before = index;
    while (!finished) {
      final s = steps[index];
      if (s.meters > 0) {
        if (meters - _fromMeters < s.meters) break;
        _fromMeters += s.meters;
        _fromSec = sec;
      } else {
        if (sec - _fromSec < s.sec) break;
        _fromSec += s.sec;
        _fromMeters = meters;
      }
      index++;
    }
    return index != before;
  }

  void skip(double sec, double meters) {
    if (finished) return;
    index++;
    _fromSec = sec;
    _fromMeters = meters;
  }
}
