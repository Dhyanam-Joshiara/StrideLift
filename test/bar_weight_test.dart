import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/bar_weight.dart';
import 'package:gymmane/models/place.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/tool_detail_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/lanes.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/widgets/workout/bar_sheet.dart';
import 'package:gymmane/widgets/workout/bar_words.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const incline = '3TZduzM';
const bench = 'EIeI8Vf';
const squat = 'qXTaZnJ';
const rowing = 'eZyBC3j';
const smith = 'trqKQv2';
const landmine = 'landmine-press';

LoggedSession log(int daysAgo, Map<String, List<(int, double)>> lifts, {SetKind kind = SetKind.normal}) {
  final day = DateTime.now().subtract(Duration(days: daysAgo));
  final s = LoggedSession(DateTime(day.year, day.month, day.day, 12), 3000, [
    for (final e in lifts.entries)
      LoggedExercise(e.key, fit.exerciseById(e.key)!.name, fit.exerciseById(e.key)!.primary,
          [for (final x in e.value) LoggedSet(x.$1, x.$2, kind: kind)]),
  ]);
  fit.sessions
    ..add(s)
    ..sort((a, b) => a.date.compareTo(b.date));
  fit.persistNow();
  return s;
}

List<double> weights(String id) => [
      for (final s in fit.sessions)
        for (final e in s.exercises)
          if (e.id == id) ...e.sets.map((x) => x.weight),
    ];

