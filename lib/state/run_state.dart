part of 'fit_state.dart';

const kRunIds = {'outdoor-run', 'running'};

class RunBest {
  const RunBest(this.session, this.sec, {this.approx = false, this.check = false});

  final LoggedSession session;
  final double sec;
  final bool approx;
  final bool check;
}

typedef RunWeekView = ({int index, DateTime monday, List<DatedRun> runs, List<LoggedSession?> done});

mixin RunState on SplitState, FitCore, StatsState {
  RunPlan? runProgram;
  RacePlan? racePlan;
  final List<GoalRace> races = [];
  final List<Shoe> shoes = [];
  DateTime? _runPlanOff;

  void goRunPlan() => pushRoute('run-plan');

  bool isRunSession(LoggedSession s) => s.exercises.any((e) => kRunIds.contains(e.id));

  double runKmOf(LoggedSession s) => [
        for (final e in s.exercises)
          if (kRunIds.contains(e.id)) ...e.sets.map((x) => x.km ?? 0.0),
      ].fold(0.0, (a, b) => a + b);

  int runSecOf(LoggedSession s) => [
        for (final e in s.exercises)
          if (kRunIds.contains(e.id)) ...e.sets.map((x) => x.sec ?? 0),
      ].fold(0, (a, b) => a + b);

  List<LoggedSession> get runSessions =>
      _remember('runSessions', () => [for (final s in sessions) if (isRunSession(s)) s]);

  bool withStations(LoggedSession s) => s.run?.stations.isNotEmpty ?? false;

  List<LoggedSession> get plainRuns =>
      _remember('plainRuns', () => [for (final s in runSessions) if (!withStations(s)) s]);

  bool _sickOn(DateTime day) => const {'sick', 'injury'}.contains(daysOff[_dayId(day)]);

  PlannedRun? raceRunOn(DateTime day) => null;

  void startRunProgram(RunPlan plan) {
    runProgram = plan;
    racePlan = null;
    final race = plan.race;
    if (race != null && raceOn(race) == null) {
      races.add(GoalRace('r${DateTime.now().microsecondsSinceEpoch}', name: '', date: race, km: plan.goal.km));
      _sortRaces();
    }
    _runChanged();
  }

  void endRunProgram() {
    runProgram = null;
    _runChanged();
  }

  void setRunDays(List<int> days) {
    final plan = runProgram;
    if (plan == null || days.length != plan.days.length || days.toSet().length != days.length) return;
    final monday = runMonday(todayDate());
    final week = runWeekView(monday);
    runProgram = plan.withDays(days, monday, _sickOn, _keepsDay({
      for (final (i, r) in (week?.runs ?? const <DatedRun>[]).indexed) if (week!.done[i] != null) r.day,
    }));
    _runChanged();
  }

  bool Function(DateTime was, DateTime now) _keepsDay(Set<DateTime> done) {
    final today = todayDate();
    return (was, now) => done.contains(was) || (!was.isBefore(today) && now.isBefore(today));
  }

  ({int run, int ride}) get longestMinutes => _remember('longestMinutes', () {
        final from = shiftDays(todayDate(), -30);
        var run = 0, ride = 0;
        for (final s in sessions) {
          if (s.dayKey.isBefore(from) || withStations(s)) continue;
          int of(bool Function(String id) sport) =>
              s.exercises.where((e) => sport(e.id)).fold(0, (a, e) => a + e.sets.fold(0, (b, x) => b + (x.sec ?? 0))) ~/ 60;
          run = math.max(run, of(kRunIds.contains));
          ride = math.max(ride, of(const {'outdoor-cycling', 'cycling'}.contains));
        }
        return (run: run, ride: ride);
      }, todayDate());

  void setRunLevel(int level) {
    final plan = runProgram;
    if (plan == null || !plan.beginner) return;
    final today = todayDate();
    final ran = runSessions.any((s) => s.dayKey == today);
    runProgram = plan.copyWith(level: level.clamp(0, plan.weeks - 1), from: shiftDays(today, ran ? 1 : 0));
    _runChanged();
  }

  void _runChanged() {
    _persist();
    _planChanged();
    notifyListeners();
  }

  List<({DateTime day, int minutes, LoggedSession run})> _ranBetween(DateTime from, DateTime to) => [
        for (final s in runSessions)
          if (!s.dayKey.isBefore(from) && s.dayKey.isBefore(to)) (day: s.dayKey, minutes: runSecOf(s) ~/ 60, run: s),
      ];

  RunWeekView? runWeekView(DateTime monday) {
    final plan = runProgram;
    final index = plan?.weekOn(monday, _sickOn);
    if (plan == null || index == null) return null;
    final runs = plan.weekRuns(monday, _sickOn);
    final before = shiftDays(monday, -7), after = shiftDays(monday, 7);
    final earlier = plan.weekOn(before, _sickOn) == null ? const <DatedRun>[] : plan.weekRuns(before, _sickOn);
    final later = plan.weekOn(after, _sickOn) == null ? const <DatedRun>[] : plan.weekRuns(after, _sickOn);
    final from = shiftDays(before, -1);
    final done = matchRuns([...earlier, ...runs, ...later],
        _ranBetween(plan.from.isAfter(from) ? plan.from : from, shiftDays(monday, 15)));
    return (
      index: index,
      monday: monday,
      runs: runs,
      done: done.sublist(earlier.length, earlier.length + runs.length),
    );
  }

  List<RunWeekView> get runProgramWeeks => _remember('runWeeks', () {
        final plan = runProgram;
        if (plan == null || plan.beginner) return const [];
        final last = plan.lastWeek(_sickOn);
        return [
          for (var m = plan.monday; !m.isAfter(last); m = shiftDays(m, 7)) ?runWeekView(m),
        ];
      }, todayDate());

  int get levelRuns {
    final plan = runProgram;
    return plan == null || !plan.beginner
        ? 0
        : {for (final r in _ranBetween(plan.from, shiftDays(todayDate(), 1))) r.day}.length;
  }

  bool get levelDone => levelRuns >= (runProgram?.perWeek ?? 99);

  Map<DateTime, PlannedRun> get _runSchedule => _remember('runSchedule', () {
        final plan = runProgram;
        final today = todayDate();
        final out = <DateTime, PlannedRun>{};
        if (plan == null) return out;
        final last = plan.beginner ? shiftDays(today, 49) : plan.lastWeek(_sickOn);
        for (var m = runMonday(today); !m.isAfter(last); m = shiftDays(m, 7)) {
          final week = runWeekView(m);
          if (week == null) continue;
          for (final (i, r) in week.runs.indexed) {
            final done = week.done[i];
            if (r.day.isBefore(today) || (done != null && done.dayKey != r.day)) continue;
            out[r.day] = r.run;
          }
        }
        return out;
      }, todayDate());

  PlannedRun? runPlannedOn(DateTime day) => runProgram == null ? raceRunOn(dayOf(day)) : _runSchedule[dayOf(day)];

  bool get runDoneToday => runSessions.any((s) => s.dayKey == todayDate());

  PlannedRun? get runToday {
    final today = todayDate(), pick = dayPick;
    if ((runProgram == null && racePlan == null) || runDoneToday || dayOffOn(today) != null) return null;
    if (pick == null) return runPlannedOn(today);
    return pick.sports.contains('outdoor-run') ? runPlannedOn(today) ?? _missedRun : null;
  }

  PlannedRun? get _missedRun {
    final week = runWeekView(runMonday(todayDate()));
    if (week == null) return null;
    return [
      for (final (i, r) in week.runs.indexed)
        if (week.done[i] == null && r.run.kind != RunKind.race && r.day.isBefore(todayDate())) r.run,
    ].firstOrNull;
  }

  ({DateTime day, PlannedRun run})? get nextRun {
    final today = todayDate();
    final days = _runSchedule.keys.where((d) => d.isAfter(today) || (d == today && !runDoneToday)).toList()..sort();
    return days.isEmpty ? null : (day: days.first, run: _runSchedule[days.first]!);
  }

  @override
  SplitDay? _runSplitOn(DateTime day) =>
      runPlannedOn(day) == null || dayOffOn(day) != null ? null : const SplitDay(sports: ['outdoor-run']);

  bool get followsRunPlan => runToday?.guide != null && _runPlanOff != todayDate();

  void followRunPlan(bool on) {
    _runPlanOff = on ? null : todayDate();
    notifyListeners();
  }

  void _sortRaces() => races.sort((a, b) => a.date.compareTo(b.date));

  GoalRace? raceOn(DateTime day) => races.where((r) => r.date == dayOf(day)).firstOrNull;

  GoalRace? get nextRace => races.where((r) => !r.date.isBefore(todayDate())).firstOrNull;

  GoalRace? get raceCard {
    final race = nextRace;
    if (race == null) return null;
    final left = daysBetween(todayDate(), race.date);
    if (left == 0) return raceResult(race) == null ? race : null;
    return race.hidden || left > 56 ? null : race;
  }

  LoggedSession? raceResult(GoalRace race) {
    final ran = (race.kind.isEmpty ? runSessions : sessions).where((s) => s.dayKey == race.date).toList()
      ..sort((a, b) => runKmOf(b).compareTo(runKmOf(a)));
    return ran.firstOrNull;
  }

  void saveRace(GoalRace race) {
    final was = races.where((r) => r.id == race.id).firstOrNull;
    races
      ..removeWhere((r) => r.id == race.id)
      ..add(race);
    _sortRaces();
    final plan = runProgram;
    if (plan != null && was != null && plan.race == was.date && was.date != race.date) {
      final fit = RunPlan.fitTo(plan.goal, todayDate(), race: race.date, days: plan.days, longest: longestMinutes.run);
      runProgram = plan.copyWith(race: () => race.date, from: fit.from, first: fit.first, skipped: fit.skipped, pastDays: const []);
    }
    final program = racePlan;
    if (program != null && was != null && program.race == was.date && was.date != race.date) {
      final fit = RacePlan.fitTo(program.kind, program.weeks, todayDate(),
          race: race.date, days: program.days, size: program.size, longest: longestMinutes);
      racePlan = program.copyWith(
          race: () => race.date, from: fit.from, first: fit.first, skipped: fit.skipped, pastDays: const [], weeks: fit.weeks);
    }
    _runChanged();
  }

  void deleteRace(GoalRace race) {
    races.removeWhere((r) => r.id == race.id);
    _runChanged();
  }

  double? longestRunBefore(DateTime at, {int days = 30, LoggedSession? except}) {
    final from = shiftDays(dayOf(at), -days);
    double? best;
    for (final s in plainRuns) {
      if (s == except || !s.date.isBefore(at) || s.dayKey.isBefore(from)) continue;
      final km = runKmOf(s);
      if (km > 0 && (best == null || km > best)) best = km;
    }
    return best;
  }

  double? get usualRunPace {
    final from = shiftDays(todayDate(), -30);
    var km = 0.0, sec = 0;
    for (final s in plainRuns) {
      if (s.dayKey.isBefore(from) || runKmOf(s) <= 0) continue;
      km += runKmOf(s);
      sec += runSecOf(s);
    }
    return km <= 0 || sec <= 0 ? null : sec / km;
  }

  ({double longest, double cap})? get runCap {
    if (raceOn(todayDate()) != null) return null;
    final longest = longestRunBefore(DateTime.now());
    return longest == null ? null : (longest: longest, cap: longest * 1.1);
  }

  ({double longest, double cap})? get runJumpAhead {
    final run = followsRunPlan ? runToday : null;
    final cap = runCap, pace = usualRunPace;
    if (run == null || run.kind == RunKind.walkRun || cap == null || pace == null) return null;
    return run.sec / pace > cap.cap + 0.05 ? cap : null;
  }

  bool get ranFarLately {
    final last = plainRuns.lastOrNull;
    if (last == null || daysBetween(last.dayKey, todayDate()) > 2 || raceOn(last.dayKey) != null) return false;
    final before = longestRunBefore(last.day, except: last);
    return before != null && runKmOf(last) > before * 1.1 + 0.05;
  }

  static final _rough = Expando<Map<int, double>>();

  bool effortsExact(LoggedSession s) => s.route?.efforts != null;

  Map<int, double> effortsOf(LoggedSession s) {
    final track = s.route;
    if (track == null || !isRunSession(s) || withStations(s)) return const {};
    final km = runKmOf(s);
    return track.efforts ?? (_rough[track] ??= track.roughEfforts(km > 0 ? km * 1000 : track.length));
  }

  Map<int, List<RunBest>> get _effortHistory => _remember('effortHistory', () {
        final out = <int, List<RunBest>>{};
        final best = <int, double>{};
        for (final s in runSessions) {
          for (final MapEntry(key: m, value: sec) in effortsOf(s).entries) {
            if (s.run?.left.contains(m) ?? false) continue;
            final before = best[m];
            final check = before != null && sec <= before * 0.9 && !(s.run?.kept.contains(m) ?? false);
            (out[m] ??= []).add(RunBest(s, sec, approx: !effortsExact(s), check: check));
            if (before == null || sec < before) best[m] = sec;
          }
        }
        return out;
      });

  RunBest? runBest(int meters, {LoggedSession? except}) {
    RunBest? best;
    for (final b in _effortHistory[meters] ?? const <RunBest>[]) {
      if (b.session != except && (best == null || b.sec < best.sec)) best = b;
    }
    return best;
  }

  RunBest? effortIn(LoggedSession s, int meters) =>
      _effortHistory[meters]?.where((b) => b.session == s).firstOrNull;

  bool effortLeftOut(LoggedSession s, int meters) => s.run?.left.contains(meters) ?? false;

  void judgeEffort(LoggedSession s, int meters, {required bool keep}) {
    if (!sessions.contains(s)) return;
    s.run = (s.run ?? const RunDetails()).withEffort(meters, keep: keep);
    persistNow();
    notifyListeners();
  }

  ({RunFitness fitness, LoggedSession session, int? meters, bool approx})? get runFitness =>
      _remember('runFitness', () {
        final from = shiftDays(todayDate(), -90);
        ({RunFitness fitness, LoggedSession session, int? meters, bool approx})? best;
        void take(RunFitness f, LoggedSession s, int? m, bool approx) {
          if (f.index.isFinite && f.index > 5 && (best == null || f.index > best!.fitness.index)) {
            best = (fitness: f, session: s, meters: m, approx: approx);
          }
        }

        for (final MapEntry(key: m, value: list) in _effortHistory.entries) {
          if (m < 1500) continue;
          for (final b in list) {
            if (b.check || b.session.dayKey.isBefore(from)) continue;
            take(RunFitness(effortLength(m), b.sec), b.session, m, b.approx);
          }
        }
        for (final s in plainRuns) {
          if (s.route != null || s.dayKey.isBefore(from)) continue;
          final meters = runKmOf(s) * 1000, sec = runSecOf(s);
          if (meters < 1500 || meters > 42300 || sec <= 0) continue;
          if (sec < (meters / 1000) * 150) continue;
          take(RunFitness(meters, sec.toDouble()), s, null, true);
        }
        return best;
      }, todayDate());

  static const kShoeSports = ['outdoor-run', 'running', 'outdoor-walk', 'outdoor-hike'];

  Shoe? shoeById(String? id) => shoes.where((s) => s.id == id).firstOrNull;

  Shoe? shoeFor(String exerciseId) {
    final id = exerciseId == 'running' ? 'outdoor-run' : exerciseId;
    final fits = shoes.where((s) => !s.retired && s.uses.contains(id)).toList();
    return fits.where((s) => s.main).firstOrNull ?? (fits.length == 1 ? fits.first : null);
  }

  double shoeKm(String id) => _remember('shoeKm', () {
        final out = <String, double>{};
        for (final s in sessions) {
          final shoe = s.run?.shoe;
          if (shoe == null) continue;
          for (final e in s.exercises) {
            for (final x in e.sets) {
              out[shoe] = (out[shoe] ?? 0) + (x.km ?? 0);
            }
          }
        }
        return out;
      })[id] ?? 0;

  bool shoeWorn(Shoe s) => !s.retired && s.remindKm != null && shoeKm(s.id) >= s.remindKm!;

  void saveShoe(Shoe shoe) {
    final at = shoes.indexWhere((s) => s.id == shoe.id);
    at < 0 ? shoes.add(shoe) : shoes[at] = shoe;
    if (shoe.main) {
      for (final (i, s) in shoes.indexed) {
        if (s.id != shoe.id && s.main && s.uses.any(shoe.uses.contains)) shoes[i] = s.copyWith(main: false);
      }
    }
    _persist();
    notifyListeners();
  }

  void deleteShoe(Shoe shoe) {
    if (shoeKm(shoe.id) > 0) return saveShoe(shoe.copyWith(retired: true, main: false));
    shoes.removeWhere((s) => s.id == shoe.id);
    _persist();
    notifyListeners();
  }

  void setSessionShoe(LoggedSession s, String? id) {
    if (!sessions.contains(s)) return;
    final next = (s.run ?? const RunDetails()).withShoe(id);
    s.run = next.isEmpty ? null : next;
    persistNow();
    notifyListeners();
  }

  Map<String, dynamic>? runningJson() => runProgram == null && racePlan == null && races.isEmpty && shoes.isEmpty
      ? null
      : {
          if (runProgram != null) 'plan': runProgram!.toJson(),
          if (racePlan != null) 'race': racePlan!.toJson(),
          if (races.isNotEmpty) 'races': [for (final r in races) r.toJson()],
          if (shoes.isNotEmpty) 'shoes': [for (final s in shoes) s.toJson()],
        };

  void loadRunning(Object? raw) {
    final data = raw is Map ? raw : const {};
    List<Object?> list(String k) => data[k] is List ? data[k] as List : const [];
    runProgram = RunPlan.fromJson(data['plan']);
    racePlan = runProgram == null ? RacePlan.fromJson(data['race']) : null;
    _runPlanOff = null;
    races
      ..clear()
      ..addAll([for (final r in list('races')) ?GoalRace.fromJson(r)]);
    _sortRaces();
    shoes
      ..clear()
      ..addAll([for (final s in list('shoes')) ?Shoe.fromJson(s)]);
  }
}
