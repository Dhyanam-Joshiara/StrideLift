part of 'fit_state.dart';

mixin SorenessState on FitCore {
  static const soreQuietAfter = 3;
  static const soreQuietDays = 14;

  final List<SoreAnswer> soreAnswers = [];
  bool soreAsk = true;
  bool soreRemind = false;
  int _soreSkips = 0;
  DateTime? _soreQuiet;
  DateTime? _soreDay;
  final Set<String> _soreDone = {};

  SoreAnswer? soreAnswerBefore(String muscle, DateTime at) {
    for (final a in soreAnswers.reversed) {
      if (a.muscle == muscle && !a.at.isAfter(at)) return a;
    }
    return null;
  }

  double soreSpeedOf(String muscle) => _remember(('soreSpeed', muscle), () => learnedSpeed(soreAnswers.where((a) => a.muscle == muscle)));

  Map<String, dynamic>? sorenessJson() {
    final out = {
      if (soreAnswers.isNotEmpty) 'a': [for (final a in soreAnswers) a.toJson()],
      if (!soreAsk) 'off': true,
      if (soreRemind) 'remind': true,
      if (_soreSkips > 0) 'no': _soreSkips,
      if (_soreQuiet case final d?) 'quiet': d.toIso8601String().substring(0, 10),
      if (_soreDay case final d? when _soreDone.isNotEmpty) ...{
        'day': d.toIso8601String().substring(0, 10),
        'done': _soreDone.toList(),
      },
    };
    return out.isEmpty ? null : out;
  }

  void loadSoreness(Object? raw) {
    final map = raw is Map ? raw : const {};
    soreAnswers
      ..clear()
      ..addAll([if (map['a'] case final List l) for (final a in l) ?SoreAnswer.fromJson(a)])
      ..sort((a, b) => a.at.compareTo(b.at));
    soreAsk = map['off'] != true;
    soreRemind = map['remind'] == true;
    _soreSkips = map['no'] is int ? map['no'] as int : 0;
    _soreQuiet = DateTime.tryParse('${map['quiet']}');
    _soreDay = DateTime.tryParse('${map['day']}');
    _soreDone
      ..clear()
      ..addAll([if (map['done'] case final List l) ...l.whereType<String>()]);
  }
}

typedef SoreAsk = ({Map<BodyGroup, List<String>> groups, int? daysAgo});

