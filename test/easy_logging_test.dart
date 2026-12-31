import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/mobility.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/split_screen.dart';
import 'package:gymmane/services/gpx_file.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/calendar_card.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/mobility_sheet.dart';
import 'package:gymmane/widgets/split_names.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession lifted(DateTime at, List<String> ids) => LoggedSession(at, 1800, [
      for (final id in ids) LoggedExercise(id, id, fit.exerciseById(id)!.primary, [LoggedSet(8, 40), LoggedSet(8, 40)]),
    ]);

const push = ['EIeI8Vf', '3d7wHyd', 'rope-tricep-pushdown'];
const legsShoulders = SplitDay(muscles: ['quads', 'hamstrings', 'glutes', 'calves', 'shoulders']);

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
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  DateTime day(int by) => shiftDays(todayDate(), by);

  void planLegsToday() {
    fit.useSplit('ppl6');
    for (var i = 0; i < 7; i++) {
      fit.setSplitDay(day(i).weekday, i == 0 ? legsShoulders : const SplitDay(muscles: ['back', 'biceps']));
    }
  }

  group('a different workout than planned', () {
    test('what was done is recorded, whatever the plan said', () {
      planLegsToday();
      fit.sessions.add(lifted(DateTime.now(), push));
      final did = fit.workOf(fit.sessionsOn(todayDate()));
      expect(did.muscles, unorderedEquals(['chest', 'shoulders', 'triceps']));
      expect(didTitle(did), 'Chest and arms');
      expect(fit.todaySplit, legsShoulders);
    });

    test('the plan moves to the next free day and the week stays as it was', () {
      planLegsToday();
      fit.setSplitDay(day(2).weekday, SplitDay.rest);
      const did = SplitDay(muscles: ['chest', 'shoulders', 'triceps']);
      final to = fit.moveTarget(fit.todaySplit!, did);
      expect(to, day(2));
      fit.swapToday(did, planTo: to);
      expect(fit.todaySplit, did);
      expect(fit.splitOn(day(2)), legsShoulders);
      expect(fit.splitOn(day(9)), SplitDay.rest);
      expect(fit.trainsOn(day(2)), isTrue);
      expect(fit.moveTarget(fit.todaySplit!, did), isNull);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.splitOn(day(2)), legsShoulders);
    });

    test('nothing to move when the plan was followed or there is no free day', () {
      planLegsToday();
      expect(fit.moveTarget(legsShoulders, const SplitDay(muscles: ['quads', 'hamstrings', 'glutes'])), isNull);
      expect(fit.moveTarget(legsShoulders, const SplitDay(muscles: ['chest'])), isNull);
      expect(fit.moveTarget(SplitDay.rest, const SplitDay(muscles: ['chest'])), isNull);
    });

    test('names read the way people say them', () {
      expect(musclesTitle(legsShoulders.muscles), 'Legs + Shoulders');
      expect(didTitle(const SplitDay(muscles: ['chest', 'triceps'])), 'Chest + Triceps');
      expect(didTitle(const SplitDay(sports: ['badminton'])), 'Badminton');
    });
  });

  group('weekly routines', () {
    late String id;
    setUp(() {
      id = fit.createRoutine('Leg day');
      for (final e in const ['qXTaZnJ', 'seated-leg-curl', 'hip-thrust']) {
        fit.toggleRoutineExercise(id, e);
      }
      fit.togglePlanDay(todayDate().weekday, id);
    });

    test('doing something else is noticed and the routine can move', () {
      fit.sessions.add(lifted(DateTime.now(), push));
      final did = fit.workOf(fit.sessionsOn(todayDate()));
      expect(fit.didOtherThanPlanned(did), isTrue);
      final to = fit.moveTarget(fit.workPlannedOn(todayDate()), did);
      expect(to, day(1));
      fit.swapToday(did, planTo: to);
      expect(fit.routinesOn(day(1)).single.id, id);
      expect(fit.didOtherThanPlanned(did), isFalse);
      expect(fit.dayPickOn(day(1)), isNull);
    });

    test('a pick for rest beats the routine, sick days are not free', () {
      fit.useSplit('ppl3');
      fit.setSplitDay(todayDate().weekday, SplitDay.rest);
      fit.pickToday(SplitDay.rest);
      expect(fit.dayPick, SplitDay.rest);
      expect(fit.trainsOn(todayDate()), isFalse);
      fit.pickToday(null);
      fit.useSplit('');
      fit.setDayOff(day(1), 'sick');
      expect(fit.moveTarget(fit.workPlannedOn(todayDate()), const SplitDay(muscles: ['chest'])), day(2));
    });
  });

  group('past days', () {
    test('a workout, weight, mood and sleep land on the chosen day', () {
      final y = day(-1);
      fit.startMuscles(const ['chest'], on: y);
      expect((fit.route, fit.trainStep, fit.logDay), ('train', 'review', y));
      fit.startSession();
      expect(fit.session!.manual, isTrue);
      expect(dayOf(fit.session!.loggedAt!), y);
      fit.discardSession();
      fit.addBodyweight(70);
      fit.addBodyweight(75, at: atClock(y, 8, 0));
      expect(fit.latestBodyweight!.kg, 70);
      expect(fit.profile.weightKg, 70);
    });

    test('an old workout can be done again', () {
      final old = lifted(day(-3).add(const Duration(hours: 9)), push);
      fit.sessions.add(old);
      fit.repeatSession(old);
      expect(fit.session!.exercises.map((e) => e.id), push);
      expect(fit.session!.exercises.first.sets, hasLength(2));
      fit.discardSession();
    });

    test('calendar levels match the days that were trained', () {
      fit.sessions.add(lifted(day(-3).add(const Duration(hours: 9)), push));
      expect(fit.dayLevel(day(-3)), greaterThan(0));
      expect(fit.dayLevel(day(-2)), 0);
      expect(fit.dayLevel(day(1)), 0);
      expect(fit.dayLevel(day(-4000)), 0);
    });
  });

  group('warm up and cool down', () {
    test('every move exists and every muscle has both', () {
      final ids = {for (final e in kExercises) e.id};
      for (final table in [kWarmUps, kCoolDowns]) {
        expect(table.keys, unorderedEquals([for (final m in kMuscles) m.id]));
        for (final moves in table.values) {
          expect(ids, containsAll(moves));
        }
      }
    });

    test('they follow the muscles of the day', () {
      List<String> ids(List<String> m, bool warm) => [for (final x in mobilityFor(m, warm: warm)) x.id];
      expect(ids(const ['chest', 'shoulders', 'triceps'], false), containsAll(['doorway-chest-stretch', 'cross-body-shoulder-stretch']));
      expect(ids(kMuscleSets['legs']!, false),
          containsAll(['standing-quad-stretch', 'hamstring-stretch', 'butterfly-stretch', 'wall-calf-stretch']));
      expect(ids(kMuscleSets['legs']!, true), isNot(contains('scapular-push-up')));
      expect(ids(const ['chest'], true).first, 'jumping-jack');
      for (final set in kMuscleSets.values) {
        expect(ids(set, true).toSet().length, inInclusiveRange(3, kMobilityMoves));
      }
      expect(mobilityFor(const [], sports: const ['outdoor-run'], warm: false).map((m) => m.id), contains('wall-calf-stretch'));
      expect(mobilityFor(const [], warm: true), isNotEmpty);
    });
  });

  test('a first workout starts with common lifts for every muscle', () {
    fit.startMuscles(kMuscleSets['push']!);
    final picks = [for (final e in fit.allExercises) if (fit.sessionPicks.contains(e.id)) e];
    expect(picks, hasLength(6));
    expect(picks.map((e) => e.primary).toSet(), {'chest', 'shoulders', 'triceps'});
    expect(picks.every((e) => e.difficulty != 'Advanced' && fit.kindOf(e) == 'strength'), isTrue);
    fit.closeTrain();
  });

  test('an old home layout is replaced once, a new one is kept', () {
    fit.setHomeOrder(['coach', 'log', 'weekdays']);
    fit.toggleWeekStats();
    final saved = fit.toJson();
    fit.resetAllData();
    fit.tryApplyBackup(saved);
    fit.persistNow();
    fit.loadFromStore();
    expect(fit.homeOrderShown.where((x) => x != 'cycle' && x != 'friends').take(3), ['coach', 'log', 'weekdays']);
    expect(fit.showWeekStats, isTrue);
    Store.instance.save(saved..remove('homeLayout'));
    fit.loadFromStore();
    expect(fit.homeOrderShown.first, 'weekdays');
    expect(fit.showWeekStats, isFalse);
  });

  test('a run goes to Strava with its route and times', () {
    final at = DateTime(2026, 5, 4, 8);
    final run = LoggedSession(at, 600, [
      LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, sec: 600, km: 2)]),
    ], route: RouteTrack(const [RoutePoint(10, 20, t: 0, ele: 5), RoutePoint(10.01, 20.01, t: 300, ele: 6), RoutePoint(10.02, 20, t: 600, ele: 7)]));
    final gpx = gpxOf(run)!;
    expect(gpx, contains('<type>running</type>'));
    final back = parseGpxFiles([gpx]).sessions.single;
    expect(back.route!.points, hasLength(3));
    expect(gpx, contains(at.subtract(const Duration(minutes: 5)).toUtc().toIso8601String()));
    expect(gpxOf(lifted(at, push)), isNull);
  });

  for (final (size, scale) in [(const Size(320, 640), 1.0), (const Size(393, 852), 1.0), (const Size(360, 780), 1.3)]) {
    testWidgets('home, add and day sheets at ${size.width} x$scale', (tester) async {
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

      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f);
        await settle();
        await tester.tap(f);
        await settle();
      }

      fit.nudgeAsked = true;
      planLegsToday();
      fit.setSplitDay(day(1).weekday, SplitDay.rest);
      fit.goHome();
      await tester.pumpWidget(const GymManeApp());
      await settle();
      expect(find.text('Legs + Shoulders'), findsOneWidget);
      if (size.height > 800) {
        expect(tester.getBottomLeft(find.text(t.hmSport)).dy, lessThan(size.height - 84), reason: 'logging needs no scrolling');
      }
      await tap(find.text(sentenceCase(t.thisWeek)));
      for (final n in [1, 15, 28]) {
        expect(find.descendant(of: find.byType(CalendarView), matching: find.text('$n')), findsOneWidget);
      }
      await tap(find.bySemanticsLabel(RegExp(t.calShowWeek)));

      await tester.tap(find.bySemanticsLabel(t.addTitle).last);
      await settle();
      expect(find.byType(AddSheet), findsOneWidget);
      await tap(find.widgetWithText(DayPill, t.nutritionYesterday));
      await tap(find.text(t.logTitle));
      expect(find.text(t.longDate(day(-1))), findsOneWidget);
      await tap(find.widgetWithText(PickChip, t.setPush));
      expect(fit.logDay, day(-1));
      expect(find.text(t.trainLogging(t.longDate(day(-1)))), findsOneWidget);
      fit.closeTrain();
      await settle();

      fit.sessions.add(lifted(DateTime.now(), push));
      fit.goHome();
      await settle();
      expect(find.text('Chest and arms'), findsOneWidget);
      await tap(find.text(t.heroMove('Legs + Shoulders', t.weekdayShort(day(1).weekday))));
      expect(fit.splitOn(day(1)), legsShoulders);

      showMobilitySheet(tester.element(find.byType(Scaffold).first), legsShoulders, warm: false);
      await settle();
      final moves = mobilityFor(legsShoulders.muscles, warm: false);
      await tester.tap(find.byType(PrimaryButton).last);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(t.mobStep(1, moves.length)), findsOneWidget);
      for (final m in moves) {
        for (var s = 0; s < m.seconds; s++) {
          await tester.pump(const Duration(seconds: 1));
        }
      }
      await settle();
      expect(find.text(t.mobCoolDone), findsOneWidget);
      semantics.dispose();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
