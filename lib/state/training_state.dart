part of 'fit_state.dart';

typedef PickPlan = ({int sets, int reps, int? sec, int rest});

enum RecordWord { heaviest, leastHelp, repsAtWeight, bestMax, biggestSet, weightForReps, mostReps, longest, farthest }

mixin TrainingState on FitCore, SettingsState, LibraryState, PlacesState, StatsState, MomentsState, RoutinesState, MusclePartsState {
  static const planChoices = [20, 40, 60];
  static const idleChoices = [0, 30, 45, 60, 90];
  static const starterRest = 90;
  static const setupSeconds = 90;
  static const planSlack = 180;
  static const mostPicks = 9;
  static const tiredBelow = 0.4;
  static const leftoverDays = 7;

  int planMinutes = 40;
  bool setHints = true;
  bool weightHints = true;
  bool barTold = false;
  int idleMinutes = 45;
  final Map<String, ({DateTime at, List<String> slots})> leftovers = {};

  static const trainedAnswers = ['never', 'bit', 'regular'];
  static const firstWorkouts = 3;
  static const firstMoves = [
    ['assisted-squat', 'narrow-stance-squat'],
    ['wall-push-up', 'incline-push-up', 'knee-push-up'],
    ['glute-bridge', 'clamshell'],
    ['prone-t-raise', 'superman'],
    ['bird-dog', 'dead-bug', 'plank-hold'],
  ];

  String? trained;
  bool preferSuggested = false;
  String pickMode = 'suggested';
  UsualWorkout? usual;

  final Map<String, int> usualSets = {};
  final Map<String, PickPlan> pickPlans = {};
  final Set<String> _keptTired = {};
  List<String> tiredMuscles = const [];
  bool allTired = false;
  final Map<int, Set<String>> _swapSeen = {};
  math.Random pickDice = math.Random();

  List<SessionSet> _openingSets(String id, {int? count});

  Map<String, dynamic> trainingJson() => {
        'min': planMinutes,
        'hints': setHints,
        if (!weightHints) 'weightHints': false,
        if (barTold) 'barTold': true,
        'idle': idleMinutes,
        if (trained != null) 'trained': trained,
        if (preferSuggested) 'suggestedFirst': true,
        if (leftovers.isNotEmpty)
          'left': {
            for (final e in leftovers.entries) e.key: {'at': e.value.at.toIso8601String(), 's': e.value.slots},
          },
      };

  void loadTraining(Object? raw) {
    final j = raw is Map ? raw : const {};
    planMinutes = planChoices.contains(j['min']) ? j['min'] as int : 40;
    setHints = j['hints'] != false;
    weightHints = j['weightHints'] != false;
    barTold = j['barTold'] == true;
    idleMinutes = idleChoices.contains(j['idle']) ? j['idle'] as int : 45;
    trained = trainedAnswers.contains(j['trained']) ? j['trained'] as String : null;
    preferSuggested = j['suggestedFirst'] == true;
    leftovers.clear();
    if (j['left'] case final Map left) {
      for (final MapEntry(:key, :value) in left.entries) {
        if (key is! String || value is! Map) continue;
        final at = DateTime.tryParse('${value['at']}');
        final slots = value['s'] is List ? (value['s'] as List).whereType<String>().toList() : const <String>[];
        if (at != null && slots.isNotEmpty) leftovers[key] = (at: at, slots: slots);
      }
    }
    _forgetPicks();
  }

  void _forgetPicks() {
    pickMode = 'suggested';
    usual = null;
    usualSets.clear();
    pickPlans.clear();
    _keptTired.clear();
    _swapSeen.clear();
    tiredMuscles = const [];
    allTired = false;
  }

  void toggleSetHints() {
    setHints = !setHints;
    _persist();
    notifyListeners();
  }

  void toggleWeightHints() {
    weightHints = !weightHints;
    _persist();
    notifyListeners();
  }

  void setIdleMinutes(int minutes) {
    if (!idleChoices.contains(minutes)) return;
    idleMinutes = minutes;
    persistNow();
    notifyListeners();
  }

  int get liftCount => _remember(
      'liftCount',
      () => sessions.where((s) => s.exercises.any((e) => !isCardio(e.id) && countsForMuscles(e.id))).length);

  bool get asksTrained => trained == null && liftCount < firstWorkouts;

  bool get firstWorkoutDue => trained == 'never' && liftCount < firstWorkouts;

  int get trainedLevel => switch (trained) {
        'never' => liftCount < firstWorkouts ? 0 : 1,
        'bit' => 1,
        'regular' => 2,
        _ => liftCount < firstWorkouts ? 0 : (liftCount < 20 ? 1 : 2),
      };

  bool neverDone(String id) => modeOf(id).isEmpty && !isRepsOnly(id) && !_known(id);

  double starterWeight(String id) {
    final e = exerciseById(id);
    if (e == null || isRepsOnly(id)) return 0;
    final move = movementOf(e);
    final bar = barKgOf(id);
    final shown = starterLoad(
      movement: move.id,
      compound: move.compound,
      equipment: e.equipment,
      male: !lacks('sex') && profile.sex != 'female',
      level: trainedLevel,
      step: weightStepFor(id),
      bar: bar,
      perKg: toShownFor(id, 1),
      helps: isAssisted(id),
    );
    if (e.equipment == 'Barbell' && !isAssisted(id)) return _round3(bar);
    final kg = _round3(fromShownFor(id, shown));
    return shown > 0 && stackFor(id) != null ? floorToStack(id, kg) : kg;
  }

  List<String> get firstMoveIds => [
        for (final choices in firstMoves)
          ?choices.map(exerciseById).whereType<Exercise>().where((e) => !isArchived(e.id) && fitsHere(e)).firstOrNull?.id,
      ];

  List<String> _firstPicks() {
    pickPlans.clear();
    final out = firstMoveIds;
    for (final id in out) {
      pickPlans[id] = isTimed(id) ? (sets: 2, reps: 0, sec: 20, rest: 60) : (sets: 2, reps: 8, sec: null, rest: 60);
    }
    return out;
  }

  int setSeconds(String id, SessionSet st) {
    final sec = st.sec ?? 0;
    if (sec > 0) return sec * (isEachSide(id) ? 2 : 1);
    return math.max(35, st.logged.allReps * 4);
  }

  int exerciseSeconds(String id, List<SessionSet> sets, int rest) {
    if (sets.isEmpty) return 0;
    final work = sets.fold(0, (sum, st) => sum + setSeconds(id, st));
    if (isCardio(id)) return work;
    return work + (sets.length - 1) * rest + setupSeconds;
  }

  int routineMinutes(Routine r) {
    var sec = 0;
    for (final slot in r.exerciseIds) {
      final id = slotExercise(slot);
      final sets = routineSets(r, slot);
      final planned = plannedSets(r, slot).where((p) => p.kind != SetKind.warmup).toList();
      final held = planned.fold(0, (m, p) => math.max(m, p.sec ?? 0));
      final reps = planned.fold(0, (m, p) => math.max(m, p.reps ?? 0));
      final work = held > 0
          ? held
          : isCardio(id)
              ? 1200
              : math.max(35, (reps > 0 ? reps : 10) * 4);
      sec += sets * work;
      if (isCardio(id) || chainsToNext(r, slot)) continue;
      sec += math.max(0, sets - 1) * (routineRest(r.id, slot) ?? restFor(id)) + setupSeconds;
    }
    return sec == 0 ? 0 : math.max(5, (sec / 300).round() * 5);
  }

  String routineSize(Routine r) {
    final minutes = routineMinutes(r);
    return [t.exerciseCount(r.exerciseIds.length), if (minutes > 0) t.pdfMinutes(minutes)].join(' · ');
  }

  bool _known(String id) => lastSetsFor(id).any((l) => l.counts);

  PickPlan _starterFor(Exercise e) {
    if (isTimed(e.id)) return (sets: 3, reps: 0, sec: 30, rest: 60);
    if (isRepsOnly(e.id) || e.equipment == 'Bodyweight') return (sets: 3, reps: 10, sec: null, rest: 75);
    if (movementOf(e).compound) return (sets: 3, reps: 8, sec: null, rest: 120);
    return (sets: 3, reps: 12, sec: null, rest: 75);
  }

  int _mostSets(Exercise e) {
    final loaded = !isTimed(e.id) && !isRepsOnly(e.id) && e.equipment != 'Bodyweight';
    return loaded && movementOf(e).compound ? 5 : 4;
  }

  int? pickRest(String id) {
    final plan = pickPlans[id];
    if (plan == null || hasCustomRest(id) || restSeconds != starterRest) return null;
    return plan.rest;
  }

  List<SessionSet> pickSets(String id) {
    if (usualSets[id] case final n?) return _openingSets(id, count: n);
    final plan = pickPlans[id];
    if (plan == null || _known(id) || progressRules.containsKey(id)) return _openingSets(id);
    final sets = _openingSets(id, count: plan.sets);
    for (final st in sets) {
      if (!st.counts) continue;
      if (plan.sec != null) {
        st.sec = plan.sec;
      } else if (st.sec == null) {
        st.reps = plan.reps;
        if (st.repsR != null) st.repsR = plan.reps;
      }
    }
    return sets;
  }

  int pickSeconds(String id) => exerciseSeconds(id, pickSets(id), pickRest(id) ?? restFor(id));

  int minutesFor(Iterable<String> ids) {
    final sec = ids.fold(0, (sum, id) => sum + pickSeconds(id));
    return sec == 0 ? 0 : math.max(1, (sec / 60).round());
  }

  bool _lately(String id) {
    final h = allHistory(id);
    return h.isNotEmpty && daysBetween(dayOf(h.first.date), todayDate()) <= 2;
  }

  int _pickRank(Exercise e) {
    if (favorites[e.id] == true) return 0;
    if (allHistory(e.id).isNotEmpty) return 1;
    final staple = kStaples.indexOf(e.id);
    if (staple >= 0) return 2 + staple;
    return e.difficulty == 'Advanced' || kindOf(e) != 'strength' ? 9001 : 9000;
  }

  List<Exercise> _ranked(Iterable<Exercise> pool, {Set<String>? shuffleAway}) {
    final rank = <Exercise, int>{};
    for (final e in pool) {
      var r = _pickRank(e);
      if (shuffleAway != null) {
        r = (r >= 9000 ? r * 10 : pickDice.nextInt(100)) + (shuffleAway.contains(e.id) ? 1000 : 0);
      }
      if (_lately(e.id)) r += 1000000;
      rank[e] = r;
    }
    final seat = {for (final (i, e) in pool.indexed) e: i};
    return rank.keys.toList()
      ..sort((a, b) {
        final by = rank[a]!.compareTo(rank[b]!);
        return by != 0 ? by : seat[a]!.compareTo(seat[b]!);
      });
  }

  List<String> _inTurns(List<String> muscles) {
    final families = <String, List<String>>{};
    for (final m in muscles) {
      (families[muscleFamily(m)] ??= []).add(m);
    }
    final core = families.remove('core') ?? const <String>[];
    final out = <String>[];
    for (var i = 0; out.length < muscles.length - core.length; i++) {
      for (final list in families.values) {
        if (i < list.length) out.add(list[i]);
      }
    }
    return [...out, ...core];
  }

  bool get newToTheBar => liftCount < firstWorkouts && trained != 'regular';

  Exercise? withoutBarbell(Exercise from, {Set<String> taken = const {}}) {
    if (from.equipment != 'Barbell') return null;
    final own = from.name.replaceFirst('Barbell', 'Dumbbell');
    final move = movementOf(from).id;
    int rank(Exercise e) {
      if (e.name == own) return 0;
      final gear = const ['Dumbbell', 'Machine', 'Cable', 'Kettlebell'].indexOf(e.equipment);
      final staple = kStaples.indexOf(e.id);
      if (gear < 0) return 90000;
      return staple >= 0 ? 100 + staple : 10000 + gear;
    }

    final fits = [
      for (final e in allExercises)
        if (e.equipment != 'Barbell' && e.primary == from.primary && movementOf(e).id == move)
          if (!taken.contains(e.id) && !isArchived(e.id) && fitsHere(e) && (e.difficulty != 'Advanced' || e.name == own)) e,
    ];
    if (fits.isEmpty) return null;
    return fits.reduce((a, b) => rank(b) < rank(a) ? b : a);
  }

  bool _heavyBar(Exercise e) => e.equipment == 'Barbell' && favorites[e.id] != true && allHistory(e.id).isEmpty;

  List<Exercise> _withoutBar(List<Exercise> pool) {
    if (!newToTheBar) return pool;
    final easier = {for (final e in pool) if (!_heavyBar(e)) e.primary};
    return [for (final e in pool) if (!_heavyBar(e) || !easier.contains(e.primary)) e];
  }

  List<Exercise> _suggestable(List<Exercise> pool) {
    bool lifts(Exercise e) => !isCardio(e.id) && const {'strength', 'calisthenics'}.contains(kindOf(e));
    final some = _withoutBar([for (final e in pool) if (!noSuggest.contains(e.id) && lifts(e)) e]);
    return some.isNotEmpty ? some : [for (final e in pool) if (!noSuggest.contains(e.id)) e];
  }

  UsualWorkout? usualWorkoutFor(List<String> muscles, {DateTime? day}) {
    final to = dayOf(day ?? todayDate());
    final from = shiftDays(to, -7 * kUsualWeeks);
    final days = <DateTime, UsualDay>{};
    for (final s in sessions) {
      if (s.dayKey.isBefore(from) || s.dayKey.isAfter(to)) continue;
      (days[s.dayKey] ??= []).addAll([
        for (final e in s.exercises)
          if (countsForMuscles(e.id) && !isCardio(e.id))
            (id: e.id, primary: exerciseById(e.id)?.primary ?? e.primary, sets: e.workingSets.length),
      ]);
    }
    return usualWorkout(
      [for (final d in days.keys.toList()..sort((a, b) => b.compareTo(a))) days[d]!],
      muscles: muscles.toSet(),
      usable: (id) => switch (exerciseById(id)) { final e? => fitsHere(e) && !isArchived(id), null => false },
    );
  }

  DateTime? _doneLast(String id) => allHistory(id).firstOrNull?.date;

  List<Exercise> doneFirst(Iterable<Exercise> list) {
    final done = [for (final e in list) if (_doneLast(e.id) != null) e]
      ..sort((a, b) => _doneLast(b.id)!.compareTo(_doneLast(a.id)!));
    return [...done, ...list.where((e) => _doneLast(e.id) == null)];
  }

  bool didBefore(String id) => _doneLast(id) != null;

  List<String> buildPicks(List<String> muscles, List<Exercise> pool, {DateTime? day, Set<String>? shuffleAway}) {
    usualSets.clear();
    pickPlans.clear();
    _swapSeen.clear();
    final tired = <String>[];
    if (day == null) {
      final recovery = muscleRecovery();
      tired.addAll(muscles.where((m) => (recovery[m] ?? 1) < tiredBelow && !_keptTired.contains(m)));
    }
    allTired = tired.isNotEmpty && tired.length == muscles.length;
    tiredMuscles = allTired ? const [] : tired;
    final turns = _inTurns(muscles.where((m) => !tiredMuscles.contains(m)).toList());
    final week = partSetsOver(kPartDays);
    final behind = {for (final p in shortParts(const {}, week)) p.muscle};
    final active = [...turns.where(behind.contains), ...turns.where((m) => !behind.contains(m))];

    final usable = _suggestable(pool);
    final queues = <String, List<Exercise>>{};
    for (final m in active) {
      final direct = usable.where((e) => e.primary == m);
      queues[m] = _ranked(direct.isNotEmpty ? direct : usable.where((e) => e.secondary.contains(m)),
          shuffleAway: shuffleAway);
      final reach = {for (final e in queues[m]!) ...mainParts(sharesOf(e))};
      final lacks = {for (final p in MusclePart.values) if (p.needed && p.muscle == m && !reach.contains(p)) p};
      if (lacks.isNotEmpty) {
        queues[m]!.addAll(_ranked(usable.where((e) => !queues[m]!.contains(e) && mainParts(sharesOf(e)).any(lacks.contains)),
            shuffleAway: shuffleAway));
      }
    }
    final target = planMinutes * 60;
    final picks = <Exercise>[];
    final moves = <String>{};
    final count = <String, int>{};
    final seat = <Exercise, int>{};
    var total = 0;
    final back = <Exercise>[
      if (day == null)
        for (final n in nextPartsFor(active))
          ...usable.where((e) => e.id == n.id && active.contains(e.primary)),
    ];
    for (final e in back.take(1)) {
      pickPlans[e.id] = _starterFor(e);
      total += pickSeconds(e.id);
      picks.add(e);
      moves.add(movementOf(e).id);
      count[e.primary] = 1;
    }
    bool full() => picks.length >= mostPicks || total >= target - planSlack;

    var added = true;
    while (added && !full()) {
      added = false;
      for (final m in active) {
        if (full()) break;
        final cap = active.length == 1 ? 4 : (kBigMuscles.contains(m) ? 3 : 2);
        if ((count[m] ?? 0) >= cap) continue;
        final short = shortParts(partSets([for (final e in picks) ?partWork(e.id, pickPlans[e.id]?.sets ?? 3)]), week);
        final next = pickForParts([
          for (final e in queues[m]!)
            if (!picks.contains(e) && !_repeatsPart(picks, e, muscles) && (!moves.contains(movementOf(e).id) || mainParts(sharesOf(e)).any(short.contains))) e,
        ], sharesOf, short: short, muscle: m);
        if (next == null) continue;
        pickPlans[next.id] = _starterFor(next);
        final sec = pickSeconds(next.id);
        if (picks.isNotEmpty && total + sec > target + planSlack) {
          pickPlans.remove(next.id);
          continue;
        }
        total += sec;
        picks.add(next);
        seat[next] = (count[m] ?? 0) * 100 + turns.indexOf(m);
        moves.add(movementOf(next).id);
        count[m] = (count[m] ?? 0) + 1;
        added = true;
      }
    }

    for (final m in active) {
      final mine = [for (final e in queues[m]!) if (seat[e] case final at? when at % 100 == turns.indexOf(m)) e];
      final seats = [for (final e in mine) seat[e]!]..sort();
      for (final (i, e) in mine.indexed) {
        seat[e] = seats[i];
      }
    }
    picks.sort((a, b) => (seat[a] ?? 9999).compareTo(seat[b] ?? 9999));
    final fresh = [for (final e in picks) if (!_known(e.id) && !progressRules.containsKey(e.id)) e];
    var grew = true;
    while (grew && total < target - planSlack) {
      grew = false;
      for (final e in fresh) {
        if (total >= target - planSlack) break;
        final plan = pickPlans[e.id]!;
        if (plan.sets >= _mostSets(e)) continue;
        final before = pickSeconds(e.id);
        pickPlans[e.id] = (sets: plan.sets + 1, reps: plan.reps, sec: plan.sec, rest: plan.rest);
        final more = pickSeconds(e.id) - before;
        if (more <= 0 || total + more > target + planSlack) {
          pickPlans[e.id] = plan;
          continue;
        }
        total += more;
        grew = true;
      }
    }
    return [for (final e in picks) e.id];
  }

  bool _repeatsPart(List<Exercise> picks, Exercise e, List<String> muscles) {
    final part = mainPart(sharesOf(e));
    if (part == null) return false;
    final work = [for (final x in [...picks, e]) ?partWork(x.id, pickPlans[x.id]?.sets ?? 3)];
    return partRepeats(work, otherDay: (p) => !muscles.contains(p.muscle)).any((r) => r.part == part);
  }

  Exercise? _swapFor(String id, List<String> seeds, Set<String> picked, List<Exercise> pool) {
    final from = exerciseById(id);
    final at = seeds.indexOf(id);
    if (from == null || at < 0) return null;
    final others = {
      for (final s in {...seeds, ...picked})
        if (s != id) if (exerciseById(s) case final e?) movementOf(e).id,
    };
    final list = _ranked(_suggestable(pool).where((e) =>
        e.primary == from.primary && e.id != id && !seeds.contains(e.id) && !picked.contains(e.id) && !others.contains(movementOf(e).id)));
    final seen = _swapSeen[at] ??= {};
    seen.add(id);
    final moves = {
      for (final s in seen)
        if (exerciseById(s) case final e?) movementOf(e).id,
    };
    final own = movementOf(from).id;
    Exercise? pick = list.where((e) => !moves.contains(movementOf(e).id)).firstOrNull;
    if (pick == null) {
      seen
        ..clear()
        ..add(id);
      pick = list.where((e) => movementOf(e).id != own).firstOrNull ?? list.firstOrNull;
    }
    if (pick == null) return null;
    seen.add(pick.id);
    final starter = _starterFor(pick);
    final sets = (pickPlans[id]?.sets ?? starter.sets).clamp(starter.sets, _mostSets(pick));
    pickPlans.remove(id);
    pickPlans[pick.id] = (sets: sets, reps: starter.reps, sec: starter.sec, rest: starter.rest);
    return pick;
  }

  RecordWord? recordWordFor(String id, LoggedSet st, Iterable<LoggedSet> earlier) {
    final before = _bestBefore(id);
    if (before == null || !st.counts) return null;
    st = st.main;
    var best = before;
    for (final x in earlier) {
      if (x.counts) best = _raise(id, x, best);
    }
    if (!_beats(id, st, best)) return null;
    if ((st.km ?? 0) > 0) return RecordWord.farthest;
    final all = [
      for (final x in [for (final h in machineHistory(id, machineNow(id))) ...h.ex.workingSets, ...earlier.where((x) => x.counts)]) ...x.pieces,
    ];
    if (isAssisted(id)) {
      final least = all.where((x) => x.reps > 0).fold(double.infinity, (m, x) => math.min(m, x.weight));
      return st.weight < least - 1e-9 ? RecordWord.leastHelp : RecordWord.bestMax;
    }
    if (st.weight <= 0) return st.reps > 0 ? RecordWord.mostReps : RecordWord.longest;
    if (st.weight > best.weight + 1e-9) return RecordWord.heaviest;
    final same = [for (final x in all) if ((x.weight - st.weight).abs() < 1e-6) x.reps];
    if (same.isNotEmpty && st.reps > same.reduce(math.max)) return RecordWord.repsAtWeight;
    if (_setScore(id, st) > best.score + 1e-9) return RecordWord.bestMax;
    if (st.weight * st.reps > best.volume + 1e-9) return RecordWord.biggestSet;
    return RecordWord.weightForReps;
  }

  int? repsToRecord(String id, LoggedSet st, Iterable<LoggedSet> earlier) {
    if (modeOf(id).isNotEmpty || isAssisted(id) || !st.counts || st.sided || st.reps <= 0 || st.weight <= 0) return null;
    final had = _bestBefore(id);
    if (had == null) return null;
    st = st.main;
    var best = had;
    for (final x in earlier) {
      if (x.counts) best = _raise(id, x, best);
    }
    if (st.weight > best.weight + 1e-9 || _beats(id, st, best)) return null;
    final known = [for (final h in machineHistory(id, machineNow(id))) ...h.ex.workingSets, ...earlier]
        .any((x) => x.counts && (x.weight - st.weight).abs() < 1e-6);
    if (!known) return null;
    for (var more = 1; more <= 2; more++) {
      if (_beats(id, LoggedSet(st.reps + more, st.weight, kind: st.kind), best)) return more;
    }
    return null;
  }

  int? compareSets(String id, LoggedSet now, LoggedSet then) {
    if (!now.counts || !then.counts) return null;
    int by(num a, num b) => (a - b).abs() < 1e-6 ? 0 : (a > b ? 1 : -1);
    final km = now.km ?? 0, was = then.km ?? 0;
    if (km > 0 && was > 0) return by(km, was) != 0 ? by(km, was) : -by(now.sec ?? 0, then.sec ?? 0);
    if (now.reps <= 0 && then.reps <= 0) {
      final load = by(now.weight, then.weight), time = by(now.sec ?? 0, then.sec ?? 0);
      if (load == time || load == 0) return time;
      return time == 0 ? load : time;
    }
    if (now.reps <= 0 || then.reps <= 0) return null;
    final assisted = isAssisted(id);
    final load = assisted ? by(then.weight, now.weight) : by(now.weight, then.weight);
    final reps = now.sided && then.sided ? by(now.left! + now.right!, then.left! + then.right!) : by(now.reps, then.reps);
    if (load == reps || reps == 0) return load;
    if (load == 0) return reps;
    double score(LoggedSet s) => assisted ? liftScore(id, s) : s.weight * (1 + s.reps / 30);
    final a = score(now), b = score(then);
    if (b > 0 && (a - b).abs() / b < 0.005) return 0;
    return by(a, b);
  }

  ({int level, double max, double body, double ratio, double? nextKg, double toNext})? strengthLevelOf(String id) {
    final lift = kStrengthLifts[id];
    if (lift == null || bodyweight.isEmpty || lacks('sex') || lacks('age') || modeOf(id).isNotEmpty || isRepsOnly(id) || isAssisted(id)) return null;
    final since = DateTime.now().subtract(const Duration(days: 90));
    ({double max, double body})? best;
    for (final h in exerciseHistory(id)) {
      if (h.date.isBefore(since)) break;
      BodyweightEntry? near;
      var gap = 31;
      for (final b in bodyweight) {
        final days = daysBetween(b.date, h.date).abs();
        if (b.kg > 0 && days < gap) {
          near = b;
          gap = days;
        }
      }
      if (near == null) continue;
      for (final st in h.ex.workingSets.expand((x) => x.pieces)) {
        if (st.reps <= 0 || st.reps > 12 || st.oneRm <= 0) continue;
        if (best == null || st.oneRm / near.kg > best.max / best.body) best = (max: st.oneRm, body: near.kg);
      }
    }
    if (best == null) return null;
    final cuts = strengthCuts(lift, profile.sex, profile.age);
    final ratio = best.max / best.body;
    final level = cuts.where((c) => ratio >= c).length;
    final lo = level == 0 ? 0.0 : cuts[level - 1];
    return (
      level: level,
      max: best.max,
      body: best.body,
      ratio: ratio,
      nextKg: level >= cuts.length ? null : cuts[level] * best.body,
      toNext: level >= cuts.length ? 1.0 : ((ratio - lo) / (cuts[level] - lo)).clamp(0.0, 1.0),
    );
  }

  List<String> leftoversOf(Routine r) {
    final left = leftovers[r.id];
    if (left == null) return const [];
    if (DateTime.now().difference(left.at) > const Duration(days: leftoverDays)) return const [];
    if (!sessions.any((s) => s.routineId == r.id && s.date == left.at)) return const [];
    if (sessions.any((s) => s.routineId == r.id && s.date.isAfter(left.at))) return const [];
    final slots = [for (final s in r.exerciseIds) if (left.slots.contains(s)) s];
    if (slots.isEmpty || slots.length == r.exerciseIds.length) return const [];
    if (listEquals(slots, r.exerciseIds.take(slots.length).toList())) return const [];
    return slots;
  }

  void _noteLeftovers(WorkoutSession s, DateTime at) {
    final r = routineById(s.routineId ?? '');
    if (r == null) return;
    final done = {
      for (final e in s.exercises)
        if (e.sets.any((st) => st.done)) e.routineSlot,
    };
    final slots = [
      for (final e in s.exercises)
        if (r.exerciseIds.contains(e.routineSlot) && !done.contains(e.routineSlot)) e.routineSlot,
    ];
    if (slots.isEmpty) {
      leftovers.remove(r.id);
    } else {
      leftovers[r.id] = (at: at, slots: slots);
    }
  }
}
