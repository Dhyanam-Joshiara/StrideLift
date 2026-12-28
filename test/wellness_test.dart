import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/log_sport_sheet.dart';
import 'package:gymmane/screens/run_screen.dart';
import 'package:gymmane/screens/wellness_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/wellness.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final now = DateTime.now();
  DateTime day(int ago, [int hour = 0, int minute = 0]) => DateTime(now.year, now.month, now.day - ago, hour, minute);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setLanguage('en');
  });

  bool sleep(int ago, double hours, {int? quality}) => fit.saveSleep(
      bed: day(ago, 7).subtract(Duration(minutes: (hours * 60).round())), wake: day(ago, 7), quality: quality);

  LoggedSession lift(String id, String muscle, int ago, {int sets = 4}) => LoggedSession(
      now.subtract(Duration(days: ago, hours: 1)), 3600, [LoggedExercise(id, id, muscle, [for (var i = 0; i < sets; i++) LoggedSet(8, 60)])]);

  test('sleep crossing midnight counts for the day you wake up', () {
    expect(fit.saveSleep(bed: day(1, 23, 30), wake: day(0, 7)), isTrue);
    expect(fit.sleepHoursOn(now), 7.5);
    expect(fit.sleepHoursOn(day(1)), isNull);
  });

  test('impossible nights are refused', () {
    expect(fit.saveSleep(bed: day(0, 8), wake: day(0, 7)), isFalse);
    expect(fit.saveSleep(bed: day(2, 7), wake: day(0, 7)), isFalse);
    expect(fit.sleepLog, isEmpty);
  });

  test('one night and one mood per day, edits replace', () {
    sleep(0, 6);
    sleep(0, 8);
    fit.saveMood(2);
    fit.saveMood(4, tags: ['calm']);
    fit.saveMood(5);
    expect(fit.sleepLog.single.hours, 8);
    expect(fit.moods.single.value, 5);
    expect(fit.moods.single.tags, ['calm']);
  });

  test('sleep from Health Connect fills days that were not logged by hand', () {
    fit.healthByDay[HealthMetric.sleep] = {HealthMetrics.dayKey(now): [390], HealthMetrics.dayKey(day(1)): [300]};
    sleep(0, 8);
    expect(fit.sleepHoursOn(now), 8);
    expect(fit.sleepHoursOn(day(1)), 5);
    expect(fit.averageSleep(7), 6.5);
  });

  test('sleep and mood survive a backup and damaged rows are ignored', () {
    sleep(0, 8, quality: 4);
    fit.saveMood(3, tags: ['sore'], note: 'long day');
    final raw = fit.exportJson();
    fit.resetAllData();
    expect(fit.sleepLog, isEmpty);
    expect(fit.importJson(raw), isTrue);
    expect(fit.sleepLog.single.quality, 4);
    expect(fit.moods.single.note, 'long day');
    fit.loadWellness({
      'sleep': [{'id': 'x', 'b': 'no', 'w': 'no'}, 3],
      'mood': [{'id': 'y', 'd': day(0).toIso8601String(), 'v': 99, 't': ['zzz']}],
    });
    expect(fit.sleepLog, isEmpty);
    expect(fit.moods.single.value, 5);
    expect(fit.moods.single.tags, isEmpty);
  });

  group('advice', () {
    test('says nothing on an empty app', () => expect(fit.ready, isNull));

    test('good sleep and fresh muscles mean go', () {
      fit.sessions.add(lift('bench', 'chest', 6));
      sleep(0, 8);
      expect(fit.ready!.level, ReadyLevel.go);
      expect(fit.ready!.reasons.map((r) => r.why), contains(ReadyWhy.slept));
    });

    test('short sleep lightens, short sleep and low mood rest', () {
      sleep(0, 5);
      expect(fit.ready!.level, ReadyLevel.easy);
      fit.saveMood(1);
      expect(fit.ready!.level, ReadyLevel.rest);
    });

    test('seven days in a row ask for rest', () {
      for (var i = 0; i < 7; i++) {
        fit.sessions.add(lift('bench', 'chest', i, sets: 1));
      }
      expect(fit.hardDaysInARow, greaterThanOrEqualTo(6));
      expect(fit.ready!.level, ReadyLevel.rest);
    });

    test('after pull day a long run moves leg day away', () {
      fit.sessions.add(lift('row', 'back', 2));
      expect(fit.suggestedFocus.muscles, contains('quads'));
      fit.logActivity('outdoor-run', end: now.subtract(const Duration(hours: 1)), sec: 7200, km: 21);
      expect(fit.enduranceLegLoad(), greaterThan(0.5));
      expect(fit.suggestedFocus.muscles, isNot(contains('quads')));
    });

    test('weekly running is compared with the usual', () {
      for (final ago in [10, 17, 24, 31]) {
        fit.logActivity('outdoor-run', end: day(ago, 9), sec: 3600, km: 10);
      }
      expect(fit.runWeek!.usual, 10);
      fit.logActivity('outdoor-run', end: day(1, 9), sec: 7200, km: 20);
      expect(fit.runWeek!.done, 20);
      expect(fit.ready!.reasons.map((r) => r.why), contains(ReadyWhy.runLimit));
    });
  });

  test('the page asks for what is missing, sleep before noon', () {
    expect(asksSleepFirst(night: true, mood: false, hour: 7), isFalse);
    expect(asksSleepFirst(night: true, mood: true, hour: 7), isFalse);
    expect(asksSleepFirst(night: false, mood: false, hour: 7), isTrue);
    expect(asksSleepFirst(night: false, mood: false, hour: 20), isFalse);
    expect(asksSleepFirst(night: false, mood: true, hour: 20), isTrue);
  });

  for (final (name, size, scale) in [
    ('small phone', const Size(320, 568), 1.0),
    ('phone', const Size(393, 852), 1.0),
    ('large text', const Size(360, 740), 1.5),
  ]) {
    testWidgets('new screens fit on a $name', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.sessions.add(lift('bench', 'chest', 3));
      for (var i = 0; i < 14; i++) {
        sleep(i, 6 + i % 4, quality: 3);
      }
      fit.saveMood(4, tags: ['calm']);
      fit.goHome();
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 2));
      expect(tester.takeException(), isNull);
      for (final (go, type) in [(fit.goWellness, WellnessScreen), (fit.goRun, RunScreen)]) {
        go();
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(type), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
      await Scrollable.ensureVisible(tester.element(find.text(t.runLogSport)), alignment: 0.5);
      await tester.pump(const Duration(seconds: 1));
      await tester.tap(find.text(t.runLogSport));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(LogSportSheet), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
