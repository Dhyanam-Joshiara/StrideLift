part of 'fit_state.dart';

mixin StreakState on FitCore, StatsState, SettingsState {
  static const streakKinds = ['weeks', 'days', 'goal'];
  static const restPassCaps = [1, 2, 0];
  static const excusedReasons = ['sick', 'travel', 'injury'];

  bool streakWeeks = true;
  final List<({DateTime from, int cap})> restPassLog = [];
  String weekSeen = '';

  String get streakKind => streakWeeks ? 'weeks' : (streakByGoal ? 'goal' : 'days');

  int get restPassCap => restPassLog.isEmpty ? 1 : restPassLog.last.cap;

  void setStreakKind(String kind) {
    if (!streakKinds.contains(kind) || kind == streakKind) return;
    streakWeeks = kind == 'weeks';
    if (!streakWeeks) streakByGoal = kind == 'goal';
    _persist();
    _refreshWidgets();
    refreshAwards();
    notifyListeners();
  }

  void setRestPassCap(int cap) {
    if (!restPassCaps.contains(cap) || cap == restPassCap) return;
    final from = weekStartDate;
    restPassLog
      ..removeWhere((e) => !e.from.isBefore(from))
      ..add((from: from, cap: cap));
    _persist();
    _refreshWidgets();
    notifyListeners();
  }

  int _capOn(DateTime week) {
    var cap = 1;
    for (final e in restPassLog) {
      if (!weekStartOf(e.from).isAfter(week)) cap = e.cap;
    }
    return cap;
  }

  WeekStreak get weekStreak {
    final today = todayDate();
    return _remember('weekStreak', () {
      final trained = <DateTime>{
        for (final d in {..._byDay.keys, ..._checkinDays})
          if (!d.isAfter(today)) weekStartOf(d),
      };
      final excused = {for (final d in excusedDays) weekStartOf(d)};
      return computeWeekStreak(trained: trained, excused: excused, current: weekStartDate, capOn: _capOn);
    }, (today, weekStartDay, Object.hashAll(restPassLog)));
  }

  Set<DateTime> get excusedDays => {
        for (final e in daysOff.entries)
          if (excusedReasons.contains(e.value))
            if (DateTime.tryParse(e.key) case final d?) dayOf(d),
      };

  Set<DateTime> get checkinDays => {..._checkinDays};

  int restPassCapOn(DateTime week) => _capOn(week);

  int get shownStreak => streakWeeks ? weekStreak.current : currentStreak;

  String get shownStreakText => streakWeeks ? t.weekStreakN(shownStreak) : t.streakDays(shownStreak);

  String streakUnit(int n) => streakWeeks ? t.weeksUnit(n) : t.daysUnit(n);

  void markWeekSeen() {
    final key = _dayId(weekStartDate);
    if (weekSeen == key) return;
    weekSeen = key;
    _persist();
    notifyListeners();
  }

  bool get weekUnseen => weekSeen != _dayId(weekStartDate);

  void loadStreak(Map<String, dynamic> data) {
    final kind = data['streakKind'];
    streakWeeks = kind is String ? kind == 'weeks' : data['onboarded'] != true;
    restPassLog
      ..clear()
      ..addAll([
        for (final e in data['restPasses'] is List ? data['restPasses'] as List : const [])
          if (e is List && e.length == 2 && e[0] is String && e[1] is num && DateTime.tryParse(e[0] as String) != null)
            (from: DateTime.parse(e[0] as String), cap: (e[1] as num).toInt().clamp(0, 2)),
      ]);
    weekSeen = data['weekSeen'] is String ? data['weekSeen'] as String : '';
  }

  Map<String, dynamic> streakJson() => {
        'streakKind': streakWeeks ? 'weeks' : 'days',
        if (restPassLog.isNotEmpty)
          'restPasses': [
            for (final e in restPassLog) [e.from.toIso8601String(), e.cap]
          ],
        if (weekSeen.isNotEmpty) 'weekSeen': weekSeen,
      };

  void resetStreak() {
    streakWeeks = true;
    restPassLog.clear();
    weekSeen = '';
  }
}
