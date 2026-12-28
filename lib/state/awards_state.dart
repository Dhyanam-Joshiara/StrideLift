part of 'fit_state.dart';

enum AwardId {
  firstStep,
  firstWorkout,
  firstRoutine,
  firstRecord,
  streak3,
  streak7,
  workouts10,
  tonne1,
  sets100,
  hours10,
  workouts50,
  tonnes10,
  hours50,
  streak30,
  sets1000,
  workouts100,
  hours100,
  streak100,
  tonnes100,
  workouts365,
  food1,
  food7,
  water30,
  food30,
  food100,
  km5,
  km21,
  km42,
  km100,
  km250,
  streak365,
  workouts500,
  workouts1000,
  tonnes1000,
  hours500,
  records100,
  heavyDay,
  earlyBird,
  exercises75,
  sets10000,
  winter,
  firstRun,
  firstSport,
  weekGoal1,
  weekGoal4,
  weekGoal12,
  weekGoal52,
  restWeek1,
  restWeek12,
  records10,
  records50,
  runs10,
  runs50,
  cardio10h,
  badminton10,
  football10,
  swim10,
  ride10,
  walk10,
  sports3,
  sports5,
  sports10,
  water7,
  protein7,
  protein30,
  food365,
  sleep7,
  sleep30,
  rested7,
  rested30,
  mood1,
  mood7,
  mood30,
  recovery1,
  recovery25,
  sauna10,
  cold10,
  breath10,
  weigh1,
  weighWeeks12,
  measure5,
  photo1,
  photo6,
  exercises25,
  muscles8,
  musclesAll,
  splitWeek,
  splitMonth,
  places2,
  newYear,
  birthday,
  weekend10,
  comeback,
  nightOwl,
  five40,
  five35,
  five30,
  five25,
  long5,
  long10,
  long15,
}

class _AwardTally {
  final Map<String, int> sports = {};
  int sportTimes = 0;
  int runs = 0;
  int cardioSec = 0;
  int weekMuscles = 0;
  int goalWeeks = 0;
  int restWeeks = 0;
  int weekend = 0;
  int evening = 0;
  int newYear = 0;
  int birthday = 0;
  double longestKm = 0;
  double best5k = double.infinity;
}

DateTime Function() seasonNow = DateTime.now;

int? festiveSeasonOf(DateTime d) => d.month == 12
    ? d.year
    : d.month == 1 && d.day <= 6
        ? d.year - 1
        : null;

int? winterSeasonOf(DateTime d) => d.month == 12 && d.day >= 20
    ? d.year
    : d.month == 1 && d.day <= 6
        ? d.year - 1
        : null;

