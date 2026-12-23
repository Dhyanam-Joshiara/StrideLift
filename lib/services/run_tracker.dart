import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../models/interval_plan.dart';
import '../models/route_track.dart';
import '../models/run_details.dart';
import 'run_journal.dart';
import 'run_source.dart';

enum RunPhase { idle, running, paused }

enum RunActivity {
  run('outdoor-run', 12),
  walk('outdoor-walk', 5),
  hike('outdoor-hike', 5),
  ride('outdoor-cycling', 30);

  const RunActivity(this.exerciseId, this.maxSpeed);

  final String exerciseId;
  final double maxSpeed;

  static RunActivity byName(Object? raw) => values.asNameMap()[raw] ?? run;
}

class RunResult {
  const RunResult(
      {required this.activity,
      required this.start,
      required this.end,
      required this.activeSec,
      this.build,
      this.kmSplits = const [],
      this.miSplits = const [],
      this.laps = const [],
      this.walks = false});

  final RunActivity activity;
  final DateTime start;
  final DateTime end;
  final int activeSec;
  final RouteBuild? build;
  final List<int> kmSplits;
  final List<int> miSplits;
  final List<RunLap> laps;
  final bool walks;
}

class RunTracker extends ChangeNotifier {
  RunTracker({RunSource? source, RunJournal? journal, DateTime Function()? now})
      : _source = source ?? const GpsRunSource(),
        _journal = journal ?? FileRunJournal(),
        _now = now ?? DateTime.now;

  static RunTracker instance = RunTracker();

  static const maxAccuracy = 35.0;
  static const minStep = 3.0;
  static const minActiveSec = 10;

  final RunSource _source;
  final RunJournal _journal;
  final DateTime Function() _now;

  final List<RouteSample> samples = [];
  final List<int> kmSplits = [];
  final List<int> miSplits = [];
  RunPhase phase = RunPhase.idle;
  RunActivity activity = RunActivity.run;
  DateTime? startedAt;
  double meters = 0;
  double? accuracy;
  bool signalLost = false;
  bool recovered = false;
  bool _starting = false;
  void Function(int count, int seconds, bool miles)? onSplit;
  void Function(IntervalGuide guide)? onStep;
  IntervalGuide? guide;

  int _seg = 0;
  int _activeMs = 0;
  int _splitAtMs = 0;
  int _mileAtMs = 0;
  int _sampleAtMs = 0;
  int _endsKept = 0;
  DateTime? _lastFixAt;
  DateTime? _since;
  StreamSubscription<RunFix>? _sub;
  Timer? _tick;

  bool get active => phase != RunPhase.idle;

  int get _elapsedMs {
    final since = _since;
    return _activeMs + (since == null ? 0 : math.max(0, _now().difference(since).inMilliseconds));
  }

  int get activeSec => _elapsedMs ~/ 1000;

  double get km => meters / 1000;

  double? get secPerKm => meters < 50 || activeSec == 0 ? null : activeSec / km;

  double? get recentSecPerKm {
    if (phase != RunPhase.running || samples.length < 2) return null;
    final last = samples.last;
    if (_now().difference(last.time!).inSeconds > 15) return null;
    var dist = 0.0;
    var i = samples.length - 1;
    while (i > 0 && samples[i - 1].seg == last.seg && last.time!.difference(samples[i - 1].time!).inSeconds <= 30) {
      dist += geoMeters(samples[i - 1].lat, samples[i - 1].lon, samples[i].lat, samples[i].lon);
      i--;
    }
    final sec = last.time!.difference(samples[i].time!).inMilliseconds / 1000;
    if (dist < 15 || sec < 5) return null;
    return sec / (dist / 1000);
  }

  Future<RunPermission> start(RunActivity kind,
      {required String title, required String text, IntervalPlan? plan}) async {
    if (active || _starting) return RunPermission.granted;
    _starting = true;
    try {
      final permission = await _source.ensurePermission();
      if (permission != RunPermission.granted) return permission;
      _clear();
      activity = kind;
      guide = plan == null ? null : IntervalGuide(plan);
      startedAt = _now();
      _since = startedAt;
      phase = RunPhase.running;
      await _journal.begin(kind.name, startedAt!, plan: plan);
      _listen(title, text);
      notifyListeners();
      return permission;
    } finally {
      _starting = false;
    }
  }

