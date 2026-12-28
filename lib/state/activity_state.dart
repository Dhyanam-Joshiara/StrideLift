part of 'fit_state.dart';

const Map<String, double> kSportMets = {
  'swim': 5.8,
  'football': 7,
  'basketball': 6.5,
  'volleyball': 4,
  'tennis': 7.3,
  'padel': 6,
  'badminton': 5.5,
  'squash': 7.3,
  'table-tennis': 4,
  'handball': 8,
  'rugby': 8.3,
  'boxing': 7.8,
  'martial-arts': 10.3,
  'climbing': 5.8,
  'skiing': 7,
  'surfing': 3,
  'dance': 7.8,
  'golf': 4.8,
  'yoga': 2.5,
  'surya-namaskar': 3.3,
  'cricket': 4.8,
  'kabaddi': 6.3,
  'kho-kho': 5.8,
  'pilates': 3,
  'aerobics': 7.3,
};

const kNoDistance = {
  'football', 'basketball', 'volleyball', 'tennis', 'padel', 'badminton', 'squash', 'table-tennis', 'handball', 'rugby', 'boxing',
  'martial-arts', 'climbing', 'dance', 'yoga', 'surya-namaskar', 'cricket', 'kabaddi', 'kho-kho', 'pilates', 'aerobics',
};

const kRopeMet = 8.8;

bool ropeOnly(LoggedSession s) => s.exercises.length == 1 && s.exercises.single.id == 'jump-rope';

double rideMet(double? kmh) => switch (kmh) {
      null => 7.5,
      < 16 => 4,
      < 19.2 => 6.8,
      < 22.4 => 8,
      < 25.6 => 10,
      _ => 12,
    };

enum FormZone { learning, easy, steady, hard, tooHard }

class FormDay {
  const FormDay(this.day, this.load, this.fitness, this.fatigue);

  final DateTime day;
  final double load;
  final double fitness;
  final double fatigue;
}

class TrainingForm {
  const TrainingForm(this.days, this.history);

  final List<FormDay> days;
  final int history;

  static const learnDays = 21;

  FormZone get zone {
    final last = days.last;
    if (history < learnDays || last.fitness < 3) return FormZone.learning;
    final ratio = last.fatigue / last.fitness;
    return ratio < 0.8
        ? FormZone.easy
        : ratio <= 1.3
            ? FormZone.steady
            : ratio <= 1.6
                ? FormZone.hard
                : FormZone.tooHard;
  }
}

