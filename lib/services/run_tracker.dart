import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../models/auto_pause.dart';
import '../models/interval_plan.dart';
import '../models/route_track.dart';
import '../models/run_details.dart';
import '../models/run_rival.dart';
import '../state/fit_state.dart';
import 'run_journal.dart';
import 'run_notice.dart';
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
      this.walks = false,
      this.stations = const [],
      this.indoor = false});

  final RunActivity activity;
  final DateTime start;
  final DateTime end;
  final int activeSec;
  final RouteBuild? build;
  final List<int> kmSplits;
  final List<int> miSplits;
  final List<RunLap> laps;
  final bool walks;
  final List<StationTarget> stations;
  final bool indoor;
}

class RunTracker extends ChangeNotifier {
  RunTracker(
      {RunSource? source,
      RunJournal? journal,
      DateTime Function()? now,
      bool Function(RunActivity activity)? autoPauses,
      void Function(RunNoticeKind kind, String title)? notice})
      : _source = source ?? const GpsRunSource(),
        _journal = journal ?? FileRunJournal(),
        _now = now ?? DateTime.now,
        _autoPauses = autoPauses ?? ((a) => fit.autoPauses(a.name)),
        _notice = notice ?? RunNotice.show;

  static RunTracker instance = RunTracker();

  static const maxAccuracy = 35.0;
  static const minStep = 3.0;
  static const minActiveSec = 10;
  static const stillAskAfter = Duration(minutes: 30);

  final RunSource _source;
  final RunJournal _journal;
  final DateTime Function() _now;
  final bool Function(RunActivity activity) _autoPauses;
  final void Function(RunNoticeKind kind, String title) _notice;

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
  RivalRace? race;
  bool autoPaused = false;
  bool everAutoPaused = false;
  bool askStill = false;
  void Function(bool paused)? onAuto;
  void Function()? onStill;

  AutoPause? _auto;
  bool _asked = false;
  DateTime? _stoppedAt;
  DateTime? _goAt;
  String _title = '';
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

  bool get indoor => guide?.indoor ?? false;
  bool get hasStations => guide?.hasStations ?? false;

  bool get active => phase != RunPhase.idle;

  int get _elapsedMs {
    final since = _since;
    return _activeMs + (since == null ? 0 : math.max(0, _now().difference(since).inMilliseconds));
  }

  int get activeSec => _elapsedMs ~/ 1000;

  double get km => meters / 1000;

  int unitSec({required bool miles, int every = 1}) {
    final splits = miles ? miSplits : kmSplits;
    final part = splits.skip(splits.length - splits.length % every).fold(0, (a, b) => a + b);
    return math.max(0, _elapsedMs - (miles ? _mileAtMs : _splitAtMs)) ~/ 1000 + part;
  }

  bool get rivalWaits {
    final last = _lastFixAt;
    if (phase != RunPhase.running || autoPaused) return samples.isEmpty;
    return samples.isEmpty || signalLost || last == null || _now().difference(last).inSeconds > 12;
  }

  RivalStand? get rivalStand => race?.update(meters, activeSec, lost: rivalWaits);

  double? get secPerKm => meters < 50 || activeSec == 0 ? null : activeSec / km;

