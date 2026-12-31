part of 'fit_state.dart';

typedef NextPart = ({String id, MusclePart part, DateTime at});

typedef PartOffer = ({PartGap gap, List<Exercise> picks, int sets, int minutes, int? swapAt, PartRepeat? repeat, DateTime? last});

mixin MusclePartsState on FitCore, StatsState {
  static const nextPartDays = 21;
  static const quietAfter = 3;
  static const quietDays = 14;
  static const againDays = 2;
  static const pairQuietDays = 28;

  bool shareByMuscle = false;
  bool partHints = true;
  int _partNo = 0;
  DateTime? _partQuiet;
  DateTime? _hushDay;
  final Set<MusclePart> _hushed = {};
  final Set<String> _planHush = {};
  final Map<MusclePart, DateTime> _pairNo = {};
  final List<NextPart> nextParts = [];
  final Map<String, PartShares> _shares = {};

  void setShareByMuscle(bool on) {
    if (shareByMuscle == on) return;
    shareByMuscle = on;
    _persist();
    notifyListeners();
  }

  void setPartHints(bool on) {
    if (partHints == on) return;
    partHints = on;
    _partNo = 0;
    _partQuiet = null;
    _hushDay = null;
    _hushed.clear();
    _planHush.clear();
    _pairNo.clear();
    _persist();
    notifyListeners();
  }

  bool get partsQuiet {
    final until = _partQuiet;
    return !partHints || (until != null && todayDate().isBefore(until));
  }

  void _partRefused(PartOffer? offer) {
    _hushRepeat(offer);
    if (offer?.repeat case final r? when r.count < kPartRepeats) _pairNo[r.part] = shiftDays(todayDate(), pairQuietDays);
    if (!partsQuiet) _partNo++;
    if (!partsQuiet && _partNo < quietAfter) return;
    _partNo = 0;
    _partQuiet = shiftDays(todayDate(), quietDays);
  }

  void _hushRepeat(PartOffer? offer) {
    final r = offer?.repeat;
    if (r == null) return;
    final today = todayDate();
    if (_hushDay != today) _hushed.clear();
    _hushDay = today;
    _hushed.add(r.part);
  }

  bool _pairQuiet(PartRepeat r) =>
      r.count < kPartRepeats && (partsQuiet || (_pairNo[r.part]?.isAfter(todayDate()) ?? false));

  bool _repeatQuiet(PartRepeat r) {
    if (!partHints || (_hushDay == todayDate() && _hushed.contains(r.part))) return true;
    return partsQuiet && !_repeatedSince(shiftDays(_partQuiet!, -quietDays), r);
  }

  bool _repeatedSince(DateTime since, PartRepeat r) {
    final days = <DateTime, List<PartWork>>{};
    for (final s in sessions) {
      if (s.dayKey.isAfter(since) && s.dayKey.isBefore(todayDate())) (days[s.dayKey] ??= []).addAll(_workOf(s));
    }
    if (days.values.any((w) => w.any((x) => mainParts(x.shares).contains(r.missing)))) return false;
    return days.values.where((w) => (mainHits(w)[r.part]?.length ?? 0) >= kPartRepeats).length >= againDays;
  }

  List<PartWork> _workOf(LoggedSession s) => [for (final e in s.exercises) ?partWork(e.id, e.workingSets.length)];

  List<PartWork> _filedToday({LoggedSession? except}) => [
        for (final s in sessions.reversed.take(20))
          if (!identical(s, except) && s.dayKey == todayDate()) ..._workOf(s),
      ];

  ({Map<MusclePart, double> sets, Map<MusclePart, DateTime> last}) get _partsBefore => _remember('partsBefore', () {
        final today = todayDate();
        final from = shiftDays(today, 1 - kPartDays);
        final work = <PartWork>[];
        final last = <MusclePart, DateTime>{};
        for (final s in sessions) {
          if (s.dayKey.isBefore(from) || !s.dayKey.isBefore(today)) continue;
          final mine = _workOf(s);
          work.addAll(mine);
          for (final p in {for (final w in mine) ...mainParts(w.shares)}) {
            if (last[p]?.isAfter(s.dayKey) ?? false) continue;
            last[p] = s.dayKey;
          }
        }
        return (sets: partSets(work), last: last);
      }, todayDate());

  PartShares sharesOf(Exercise e) {
    if (!countsForMuscles(e.id)) return const {};
    final targets = detailedTargetsOf(e.id);
    final own = hasDetailedOverride(e.id) && targets.any((id) => partOfTarget(id) != null);
    return _shares['${e.id}|${e.name}|${e.primary}|$own|${targets.join(',')}'] ??= partShares(e, targets: targets, own: own);
  }

  @override
  PartShares shownShares(Exercise e) {
    final shares = sharesOf(e);
    if (shares.isEmpty || shares.values.any((v) => v >= kMainShare)) return shares;
    final own = {for (final x in shares.entries) if (x.key.muscle == e.primary) x.key: x.value};
    if (own.isEmpty) return shares;
    final top = own.values.reduce(math.max);
    return {for (final x in shares.entries) x.key: own[x.key] == top ? kMainShare : x.value};
  }

  PartWork? partWork(String id, int sets) {
    final e = exerciseById(id);
    return e == null || sets <= 0 ? null : (id: id, primary: e.primary, shares: sharesOf(e), sets: sets);
  }

  Map<MusclePart, double> partSetsOver(int days, {LoggedSession? except}) {
    final from = shiftDays(todayDate(), 1 - days);
    return partSets([
      for (final s in sessions)
        if (!identical(s, except) && !_dayKey(s.day).isBefore(from))
          for (final e in s.exercises) ?partWork(e.id, e.workingSets.length),
    ]);
  }

  List<({MusclePart part, double sets})> partsOfMuscle(String muscle, {bool? week}) {
    final parts = [for (final p in MusclePart.values) if (p.muscle == muscle) p];
    if (parts.length < 2) return const [];
    final days = switch (week) {
      null => kPartDays,
      true => daysBetween(weekStartOf(todayDate()), todayDate()) + 1,
      false => 30,
    };
    final sets = _remember(('partSpan', days), () => partSetsOver(days), todayDate());
    return [for (final p in parts) (part: p, sets: sets[p] ?? 0)];
  }

  List<NextPart> nextPartsFor(Iterable<String> muscles) {
    final since = shiftDays(todayDate(), -nextPartDays);
    return [
      for (final n in nextParts)
        if (!n.at.isBefore(since) && (n.part.group.muscles.any(muscles.contains) || muscles.contains(exerciseById(n.id)?.primary))) n,
    ];
  }

  void dropNextPart(String id) {
    final before = nextParts.length;
    nextParts.removeWhere((n) => n.id == id);
    if (nextParts.length == before) return;
    _persist();
    notifyListeners();
  }

  Map<String, dynamic>? partsJson() {
    final out = {
      if (shareByMuscle) 'share': true,
      if (!partHints) 'off': true,
      if (_partNo > 0) 'no': _partNo,
      if (_partQuiet case final until?) 'quiet': until.toIso8601String().substring(0, 10),
      if (_hushDay case final day? when _hushed.isNotEmpty) ...{
        'hush': day.toIso8601String().substring(0, 10),
        'hushed': [for (final p in _hushed) p.name],
      },
      if (_planHush.isNotEmpty) 'plans': _planHush.toList(),
      if (_pairNo.isNotEmpty)
        'two': {for (final e in _pairNo.entries) e.key.name: e.value.toIso8601String().substring(0, 10)},
      if (nextParts.isNotEmpty)
        'next': [
          for (final n in nextParts) {'id': n.id, 'p': n.part.name, 'at': n.at.toIso8601String().substring(0, 10)},
        ],
    };
    return out.isEmpty ? null : out;
  }

  void loadParts(Object? raw) {
    final map = raw is Map ? raw : const {};
    shareByMuscle = map['share'] == true;
    partHints = map['off'] != true;
    _partNo = map['no'] is int ? map['no'] as int : 0;
    _partQuiet = DateTime.tryParse('${map['quiet']}');
    _hushDay = DateTime.tryParse('${map['hush']}');
    _hushed
      ..clear()
      ..addAll([if (map['hushed'] case final List l) for (final p in l) ?MusclePart.byName(p)]);
    _planHush
      ..clear()
      ..addAll([if (map['plans'] case final List l) ...l.whereType<String>()]);
    _pairNo.clear();
    if (map['two'] case final Map two) {
      for (final MapEntry(:key, :value) in two.entries) {
        final part = MusclePart.byName(key);
        final until = DateTime.tryParse('$value');
        if (part != null && until != null) _pairNo[part] = until;
      }
    }
    nextParts.clear();
    if (map['next'] case final List list) {
      for (final n in list.whereType<Map>()) {
        final part = MusclePart.byName(n['p']);
        final at = DateTime.tryParse('${n['at']}');
        if (n['id'] is String && part != null && at != null) nextParts.add((id: n['id'] as String, part: part, at: at));
      }
    }
  }
}