mixin AwardsState on FitCore, SplitState, StatsState, SettingsState, RecoveryState, HealthState, ActivityState, WellnessState, NutritionState {
  final Map<String, DateTime> awards = {};
  final List<AwardId> pendingAwards = [];
  final Set<String> awardsSeen = {};

  int awardGoal(AwardId id) => switch (id) {
        AwardId.firstStep ||
        AwardId.firstWorkout ||
        AwardId.firstRoutine ||
        AwardId.firstRecord =>
          1,
        AwardId.streak3 => 3,
        AwardId.streak7 => 7,
        AwardId.streak30 => 30,
        AwardId.streak100 => 100,
        AwardId.workouts10 => 10,
        AwardId.workouts50 => 50,
        AwardId.workouts100 => 100,
        AwardId.workouts365 => 365,
        AwardId.tonne1 => 1000,
        AwardId.tonnes10 => 10000,
        AwardId.tonnes100 => 100000,
        AwardId.sets100 => 100,
        AwardId.sets1000 => 1000,
        AwardId.hours10 => 10,
        AwardId.hours50 => 50,
        AwardId.hours100 => 100,
        AwardId.food1 => 1,
        AwardId.food7 => 7,
        AwardId.water30 || AwardId.food30 => 30,
        AwardId.food100 => 100,
        AwardId.km5 => 5,
        AwardId.km21 => 21,
        AwardId.km42 => 42,
        AwardId.km100 => 100,
        AwardId.km250 => 250,
        AwardId.streak365 => 365,
        AwardId.workouts500 => 500,
        AwardId.workouts1000 => 1000,
        AwardId.tonnes1000 => 1000000,
        AwardId.hours500 => 500,
        AwardId.records100 => 100,
        AwardId.heavyDay => 10000,
        AwardId.earlyBird => 25,
        AwardId.exercises75 => 75,
        AwardId.sets10000 => 10000,
        AwardId.winter => 5,
        AwardId.firstRun => 1,
        AwardId.firstSport => 1,
        AwardId.weekGoal1 => 1,
        AwardId.weekGoal4 => 4,
        AwardId.weekGoal12 => 12,
        AwardId.weekGoal52 => 52,
        AwardId.restWeek1 => 1,
        AwardId.restWeek12 => 12,
        AwardId.records10 => 10,
        AwardId.records50 => 50,
        AwardId.runs10 => 10,
        AwardId.runs50 => 50,
        AwardId.cardio10h => 10,
        AwardId.badminton10 => 10,
        AwardId.football10 => 10,
        AwardId.swim10 => 10,
        AwardId.ride10 => 10,
        AwardId.walk10 => 10,
        AwardId.sports3 => 3,
        AwardId.sports5 => 5,
        AwardId.sports10 => 10,
        AwardId.water7 => 7,
        AwardId.protein7 => 7,
        AwardId.protein30 => 30,
        AwardId.food365 => 365,
        AwardId.sleep7 => 7,
        AwardId.sleep30 => 30,
        AwardId.rested7 => 7,
        AwardId.rested30 => 30,
        AwardId.mood1 => 1,
        AwardId.mood7 => 7,
        AwardId.mood30 => 30,
        AwardId.recovery1 => 1,
        AwardId.recovery25 => 25,
        AwardId.sauna10 => 10,
        AwardId.cold10 => 10,
        AwardId.breath10 => 10,
        AwardId.weigh1 => 1,
        AwardId.weighWeeks12 => 12,
        AwardId.measure5 => 5,
        AwardId.photo1 => 1,
        AwardId.photo6 => 6,
        AwardId.exercises25 => 25,
        AwardId.muscles8 => 8,
        AwardId.musclesAll => 14,
        AwardId.splitWeek => 1,
        AwardId.splitMonth => 4,
        AwardId.places2 => 2,
        AwardId.newYear => 1,
        AwardId.birthday => 1,
        AwardId.weekend10 => 10,
        AwardId.comeback => 1,
        AwardId.nightOwl => 10,
        AwardId.five40 => 1,
        AwardId.five35 => 1,
        AwardId.five30 => 1,
        AwardId.five25 => 1,
        AwardId.long5 => 5,
        AwardId.long10 => 10,
        AwardId.long15 => 15,
      };

  int awardValue(AwardId id) => switch (id) {
        AwardId.firstStep => onboarded ? 1 : 0,
        AwardId.firstRoutine => _fullRoutines,
        AwardId.firstRecord => _beatOlderDay ? 1 : 0,
        AwardId.streak3 ||
        AwardId.streak7 ||
        AwardId.streak30 ||
        AwardId.streak100 ||
        AwardId.streak365 =>
          currentStreak,
        AwardId.firstWorkout ||
        AwardId.workouts10 ||
        AwardId.workouts50 ||
        AwardId.workouts100 ||
        AwardId.workouts365 ||
        AwardId.workouts500 ||
        AwardId.workouts1000 =>
          totalSessions,
        AwardId.tonne1 || AwardId.tonnes10 || AwardId.tonnes100 || AwardId.tonnes1000 => totalVolumeKg.round(),
        AwardId.sets100 || AwardId.sets1000 || AwardId.sets10000 => totalSets,
        AwardId.hours10 || AwardId.hours50 || AwardId.hours100 || AwardId.hours500 => totalTime.inHours,
        AwardId.records100 => _recordsBeaten,
        AwardId.food1 || AwardId.food7 || AwardId.food30 || AwardId.food100 => _foodDays,
        AwardId.water30 => _waterDays,
        AwardId.km5 || AwardId.km21 || AwardId.km42 => _footKm.floor(),
        AwardId.km100 || AwardId.km250 => _totalKm.floor(),
        AwardId.heavyDay => _heaviestSession.round(),
        AwardId.earlyBird => _earlySessions,
        AwardId.exercises75 => _distinctExercises,
        AwardId.winter => _winterBest,
        AwardId.firstRun || AwardId.runs10 || AwardId.runs50 => _tally.runs,
        AwardId.firstSport => _tally.sportTimes,
        AwardId.weekGoal1 || AwardId.weekGoal4 || AwardId.weekGoal12 || AwardId.weekGoal52 => _tally.goalWeeks,
        AwardId.restWeek1 || AwardId.restWeek12 => _tally.restWeeks,
        AwardId.records10 || AwardId.records50 => _recordsBeaten,
        AwardId.cardio10h => _tally.cardioSec ~/ 3600,
        AwardId.badminton10 => _tally.sports['badminton'] ?? 0,
        AwardId.football10 => _tally.sports['football'] ?? 0,
        AwardId.swim10 => _tally.sports['swim'] ?? 0,
        AwardId.ride10 => _tally.sports['ride'] ?? 0,
        AwardId.walk10 => _tally.sports['walk'] ?? 0,
        AwardId.sports3 || AwardId.sports5 || AwardId.sports10 => _tally.sports.length,
        AwardId.water7 => _waterDays,
        AwardId.protein7 || AwardId.protein30 => _proteinDays,
        AwardId.food365 => _foodDays,
        AwardId.sleep7 || AwardId.sleep30 => _nights.logged,
        AwardId.rested7 || AwardId.rested30 => _nights.rested,
        AwardId.mood1 || AwardId.mood7 || AwardId.mood30 => _moodDays,
        AwardId.recovery1 || AwardId.recovery25 => recovery.length,
        AwardId.sauna10 => recovery.where((e) => e.heatSec > 0).length,
        AwardId.cold10 => recovery.where((e) => e.coldTotalSec > 0).length,
        AwardId.breath10 => recovery.where((e) => e.kind == 'breath').length,
        AwardId.weigh1 => bodyweight.length,
        AwardId.weighWeeks12 => _weighWeeks,
        AwardId.measure5 => _measureDays,
        AwardId.photo1 => shots.where((e) => !e.isEmpty).length,
        AwardId.photo6 => _photoMonths,
        AwardId.exercises25 => _distinctExercises,
        AwardId.muscles8 || AwardId.musclesAll => _tally.weekMuscles,
        AwardId.splitWeek || AwardId.splitMonth => _planWeeks,
        AwardId.places2 => places.length,
        AwardId.newYear => _tally.newYear,
        AwardId.birthday => _tally.birthday,
        AwardId.weekend10 => _tally.weekend,
        AwardId.comeback => _comeback,
        AwardId.nightOwl => _tally.evening,
        AwardId.five40 => _tally.best5k < 40 * 60 ? 1 : 0,
        AwardId.five35 => _tally.best5k < 35 * 60 ? 1 : 0,
        AwardId.five30 => _tally.best5k < 30 * 60 ? 1 : 0,
        AwardId.five25 => _tally.best5k < 25 * 60 ? 1 : 0,
        AwardId.long5 || AwardId.long10 || AwardId.long15 => (_tally.longestKm + 0.001).floor(),
      };

  int get _foodDays =>
      _remember('awardFood', () => {for (final e in foodLog) _dayKey(e.at)}.length, foodLog.length);

  int get _waterDays =>
      _remember('awardWater', () => {for (final w in waterLog) _dayKey(w.at)}.length, waterLog.length);

  int get _proteinDays => _remember('awardProtein', () {
        final per = <DateTime, double>{};
        for (final e in foodLog) {
          final day = _dayKey(e.at);
          per[day] = (per[day] ?? 0) + e.total.protein;
        }
        return per.entries.where((e) {
          final goal = goalsFor(e.key).protein;
          return goal > 0 && e.value >= goal * 0.9;
        }).length;
      }, foodLog.length);

  ({int logged, int rested}) get _nights {
    final health = {...?healthByDay[HealthMetric.sleep]?.keys};
    return _remember('awardNights', () {
      final per = <String, double>{
        for (final day in health)
          if (phoneSleepOn(DateTime.parse(day)) case final p when p.night.isNotEmpty) day: p.nightMin / 60,
        for (final e in sleepLog) HealthMetrics.dayKey(e.day): e.hours,
      };
      return (logged: per.length, rested: per.values.where((h) => h >= 7).length);
    }, (sleepLog.length, health.length, sleepLog.isEmpty ? 0 : identityHashCode(sleepLog.last)));
  }

  int get _moodDays => _remember('awardMood', () => {for (final m in moods) m.day}.length, moods.length);

  int get _weighWeeks => _remember(
      'awardWeigh', () => {for (final b in bodyweight) weekStartOf(b.date)}.length, (bodyweight.length, weekStartDay));

  int get _measureDays =>
      _remember('awardMeasure', () => {for (final m in measures) _dayKey(m.date)}.length, measures.length);

  int get _photoMonths => _remember(
      'awardPhoto',
      () => {
            for (final e in shots)
              if (!e.isEmpty) (e.date.year, e.date.month),
          }.length,
      shots.length);

  Set<DateTime> get _activeDays => {..._sessionDays.keys, ..._checkinDays};

  int get _comeback => _remember('awardComeback', () {
        final days = _activeDays.toList()..sort();
        for (var i = 1; i < days.length; i++) {
          if (days[i].difference(days[i - 1]).inHours >= 14 * 24 - 2) return 1;
        }
        return 0;
      });

  int get _planWeeks {
    final planned = {...splitWeek.keys, if (!rotating) ...weeklyPlan.keys};
    return _remember('awardPlan', () {
      if (planned.length < 2) return 0;
      final days = _activeDays;
      final weeks = {for (final d in days) weekStartOf(d)}.toList()..sort();
      var best = 0, run = 0;
      DateTime? last;
      for (final start in weeks) {
        final done = planned.every((w) => days.contains(shiftDays(start, (w - start.weekday + 7) % 7)));
        run = !done ? 0 : (last != null && shiftDays(last, 7) == start ? run + 1 : 1);
        last = start;
        best = math.max(best, run);
      }
      return best;
    }, (Object.hashAllUnordered(planned), weekStartDay));
  }

  _AwardTally get _tally {
    final born = profile.birthday;
    final today = todayDate();
    return _remember('awardTally', () => _countSessions(born), (born, weekStartDay, profile.weeklyGoal, today));
  }

  _AwardTally _countSessions(DateTime? born) {
    final out = _AwardTally();
    final kinds = <String, ({String? sport, bool run, bool cardio, bool muscles})>{};
    final muscles = <DateTime, Set<String>>{};
    final known = {for (final m in kMuscles) m.id};
    for (final s in sessions) {
      final at = s.day;
      final played = <String>{if (ropeOnly(s)) 'jump-rope'};
      var runKm = 0.0;
      var ran = false;
      for (final e in s.exercises) {
        final kind = kinds[e.id] ??= _kindFor(e.id);
        if (kind.sport != null) played.add(kind.sport!);
        if (kind.run) {
          ran = true;
          for (final x in e.sets) {
            final km = x.km ?? 0;
            final sec = x.sec ?? 0;
            runKm += km;
            if (km >= 5 && sec > 0 && sec / km >= 150) out.best5k = math.min(out.best5k, sec * 5 / km);
          }
        }
        if (kind.cardio) {
          for (final x in e.sets) {
            out.cardioSec += x.sec ?? 0;
          }
        }
        if (kind.muscles && known.contains(e.primary) && e.sets.any((x) => x.counts)) {
          (muscles[weekStartOf(at)] ??= {}).add(e.primary);
        }
      }
      if (ran) out.runs++;
      out.longestKm = math.max(out.longestKm, runKm);
      for (final sport in played) {
        out.sports[sport] = (out.sports[sport] ?? 0) + 1;
      }
      if (played.any((p) => p != 'run' && p != 'walk')) out.sportTimes++;
      if (at.month == 1 && at.day == 1) out.newYear = 1;
      if (born != null && at.month == born.month && at.day == born.day) out.birthday = 1;
      if (at.weekday == DateTime.saturday || at.weekday == DateTime.sunday) out.weekend++;
      if (at.hour >= 20 && at.hour < 23) out.evening++;
    }
    if (runBest(5000) case final exact? when !exact.check && !exact.approx) {
      out.best5k = math.min(out.best5k, exact.sec);
    }
    for (final set in muscles.values) {
      out.weekMuscles = math.max(out.weekMuscles, set.length);
    }
    final weeks = <DateTime, int>{};
    for (final d in _activeDays) {
      final week = weekStartOf(d);
      weeks[week] = (weeks[week] ?? 0) + 1;
    }
    final target = math.min(weeklyTarget, 7);
    final current = weekStartDate;
    for (final e in weeks.entries) {
      if (!hasWeeklyGoal) continue;
      if (e.value >= target) out.goalWeeks++;
      if (e.key.isBefore(current) && e.value >= math.min(target, 6) && e.value <= 6) out.restWeeks++;
    }
    return out;
  }

  ({String? sport, bool run, bool cardio, bool muscles}) _kindFor(String id) {
    final ex = exerciseById(id);
    final sport = switch (id) {
      'outdoor-run' || 'running' => 'run',
      'swim' || 'swimming' => 'swim',
      'cycling' || 'outdoor-cycling' => 'ride',
      'walking' || 'outdoor-walk' || 'hiking' || 'outdoor-hike' => 'walk',
      _ => ex != null && kindOf(ex) == 'sport' ? id : null,
    };
    return (sport: sport, run: sport == 'run', cardio: sport != null || isCardio(id), muscles: countsForMuscles(id));
  }

  double get _totalKm => _awardKm(onFoot: false);

  double get _footKm => _awardKm(onFoot: true);

  double _awardKm({required bool onFoot}) => _remember(('awardKm', onFoot), () {
        var km = 0.0;
        for (final s in sessions) {
          for (final e in s.exercises) {
            if (onFoot && !walksOrRuns(e) && !(exerciseById(e.id) == null && StatsState._walkRunName.hasMatch(e.name.toLowerCase()))) continue;
            for (final x in e.workingSets) {
              km += x.km ?? 0;
            }
          }
        }
        return km;
      });

  double get _heaviestSession => _remember('awardHeavy', () {
        var top = 0.0;
        for (final s in sessions) {
          top = math.max(top, _volumeOf(s));
        }
        return top;
      });

  int get _recordsBeaten => _remember('awardRecords', () {
        final kinds = {for (final r in personalRecords) r.id: r.kind};
        final best = <String, double>{};
        var n = 0;
        for (final s in sessions) {
          for (final e in s.exercises) {
            final kind = kinds[e.id];
            if (kind == null) continue;
            var top = 0.0;
            for (final x in e.workingSets) {
              top = math.max(top, kind == PrKind.weight ? liftScore(e.id, x) : kind.score(x));
            }
            if (top <= 0) continue;
            final before = best[e.id];
            if (before != null && top > before) n++;
            if (before == null || top > before) best[e.id] = top;
          }
        }
        return n;
      });

  bool get _beatOlderDay => _remember('awardFirstRecord', () {
        final kinds = {for (final r in personalRecords) r.id: r.kind};
        final older = <String, double>{};
        final today = <String, double>{};
        DateTime? day;
        for (final s in sessions) {
          if (s.dayKey != day) {
            for (final e in today.entries) {
              older[e.key] = math.max(older[e.key] ?? 0, e.value);
            }
            today.clear();
            day = s.dayKey;
          }
          for (final e in s.exercises) {
            final kind = kinds[e.id];
            if (kind == null) continue;
            for (final x in e.workingSets) {
              final score = kind == PrKind.weight ? liftScore(e.id, x) : kind.score(x);
              if (score <= 0) continue;
              final before = older[e.id];
              if (before != null && score > before) return true;
              today[e.id] = math.max(today[e.id] ?? 0, score);
            }
          }
        }
        return false;
      });

  int get _earlySessions => _remember('awardEarly', () {
        var n = 0;
        for (final s in sessions) {
          final hour = s.day.hour;
          if (hour >= 4 && hour < 7) n++;
        }
        return n;
      });

  bool get winterSeason => winterSeasonOf(seasonNow()) != null;

  bool get festiveSeason => festiveSeasonOf(seasonNow()) != null;

  bool _awardRests(AwardId id) => switch (id) {
        AwardId.protein7 || AwardId.protein30 => eatingCare,
        AwardId.sauna10 || AwardId.cold10 => foodRules.minor,
        AwardId.weigh1 || AwardId.weighWeeks12 => !showWeight,
        _ => false,
      };

  bool awardShown(AwardId id) =>
      hasAward(id) ||
      switch (id) {
        _ when _awardRests(id) => false,
        AwardId.winter => winterSeason,
        AwardId.birthday => profile.birthday != null,
        _ => true,
      };

  static const _notAimedFor = {AwardId.comeback, AwardId.newYear, AwardId.birthday, AwardId.nightOwl, AwardId.winter};

  List<AwardId> closestAwards([int count = 3]) {
    final open = [
      for (final id in AwardId.values)
        if (!hasAward(id) && !_notAimedFor.contains(id) && !_awardRests(id))
          (id: id, part: awardProgress(id), left: awardGoal(id) - awardValue(id)),
    ]..sort((a, b) {
        final part = b.part.compareTo(a.part);
        if (part != 0) return part;
        final left = a.left.compareTo(b.left);
        return left != 0 ? left : a.id.index.compareTo(b.id.index);
      });
    return [for (final e in open.take(count)) e.id];
  }

  int get _winterBest => _remember('awardWinter', () {
        final per = <int, int>{};
        for (final s in sessions) {
          final season = winterSeasonOf(s.day);
          if (season != null) per[season] = (per[season] ?? 0) + 1;
        }
        return per.values.fold(0, math.max);
      });

  int get _distinctExercises => _remember('awardExercises', () => {
        for (final s in sessions)
          for (final e in s.exercises)
            if (e.workingSets.isNotEmpty) e.id,
      }.length);

  int get _fullRoutines => routines.where((r) => r.exerciseIds.isNotEmpty).length;

  Object? _seenLogs;

  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_loading) return;
    final logs = (
      foodLog.length,
      waterLog.length,
      sleepLog.length + napLog.length,
      moods.length,
      recovery.length,
      bodyweight.length,
      measures.length,
      shots.length,
      places.length,
      splitWeek.length,
      _fullRoutines,
    );
    if (logs == _seenLogs) return;
    final first = _seenLogs == null;
    _seenLogs = logs;
    if (!first) refreshAwards();
  }

  double awardProgress(AwardId id) =>
      (awardValue(id) / awardGoal(id)).clamp(0.0, 1.0);

  bool hasAward(AwardId id) => awards.containsKey(id.name);

  DateTime? awardWonAt(AwardId id) => awards[id.name];

  int get awardCount => awards.length;

  bool isProfileMedal(AwardId id) => profile.medals.contains(id.name);

  void toggleProfileMedal(AwardId id) {
    if (!hasAward(id)) return;
    isProfileMedal(id) ? profile.medals.remove(id.name) : profile.medals.add(id.name);
    _persist();
    notifyListeners();
  }

  List<AwardId> get profileMedals {
    final chosen = [for (final id in AwardId.values) if (hasAward(id) && isProfileMedal(id)) id];
    if (chosen.isNotEmpty) return chosen;
    return [...AwardId.values.where(hasAward), ...AwardId.values.where((a) => !hasAward(a) && awardShown(a))];
  }

  List<AwardId> get unseenAwards =>
      AwardId.values.where((a) => awards.containsKey(a.name) && !awardsSeen.contains(a.name)).toList();

  @override
  void refreshAwards({bool silent = false}) {
    var won = false;
    for (final id in AwardId.values) {
      if (hasAward(id) || _awardRests(id) || awardValue(id) < awardGoal(id)) continue;
      awards[id.name] = DateTime.now();
      if (!gamification) {
        awardsSeen.add(id.name);
      } else if (!silent && !_didSomething) {
        awardsSeen.add(id.name);
      } else if (!silent) {
        pendingAwards.add(id);
      }
      won = true;
    }
    if (!won) return;
    _persist();
    notifyListeners();
  }

  void goAwards() => pushRoute('awards');

  void backFromAwards() => popRoute(fallback: 'settings');

  AwardId? get nextCelebration => !gamification || pendingAwards.isEmpty ? null : pendingAwards.first;

  void toggleGamification() {
    gamification = !gamification;
    if (!gamification) {
      awardsSeen.addAll(awards.keys);
      pendingAwards.clear();
    }
    _persist();
    notifyListeners();
  }

  DateTime? partyDay;

  bool wonToday(AwardId id) {
    final at = awards[id.name];
    return at == null || dayOf(at) == todayDate();
  }

  bool get partyDue => partyDay != todayDate() && pendingAwards.any((id) => id != AwardId.firstStep && wonToday(id));

  bool get _didSomething =>
      sessions.isNotEmpty ||
      foodLog.isNotEmpty ||
      waterLog.isNotEmpty ||
      sleepLog.isNotEmpty ||
      napLog.isNotEmpty ||
      moods.isNotEmpty ||
      recovery.isNotEmpty ||
      measures.isNotEmpty ||
      shots.isNotEmpty ||
      bodyweight.length > 1;

  void markParty() {
    partyDay = todayDate();
    _persist();
  }

  void celebrationShown() {
    if (pendingAwards.isEmpty) return;
    awardsSeen.add(pendingAwards.removeAt(0).name);
    _persist();
    notifyListeners();
  }

  void celebrationsShown(Iterable<AwardId> ids) {
    for (final id in ids) {
      pendingAwards.remove(id);
      awardsSeen.add(id.name);
    }
    _persist();
    notifyListeners();
  }

  void markAwardsSeen() {
    if (unseenAwards.isEmpty) return;
    awardsSeen.addAll(awards.keys);
    _persist();
    notifyListeners();
  }
}
