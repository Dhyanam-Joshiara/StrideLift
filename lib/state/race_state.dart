part of 'fit_state.dart';

const kStationSport = 'stations';
const kRaceBaseDays = 90;
const kLongPauseDays = 56;
const kRaceDoctorAge = 40;

enum DayEase { sick, pain, tired }

enum RaceCare { age, heart, pressure, pregnant, pause }

typedef RaceWeekView = ({int index, DateTime monday, List<DatedSession> sessions, List<List<LoggedSession?>> done});

mixin RaceState on RunState, NextSetState, ReadyState {
  static const _raceLegs = {'quads', 'hamstrings', 'glutes'};

  void goRaces() => pushRoute('races');

  bool get hasProgramme => runProgram != null || racePlan != null;

  void startRacePlan(RacePlan plan) {
    runProgram = null;
    racePlan = plan.copyWith(young: adultForRaces == false);
    final race = plan.race;
    if (race != null && raceOn(race) == null) {
      races.add(GoalRace('r${DateTime.now().microsecondsSinceEpoch}',
          name: '', date: race, km: plan.kind.runKm, kind: plan.kind.name));
      _sortRaces();
    }
    _runChanged();
  }

  void endRacePlan() {
    racePlan = null;
    _runChanged();
  }

  void setRaceDays(List<int> days) {
    final plan = racePlan;
    if (plan == null || days.length != plan.days.length || days.toSet().length != days.length) return;
    final monday = runMonday(todayDate());
    racePlan = plan.withDays(days, monday, _sickOn, _keepsDay(_doneDays(monday)));
    _runChanged();
  }

  void setMissing(Set<Station> missing) {
    final plan = racePlan;
    if (plan == null) return;
    racePlan = plan.copyWith(missing: missing);
    _runChanged();
  }

  void moveSession(DateTime from, DateTime to) {
    if (runMonday(from) != runMonday(to) || from == to) return;
    final run = runProgram, race = racePlan;
    if (run != null) runProgram = run.copyWith(moves: [..._freshMoves(run.moves), (from, to)]);
    if (race != null) racePlan = race.copyWith(moves: [..._freshMoves(race.moves), (from, to)]);
    _runChanged();
  }

  void easeDay(DateTime day, {required bool rest}) {
    final run = runProgram, race = racePlan;
    if (run != null) runProgram = run.copyWith(eases: {..._freshEases(run.eases), day: rest});
    if (race != null) racePlan = race.copyWith(eases: {..._freshEases(race.eases), day: rest});
    _runChanged();
  }

  void undoEase(DateTime day) {
    final run = runProgram, race = racePlan;
    if (run != null) runProgram = run.copyWith(eases: {...run.eases}..remove(day));
    if (race != null) racePlan = race.copyWith(eases: {...race.eases}..remove(day));
    _runChanged();
  }

  ({int done, int all}) get programmeDone {
    final race = [for (final w in raceWeeks) ...w.done.map((d) => d.isNotEmpty && !d.contains(null))];
    final run = [for (final w in runProgramWeeks) ...w.done.map((d) => d != null)];
    final all = [...race, ...run];
    return (done: all.where((d) => d).length, all: all.length);
  }

  bool get programmeStarted {
    final race = raceToday;
    return race != null
        ? race.done.any((d) => d != null)
        : runProgram != null && runDoneToday && runPlannedOn(todayDate()) != null;
  }

  bool _heavyOn(DateTime day, {required bool ifDone}) {
    final race = raceWeekView(runMonday(day));
    for (final (i, s) in (race?.sessions ?? const <DatedSession>[]).indexed) {
      if (s.day == day && s.session.heavy && (!ifDone || race!.done[i].any((d) => d != null))) return true;
    }
    final run = runProgram?.beginner ?? true ? null : runWeekView(runMonday(day));
    for (final (i, r) in (run?.runs ?? const <DatedRun>[]).indexed) {
      if (r.day == day &&
          const {RunKind.long, RunKind.quality, RunKind.steady}.contains(r.run.kind) &&
          (!ifDone || run!.done[i] != null)) {
        return true;
      }
    }
    return false;
  }

  @override
  bool get legsBusy => _remember('legsBusy', () {
        final today = todayDate();
        return _heavyOn(shiftDays(today, -1), ifDone: true) || _heavyOn(shiftDays(today, 1), ifDone: false);
      }, todayDate());

  DateTime? _keptDay;

  void keepDay(DateTime day) {
    _keptDay = day;
    notifyListeners();
  }

  bool? easedOn(DateTime day) => (runProgram?.eases ?? racePlan?.eases)?[day];

  List<(DateTime, DateTime)> _freshMoves(List<(DateTime, DateTime)> all) {
    final from = shiftDays(todayDate(), -60);
    return [for (final m in all) if (!m.$1.isBefore(from)) m];
  }

  Map<DateTime, bool> _freshEases(Map<DateTime, bool> all) {
    final from = shiftDays(todayDate(), -60);
    return {for (final e in all.entries) if (!e.key.isBefore(from)) e.key: e.value};
  }

  Set<DateTime> _doneDays(DateTime monday) {
    final race = raceWeekView(monday), run = runWeekView(monday);
    return {
      if (race != null)
        for (final (i, s) in race.sessions.indexed) if (race.done[i].any((d) => d != null)) s.day,
      if (run != null)
        for (final (i, r) in run.runs.indexed) if (run.done[i] != null) r.day,
    };
  }

  List<DateTime> moveChoices(DateTime day) {
    final race = runProgram?.race ?? racePlan?.race;
    final monday = runMonday(day), today = todayDate();
    final done = _doneDays(monday);
    return [
      for (var i = 0; i < 7; i++)
        if (shiftDays(monday, i) case final d
            when d != day && !d.isBefore(today) && !done.contains(d) && !_sickOn(d) && (race == null || d.isBefore(shiftDays(race, -1))))
          d,
    ];
  }

  List<({DoneWork work, LoggedSession log})> _workBetween(DateTime from, DateTime to) => [
        for (final s in sessions)
          if (!s.dayKey.isBefore(from) && s.dayKey.isBefore(to))
            for (final w in workDoneIn(s)) (work: (day: s.dayKey, work: w.work, minutes: w.minutes), log: s),
      ];

  List<({RaceWork work, int minutes})> workDoneIn(LoggedSession s) {
    if (withStations(s)) return [(work: RaceWork.stations, minutes: s.durationSec ~/ 60)];
    int minutes(bool Function(String id) of) =>
        s.exercises.where((e) => of(e.id)).fold(0, (a, e) => a + e.sets.fold(0, (b, x) => b + (x.sec ?? 0))) ~/ 60;
    final swim = minutes((id) => id == 'swim');
    final ride = minutes(const {'outdoor-cycling', 'cycling', 'assault-bike'}.contains);
    final run = minutes(kRunIds.contains);
    final lifts = s.exercises.where((e) => modeOf(e.id) != 'cardio').length;
    return [
      if (swim > 0) (work: RaceWork.swim, minutes: swim),
      if (ride > 0) (work: RaceWork.ride, minutes: ride),
      if (run > 0) (work: RaceWork.run, minutes: run),
      if (lifts > 1) (work: RaceWork.strength, minutes: math.max(0, s.durationSec ~/ 60 - swim - ride - run)),
    ];
  }

  RaceWeekView? raceWeekView(DateTime monday) {
    final plan = racePlan;
    final index = plan?.weekOn(monday, _sickOn);
    if (plan == null || index == null) return null;
    List<DatedSession> week(DateTime m) => plan.weekOn(m, _sickOn) == null ? const [] : plan.weekSessions(m, _sickOn);
    final before = shiftDays(monday, -7);
    final earlier = week(before), now = week(monday), later = week(shiftDays(monday, 7));
    final from = shiftDays(before, -1);
    final done = matchWork(
        [...earlier, ...now, ...later], _workBetween(plan.from.isAfter(from) ? plan.from : from, shiftDays(monday, 15)));
    return (index: index, monday: monday, sessions: now, done: done.sublist(earlier.length, earlier.length + now.length));
  }

  List<RaceWeekView> get raceWeeks => _remember('raceWeeks', () {
        final plan = racePlan;
        if (plan == null) return const <RaceWeekView>[];
        final last = plan.lastWeek(_sickOn);
        return [for (var m = plan.monday; !m.isAfter(last); m = shiftDays(m, 7)) ?raceWeekView(m)];
      }, todayDate());

  Map<DateTime, ({RaceSession session, List<LoggedSession?> done})> get _raceSchedule => _remember('raceSchedule', () {
        final today = todayDate();
        return {
          for (final w in raceWeeks)
            for (final (i, s) in w.sessions.indexed)
              if (!s.day.isBefore(today) && !w.done[i].any((d) => d != null && d.dayKey != s.day))
                s.day: (session: s.session, done: w.done[i]),
        };
      }, todayDate());

  RaceSession? raceSessionOn(DateTime day) => racePlan == null ? null : _raceSchedule[dayOf(day)]?.session;

  ({RaceSession session, List<LoggedSession?> done})? get raceToday {
    final today = todayDate();
    return racePlan == null || dayOffOn(today) != null ? null : _raceSchedule[today];
  }

  ({DateTime day, RaceSession session})? get nextSession {
    if (racePlan == null) return null;
    final today = todayDate();
    final days = [
      for (final e in _raceSchedule.entries)
        if (e.key.isAfter(today) || e.value.done.any((d) => d == null)) e.key,
    ]..sort();
    return days.isEmpty ? null : (day: days.first, session: _raceSchedule[days.first]!.session);
  }

  @override
  PlannedRun? raceRunOn(DateTime day) => raceSessionOn(day)?.run;

  @override
  SplitDay? _runSplitOn(DateTime day) {
    final run = super._runSplitOn(day);
    final session = raceSessionOn(day);
    if (session == null || dayOffOn(day) != null) return run;
    final works = {for (final p in session.parts) p.work};
    final sports = [
      if (works.contains(RaceWork.swim)) 'swim',
      if (works.contains(RaceWork.ride)) 'outdoor-cycling',
      if (works.contains(RaceWork.run)) 'outdoor-run',
      if (works.contains(RaceWork.stations)) kStationSport,
    ];
    if (sports.isEmpty && !works.contains(RaceWork.strength)) return null;
    return SplitDay(sports: sports, muscles: works.contains(RaceWork.strength) ? kMuscleSets['full']! : const []);
  }

  ({double swim, double ride, double run}) get raceBest => _remember('raceBest', () {
        final from = shiftDays(todayDate(), -kRaceBaseDays);
        double top(bool Function(LoggedSession s) ok, bool Function(String id) of) => [
              for (final s in sessions)
                if (!s.dayKey.isBefore(from) && ok(s))
                  s.exercises.where((e) => of(e.id)).fold(0.0, (a, e) => a + e.sets.fold(0.0, (b, x) => b + (x.km ?? 0))),
            ].fold(0.0, math.max);
        return (
          swim: top((_) => true, (id) => id == 'swim'),
          ride: top((_) => true, const {'outdoor-cycling', 'cycling'}.contains),
          run: top((s) => !withStations(s), kRunIds.contains),
        );
      }, todayDate());

  bool raceBaseLogged(RaceKind kind, int weeks) {
    final b = raceBest;
    return kind.baseFor(weeks).met(swim: b.swim, ride: b.ride, run: b.run);
  }

  bool? get adultForRaces => lacks('age') ? null : profile.age >= EnergyInput.adultAge;

  Set<RaceCare> get raceCare => {
        if (!lacks('age') && profile.age >= kRaceDoctorAge) RaceCare.age,
        if (planSafety?.has(HealthFact.heart) ?? false) RaceCare.heart,
        if (planSafety?.has(HealthFact.pressure) ?? false) RaceCare.pressure,
        if (planSafety?.has(HealthFact.pregnant) ?? false) RaceCare.pregnant,
        if (sessions.isNotEmpty && daysBetween(sessions.last.dayKey, todayDate()) >= kLongPauseDays) RaceCare.pause,
      };

  DayEase? get dayEase {
    final today = todayDate();
    if (!hasProgramme || _keptDay == today || easedOn(today) != null) return null;
    final session = raceToday, run = runProgram == null ? null : runToday;
    if (session == null && run == null) return null;
    if ((session?.session.isRace ?? false) || run?.kind == RunKind.race) return null;
    if (session != null && (session.session.kind == RaceDayKind.easier || !session.done.contains(null))) return null;
    if (moodOn(today)?.feltSick ?? false) return DayEase.sick;
    if (_painToday != null || painLately('outdoor-run')) return DayEase.pain;
    final level = ready?.level;
    final heavy = session?.session.heavy ?? !const {RunKind.easy, RunKind.recovery}.contains(run?.kind);
    return level == ReadyLevel.rest || level == ReadyLevel.easy && heavy ? DayEase.tired : null;
  }

  Set<int> get bigWeekdays {
    final run = runProgram, race = racePlan;
    return {
      if (run != null && !run.beginner) run.days.last,
      if (race != null) ...bigDaysOf(race.kind, race.days),
    };
  }

  static Set<int> bigDaysOf(RaceKind kind, List<int> days) {
    final slots = RacePlan.slotsFor(kind, days.length);
    return {for (final (i, d) in days.indexed) if (slots[i].big || slots[i] == RaceSlot.run) d};
  }

  bool _legDay(int weekday) {
    if (splitId.isNotEmpty) return (splitWeek[weekday]?.muscles ?? const []).any(_raceLegs.contains);
    final routine = routineById(weeklyPlan[weekday] ?? '');
    return routine != null && routineMuscleSets(routine).entries.any((e) => _raceLegs.contains(e.key) && e.value >= 5);
  }

  List<({int legs, int big})> legClashes([Set<int>? big]) => [
        for (final d in (big ?? bigWeekdays).toList()..sort())
          if (_legDay((d + 5) % 7 + 1)) (legs: (d + 5) % 7 + 1, big: d),
      ];

  bool _legNear(int d, int moving) =>
      [d % 7 + 1, (d + 5) % 7 + 1].any((x) => x != moving && _legDay(x));

  int _after(int d, Set<int> big) => big.contains((d + 5) % 7 + 1) ? 1 : 0;

  DateTime? get legsBeforeRace {
    final race = runProgram?.race ?? racePlan?.race;
    final today = todayDate();
    if (race == null || race.isBefore(today)) return null;
    return [for (var i = 3; i > 0; i--) shiftDays(race, -i)]
        .where((d) => !d.isBefore(today) && daysBetween(today, d) < 7 && _legDay(d.weekday))
        .firstOrNull;
  }

  int? betterLegDay(int from, [Set<int>? big]) {
    final days = big ?? bigWeekdays;
    if (splitId.isEmpty) return null;
    bool bad(int d) => days.contains(d) || days.contains(d % 7 + 1);
    final free = [for (var i = 1; i < 7; i++) (from - 1 + i) % 7 + 1].where((d) {
      return !bad(d) && !_legDay(d) && !_legNear(d, from);
    }).toList();
    free.sort((a, b) => _after(a, days).compareTo(_after(b, days)));
    return free.where((d) => splitWeek[d]?.isRest ?? true).firstOrNull ?? free.firstOrNull;
  }

  void swapSplitDays(int a, int b) {
    final one = splitWeek[a] ?? SplitDay.rest, two = splitWeek[b] ?? SplitDay.rest;
    setSplitDay(a, two);
    setSplitDay(b, one);
  }

  List<String> raceStrengthIds(RaceSession session) {
    final plan = racePlan;
    final sets = (plan?.kind.tri ?? true) ? kTriStrength : kStationStrength;
    return [
      for (final options in sets[session.strengthSet % sets.length])
        ?options.where((id) => exerciseById(id) != null && fitsHere(exerciseById(id)!) && !isArchived(id)).firstOrNull,
    ];
  }

  void startRaceStrength(RaceSession session) {
    if (_backToParked()) return;
    final ids = raceStrengthIds(session);
    final n = (session.parts.where((p) => p.work == RaceWork.strength).firstOrNull?.minutes ?? 30) < 30 ? 2 : 3;
    _beginSession([for (final id in ids) exerciseById(id)!], plan: {for (final id in ids) id: n});
  }
}