  void _listen(String title, String text) {
    _sub?.cancel();
    _sub = _source.watch(title: title, text: text).listen(add, onError: (_) {
      signalLost = true;
      notifyListeners();
    });
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      final last = _lastFixAt ?? startedAt;
      signalLost = phase == RunPhase.running && last != null && _now().difference(last).inSeconds > 20;
      _guide();
      notifyListeners();
    });
  }

  @visibleForTesting
  void add(RunFix fix) {
    if (phase != RunPhase.running) return;
    accuracy = fix.accuracy;
    if (!fix.lat.isFinite || !fix.lon.isFinite || fix.accuracy > maxAccuracy) return;
    if (startedAt != null && fix.time.isBefore(startedAt!.subtract(const Duration(seconds: 2)))) return;
    _lastFixAt = _now();
    signalLost = false;
    final last = samples.lastOrNull;
    if (last != null && last.seg == _seg) {
      final sec = fix.time.difference(last.time!).inMilliseconds / 1000;
      if (sec <= 0) return;
      final d = geoMeters(last.lat, last.lon, fix.lat, fix.lon);
      if (d < math.max(minStep, fix.accuracy * 0.3) || d / sec > activity.maxSpeed) return;
      final before = meters;
      meters += d;
      _markSplits(before);
      _guide();
    }
    final sample = RouteSample(fix.lat, fix.lon, time: fix.time, ele: fix.altitude, seg: _seg);
    samples.add(sample);
    _sampleAtMs = _elapsedMs;
    signalLost = false;
    unawaited(_journal.sample(sample));
    notifyListeners();
  }

  void _guide() {
    final g = guide;
    if (g == null || phase != RunPhase.running) return;
    if (g.advance(_elapsedMs / 1000, meters)) _stepped(g);
  }

  void _stepped(IntervalGuide g) {
    for (; _endsKept < g.ends.length; _endsKept++) {
      final e = g.ends[_endsKept];
      unawaited(_journal.step(e.step, e.sec, e.meters));
    }
    onStep?.call(g);
  }

  void skipStep() {
    final g = guide;
    if (g == null || g.finished || !active) return;
    g.skip(_elapsedMs / 1000, meters);
    _stepped(g);
    notifyListeners();
  }

  void _markSplits(double before) {
    final now = _elapsedMs;
    int when(double target) =>
        (_sampleAtMs + (now - _sampleAtMs) * ((target - before) / (meters - before)).clamp(0.0, 1.0)).round();
    while (km >= kmSplits.length + 1) {
      final at = when((kmSplits.length + 1) * 1000);
      kmSplits.add(((at - _splitAtMs) / 1000).round());
      _splitAtMs = at;
      onSplit?.call(kmSplits.length, kmSplits.last, false);
    }
    while (km / kKmPerMile >= miSplits.length + 1) {
      final at = when((miSplits.length + 1) * 1000 * kKmPerMile);
      miSplits.add(((at - _mileAtMs) / 1000).round());
      _mileAtMs = at;
      onSplit?.call(miSplits.length, miSplits.last, true);
    }
  }

  void pause() {
    if (phase != RunPhase.running) return;
    _activeMs = _elapsedMs;
    _since = null;
    phase = RunPhase.paused;
    signalLost = false;
    _stopListening();
    unawaited(_journal.mark(paused: true, at: _now()));
    notifyListeners();
  }

  Future<RunPermission> resume({required String title, required String text}) async {
    if (phase != RunPhase.paused || _starting) return RunPermission.granted;
    _starting = true;
    try {
      final permission = await _source.ensurePermission();
      if (permission != RunPermission.granted || phase != RunPhase.paused) return permission;
      _seg++;
      _since = _now();
      phase = RunPhase.running;
      recovered = false;
      unawaited(_journal.mark(paused: false, at: _since!));
      _listen(title, text);
      notifyListeners();
      return permission;
    } finally {
      _starting = false;
    }
  }

  RunResult? result() {
    final start = startedAt;
    if (!active || start == null) return null;
    final build = RouteTrack.fromSamples(samples.every((s) => s.ele != null)
        ? samples
        : [for (final s in samples) RouteSample(s.lat, s.lon, time: s.time, hr: s.hr, seg: s.seg)]);
    if (build == null && activeSec < minActiveSec) return null;
    final end = recovered ? (samples.lastOrNull?.time ?? start.add(Duration(seconds: activeSec))) : _now();
    return RunResult(activity: activity, start: start, end: end, activeSec: activeSec,
        build: build,
        kmSplits: List.of(kmSplits),
        miSplits: List.of(miSplits),
        laps: guide?.laps(sec: _elapsedMs / 1000, meters: meters) ?? const [],
        walks: guide?.walks ?? false);
  }

  Future<void> discard() async {
    _stopListening();
    _clear();
    phase = RunPhase.idle;
    notifyListeners();
    await _journal.clear();
  }

  Future<void> recover() async {
    if (active) return;
    final saved = await _journal.read();
    if (saved == null || active) return;
    _clear();
    activity = RunActivity.byName(saved.activity);
    startedAt = saved.start;
    samples.addAll(saved.samples);
    _seg = saved.samples.lastOrNull?.seg ?? 0;
    _activeMs = saved.activeMs;
    for (var i = 1; i < samples.length; i++) {
      final a = samples[i - 1], b = samples[i];
      if (a.seg == b.seg) meters += geoMeters(a.lat, a.lon, b.lat, b.lon);
    }
    final track = RouteTrack.fromSamples(samples)?.track;
    kmSplits.addAll((track?.kmSplits ?? const <int>[]).take(km.floor()));
    miSplits.addAll((track?.miSplits ?? const <int>[]).take((km / kKmPerMile).floor()));
    _mileAtMs = math.min(_activeMs, miSplits.fold(0, (a, b) => a + b) * 1000);
    final plan = saved.plan;
    if (plan != null) guide = IntervalGuide(plan)..restore(saved.stepIndex, saved.stepSec, saved.stepMeters, saved.stepEnds);
    _endsKept = guide?.ends.length ?? 0;
    _splitAtMs = math.min(_activeMs, kmSplits.fold(0, (a, b) => a + b) * 1000);
    phase = RunPhase.paused;
    recovered = true;
    notifyListeners();
  }

  void _stopListening() {
    _sub?.cancel();
    _sub = null;
    _tick?.cancel();
    _tick = null;
  }

  void _clear() {
    guide = null;
    _endsKept = 0;
    samples.clear();
    kmSplits.clear();
    miSplits.clear();
    _mileAtMs = 0;
    _sampleAtMs = 0;
    _lastFixAt = null;
    meters = 0;
    accuracy = null;
    signalLost = false;
    recovered = false;
    startedAt = null;
    _seg = 0;
    _activeMs = 0;
    _splitAtMs = 0;
    _since = null;
  }

  @override
  void dispose() {
    _stopListening();
    super.dispose();
  }
}
