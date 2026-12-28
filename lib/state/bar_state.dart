part of 'fit_state.dart';

typedef BarLoad = ({double bar, double plates, double each, double loadable, List<({double weight, int count})> parts, bool oneEnd});

typedef OldBarLift = ({String id, String name, double bar, int sets, int low, double least, double most, DateTime? until, bool bare});

mixin BarState on FitCore, ToolsState, LibraryState {
  bool _platesOnly = false;

  BarKind barKindFor(String id) {
    final e = exerciseById(id);
    return e == null ? BarKind.none : barKindOf(id, equipment: e.equipment, name: e.name);
  }

  double _commonBar(bool lb) => placeBarKg ?? plateBar ?? (lb ? lbToKg(UsualBar.olympic.lb) : UsualBar.olympic.kg);

  double _usualKg(UsualBar bar, bool lb) => lb ? lbToKg(bar.lb) : bar.kg;

  double usualBarKg(String id) => switch (barKindFor(id)) {
        BarKind.straight => _commonBar(isLbFor(id)),
        BarKind.landmine => _commonBar(isLbFor(id)) * kLandmineShare,
        BarKind.curl => _usualKg(UsualBar.curl, isLbFor(id)),
        BarKind.trap => _usualKg(UsualBar.trap, isLbFor(id)),
        BarKind.smith || BarKind.none => 0,
      };

  double barKgOf(String id) => exerciseBar[id] ?? usualBarKg(id);

  bool hasOwnBar(String id) => exerciseBar.containsKey(id);

  bool showsBar(String id) =>
      (barKindFor(id) != BarKind.none || hasOwnBar(id)) && modeOf(id).isEmpty && !isRepsOnly(id) && !isAssisted(id);

  double countedBar(String id) => showsBar(id) ? barKgOf(id) : 0;

  bool liftsBar(String id) => barKindFor(id) != BarKind.none && countedBar(id) > 0;

  bool barSaid(String id) =>
      countedBar(id) > 0 && const {BarKind.straight, BarKind.curl, BarKind.trap}.contains(barKindFor(id));

  bool underBar(String id, double kg) => liftsBar(id) && kg < barKgOf(id) - kBarSlack;

  double overBar(String id, double from, double to) {
    if (!liftsBar(id)) return to;
    final bar = barKgOf(id);
    return from >= bar - 0.01 && to < bar ? bar : to;
  }

  bool get platesOnly => _platesOnly;

  bool typesPlates(String id) => _platesOnly && countedBar(id) > 0;

  bool showsPlates(String id, double kg) => typesPlates(id) && kg >= barKgOf(id) - 0.01;

  double typedKg(String id, double kg) => showsPlates(id, kg) ? _round3(math.max(0, kg - barKgOf(id))) : kg;

  double wholeKg(String id, double typed, {required bool plates}) => _round3(plates ? typed + barKgOf(id) : typed);

  bool _typedPlates(String id, List<SessionSet> sets) => liftsBar(id) && sets.any((s) => s.counts && underBar(id, s.weight));

  void _shiftSet(SessionSet st, double by) {
    st.weight = _round3(math.max(0, st.weight + by));
    st.parts.setAll(0, [for (final p in st.parts) (reps: p.reps, weight: _round3(math.max(0, p.weight + by)))]);
  }

  void _countBar(String id, List<SessionSet> sets) {
    final bar = barKgOf(id);
    for (final st in sets) {
      _shiftSet(st, bar);
    }
  }

  void setPlatesOnly(bool on) {
    if (_platesOnly == on) return;
    _platesOnly = on;
    _persist();
    notifyListeners();
  }

  double barFor(String id, {String equipment = 'Barbell'}) {
    if (hasOwnBar(id) || exerciseById(id) != null) return _roundWeight(toDisplayWeight(barKgOf(id)));
    return equipment == 'Barbell' ? defaultBar : 0;
  }

  void setExerciseBar(String id, double? displayKg) =>
      setBarKg(id, displayKg == null ? null : fromDisplayWeight(displayKg.clamp(0, isLb ? 1100 : 500).toDouble()));

  void setBarKg(String id, double? kg) {
    if (kg == null) {
      exerciseBar.remove(id);
    } else {
      exerciseBar[id] = kg.clamp(0, 500).toDouble();
    }
    _persist();
    notifyListeners();
  }

  void shareBar(double kg);

  BarLoad? barLoad(String id, double kg) {
    final bar = countedBar(id);
    if (bar <= 0 || kg < bar - 0.01) return null;
    final lb = isLbFor(id);
    final oneEnd = barKindFor(id) == BarKind.landmine;
    final ends = oneEnd ? 1 : 2;
    final shownBar = _roundWeight(toShownFor(id, bar));
    final whole = _roundWeight(toShownFor(id, kg));
    final near = closestTotal(whole, shownBar, lb: lb, ends: ends);
    return (
      bar: shownBar,
      plates: _round3(math.max(0, whole - shownBar)),
      each: _round3(math.max(0, whole - shownBar) / ends),
      loadable: near,
      parts: platesPerSide(near, shownBar, lb: lb, ends: ends),
      oneEnd: oneEnd,
    );
  }

  String? plateHint(String equipment, double weightKg, {String id = ''}) {
    if (equipment != 'Barbell' && !hasOwnBar(id)) return null;
    final bar = barFor(id, equipment: equipment);
    final target = _roundWeight(toDisplayWeight(weightKg));
    if (target <= bar) return null;
    final total = closestTotal(target, bar);
    final parts = platesPerSide(total, bar);
    if (parts.isEmpty) return null;
    final plates = parts.map((p) => p.count == 1 ? fmt(p.weight) : '${fmt(p.weight)}×${p.count}').join(' · ');
    return (total - target).abs() < 0.05 ? plates : '$plates (${fmt(total)} $units)';
  }
}