mixin SorenessAskState on NotesState, StatsState, SettingsState, WorkoutState, MotivationState, CareState {
  static const soreNoteHour = 10;

  bool _soreSettled(String muscle, DateTime day) => _soreDay == day && _soreDone.contains(muscle);

  SoreAsk? soreAskAt(DateTime now) {
    if (!soreAsk || now.hour < kAskFromHour || now.hour >= kAskToHour) return null;
    final today = dayOf(now);
    if (_soreQuiet case final until? when today.isBefore(until)) return null;
    final sets = <String, double>{};
    final ago = <String, int>{};
    final again = <String>{};
    for (final s in sessions.reversed.take(30)) {
      final days = daysBetween(dayOf(s.date), today);
      if (days < 0 || days > kAskLastDay) continue;
      final mine = <String, double>{};
      for (final e in s.exercises) {
        if (isCardio(e.id) || !countsForMuscles(e.id)) continue;
        mine[e.primary] = (mine[e.primary] ?? 0) + e.workingSets.length;
      }
      mine.removeWhere((_, n) => n < kAskSets);
      if (days < kAskFirstDay || now.difference(s.date).inHours < kAskRestHours) {
        again.addAll(mine.keys);
        continue;
      }
      for (final MapEntry(key: m, value: n) in mine.entries) {
        final last = soreAnswers.reversed.where((a) => a.muscle == m && !dayOf(a.at).isAfter(today)).firstOrNull;
        final since = last != null && last.at.isAfter(s.date);
        if (since && (dayOf(last.at) == today || last.value == Soreness.fresh)) continue;
        sets[m] = (sets[m] ?? 0) + n;
        ago[m] = math.min(ago[m] ?? days, days);
      }
    }
    final groups = <BodyGroup, List<String>>{};
    for (final m in sets.keys) {
      final g = BodyGroup.of(m);
      if (g == null || again.contains(m) || _soreSettled(m, today)) continue;
      (groups[g] ??= []).add(m);
    }
    if (groups.isEmpty) return null;
    double size(BodyGroup g) => groups[g]!.fold(0.0, (sum, m) => sum + sets[m]!);
    final order = groups.keys.toList()
      ..sort((a, b) {
        final by = size(b).compareTo(size(a));
        return by != 0 ? by : a.index.compareTo(b.index);
      });
    final shown = {for (final g in order.take(kAskGroups)) g: groups[g]!};
    final days = {for (final list in shown.values) for (final m in list) ago[m]!};
    return (groups: shown, daysAgo: days.length == 1 ? days.single : null);
  }

  DateTime Function() soreClock = DateTime.now;

  SoreAsk? get soreAskNow => soreAskAt(soreClock());

  void answerSoreness(Iterable<String> muscles, Soreness value, {DateTime? now}) {
    final at = now ?? DateTime.now();
    final day = dayOf(at);
    for (final m in muscles) {
      soreAnswers.removeWhere((a) => a.muscle == m && dayOf(a.at) == day);
      soreAnswers.add(SoreAnswer(muscle: m, at: at, value: value, off: _soreOff(m, value, at)));
      final mine = [for (final a in soreAnswers) if (a.muscle == m) a];
      for (final old in mine.take(math.max(0, mine.length - kAnswersKept))) {
        soreAnswers.remove(old);
      }
    }
    soreAnswers.sort((a, b) => a.at.compareTo(b.at));
    _soreSkips = 0;
    _soreQuiet = null;
    persistNow();
    syncSoreReminder();
    notifyListeners();
  }

  double _soreOff(String muscle, Soreness value, DateTime at) {
    final loads = muscleLoads(at)[muscle] ?? const <MuscleLoad>[];
    final last = loads.map((l) => l.at).fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    if (last == null) return 1;
    final hours = at.difference(last).inMinutes / 60;
    if (hours < kAskRestHours || hours > 96) return 1;
    final base = soreAnswerBefore(muscle, at);
    return answerOff(
        (factor) => recoveredFrom(muscleFatigueLeft(muscle, at, loads: loads, said: base, factor: factor)), value);
  }

  void _settle(Iterable<String> muscles) {
    final today = todayDate();
    if (_soreDay != today) _soreDone.clear();
    _soreDay = today;
    _soreDone.addAll(muscles);
  }

  void skipSoreness() {
    final ask = soreAskNow;
    if (ask == null) return;
    _settle(ask.groups.values.expand((m) => m));
    if (++_soreSkips >= SorenessState.soreQuietAfter) {
      _soreSkips = 0;
      _soreQuiet = shiftDays(todayDate(), SorenessState.soreQuietDays);
    }
    persistNow();
    syncSoreReminder();
    notifyListeners();
  }

  void writePain(List<String> muscles) {
    _settle(muscles);
    persistNow();
    final ex = [
      for (final s in sessions.reversed.take(12))
        for (final e in s.exercises)
          if (muscles.contains(e.primary) && exerciseById(e.id) != null) e.id,
    ].firstOrNull;
    openNoteEditor(kind: NoteKind.pain, exerciseId: ex ?? '');
  }

  void setSoreAsk(bool on) {
    soreAsk = on;
    _soreSkips = 0;
    _soreQuiet = null;
    persistNow();
    syncSoreReminder();
    notifyListeners();
  }

  bool get soreReminderOffered => soreAsk && (nudgesOn || trainReminderMin != null || waterReminderOn || bedReminderOn);

  void setSoreRemind(bool on) {
    soreRemind = on && soreReminderOffered;
    persistNow();
    syncSoreReminder();
    notifyListeners();
  }

  List<DateTime> soreNotes(DateTime now) => !soreRemind || !soreReminderOffered
      ? const []
      : [
          for (var i = 0; i <= kAskLastDay; i++)
            if (atClock(shiftDays(dayOf(now), i), soreNoteHour, 0) case final at when at.isAfter(now) && soreAskAt(at) != null) at,
        ];

  String? _soreSig;

  void syncSoreReminder() {
    if (_loading) return;
    final notes = soreNotes(DateTime.now());
    final sig = '$notes|${t.localeName}';
    if (sig == _soreSig || (_soreSig == null && notes.isEmpty && !soreRemind)) return;
    _soreSig = sig;
    SorenessReminder.instance.schedule(notes);
  }

  @override
  void finishSession({bool atLastSet = false}) {
    super.finishSession(atLastSet: atLastSet);
    syncSoreReminder();
  }

  @override
  Future<void> wellRemindersOnOpen() async {
    await super.wellRemindersOnOpen();
    syncSoreReminder();
  }
}