Map<String, dynamic> saved() => jsonDecode(fit.exportJson()) as Map<String, dynamic>;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.startCountdown = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
  });

  tearDown(() {
    if (fit.session != null) fit.discardSession();
  });

  group('which exercises have a bar', () {
    test('every exercise of the catalogue has the kind we chose', () {
      for (final e in kExercises) {
        final kind = barKindOf(e.id, equipment: e.equipment, name: e.name);
        final name = e.name.toLowerCase();
        if (name.contains('smith')) {
          expect(kind, BarKind.smith, reason: e.name);
        } else if (name.contains('landmine') || e.id == 'meadows-row') {
          expect(kind, BarKind.landmine, reason: e.name);
        } else if (name.contains('trap bar')) {
          expect(kind, BarKind.trap, reason: e.name);
        } else if (e.id == '7M66AVi' || e.equipment != 'Barbell') {
          expect(kind, BarKind.none, reason: e.name);
        } else {
          expect(kind, anyOf(BarKind.straight, BarKind.curl), reason: e.name);
        }
      }
    });

    test('own exercises are read by their name', () {
      BarKind of(String name, [String equipment = 'Barbell']) => barKindOf('custom-1', equipment: equipment, name: name);
      expect(of('My EZ bar curl'), BarKind.curl);
      expect(of('Hex bar carry'), BarKind.trap);
      expect(of('T-Bar row'), BarKind.landmine);
      expect(of('T-Bar Row', 'Machine'), BarKind.none);
      expect(of('Smith press', 'Machine'), BarKind.smith);
      expect(of('Pin press'), BarKind.straight);
      expect(of('Trap bar', 'Dumbbell'), BarKind.none);
    });

    test('the usual weights, in kilos and in pounds', () {
      expect(fit.barKgOf(bench), 20);
      expect(fit.barKgOf('trap-bar-deadlift'), 25);
      expect(fit.barKgOf(landmine), 10, reason: 'one end stays on the floor');
      expect(fit.barKgOf(smith), 0);
      expect(fit.barKgOf('SpYC0Kp'), 0);
      fit.setUnits('lb');
      expect(fit.barFor(bench), 45);
      expect(fit.barFor('trap-bar-deadlift'), 55);
      fit.setUnits('kg');
      fit.setExerciseUnits(bench, 'lb');
      expect(barLine(bench, fit.lbToKg(45)), 'Only the 45 lb bar');
      expect(barLine(bench, fit.lbToKg(65)), '45 lb bar + 10 lb each side');
    });

    test('a place with its own bar counts, also for the landmine', () {
      fit.places.add(GymPlace(id: 'p', name: 'Home', equipment: const {'Barbell'}, plates: {5: 1}, bar: 12));
      fit.activePlaceId = 'p';
      expect(fit.barKgOf(bench), 12);
      expect(fit.barKgOf(landmine), 6);
      expect(barLine(bench, 22), '12 kg bar + 5 kg each side');
      fit.shareBar(15);
      expect(fit.places.first.bar, 15);
      expect(fit.plateBar, isNull);
      expect(fit.barKgOf(squat), 15);
    });
  });

  group('the line under the open set', () {
    test('always says what is on the bar', () {
      expect(barLine(bench, 20), 'Only the 20 kg bar');
      expect(barLine(bench, 30), '20 kg bar + 5 kg each side');
      expect(barLine(bench, 70), '20 kg bar + 25 kg each side');
      expect(barLine(bench, 80), '20 kg bar + 30 kg each side (25 + 5)');
      expect(barLine(bench, 61), '20 kg bar + plates. Closest you can load: 60 kg');
      expect(barLine(bench, 10), 'Less than the 20 kg bar. Only plates?');
      expect(barLine(landmine, 10), 'Only the bar, about 10 kg');
      expect(barLine(landmine, 25), 'About 10 kg of bar + 15 kg on the end');
      expect(barLine(smith, 40), 'The bar is not counted');
      expect(barLine('SpYC0Kp', 20), isNull);
      fit.setBarKg(smith, 15);
      expect(barLine(smith, 35), '15 kg bar + 10 kg each side');
      fit.setBarKg(bench, 0);
      expect(barLine(bench, 30), 'The bar is not counted');
    });

    test('no bar for reps only, and an own machine weight still counts', () {
      fit.toggleRepsOnly(bench);
      expect(barLine(bench, 0), isNull);
      expect(fit.countedBar(bench), 0);
      const press = '10Z2DXU';
      expect(barLine(press, 100), isNull);
      fit.setExerciseBar(press, 50);
      expect(barLine(press, 100), startsWith('50 kg machine + 25 kg each side'));
    });
  });

  group('typing only the plates', () {
    test('the saved weight stays the whole weight', () {
      fit.startWithExercise(bench);
      fit.setPlatesOnly(true);
      final st = fit.session!.exercises.first.sets.first;
      expect(st.weight, 20);
      expect(fit.typedKg(bench, st.weight), 0);
      fit.setSessionWeight(0, 0, fit.wholeKg(bench, 10, plates: true));
      expect(st.weight, 30);
      expect(barLine(bench, 30), 'With the 20 kg bar: 30 kg, 5 each side');
      fit.setSessionWeight(0, 0, fit.lessKg(bench, 30));
      expect(fit.typedKg(bench, st.weight), 7.5);
      for (var i = 0; i < 9; i++) {
        fit.setSessionWeight(0, 0, fit.lessKg(bench, st.weight));
      }
      expect(st.weight, 20, reason: 'less than no plates does not exist');
      fit.setSessionWeight(0, 0, 40);
      fit.addWarmupSets(0);
      expect(fit.session!.exercises.first.sets.where((s) => !s.counts).map((s) => s.weight), [20, 25, 32.5]);
      final at = fit.session!.exercises.first.sets.indexWhere((s) => s.counts);
      fit.tapSet(0, at);
      fit.finishSession();
      expect(fit.sessions.last.exercises.first.topWeight, 40);
      expect(fit.sessions.last.exercises.first.bar, 20);
      expect(saved()['sessions'].last['ex'][0]['s'][0]['w'], 40);
    });

    test('odd bars step from the bar, so the plates stay whole', () {
      fit.setBarKg(bench, 8);
      fit.startWithExercise(bench);
      fit.bumpSessionWeight(0, 0, 1);
      expect(fit.session!.exercises.first.sets.first.weight, 10.5);
    });

    test('a workout with plate numbers moves along when plates only is chosen, and undo works', () {
      log(3, {incline: [(10, 10), (12, 7.5)]});
      fit.startWithExercise(incline);
      List<double> now() => [for (final s in fit.session!.exercises.first.sets) s.weight];
      expect(now(), [10, 7.5]);
      final undo = fit.startTypingPlates();
      expect(now(), [30, 27.5]);
      undo!();
      expect(now(), [10, 7.5]);
      fit.discardSession();
      fit.startWithExercise(incline);
      expect(now(), [30, 27.5], reason: 'openers follow what the person types');
      fit.setSessionWeight(0, 0, 50);
      fit.copyPreviousSet(0, 0);
      expect(now().first, 30);
    });

    test('another bar keeps the plates', () {
      fit.setPlatesOnly(true);
      fit.startWithExercise(bench);
      fit.setSessionWeight(0, 0, 30);
      final undo = fit.changeBar(() => fit.setBarKg(bench, 15));
      expect(fit.session!.exercises.first.sets.first.weight, 25);
      undo!();
      expect(fit.session!.exercises.first.sets.first.weight, 30);
      fit.setPlatesOnly(false);
      fit.changeBar(() => fit.setBarKg(bench, 20));
      expect(fit.session!.exercises.first.sets.first.weight, 30);
    });

    test('it is remembered, in the backup too', () {
      fit.setPlatesOnly(true);
      fit.setBarKg(squat, 25);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.platesOnly, isTrue);
      expect(fit.barKgOf(squat), 25);
      final raw = fit.exportJson();
      fit.resetAllData();
      expect(fit.platesOnly, isFalse);
      expect(fit.importJson(raw), isTrue);
      expect(fit.platesOnly, isTrue);
    });
  });

  test('one bar for all barbell exercises leaves other bars alone', () {
    fit.setBarKg(bench, 18);
    fit.setBarKg(smith, 12);
    fit.shareBar(15);
    expect([bench, squat, rowing].map(fit.barKgOf), everyElement(15));
    expect(fit.barKgOf(smith), 12);
    expect(fit.barKgOf('trap-bar-deadlift'), 25);
  });

  group('old numbers', () {
    test('the switch day is found by a jump of more than half a bar', () {
      DateTime d(int n) => DateTime(2026, 1, n);
      expect(barSwitchDay([(day: d(1), kg: 10), (day: d(2), kg: 15)], 20), isNull);
      expect(barSwitchDay([(day: d(1), kg: 15), (day: d(2), kg: 17.5), (day: d(3), kg: 20), (day: d(4), kg: 22.5)], 20), isNull);
      expect(barSwitchDay([(day: d(1), kg: 10), (day: d(2), kg: 30), (day: d(3), kg: 32.5)], 20), d(1));
      expect(barSwitchDay([(day: d(1), kg: 40)], 20), isNull);
    });

    test('asked once on that exercise, warm-ups alone do not count', () {
      log(9, {bench: [(10, 12.5)]}, kind: SetKind.warmup);
      expect(fit.askOldBar(bench), isNull);
      log(4, {incline: [(10, 10), (12, 7.5)], squat: [(8, 10)]});
      expect(fit.askOldBar(incline), 10);
      fit.startWithExercise(incline);
      expect(fit.oldBarAsk(0), 10);
      expect(fit.hintFor(0), isNull, reason: 'one voice');
      expect(fit.closeToRecord(0, 0), isNull);
      fit.answeredOldBar([incline], later: true);
      expect(fit.oldBarAsk(0), isNull);
      expect(fit.askOldBar(squat), isNull, reason: 'not twice on one day');
      expect(fit.hintFor(0), isNull, reason: 'nothing under the bar is suggested');
      fit.persistNow();
      fit.discardSession();
      fit.loadFromStore();
      expect(fit.askOldBar(incline), isNull);
      fit.setBarKg(squat, 10);
      expect(fit.oldBarLift(squat)!.low, 0, reason: 'a lighter bar is fine');
    });

    test('all numbers of the exercise get the bar, also goals, plans and lighter parts', () {
      final s = log(6, {incline: [(10, 10), (12, 7.5)], rowing: [(10, 40)]});
      s.exercises.first.sets.add(LoggedSet(8, 10, parts: const [(reps: 4, weight: 5)]));
      fit.exerciseGoals[incline] = (target: 25, due: null, reps: 1, at: null);
      fit.routines.add(Routine('r', 'R', [incline, rowing])
        ..plan[incline] = const [PlannedSet(reps: 8, weightKg: 12.5), PlannedSet(reps: 8)]
        ..plan[rowing] = const [PlannedSet(reps: 8, weightKg: 45)]);
      fit.persistNow();
      expect(fit.oldBarLifts.map((l) => (l.id, l.low > 0)), [(incline, true), (rowing, false)]);
      fit.countOldBars({incline: null});
      expect(weights(incline), [30, 27.5, 30]);
      expect(s.exercises.first.sets.last.parts.single.weight, 25);
      expect(weights(rowing), [40]);
      expect(fit.exerciseGoals[incline]!.target, 45);
      expect(fit.routineById('r')!.plan[incline]!.map((p) => p.weightKg), [32.5, null]);
      expect(fit.routineById('r')!.plan[rowing]!.first.weightKg, 45);
      expect(fit.bestSet(incline)!.set.weight, 30);
      expect(fit.askOldBar(incline), isNull);
    });

    test('later whole weights stay when only the first part was plates', () {
      log(20, {squat: [(8, 15)]});
      log(15, {squat: [(8, 17.5)]});
      log(9, {squat: [(8, 40)]});
      final lift = fit.oldBarLift(squat)!;
      expect(lift.until, isNotNull);
      fit.countOldBars({squat: lift.until});
      expect(weights(squat), [35, 37.5, 40]);
    });

    test('undo brings back exactly the old numbers, also after closing the app', () {
      log(20, {incline: [(10, 7.55)]});
      log(9, {incline: [(10, 10), (12, 0)], squat: [(5, 12.5)]});
      fit.exerciseGoals[squat] = (target: 15, due: null, reps: 1, at: null);
      fit.persistNow();
      final before = saved();
      fit.countOldBars({incline: null, squat: null});
      expect(weights(incline), [27.55, 30, 20]);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.oldBarUndo!.sets, 4);
      fit.sessions.last.exercises.first.sets.add(LoggedSet(3, 60));
      fit.undoOldBars();
      expect(weights(incline), [7.55, 10, 0, 60], reason: 'a set changed later is left alone');
      expect(weights(squat), [12.5]);
      expect(fit.exerciseGoals[squat]!.target, 15);
      expect(fit.oldBarUndo, isNull);
      fit.sessions.last.exercises.first.sets.removeLast();
      fit.sessions.last.exercises.first.bar = null;
      expect(saved()['sessions'], before['sessions']);
    });

    test('never added twice: again, after a backup and after a sync', () {
      log(9, {incline: [(10, 10)]});
      final old = saved();
      fit.countOldBars({incline: null});
      fit.countOldBars({incline: null});
      expect(weights(incline), [30]);
      expect(fit.oldBarLift(incline), isNull);
      final done = saved();
      final mine = SyncLedger()..observe(old, 1);
      mine.observe(done, 2);
      final merged = mergeTracked(done, old, incomingNewer: true, mine: mine, theirs: SyncLedger()..observe(old, 1)).state;
      expect(fit.importJson(jsonEncode(merged)), isTrue);
      expect(weights(incline), [30]);
      expect(fit.askOldBar(incline), isNull);
      expect(fit.importJson(jsonEncode(old)), isTrue);
      expect(weights(incline), [10]);
      expect(fit.askOldBar(incline), 10, reason: 'an old backup asks again');
      fit.countOldBars({incline: null});
      expect(weights(incline), [30]);
    });

    test('no storm of medals and records', () {
      fit.gamification = true;
      for (var i = 1; i <= 12; i++) {
        log(i * 3, {incline: [(10, 10), (10, 10), (10, 10), (10, 10)]});
      }
      fit.refreshAwards(silent: true);
      fit.markAwardsSeen();
      fit.pendingAwards.clear();
      final had = {...fit.awards.keys};
      fit.countOldBars({incline: null});
      expect(fit.awards.length, greaterThan(had.length), reason: 'ten tonnes are lifted now');
      expect(fit.pendingAwards, isEmpty);
      expect(fit.unseenAwards, isEmpty);
      fit.loadFromStore();
      expect(fit.pendingAwards, isEmpty);
      fit.undoOldBars();
      expect(fit.awards.keys.toSet(), had);
      fit.countOldBars({incline: null});
      fit.startWithExercise(incline);
      fit.tapSet(0, 0);
      fit.finishSession();
      expect(fit.summaryPrs, 0);
    });

    test('a workout logged with the bar is never asked about', () {
      fit.startWithExercise(bench);
      fit.tapSet(0, 0);
      fit.finishSession();
      fit.saveAndExit();
      expect(fit.sessions.single.exercises.single.bar, 20);
      fit.setBarKg(bench, 25);
      expect(fit.oldBarLift(bench), isNull);
      final s = log(3, {incline: [(10, 25)]});
      fit.resumeLoggedSession(s);
      fit.finishSession();
      expect(fit.sessions.firstWhere((x) => x.exercises.single.id == incline).exercises.single.bar, isNull,
          reason: 'an old log that is only edited stays unknown');
    });
  });

  group('suggestions', () {
    test('the first time starts with the empty bar', () {
      for (final (id, kg) in [(bench, 20.0), (landmine, 10.0), ('trap-bar-deadlift', 25.0)]) {
        expect(fit.starterWeight(id), kg);
      }
      fit.startWithExercise(landmine);
      expect(fit.barWeightNote(landmine), isNull, reason: 'the landmine bar is only about half');
      expect(barLine(landmine, fit.session!.exercises.first.sets.first.weight), 'Only the bar, about 10 kg');
    });

    test('nothing goes under the bar', () {
      log(3, {bench: [(8, 22.5), (8, 22.5), (8, 22.5)]});
      expect(fit.stepsFor(bench).down(20), 20);
      expect(fit.stepsFor(bench).near(22.5, 0.7), 20);
      fit.startWithExercise(bench);
      fit.addWarmupSets(0);
      expect(fit.session!.exercises.first.sets.map((s) => s.weight), everyElement(greaterThanOrEqualTo(20)));
      expect(fit.lighterPart(bench, 8, 22.5).weight, 20);
    });

    test('the hint speaks of the whole weight and sets it, plates only or not', () {
      log(3, {bench: [(12, 30), (12, 30), (12, 30)]});
      fit.setPlatesOnly(true);
      fit.startWithExercise(bench);
      final advice = fit.hintFor(0);
      expect(advice, isNotNull);
      fit.useHint(0);
      expect(fit.session!.exercises.first.sets.first.weight, advice!.sets.first.kg);
      expect(advice.sets.first.kg, greaterThanOrEqualTo(30));
    });
  });

  Future<void> page(WidgetTester tester, Size size, double text) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(top: 24, bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 48);
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
  }

  Future<void> tapOn(WidgetTester tester, Finder f) async {
    await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(f);
    await tester.pump(const Duration(milliseconds: 800));
  }

  Future<void> leave(WidgetTester tester) async {
    if (fit.session != null) fit.discardSession();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  }

  for (final (size, text) in const [(Size(320, 640), 1.6), (Size(393, 852), 1.0)]) {
    testWidgets('the whole way fits on ${size.width.round()} at $text', (tester) async {
      log(4, {incline: [(10, 10), (12, 7.5), (12, 7.5)], squat: [(8, 40)]});
      await page(tester, size, text);
      fit.startWithExercise(incline);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(t.barAsk('10 kg', '20 kg')), findsOneWidget);
      Future<void> tap(Finder f) => tapOn(tester, f);

      await tap(find.text(t.barAskYes));
      expect(find.text(t.barOldTitle), findsOneWidget);
      expect(tester.takeException(), isNull);
      final button = find.widgetWithText(PrimaryButton, t.barOldAdd('20 kg'));
      await tap(button);
      await tester.pump(const Duration(seconds: 1));
      expect(weights(incline), [30, 27.5, 27.5]);
      expect(weights(squat), [40]);
      expect(fit.session!.exercises.first.sets.first.weight, 30);
      expect(find.text(t.barAsk('10 kg', '20 kg')), findsNothing);
      expect(find.text('20 kg bar + 5 kg each side'), findsOneWidget);

      await tap(find.text('20 kg bar + 5 kg each side'));
      expect(find.text(t.barTitle), findsOneWidget);
      await tap(find.text(t.barPlates));
      expect(fit.platesOnly, isTrue);
      await tap(find.text(t.barWomens));
      expect(fit.barKgOf(incline), 15);
      expect(fit.session!.exercises.first.sets.first.weight, 25, reason: 'the plates stay');
      await tap(find.text(t.barUnsure));
      expect(fit.hasOwnBar(incline), isFalse);
      expect(find.textContaining('The app counts 20 kg'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tap(find.byType(PrimaryButton).last);
      fit.setTypeNumbers(true);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(t.barUnitPlates('kg')), findsOneWidget);
      expect(find.text('With the 20 kg bar: 30 kg, 5 each side'), findsOneWidget);
      expect(find.text(t.barLastIncluded), findsOneWidget);
      await tap(find.descendant(of: find.byType(LaneStepper), matching: find.text(t.barUnitPlates('kg'))));
      expect(find.text(titleCase(t.barRulerPlates('KG'))), findsOneWidget);
      await tester.enterText(find.byType(TextField).last, '15');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump(const Duration(seconds: 1));
      expect(fit.session!.exercises.first.sets.first.weight, 35);
      fit.setSessionLayout('list');
      await tester.pump(const Duration(seconds: 1));
      expect(find.textContaining('With the 20 kg bar: 35 kg'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await leave(tester);
    });
  }

  test('the first time, the empty bar follows the bar that is picked', () {
    List<double> now() => [for (final st in fit.session!.exercises.first.sets) st.weight];
    fit.startWithExercise(squat);
    expect(now(), everyElement(20));
    final undo = fit.changeBar(() => fit.setBarKg(squat, 10))!;
    expect(now(), everyElement(10));
    undo();
    expect(now(), everyElement(20));
    fit.setBarKg(squat, null);
    fit.session!.exercises.first.sets.first.weight = 40;
    expect(fit.changeBar(() => fit.setBarKg(squat, 10)), isNull, reason: 'a typed weight stays');
    expect(now().first, 40);
    fit.discardSession();
  });

  testWidgets('no, my bar is lighter opens the window, not now is quiet', (tester) async {
    log(4, {incline: [(10, 10)], bench: [(10, 10)]});
    await page(tester, const Size(393, 852), 1);
    fit.startWithExercise(incline);
    await tester.pump(const Duration(seconds: 1));
    await tapOn(tester, find.text(t.barAskNo));
    expect(find.text(t.barTitle), findsOneWidget);
    await tapOn(tester, find.text(t.barShort));
    expect(fit.barKgOf(incline), 10);
    expect(weights(incline), [10]);
    expect(find.text(t.barLineOnly(t.barNoun('10 kg'))), findsWidgets);
    await leave(tester);
  });

  testWidgets('a past workout, a routine, the settings and the calculator use the same words', (tester) async {
    fit.setPlatesOnly(true);
    await page(tester, const Size(320, 640), 1.6);
    fit.startPicking(on: shiftDays(todayDate(), -1));
    fit.togglePick(bench);
    fit.startSession();
    await tester.pump(const Duration(seconds: 1));
    expect(fit.session!.manual, isTrue);
    expect(find.text('With the 20 kg bar: 20 kg'), findsOneWidget);
    expect(find.text(t.barUnitPlates('kg')), findsOneWidget);
    fit.discardSession();
    await tester.pump(const Duration(seconds: 1));
    showPlateSheet(tester.element(find.byType(Scaffold).first), 60);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.barOlympic), findsOneWidget);
    expect(tester.takeException(), isNull);
    Navigator.of(tester.element(find.text(t.barOlympic))).pop();
    await tester.pump(const Duration(seconds: 1));
    fit.openTool('plate');
    await tester.pump(const Duration(seconds: 1));
    await tester.scrollUntilVisible(find.text(t.barWomens), 200, scrollable: find.byType(Scrollable).last);
    expect(tester.takeException(), isNull);
    fit.openExercise(bench);
    await tester.pump(const Duration(seconds: 1));
    await tester.scrollUntilVisible(find.text(t.exerciseSettings), 300, scrollable: find.byType(Scrollable).first);
    await tapOn(tester, find.text(t.exerciseSettings));
    await tapOn(tester, find.text(titleCase(t.barWeightExercise)));
    expect(find.text(t.barTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
    Navigator.of(tester.element(find.text(t.barTitle))).popUntil((r) => r.isFirst);
    await tester.pump(const Duration(seconds: 1));
    fit.goHome();
    await tester.pump(const Duration(seconds: 1));
    showBarSheet(tester.element(find.byType(Scaffold).first), smith);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.barSmithNote), findsOneWidget);
    expect(find.text(t.barForAll), findsNothing);
    expect(tester.takeException(), isNull);
    await leave(tester);
  });
}
