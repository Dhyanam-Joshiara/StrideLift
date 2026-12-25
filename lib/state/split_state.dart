part of 'fit_state.dart';

mixin SplitState on FitCore {
  String splitId = '';
  final Map<int, SplitDay> splitWeek = {};
  final Map<DateTime, SplitDay> splitDates = {};

  static const _keepDates = 14;

  void goSplit() => pushRoute('split');

  SplitDay? get dayPick => dayPickOn(todayDate());

  SplitDay? dayPickOn(DateTime day) => splitDates[dayOf(day)];

  SplitDay? get todaySplit => splitOn(todayDate());

  SplitDay? weekPlanOn(DateTime day) => splitId.isEmpty ? null : splitWeek[day.weekday] ?? SplitDay.rest;

  SplitDay? splitOn(DateTime day) => splitDates[dayOf(day)] ?? _plannedOn(day);

  SplitDay? _runSplitOn(DateTime day);

  SplitDay? _plannedOn(DateTime day) {
    final week = weekPlanOn(day), run = _runSplitOn(day);
    return week == null || run == null
        ? week ?? run
        : SplitDay(muscles: week.muscles.isEmpty ? run.muscles : week.muscles, sports: {...week.sports, ...run.sports}.toList());
  }

  void pickToday(SplitDay? day) => pickDay(todayDate(), day);

  void pickDay(DateTime date, SplitDay? day) {
    _setDate(date, day);
    _splitChanged();
  }

  void _setDate(DateTime date, SplitDay? day) {
    final key = dayOf(date);
    day == null || (day == _plannedOn(key) && !_routineRules(key)) ? splitDates.remove(key) : splitDates[key] = day;
  }

  bool _routineRules(DateTime day);

  void stopSplit() {
    splitId = '';
    splitWeek.clear();
    clearHandDates();
    _splitChanged();
  }

  void clearHandDates() {
    final today = todayDate();
    final key = today.toIso8601String().substring(0, 10);
    splitDates.removeWhere((d, _) => !d.isBefore(today));
    planMoves.removeWhere((d, _) => d.compareTo(key) >= 0);
  }

  void useSplit(String id) {
    final preset = kSplitPresets[id];
    splitId = preset == null ? '' : id;
    splitWeek
      ..clear()
      ..addAll(preset ?? const {});
    _splitChanged();
  }

  void setSplitDay(int weekday, SplitDay day) {
    if (weekday < 1 || weekday > 7) return;
    day.isRest ? splitWeek.remove(weekday) : splitWeek[weekday] = day;
    splitId = splitWeek.isEmpty
        ? ''
        : kSplitPresets.entries.where((p) => mapEquals(p.value, splitWeek)).firstOrNull?.key ?? 'custom';
    _splitChanged();
  }

  void _planChanged();

  void _splitChanged() {
    _persist();
    _planChanged();
    notifyListeners();
  }

  Map<String, dynamic>? splitJson() {
    final from = shiftDays(todayDate(), -_keepDates);
    final dates = {
      for (final e in splitDates.entries)
        if (!e.key.isBefore(from)) e.key.toIso8601String().substring(0, 10): e.value.toJson(),
    };
    return splitId.isEmpty && dates.isEmpty
        ? null
        : {
            'id': splitId,
            if (splitWeek.isNotEmpty) 'w': splitWeek.map((k, v) => MapEntry('$k', v.toJson())),
            if (dates.isNotEmpty) 'dates': dates,
          };
  }

  void loadSplit(Object? raw) {
    splitId = '';
    splitWeek.clear();
    splitDates.clear();
    if (raw is! Map) return;
    final week = raw['w'];
    if (week is Map) {
      for (final e in week.entries) {
        final day = int.tryParse('${e.key}');
        final plan = SplitDay.fromJson(e.value);
        if (day != null && day >= 1 && day <= 7 && !plan.isRest) splitWeek[day] = plan;
      }
    }
    final id = raw['id'];
    if (splitWeek.isNotEmpty) splitId = id is String && kSplitPresets.containsKey(id) ? id : 'custom';
    void read(Object? on, Object? day) {
      final date = DateTime.tryParse('$on');
      if (date != null && day is Map) splitDates[dayOf(date)] = SplitDay.fromJson(day);
    }

    read(raw['on'], raw['day']);
    final dates = raw['dates'];
    if (dates is Map) dates.forEach(read);
  }
}
