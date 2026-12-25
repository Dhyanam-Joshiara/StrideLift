import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/screens/split_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/split_names.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
  });

  final today = todayDate().weekday;

  test('every preset uses real muscles and sports', () {
    final muscles = {for (final m in kMuscles) m.id};
    final ids = {for (final e in kExercises) e.id};
    for (final p in kSplitPresets.entries) {
      expect(p.value.keys.every((d) => d >= 1 && d <= 7), isTrue, reason: p.key);
      for (final d in p.value.values) {
        expect(d.isRest, isFalse);
        expect(muscles, containsAll(d.muscles), reason: p.key);
        expect(ids, containsAll(d.sports), reason: p.key);
      }
    }
    expect(kMuscleSets.values.every(muscles.containsAll), isTrue);
  });

  test('with no split the app keeps suggesting', () {
    expect(fit.todaySplit, isNull);
    expect(fit.suggestedFocus.muscles, isNotEmpty);
    expect(fit.toJson().containsKey('split'), isFalse);
  });

  test('the split decides the day, and today can differ without touching the week', () {
    fit.useSplit('ul');
    fit.setSplitDay(today, const SplitDay(muscles: ['chest', 'triceps']));
    expect(fit.splitId, 'custom');
    expect(fit.suggestedFocus.muscles, ['chest', 'triceps']);
    fit.pickToday(const SplitDay(muscles: ['back'], sports: ['badminton']));
    expect(fit.suggestedFocus.muscles, ['back']);
    expect(fit.splitWeek[today]!.muscles, ['chest', 'triceps']);
    fit.pickToday(null);
    expect(fit.suggestedFocus.muscles, ['chest', 'triceps']);
  });

  test('editing a day back to the preset names the preset again', () {
    fit.useSplit('ppl6');
    final push = fit.splitWeek[1]!;
    fit.setSplitDay(1, SplitDay.rest);
    expect(fit.splitId, 'custom');
    fit.setSplitDay(1, push);
    expect(fit.splitId, 'ppl6');
    for (var d = 1; d <= 7; d++) {
      fit.setSplitDay(d, SplitDay.rest);
    }
    expect((fit.splitId, fit.todaySplit), ('', null));
  });

  test('split and pick survive a restart and a backup, bad data does not crash', () {
    fit.useSplit('mix');
    fit.pickToday(const SplitDay(sports: ['surfing']));
    fit.persistNow();
    final saved = fit.toJson();
    fit.loadSplit(null);
    fit.loadFromStore();
    expect((fit.splitId, fit.splitWeek.length), ('mix', 6));
    expect(fit.dayPick, const SplitDay(sports: ['surfing']));
    fit.resetAllData();
    expect(fit.splitWeek, isEmpty);
    fit.tryApplyBackup(saved);
    expect(fit.splitId, 'mix');
    fit.loadSplit({'id': 'ppl6', 'w': {'9': {'m': ['chest']}, 'x': 3, '2': {'m': ['nope', 'back']}}, 'on': 'soon', 'day': 4});
    expect(fit.splitWeek, {2: const SplitDay(muscles: ['back'])});
    expect(fit.dayPick, isNull);
  });

  test('yesterday\'s pick is gone today', () {
    final y = DateTime.now().subtract(const Duration(days: 1));
    fit.loadSplit({'id': '', 'on': DateTime(y.year, y.month, y.day).toIso8601String(), 'day': {'m': ['chest']}});
    expect(fit.dayPick, isNull);
    expect(fit.todaySplit, isNull);
  });

  test('titles stay short', () {
    expect(musclesTitle(['triceps', 'chest', 'shoulders']), 'Chest and arms');
    expect(musclesTitle(['chest', 'triceps']), 'Chest + Triceps');
    expect(musclesTitle(['chest', 'triceps', 'calves']), 'Chest, Triceps +1');
    expect(splitDayTitle(SplitDay.rest), 'Rest day');
  });

  for (final (size, scale) in [(const Size(320, 640), 1.0), (const Size(393, 852), 1.0), (const Size(360, 780), 1.3)]) {
    testWidgets('pick chest, triceps and badminton at ${size.width} x$scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      Future<void> tap(String text) async {
        final f = find.widgetWithText(PickChip, text);
        await tester.ensureVisible(f);
        await settle();
        await tester.tap(f);
        await settle();
      }

      await tester.pumpWidget(const GymManeApp());
      fit.goHome();
      await settle();
      await tester.ensureVisible(find.text('Change'));
      await settle();
      await tester.tap(find.text('Change'));
      await settle();
      expect(tester.takeException(), isNull);
      await tap('Chest');
      await tap('Triceps');
      await tap('Badminton');
      expect(find.text('Chest + Triceps, Badminton'), findsOneWidget);
      await tester.tap(find.text('Use For Today').evaluate().isEmpty ? find.text('Use for today') : find.text('Use For Today'));
      await settle();
      expect(fit.dayPick, const SplitDay(muscles: ['chest', 'triceps'], sports: ['badminton']));
      expect(find.text('Chest + Triceps'), findsOneWidget);
      if (scale < 1.3 || size.width >= 360) expect(find.textContaining('then Badminton'), findsOneWidget);
      await tester.ensureVisible(find.text('More').first);
      await settle();
      await tester.tap(find.text('More').first);
      await settle();
      expect(find.text('Badminton'), findsOneWidget, reason: 'the second part of the day starts from More');
      Navigator.of(tester.element(find.text('Badminton'))).pop();
      await settle();
      expect(tester.takeException(), isNull);

      fit.pickToday(const SplitDay(sports: ['badminton', 'outdoor-run']));
      await settle();
      expect(tester.takeException(), isNull);
      fit.pickToday(SplitDay.rest);
      await settle();
      expect(find.text('Free day'), findsOneWidget);
      expect(tester.takeException(), isNull);

      fit.goSplit();
      await settle();
      await tester.ensureVisible(find.text('Push, pull, legs twice'));
      await settle();
      await tester.tap(find.text('Push, pull, legs twice'));
      await settle();
      expect(fit.splitId, 'ppl6');
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
