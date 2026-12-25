import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/soreness.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/evening_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  DateTime at(int hour, {int ago = 0}) => atClock(shiftDays(todayDate(), -ago), hour, 0);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    EveningReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.gamification = false;
  });

  void bench(int ago) => fit.sessions.add(LoggedSession(
      at(9, ago: ago), 3600, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [for (var i = 0; i < 4; i++) LoggedSet(8, 60)])]));

  HomeExtraKind? kind(int hour) => fit.homeExtra(at(hour))?.kind;

  test('an empty app shows no extra card at any hour', () {
    for (var h = 0; h < 24; h++) {
      expect(kind(h), isNull);
    }
  });

  test('the evening row comes at 7 pm and goes when the day is closed', () {
    fit.saveMood(4);
    expect(kind(18), isNull);
    expect(kind(19), HomeExtraKind.evening);
    expect(kind(23), HomeExtraKind.evening);
    fit.closeEvening(at(20));
    expect(kind(21), isNull);
    expect(fit.homeExtra(at(20, ago: -1))?.kind, HomeExtraKind.evening);
  });

  test('a later day start keeps the evening open after midnight', () {
    fit.saveMood(4);
    dayCutoffHour = 4;
    final day = DateTime(2026, 5, 4);
    expect(fit.isEvening(DateTime(2026, 5, 5, 1)), isTrue);
    expect(fit.isEvening(DateTime(2026, 5, 5, 5)), isFalse);
    expect(fit.isEvening(atClock(day, 19, 0)), isTrue);
    dayCutoffHour = 0;
  });

  test('the recovery question comes before the evening row, the evening row before a race', () {
    bench(1);
    fit.races.add(GoalRace('r', name: 'City run', date: shiftDays(todayDate(), 20), km: 10));
    expect(kind(12), HomeExtraKind.recovery);
    expect(kind(20), HomeExtraKind.recovery);
    fit.answerSoreness(['chest', 'triceps', 'shoulders'], Soreness.little, now: at(12));
    expect(kind(20), HomeExtraKind.evening);
    expect(kind(12), HomeExtraKind.race);
  });

  test('missions come after the evening row and wait for a new photo', () {
    fit.gamification = true;
    for (var ago = 3; ago < 25; ago += 3) {
      bench(ago);
    }
    fit.persistNow();
    fit.notifyListeners();
    expect(fit.missionCardDue, isTrue);
    expect(kind(12), HomeExtraKind.missions);
    expect(kind(20), HomeExtraKind.evening);
    fit.closeEvening(at(20));
    expect(kind(20), HomeExtraKind.missions);
    fit.hideMissions();
    expect(kind(12), HomeExtraKind.challenge);
    fit.hideChallengeCard();
    expect(kind(12), isNull);
  });

  test('race day is always shown', () {
    bench(1);
    fit.races.add(GoalRace('r', name: 'City run', date: todayDate(), km: 10));
    expect(kind(12), HomeExtraKind.raceDay);
    fit.nudgeAsked = false;
    expect(kind(12), HomeExtraKind.raceDay);
  });

  test('while the app asks about reminders only the evening minute goes first', () {
    bench(1);
    fit.nudgeAsked = false;
    expect(kind(12), HomeExtraKind.reminders);
    expect(kind(20), HomeExtraKind.evening);
    fit.closeEvening(at(20));
    expect(kind(20), HomeExtraKind.reminders);
  });

  test('the evening settings are saved, restored and cleared', () {
    fit.setEveningRemind(true);
    fit.setEveningMin(21 * 60);
    fit.closeEvening();
    final raw = fit.exportJson();
    fit.resetAllData();
    expect(fit.eveningRemind, isFalse);
    expect(fit.importJson(raw), isTrue);
    expect(fit.eveningRemind, isTrue);
    expect(fit.eveningMin, 21 * 60);
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.saveMood(3);
    expect(kind(20), isNull);
    fit.loadEvening('nonsense');
    expect(fit.eveningRemind, isFalse);
  });

  test('the reminder skips a day that is closed', () {
    fit.setEveningRemind(true);
    expect(fit.eveningNotes(at(12)).length, EveningReminder.slots);
    fit.closeEvening(at(12));
    expect(fit.eveningNotes(at(12)).length, EveningReminder.slots - 1);
    fit.setEveningRemind(false);
    expect(fit.eveningNotes(at(12)), isEmpty);
  });
}