mixin BarCountState on BarState, StatsState, PlacesState, AwardsState, RoutinesState, TrainingState, WorkoutState {
  static const undoDays = 60;

  final Set<String> _barAsked = {};
  DateTime? _barQuiet;
  final List<Map<String, dynamic>> _barFixes = [];

  Map<String, dynamic>? barsJson() {
    _dropOldFixes();
    final out = {
      if (_platesOnly) 'plates': true,
      if (_barAsked.isNotEmpty) 'asked': [..._barAsked],
      'quiet': ?_barQuiet?.toIso8601String(),
      if (_barFixes.isNotEmpty) 'fix': [_barFixes],
    };
    return out.isEmpty ? null : out;
  }

  void loadBars(Object? raw) {
    final j = raw is Map ? raw : const {};
    _platesOnly = j['plates'] == true;
    _barAsked
      ..clear()
      ..addAll([if (j['asked'] case final List all) ...all.whereType<String>()]);
    _barQuiet = DateTime.tryParse('${j['quiet']}');
    _barFixes
      ..clear()
      ..addAll([
        if (j['fix'] case [final List all])
          for (final f in all)
            if (f is Map && f['at'] is String && f['s'] is List) f.cast<String, dynamic>(),
      ]);
    _dropOldFixes();
  }

  void forgetOldBars() {
    _barAsked.clear();
    _barQuiet = null;
    _barFixes.clear();
  }

  void _dropOldFixes() {
    final from = DateTime.now().subtract(const Duration(days: undoDays));
    _barFixes.removeWhere((f) => DateTime.tryParse('${f['at']}')?.isBefore(from) ?? true);
  }

  @override
  void shareBar(double kg) {
    exerciseBar.removeWhere((id, _) => barKindFor(id) == BarKind.straight);
    final place = activePlace;
    if (place != null && place.bar != null) {
      setPlaceBar(place.id, kg);
    } else {
      plateBar = kg.clamp(0, 100).toDouble();
    }
    _persist();
    notifyListeners();
  }

  bool _untouchedBar(int at, SessionExercise e) =>
      e.sets.isNotEmpty &&
      previousFor(at, 0) == null &&
      e.sets.every((st) => !st.done && (st.weight - countedBar(e.id)).abs() < 0.01);

  VoidCallback? changeBar(VoidCallback change) {
    final s = session;
    final open = s == null || s.complete ? const <SessionExercise>[] : [for (final e in s.exercises) if (typesPlates(e.id)) e];
    final was = [for (final e in open) barKgOf(e.id)];
    final bare = [
      if (s != null && !s.complete)
        for (final (i, e) in s.exercises.indexed)
          if (!typesPlates(e.id) && countedBar(e.id) > 0 && _untouchedBar(i, e)) e,
    ];
    final bareWas = [for (final e in bare) countedBar(e.id)];
    final before = _keepSets([...open, ...bare]);
    change();
    var moved = false;
    for (final (i, e) in open.indexed) {
      final by = countedBar(e.id) - was[i];
      if (by == 0) continue;
      for (final st in e.sets) {
        if (st.weight < was[i] - 0.01) continue;
        moved = true;
        _shiftSet(st, by);
      }
    }
    for (final (i, e) in bare.indexed) {
      final now = countedBar(e.id);
      if (now <= 0 || now == bareWas[i]) continue;
      moved = true;
      for (final st in e.sets) {
        _shiftSet(st, now - bareWas[i]);
      }
    }
    if (!moved) return null;
    persistNow();
    notifyListeners();
    return before;
  }

  VoidCallback? startTypingPlates() {
    setPlatesOnly(true);
    final s = session;
    if (s == null || s.complete) return null;
    final low = [for (final e in s.exercises) if (_typedPlates(e.id, e.sets)) e];
    if (low.isEmpty) return null;
    final before = _keepSets(low);
    for (final e in low) {
      _countBar(e.id, e.sets);
      e.bare = false;
    }
    persistNow();
    notifyListeners();
    return before;
  }

  VoidCallback _keepSets(List<SessionExercise> all) {
    final sets = [
      for (final e in all)
        (e: e, bare: e.bare, sets: [for (final st in e.sets) (st: st, kg: st.weight, parts: [...st.parts])]),
    ];
    return () {
      for (final x in sets) {
        x.e.bare = x.bare;
        for (final o in x.sets) {
          o.st.weight = o.kg;
          o.st.parts
            ..clear()
            ..addAll(o.parts);
        }
      }
      persistNow();
      notifyListeners();
    };
  }

  bool _knowsOld(LoggedExercise e) => e.bar != null;

  List<({LoggedSession s, LoggedExercise e, int nth})> _oldOf(String id) => [
        for (final s in sessions)
          for (final (nth, e) in s.exercises.where((e) => e.id == id).indexed)
            if (!_knowsOld(e) && e.sets.any((x) => (x.km ?? 0) <= 0)) (s: s, e: e, nth: nth),
      ];

  double _topOf(LoggedExercise e) => e.workingSets.fold(0.0, (m, s) => math.max(m, s.weight));

  bool _lowIn(LoggedExercise e, double bar) => e.workingSets.any((s) => s.weight > 0 && s.weight < bar - kBarSlack);

  OldBarLift? _oldLift(String id) {
    if (!liftsBar(id)) return null;
    final old = _oldOf(id);
    if (old.isEmpty) return null;
    final bar = barKgOf(id);
    final works = [for (final o in old) ...o.e.workingSets];
    final loads = [for (final x in works) if (x.weight > 0) x.weight];
    final lows = loads.where((w) => w < bar - kBarSlack).length;
    return (
      id: id,
      name: old.last.e.name,
      bar: bar,
      sets: old.fold(0, (n, o) => n + o.e.sets.length),
      low: lows,
      least: loads.isEmpty ? 0 : loads.reduce(math.min),
      most: loads.isEmpty ? 0 : loads.reduce(math.max),
      until: lows == 0 ? null : barSwitchDay([for (final o in old) (day: o.s.date, kg: _topFor(o.e, bar))], bar),
      bare: loads.isEmpty,
    );
  }

  double _topFor(LoggedExercise e, double bar) {
    if (_lowIn(e, bar)) return e.workingSets.where((s) => s.weight > 0).fold(double.infinity, (m, s) => math.min(m, s.weight));
    return _topOf(e);
  }

  OldBarLift? oldBarLift(String id) => _remember(('oldBar', id), () => _oldLift(id), (barKgOf(id), units, typesPlates(id)));

  List<OldBarLift> get oldBarLifts {
    final ids = {for (final s in sessions) for (final e in s.exercises) e.id};
    return [for (final id in ids) ?oldBarLift(id)]..sort((a, b) {
        final low = (b.low > 0 ? 1 : 0) - (a.low > 0 ? 1 : 0);
        return low != 0 ? low : b.sets.compareTo(a.sets);
      });
  }

  double? askOldBar(String id) {
    if (_barAsked.contains(id) || !liftsBar(id) || _barQuiet == todayDate()) return null;
    final lift = oldBarLift(id);
    if (lift == null || lift.low == 0) return null;
    final bar = lift.bar;
    final last = lastSetsFor(id).where((s) => s.counts && s.weight > 0 && s.weight < bar - kBarSlack);
    return last.isEmpty ? lift.least : last.map((s) => s.weight).reduce(math.max);
  }

  void answeredOldBar(Iterable<String> ids, {bool later = false}) {
    _barAsked.addAll(ids);
    if (later) _barQuiet = todayDate();
    persistNow();
    notifyListeners();
  }

  VoidCallback countOldBars(Map<String, DateTime?> lifts) {
    final fixed = <List<dynamic>>[];
    final plans = <List<dynamic>>[];
    final goals = <List<dynamic>>[];
    final rules = <List<dynamic>>[];
    for (final MapEntry(key: id, value: until) in lifts.entries) {
      if (!liftsBar(id)) continue;
      final bar = barKgOf(id);
      for (final o in _oldOf(id)) {
        if (until != null && o.s.date.isAfter(until)) continue;
        fixed.add([
          o.s.date.toIso8601String(),
          id,
          o.nth,
          bar,
          [for (final x in o.e.sets) [x.weight, for (final p in x.parts) p.weight]],
        ]);
        for (var i = 0; i < o.e.sets.length; i++) {
          final x = o.e.sets[i];
          o.e.sets[i] = x.copyWith(
              weight: _round3(x.weight + bar), parts: [for (final p in x.parts) (reps: p.reps, weight: _round3(p.weight + bar))]);
        }
        o.e.bar = bar;
      }
      for (final r in routines) {
        for (final slot in r.plan.keys.toList()) {
          final plan = r.plan[slot]!;
          if (slotExercise(slot) != id) continue;
          if (!plan.any((p) => p.kind != SetKind.warmup && (p.weightKg ?? bar) < bar - kBarSlack)) continue;
          plans.add([r.id, slot, bar, [for (final p in plan) p.weightKg]]);
          r.plan[slot] = List.unmodifiable([for (final p in plan) p.weightKg == null ? p : p.copyWith(weightKg: _round3(p.weightKg! + bar))]);
        }
      }
      final goal = exerciseGoals[id];
      if (goal != null && goalKind(id) != PrKind.reps && (until == null || goal.at != null && !goal.at!.isAfter(until))) {
        goals.add([id, bar, goal.target]);
        exerciseGoals[id] = (target: _round3(goal.target + bar), due: goal.due, reps: goal.reps, at: goal.at);
      }
      final rule = progressRules[id];
      if (until == null && rule != null && rule.tm > 0) {
        rules.add([id, bar, rule.tm]);
        progressRules[id] = rule.copyWith(tm: _round3(rule.tm + bar));
      }
    }
    final s = session;
    final open = s == null || s.complete ? const <SessionExercise>[] : [for (final e in s.exercises) if (lifts.containsKey(e.id) && _typedPlates(e.id, e.sets)) e];
    final keep = _keepSets(open);
    for (final e in open) {
      _countBar(e.id, e.sets);
      e.bare = false;
    }
    _barAsked.addAll([for (final l in oldBarLifts) l.id, ...lifts.keys]);
    _memo.clear();
    _dataRev++;
    final had = {...awards.keys};
    refreshAwards(silent: true);
    final won = [for (final k in awards.keys) if (!had.contains(k)) k];
    awardsSeen.addAll(won);
    if (fixed.isNotEmpty) {
      _barFixes.add({
        'at': DateTime.now().toIso8601String(),
        's': fixed,
        if (plans.isNotEmpty) 'p': plans,
        if (goals.isNotEmpty) 'g': goals,
        if (rules.isNotEmpty) 't': rules,
        if (won.isNotEmpty) 'a': won,
      });
    }
    persistNow();
    _refreshWidgets();
    notifyListeners();
    return () {
      keep();
      if (fixed.isNotEmpty) undoOldBars();
    };
  }

  ({DateTime at, int sets})? get oldBarUndo {
    _dropOldFixes();
    final f = _barFixes.lastOrNull;
    if (f == null) return null;
    return (at: DateTime.parse(f['at'] as String), sets: (f['s'] as List).fold(0, (n, x) => n + ((x as List)[4] as List).length));
  }

  bool oldBarFixed(String id) => _barFixes.lastOrNull != null && (_barFixes.last['s'] as List).any((x) => (x as List)[1] == id);

  void undoOldBars() {
    final f = _barFixes.isEmpty ? null : _barFixes.removeLast();
    if (f == null) return;
    double at(Object? v) => (v as num).toDouble();
    bool near(double a, double b) => (a - b).abs() < 0.01;
    final byDay = <String, List<LoggedSession>>{};
    for (final s in sessions) {
      (byDay[s.date.toIso8601String()] ??= []).add(s);
    }
    for (final x in (f['s'] as List).cast<List>()) {
      final bar = at(x[3]);
      final all = [for (final s in byDay[x[0]] ?? const <LoggedSession>[]) ...s.exercises.where((e) => e.id == x[1])];
      final e = all.elementAtOrNull((x[2] as num).toInt());
      if (e == null || e.bar == null || !near(e.bar!, bar)) continue;
      final old = [for (final v in x[4] as List) [for (final w in v as List) at(w)]];
      var whole = true;
      for (var i = 0; i < e.sets.length; i++) {
        final now = e.sets[i];
        final k = old.indexWhere((o) => near(now.weight, o.first + bar) && o.length == now.parts.length + 1);
        if (k < 0) {
          whole = false;
          continue;
        }
        final o = old.removeAt(k);
        e.sets[i] = now.copyWith(weight: o.first, parts: [
          for (final (n, p) in now.parts.indexed) (reps: p.reps, weight: near(p.weight, o[n + 1] + bar) ? o[n + 1] : p.weight),
        ]);
      }
      if (whole) e.bar = null;
    }
    for (final x in (f['p'] as List? ?? const []).cast<List>()) {
      final r = routineById(x[0] as String);
      final plan = r?.plan[x[1]];
      final bar = at(x[2]), old = x[3] as List;
      if (r == null || plan == null || plan.length != old.length) continue;
      r.plan[x[1] as String] = List.unmodifiable([
        for (final (i, p) in plan.indexed)
          old[i] != null && p.weightKg != null && near(p.weightKg!, at(old[i]) + bar) ? p.copyWith(weightKg: at(old[i])) : p,
      ]);
    }
    for (final x in (f['g'] as List? ?? const []).cast<List>()) {
      final goal = exerciseGoals[x[0]];
      if (goal == null || !near(goal.target, at(x[2]) + at(x[1]))) continue;
      exerciseGoals[x[0] as String] = (target: at(x[2]), due: goal.due, reps: goal.reps, at: goal.at);
    }
    for (final x in (f['t'] as List? ?? const []).cast<List>()) {
      final rule = progressRules[x[0]];
      if (rule == null || !near(rule.tm, at(x[2]) + at(x[1]))) continue;
      progressRules[x[0] as String] = rule.copyWith(tm: at(x[2]));
    }
    _memo.clear();
    _dataRev++;
    for (final k in (f['a'] as List? ?? const []).whereType<String>()) {
      final id = AwardId.values.where((a) => a.name == k).firstOrNull;
      if (id != null && awardValue(id) < awardGoal(id)) {
        awards.remove(k);
        awardsSeen.remove(k);
      }
    }
    persistNow();
    _refreshWidgets();
    notifyListeners();
  }
}
