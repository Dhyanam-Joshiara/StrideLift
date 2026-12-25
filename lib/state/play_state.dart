part of 'fit_state.dart';

const _walkIds = {'walking', 'outdoor-walk', 'hiking', 'outdoor-hike'};
const _bendySports = {'yoga', 'pilates', 'surya-namaskar'};

mixin PlayState on ChallengeState, CareState, SorenessAskState, NextSetState, PartHintState, CycleState, ReadyState {
  static const hidesUntilQuiet = 3;
  static const missionHistoryDays = 28;

  final Map<DateTime, MissionWeek> missionWeeks = {};
  final Map<DateTime, WeekShow> showWeekLog = {};
  final List<DateTime> mobilityDays = [];
  bool levelsOn = true;
  bool missionsOnHome = true;
  DateTime? _missionsHidden;
  int _missionHides = 0;
  int? _levelTold;
  int? _levelGift;
  int? _levelWas;

  int? get oldLevel => _levelWas;
  DateTime? _showSince;
  Object? _playSig;

  static String _dateId(DateTime d) => d.toIso8601String().substring(0, 10);

  Map<String, dynamic>? playJson() {
    final out = {
      if (missionWeeks.isNotEmpty) 'weeks': {for (final e in missionWeeks.entries) _dateId(e.key): e.value.toJson()},
      if (showWeekLog.isNotEmpty) 'show': {for (final e in showWeekLog.entries) _dateId(e.key): e.value.toJson()},
      if (mobilityDays.isNotEmpty) 'bend': [for (final d in mobilityDays) _dateId(d)],
      if (!levelsOn) 'levels': false,
      if (!missionsOnHome) 'home': false,
      if (_missionsHidden case final d?) 'hide': _dateId(d),
      if (_missionHides > 0) 'hides': _missionHides,
      'told': ?_levelTold,
      if ((_levelGift ?? 0) > 0) 'gift': _levelGift,
      'was': ?_levelWas,
      if (_showSince case final d?) 'since': _dateId(d),
    };
    return out.isEmpty ? null : out;
  }

  void loadPlay(Object? raw) {
    final j = raw is Map ? raw : const {};
    missionWeeks.clear();
    showWeekLog.clear();
    if (j['weeks'] case final Map weeks) {
      for (final e in weeks.entries) {
        if (MissionWeek.fromJson(e.key, e.value) case final w?) missionWeeks[w.start] = w;
      }
    }
    if (j['show'] case final Map show) {
      for (final e in show.entries) {
        final day = DateTime.tryParse('${e.key}');
        final week = WeekShow.fromJson(e.value);
        if (day != null && week != null) showWeekLog[showWeekOf(day)] = week;
      }
    }
    mobilityDays
      ..clear()
      ..addAll([if (j['bend'] case final List l) for (final d in l) ?DateTime.tryParse('$d')]);
    levelsOn = j['levels'] != false;
    missionsOnHome = j['home'] != false;
    _missionsHidden = DateTime.tryParse('${j['hide']}');
    _missionHides = j['hides'] is num ? (j['hides'] as num).toInt().clamp(0, hidesUntilQuiet) : 0;
    _levelTold = j['told'] is num ? (j['told'] as num).toInt().clamp(1, kLevels) : null;
    _levelGift = j['gift'] is num ? (j['gift'] as num).toInt().clamp(0, pointsForLevel(kLevels)) : (_levelTold == null ? null : 0);
    _levelWas = j['was'] is num ? (j['was'] as num).toInt() : null;
    _showSince = DateTime.tryParse('${j['since']}');
    _playSig = null;
  }

  void clearLevels() {
    showWeekLog.clear();
    _levelTold = null;
    _levelGift = 0;
    _levelWas = null;
    _warmedAt = null;
    _showSince = null;
    _playSig = null;
  }

  @override
  void notifyListeners() {
    refreshPlay();
    super.notifyListeners();
  }

  void refreshPlay() {
    if (_loading || !onboarded || isSessionActive) return;
    final today = todayDate();
    if (_playSig == (_dataRev, today)) return;
    final a = _refreshMissions(today);
    final b = _refreshShow(today);
    if (a || b) _persist();
    _playSig = (_dataRev, today);
  }

  MissionWeek? get missionWeek {
    if (!gamification || !onboarded) return null;
    refreshPlay();
    return _weekNow(todayDate());
  }

  MissionWeek? _weekNow(DateTime today) => missionWeeks.values.where((w) => w.holds(today)).firstOrNull;

  bool get _hasAnyLog =>
      sessions.isNotEmpty || foodLog.isNotEmpty || waterLog.isNotEmpty || sleepLog.isNotEmpty || moods.isNotEmpty || checkins.isNotEmpty;

  bool _refreshMissions(DateTime today) {
    if (!gamification) return false;
    var changed = false;
    for (final w in [...missionWeeks.values]) {
      if (w.end.isBefore(shiftDays(today, -7)) || w.allDone) continue;
      final items = [for (final m in w.items) m.done == null && missionValue(w, m) >= m.target ? m.tick(_tickDay(w, today)) : m];
      if (items.indexed.any((e) => !identical(e.$2, w.items[e.$1]))) {
        missionWeeks[w.start] = w.withItems(items);
        changed = true;
      }
    }
    final now = _weekNow(today);
    if (now == null) return _newWeek(today) || changed;
    if (now.items.any((m) => m.done == null && m.kind.moves) && _careOff) {
      final facts = missionFacts(week: now.start);
      missionWeeks[now.start] = now.withItems(easeMissions(facts, now, before: _earlier(now.start)), eased: true);
      changed = true;
    }
    return changed;
  }

  DateTime _tickDay(MissionWeek w, DateTime today) => w.holds(today) ? today : shiftDays(w.end, -1);

  List<MissionWeek> _earlier(DateTime start) => [for (final w in missionWeeks.values) if (w.start.isBefore(start)) w];

  bool _newWeek(DateTime today) {
    if (!_hasAnyLog) return false;
    var start = weekStartOf(today);
    final end = shiftDays(start, 7);
    for (final w in missionWeeks.values) {
      if (w.end.isAfter(start) && !w.end.isAfter(today)) start = w.end;
    }
    final items = pickMissions(missionFacts(week: start), week: start, before: _earlier(start));
    if (items.isEmpty) return false;
    if (_missionsHidden == null || _missionsHidden!.isBefore(shiftDays(start, -7))) _missionHides = 0;
    missionWeeks[start] = MissionWeek(start, end, items);
    final keep = [...missionWeeks.keys]..sort();
    for (final old in keep.take(math.max(0, keep.length - kMissionWeeksKept))) {
      missionWeeks.remove(old);
    }
    return true;
  }

  bool _onlyLight(LoggedSession s) =>
      s.exercises.isNotEmpty && s.exercises.every((e) => _walkIds.contains(e.id) || _bends(e.id));

  bool _bends(String id) => _bendySports.contains(id) || kStretchIds.contains(id) || exerciseById(id)?.kind == 'stretch';

  List<DateTime> _daysIn(DateTime from, DateTime to) => [for (var d = from; d.isBefore(to); d = shiftDays(d, 1)) d];

  bool _trainedOn(DateTime day) => isCheckedIn(day) || _sessionsOnDay(day).any((s) => !_onlyLight(s));

  int get daysTrainedLately => _daysIn(shiftDays(todayDate(), -missionHistoryDays), shiftDays(todayDate(), 1)).where(_trainedOn).length;

  bool _walkedOn(DateTime day) =>
      !_trainedOn(day) &&
      _sessionsOnDay(day)
              .expand((s) => s.exercises)
              .where((e) => _walkIds.contains(e.id))
              .fold(0, (sum, e) => sum + e.sets.fold(0, (a, x) => a + (x.sec ?? 0))) >=
          10 * 60;

  bool _bentOn(DateTime day) => mobilityDays.contains(day) || _sessionsOnDay(day).any((s) => s.exercises.any((e) => _bends(e.id)));

  bool _ranOn(DateTime day) => _sessionsOnDay(day).any(isRunSession);

  bool _sleptOn(DateTime day) => (sleepHoursOn(day) ?? 0) >= 7;

  Set<String> _mealsOn(DateTime day) => {for (final e in entriesOn(day)) e.meal.id};

  bool _proteinOn(DateTime day) => _proteinShareOn(day) >= 0.9;

  double _proteinShareOn(DateTime day) {
    final goal = goalsFor(day).protein;
    return goal > 0 && entriesOn(day).isNotEmpty ? totalOn(day).protein / goal : 0;
  }

  bool _drankOn(DateTime day) {
    final goal = goalsFor(day).waterMl;
    return goal > 0 && waterOn(day) >= goal;
  }

  static final _threeMeals = {Meal.breakfast.id, Meal.lunch.id, Meal.dinner.id};

  bool _bestedLast(DateTime from, DateTime to) {
    if (!_daysIn(from, to).any((d) => _sessionsOnDay(d).isNotEmpty)) return false;
    LoggedExercise? earlier(int at, String id) {
      for (var i = at - 1; i >= 0; i--) {
        final e = sessions[i].exercises.where((e) => e.id == id && e.workingSets.isNotEmpty).lastOrNull;
        if (e != null) return e;
      }
      return null;
    }

    for (var i = sessions.length - 1; i >= 0; i--) {
      final s = sessions[i];
      if (!s.dayKey.isBefore(to)) continue;
      if (s.dayKey.isBefore(from)) break;
      for (final e in s.exercises) {
        if (isCardio(e.id) || !countsForMuscles(e.id) || e.workingSets.isEmpty) continue;
        final before = earlier(i, e.id);
        if (before == null) continue;
        for (final x in e.workingSets) {
          if (x.reps <= 0) continue;
          final same = [for (final y in before.workingSets) if (y.reps > 0 && y.weight >= x.weight - 0.01) y.reps];
          if (same.isNotEmpty && x.reps > same.reduce(math.max) && !isAssisted(e.id)) return true;
        }
        double top(LoggedExercise l) => l.workingSets.fold(0.0, (a, x) => math.max(a, liftScore(e.id, x)));
        if (top(before) > 0 && top(e) > top(before) + 0.01) return true;
      }
    }
    return false;
  }

  int _newIn(DateTime from, List<DateTime> days) {
    final now = {for (final d in days) for (final e in _liftedIn(_sessionsOnDay(d))) e.id};
    if (now.isEmpty) return 0;
    for (final s in sessions) {
      if (!s.dayKey.isBefore(from)) continue;
      for (final e in s.exercises) {
        now.remove(e.id);
      }
    }
    return now.length;
  }

  int missionValue(MissionWeek w, Mission m) => _missionValue(w.start, w.end, m.kind, m.part);

  int _missionValue(DateTime from, DateTime end, MissionKind kind, MusclePart? part) {
    final today = todayDate();
    final to = end.isAfter(shiftDays(today, 1)) ? shiftDays(today, 1) : end;
    final days = _daysIn(from, to);
    int count(bool Function(DateTime) on) => days.where(on).length;
    return switch (kind) {
      MissionKind.part => (partSets([
              for (final d in days)
                for (final s in _sessionsOnDay(d)) ..._workOf(s),
            ])[part] ??
            0)
          .floor(),
      MissionKind.run => count(_ranOn),
      MissionKind.rep => _bestedLast(from, to) ? 1 : 0,
      MissionKind.fresh => _newIn(from, days),
      MissionKind.back => count(_trainedOn),
      MissionKind.walk => count(_walkedOn),
      MissionKind.mobility => count(_bentOn),
      MissionKind.rest => days.where((d) => d.isBefore(today) && !_trainedOn(d)).length,
      MissionKind.sleep => count(_sleptOn),
      MissionKind.sleepLog => count((d) => sleepHoursOn(d) != null),
      MissionKind.mood => count((d) => moodOn(d) != null),
      MissionKind.sore => {
          for (final a in soreAnswers)
            if (days.contains(dayOf(a.at))) dayOf(a.at),
        }.length,
      MissionKind.note => notes.where((n) => n.text.trim().isNotEmpty && days.contains(dayOf(n.createdAt))).length,
      MissionKind.breakfast => count((d) => _mealsOn(d).contains(Meal.breakfast.id)),
      MissionKind.meals => count((d) => _mealsOn(d).containsAll(_threeMeals)),
      MissionKind.protein => count(_proteinOn),
      MissionKind.water => count(_drankOn),
    };
  }

  bool _painSince(DateTime from) =>
      notes.any((n) => !dayOf(n.date).isBefore(from) && (n.kind == NoteKind.pain || (n.kind == NoteKind.note && mentionsPain(n.text)))) ||
      sessions.reversed
          .takeWhile((s) => !s.dayKey.isBefore(from))
          .any((s) => s.exercises.any((e) => e.sets.any((x) => mentionsPain(x.note))));

  bool get _careOff {
    final today = todayDate();
    final lately = [for (var i = 0; i < 3; i++) shiftDays(today, -i)];
    if (lately.any((d) => excusedCare.contains(dayOffOn(d)) || (moodOn(d)?.feltSick ?? false))) return true;
    if (_painSince(shiftDays(today, -7)) || (planSafety?.has(HealthFact.pregnant) ?? false)) return true;
    return cycleOn && cycle.lifeOn(cycleToday) == CycleLife.pregnant;
  }

  MissionCare get missionCare {
    if (_careOff) return MissionCare.off;
    if (ready?.level == ReadyLevel.rest || trainingForm?.zone == FormZone.tooHard) return MissionCare.tired;
    return eatingCare || (planSafety?.has(HealthFact.heart) ?? false) ? MissionCare.steady : MissionCare.none;
  }

  static const excusedCare = {'sick', 'injury'};

  bool get _anyPlan => rotating ? rotationIds.isNotEmpty : weeklyPlan.isNotEmpty || splitId.isNotEmpty || runProgram != null;

  List<MissingPart> _missingParts(List<DateTime> open) {
    final today = todayDate();
    final recent = partSetsOver(14);
    final last = <MusclePart, DateTime>{};
    for (final s in sessions) {
      for (final w in _workOf(s)) {
        for (final p in mainParts(w.shares)) {
          last[p] = s.dayKey;
        }
      }
    }
    final planned = {for (final d in open) ...workPlannedOn(d).muscles};
    bool sore(String muscle) {
      final said = soreAnswers.where((a) => a.muscle == muscle).lastOrNull;
      return said != null && daysBetween(dayOf(said.at), today) <= 3 && said.value.index >= Soreness.sore.index;
    }

    final groups = {for (final p in last.keys) if (daysBetween(last[p]!, today) <= 28) p.group};
    final out = <MissingPart>[
      for (final p in MusclePart.values)
        if (p.needed && (recent[p] ?? 0) < kPartWeek && (planned.isEmpty || planned.contains(p.muscle)) && !sore(p.muscle))
          (part: p, days: last[p] == null ? null : daysBetween(last[p]!, today)),
    ]..sort((a, b) {
        final known = (groups.contains(b.part.group) ? 1 : 0) - (groups.contains(a.part.group) ? 1 : 0);
        if (known != 0) return known;
        final by = (b.days ?? 999).compareTo(a.days ?? 999);
        return by != 0 ? by : a.part.index.compareTo(b.part.index);
      });
    return out.where((p) => partChoices(p.part, n: 1).isNotEmpty).take(4).toList();
  }

  int? daysSincePart(MusclePart part) {
    DateTime? last;
    for (final s in sessions) {
      if (_workOf(s).any((w) => mainParts(w.shares).contains(part))) last = s.dayKey;
    }
    return last == null ? null : daysBetween(last, todayDate());
  }

  double missionRunCap(DateTime week) {
    final usual = kmBetween(shiftDays(week, -28), week) / 4;
    return math.max(usual * 1.1, usual + 2);
  }

  Set<MissionKind> get _missionsElsewhere {
    final goals = {for (final g in currentPlan?.goals ?? const <MonthGoal>[]) g.kind};
    final own = {for (final c in runningChallenges) if (!ownReached(c)) c.metric};
    return {
      if (goals.contains(GoalKind.newExercises)) MissionKind.fresh,
      if (goals.contains(GoalKind.records)) MissionKind.rep,
      if (own.contains(OwnMetric.km)) MissionKind.run,
      if (own.contains(OwnMetric.workouts)) MissionKind.back,
      if (own.contains(OwnMetric.sleep)) ...[MissionKind.sleep, MissionKind.sleepLog],
      if (own.contains(OwnMetric.food)) ...[MissionKind.breakfast, MissionKind.meals],
      if (own.contains(OwnMetric.mood)) MissionKind.mood,
      if (own.contains(OwnMetric.water)) MissionKind.water,
      if (own.contains(OwnMetric.steps)) MissionKind.walk,
    };
  }

  MissionFacts missionFacts({required DateTime week}) {
    final today = todayDate();
    final end = shiftDays(weekStartOf(week), 7);
    final left = _daysIn(today, end);
    final from = shiftDays(today, -missionHistoryDays);
    final past = _daysIn(from, today);
    int count(bool Function(DateTime) on) => past.where(on).length;
    final firsts = [
      if (sessions.isNotEmpty) sessions.first.dayKey,
      if (foodLog.isNotEmpty) foodLog.map((e) => dayOf(e.at)).reduce((a, b) => a.isBefore(b) ? a : b),
      if (sleepLog.isNotEmpty) sleepLog.first.day,
      if (moods.isNotEmpty) moods.first.day,
    ];
    final first = firsts.isEmpty ? today : firsts.reduce((a, b) => a.isBefore(b) ? a : b);
    final weeks = ((daysBetween(first, today) + 6) ~/ 7).clamp(1, 4);
    final trained = [for (final d in {..._byDay.keys, ..._checkinDays}) if (!d.isAfter(today) && _trainedOn(d)) d]..sort();
    final double active = count(_trainedOn) / weeks;
    final doneToday = _trainedOn(today);
    final open = [for (final d in left) if (!(d == today && doneToday) && dayOffOn(d) == null) d];
    final planDays = _anyPlan ? open.where(trainsOn).toList() : const <DateTime>[];
    final usual = active > 0 ? active.round().clamp(1, 7) : (trained.isEmpty ? 0 : 1);
    final care = missionCare;
    final trainLeft = care == MissionCare.off
        ? 0
        : _anyPlan && planDays.isNotEmpty
        ? planDays.length
        : trained.isEmpty || open.isEmpty
            ? 0
            : (usual - daysDoneThisWeek).clamp(1, math.max(1, open.length - 1)).toInt();
    final gap = trained.isEmpty ? null : daysBetween(trained.last, today);
    var easing = false;
    for (var i = 1; i < trained.length; i++) {
      if (daysBetween(trained[i - 1], trained[i]) >= 14 && daysBetween(trained[i], today) <= 21) easing = true;
    }
    final sickDays = [for (var i = 0; i < 28; i++) shiftDays(today, -i)].where((d) => excusedCare.contains(dayOffOn(d))).length;
    if (sickDays >= 3) easing = true;
    final lastFrom = shiftDays(week, -7);
    final lastKm = kmBetween(lastFrom, week);
    final runWeeks = _daysIn(lastFrom, week);
    final plan = runProgram;
    final eating = eatingCare;
    final kidney = planSafety?.has(HealthFact.kidney) ?? false;
    final heart = planSafety?.has(HealthFact.heart) ?? false;
    final pregnant = planSafety?.has(HealthFact.pregnant) ?? false;
    final fed = [for (final d in past) if (entriesOn(d).length >= 2) d];
    final shares = [for (final d in fed) _proteinShareOn(d)];
    final fasts = ramadanOn || fastStart != null || this.fasts.any((f) => !dayOf(f.start).isBefore(shiftDays(today, -14)));
    final mealIds = {for (final m in mealSlots) m.meal.id};
    final recentIds = <String, int>{};
    for (final d in past) {
      for (final id in {for (final e in _liftedIn(_sessionsOnDay(d))) e.id}) {
        recentIds[id] = (recentIds[id] ?? 0) + 1;
      }
    }
    final liftDays = count((d) => _liftedIn(_sessionsOnDay(d)).any((e) => countsForMuscles(e.id)));
    return MissionFacts(
      daysLeft: left.length,
      trainLeft: trainLeft,
      weeksKnown: weeks,
      care: care,
      easing: easing,
      lifts: liftDays > 0,
      liftSessions: liftCount,
      activePerWeek: active,
      gapDays: gap,
      parts: liftDays > 0 ? _missingParts(planDays) : const [],
      runsLast: runWeeks.where(_ranOn).length,
      runRoomKm: ranFarLately ? 0 : missionRunCap(week) - lastKm,
      runsPlanned: plan == null || !_anyPlan
          ? null
          : {
              for (final d in _daysIn(week, end))
                if (_ranOn(d) || (!d.isBefore(today) && runPlannedOn(d) != null)) d,
            }.length,
      newExercise: liftDays > 0,
      repeats: recentIds.values.any((n) => n >= 2),
      walks: count(_walkedOn),
      mobility: count(_bentOn),
      nights: count((d) => sleepHoursOn(d) != null),
      goodNights: count(_sleptOn),
      moods: count((d) => moodOn(d) != null),
      notes: notes.where((n) => !dayOf(n.createdAt).isBefore(from)).length,
      asksSore: soreAsk && _soreQuiet == null && liftDays >= 2,
      foodDays: nutritionBeta && !eating ? count((d) => entriesOn(d).isNotEmpty) : 0,
      breakfastOk: !fasts && mealIds.containsAll(_threeMeals),
      breakfasts: count((d) => _mealsOn(d).contains(Meal.breakfast.id)),
      fullDays: count((d) => _mealsOn(d).containsAll(_threeMeals)),
      proteinOk: nutritionGoalsSet && showFoodGoals && trackerOn(Tracker.protein) && !kidney && !pregnant && fed.length >= 3,
      proteinDays: count(_proteinOn),
      proteinShare: shares.isEmpty ? 0 : shares.reduce((a, b) => a + b) / shares.length,
      waterOk: nutritionBeta && trackerOn(Tracker.water) && !ramadanOn && !kidney && !heart && !eating,
      waterDays: count((d) => sipsOn(d) > 0),
      waterGoalDays: count(_drankOn),
      blocked: _missionsElsewhere,
      soFar: {
        for (final k in MissionKind.values)
          if (k != MissionKind.part) k: _missionValue(week, end, k, null),
      },
    );
  }

  bool canSwapMission(int slot) {
    final w = missionWeek;
    return w != null && slot < w.items.length && w.items[slot].done == null && !w.items[slot].swapped && _missionSwap(w, slot) != null;
  }

  Mission? _missionSwap(MissionWeek w, int slot) =>
      swapMission(missionFacts(week: w.start), w, slot, before: _earlier(w.start));

  Mission? swapMissionAt(int slot) {
    final w = missionWeek;
    if (w == null || !canSwapMission(slot)) return null;
    final next = _missionSwap(w, slot)!.inPlaceOf(w.items[slot], byHand: true);
    missionWeeks[w.start] = w.withItems([...w.items]..[slot] = next);
    _persist();
    notifyListeners();
    return missionWeeks[w.start]!.items[slot];
  }

  bool missionWaits(Mission m) =>
      m.done == null && !missionAllowed(m.kind, MissionFacts(care: missionCare), target: m.target, tier: m.tier);

  bool get missionsHidden => !missionsOnHome || (_missionsHidden != null && _missionsHidden == missionWeek?.start);

  bool get missionCardDue {
    final w = missionWeek;
    if (w == null || missionsHidden) return false;
    final today = todayDate();
    return !w.allDone || w.items.any((m) => m.done == today);
  }

  void hideMissions() {
    final w = missionWeek;
    if (w == null) return;
    _missionsHidden = w.start;
    if (++_missionHides >= hidesUntilQuiet) missionsOnHome = false;
    _persist();
    notifyListeners();
  }

  void showMissions() {
    missionsOnHome = true;
    _missionsHidden = null;
    _missionHides = 0;
    _persist();
    notifyListeners();
  }

  DateTime? _warmedAt;

  bool get warmedUp {
    final at = _warmedAt;
    return at != null && DateTime.now().difference(at).inHours < 3;
  }

  void markWarm() {
    _warmedAt = DateTime.now();
    markMobility();
    notifyListeners();
  }

  void markMobility([DateTime? at]) {
    final day = dayOf(at ?? DateTime.now());
    if (mobilityDays.contains(day)) return;
    mobilityDays.add(day);
    mobilityDays.sort();
    while (mobilityDays.length > 60) {
      mobilityDays.removeAt(0);
    }
    _persist();
    notifyListeners();
  }

  void keepPartForNext(String id, MusclePart part) {
    nextParts
      ..removeWhere((n) => n.id == id)
      ..add((id: id, part: part, at: todayDate()));
    _persist();
    notifyListeners();
  }

  bool _refreshShow(DateTime today) {
    var changed = false;
    if (_showSince == null) {
      _showSince = today;
      changed = true;
    }
    final since = _showSince!;
    final active = {for (final d in {..._byDay.keys, ..._checkinDays}) if (!d.isAfter(today)) d};
    final perWeek = <DateTime, int>{};
    for (final d in active) {
      final w = showWeekOf(d);
      perWeek[w] = (perWeek[w] ?? 0) + 1;
    }
    final found = <DateTime, WeekShow>{};
    final target = math.min(weeklyTarget, 7);
    for (final MapEntry(key: w, value: n) in perWeek.entries) {
      final fresh = !showWeekLog.containsKey(w);
      final old = fresh && (w.isBefore(showWeekOf(since)) || w.isBefore(showWeekOf(shiftDays(today, -14))));
      found[w] = WeekShow(
        active: n,
        rest: old && n >= 2 ? math.min(kRestPerWeek, 7 - n) : 0,
        goal: old && hasWeeklyGoal && n >= target ? 1 : 0,
      );
    }
    final weeks = [weekStartDate, shiftDays(weekStartDate, -7)];
    final live = showWeeks(
      active: active.where((d) => !d.isBefore(shiftDays(since, -kRestAfterDays)) && !d.isBefore(shiftDays(today, -21))).toSet(),
      today: today,
      plannedRest: {
        for (var i = 1; i <= 14; i++)
          if (shiftDays(today, -i) case final d when !d.isBefore(since) && _restPlannedOn(d)) d,
      },
      goalWeeks: {
        if (hasWeeklyGoal)
          for (final w in weeks)
            if (!shiftDays(w, 6).isBefore(since) && _daysIn(w, shiftDays(w, 7)).where(active.contains).length >= target) w,
      },
      missions: {for (final w in missionWeeks.values) if (w.doneCount > 0) weekStartOf(w.start): w.doneCount},
    );
    for (final MapEntry(key: w, value: v) in live.entries) {
      found[w] = (found[w] ?? WeekShow.none).atLeast(v);
    }
    for (final MapEntry(key: w, value: v) in found.entries) {
      final before = showWeekLog[w];
      final next = (before ?? WeekShow.none).atLeast(v);
      if (before != null && before.same(next)) continue;
      showWeekLog[w] = next;
      changed = true;
    }
    if (_levelGift == null) {
      _levelGift = welcomePoints(sessions.length, totalPoints(showWeekLog.values));
      final was = 1 + sessions.length ~/ 10;
      _levelWas = was > this.level.level ? was : null;
      changed = changed || _levelGift! > 0;
    }
    final level = this.level.level;
    final told = _levelTold;
    if (told == null || !levelsOn || !gamification || level - told >= 3) {
      if (told != level) {
        _levelTold = math.max(told ?? 1, level);
        changed = changed || _levelTold != told;
      }
    }
    return changed;
  }

  bool _restPlannedOn(DateTime day) =>
      dayOffOn(day) == 'rest' ||
      (dayOffOn(day) == null && ((dayPickOn(day)?.isRest ?? false) || (_anyPlan && !rotating && !trainsOn(day))));

  LevelView get level => LevelView(totalPoints(showWeekLog.values) + (_levelGift ?? 0));

  bool get showsLevel => gamification && levelsOn && onboarded;

  int? get newLevel {
    if (!showsLevel) return null;
    final now = level.level, told = _levelTold;
    return told != null && now > told ? now : null;
  }

  void levelTold() {
    _levelTold = level.level;
    _persist();
    notifyListeners();
  }

  void oldLevelSeen() {
    if (_levelWas == null) return;
    _levelWas = null;
    _persist();
    notifyListeners();
  }

  void setLevelsOn(bool on) {
    if (levelsOn == on) return;
    levelsOn = on;
    _levelTold = level.level;
    _persist();
    notifyListeners();
  }
}
