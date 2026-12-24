import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/evening.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/evening_screen.dart';
import 'package:gymmane/services/evening_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/evening_row.dart';
import 'package:gymmane/widgets/mood_face.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    EveningReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  final tomorrow = shiftDays(todayDate(), 1);

  LoggedSession lift(DateTime end, {double kg = 60, int sets = 3}) {
    final s = LoggedSession(end, 1800, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [for (var i = 0; i < sets; i++) LoggedSet(8, kg)])]);
    fit.sessions
      ..add(s)
      ..sort((a, b) => a.date.compareTo(b.date));
    fit.persistNow();
    return s;
  }

  void eat(int ago, Meal meal) => fit.foodLog.add(FoodEntry(
      id: '$ago${meal.id}', at: atClock(shiftDays(todayDate(), -ago), 13, 0), meal: meal, name: 'Rice', per: const Macros(kcal: 200)));

  group('one good thing', () {
    test('comes from real data, the rarest first', () {
      expect(goodThing(const EveningFacts()).kind, GoodKind.minute);
      expect(goodThing(const EveningFacts(freeDay: true)).kind, GoodKind.free);
      expect(goodThing(const EveningFacts(steps: 9000, stepsGoal: 8000, waterReached: true)).kind, GoodKind.steps);
      expect(goodThing(const EveningFacts(steps: 7000, stepsGoal: 8000, waterReached: true)).kind, GoodKind.water);
      expect(goodThing(const EveningFacts(sets: 12, records: 2, runKm: 5)).kind, GoodKind.record);
      expect(goodThing(const EveningFacts(sets: 12, daysAway: 20)).kind, GoodKind.back);
      expect(goodThing(const EveningFacts(daysAway: 20)).kind, GoodKind.minute, reason: 'only when the person really came back');
    });

    test('in the app', () {
      expect(goodText(fit.goodToday), t.evGoodMinute);
      lift(atClock(shiftDays(todayDate(), -3), 9, 0));
      lift(todayDate().add(const Duration(minutes: 31)));
      expect(goodText(fit.goodToday), 'You did 3 sets today.');
      lift(todayDate().add(const Duration(minutes: 65)), kg: 70);
      expect(goodText(fit.goodToday), 'You set a new record today.');
    });
  });

  group('the missing meal', () {
    DateTime at(int hour) => atClock(todayDate(), hour, 0);

    test('nothing for people who do not log food', () {
      expect(fit.missingMeal(at(21)), isNull);
      eat(1, Meal.dinner);
      expect(fit.missingMeal(at(21)), isNull);
    });

    test('only a meal the person usually logs, only after its time', () {
      for (var ago = 1; ago < 5; ago++) {
        eat(ago, Meal.lunch);
        eat(ago, Meal.dinner);
      }
      expect(fit.missingMeal(at(21)), Meal.dinner);
      eat(0, Meal.dinner);
      expect(fit.missingMeal(at(21)), Meal.lunch);
      eat(0, Meal.lunch);
      expect(fit.missingMeal(at(21)), isNull);
    });
  });

  group('tomorrow', () {
    test('a day of the week plan moves to the next free day, and back', () {
      fit.pickDay(tomorrow, const SplitDay(muscles: ['chest']));
      final to = fit.nextFreeAfter(tomorrow)!;
      final undo = fit.planUndo();
      fit.moveDay(tomorrow, to);
      expect(fit.trainsOn(tomorrow), isFalse);
      expect(fit.workPlannedOn(to).muscles, ['chest']);
      undo();
      expect(fit.workPlannedOn(tomorrow).muscles, ['chest']);
      expect(fit.trainsOn(to), isFalse);
    });

    test('a routine moves too', () {
      final r = Routine('r1', 'Push', ['EIeI8Vf']);
      fit.routines.add(r);
      fit.weeklyPlan[tomorrow.weekday] = 'r1';
      expect(fit.trainsOn(tomorrow), isTrue);
      final to = fit.nextFreeAfter(tomorrow)!;
      fit.moveDay(tomorrow, to);
      expect(fit.trainsOn(tomorrow), isFalse);
      expect(fit.routineOn(to)?.id, 'r1');
    });

    test('nothing to move without a plan', () => expect(fit.nextFreeAfter(tomorrow), isNull));
  });

  for (final (name, size, scale, theme) in [
    ('small', const Size(320, 640), 1.6, AppTheme.light),
    ('phone', const Size(360, 780), 1.3, AppTheme.dark),
  ]) {
    testWidgets('five taps close the day, each stored where it belongs, $name', (tester) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final s = lift(todayDate().add(const Duration(minutes: 31)));
      fit.pickDay(tomorrow, const SplitDay(muscles: ['chest', 'shoulders', 'triceps']));
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
      }

      Future<void> tap(Finder f) async {
        await tester.scrollUntilVisible(f, 120, scrollable: find.byType(Scrollable).first);
        await Scrollable.ensureVisible(tester.element(f), alignment: 0.6);
        await settle();
        await tester.tap(f);
        await settle();
        expect(tester.takeException(), isNull);
      }

      fit.goEvening();
      await tester.pumpWidget(MaterialApp(theme: theme, home: const Scaffold(body: EveningScreen())));
      await settle();
      expect(find.text('You did 3 sets today.'), findsOneWidget);
      final wide = fit.toJson().keys.toSet();
      await tap(find.byType(MoodFace).at(3));
      expect(fit.moodOn(todayDate())!.value, 4);
      final before = fit.waterOn(todayDate());
      await tap(find.text(t.evWaterAdd(fit.waterLabel(fit.activeGoals.glassMl))));
      expect(fit.waterOn(todayDate()), greaterThan(before));
      await tap(find.bySemanticsLabel(t.strainLevel3));
      expect(s.strain, 3);
      await tap(find.text(t.evRest));
      expect(fit.trainsOn(tomorrow), isFalse);
      expect(fit.toJson().keys.toSet().difference(wide), {'evening'}, reason: 'nothing is stored twice');
      expect(fit.eveningOpen, isFalse);
      await tap(find.text(t.evClose));
      expect(fit.route, 'home');
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }

  testWidgets('the row on Home opens the page or is closed for today', (tester) async {
    fit.saveMood(4);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: EveningRow())));
    await tester.tap(find.text(t.evRow));
    expect(fit.route, 'evening');
    await tester.tap(find.bySemanticsLabel(t.evNotToday));
    expect(fit.eveningOpen, isFalse);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}