mixin PartHintState on MusclePartsState, PlacesState, TrainingState, WorkoutState {
  WorkoutSession? _partAnswered;
  ({String id, MusclePart part, WorkoutSession at})? _brought;

  NextPart? get broughtPart {
    final b = _brought;
    final s = session;
    if (b == null || s == null || s.complete || !identical(b.at, s) || !inSession(b.id)) return null;
    return (id: b.id, part: b.part, at: todayDate());
  }

  void keepBrought() {
    _brought = null;
    notifyListeners();
  }

  void removeBrought() {
    final b = broughtPart;
    if (b == null) return;
    final at = session!.exercises.indexWhere((e) => e.id == b.id && !e.sets.any((x) => x.done));
    if (at >= 0) removeSessionExercise(at);
    nextParts.removeWhere((n) => n.id == b.id);
    _brought = null;
    persistNow();
    notifyListeners();
  }

  List<PartWork> _workNow({required bool planned}) => [
        for (final e in session?.exercises ?? const <SessionExercise>[])
          ?partWork(e.id, e.sets.where((x) => x.counts && (planned || x.done)).length),
      ];

  int get _minutesLeft {
    final s = session!;
    final r = sessionRoutine;
    final plan = r != null ? routineMinutes(r) : (pickPlans.isNotEmpty ? planMinutes : 60);
    var open = 0;
    for (final e in s.exercises) {
      final sets = [for (final x in e.sets) if (!x.done) x];
      open += exerciseSeconds(e.id, sets, e.rest ?? restFor(e.id));
    }
    return plan - (sessionElapsed + open) ~/ 60;
  }

  Set<String> get _smallGear => const {'Bodyweight', 'Dumbbell', 'Band', 'Kettlebell', 'Weighted', 'Rings', 'Other'};

  List<Exercise> partChoices(MusclePart part, {int n = 2, Set<String> skip = const {}, Iterable<String> beside = const []}) {
    final used = {
      'Bodyweight',
      for (final e in session?.exercises ?? const <SessionExercise>[]) ?exerciseById(e.id)?.equipment,
      for (final id in beside) ?exerciseById(id)?.equipment,
      for (final s in sessions.reversed.take(12))
        for (final e in s.exercises) ?exerciseById(e.id)?.equipment,
    };
    final home = activePlace == null && _smallGear.containsAll(used);
    final level = trainedLevel;
    final pool = _suggestable([
      for (final e in allExercises)
        if (!isArchived(e.id) && fitsHere(e) && !skip.contains(e.id) && !inSession(e.id) && mainParts(sharesOf(e)).contains(part))
          if (level > 1 || e.difficulty != 'Advanced')
            if (!home || used.contains(e.equipment)) e,
    ]);
    final ranked = _ranked(pool);
    final direct = [for (final e in ranked) if (e.primary == part.muscle) e];
    ranked
      ..removeWhere(direct.contains)
      ..insertAll(0, direct);
    if (level == 0) {
      final easy = [for (final e in ranked) if (e.difficulty == 'Beginner') e];
      ranked
        ..removeWhere(easy.contains)
        ..insertAll(0, easy);
    }
    final out = <Exercise>[];
    for (final e in ranked) {
      if (out.length >= n) break;
      if (out.any((x) => x.equipment == e.equipment && movementOf(x).id == movementOf(e).id)) continue;
      out.add(e);
    }
    for (final e in ranked) {
      if (out.length >= n) break;
      if (!out.contains(e)) out.add(e);
    }
    return out;
  }

  bool get _partsOpen {
    final s = session;
    return s != null && !s.manual && !s.partsNo;
  }

  bool get _partsSpeak => _partsOpen && !partsQuiet && !firstWorkoutDue && !identical(_partAnswered, session);

  bool _splitElsewhere(MusclePart p) {
    if (splitId.isEmpty) return false;
    final today = todaySplit;
    if (today != null && today.muscles.contains(p.muscle)) return false;
    return splitWeek.values.any((d) => d.muscles.contains(p.muscle));
  }

  bool _otherRoutineHas(MusclePart p, Routine? r) {
    if (r == null) return false;
    bool mate(Routine x) => x.id != r.id && (r.group.isNotEmpty && x.group == r.group || inRotation(r.id) && inRotation(x.id) || _planned(r.id) && _planned(x.id));
    return activeRoutines.where(mate).any((x) => routineExercises(x).any((e) => mainParts(sharesOf(e)).contains(p)));
  }

  bool _planned(String id) => [for (var d = 1; d <= 7; d++) d].any((d) => plannedOn(d, id));

  PartOffer? _repeatOffer(List<PartWork> work,
      {required Iterable<String> here,
      required int? Function(PartRepeat) swapAt,
      Routine? routine,
      bool general = false,
      bool pairs = true,
      bool Function(PartRepeat)? pairNow,
      int left = 60}) {
    final before = general ? null : _partsBefore;
    final repeats = partRepeats(
      work,
      week: before?.sets ?? const {},
      mainLately: before == null ? const {} : before.last.keys.toSet(),
      otherDay: _splitElsewhere,
      elsewhere: (p) => _otherRoutineHas(p, routine),
      pairs: pairs && !firstWorkoutDue,
    );
    for (final r in repeats) {
      if (!r.ids.any(here.contains) || (general ? partsQuiet || _planHush.contains('${routine?.id}|${r.part.name}') : _repeatQuiet(r))) continue;
      if (!general && _pairQuiet(r) || r.count < kPartRepeats && pairNow != null && !pairNow(r)) continue;
      final picks = partChoices(r.missing, skip: {...here}, beside: here);
      if (picks.isEmpty) continue;
      final sets = left >= 6 ? 3 : 2;
      return (
        gap: PartGap(group: r.part.group, done: [r.part], missing: r.missing, repeated: r.ids),
        picks: picks,
        sets: sets,
        minutes: _partMinutes(picks.first, sets),
        swapAt: switch (swapAt(r)) { final at? when at >= 0 => at, _ => null },
        repeat: r,
        last: before?.last[r.missing],
      );
    }
    return null;
  }

  int _partMinutes(Exercise e, int sets) =>
      math.max(1, (exerciseSeconds(e.id, _openingSets(e.id, count: sets), restFor(e.id)) / 60).round());

  PartOffer? _sessionRepeat({bool swaps = true, bool pairs = true, bool Function(PartRepeat)? pairNow}) {
    final s = session!;
    return _repeatOffer(
      [..._filedToday(except: s.complete ? filedSession : null), ..._workNow(planned: !s.complete)],
      here: [for (final e in s.exercises) e.id],
      routine: sessionRoutine,
      pairs: pairs,
      pairNow: pairNow,
      left: s.complete ? 60 : _minutesLeft,
      swapAt: (r) {
        if (!swaps) return null;
        return s.exercises.lastIndexWhere((e) => mainPart(partWork(e.id, 1)?.shares ?? const {}) == r.part && !e.sets.any((x) => x.done));
      },
    );
  }

  bool get _previewing => trainStep == 'review' && logDay == null && trainKind == null && sessionPicks.isNotEmpty;

  PartOffer? get partOfferForPicks {
    if (!_previewing) return null;
    final picks = sessionPicks.toList();
    return _repeatOffer(
      [..._filedToday(), for (final id in picks) ?partWork(id, usualSets[id] ?? pickPlans[id]?.sets ?? 3)],
      here: picks,
      swapAt: (r) => picks.lastIndexWhere((id) => mainPart(partWork(id, 1)?.shares ?? const {}) == r.part),
    );
  }

  PartOffer? partOfferForRoutine(Routine r) {
    final slots = routineSlots(r);
    return _repeatOffer(
      [for (final s in slots) ?partWork(s.ex.id, routineSets(r, s.slot))],
      here: [for (final s in slots) s.ex.id],
      routine: r,
      general: true,
      pairNow: (x) => !_otherRoutineHas(x.missing, r),
      swapAt: (x) => slots.lastIndexWhere((s) => mainPart(partWork(s.ex.id, 1)?.shares ?? const {}) == x.part),
    );
  }

  void takePartInPicks(PartOffer offer, Exercise e, {bool add = false}) {
    final picks = sessionPicks.toList();
    final from = add ? null : picks.elementAtOrNull(offer.swapAt ?? 9999);
    final had = from == null ? null : pickPlans.remove(from);
    final kept = from == null ? null : usualSets.remove(from);
    if (kept != null && lastSetsFor(e.id).any((l) => l.counts)) {
      usualSets[e.id] = kept;
    } else if (pickPlans.isNotEmpty || had != null || kept != null) {
      final plan = _starterFor(e);
      pickPlans[e.id] = (sets: had?.sets ?? kept ?? plan.sets, reps: plan.reps, sec: plan.sec, rest: plan.rest);
    }
    List<String> put(Iterable<String> list) =>
        from == null || !list.contains(from) ? [...list, e.id] : [for (final id in list) id == from ? e.id : id];
    final seeds = pickSeed.isEmpty ? const <String>[] : put(pickSeed);
    final next = put(sessionPicks);
    pickSeed
      ..clear()
      ..addAll(seeds);
    sessionPicks
      ..clear()
      ..addAll(next);
    _partNo = 0;
    _hushRepeat(offer);
    notifyListeners();
  }

  void takePartInRoutine(Routine r, PartOffer offer, Exercise e, {bool add = false}) {
    final from = add ? null : routineSlots(r).elementAtOrNull(offer.swapAt ?? 9999)?.slot;
    _partNo = 0;
    _hushPlan(r, offer);
    if (from == null) {
      if (!r.hasExercise(e.id)) toggleRoutineExercise(r.id, e.id);
    } else {
      replaceRoutineExercise(r.id, from, e.id);
    }
  }

  void _hushPlan(Routine r, PartOffer offer) => _planHush
    ..add('${r.id}|${offer.repeat?.part.name}')
    ..removeWhere((k) => routineById(k.split('|').first) == null);

  void refusePartInRoutine(Routine r, PartOffer offer) {
    _hushPlan(r, offer);
    persistNow();
    notifyListeners();
  }

  PartOffer? _offer({required bool planned, LoggedSession? except}) {
    final gap = partGap(_workNow(planned: planned), week: partSetsOver(kPartDays, except: except), otherDay: _splitElsewhere);
    if (gap == null || (_hushDay == todayDate() && gap.done.any(_hushed.contains))) return null;
    final picks = partChoices(gap.missing);
    if (picks.isEmpty) return null;
    final left = planned ? _minutesLeft : 60;
    final sets = left >= 6 ? 3 : 2;
    return (gap: gap, picks: picks, sets: sets, minutes: _partMinutes(picks.first, sets), swapAt: null, repeat: null, last: null);
  }

  PartOffer? get partOffer {
    final s = session;
    if (!_partsOpen || s!.complete || s.exercises.isEmpty || sessionLocked || idleAsking || leftoverAsk.isNotEmpty) return null;
    final open = s.exercises.elementAtOrNull(s.currentIndex);
    bool second(PartRepeat r) => open != null && open.hasUndone && r.ids.skip(1).contains(open.id);
    if (_sessionRepeat(pairNow: second) case final offer?) return offer;
    if (!_partsSpeak || broughtPart != null) return null;
    final here = s.currentIndex.clamp(0, s.exercises.length - 1);
    final started = s.exercises.any((e) => e.sets.any((x) => x.done));
    final last = started && s.exercises.indexed.every((e) => e.$1 == here || !e.$2.hasUndone);
    return last && _minutesLeft >= -10 ? _offer(planned: true) : null;
  }

  PartOffer? get partOfferWhenAdding {
    final s = session;
    if (!_partsOpen || s!.complete || sessionLocked) return null;
    return _sessionRepeat(swaps: false) ?? (_partsSpeak ? _offer(planned: true) : null);
  }

  void takePart(PartOffer offer, Exercise e, {bool add = false}) {
    final s = session;
    if (s == null || inSession(e.id)) return;
    final stay = s.exercises.elementAtOrNull(s.currentIndex);
    final at = add ? null : offer.swapAt;
    if (at != null) {
      swapSessionExercise(at, e.id);
    } else {
      addExerciseToSession(e.id);
      final added = s.exercises.where((x) => x.id == e.id).firstOrNull;
      while (added != null && added.sets.length > offer.sets && neverDone(e.id)) {
        added.sets.removeLast();
      }
    }
    if (stay != null && stay.hasUndone) {
      final back = s.exercises.indexWhere((x) => identical(x, stay));
      if (back >= 0) s.currentIndex = back;
    }
    _partNo = 0;
    _partAnswered = s;
    _hushRepeat(offer);
    persistNow();
    notifyListeners();
  }

  void refuseParts([PartOffer? offer]) {
    session?.partsNo = true;
    _partRefused(offer);
    persistNow();
    notifyListeners();
  }

  NextPart? get savedNextPart {
    final s = session;
    return s == null || !identical(_savedIn, s) ? null : nextParts.where((n) => n.id == _savedId).firstOrNull;
  }

  WorkoutSession? _savedIn;
  String? _savedId;

  PartOffer? get partNextTime {
    final s = session;
    if (!_partsOpen || !s!.complete || filedSession == null) return null;
    if (summaryLevelUp != null || sessionExtras.isNotEmpty || forgotEndAt != null) return null;
    final offer = (_partsSpeak ? _offer(planned: false, except: filedSession) : null) ?? _sessionRepeat(swaps: false, pairs: false);
    if (offer == null || nextParts.any((n) => n.part == offer.gap.missing)) return null;
    return offer;
  }

  void savePartForNext(PartOffer offer, Exercise e) {
    final part = offer.gap.missing;
    nextParts
      ..removeWhere((n) => n.part.group == part.group)
      ..add((id: e.id, part: part, at: todayDate()));
    _savedIn = session;
    _savedId = e.id;
    _partNo = 0;
    persistNow();
    notifyListeners();
  }

  @override
  void startSession() {
    final before = session;
    final muscles = [...selectedMuscles];
    super.startSession();
    if (session == null || identical(before, session)) return;
    final skipped = {for (final n in nextPartsFor(muscles)) if (!inSession(n.id)) n.id};
    if (skipped.isEmpty || muscles.isEmpty) return;
    nextParts.removeWhere((n) => skipped.contains(n.id));
    persistNow();
  }

  @override
  void startRoutine(Routine r, {DateTime? on}) {
    final before = session;
    super.startRoutine(r, on: on);
    final s = session;
    if (s == null || identical(before, s) || s.manual || s.complete) return;
    final want = nextPartsFor({for (final e in s.exercises) e.primary}).where((n) {
      final e = exerciseById(n.id);
      return e != null && fitsHere(e) && !isArchived(e.id);
    }).firstOrNull;
    if (want == null || inSession(want.id)) return;
    s.currentIndex = s.exercises.length - 1;
    addExerciseToSession(want.id);
    s.currentIndex = 0;
    _brought = (id: want.id, part: want.part, at: s);
    persistNow();
    notifyListeners();
  }

  @override
  void finishSession({bool atLastSet = false}) {
    super.finishSession(atLastSet: atLastSet);
    final done = {
      for (final e in session?.exercises ?? const <SessionExercise>[])
        if (e.sets.any((x) => x.done)) e.id,
    };
    final before = nextParts.length;
    nextParts.removeWhere((n) => done.contains(n.id));
    if (nextParts.length != before) persistNow();
  }
}
