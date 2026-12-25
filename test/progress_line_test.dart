import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/progress_line.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/goal_cards.dart';
import 'package:gymmane/widgets/look/laps.dart';
import 'package:gymmane/widgets/look/loads.dart';
import 'package:gymmane/widgets/look/run_line_chart.dart';
import 'package:gymmane/widgets/progress_head.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  DateTime ago(int days) => shiftDays(todayDate(), -days).add(const Duration(hours: 9));

  LoggedSession run(int days, double km, double pace, {bool route = true}) {
    final sec = (km * pace).round();
    return LoggedSession(ago(days), sec, [
      LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, sec: sec, km: km)]),
    ],
        route: !route
            ? null
            : RouteTrack([for (var i = 0; i <= 20; i++) RoutePoint(12.97 + math.sin(i / 5) * 0.01, 77.59 + math.cos(i / 5) * 0.01, t: (sec * i / 20).round())],
                kmSplits: List.filled(km.floor(), pace.round()), efforts: {1000: pace, if (km >= 5) 5000: pace * 5}));
  }

  LoggedSession lift(int days, double kg, {bool easy = false}) => LoggedSession(ago(days), 3000, deload: easy, [
        LoggedExercise(bench, 'Barbell Bench Press', 'chest', [for (var i = 0; i < 3; i++) LoggedSet(8, kg)]),
      ]);

  void add(Iterable<LoggedSession> all) {
    fit.sessions
      ..addAll(all)
      ..sort((a, b) => a.date.compareTo(b.date));
    fit.persistNow();
  }

  String sentence([LineSeries? shown]) => lineNewsText(fit.progressNews(shown ?? fit.progressSeries.firstOrNull));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    fit
      ..setUnits('kg')
      ..onboarded = true
      ..gamification = false;
  });

  group('rules', () {
    test('spans cover every day once, also at the end of a month', () {
      for (final today in [DateTime(2026, 3, 31), DateTime(2026, 5, 31), DateTime(2028, 2, 29), DateTime(2026, 1, 1)]) {
        for (final spans in [monthSpans(today), weekSpans(today), thirtyDaySpans(today)]) {
          expect(spans, hasLength(kLineBuckets));
          expect(spans.last.to, today);
          for (var i = 1; i < spans.length; i++) {
            final after = spans[i - 1].to;
            expect(spans[i].from, DateTime(after.year, after.month, after.day + 1), reason: '$today');
          }
        }
      }
    });

    test('a gain must be larger than the usual ups and downs', () {
      expect(lineGain([1900, 1895], lowIsGood: true, least: kRunGain), isNull);
      expect(lineGain([1935, 1865], lowIsGood: true, least: kRunGain), (gain: 70.0, at: 0));
      expect(lineGain([1865, 1935], lowIsGood: true, least: kRunGain), isNull);
      expect(lineGain([50, null, 51, 51.5, 52, 52.5], lowIsGood: false, least: kLiftGain), (gain: 2.5, at: 0));
      expect(lineGain([1935, 1865, null, null, null], lowIsGood: true, least: kRunGain), isNull);
    });
  });

  group('one true sentence', () {
    test('a runner hears about running first, also when the lifts grew more', () {
      add([for (var d = 150; d >= 0; d -= 5) run(d, 5.2, 372 - (150 - d) * 0.3), for (var d = 149; d >= 0; d -= 5) lift(d, 70 - d * 0.2)]);
      expect(fit.progressSeries.map((s) => s.what), [LineWhat.distance, LineWhat.week, LineWhat.lift, LineWhat.lifted]);
      expect(fit.progressSeries.first.meters, 5000);
      expect(sentence(), startsWith('Your 5 km is '));
      expect(sentence(), contains('faster than in '));
      expect(sentence(fit.progressSeries[2]), contains('kg stronger than in '));
      expect(sentence(fit.progressSeries[1]), contains('in the last 7 days'));
    });

    test('somebody who only lifts sees no running at all', () {
      add([for (var d = 100; d >= 0; d -= 4) lift(d, 70 - d * 0.2)]);
      expect(fit.progressSeries.map((s) => s.what), [LineWhat.lift, LineWhat.lifted]);
      expect(sentence(), startsWith('Barbell Bench Press: '));
    });

    test('slower or lighter is never said, showing up is', () {
      add([for (var d = 160; d >= 0; d -= 4) run(d, 5.2, 360 + (160 - d) * 0.3)]);
      expect(sentence(), 'You trained on 8 days in the last 30');
    });

    test('little data, a long break, only food, nothing', () {
      expect(sentence(), t.pgNone);
      for (var d = 0; d < 9; d++) {
        fit.foodLog.add(FoodEntry(id: '$d', at: ago(d), name: 'Dal', meal: Meal.lunch, per: const Macros(kcal: 200)));
      }
      fit.persistNow();
      expect(sentence(), 'You logged your food on 9 of the last 14 days');
      expect(fit.progressSeries, isEmpty);
      add([run(0, 1.4, 420)]);
      expect(sentence(), 'Your first workout is in');
      expect(fit.progressSeries.first.known, 1);
      fit.sessions.clear();
      add([for (var d = 200; d >= 62; d -= 3) lift(d, 60)]);
      expect(sentence(), contains('workouts are behind you'));
    });

    test('a run without a route counts for its distance, intervals and wild times do not', () {
      add([for (final d in [2, 9, 16]) run(d, 5.0, 360, route: false)]);
      expect(fit.progressSeries.first.values.last, closeTo(1800, 1));
      add([run(1, 5.0, 100, route: false)]);
      expect(fit.progressSeries.first.values.last, closeTo(1800, 1));
    });

    test('light workouts do not make the lift line jump', () {
      final easy = lift(1, 20, easy: true);
      add([lift(20, 60), lift(9, 62), easy]);
      expect(fit.progressSeries.first.values.nonNulls.last, greaterThan(70));
    });
  });

  test('the newest best is the last one that really beat something', () {
    add([lift(30, 60), lift(20, 62), lift(10, 61)]);
    expect(fit.newestRecord!.session, fit.sessions[1]);
    add([run(8, 5.2, 400), run(3, 5.2, 380)]);
    expect(fit.newestRecord!.meters, 5000);
    fit.sessions.clear();
    add([lift(2, 60)]);
    expect(fit.newestRecord, isNull);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> open(WidgetTester tester, Size size, double scale) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
    fit.goProgress();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  testWidgets('the running chart comes first, the goal is on it and a tap opens the run', (tester) async {
    add([for (var d = 150; d >= 0; d -= 5) run(d, 5.2, 372 - (150 - d) * 0.3), for (var d = 149; d >= 0; d -= 5) lift(d, 70 - d * 0.2)]);
    fit.setRunAim(RunAim(5, sec: 1500, at: todayDate()));
    await open(tester, const Size(393, 6000), 1);
    final chart = tester.widget<RunLineChart>(find.byType(RunLineChart));
    expect(chart.goal!.title, 'Goal 25:00');
    expect(chart.lines.single.lowIsGood, isTrue);
    expect(find.byType(Laps), findsOneWidget);
    expect(find.byType(Loads), findsOneWidget);
    expect(find.byType(GoalCard), findsOneWidget);
    await tester.tap(find.text(t.pgWeek));
    await settle(tester);
    expect(tester.widget<RunLineChart>(find.byType(RunLineChart)).goal, isNull);
    await tester.tap(find.text('5 km').first);
    await settle(tester);
    chart.onOpen!(0, 5);
    await settle(tester);
    expect(fit.route, 'workout');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3), (Size(393, 852), 1.0), (Size(820, 1180), 1.0)]) {
    testWidgets('Progress fits ${size.width.round()}x${size.height.round()} at $scale for everybody', (tester) async {
      await open(tester, size, scale);
      for (final people in <void Function()>[
        () {},
        () => add([run(0, 0.4, 420)]),
        () => add([for (var d = 100; d >= 0; d -= 4) lift(d, 70 - d * 0.2)]),
        () => add([for (var d = 100; d >= 0; d -= 4) run(d, 5.2, 360)]),
        () => add([for (var d = 200; d >= 62; d -= 3) lift(d, 60)]),
      ]) {
        fit.sessions.clear();
        people();
        fit.goHome();
        await settle(tester);
        fit.goProgress();
        await settle(tester);
        expect(find.byType(ProgressHead), findsOneWidget);
        for (var i = 0; i < 3; i++) {
          await tester.drag(find.byType(ListView).first, Offset(0, -size.height * 0.7));
          await tester.pump(const Duration(milliseconds: 300));
        }
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }

  test('years of data are read quickly and only once', () {
    add([
      for (var d = 1800; d >= 0; d--)
        if (d % 2 == 0) lift(d, 60 + (1800 - d) / 100),
      for (var d = 1799; d >= 0; d -= 6) run(d, 5.2, 380),
    ]);
    expect(fit.sessions.length, greaterThan(1190));
    final watch = Stopwatch()..start();
    fit.progressSeries;
    fit.newestRecord;
    expect(watch.elapsedMilliseconds, lessThan(1500));
    watch.reset();
    for (var i = 0; i < 50; i++) {
      fit.progressSeries;
      fit.newestRecord;
    }
    expect(watch.elapsedMilliseconds, lessThan(100));
  });
}