  double? get recentSecPerKm {
    if (phase != RunPhase.running || autoPaused || samples.length < 2) return null;
    final last = samples.last;
    if (_now().difference(last.time!).inSeconds > 15) return null;
    var dist = 0.0;
    var i = samples.length - 1;
    final goAt = _goAt;
    while (i > 0 &&
        samples[i - 1].seg == last.seg &&
        last.time!.difference(samples[i - 1].time!).inSeconds <= 30 &&
        !(goAt != null && samples[i - 1].time!.isBefore(goAt))) {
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
      final permission =
          plan?.indoor ?? false ? RunPermission.granted : await _source.ensurePermission();
      if (permission != RunPermission.granted) return permission;
      _clear();
      activity = kind;
      _auto = AutoPause(AutoPauseRules.of(kind.name));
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
    _title = title;
    _sub?.cancel();
    if (!indoor) {
      _sub = _source.watch(title: title, text: text).listen(add, onError: (_) {
        signalLost = true;
        notifyListeners();
      });
    }
    _tick?.cancel();
    _tick = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  @visibleForTesting
  void tick() {
    final last = _lastFixAt ?? startedAt;
    signalLost = !indoor && phase == RunPhase.running && last != null && _now().difference(last).inSeconds > 20;
    if (autoPaused && !_mayAutoPause) goNow();
    final stopped = _stoppedAt;
    if (autoPaused && !_asked && stopped != null && _now().difference(stopped) >= stillAskAfter) {
      _asked = true;
      askStill = true;
      _notice(RunNoticeKind.stillRunning, _title);
      onStill?.call();
    }
    _guide();
    notifyListeners();
  }

  bool get _mayAutoPause => !hasStations && _autoPauses(activity) && (guide?.step?.sec ?? 0) == 0;

  @visibleForTesting
  void add(RunFix fix) {
    if (phase != RunPhase.running) return;
    accuracy = fix.accuracy;
    if (!fix.lat.isFinite || !fix.lon.isFinite || fix.accuracy > maxAccuracy) return;
    if (startedAt != null && fix.time.isBefore(startedAt!.subtract(const Duration(seconds: 2)))) return;
    _lastFixAt = _now();
    signalLost = false;
    if (!_mayAutoPause) {
      if (autoPaused) goNow();
      _auto?.reset();
    } else {
      final change = _auto?.add(AutoFix(fix.lat, fix.lon, fix.time,
          accuracy: fix.accuracy, speed: fix.speed));
      if (change is AutoStopped) return _autoStop(change.since, fix);
      if (change is AutoMoving) return _autoGo(change, fix);
      if (autoPaused) return notifyListeners();
    }
    if (_accept(fix, _elapsedMs)) notifyListeners();
  }

  bool _accept(RunFix fix, int elapsed) {
    final last = samples.lastOrNull;
    if (last != null && last.seg == _seg) {
      final sec = fix.time.difference(last.time!).inMilliseconds / 1000;
      if (sec <= 0) return false;
      final d = geoMeters(last.lat, last.lon, fix.lat, fix.lon);
      if (d < math.max(minStep, fix.accuracy * 0.3) || d / sec > activity.maxSpeed) return false;
      final before = meters;
      meters += d;
      _markSplits(before, elapsed);
      _guide();
    }
    _record(RouteSample(fix.lat, fix.lon, time: fix.time, ele: fix.altitude, seg: _seg), elapsed);
    return true;
  }

  void _record(RouteSample sample, int elapsed) {
    samples.add(sample);
    _sampleAtMs = elapsed;
    unawaited(_journal.sample(sample));
  }

  void _autoStop(DateTime since, RunFix fix) {
    var at = _now().subtract(fix.time.difference(since));
    final from = _since;
    if (from != null && at.isBefore(from)) at = from;
    _activeMs += from == null ? 0 : math.max(0, at.difference(from).inMilliseconds);
    _since = null;
    autoPaused = true;
    everAutoPaused = true;
    _stoppedAt = at;
    while (samples.length > 1 && samples.last.seg == _seg && samples.last.time!.isAfter(since)) {
      final gone = samples.removeLast();
      final before = samples.last;
      if (before.seg == gone.seg) meters -= geoMeters(before.lat, before.lon, gone.lat, gone.lon);
    }
    meters = math.max(0, meters);
    while (kmSplits.isNotEmpty && km < kmSplits.length) {
      _splitAtMs -= kmSplits.removeLast() * 1000;
    }
    while (miSplits.isNotEmpty && km / kKmPerMile < miSplits.length) {
      _mileAtMs -= miSplits.removeLast() * 1000;
    }
    _splitAtMs = _splitAtMs.clamp(0, _activeMs);
    _mileAtMs = _mileAtMs.clamp(0, _activeMs);
    _sampleAtMs = _activeMs;
    unawaited(_journal.auto(at: at, stoppedAt: since));
    _notice(RunNoticeKind.paused, _title);
    onAuto?.call(true);
    notifyListeners();
  }

  void _autoGo(AutoMoving change, RunFix fix) {
    var at = _now().subtract(fix.time.difference(change.since));
    final stopped = _stoppedAt;
    if (stopped != null && at.isBefore(stopped)) at = stopped;
    _goOn(at, change.since);
    for (final f in change.fixes) {
      _accept(
          RunFix(f.lat, f.lon, f.time,
              accuracy: f.accuracy, altitude: f.time == fix.time ? fix.altitude : samples.lastOrNull?.ele),
          math.max(_activeMs, _elapsedMs - fix.time.difference(f.time).inMilliseconds));
    }
    onAuto?.call(false);
    notifyListeners();
  }

  void _goOn(DateTime at, DateTime? moved) {
    _since = at;
    autoPaused = false;
    askStill = false;
    _stoppedAt = null;
    final last = samples.lastOrNull;
    if (last != null && moved != null) {
      final time = moved.isAfter(last.time!) ? moved : last.time!.add(const Duration(milliseconds: 1));
      _goAt = time;
      _record(RouteSample(last.lat, last.lon, time: time, ele: last.ele, seg: last.seg), _activeMs);
    }
    unawaited(_journal.auto(at: at));
    _notice(RunNoticeKind.going, _title);
  }

  void goNow() {
    if (phase != RunPhase.running || !autoPaused) return;
    _auto?.goOn();
    _goOn(_now(), _lastFixTime);
    onAuto?.call(false);
    notifyListeners();
  }

  DateTime? get _lastFixTime {
    final last = samples.lastOrNull?.time;
    final stopped = _stoppedAt;
    return last == null || stopped == null ? last : last.add(_now().difference(stopped));
  }

  void dismissStill() {
    askStill = false;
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
    if (indoor) meters += g.leftMeters(meters);
    g.skip(_elapsedMs / 1000, meters);
    _stepped(g);
    notifyListeners();
  }

  void skipPart() {
    final g = guide;
    if (g == null || g.finished || !active) return;
    final s = g.step!;
    if (g.stationOf(s) case final target?) changeStation(s.rep - 1, StationTarget(target.id));
    g.skip(_elapsedMs / 1000, meters);
    _stepped(g);
    notifyListeners();
  }

  void backStep() {
    final g = guide;
    if (g == null || !active || !g.back()) return;
    if (indoor) meters = g.fromMeters;
    _endsKept = g.ends.length;
    unawaited(_journal.step(g.index, g.fromSec, g.fromMeters));
    notifyListeners();
  }

  void changeStation(int index, StationTarget target) {
    final g = guide;
    if (g == null || index < 0 || index >= g.stations.length) return;
    g.stations[index] = target;
    if (_journal case final StationJournal journal) unawaited(journal.station(index, target));
    notifyListeners();
  }

  void _markSplits(double before, int now) {
    int when(double target) =>
        (_sampleAtMs + (now - _sampleAtMs) * ((target - before) / (meters - before)).clamp(0.0, 1.0)).round();
    while (km >= kmSplits.length + 1) {
      final at = when((kmSplits.length + 1) * 1000);
      kmSplits.add(((at - _splitAtMs) / 1000).round());
      _splitAtMs = at;
      if (!hasStations) onSplit?.call(kmSplits.length, kmSplits.last, false);
    }
    while (km / kKmPerMile >= miSplits.length + 1) {
      final at = when((miSplits.length + 1) * 1000 * kKmPerMile);
      miSplits.add(((at - _mileAtMs) / 1000).round());
      _mileAtMs = at;
      if (!hasStations) onSplit?.call(miSplits.length, miSplits.last, true);
    }
  }

  void pause() {
    if (phase != RunPhase.running) return;
    _activeMs = _elapsedMs;
    _since = null;
    autoPaused = false;
    askStill = false;
    _stoppedAt = null;
    phase = RunPhase.paused;
    signalLost = false;
    _stopListening();
    unawaited(_journal.mark(paused: true, at: _now()));
    _notice(RunNoticeKind.gone, _title);
    notifyListeners();
  }

  Future<RunPermission> resume({required String title, required String text}) async {
    if (autoPaused) goNow();
    if (phase != RunPhase.paused || _starting) return RunPermission.granted;
    _starting = true;
    try {
      final permission = indoor ? RunPermission.granted : await _source.ensurePermission();
      if (permission != RunPermission.granted || phase != RunPhase.paused) return permission;
      _seg++;
      _auto?.reset();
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
        kmSplits: hasStations ? const [] : List.of(kmSplits),
        miSplits: hasStations ? const [] : List.of(miSplits),
        laps: guide?.laps(sec: _elapsedMs / 1000, meters: meters) ?? const [],
        walks: guide?.walks ?? false,
        stations: List.of(guide?.stations ?? const []),
        indoor: indoor);
  }

  Future<void> discard() async {
    _stopListening();
    _notice(RunNoticeKind.gone, _title);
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
    _auto = AutoPause(AutoPauseRules.of(activity.name));
    _notice(RunNoticeKind.gone, _title);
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
    if (indoor) meters = guide!.fromMeters;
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
    race = null;
    autoPaused = false;
    everAutoPaused = false;
    askStill = false;
    _asked = false;
    _stoppedAt = null;
    _goAt = null;
    _auto = null;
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