mixin ActivityState on SplitState, FitCore, StatsState, RunState {
  void goRun() => pushRoute('run');
  void goForm() => pushRoute('form');

  IntervalPlan? runPlan;

  void setRunPlan(IntervalPlan? plan) {
    runPlan = plan;
    _persist();
    notifyListeners();
  }

  static const _effortPoints = [2, 3.5, 5, 7, 9];

  double trainingLoad(LoggedSession s) {
    final strain = s.strain;
    if (strain != null && s.exercises.every((e) => kRunIds.contains(e.id)) && runSecOf(s) > 0) {
      return _effortPoints[strain.clamp(1, 5) - 1] * runSecOf(s) / 60 / 3;
    }
    final kg = _weightOn(s.day);
    var load = 0.0;
    var cardio = 0;
    for (final e in s.exercises) {
      final burned = cardioKcal(s, e);
      if (burned == null || burned.sec <= 0) continue;
      cardio += burned.sec;
      load += burned.total / kg * 10;
    }
    final lifting = (s.durationSec - cardio).clamp(0, 3 * 3600);
    if (s.exercises.any((e) => cardioKcal(s, e) == null)) load += lifting / 3600 * 50;
    return load;
  }

  TrainingForm? get trainingForm => _remember('trainingForm', () {
        if (sessions.isEmpty) return null;
        final today = todayDate();
        final first = sessions.first.dayKey;
        final span = today.difference(first).inDays;
        if (span < 0) return null;
        final from = shiftDays(today, -math.min(span, 400));
        final loads = <DateTime, double>{};
        for (final s in sessions.reversed) {
          if (s.dayKey.isBefore(from)) break;
          loads[s.dayKey] = (loads[s.dayKey] ?? 0) + trainingLoad(s);
        }
        final days = <FormDay>[];
        var fitness = 0.0, fatigue = 0.0;
        var slow = 1.0, fast = 1.0;
        for (var d = from; !d.isAfter(today); d = shiftDays(d, 1)) {
          final load = loads[d] ?? 0;
          fitness += (load - fitness) / 42;
          fatigue += (load - fatigue) / 7;
          slow *= 1 - 1 / 42;
          fast *= 1 - 1 / 7;
          days.add(FormDay(d, load, fitness / (1 - slow), fatigue / (1 - fast)));
        }
        return TrainingForm(days, span + 1);
      }, todayDate());

  List<({DateTime start, double km})> runWeeks([int count = 12]) {
    final today = todayDate();
    final monday = shiftDays(today, -((today.weekday - weekStartDay + 7) % 7));
    return [
      for (var i = count - 1; i >= 0; i--)
        (start: shiftDays(monday, -7 * i), km: kmBetween(shiftDays(monday, -7 * i), shiftDays(monday, 7 - 7 * i))),
    ];
  }

  LoggedSession saveRun(RunResult r, {String? name}) {
    if (r.stations.isNotEmpty) return _saveStations(r);
    final build = r.build;
    return _fileActivity(
      r.activity.exerciseId,
      end: r.end,
      elapsedSec: r.end.difference(r.start).inSeconds,
      sec: r.activeSec,
      km: build == null ? null : _round3(build.meters / 1000),
      route: build == null
          ? null
          : RouteTrack(build.track.points,
              climb: build.track.climb,
              kmSplits: r.kmSplits,
              miSplits: r.miSplits,
              efforts: r.activity == RunActivity.run ? build.track.efforts : null),
      laps: r.laps,
      walks: r.walks,
      name: name,
    );
  }

  @override
  int stationMetersOf(LoggedSession s, LoggedExercise e, LoggedSet x) {
    final run = s.run;
    if (run == null || (x.km ?? 0) > 0) return 0;
    final far = [
      for (final l in run.laps)
        if (l.kind == RunStepKind.station && l.rep >= 1 && l.rep <= run.stations.length && l.sec >= 1)
          if (run.stations[l.rep - 1] case final target when target.id == e.id && target.meters + target.reps + target.sec > 0)
            target.meters,
    ];
    final at = e.sets.indexWhere((y) => identical(x, y));
    return far.length == e.sets.length && at >= 0 ? far[at] : 0;
  }

  LoggedSession _saveStations(RunResult r) {
    final build = r.build;
    final runs = [
      for (final l in r.laps)
        if (l.kind != RunStepKind.station && l.sec >= 1 && l.meters >= 20)
          LoggedSet(0, 0, sec: l.sec.round(), km: _round3(l.meters / 1000)),
    ];
    final byId = <String, List<LoggedSet>>{};
    for (final l in r.laps) {
      if (l.kind != RunStepKind.station || l.rep < 1 || l.rep > r.stations.length || l.sec < 1) continue;
      final target = r.stations[l.rep - 1];
      if (target.meters == 0 && target.reps == 0 && target.sec == 0) continue;
      final far = modeOf(target.id) == 'cardio' && target.meters > 0;
      (byId[target.id] ??= [])
          .add(LoggedSet(target.reps, target.kg, sec: l.sec.round(), km: far ? target.meters / 1000 : null));
    }
    final runId = r.indoor ? 'running' : r.activity.exerciseId;
    LoggedExercise named(String id, List<LoggedSet> sets) {
      final ex = exerciseById(id);
      return LoggedExercise(id, ex?.name ?? id, ex?.primary ?? 'quads', sets);
    }

    final entry = LoggedSession(
      r.end,
      r.end.difference(r.start).inSeconds.clamp(1, 48 * 3600),
      [
        if (runs.isNotEmpty) named(runId, runs),
        for (final e in byId.entries) named(e.key, e.value),
        if (runs.isEmpty && byId.isEmpty) named(runId, [LoggedSet(0, 0, sec: r.activeSec)]),
      ],
      name: t.rcMixName,
      route: build == null ? null : RouteTrack(build.track.points, climb: build.track.climb),
      run: RunDetails(laps: r.laps, stations: r.stations, shoe: shoeFor(runId)?.id),
    );
    _addActivity(entry);
    return entry;
  }

  void _addActivity(LoggedSession entry) {
    sessions
      ..add(entry)
      ..sort((a, b) => a.date.compareTo(b.date));
    healthSave(entry);
    persistNow();
    _planChanged();
    refreshAwards();
    notifyListeners();
  }

  LoggedSession logActivity(String exerciseId, {required DateTime end, required int sec, double? km}) =>
      _fileActivity(exerciseId, end: end, elapsedSec: sec, sec: sec, km: km == null || km <= 0 ? null : _round3(km));

  LoggedSession _fileActivity(String id,
      {required DateTime end,
      required int elapsedSec,
      required int sec,
      double? km,
      RouteTrack? route,
      List<RunLap> laps = const [],
      bool walks = false,
      String? name}) {
    final ex = exerciseById(id);
    final guided = laps.any((l) => l.kind == RunStepKind.work);
    final run = RunDetails(laps: guided ? laps : const [], walks: guided && walks, shoe: shoeFor(id)?.id);
    final entry = LoggedSession(
      end,
      elapsedSec.clamp(1, 48 * 3600),
      [
        LoggedExercise(id, ex?.name ?? id, ex?.primary ?? 'quads', [LoggedSet(0, 0, sec: sec, km: km)]),
      ],
      name: name,
      route: route,
      run: run.isEmpty ? null : run,
    );
    _addActivity(entry);
    return entry;
  }

  double kmBetween(DateTime from, DateTime to, {String id = 'outdoor-run'}) {
    var km = 0.0;
    for (final s in sessions) {
      final day = s.dayKey;
      if (day.isBefore(from) || !day.isBefore(to)) continue;
      for (final e in s.exercises) {
        if (e.id != id && !(id == 'outdoor-run' && e.id == 'running')) continue;
        km += e.sets.fold(0.0, (sum, x) => sum + (x.km ?? 0));
      }
    }
    return km;
  }

  ({double done, double usual, double cap})? get runWeek {
    final today = todayDate();
    final done = kmBetween(shiftDays(today, -6), shiftDays(today, 1));
    final usual = kmBetween(shiftDays(today, -34), shiftDays(today, -6)) / 4;
    if (done <= 0 && usual <= 0) return null;
    return (done: done, usual: usual, cap: math.max(usual * 1.1, usual + 2));
  }
}
