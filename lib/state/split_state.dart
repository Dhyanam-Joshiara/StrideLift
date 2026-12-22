part of 'fit_state.dart';

mixin SplitState on FitCore {
  String splitId = '';
  final Map<int, SplitDay> splitWeek = {};
  DateTime? _pickedOn;
  SplitDay? _picked;

  void goSplit() => pushRoute('split');

  SplitDay? get dayPick => _pickedOn == todayDate() ? _picked : null;

  SplitDay? get todaySplit => dayPick ?? (splitId.isEmpty ? null : splitWeek[todayDate().weekday] ?? SplitDay.rest);

  SplitDay? splitOn(DateTime day) => daysBetween(day, todayDate()) == 0
      ? todaySplit
      : splitId.isEmpty
          ? null
          : splitWeek[day.weekday] ?? SplitDay.rest;

  void pickToday(SplitDay? day) {
    _picked = day;
    _pickedOn = day == null ? null : todayDate();
    _splitChanged();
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

  Map<String, dynamic>? splitJson() => splitId.isEmpty && dayPick == null
      ? null
      : {
          'id': splitId,
          if (splitWeek.isNotEmpty) 'w': splitWeek.map((k, v) => MapEntry('$k', v.toJson())),
          if (dayPick != null) ...{'on': _pickedOn!.toIso8601String(), 'day': _picked!.toJson()},
        };

  void loadSplit(Object? raw) {
    splitId = '';
    splitWeek.clear();
    _picked = null;
    _pickedOn = null;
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
    final on = DateTime.tryParse('${raw['on']}');
    if (on != null && raw['day'] is Map) {
      _pickedOn = DateTime(on.year, on.month, on.day);
      _picked = SplitDay.fromJson(raw['day']);
    }
  }
}
