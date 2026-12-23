import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/challenge.dart';
import 'package:gymmane/models/week_streak.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/challenges_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/motivation_cards.dart';
import 'package:gymmane/widgets/streak_sheet.dart';
import 'package:gymmane/widgets/week_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession lifted(DateTime at, {double kg = 40, String id = 'EIeI8Vf', int sec = 1800}) => LoggedSession(at, sec, [
      LoggedExercise(id, id, fit.exerciseById(id)!.primary, [LoggedSet(8, kg), LoggedSet(8, kg)]),
    ]);

DateTime noon(DateTime d) => DateTime(d.year, d.month, d.day, 12);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.declineNudges();
    fit.setLanguage('en');
  });

  DateTime week(int n) => shiftDays(DateTime(2026, 1, 5), n * 7);

  WeekStreak run(Iterable<int> trained, {int now = 20, Set<int> excused = const {}, int Function(int)? cap}) =>
      computeWeekStreak(
        trained: {for (final n in trained) week(n)},
        excused: {for (final n in excused) week(n)},
        current: week(now),
        capOn: (w) => cap == null ? 1 : cap(w.difference(week(0)).inHours ~/ 168),
      );

  group('weekly streak', () {
    test('counts weeks in a row and the running week never breaks it', () {
      final s = run([0, 1, 2], now: 3);
      expect(s.current, 3);
      expect(s.markOf(week(3)).state, WeekMarkState.open);
      expect(run([0, 1, 2, 3], now: 3).current, 4);
    });

    test('every fourth week earns a pass that covers a miss without growing', () {
      final s = run([0, 1, 2, 3, 5], now: 6);
      expect(s.markOf(week(4)).state, WeekMarkState.pass);
      expect(s.current, 5);
      expect(s.passes, 0);
      final lost = run([0, 1, 2, 3, 6], now: 7);
      expect(lost.current, 1);
      expect(lost.best, 4);
    });

    test('the number of passes kept follows the setting', () {
      final eight = List.generate(8, (i) => i);
      expect(run(eight, now: 8).passes, 1);
      expect(run(eight, now: 8, cap: (_) => 2).passes, 2);
      expect(run(eight, now: 8, cap: (_) => 0).passes, 0);
      expect(run(eight, now: 10, cap: (_) => 0).current, 0);
      final later = run([0, 1, 2, 3, 5], now: 6, cap: (w) => w >= 6 ? 0 : 1);
      expect(later.current, 5);
      expect(later.markOf(week(4)).state, WeekMarkState.pass);
    });

    test('four sick or travel weeks a year cost no pass, also across new year', () {
      final s = run([0, 1], now: 7, excused: {2, 3, 4, 5, 6});
      expect(s.markOf(week(5)).state, WeekMarkState.excused);
      expect(s.markOf(week(6)).state, WeekMarkState.missed);
      expect(s.current, 0);
      final over = run([46, 47], now: 56, excused: {48, 49, 50, 51, 52, 53, 54, 55});
      expect(over.current, 2);
    });

    test('new users count weeks, older data keeps days', () {
      expect(fit.streakKind, 'weeks');
      final saved = fit.toJson()
        ..remove('streakKind')
        ..['onboarded'] = true;
      fit.tryApplyBackup(saved);
      expect(fit.streakKind, 'days');
      fit.tryApplyBackup({...saved, 'streakGoal': true});
      expect(fit.streakKind, 'goal');
      fit.setStreakKind('weeks');
      expect(fit.streakByGoal, isTrue);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.streakKind, 'weeks');
      fit.resetAllData();
      expect(fit.streakKind, 'weeks');
      expect(fit.restPassLog, isEmpty);
    });

    test('medals keep the day counter', () {
      for (var i = 0; i < 4; i++) {
        fit.sessions.add(lifted(noon(shiftDays(todayDate(), -7 * i))));
      }
      expect(fit.shownStreak, 4);
      expect(fit.currentStreak, lessThan(4));
    });

    test('check-ins, logged sport, Sunday start and the day cutoff all count', () {
      fit.weekStartDay = DateTime.sunday;
      final start = fit.weekStartDate;
      expect(start.weekday, DateTime.sunday);
      fit.sessions.add(lifted(noon(shiftDays(start, -1))));
      fit.logActivity('swim', end: noon(shiftDays(start, -8)), sec: 1800);
      fit.checkins.add(fit.dayIdOf(shiftDays(start, -15)));
      expect(fit.shownStreak, 3);
      fit.sessions.clear();
      fit.checkins.clear();
      dayCutoffHour = 4;
      final monday = fit.weekStartDate;
      fit.sessions.add(lifted(DateTime(monday.year, monday.month, monday.day, 1)));
      expect(fit.weekStreak.markOf(shiftDays(monday, -7)).state, WeekMarkState.trained);
    });

    test('changing the passes is kept and restored', () {
      fit.setRestPassCap(2);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.restPassCap, 2);
    });
  });

  DateTime month([int back = 0]) => DateTime(todayDate().year, todayDate().month - back);

  group('this month', () {
    test('nothing before the first workout, minimum for a new user', () {
      expect(fit.currentPlan, isNull);
      fit.sessions.add(lifted(noon(todayDate())));
      final plan = fit.currentPlan!;
      expect(plan.goals.length, 3);
      expect(plan.goals.first.kind, GoalKind.workouts);
      expect(plan.goals.first.target, 4);
      expect(plan.goals.map((g) => g.kind).toSet().length, 3);
    });

    test('targets stretch the last three months and stay fixed', () {
      expect(stretchTarget(10, step: 1, min: 4, max: 28), 12);
      expect(stretchTarget(1, step: 1, min: 4, max: 28), 4);
      expect(stretchTarget(40, step: 1, min: 4, max: 28), 28);
      expect(stretchTarget(2000, step: 500, min: 1000, max: 100000), 2500);
      for (var m = 1; m <= 3; m++) {
        for (var i = 0; i < 20; i++) {
          fit.sessions.add(lifted(DateTime(month(m).year, month(m).month, 1 + i, 12)));
        }
      }
      final plan = fit.currentPlan!;
      final habit = plan.goals.first;
      expect(habit.kind == GoalKind.weeks || habit.target == 23, isTrue);
      fit.sessions.add(lifted(noon(todayDate()), kg: 500));
      expect(fit.currentPlan, same(plan));
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.currentPlan!.goals.map((g) => (g.kind, g.target)), plan.goals.map((g) => (g.kind, g.target)));
    });

    test('all three reached makes a gold month once', () {
      fit.sessions.add(lifted(noon(todayDate())));
      fit.monthPlan = MonthPlan(month(), const [
        MonthGoal(GoalKind.workouts, 1),
        MonthGoal(GoalKind.minutes, 30),
        MonthGoal(GoalKind.newExercises, 1),
      ]);
      expect(fit.goldDue, isTrue);
      fit.markGold();
      expect(fit.goldDue, isFalse);
      expect(fit.goldThisMonth, isTrue);
    });

    test('a reached month that passed unseen is still remembered, a missed one is silent', () {
      fit.sessions.add(lifted(noon(DateTime(month(1).year, month(1).month, 10))));
      fit.monthPlan = MonthPlan(month(1), const [MonthGoal(GoalKind.workouts, 1)]);
      expect(fit.currentPlan!.month, month());
      expect(fit.goldMonths, hasLength(1));
    });
  });

  group('my own', () {
    test('a day target never exceeds the days and at most three run', () {
      final a = fit.addChallenge(OwnMetric.sleep, target: 99, days: 7)!;
      expect(a.target, 7);
      expect(fit.addChallenge(OwnMetric.workouts, target: 99, days: 7)!.target, 6);
      fit.addChallenge(OwnMetric.mood, target: 5, days: 7);
      expect(fit.addChallenge(OwnMetric.mood, target: 5, days: 7), isNull);
    });

    test('counts today, habit can be undone, and past periods are settled', () {
      final w = fit.addChallenge(OwnMetric.workouts, target: 2, days: 7)!;
      fit.sessions.add(lifted(noon(todayDate())));
      expect(fit.ownValue(w), 1);
      final h = fit.addChallenge(OwnMetric.habit, target: 2, days: 7, name: 'Stretch')!;
      fit.countHabit(h, 1);
      fit.countHabit(h, 1);
      expect(fit.ownReached(h), isTrue);
      fit.countHabit(h, -1);
      expect(fit.ownValue(h), 1);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.runningChallenges, hasLength(2));
      fit.ownChallenges.add(OwnChallenge(
          id: 'old', metric: OwnMetric.workouts, target: 5, days: 7, start: shiftDays(todayDate(), -20)));
      fit.settleChallenges();
      expect(fit.pastChallenges.single.id, 'old');
      fit.resetAllData();
      expect(fit.ownChallenges, isEmpty);
      expect(fit.pastChallenges, isEmpty);
      expect(fit.monthPlan, isNull);
    });
  });

  group('your week', () {
    test('sums the week, leaves out the change after an empty week', () {
      final from = shiftDays(fit.weekStartDate, -7);
      fit.sessions.add(lifted(noon(from)));
      var w = weekSummary(from);
      expect(w.workouts, 1);
      expect(weekChange(w), isNull);
      fit.sessions.add(lifted(noon(shiftDays(from, -3)), sec: 600));
      fit.sessions.add(lifted(noon(shiftDays(from, 2)), kg: 60));
      w = weekSummary(from);
      expect(w.records, 1);
      expect(weekChange(w), contains('more'));
      expect(weekShareText(w), contains('Workouts: 2'));
    });
  });

  for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(360, 780), 1.3)]) {
    testWidgets('cards, sheets and page at ${size.width} x$scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      final semantics = tester.ensureSemantics();
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      fit.weekStartDay = todayDate().weekday;
      final from = shiftDays(todayDate(), -7);
      for (var i = 0; i < 4; i++) {
        fit.sessions.add(lifted(noon(shiftDays(todayDate(), -7 * i - 7)), kg: 80.0 - i * 5));
      }
      expect(weekSummary(from).workouts, 1);
      await tester.pumpWidget(const GymManeApp());
      await settle();
      expect(find.byType(HomeMotivationCards), findsOneWidget);
      final cardText = todayDate().day == 1 ? t.wkMonthCard(t.monthInline(from.month)) : null;
      if (cardText == null) {
        await tester.tap(find.textContaining('Your week:'));
        await settle();
        expect(find.text(t.wkTitle), findsOneWidget);
        Navigator.of(tester.element(find.text(t.wkTitle))).pop();
        await settle();
        expect(find.textContaining('Your week:'), findsNothing);
        expect(find.textContaining(t.chMonth), findsOneWidget);
      }

      await tester.tap(find.byKey(const ValueKey('streak-pill')));
      await settle();
      expect(find.byType(StreakSheet), findsOneWidget);
      await tester.tap(find.byKey(ValueKey('week-${shiftDays(fit.weekStartDate, -7).toIso8601String()}')));
      await settle();
      expect(find.textContaining('You trained on 1 day'), findsOneWidget);
      Navigator.of(tester.element(find.byType(StreakSheet))).pop();
      await settle();

      fit.addChallenge(OwnMetric.habit, target: 10, days: 14, name: 'A rather long habit name to wrap around');
      fit.addChallenge(OwnMetric.water, target: 10000, days: 7, idea: 14);
      fit.ownChallenges.add(OwnChallenge(
          id: 'old', metric: OwnMetric.minutes, target: 100, days: 7, start: shiftDays(todayDate(), -20), idea: 4));
      fit.goChallenges();
      await settle();
      expect(find.byType(ChallengesScreen), findsOneWidget);
      final scroll = tester.state<ScrollableState>(
          find.descendant(of: find.byType(ChallengesScreen), matching: find.byType(Scrollable)).first);
      scroll.position.jumpTo(scroll.position.maxScrollExtent);
      await settle();
      showNewChallengeSheet(tester.element(find.byType(ChallengesScreen)));
      await settle();
      await tester.tap(find.text(t.chMakeOwn));
      await settle();
      await tester.ensureVisible(find.text(t.chStart));
      await settle();
      await tester.tap(find.text(t.chStart));
      await settle();
      expect(fit.runningChallenges, hasLength(3));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      semantics.dispose();
    });
  }
}
