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
};

double rideMet(double? kmh) => switch (kmh) {
      null => 7.5,
      < 16 => 4,
      < 19.2 => 6.8,
      < 22.4 => 8,
      < 25.6 => 10,
      _ => 12,
    };

mixin ActivityState on FitCore, StatsState {
  void goRun() => pushRoute('run');

  LoggedSession saveRun(RunResult r) {
    final build = r.build;
    final sec = build != null && build.movingSec > 0 ? build.movingSec : r.activeSec;
    return _fileActivity(
      r.activity.exerciseId,
      end: r.end,
      elapsedSec: r.end.difference(r.start).inSeconds,
      sec: sec,
      km: build == null ? null : _round3(build.meters / 1000),
      route: build?.track,
    );
  }

  LoggedSession logActivity(String exerciseId, {required DateTime end, required int sec, double? km}) =>
      _fileActivity(exerciseId, end: end, elapsedSec: sec, sec: sec, km: km == null || km <= 0 ? null : _round3(km));

  LoggedSession _fileActivity(String id,
      {required DateTime end, required int elapsedSec, required int sec, double? km, RouteTrack? route}) {
    final ex = exerciseById(id);
    final entry = LoggedSession(
      end,
      elapsedSec.clamp(1, 48 * 3600),
      [
        LoggedExercise(id, ex?.name ?? id, ex?.primary ?? 'quads', [LoggedSet(0, 0, sec: sec, km: km)]),
      ],
      route: route,
    );
    sessions
      ..add(entry)
      ..sort((a, b) => a.date.compareTo(b.date));
    healthSave(entry);
    persistNow();
    _refreshWidgets();
    refreshAwards();
    notifyListeners();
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
