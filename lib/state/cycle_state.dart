part of 'fit_state.dart';

mixin CycleState on CareState {
  final CycleLog cycle = CycleLog();
  bool cycleOn = false;
  bool cycleQuiet = false;
  bool cycleRemind = false;
  bool cycleAsked = false;
  final Map<String, DateTime> _cycleSeen = {};
  DateTime? _cycleNoteAt;

  void goCycle() => pushRoute('cycle');

  DateTime get cycleToday => cycleDate(todayDate());

  @override
  bool get toldOnCyclePage => cycleOn && cycle.lifeOn(cycleToday) == CycleLife.pregnant;

  int? get _cycleAge => lacks('age') ? null : profile.age;

  static const cycleQuietFrom = 55;

  bool get cycleForMe =>
      cycleOn || (!lacks('sex') && profile.sex == 'female' && (_cycleAge ?? 0) < cycleQuietFrom);

  bool get cycleOfferDue => !cycleOn && !cycleAsked && cycleForMe && sessions.isNotEmpty;

  Map<String, dynamic>? cycleJson() {
    final out = {
      if (cycleOn) 'on': true,
      if (cycleQuiet) 'quiet': true,
      if (cycleRemind) 'remind': true,
      if (cycleAsked) 'asked': true,
      if (_cycleSeen.isNotEmpty) 'seen': {for (final e in _cycleSeen.entries) e.key: cycleDayText(e.value)},
      ...cycle.toJson(),
    };
    return out.isEmpty ? null : out;
  }

  void loadCycle(Object? raw) {
    final j = raw is Map ? raw : const {};
    cycleOn = j['on'] == true;
    cycleQuiet = j['quiet'] == true;
    cycleRemind = j['remind'] == true;
    cycleAsked = j['asked'] == true;
    _cycleSeen.clear();
    if (j['seen'] case final Map seen) {
      for (final e in seen.entries) {
        if (cycleDayFrom(e.value) case final d?) _cycleSeen['${e.key}'] = d;
      }
    }
    cycle.load(raw);
    syncCycleNote();
  }

  void _cycleChanged() {
    keepLimits();
    _persist();
    syncCycleNote();
    notifyListeners();
  }

  DateTime? get cycleNoteAt {
    final g = cycleOn && cycleRemind ? cycle.guess(cycleToday).$1 : null;
    if (g == null) return null;
    final day = cycleShift(g.early, -1);
    final at = DateTime(day.year, day.month, day.day, 9);
    return at.isAfter(DateTime.now()) ? at : null;
  }

  void syncCycleNote({bool force = false}) {
    final at = cycleNoteAt;
    if (at == _cycleNoteAt && !force) return;
    _cycleNoteAt = at;
    at == null ? CycleReminder.instance.cancel() : CycleReminder.instance.schedule(at);
  }

  void switchCycleOn({required CycleLife life, DateTime? lastStart, int? length, int? bleed}) {
    cycleOn = true;
    cycleAsked = true;
    cycle
      ..setLife(life, cycleToday)
      ..length = length
      ..bleed = bleed;
    if (lastStart != null) cycle.start(cycleDate(lastStart), today: cycleToday, past: true);
    _cycleChanged();
  }

  void switchCycleOff() {
    cycleOn = false;
    _cycleChanged();
  }

  void declineCycle() {
    cycleAsked = true;
    _cycleChanged();
  }

  void deleteCycle() {
    cycle.clear();
    _cycleSeen.clear();
    cycleOn = cycleQuiet = cycleRemind = false;
    cycleAsked = true;
    _cycleChanged();
    persistNow();
  }

  void setCycleQuiet(bool on) {
    cycleQuiet = on;
    _cycleChanged();
  }

  void setCycleRemind(bool on) {
    cycleRemind = on;
    if (on) RestAlarm.instance.ensurePermission();
    _cycleChanged();
  }

  void setCycleLife(CycleLife life) {
    cycle.setLife(life, cycleToday);
    _cycleChanged();
  }

  void setCycleUsual({int? length, int? bleed}) {
    cycle
      ..length = length
      ..bleed = bleed;
    _cycleChanged();
  }

  T changeCycle<T>(T Function(CycleLog log) change) {
    final out = change(cycle);
    _cycleChanged();
    return out;
  }

  VoidCallback cycleUndo() {
    final before = cycle.toJson();
    return () => changeCycle((c) => c.load(before));
  }

  int get cycleLongLimit => longCycleLimit(_cycleAge);

  CycleAlert? get cycleAlert {
    final today = cycleToday;
    for (final a in cycle.alerts(today: today, age: _cycleAge)) {
      final seen = _cycleSeen[a.name];
      if (seen == null || cycleDays(seen, today) >= (a == CycleAlert.pregnantBleeding ? 1 : kNoteRestDays) || seen.isAfter(today)) return a;
    }
    return null;
  }

  void closeCycleAlert(CycleAlert a) {
    _cycleSeen[a.name] = cycleToday;
    _cycleChanged();
  }

  bool get cycleWantsEasy {
    final d = cycle.days[cycleToday];
    return d != null &&
        (d.signs.contains(kSignStrongPain) || CycleSign.values.any((s) => (s.pain || s == CycleSign.tired) && d.has(s)));
  }

  bool get cycleWeightLine =>
      cycleOn &&
      !cycleQuiet &&
      cycleWaterWeight(cycle, [for (final b in bodyweight) (cycleDate(dayOf(b.date)), b.kg)], today: cycleToday);

  CyclePatterns? get cyclePatterns {
    final slept = {for (final e in sleepLog) cycleDate(e.day): e.hours};
    final felt = {for (final e in moods) cycleDate(e.day): e.value};
    final lifts = <DateTime, int>{};
    final energy = <DateTime, List<int>>{};
    for (final s in sessions) {
      final day = cycleDate(s.dayKey);
      lifts[day] = (lifts[day] ?? 0) + 1;
      if (s.energy case final e?) (energy[day] ??= []).add(e);
    }
    return CyclePatterns.of(cycle, {
      CycleMetric.energy: (d) => energy[d] == null ? null : energy[d]!.reduce((a, b) => a + b) / energy[d]!.length,
      CycleMetric.sleep: (d) =>
          slept[d] ?? healthByDay[HealthMetric.sleep]?[HealthMetrics.dayKey(DateTime(d.year, d.month, d.day))]?.firstOrNull,
      CycleMetric.mood: (d) => felt[d],
      CycleMetric.workouts: (d) => lifts[d],
    });
  }
}
