import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/cycle.dart';
import 'package:gymmane/models/home_day.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/race_data.dart';
import 'package:gymmane/models/race_plan.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/home_screen.dart';
import 'package:gymmane/services/evening_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/calendar_card.dart';
import 'package:gymmane/widgets/home_bib.dart';
import 'package:gymmane/widgets/home_next.dart';
import 'package:gymmane/widgets/home_slot.dart';
import 'package:gymmane/widgets/home_week.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/look/bib_card.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/look/week_lines.dart';
import 'package:gymmane/widgets/road.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime ago(int days, [int hour = 12]) => atClock(shiftDays(todayDate(), -days), hour, 0);

LoggedSession lift(DateTime at, {String? routine}) =>
    LoggedSession(at, 1800, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [for (var i = 0; i < 3; i++) LoggedSet(8, 60)])], routineId: routine);

void eat(int days, Meal meal, List<String> names) {
  fit.setNutritionDay(shiftDays(todayDate(), -days));
  fit.logEntries([
    for (final n in names) FoodEntry(id: n, at: todayDate(), meal: meal, name: n, grams: 100, per: const Macros(kcal: 250)),
  ], meal);
  fit.setNutritionDay(todayDate());
}

String routine(String name) {
  final id = fit.createRoutine(name);
  for (final e in fit.allExercises.take(4)) {
    fit.toggleRoutineExercise(id, e.id);
  }
  return id;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final family in manifest) {
      final loader = FontLoader(family['family'] as String);
      for (final font in family['fonts'] as List) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    EveningReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.soreClock = () => ago(0, 9);
  });

  tearDown(() {
    if (fit.session != null) fit.discardSession();
    fit.soreClock = DateTime.now;
  });

  group('numbers and words', () {
    test('the ordinal is never wrong', () {
      expect([for (final n in [1, 2, 3, 4, 10, 11, 12, 13, 21, 22, 23, 38, 101, 111, 112, 113, 121, 1234, 1011]) ordinal(n)], [
        '1st', '2nd', '3rd', '4th', '10th', '11th', '12th', '13th', '21st', '22nd', '23rd', '38th', '101st', '111th', '112th',
        '113th', '121st', '1,234th', '1,011th', //
      ]);
    });

    test('the greeting follows the clock and works without a name', () {
      DateTime at(int h) => DateTime(2026, 5, 4, h);
      expect(homeGreeting(at(8), 'Asha Verma'), 'Morning, Asha');
      expect(homeGreeting(at(14), 'Asha'), 'Hello, Asha');
      expect(homeGreeting(at(20), 'Dr. Priya Nair'), 'Evening, Dr. Priya');
      expect([for (final h in [4, 11, 12, 17, 18, 23, 0, 3]) homeGreeting(at(h), ' ')], [
        'Good morning', 'Good morning', 'Hello', 'Hello', 'Good evening', 'Good evening', 'Good evening', 'Good evening', //
      ]);
    });

    test('lifts, runs, sports and typed in workouts all count, as on the profile', () {
      expect(nextWorkoutNumber, 1);
      fit.sessions.add(lift(ago(3)));
      fit.logActivity('outdoor-run', end: ago(2), sec: 1800, km: 5);
      fit.logActivity('badminton', end: ago(1), sec: 3000);
      expect((nextWorkoutNumber, fit.totalSessions), (4, 3));
      fit.setCheckedIn(shiftDays(todayDate(), -4), true);
      expect(nextWorkoutNumber, 4, reason: 'a ticked day is not a workout');
      fit.deleteSession(fit.sessions.first);
      expect(nextWorkoutNumber, 3);
    });
  });

  group('next today', () {
    const all = {NextThing.food, NextThing.water, NextThing.sleep, NextThing.mood};

    test('two things at most, chosen by the time of day', () {
      List<NextThing> at(DayPart p, [Set<NextThing> open = all]) => nextOpen(part: p, open: open, used: all);
      expect(at(DayPart.morning), [NextThing.food, NextThing.sleep]);
      expect(at(DayPart.day), [NextThing.food, NextThing.water]);
      expect(at(DayPart.evening), [NextThing.food, NextThing.mood]);
      expect(at(DayPart.morning, {NextThing.water, NextThing.mood}), [NextThing.water, NextThing.mood]);
      expect(at(DayPart.day, {}), isEmpty);
    });

    test('someone who only logs workouts is not asked for more, a new person is', () {
      expect(nextOpen(part: DayPart.day, open: all, used: {}), isEmpty);
      expect(nextOpen(part: DayPart.day, open: all, used: {}, fresh: true), hasLength(2));
      expect(homeNext(ago(0, 9)), hasLength(2));
      fit.sessions.add(lift(ago(40)));
      expect(homeNext(ago(0, 9)), isEmpty);
    });

    test('the usual meal is one that came at least twice', () {
      expect(usualMealDay([{'a'}, {'b'}, {'c'}]), isNull);
      expect(usualMealDay([{'a'}, {'b', 'c'}, {}, {'c', 'b'}]), 1);
      eat(1, Meal.breakfast, ['Toast']);
      eat(2, Meal.breakfast, ['Poha', 'Chai']);
      eat(4, Meal.breakfast, ['Chai', 'Poha']);
      expect(foodNames(usualFor(Meal.breakfast, todayDate())), 'Poha and chai');
    });

    test('breakfast in the morning, dinner in the evening, nothing during a fast', () {
      expect([for (final h in [8, 13, 17, 20]) mealNow(ago(0, h))], [Meal.breakfast, Meal.lunch, Meal.lunch, Meal.dinner]);
      expect(homeNext(ago(0, 20)), contains(NextThing.food));
      eat(0, Meal.dinner, ['Dal']);
      expect(homeNext(ago(0, 20)), isNot(contains(NextThing.food)));
    });
  });

  group('the week', () {
    test('starts on any day and fills up to today', () {
      for (var start = 1; start <= 7; start++) {
        fit.weekStartDay = start;
        final w = homeWeek();
        expect(w.dates.first.weekday, start);
        expect(w.dates[w.today], todayDate());
        expect(w.days, hasLength(7));
      }
    });

    test('no plan is dotted, only lifting and only running have one line', () {
      expect((homeWeek().empty, homeWeek().summary), (true, t.hmNoPlan));
      fit.sessions.add(lift(ago(0)));
      var w = homeWeek();
      expect((w.empty, w.lines.map((l) => l.id).join(), w.summary), (false, 'gym', '1 gym'));
      expect(w.days[w.today].at(0).stop, DayStop.done);
      fit.sessions.clear();
      fit.logActivity('outdoor-run', end: ago(0), sec: 1800, km: 5);
      w = homeWeek();
      expect((w.lines.map((l) => l.id).join(), w.summary), ('run', '1 run'));
    });

    test('a sport, a planned day and a day off are said in words', () {
      fit.weekStartDay = todayDate().weekday;
      fit.useSplit('ppl6');
      for (var i = 0; i < 7; i++) {
        fit.setSplitDay(shiftDays(todayDate(), i).weekday, SplitDay.rest);
      }
      fit.setSplitDay(todayDate().weekday, const SplitDay(muscles: ['chest'], sports: ['yoga']));
      fit.setSplitDay(shiftDays(todayDate(), 2).weekday, const SplitDay(muscles: ['back']));
      var w = homeWeek();
      expect(w.days.first.said, allOf(contains(t.hmLiftPlan), contains(t.hmNamedPlan('Yoga'))));
      expect(w.summary, '0 of 2 gym, 0 of 1 yoga');
      fit.setDayOff(todayDate(), 'sick');
      w = homeWeek();
      expect(w.days.first.said, contains(t.dayOffSick));
      expect((w.days.first.at(0).stop, w.summary), (DayStop.none, '0 of 1 gym'));
    });

    test('a workout on another day than planned never makes the week look finished', () {
      fit.weekStartDay = todayDate().weekday;
      fit.useSplit('ppl6');
      for (var i = 0; i < 7; i++) {
        fit.setSplitDay(shiftDays(todayDate(), i).weekday, i == 3 ? const SplitDay(muscles: ['back']) : SplitDay.rest);
      }
      fit.sessions.add(lift(ago(0)));
      expect(homeWeek().summary, '1 of 2 gym');
    });
  });

  test('one extra card: time-bound questions first, then update, backup and the rest', () {
    HomeExtraKind? kind({bool update = false, bool backup = false, bool hint = false}) =>
        fit.homeExtra(ago(0, 12), update: update, backup: backup, hint: hint)?.kind;
    fit.races.add(GoalRace('r', name: 'City run', date: shiftDays(todayDate(), 20), km: 10));
    expect(kind(), HomeExtraKind.race);
    expect(kind(backup: true), HomeExtraKind.backup);
    expect(kind(backup: true, hint: true), HomeExtraKind.race);
    expect(kind(update: true, backup: true), HomeExtraKind.update);
    fit.sessions.add(lift(ago(1)));
    fit.persistNow();
    fit.notifyListeners();
    expect(kind(update: true, backup: true), HomeExtraKind.recovery);
  });

  Future<void> settle(WidgetTester tester, [int n = 10]) async {
    for (var i = 0; i < n; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(tester.takeException(), isNull);
  }

  Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double text = 1, String route = 'home'}) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
    fit.resetRoute(route);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  BibCard bib(WidgetTester tester) => tester.widget<BibCard>(find.byType(BibCard));

  final people = <String, void Function()>{
    'nobody yet': () {},
    'long name': () {
      fit.updateProfile(name: 'Venkatanarasimharajuvaripeta Subrahmanyam');
      for (var i = 0; i < 1233; i++) {
        fit.sessions.add(lift(ago(i + 1)));
      }
      fit.weeklyPlan[todayDate().weekday] = routine('Shoulders, back and a little bit of core for the weekend with Priya');
    },
    'both': () {
      fit.useSplit('ppl6');
      fit.setSplitDay(todayDate().weekday, const SplitDay(muscles: ['chest', 'triceps'], sports: ['badminton', 'yoga']));
    },
    'sick': () {
      fit.sessions.add(lift(ago(1)));
      fit.weeklyPlan[todayDate().weekday] = routine('Legs');
      fit.setDayOff(todayDate(), 'sick');
    },
    'pregnant': () {
      fit.sessions.add(lift(ago(2)));
      fit.switchCycleOn(life: CycleLife.pregnant);
    },
    'triathlon': () {
      fit.startRacePlan(RacePlan(
          kind: RaceKind.olympic,
          weeks: 12,
          days: [for (var i = 0; i < 5; i++) shiftDays(todayDate(), i).weekday]..sort(),
          from: shiftDays(runMonday(todayDate()), -14)));
    },
    'run plan': () {
      fit.runProgram = RunPlan(goal: RunGoal.tenK, days: [for (final i in [0, 2, 4]) shiftDays(todayDate(), i).weekday]..sort(), from: shiftDays(runMonday(todayDate()), -7));
      for (var i = 1; i < 5; i++) {
        fit.logActivity('outdoor-run', end: ago(i), sec: 1800, km: 5);
      }
    },
  };

  for (final (size, text) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3), (Size(393, 852), 1.0)]) {
    for (final MapEntry(key: who, value: be) in people.entries) {
      testWidgets('Home, the + sheet and Profile fit for "$who" at ${size.width.round()} x$text', (tester) async {
        be();
        fit.showWeekStats = fit.showRoutineRow = fit.showRecommended = true;
        await open(tester, size: size, text: text);
        final scroll = tester.state<ScrollableState>(find.byType(Scrollable).first);
        scroll.position.jumpTo(scroll.position.maxScrollExtent);
        await settle(tester, 3);
        showAddSheet(tester.element(find.byType(Scaffold).first));
        await settle(tester);
        expect(find.byType(AddSheet), findsOneWidget);
        Navigator.of(tester.element(find.byType(AddSheet))).pop();
        await settle(tester, 4);
        fit.goSettings();
        await settle(tester);
        await close(tester);
      });
    }
  }

  testWidgets('a person without a name is greeted without one, the first card starts the first workout', (tester) async {
    fit.trained = 'never';
    await open(tester);
    expect(find.text('Good morning'), findsOneWidget);
    expect(find.textContaining('Athlete'), findsNothing);
    expect((bib(tester).number, bib(tester).title), (1, t.heroFirst));
    expect(find.text(t.hmNew), findsOneWidget);
    expect(tester.getTopLeft(find.byType(HomeNextCard)).dy, lessThan(tester.getTopLeft(find.byType(HomeWeekCard)).dy));
    expect(find.text(t.hmPlanWeek), findsOneWidget);
    await close(tester);
  });

  testWidgets('the month is one tap away and folds again, the race card stands straight', (tester) async {
    fit.sessions.add(lift(ago(9)));
    await open(tester);
    final box = tester.renderObject<RenderBox>(find.byType(BibCard)).getTransformTo(null).storage;
    expect((box[1].abs() < 1e-9, box[4].abs() < 1e-9), (true, true));
    final card = tester.getRect(find.byType(HomeWeekCard));
    await tester.tapAt(card.topRight + const Offset(-20, 12));
    await settle(tester);
    expect(find.byType(CalendarView), findsOneWidget);
    await tester.tap(find.text(t.monthYear(todayDate())));
    await settle(tester);
    expect(find.byType(WeekLines), findsOneWidget);
    await close(tester);
  });

  testWidgets('the usual breakfast goes in with one tap and out with undo, the row gets quiet', (tester) async {
    eat(1, Meal.breakfast, ['Poha', 'Chai']);
    eat(2, Meal.breakfast, ['Poha', 'Chai']);
    await open(tester, size: const Size(393, 1400));
    expect(find.text('Poha and chai again?'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Add Poha and chai to Breakfast'));
    await settle(tester);
    expect(fit.entriesOn(todayDate()), hasLength(2));
    expect(find.text('Poha and chai again?'), findsNothing);
    expect(find.text('500 kcal'), findsOneWidget);
    await tester.tap(find.text(t.undo));
    await settle(tester);
    expect(fit.entriesOn(todayDate()), isEmpty);
    fit.setTracker(Tracker.calories, false);
    eat(0, Meal.breakfast, ['Poha']);
    await settle(tester);
    expect(find.textContaining('kcal'), findsNothing);
    await close(tester);
  });

  testWidgets('after a workout the card shows its number, opens it and offers more', (tester) async {
    for (var i = 1; i < 21; i++) {
      fit.sessions.add(lift(ago(i + 3)));
    }
    final id = routine('Chest day');
    fit.weeklyPlan[todayDate().weekday] = id;
    await open(tester);
    expect((bib(tester).number, bib(tester).kicker), (21, 'Your 21st workout'));
    fit.sessions.add(lift(ago(0, 8), routine: id));
    fit.persistNow();
    fit.notifyListeners();
    await settle(tester);
    expect((bib(tester).number, bib(tester).kicker, bib(tester).done), (21, '21st workout done', true));
    expect(find.text(t.trainAgain), findsOneWidget);
    await tester.tap(find.text(t.hmView));
    await settle(tester);
    expect(fit.route, 'workout');
    await close(tester);
  });

  testWidgets('a parked workout, a race and a sick day each say what comes next', (tester) async {
    fit.sessions.add(lift(ago(5)));
    final id = routine('Legs');
    fit.weeklyPlan[todayDate().weekday] = id;
    await open(tester);
    expect(bib(tester).action, t.hmStart);
    fit.setDayOff(todayDate(), 'sick');
    await settle(tester);
    expect((bib(tester).title, bib(tester).number), (t.hmRest, null));
    fit.setDayOff(todayDate(), null);
    fit.races.add(GoalRace('r', name: 'City run', date: todayDate(), km: 10));
    fit.persistNow();
    fit.notifyListeners();
    await settle(tester);
    expect((bib(tester).title, bib(tester).action), ('City run', t.hmStartRun));
    expect(find.descendant(of: find.byType(HomeSlot), matching: find.byType(Text)), findsNothing, reason: 'said once');
    fit.races.clear();
    fit.startRoutine(fit.routines.first);
    if (fit.session == null) fit.startSession();
    fit.endCountdown();
    fit.stepOutOfSession();
    await settle(tester);
    expect((bib(tester).action, bib(tester).title), (t.hmBack, 'Legs'));
    fit.discardSession();
    await close(tester);
  });

  testWidgets('every day of a race programme has a card that leads somewhere', (tester) async {
    await open(tester);
    for (final kind in [RaceKind.stations, RaceKind.olympic]) {
      for (var back = 0; back < 7; back++) {
        final monday = runMonday(todayDate());
        fit.startRacePlan(RacePlan(
            kind: kind, weeks: 12, days: [for (var i = 0; i < 5; i++) (i + back) % 7 + 1]..sort(), from: shiftDays(monday, -14)));
        await settle(tester, 2);
        final session = fit.raceToday?.session;
        final card = bib(tester);
        expect(card.onAction, isNotNull);
        if (session == null) continue;
        final single = session.parts.length == 1 && session.run != null;
        expect(card.action, single ? t.hmStartRun : t.hmSession, reason: '$kind ${card.title}');
        expect(card.title, isNotEmpty);
        expect(homeWeek().days[homeWeek().today].said, isNot(contains(t.heatNothing)));
      }
    }
    await close(tester);
  });

  testWidgets('every tab has the bar at the edge and one small title at most', (tester) async {
    fit.sessions.add(lift(ago(9)));
    for (final (route, title) in [('home', t.longDate(todayDate())), ('nutrition', t.navFood), ('progress', null), ('settings', fit.displayName)]) {
      await open(tester, route: route);
      final bar = tester.getRect(find.ancestor(of: find.bySemanticsLabel(sentenceCase(t.home)), matching: find.byType(LayoutBuilder)).first);
      expect((bar.left < 20, bar.bottom, bar.height), (true, 836.0, 67.0), reason: route);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -900), warnIfMissed: false);
      await settle(tester);
      if (title != null) {
        final tops = [for (final e in find.text(title).evaluate()) tester.getTopLeft(find.byElementPredicate((x) => x == e)).dy];
        expect(tops.where((y) => y >= 0 && y < 60), hasLength(1), reason: route);
      }
      await close(tester);
    }
  });

  testWidgets('races are one tap away on Home and in the + sheet', (tester) async {
    fit.sessions.add(lift(ago(9)));
    await open(tester);
    expect(find.descendant(of: find.byType(HomePages), matching: find.text(t.rcTitle)), findsOneWidget);
    showAddSheet(tester.element(find.byType(Scaffold).first));
    await settle(tester);
    await tester.tap(find.descendant(of: find.byType(AddSheet), matching: find.text(t.rcTitle)));
    await settle(tester);
    expect(fit.route, 'races');
    await close(tester);
  });

  testWidgets('the cards the person ordered or switched off stay that way', (tester) async {
    fit.sessions.add(lift(ago(9)));
    fit.setHomeOrder(['folders', 'log', 'weekdays']);
    fit.toggleFocusCard();
    await open(tester, size: const Size(393, 2400));
    expect(find.byType(BibCard), findsNothing);
    final y = [
      tester.getTopLeft(find.byType(HomePages)).dy,
      tester.getTopLeft(find.byType(HomeQuickRow)).dy,
      tester.getTopLeft(find.byType(HomeWeekCard)).dy,
    ];
    expect(y, [...y]..sort());
    await close(tester);
  });

  testWidgets('the + sheet starts what the day says, another day only logs', (tester) async {
    fit.weeklyPlan[todayDate().weekday] = routine('Legs');
    await open(tester);
    showAddSheet(tester.element(find.byType(Scaffold).first));
    await settle(tester);
    expect(find.widgetWithText(GoButton, t.addStart('Legs')), findsOneWidget);
    await tester.tap(find.widgetWithText(DayPill, t.nutritionYesterday));
    await settle(tester);
    expect(find.widgetWithText(GoButton, t.addStart('Legs')), findsNothing);
    expect(find.widgetWithText(GoButton, t.logTitle), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(RegExp('^Close')).last);
    await settle(tester);
    expect(find.byType(AddSheet), findsNothing);
    await close(tester);
  });

  for (final (size, text) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3), (Size(393, 852), 1.0)]) {
    testWidgets('Welcome shows its text and button without scrolling at ${size.width.round()} x$text', (tester) async {
      fit.onboarded = false;
      await open(tester, size: size, text: text);
      expect(find.byType(RoadPicture), findsOneWidget);
      expect(tester.getSize(find.byType(RoadPicture)).height, greaterThanOrEqualTo(120));
      expect(find.bySemanticsLabel(t.hmRoadSaid), findsOneWidget);
      final start = find.widgetWithText(GoButton, sentenceCase(t.welcomeStart));
      expect(tester.getBottomLeft(start).dy, lessThanOrEqualTo(size.height));
      expect(tester.getBottomLeft(find.text(t.hmWelTitle)).dy, lessThan(tester.getTopLeft(start).dy));
      await tester.tap(start);
      await settle(tester);
      expect(find.byType(RoadStrip), findsOneWidget);
      expect(find.text(t.skip2), findsOneWidget);
      fit.onboarded = true;
      await close(tester);
    });
  }
}
