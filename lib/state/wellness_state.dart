part of 'fit_state.dart';

mixin WellnessState on FitCore, StatsState, HealthState, ActivityState {
  final List<SleepEntry> sleepLog = [];
  final List<SleepEntry> napLog = [];
  final List<MoodEntry> moods = [];
  int sleepGoalMin = 8 * 60;
  final List<String> ownSleepTags = [];
  final List<String> ownMoodTags = [];
  DateTime? _heavyClosed;
  int _wellnessSeq = 0;

  void goWellness() => pushRoute('wellness');

  void loadWellness(Map<String, dynamic>? j) {
    List<Map<String, dynamic>> rows(String key) =>
        [for (final e in (j?[key] is List ? j![key] as List : const [])) if (e is Map) e.cast<String, dynamic>()];
    _fileSleeps([...rows('sleep').map(SleepEntry.fromJson).nonNulls, ...rows('naps').map(SleepEntry.fromJson).nonNulls]);
    moods
      ..clear()
      ..addAll(rows('mood').map(MoodEntry.fromJson).nonNulls)
      ..sort((a, b) => a.date.compareTo(b.date));
    ownSleepTags
      ..clear()
      ..addAll((j?['tags'] is List ? j!['tags'] as List : const []).whereType<String>());
    ownMoodTags
      ..clear()
      ..addAll((j?['moodTags'] is List ? j!['moodTags'] as List : const []).whereType<String>().where(isOwnMoodTag));
    _heavyClosed = DateTime.tryParse('${j?['calm']}');
    sleepGoalMin = ((j?['goal'] as num?)?.toInt() ?? 8 * 60).clamp(4 * 60, 12 * 60);
  }

  Map<String, dynamic> wellnessJson() => {
        if (sleepGoalMin != 8 * 60) 'goal': sleepGoalMin,
        if (ownSleepTags.isNotEmpty) 'tags': [...ownSleepTags],
        if (ownMoodTags.isNotEmpty) 'moodTags': [...ownMoodTags],
        if (_heavyClosed != null) 'calm': HealthMetrics.dayKey(_heavyClosed!),
        if (sleepLog.isNotEmpty) 'sleep': [for (final e in sleepLog) e.toJson()],
        if (napLog.isNotEmpty) 'naps': [for (final e in napLog) e.toJson()],
        if (moods.isNotEmpty) 'mood': [for (final e in moods) e.toJson()],
      };

  void _wellnessChanged() {
    _persist();
    notifyListeners();
  }

  static int _dayNo(DateTime d) => d.year * 10000 + d.month * 100 + d.day;

  SleepEntry? sleepOn(DateTime day) => _remember(
      'sleepDays', () => {for (final e in sleepLog) _dayNo(e.day): e}, (sleepLog.length, sleepLog.lastOrNull))[_dayNo(day)];

  void _fileSleeps(Iterable<SleepEntry> all) {
    final (:mains, :others) = settleSleeps(all.toList());
    sleepLog
      ..clear()
      ..addAll(mains);
    napLog
      ..clear()
      ..addAll(others);
  }

  List<SleepEntry> get allSleeps => [...sleepLog, ...napLog];

  void putSleepsBack(List<SleepEntry> before) {
    _fileSleeps(before);
    _wellnessChanged();
  }

  List<SleepEntry> sleepsOfDay(DateTime day) => _remember('sleepsOfDay', () {
        final out = <int, List<SleepEntry>>{};
        for (final e in allSleeps) {
          (out[_dayNo(e.day)] ??= []).add(e);
        }
        return out;
      }, (sleepLog.length, sleepLog.lastOrNull, napLog.length, napLog.lastOrNull))[_dayNo(day)] ??
      const [];

  List<SleepEntry> napsOn(DateTime day) {
    if (napLog.isEmpty) return const [];
    final key = _dayNo(day);
    return [for (final e in napLog) if (_dayNo(e.day) == key) e];
  }

  DaySleep daySleepOn(DateTime day) => daySleep(main: sleepOn(day), others: napsOn(day), phone: phoneSleepOn(day));

  double? sleepHoursOn(DateTime day) => daySleepOn(day).hours;

  String addSleepTag(String name) {
    final tag = tagWord(name);
    if (tag.isEmpty) return '';
    if (oldSleepTagLike(tag) case final old?) return old;
    for (final x in ownSleepTags) {
      if (x.toLowerCase() == tag.toLowerCase()) return x;
    }
    final own = kSleepTags.contains(tag) ? tag[0].toUpperCase() + tag.substring(1) : tag;
    ownSleepTags.add(own);
    _wellnessChanged();
    return own;
  }

  String addMoodTag(String name) {
    final word = tagWord(name);
    if (word.isEmpty) return '';
    final tag = '$kOwnTag$word';
    for (final x in ownMoodTags) {
      if (x.toLowerCase() == tag.toLowerCase()) return x;
    }
    ownMoodTags.add(tag);
    _wellnessChanged();
    return tag;
  }

  void removeMoodTag(String tag) {
    ownMoodTags.remove(tag);
    _wellnessChanged();
  }

  bool get lowToday => (moodOn(todayDate())?.value ?? 5) <= 2;

  bool get heavyDays {
    final closed = _heavyClosed;
    if (closed != null && daysBetween(closed, todayDate()) < 14) return false;
    return manyHeavyDays(moods, todayDate());
  }

  void closeHeavyDays() {
    _heavyClosed = todayDate();
    _wellnessChanged();
  }

  void removeSleepTag(String tag) {
    ownSleepTags.remove(tag);
    _wellnessChanged();
  }

  SleepGlance? get sleepSummary {
    final today = todayDate();
    final hours = [for (var i = 0; i < 7; i++) ?sleepHoursOn(shiftDays(today, -i))];
    return sleepGlance(hours: hours, beds: [
      for (var i = 6; i >= 0; i--)
        ?(sleepOn(shiftDays(today, -i))?.bed ?? phoneNightTimes(shiftDays(today, -i))?.from),
    ], goalMin: sleepGoalMin);
  }

  List<SleepEntry> clashesWith(DateTime bed, DateTime wake, {SleepEntry? except}) =>
      sleepClashes(allSleeps, bed, wake, except: except?.id);

  SleepEntry addNap(DateTime day, int minutes, {SleepEntry? replacing}) {
    final end = DateTime(day.year, day.month, day.day);
    final nap = SleepEntry(id: replacing?.id ?? _sleepId, bed: end.subtract(Duration(minutes: minutes)), wake: end, nap: true, timed: false);
    _fileSleeps([for (final e in allSleeps) if (e.id != nap.id) e, nap]);
    _wellnessChanged();
    return nap;
  }

  bool saveSecondSleep({required DateTime bed, required DateTime wake, SleepEntry? replacing}) {
    final minutes = wake.difference(bed).inMinutes;
    if (minutes <= 0 || minutes > 24 * 60) return false;
    _fileSleeps([
      for (final e in allSleeps) if (e.id != replacing?.id) e,
      SleepEntry(
          id: replacing?.id ?? _sleepId,
          bed: bed,
          wake: wake,
          quality: replacing?.quality,
          note: replacing?.note ?? '',
          tags: replacing?.tags ?? const [],
          nap: minutes < kLongSleepMin),
    ]);
    _wellnessChanged();
    return true;
  }

  bool joinSleeps(SleepEntry keep, List<SleepEntry> parts) {
    final whole = joinedSpan([for (final e in [keep, ...parts]) spanOf(e)]);
    final minutes = whole.to.difference(whole.from).inMinutes;
    if (minutes > 24 * 60) return false;
    final gone = {keep.id, for (final e in parts) e.id};
    _fileSleeps([
      for (final e in allSleeps) if (!gone.contains(e.id)) e,
      SleepEntry(
          id: keep.id,
          bed: whole.from,
          wake: whole.to,
          quality: keep.quality,
          note: keep.note,
          tags: keep.tags,
          nap: keep.nap && minutes < kLongSleepMin),
    ]);
    _wellnessChanged();
    return true;
  }

  String get _sleepId => 's${DateTime.now().microsecondsSinceEpoch}-${_wellnessSeq++}';

  bool saveSleep({required DateTime bed, required DateTime wake, int? quality, String note = '', List<String>? tags, SleepEntry? replacing}) {
    final minutes = wake.difference(bed).inMinutes;
    if (minutes <= 0 || minutes > 24 * 60) return false;
    final entry = SleepEntry(
      id: replacing?.id ?? _sleepId,
      bed: bed,
      wake: wake,
      quality: quality,
      note: note.trim(),
      tags: tags ?? replacing?.tags ?? const [],
    );
    final old = replacing == null ? sleepOn(entry.day) : null;
    _fileSleeps([for (final e in allSleeps) if (e.id != entry.id && e.id != old?.id) e, entry]);
    _wellnessChanged();
    return true;
  }

  void deleteSleep(SleepEntry e) {
    _fileSleeps([for (final x in allSleeps) if (x.id != e.id) x]);
    _wellnessChanged();
  }

  void restoreSleep(SleepEntry e) {
    final clash = {for (final x in e.timed ? clashesWith(e.bed, e.wake) : const <SleepEntry>[]) x.id};
    _fileSleeps([for (final x in allSleeps) if (x.id != e.id && !clash.contains(x.id)) x, e]);
    _wellnessChanged();
  }

  void setSleepGoal(int minutes) {
    sleepGoalMin = minutes.clamp(4 * 60, 12 * 60);
    _wellnessChanged();
  }

  MoodEntry? moodOn(DateTime day) => _remember(
      'moodDays', () => {for (final e in moods) _dayNo(e.day): e}, (moods.length, moods.lastOrNull))[_dayNo(day)];

  void saveMood(int value, {DateTime? date, List<String>? tags, String? note}) {
    final when = date ?? DateTime.now();
    final old = moodOn(dayOf(when));
    moods
      ..removeWhere((e) => e.day == dayOf(when))
      ..add(MoodEntry(
        id: old?.id ?? 'm${DateTime.now().microsecondsSinceEpoch}-${_wellnessSeq++}',
        date: old?.date ?? when,
        value: value.clamp(1, 5),
        tags: tags ?? old?.tags ?? const [],
        note: (note ?? old?.note ?? '').trim(),
      ))
      ..sort((a, b) => a.date.compareTo(b.date));
    _wellnessChanged();
  }

  void deleteMood(MoodEntry e) {
    moods.removeWhere((x) => x.id == e.id);
    _wellnessChanged();
  }

  void restoreMood(MoodEntry e) {
    moods
      ..removeWhere((x) => x.id == e.id || x.day == e.day)
      ..add(e)
      ..sort((a, b) => a.date.compareTo(b.date));
    _wellnessChanged();
  }

  double? averageSleep(int days, {DateTime? until}) {
    final end = until ?? todayDate();
    final all = [for (var i = 0; i < days; i++) ?sleepHoursOn(shiftDays(end, -i))];
    return all.isEmpty ? null : all.reduce((a, b) => a + b) / all.length;
  }

  double? averageMood(int days, {DateTime? until}) {
    final end = until ?? todayDate();
    final all = [for (var i = 0; i < days; i++) ?moodOn(shiftDays(end, -i))?.value];
    return all.isEmpty ? null : all.reduce((a, b) => a + b) / all.length;
  }

  bool _hardDay(LoggedSession s) =>
      !s.deload &&
      s.exercises.any((e) =>
          (_works(e) && e.workingSets.isNotEmpty) || kRunIds.contains(e.id) || (kSportMets[e.id] ?? 0) >= 5);

  int get hardDaysInARow => _remember('hardRow', () {
        final days = {for (final s in sessions) if (_hardDay(s)) s.dayKey};
        var n = 0;
        var day = todayDate();
        if (!days.contains(day)) day = shiftDays(day, -1);
        while (days.contains(day)) {
          n++;
          day = shiftDays(day, -1);
        }
        return n;
      }, todayDate());
}
