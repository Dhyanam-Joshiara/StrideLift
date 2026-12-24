import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/awards.dart';
import 'package:gymmane/catalog/medal_look.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/services/train_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/award_celebration.dart';
import 'package:gymmane/widgets/medal.dart';
import 'package:gymmane/widgets/painted_medal.dart';
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession lifted(DateTime at, [String id = 'EIeI8Vf', String primary = 'chest']) =>
    LoggedSession(at, 1800, [
      LoggedExercise(id, id, primary, [LoggedSet(8, 60)]),
    ]);

LoggedSession ran(DateTime at, double km, int sec, [String id = 'outdoor-run']) => LoggedSession(at, sec, [
      LoggedExercise(id, id, 'quads', [LoggedSet(0, 0, km: km, sec: sec)]),
    ]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    TrainReminder.instance.enabled = false;
    setAppLanguage('en');
    fit.resetAllData();
    fit.gamification = true;
    fit.onboarded = true;
    fit.bodyKnown = true;
    fit.profile.birthday = null;
    fit.profile.medals.clear();
    fit.awards.clear();
    fit.awardsSeen.clear();
    fit.pendingAwards.clear();
  });

  test('every medal has a category, words, a look, a goal and art or a painted fallback', () {
    final grouped = kAwardGroups.values.expand((l) => l).toList();
    expect(grouped.length, AwardId.values.length);
    expect(grouped.toSet(), AwardId.values.toSet());
    expect(AwardId.values.length, 101);
    final names = <String>{};
    for (final id in AwardId.values) {
      expect(awardCategoryName(awardCategory(id)), isNotEmpty);
      expect(names.add(awardName(id)), isTrue, reason: id.name);
      expect(awardLine(id), isNotEmpty);
      expect(medalMissing(id), isNotEmpty);
      expect(medalLook(id).icon.codePoint, greaterThan(0));
      expect(medalOutline(medalLook(id).shape).getBounds().width, greaterThan(200));
      expect(fit.awardGoal(id), greaterThan(0));
      expect(fit.awardValue(id), greaterThanOrEqualTo(0));
      expect(File(medalAsset(id)).existsSync(), hasMedalArt(id), reason: id.name);
      expect(File(medalOffAsset(id)).existsSync(), hasMedalArt(id), reason: id.name);
      for (final map in medal3dMaps) {
        expect(File(medal3dAsset(id, map)).existsSync(), hasMedalArt(id), reason: '${id.name} $map');
      }
    }
  });

  test('runs, bests and long runs count from logged runs', () {
    final at = DateTime(2025, 3, 5, 9);
    fit.sessions.add(ran(at, 6, 6 * 6 * 60));
    expect(fit.awardValue(AwardId.firstRun), 1);
    expect(fit.awardValue(AwardId.five40), 1);
    expect(fit.awardValue(AwardId.five35), 1);
    expect(fit.awardValue(AwardId.five30), 0);
    expect(fit.awardValue(AwardId.long5), 6);
    expect(fit.awardValue(AwardId.cardio10h), 0);
    fit.sessions.add(ran(at.add(const Duration(days: 1)), 10.2, (10.2 * 4.8 * 60).round()));
    expect(fit.awardValue(AwardId.five25), 1);
    expect(fit.awardValue(AwardId.long10), 10);
    expect(fit.awardValue(AwardId.runs10), 2);
    fit.sessions.add(ran(at.add(const Duration(days: 2)), 5, 60));
    expect(fit.awardValue(AwardId.five25), 1);
  });

  test('sports are counted once a session and grouped by kind', () {
    final at = DateTime(2025, 3, 5, 9);
    for (final (i, id) in ['badminton', 'football', 'swimming', 'outdoor-cycling', 'hiking', 'badminton'].indexed) {
      fit.sessions.add(ran(at.add(Duration(days: i)), 1, 1800, id));
    }
    expect(fit.awardValue(AwardId.badminton10), 2);
    expect(fit.awardValue(AwardId.football10), 1);
    expect(fit.awardValue(AwardId.swim10), 1);
    expect(fit.awardValue(AwardId.ride10), 1);
    expect(fit.awardValue(AwardId.walk10), 1);
    expect(fit.awardValue(AwardId.sports3), 5);
    expect(fit.awardValue(AwardId.firstRun), 0);
    expect(fit.awardValue(AwardId.firstSport), 5);
    expect(fit.awardValue(AwardId.cardio10h), 3);
  });

  test('weeks, rest days, plan weeks and comebacks', () {
    fit.profile.weeklyGoal = 3;
    final monday = fit.weekStartOf(DateTime(2025, 3, 5));
    DateTime on(int week, int day) => DateTime(monday.year, monday.month, monday.day + week * 7 + day, 9);
    for (var w = 0; w < 4; w++) {
      for (final d in [0, 2, 4]) {
        fit.sessions.add(lifted(on(w, d)));
      }
    }
    expect(fit.awardValue(AwardId.weekGoal4), 4);
    expect(fit.awardValue(AwardId.restWeek1), 4);
    expect(fit.awardValue(AwardId.comeback), 0);
    fit.useSplit('ppl3');
    expect(fit.awardValue(AwardId.splitMonth), 4);
    fit.useSplit('ppl6');
    expect(fit.awardValue(AwardId.splitWeek), 0);
    for (var d = 0; d < 7; d++) {
      fit.sessions.add(lifted(on(8, d)));
    }
    expect(fit.awardValue(AwardId.weekGoal4), 5);
    expect(fit.awardValue(AwardId.restWeek1), 4);
    expect(fit.awardValue(AwardId.comeback), 1);
  });

  test('special days and muscles', () {
    fit.sessions.add(lifted(DateTime(2025, 1, 1, 21)));
    expect(fit.awardValue(AwardId.newYear), 1);
    expect(fit.awardValue(AwardId.birthday), 0);
    expect(fit.awardShown(AwardId.birthday), isFalse);
    fit.profile.setBirthday(DateTime(1995, 3, 8));
    fit.sessions.add(lifted(DateTime(2025, 3, 8, 9), 'back-thing', 'back'));
    expect(fit.awardShown(AwardId.birthday), isTrue);
    expect(fit.awardValue(AwardId.birthday), 1);
    expect(fit.awardValue(AwardId.weekend10), 1);
    expect(fit.awardValue(AwardId.nightOwl), 1);
    expect(fit.awardValue(AwardId.muscles8), 1);
    final week = DateTime(2025, 4, 7, 9);
    for (final (i, m) in ['chest', 'back', 'quads', 'glutes', 'calves', 'biceps', 'triceps', 'shoulders'].indexed) {
      fit.sessions.add(lifted(week.add(Duration(hours: i)), 'x$m', m));
    }
    expect(fit.awardValue(AwardId.muscles8), 8);
  });

  test('food, sleep, mood, recovery and body logs earn their medals as they arrive', () {
    fit.refreshAwards(silent: true);
    fit.saveMood(4);
    expect(fit.hasAward(AwardId.mood1), isTrue);
    expect(fit.awardValue(AwardId.mood7), 1);
    final wake = DateTime.now().subtract(const Duration(hours: 1));
    fit.saveSleep(bed: wake.subtract(const Duration(hours: 8)), wake: wake);
    expect(fit.awardValue(AwardId.sleep7), 1);
    expect(fit.awardValue(AwardId.rested7), 1);
    fit.addRecovery(kind: 'contrast', sec: 600, coldSec: 60);
    expect(fit.hasAward(AwardId.recovery1), isTrue);
    expect(fit.awardValue(AwardId.sauna10), 1);
    expect(fit.awardValue(AwardId.cold10), 1);
    expect(fit.awardValue(AwardId.breath10), 0);
    fit.addBodyweight(70);
    expect(fit.hasAward(AwardId.weigh1), isTrue);
    expect(fit.awardValue(AwardId.weighWeeks12), 1);
    fit.foodLog.add(FoodEntry(
        id: 'a', at: DateTime.now(), meal: Meal.lunch, name: 'x', grams: 100, per: const Macros(kcal: 2000, protein: 400)));
    fit.addWater(250);
    expect(fit.awardValue(AwardId.protein7), 1);
    expect(fit.awardValue(AwardId.water7), 1);
  });

  test('old saves load, old dates stay and new medals are earned once', () {
    for (var i = 1; i <= 12; i++) {
      fit.sessions.add(lifted(DateTime.now().subtract(Duration(days: i * 2))));
    }
    fit.awards['firstWorkout'] = DateTime(2024, 5, 1);
    fit.awardsSeen.add('firstWorkout');
    fit.profile.medals.add('firstWorkout');
    fit.persistNow();
    fit.awards.clear();
    fit.awardsSeen.clear();
    fit.loadFromStore();
    expect(fit.awardWonAt(AwardId.firstWorkout), DateTime(2024, 5, 1));
    expect(fit.hasAward(AwardId.workouts10), isTrue);
    expect(fit.pendingAwards.length, greaterThan(2));
    expect(fit.pendingAwards, isNot(contains(AwardId.firstWorkout)));
    expect(fit.profileMedals, [AwardId.firstWorkout]);
    fit.celebrationsShown(List.of(fit.pendingAwards));
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.pendingAwards, isEmpty);
    fit.resetAllData();
    expect(fit.hasAward(AwardId.workouts10), isFalse);
  });

  test('the closest medals leave out the ones nobody should aim for', () {
    fit.sessions.add(lifted(DateTime(2025, 3, 5, 9)));
    fit.refreshAwards(silent: true);
    final next = fit.closestAwards();
    expect(next.length, 3);
    expect(next.any(fit.hasAward), isFalse);
    expect(next, isNot(contains(AwardId.comeback)));
    expect(fit.awardProgress(next.first), greaterThanOrEqualTo(fit.awardProgress(next.last)));
  });

  test('a few thousand sessions are counted quickly', () {
    final start = DateTime(2016, 1, 1, 9);
    for (var i = 0; i < 3000; i++) {
      fit.sessions.add(i.isEven ? lifted(start.add(Duration(days: i))) : ran(start.add(Duration(days: i)), 6, 2100));
    }
    final watch = Stopwatch()..start();
    for (final id in AwardId.values) {
      fit.awardValue(id);
    }
    final first = watch.elapsedMilliseconds;
    watch.reset();
    for (var i = 0; i < 20; i++) {
      for (final id in AwardId.values) {
        fit.awardValue(id);
      }
    }
    printOnFailure('first $first ms, 20 more ${watch.elapsedMilliseconds} ms');
    debugPrint('medals: first pass $first ms, 20 cached passes ${watch.elapsedMilliseconds} ms');
    expect(first, lessThan(3000));
    expect(watch.elapsedMilliseconds, lessThan(2000));
  });

  Future<void> settle(WidgetTester tester, [int times = 12]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  for (final (size, scale) in [
    (const Size(320, 640), 1.0),
    (const Size(320, 640), 1.3),
    (const Size(360, 780), 1.3),
  ]) {
    testWidgets('medals page, detail and summary fit ${size.width} at $scale', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      for (var i = 1; i <= 4; i++) {
        fit.sessions.add(ran(DateTime.now().subtract(Duration(days: i)), 6, 2000));
      }
      fit.refreshAwards();
      expect(fit.pendingAwards.length, greaterThan(2));
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(milliseconds: 4500));
      await settle(tester, 4);
      expect(find.byType(AwardSummary), findsOneWidget);
      expect(find.byType(AwardCelebration), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(t.medalsSummarySee));
      await settle(tester);
      expect(fit.route, 'awards');
      expect(fit.pendingAwards, isEmpty);
      expect(find.byType(AwardSummary), findsNothing);
      expect(find.text(t.medalsNext.toUpperCase()), findsOneWidget);
      expect(tester.takeException(), isNull);
      final scroll = find.byType(Scrollable).first;
      for (var i = 0; i < 25; i++) {
        await tester.drag(scroll, const Offset(0, -500));
        await tester.pump(const Duration(milliseconds: 100));
        expect(tester.takeException(), isNull);
      }
      for (var i = 0; i < 25; i++) {
        await tester.drag(scroll, const Offset(0, 600));
        await tester.pump(const Duration(milliseconds: 100));
      }
      await settle(tester, 4);
      await tester.ensureVisible(find.text(t.medalCatStart, skipOffstage: false));
      await settle(tester, 4);
      await tester.tap(find.text(t.medalCatStart));
      await settle(tester, 4);
      await tester.scrollUntilVisible(find.text(awardName(AwardId.firstRun)), 120, scrollable: scroll);
      await tester.ensureVisible(find.text(awardName(AwardId.firstRun)));
      await settle(tester, 4);
      await tester.tap(find.text(awardName(AwardId.firstRun)));
      await settle(tester);
      expect(find.byType(PaintedMedalSpin), findsOneWidget);
      await tester.tap(find.byType(PaintedMedalSpin));
      await settle(tester);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      fit.persistNow();
    });
  }

  testWidgets('a painted medal has its own celebration', (tester) async {
    fit.awards['firstRun'] = DateTime.now();
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(),
      home: const Scaffold(body: Center(child: Medal(id: AwardId.firstRun, size: 100))),
    ));
    expect(find.byType(PaintedMedal), findsOneWidget);
    expect(find.byType(Image), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
