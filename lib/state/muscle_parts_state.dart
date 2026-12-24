part of 'fit_state.dart';

typedef NextPart = ({String id, MusclePart part, DateTime at});

typedef PartOffer = ({PartGap gap, List<Exercise> picks, int sets, int minutes, int? swapAt});

mixin MusclePartsState on FitCore, StatsState {
  static const nextPartDays = 21;
  static const quietAfter = 3;
  static const quietDays = 14;

  bool shareByMuscle = false;
  bool partHints = true;
  int _partNo = 0;
  DateTime? _partQuiet;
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
    _persist();
    notifyListeners();
  }

  bool get partsQuiet {
    final until = _partQuiet;
    return !partHints || (until != null && todayDate().isBefore(until));
  }

  void _partRefused() {
    _partNo++;
    if (_partNo < quietAfter) return;
    _partNo = 0;
    _partQuiet = shiftDays(todayDate(), quietDays);
  }

  PartShares sharesOf(Exercise e) {
    if (!countsForMuscles(e.id)) return const {};
    final targets = detailedTargetsOf(e.id);
    final own = hasDetailedOverride(e.id) && targets.any((id) => partOfTarget(id) != null);
    return _shares['${e.id}|${e.name}|${e.primary}|$own|${targets.join(',')}'] ??= partShares(e, targets: targets, own: own);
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

  List<Exercise> partChoices(MusclePart part, {int n = 2, Set<String> skip = const {}}) {
    final used = {
      'Bodyweight',
      for (final e in session?.exercises ?? const <SessionExercise>[]) ?exerciseById(e.id)?.equipment,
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

  bool get _partsSpeak {
    final s = session;
    return s != null && !s.manual && !partsQuiet && !firstWorkoutDue && !identical(_partAnswered, s);
  }

  PartOffer? _offer({required bool planned, LoggedSession? except, bool swaps = true}) {
    final gap = partGap(_workNow(planned: planned), week: partSetsOver(kPartDays, except: except));
    if (gap == null) return null;
    final picks = partChoices(gap.missing);
    if (picks.isEmpty) return null;
    final left = planned ? _minutesLeft : 60;
    int? swapAt;
    if (swaps && gap.repeated.isNotEmpty) {
      final at = session!.exercises.lastIndexWhere((e) => gap.repeated.contains(e.id) && !e.sets.any((x) => x.done));
      if (at >= 0) swapAt = at;
    }
    final sets = left >= 6 ? 3 : 2;
    final sec = exerciseSeconds(picks.first.id, _openingSets(picks.first.id, count: sets), restFor(picks.first.id));
    return (gap: gap, picks: picks, sets: sets, minutes: math.max(1, (sec / 60).round()), swapAt: swapAt);
  }

  PartOffer? get partOffer {
    final s = session;
    if (!_partsSpeak || s!.complete || sessionLocked || idleAsking || leftoverAsk.isNotEmpty || broughtPart != null) return null;
    if (s.exercises.isEmpty) return null;
    final here = s.currentIndex.clamp(0, s.exercises.length - 1);
    final started = s.exercises.any((e) => e.sets.any((x) => x.done));
    final last = started && s.exercises.indexed.every((e) => e.$1 == here || !e.$2.hasUndone);
    final offer = _offer(planned: true);
    if (offer == null) return null;
    if (offer.swapAt != null) return offer;
    return last && _minutesLeft >= -10 ? offer : null;
  }

  PartOffer? get partOfferWhenAdding {
    final s = session;
    if (!_partsSpeak || s!.complete || sessionLocked) return null;
    return _offer(planned: true, swaps: false);
  }

  void takePart(PartOffer offer, Exercise e) {
    final s = session;
    if (s == null || inSession(e.id)) return;
    final stay = s.exercises.elementAtOrNull(s.currentIndex);
    final at = offer.swapAt;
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
    persistNow();
    notifyListeners();
  }

  void refuseParts() {
    _partAnswered = session;
    _partRefused();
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
    if (!_partsSpeak || !s!.complete || filedSession == null) return null;
    if (summaryLevelUp != null || sessionExtras.isNotEmpty || forgotEndAt != null) return null;
    final offer = _offer(planned: false, except: filedSession, swaps: false);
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
