part of 'fit_state.dart';

mixin FlowState on PlayState, ActivityState {
  static const skipsBeforeAsk = 3;

  bool warmUpOn = true;
  bool coolDownOn = true;
  int warmSkips = 0;
  int coolSkips = 0;
  bool warmAsked = false;
  bool coolAsked = false;
  int? _warmToast;
  bool _coolFinished = false;

  LoggedSession? logYoga(YogaFlow flow, {required String name, required int sec, DateTime? end}) {
    if (sec < kYogaLeastSec) return null;
    final at = end ?? DateTime.now();
    final entry = _fileActivity(flow.sport, end: at, elapsedSec: sec, sec: sec, name: name);
    markMobility(at);
    return entry;
  }

  Map<String, dynamic> flowJson() => {
        if (!warmUpOn) 'w': false,
        if (!coolDownOn) 'c': false,
        if (warmSkips > 0) 'ws': warmSkips,
        if (coolSkips > 0) 'cs': coolSkips,
        if (warmAsked) 'wa': true,
        if (coolAsked) 'ca': true,
        if (_warmedAt != null) 'at': _warmedAt!.toIso8601String(),
      };

  void loadFlow(Object? raw) {
    final j = raw is Map ? raw : const {};
    warmUpOn = j['w'] != false;
    coolDownOn = j['c'] != false;
    warmSkips = (j['ws'] as num?)?.toInt() ?? 0;
    coolSkips = (j['cs'] as num?)?.toInt() ?? 0;
    warmAsked = j['wa'] == true;
    coolAsked = j['ca'] == true;
    _warmedAt = DateTime.tryParse(j['at'] is String ? j['at'] as String : '');
    _warmToast = null;
  }

  @override
  void markWarm() {
    super.markWarm();
    _persist();
  }

  bool get warmedToday => _warmedAt != null && dayOf(_warmedAt!) == todayDate();

  bool get warmsNextStart => warmUpOn && !warmedToday && sessions.isNotEmpty && !WatchLink.instance.onWatch;

  MobilityRun? get flowRun {
    final s = session;
    return s == null || s.complete ? null : s.run;
  }

  bool get flowShows {
    final s = session;
    return s != null && s.flow && !s.manual && (warmUpOn || coolDownOn || s.warmDone != null || s.coolDone != null || s.run != null);
  }

  bool get warmAskDue => !warmAsked && warmUpOn && warmSkips >= skipsBeforeAsk;

  bool get coolAskDue => !coolAsked && coolDownOn && coolSkips >= skipsBeforeAsk;

  void answerFlowAsk({required bool warm, required bool leaveOut}) {
    if (warm) {
      warmAsked = true;
      warmSkips = 0;
      if (leaveOut) warmUpOn = false;
    } else {
      coolAsked = true;
      coolSkips = 0;
      if (leaveOut) coolDownOn = false;
    }
    persistNow();
    notifyListeners();
  }

  void setWarmUp(bool on) {
    warmUpOn = on;
    warmSkips = 0;
    if (on) warmAsked = false;
    final s = session;
    if (s != null && !s.complete && s.flow) {
      if (!on && s.run?.warm == true) {
        _leaveWarm(s);
      } else if (on && s.run == null && s.warmDone == null && !_anyDone(s)) {
        s.run = _runFor(s, warm: true);
        if (s.run != null) _touch();
      }
    }
    persistNow();
    notifyListeners();
  }

  void setCoolDown(bool on) {
    coolDownOn = on;
    coolSkips = 0;
    if (on) coolAsked = false;
    final s = session;
    if (s != null && !s.complete) {
      if (!on) {
        s.atEnd = false;
        if (s.run?.warm == false) s.run = null;
      }
    }
    persistNow();
    notifyListeners();
  }

  ({List<String> muscles, List<String> sports}) _flowWork(Iterable<SessionExercise> exercises) => (
        muscles: {for (final e in exercises) if (countsForMuscles(e.id) && !isCardio(e.id)) e.primary}.toList(),
        sports: {for (final e in exercises) if (!countsForMuscles(e.id) && !kStretchIds.contains(e.id)) e.id}.toList(),
      );

  List<MobilityMove> _flowMoves(Iterable<SessionExercise> exercises, {required bool warm}) {
    final work = _flowWork(exercises);
    return mobilityFor(work.muscles, sports: work.sports, warm: warm, allowed: (id) {
      final ex = exerciseById(id);
      return ex != null && fitsHere(ex) && !isArchived(id);
    });
  }

  MobilityRun? _runFor(WorkoutSession s, {required bool warm}) {
    final moves = _flowMoves(warm ? s.exercises : s.exercises.where((e) => e.sets.any((x) => x.done)), warm: warm);
    return moves.isEmpty ? null : MobilityRun(warm, moves);
  }

  int flowMinutes({required bool warm}) {
    final s = session;
    if (s == null) return 0;
    final run = _runFor(s, warm: warm);
    return run == null ? 0 : FlowPartDone(run.moves.length, run.moves.fold(0, (a, m) => a + m.seconds)).minutes;
  }

  @override
  void onSessionBegun(WorkoutSession s) {
    _warmToast = null;
    if (s.manual || WatchLink.instance.onWatch || sessions.isEmpty) return;
    if (_flowWork(s.exercises).muscles.isEmpty) return;
    s.flow = true;
    if (warmUpOn && !warmedToday) s.run = _runFor(s, warm: true);
  }

  @override
  void dropFlow() {
    final s = session;
    if (s == null || s.complete || !s.flow) return;
    s.flow = false;
    s.run = null;
    persistNow();
    notifyListeners();
  }

  @override
  void flowTick() {
    final run = flowRun;
    if (run == null || sessionPaused || countingDown || route != 'session') return;
    final life = WidgetsBinding.instance.lifecycleState;
    if (life == AppLifecycleState.paused || life == AppLifecycleState.hidden) return;
    run.spent++;
    if (run.left <= 1) {
      _advanceFlow();
      return;
    }
    run.left--;
    if (run.move.sides && run.left == run.move.seconds ~/ 2) Beeper.instance.tick(sound: alarmStyle != 'vibrate');
  }

  void nextMove() {
    if (flowRun != null) _advanceFlow();
  }

  void _advanceFlow() {
    final s = session!;
    final run = s.run!;
    Beeper.instance.go(sound: alarmStyle != 'vibrate');
    _touch();
    if (!run.last) {
      run.at++;
      run.left = run.move.seconds;
      persistNow();
      notifyListeners();
      return;
    }
    final done = FlowPartDone(run.moves.length, run.spent);
    s.run = null;
    if (run.warm) {
      s.warmDone = done;
      warmSkips = 0;
      _warmToast = done.minutes;
      markWarm();
      persistNow();
      notifyListeners();
      _sayNext();
    } else {
      s.coolDone = done;
      coolSkips = 0;
      markMobility();
      _coolFinished = true;
      finishSession();
      _coolFinished = false;
    }
  }

  int? takeWarmToast() {
    final m = _warmToast;
    _warmToast = null;
    return m;
  }

  void _leaveWarm(WorkoutSession s) {
    final run = s.run;
    if (run == null || !run.warm) return;
    if (run.at > 0) s.warmDone = FlowPartDone(run.at, run.spent);
    s.run = null;
    _touch();
  }

  void skipFlow() {
    final s = session;
    final run = flowRun;
    if (s == null || run == null) return;
    if (!run.warm) {
      finishSession();
      return;
    }
    _leaveWarm(s);
    warmSkips++;
    persistNow();
    notifyListeners();
    _sayNext();
  }

  bool _coolDue(WorkoutSession s) =>
      s.flow && coolDownOn && !s.manual && s.coolDone == null && s.exercises.isNotEmpty && !s.exercises.any((e) => e.hasUndone) && _anyDone(s);

  @override
  bool get coolOffered {
    final s = session;
    return s != null && !s.complete && s.run == null && _coolDue(s) && _runFor(s, warm: false) != null;
  }

  bool get flowAtEnd => session?.atEnd == true && coolOffered;

  @override
  void showWorkoutEnd() {
    final s = session;
    if (s == null || !coolOffered) return;
    if (s.restEndsAt != null || s.restFrozen != null) skipRest();
    s.atEnd = true;
    persistNow();
    notifyListeners();
  }

  void reviewFromEnd([int? exercise]) {
    final s = session;
    if (s == null) return;
    s.atEnd = false;
    if (exercise != null) goToExercise(exercise);
    persistNow();
    notifyListeners();
  }

  void startCoolDown() {
    final s = session;
    if (s == null || !coolOffered) return;
    if (s.restEndsAt != null || s.restFrozen != null) skipRest();
    if (sessionPaused) toggleSessionPause();
    s.atEnd = false;
    s.run = _runFor(s, warm: false);
    _touch();
    Beeper.instance.go(sound: alarmStyle != 'vibrate');
    persistNow();
    notifyListeners();
  }

  @override
  void finishSession({bool atLastSet = false}) {
    final s = session;
    if (s != null && !s.complete) {
      final run = s.run;
      final cooling = run != null && !run.warm;
      final offered = cooling || _coolDue(s) && _runFor(s, warm: false) != null;
      if (run != null && run.at > 0) {
        final part = FlowPartDone(run.at, run.spent);
        run.warm ? s.warmDone = part : s.coolDone = part;
      }
      s.run = null;
      s.atEnd = false;
      if (offered && !_coolFinished && !atLastSet && !WatchLink.instance.onWatch) coolSkips++;
    }
    super.finishSession(atLastSet: atLastSet);
  }

  @override
  void persistNow() {
    final s = session;
    if (s != null && s.atEnd && s.exercises.any((e) => e.hasUndone)) s.atEnd = false;
    super.persistNow();
  }
}
