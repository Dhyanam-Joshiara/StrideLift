part of 'fit_state.dart';

enum CoachLoad { rest, light, ready }

enum CoachReason { shortSleep, badNight, goodSleep, sleptFor, sleptBroken, lowMood, tiredMuscles, freshMuscles, longStreak, bigLegs, runBuild, runLimit, runJump, hardWeek }

mixin WellnessState on FitCore, StatsState, HealthState, ActivityState {
  final List<SleepEntry> sleepLog = [];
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
    sleepLog
      ..clear()
      ..addAll(rows('sleep').map(SleepEntry.fromJson).nonNulls)
      ..sort((a, b) => a.wake.compareTo(b.wake));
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
        if (moods.isNotEmpty) 'mood': [for (final e in moods) e.toJson()],
      };

  void _wellnessChanged() {
    _persist();
    notifyListeners();
  }

  SleepEntry? sleepOn(DateTime day) =>
      sleepLog.where((e) => e.day == DateTime(day.year, day.month, day.day)).lastOrNull;

  double? sleepHoursOn(DateTime day) =>
      sleepOn(day)?.hours ?? healthByDay[HealthMetric.sleep]?[HealthMetrics.dayKey(day)]?.firstOrNull;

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
    final from = shiftDays(today, -6);
    return sleepGlance(hours: hours, beds: [for (final e in sleepLog) if (!e.day.isBefore(from) && !e.day.isAfter(today)) e.bed], goalMin: sleepGoalMin);
  }

  bool saveSleep({required DateTime bed, required DateTime wake, int? quality, String note = '', List<String>? tags, SleepEntry? replacing}) {
    final minutes = wake.difference(bed).inMinutes;
    if (minutes <= 0 || minutes > 24 * 60) return false;
    final entry = SleepEntry(
      id: replacing?.id ?? 's${DateTime.now().microsecondsSinceEpoch}-${_wellnessSeq++}',
      bed: bed,
      wake: wake,
      quality: quality,
      note: note.trim(),
      tags: tags ?? replacing?.tags ?? const [],
    );
    sleepLog
      ..removeWhere((e) => e.id == entry.id || e.day == entry.day)
      ..add(entry)
      ..sort((a, b) => a.wake.compareTo(b.wake));
    _wellnessChanged();
    return true;
  }

  void deleteSleep(SleepEntry e) {
    sleepLog.removeWhere((x) => x.id == e.id);
    _wellnessChanged();
  }

  void restoreSleep(SleepEntry e) {
    sleepLog
      ..removeWhere((x) => x.id == e.id || x.day == e.day)
      ..add(e)
      ..sort((a, b) => a.wake.compareTo(b.wake));
    _wellnessChanged();
  }

  void setSleepGoal(int minutes) {
    sleepGoalMin = minutes.clamp(4 * 60, 12 * 60);
    _wellnessChanged();
  }

  MoodEntry? moodOn(DateTime day) =>
      moods.where((e) => e.day == DateTime(day.year, day.month, day.day)).lastOrNull;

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

  int get trainingDaysInARow {
    final days = {for (final s in sessions) s.dayKey};
    var n = 0;
    var day = todayDate();
    if (!days.contains(day)) day = shiftDays(day, -1);
    while (days.contains(day)) {
      n++;
      day = shiftDays(day, -1);
    }
    return n;
  }

  ({CoachLoad load, List<CoachReason> reasons})? get coach {
    final now = todayDate();
    final sleep = sleepHoursOn(now);
    final mood = moodOn(now)?.value;
    if (sessions.isEmpty && sleep == null && mood == null) return null;
    final recovery = overallRecovery();
    final run = runWeek;
    final row = trainingDaysInARow;
    final night = sleepOn(now);
    final short = sleep != null && sleep < 6;
    final rough = night?.rough ?? false;
    final long = sleep != null && sleep >= 7 && !rough;
    final low = mood != null && mood <= 2;
    final hard = trainingForm?.zone == FormZone.tooHard;
    final reasons = <CoachReason>[
      if (short) CoachReason.shortSleep,
      if (rough && !short) CoachReason.badNight,
      if (low) CoachReason.lowMood,
      if (row >= 6) CoachReason.longStreak,
      if (hard) CoachReason.hardWeek,
      if (recovery < 60) CoachReason.tiredMuscles,
      if (enduranceLegLoad() >= 0.4) CoachReason.bigLegs,
      if (run != null && run.usual > 0 && run.done > run.cap) CoachReason.runLimit,
      if (runJumpAhead != null || ranFarLately) CoachReason.runJump,
      if (long && (night?.praised ?? false)) CoachReason.goodSleep,
      if (long && !(night?.praised ?? false)) (night?.calm ?? true) ? CoachReason.sleptFor : CoachReason.sleptBroken,
      if (sessions.isNotEmpty && recovery >= 80) CoachReason.freshMuscles,
      if (run != null && run.usual > 0 && run.done < run.usual) CoachReason.runBuild,
    ];
    final load = row >= 6 || recovery < 40 || ((short || rough) && low) || (sleep != null && sleep < 4)
        ? CoachLoad.rest
        : short || rough || low || hard || recovery < 60
            ? CoachLoad.light
            : CoachLoad.ready;
    return (load: load, reasons: reasons.take(3).toList());
  }
}
