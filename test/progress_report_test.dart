import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/nutrition.dart' show Tracker;
import 'package:gymmane/models/progress_report.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/app_updater.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reports.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/progress_report_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime day(int y, int m, [int d = 1]) => DateTime(y, m, d);

ReportWorkout lift(DateTime d, {double kg = 50, String muscle = 'chest', int sets = 3}) =>
    ReportWorkout(d, seconds: 3000, muscles: {muscle: sets}, lifts: {'bench': kg});

ReportLog every(DateTime from, DateTime to, int step, {double Function(int i)? kg}) {
  final list = <ReportWorkout>[];
  var i = 0;
  for (var d = from; d.isBefore(to); d = addDays(d, step)) {
    list.add(lift(d, kg: kg?.call(i) ?? 50));
    i++;
  }
  return ReportLog(workouts: list);
}

List<String> ids(List<ProgressPeriod> list) => [for (final p in list) p.id];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('when reports come', () {
    test('a new person has none', () {
      expect(reportPeriods(const ReportLog(), day(2026, 5, 5)), isEmpty);
      final log = ReportLog(workouts: [lift(day(2026, 5, 4))]);
      expect(reportPeriods(log, day(2026, 5, 5)), isEmpty);
      expect(ids(reportPeriods(log, day(2026, 5, 11))), ['w:2026-05-04']);
    });

    test('months of different length and leap years', () {
      expect(addMonths(day(2024, 2, 29), 12), day(2025, 2, 28));
      expect(addMonths(day(2023, 11, 30), 3), day(2024, 2, 29));
      expect(addMonths(day(2026, 1, 31), 1), day(2026, 2, 28));
      expect([for (var i = 0; i < 6; i++) milestoneMonths(i)], [3, 6, 9, 12, 24, 36]);
      final feb = reportPeriods(every(day(2024, 2, 1), day(2024, 3, 1), 2), day(2024, 3, 1))
          .where((p) => p.kind == ProgressKind.monthly)
          .single;
      expect((feb.from, feb.last), (day(2024, 2, 1), day(2024, 2, 29)));
    });

    test('a day that is shorter or longer than 24 hours still counts as one', () {
      expect(calendarDays(day(2026, 3, 1), day(2026, 4, 1)), 31);
      expect(calendarDays(day(2026, 10, 1), day(2026, 11, 1)), 31);
      for (var d = day(2026, 1, 1); d.year == 2026; d = addDays(d, 1)) {
        expect(d.hour, 0, reason: '$d');
        expect(calendarDays(d, addDays(d, 7)), 7);
      }
    });

    test('a person with gaps gets no report for an empty time', () {
      final log = ReportLog(workouts: [
        for (var i = 0; i < 4; i++) lift(day(2026, 1, 5 + i * 7)),
        for (var i = 0; i < 4; i++) lift(day(2026, 4, 6 + i * 7)),
      ]);
      final found = ids(reportPeriods(log, day(2026, 5, 2)));
      expect(found, containsAll(['m:2026-01', 'm:2026-04']));
      expect(found, isNot(contains('m:2026-02')));
      expect(found, isNot(contains('s:3')), reason: 'under eight workouts in the last weeks');
      final stopped = every(day(2026, 1, 1), day(2026, 2, 1), 2);
      expect(ids(reportPeriods(stopped, day(2026, 4, 2))), isNot(contains('s:3')), reason: 'stopped long ago');
    });

    test('only runs, and only food, still count', () {
      final runs = ReportLog(workouts: [
        for (var i = 0; i < 40; i++)
          ReportWorkout(addDays(day(2026, 1, 1), i * 3), seconds: 1800, runKm: 5, runSec: i < 20 ? 2000 : 1800, timedKm: 5),
      ]);
      final three = reportPeriods(runs, day(2026, 4, 2)).firstWhere((p) => p.id == 's:3');
      final r = buildReport(runs, three);
      expect((r.runs, r.lifts.isEmpty, r.pace!.then > r.pace!.now), (30, true, true));
      final food = ReportLog(food: {for (var i = 0; i < 100; i++) addDays(day(2026, 1, 1), i)});
      final got = reportPeriods(food, day(2026, 4, 2));
      expect(ids(got), containsAll(['s:3', 'm:2026-03', 'w:2026-03-23']));
      final f = buildReport(food, got.firstWhere((p) => p.id == 's:3'));
      expect((f.workouts, f.foodDays, f.next), (0, 90, NextStep.tryWorkout));
    });

    test('imported history starts the count, and only the newest is offered', () {
      final log = every(day(2024, 3, 10), day(2026, 3, 20), 3);
      final today = day(2026, 3, 20);
      final all = reportPeriods(log, today);
      expect(ids(all), containsAll(['s:3', 's:12', 's:24', 'm:2024-04']));
      final due = dueReport(all, today);
      expect(due.show!.id, 's:24');
      expect(dueReport(all, today, since: today).show, isNull, reason: 'the app was opened today for the first time');
    });

    test('several on one day show only the biggest, and only once', () {
      final log = every(day(2026, 3, 1), day(2026, 6, 1), 2);
      final today = day(2026, 6, 1);
      final all = reportPeriods(log, today);
      final due = dueReport(all, today);
      expect(due.show!.id, 's:3');
      expect(due.covered.map((p) => p.id), containsAll(['s:3', 'm:2026-05', 'w:2026-05-25']));
      expect(dueReport(all, today, seen: {for (final p in due.covered) p.id}).show, isNull);
      expect(dueReport(all, today, off: {ProgressKind.milestone}).show!.id, 'm:2026-05');
      expect(dueReport(all, today, off: {...ProgressKind.values}).show, isNull);
    });
  });

  group('what is in them', () {
    test('a month is compared with the whole month before', () {
      final log = ReportLog(workouts: [
        for (final d in [2, 9, 16, 23]) lift(day(2026, 1, d), kg: 50),
        for (final d in [3, 10, 17]) lift(day(2026, 2, d), kg: 55),
      ], weights: [
        (day(2026, 2, 1), 80.0),
        (day(2026, 2, 27), 79.0),
      ]);
      final all = reportPeriods(log, day(2026, 3, 1));
      final feb = buildReport(log, all.firstWhere((p) => p.id == 'm:2026-02'));
      expect((feb.workouts, feb.workoutsBefore, feb.quieter), (3, null, false),
          reason: 'January is only half a month here: logging began on the 2nd');
      final from1 = ReportLog(workouts: [lift(day(2026, 1, 1), kg: 50), ...log.workouts]);
      final fair = buildReport(from1, reportPeriods(from1, day(2026, 3, 1)).firstWhere((p) => p.id == 'm:2026-02'));
      expect((fair.workoutsBefore, fair.quieter, fair.best!.then, fair.best!.now), (5, true, 50.0, 55.0));
      expect(feb.weights.length, 2);
    });

    test('three months: then and now, habits only when the data shows them', () {
      final log = every(day(2026, 1, 1), day(2026, 4, 1), 2, kg: (i) => 40 + i * .5);
      final sleep = {for (var i = 0; i < 90; i++) addDays(day(2026, 1, 1), i): i.isEven ? 8.0 : 5.0};
      final with_ = ReportLog(workouts: log.workouts, sleep: sleep);
      final three = reportPeriods(with_, day(2026, 4, 1)).firstWhere((p) => p.id == 's:3');
      final r = buildReport(with_, three);
      expect(r.lifts.single.now, greaterThan(r.lifts.single.then));
      expect(r.sleepHabit, (rested: 100, short: 0));
      expect(r.weeksInARow, greaterThan(10));
      expect(r.next, NextStep.addMuscle);
      expect(buildReport(log, three).sleepHabit, isNull);
    });
  });

  group('story pages', () {
    test('no page is thin, and the last one is never a single block', () {
      expect(packPages(const [], 600), isEmpty);
      expect(packPages(const [200, 100, 250, 180, 60, 90], 600), [
        [0, 1, 2],
        [3, 4, 5],
      ]);
      expect(packPages(const [226, 84, 279, 190, 100], 600), [
        [0, 1],
        [2, 3, 4],
      ], reason: 'a few points over is better than one long page');
      expect(packPages(const [200, 100], 600), [
        [0, 1],
      ]);
      for (var seed = 0; seed < 300; seed++) {
        final heights = [for (var i = 0; i < 2 + seed % 8; i++) 40.0 + (seed * 37 + i * 131) % 420];
        final pages = packPages(heights, 560);
        expect([for (final p in pages) ...p], [for (var i = 0; i < heights.length; i++) i]);
        expect(pages.length, lessThanOrEqualTo(kStoryPages));
        if (pages.length == 1) continue;
        for (final p in pages) {
          expect(p.fold(0.0, (a, i) => a + heights[i]) + 12 * (p.length - 1), greaterThanOrEqualTo(560 * kPageFill),
              reason: '$heights $pages');
        }
        expect(pages.last.length, greaterThan(1), reason: '$heights $pages');
      }
    });
  });

  group('in the app', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.gamification = false;
      fit.setLanguage('en');
      Guide.instance = Guide();
      ProgressReports.instance = ProgressReports();
      AppUpdater.instance = AppUpdater(repo: 'https://github.com/someone/app');
    });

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

    void train(int weeks) {
      for (var i = weeks * 3; i > 0; i--) {
        final at = shiftDays(todayDate(), -i * 7 ~/ 3).add(const Duration(hours: 12));
        fit.sessions.add(LoggedSession(at, 3000, [
          LoggedExercise('EIeI8Vf', 'Bench', 'chest', [for (var s = 0; s < 3; s++) LoggedSet(8, 80.0 - i * .5)])
        ]));
      }
      fit.addBodyweight(72);
      fit.sessions.sort((a, b) => a.date.compareTo(b.date));
    }

    void installedLongAgo() => Store.instance.setNote('progressReports', '{"since":"2000-01-01"}');

    test('weight stays out for those who turned it off or told of an eating disorder', () {
      fit.addBodyweight(70);
      expect(ProgressReports.collect().weights, hasLength(1));
      fit.trackers.remove(Tracker.weight);
      expect(ProgressReports.collect().weights, isEmpty);
      fit.trackers.add(Tracker.weight);
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      expect(ProgressReports.collect().weights, isEmpty);
      expect(ProgressReports.collect().food, isEmpty);
    });

    test('seen and switches are saved, and reset clears them', () {
      train(20);
      installedLongAgo();
      ProgressReports.instance.init();
      final shown = ProgressReports.instance.take();
      expect(shown, isNotNull);
      ProgressReports.instance.setShown(ProgressKind.weekly, false);
      final again = ProgressReports()..init();
      expect(again.seen, contains(shown!.id));
      expect(again.shows(ProgressKind.weekly), isFalse);
      expect(again.due, isNull);
      ProgressReports.instance = again;
      fit.resetAllData();
      expect(again.seen, isEmpty);
      expect(again.off, isEmpty);
      expect(again.since, todayDate());
    });

    test('the three switches travel with a backup', () {
      ProgressReports.instance.setShown(ProgressKind.weekly, false);
      final backup = fit.exportJson();
      ProgressReports.instance.setShown(ProgressKind.weekly, true);
      ProgressReports.instance.setShown(ProgressKind.monthly, false);
      expect(fit.importJson(backup), isTrue);
      expect(ProgressReports.instance.off, {ProgressKind.weekly});
      final older = jsonDecode(backup) as Map<String, dynamic>;
      older.remove('reportsOff');
      (older['data'] as Map?)?.remove('reportsOff');
      expect(fit.importJson(jsonEncode(older)), isTrue);
      expect(ProgressReports.instance.off, {ProgressKind.weekly}, reason: 'an older backup says nothing about it');
    });

    for (final (w, h) in const [(320.0, 640.0), (360.0, 780.0)]) {
      testWidgets('every report opens and can be shared at ${w.toInt()}', (tester) async {
        final handle = tester.ensureSemantics();
        tester.view
          ..physicalSize = Size(w, h)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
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

        train(56);
        for (var i = 0; i < 90; i++) {
          final wake = shiftDays(todayDate(), -i).add(const Duration(hours: 7));
          fit.saveSleep(bed: wake.subtract(Duration(hours: i.isEven ? 8 : 5)), wake: wake);
        }
        installedLongAgo();
        ProgressReports.instance.init();
        final periods = ProgressReports.instance.periods();
        await tester.pumpWidget(const GymManeApp());
        await settle();
        final host = tester.element(find.byType(Scaffold).first);
        for (final id in ['w:', 'm:', 's:3', 's:12']) {
          final p = periods.firstWhere((x) => x.id.startsWith(id));
          openProgressReport(host, p);
          await settle();
          if (p.months >= 6) {
            expect(find.byType(ReportStory), findsOneWidget);
            var pages = 1;
            while (find.text(t.repNextPage).evaluate().isNotEmpty) {
              await tester.tap(find.text(t.repNextPage));
              await settle();
              pages++;
            }
            expect(pages, inInclusiveRange(2, 5));
          }
          final share = find.text(t.repShare).evaluate().isNotEmpty ? find.text(t.repShare) : find.text(t.chShare);
          await tester.ensureVisible(share);
          await settle();
          await tester.tap(share);
          await settle();
          expect(find.byType(ReportShareCard), findsOneWidget, reason: id);
          Navigator.of(host).popUntil((r) => r.isFirst);
          await settle();
        }
        fit.goProgress();
        await settle();
        await tester.scrollUntilVisible(find.text(t.repSeeAll), 300, scrollable: find.byType(Scrollable).first);
        await tester.ensureVisible(find.text(t.repSeeAll));
        await settle();
        await tester.tap(find.text(t.repSeeAll));
        await settle();
        await tester.tap(find.text(t.repSetting));
        await settle();
        await tester.tap(find.text(t.repWeekly));
        await settle();
        expect(ProgressReports.instance.shows(ProgressKind.weekly), isFalse);
        handle.dispose();
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(minutes: 3));
      });
    }

    testWidgets('it comes once when Home is opened, never during a workout', (tester) async {
      tester.view
        ..physicalSize = const Size(360, 780)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Future<void> settle() async {
        for (var i = 0; i < 16; i++) {
          await tester.pump(const Duration(milliseconds: 250));
        }
      }

      train(20);
      installedLongAgo();
      Guide.instance = Guide()
        ..init()
        ..markNews();
      ProgressReports.instance.init();
      expect(ProgressReports.instance.due, isNotNull);
      final name = reportName(ProgressReports.instance.due!);
      fit.startMuscles(const ['chest']);
      fit.startSession();
      await tester.pumpWidget(const GymManeApp());
      await settle();
      expect(find.text(name), findsNothing);
      fit.discardSession();
      fit.goHome();
      await settle();
      expect(find.text(name), findsOneWidget);
      Navigator.of(tester.element(find.text(name))).pop();
      await settle();
      expect(find.text(name), findsNothing);
      expect(ProgressReports.instance.due, isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 3));
    });
  });
}
