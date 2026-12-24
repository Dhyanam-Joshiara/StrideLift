part of 'fit_state.dart';

const kEveningHour = 19;

mixin EveningState on FitCore, StatsState, WellnessState, NutritionState, CareState {
  bool eveningRemind = false;
  int eveningMin = 20 * 60 + 30;
  DateTime? _eveningClosed;
  String? _eveningSig;

  void goEvening() => pushRoute('evening');

  bool isEvening(DateTime now) => !now.isBefore(atClock(dayOf(now), kEveningHour, 0));

  bool eveningDue(DateTime now) =>
      onboarded && isEvening(now) && _eveningClosed != dayOf(now) && (sessions.isNotEmpty || moods.isNotEmpty || sleepLog.isNotEmpty || foodLog.isNotEmpty || waterLog.isNotEmpty);

  void closeEvening([DateTime? now]) {
    _eveningClosed = dayOf(now ?? DateTime.now());
    _eveningChanged();
  }

  void setEveningRemind(bool on) {
    eveningRemind = on;
    if (on) RestAlarm.instance.ensurePermission();
    _eveningChanged();
  }

  void setEveningMin(int minute) {
    eveningMin = minute.clamp(17 * 60, 24 * 60 - 1);
    _eveningChanged();
  }

  void _eveningChanged() {
    _persist();
    syncEveningReminder();
    notifyListeners();
  }

  List<DateTime> eveningNotes(DateTime now) => !eveningRemind
      ? const []
      : [
          for (var i = 0; i < EveningReminder.slots; i++)
            if (shiftDays(dayOf(now), i) case final day when day != _eveningClosed)
              if (atClock(day, eveningMin ~/ 60, eveningMin % 60) case final at when at.isAfter(now)) at,
        ];

  void syncEveningReminder() {
    if (_loading) return;
    final notes = eveningNotes(DateTime.now());
    final sig = '$notes|${t.localeName}';
    if (sig == _eveningSig || (_eveningSig == null && notes.isEmpty)) return;
    _eveningSig = sig;
    EveningReminder.instance.schedule(notes);
  }

  @override
  Future<void> wellRemindersOnOpen() async {
    await super.wellRemindersOnOpen();
    syncEveningReminder();
  }

  Map<String, dynamic>? eveningJson() {
    final out = {
      if (eveningRemind) 'remind': true,
      if (eveningMin != 20 * 60 + 30) 'at': eveningMin,
      'done': ?_eveningClosed?.toIso8601String().substring(0, 10),
    };
    return out.isEmpty ? null : out;
  }

  void loadEvening(Object? raw) {
    final j = raw is Map ? raw : const {};
    eveningRemind = j['remind'] == true;
    eveningMin = j['at'] is num ? (j['at'] as num).toInt().clamp(17 * 60, 24 * 60 - 1) : 20 * 60 + 30;
    _eveningClosed = DateTime.tryParse('${j['done']}');
  }
}
