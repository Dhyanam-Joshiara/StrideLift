import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const press = '3d7wHyd';
const bench = 'EIeI8Vf';
const raise = 'DsgkuIt';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var now = DateTime(2026, 6, 15, 12);

  setUpAll(() async {
    for (final f in jsonDecode(await rootBundle.loadString('FontManifest.json')) as List) {
      final loader = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        loader.addFont(rootBundle.load(a['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit.resetAllData();
    fit
      ..onboarded = true
      ..startCountdown = false
      ..gamification = false;
    fit.setPerfLevel('lite');
    fit.setLanguage('en');
    fit.setUnits('kg');
    fit.goHome();
    now = now.add(const Duration(minutes: 1));
    WorkoutState.tapNow = () => now;
  });

  tearDown(() {
    WorkoutState.tapNow = DateTime.now;
    if (fit.session != null) fit.saveAndExit();
  });

  List<LoggedSet> three(int reps, double kg, [String note = '']) =>
      [for (var i = 0; i < 3; i++) LoggedSet(reps, kg, note: i == 2 ? note : '')];

  LoggedSession did(int ago, Map<String, List<LoggedSet>> all) {
    final s = LoggedSession(atClock(shiftDays(todayDate(), -ago), 9, 0), 2700, [
      for (final e in all.entries) LoggedExercise(e.key, fit.exerciseById(e.key)!.name, fit.exerciseById(e.key)!.primary, e.value),
    ]);
    fit.sessions.add(s);
    return s;
  }

  String routine(List<String> ids) {
    final r = fit.createRoutine('Test');
    for (final id in ids) {
      fit.toggleRoutineExercise(r, id);
    }
    return r;
  }

  void start(List<String> ids, {DateTime? on}) => fit.startRoutine(fit.routineById(routine(ids))!, on: on);

  List<int> ticks() => [for (final e in fit.session!.exercises) e.sets.where((s) => s.done).length];

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    now = now.add(const Duration(seconds: 3));
  }

  Future<void> open(WidgetTester tester, Size size, double scale, {double top = 0}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = FakeViewPadding(top: top);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    if (fit.session != null) fit.saveAndExit();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  const screens = [(Size(320, 640), 1.3), (Size(360, 780), 1.3), (Size(393, 852), 1.0)];

  group('logging a past workout', () {
    final yesterday = shiftDays(todayDate(), -1);

    for (final (size, scale) in screens) {
      testWidgets('the big button is for this exercise at ${size.width.round()}', (tester) async {
        start([press, raise, bench], on: yesterday);
        await open(tester, size, scale);
        await tester.tap(find.widgetWithText(GoButton, t.exerciseDone));
        await settle(tester);
        expect(ticks(), [3, 0, 0]);
        expect(fit.session!.currentIndex, 1);
        await tester.tap(find.text(t.tickAllExercises(2)));
        await settle(tester, 2);
        expect(ticks(), [3, 3, 3]);
        expect(find.text(t.tickedExercises(2)), findsOneWidget);
        await tester.tap(find.text(t.undo));
        await settle(tester, 2);
        expect(ticks(), [3, 0, 0]);
        expect(fit.session!.currentIndex, 1);
        await tester.pump(const Duration(seconds: 8));
        if (find.text(t.finishShort).evaluate().isEmpty) {
          await tester.tap(find.bySemanticsLabel(t.workoutMenu));
          await settle(tester);
          await tester.tap(find.text(t.lwFinish).hitTestable());
        } else {
          await tester.tap(find.text(t.finishShort));
        }
        await settle(tester);
        expect(find.widgetWithText(PrimaryButton, t.finishAskTicked), findsOneWidget);
        expect(find.text(t.finishOtherSets(6)), findsOneWidget);
        expect(find.textContaining('Dumbbell Lateral Raise, Barbell Bench Press'), findsOneWidget);
        await tester.tap(find.text(t.finishAskTicked));
        await settle(tester);
        expect(fit.sessions.single.exercises.map((e) => e.id), [press]);
        await close(tester);
      });
    }

    test('ticking one exercise after the other ends at the last', () {
      start([press, raise, bench], on: yesterday);
      fit.goToExercise(1);
      fit.doneExercise(1);
      expect(fit.session!.currentIndex, 2);
      fit.doneExercise(2);
      expect(fit.session!.currentIndex, 0);
      fit.doneExercise(0);
      expect(fit.openExercises, isEmpty);
      expect(ticks(), [3, 3, 3]);
    });

    testWidgets('nothing ticked: still says that nothing would be saved', (tester) async {
      start([press, raise], on: yesterday);
      await open(tester, const Size(360, 780), 1);
      await tester.tap(find.text(t.finishShort));
      await settle(tester);
      expect(find.text(t.finishAskNone), findsOneWidget);
      expect(find.text(t.finishAllSets(6)), findsOneWidget);
      expect(find.text(t.finishAskTicked), findsNothing);
      await tester.tap(find.text(t.finishAskLeave));
      await settle(tester);
      expect(fit.sessions, isEmpty);
      await close(tester);
    });
  });

  group('went lighter in the rest bar', () {
    for (final (size, scale) in screens) {
      for (final layout in const ['cards', 'list']) {
        testWidgets('$layout ${size.width.round()}: for the set just ticked, over no other button', (tester) async {
          did(3, {press: three(12, 12.5), raise: three(12, 5)});
          fit.setSessionLayout(layout);
          start([press, raise]);
          await open(tester, size, scale);
          expect(find.textContaining('ighter in set'), findsNothing);
          fit.toggleSet(0, 0);
          await settle(tester);
          final ask = find.text(t.lighterAsk(1));
          expect(ask, findsOneWidget);
          await tester.ensureVisible(ask);
          await settle(tester, 2);
          expect(tester.getRect(find.byType(GoButton)).top, greaterThanOrEqualTo(tester.getRect(ask).bottom));
          await tester.tap(ask);
          await settle(tester);
          expect(fit.session!.exercises[0].sets.map((s) => s.parts.length), [1, 0, 0]);
          expect(find.text(t.lighterAskAgain(1)), findsOneWidget);
          fit.toggleSet(0, 1);
          fit.toggleSet(0, 2);
          await settle(tester, 8);
          if (layout == 'cards') expect(fit.session!.currentIndex, 1, reason: 'moved on');
          final late = find.textContaining(t.lighterAsk(3));
          expect(late, findsOneWidget);
          await tester.ensureVisible(late);
          await settle(tester, 2);
          await tester.tap(late);
          await settle(tester, 8);
          expect(fit.session!.exercises[0].sets[2].parts, hasLength(1));
          expect(fit.session!.exercises[1].sets.every((s) => s.parts.isEmpty), isTrue);
          expect(fit.session!.currentIndex, 0, reason: 'back to the set, to change the numbers');
          await close(tester);
        });
      }
    }

    test('the button in the list names the set that was ticked last', () {
      did(3, {press: three(12, 12.5)});
      start([press]);
      expect(fit.restLighter, isNull);
      fit.toggleSet(0, 0);
      expect(fit.restLighter, (ex: 0, set: 0));
      fit.toggleSet(0, 0);
      expect(fit.restLighter, isNull);
    });
  });

  group('the sets stay in sight', () {
    void everything({String note = 'felt a bit stiff'}) {
      did(3, {press: three(12, 12.5, note), raise: three(12, 5)});
      fit.nextParts
        ..clear()
        ..add((id: fit.partChoices(MusclePart.shoulderBack).first.id, part: MusclePart.shoulderBack, at: todayDate()));
      start([press, raise]);
    }

    for (final layout in const ['cards', 'list']) {
      for (final note in const ['felt a bit stiff', 'sharp pain']) {
        for (final (size, scale, rows, top) in const [(Size(393, 852), 1.0, 3, 40.0), (Size(320, 640), 1.3, 1, 24.0), (Size(360, 780), 1.0, 2, 24.0)]) {
          testWidgets('$layout ${size.width.round()} with every card, $note', (tester) async {
            fit.setSessionLayout(layout);
            everything(note: note);
            expect(fit.broughtPart, isNotNull);
            await open(tester, size, scale, top: top);
            final bottom = tester.getRect(find.byType(SingleChildScrollView).first).bottom;
            for (var j = 1; j <= rows; j++) {
              expect(tester.getRect(find.byKey(ValueKey('lane-0-${j - 1}'))).top + 40, lessThanOrEqualTo(bottom), reason: 'set $j');
            }
            await close(tester);
          });
        }
      }
    }

    testWidgets('one line after Use this and after the first set', (tester) async {
      did(3, {press: three(12, 12.5), raise: three(12, 5)});
      fit.setSessionEnergy(4);
      start([press, raise]);
      await open(tester, const Size(393, 852), 1);
      expect(find.text(t.hintUse), findsOneWidget);
      await tester.tap(find.text(t.hintUse));
      await settle(tester);
      expect(find.byType(WeightHintCard), findsOneWidget);
      expect(find.text(t.hintUse), findsNothing);
      expect(find.text(t.hintShortFirst('15 kg', 5, '12.5 kg')), findsOneWidget);
      expect(tester.getSize(find.byType(WeightHintCard)).height, lessThan(50));
      await tester.pump(const Duration(seconds: 6));
      await tester.tap(find.text(t.hintShortFirst('15 kg', 5, '12.5 kg')));
      await settle(tester);
      expect(find.text(t.hintWhyTitle), findsOneWidget);
      await close(tester);
    });

    testWidgets('energy and the added exercise answer from the slim row', (tester) async {
      everything();
      await open(tester, const Size(393, 852), 1);
      await tester.tap(find.text(t.slimEnergy));
      await settle(tester);
      await tester.tap(find.text(t.wellMood2));
      await settle(tester);
      expect(fit.session!.energy, 2);
      expect(find.text(t.slimEnergy), findsNothing);
      final n = fit.session!.exercises.length;
      await tester.tap(find.text(t.slimAdded));
      await settle(tester);
      await tester.tap(find.text(t.partRemove));
      await settle(tester);
      expect(fit.session!.exercises.length, n - 1);
      expect(find.text(t.slimAdded), findsNothing);
      await close(tester);
    });

    testWidgets('pain: Go lighter and Swap are on the card', (tester) async {
      did(3, {press: three(12, 12.5, 'sharp pain in left shoulder')});
      start([press]);
      await open(tester, const Size(393, 852), 1);
      expect(find.text(t.hintPain), findsOneWidget);
      expect(find.textContaining('record'), findsNothing);
      await tester.tap(find.text(t.hintGoLighter));
      await settle(tester, 2);
      expect(fit.session!.exercises.single.sets.every((s) => s.weight == 10), isTrue);
      await tester.tap(find.text(t.undo));
      await settle(tester, 2);
      expect(fit.session!.exercises.single.sets.every((s) => s.weight == 12.5), isTrue);
      await tester.pump(const Duration(seconds: 6));
      await tester.tap(find.descendant(of: find.byType(WeightHintCard), matching: find.text(t.swapShort)));
      await settle(tester);
      expect(find.text(titleCase(t.swapExercise)), findsWidgets);
      await close(tester);
    });
  });

  group('the page of a finished workout', () {
    testWidgets('shows the new numbers at once', (tester) async {
      final s = did(1, {press: three(12, 10), raise: three(12, 5)});
      fit.openWorkout(s);
      await open(tester, const Size(393, 852), 1);
      expect(find.textContaining(t.setCount(6)), findsOneWidget);
      fit.removeLoggedSet(s, s.exercises.first, 2);
      await settle(tester);
      expect(find.textContaining(t.setCount(5)), findsOneWidget);
      fit.setLoggedReps(s.exercises.first, 0, 33);
      await settle(tester);
      expect(find.textContaining('33'), findsWidgets);
      await close(tester);
    });

    testWidgets('closes when the workout is deleted, with a word', (tester) async {
      final s = did(1, {press: three(12, 10)});
      fit.resetRoute('history');
      fit.openWorkout(s);
      await open(tester, const Size(393, 852), 1);
      expect(fit.route, 'workout');
      await tester.tap(find.bySemanticsLabel(t.editEntry));
      await settle(tester);
      final undo = fit.deleteSession(s);
      await settle(tester, 2);
      expect(fit.route, 'workout', reason: 'the window on top is still open, Undo can bring it back');
      Navigator.of(tester.element(find.byType(Scaffold).first)).popUntil((r) => r.isFirst);
      await settle(tester);
      expect(fit.route, 'history');
      expect(find.text(t.workoutDeleted), findsOneWidget);
      undo();
      expect(fit.sessions, contains(s));
      await close(tester);
    });
  });

  group('a lighter part is never heavier', () {
    SessionSet one() => fit.session!.exercises.single.sets.first;

    test('while training', () {
      did(3, {press: three(12, 10)});
      start([press]);
      fit.goLighter(0, 0);
      fit.setPart(0, 0, 0, kg: 20);
      expect(one().parts.single.weight, 10);
      fit.setPart(0, 0, 0, kg: 7.5);
      fit.goLighter(0, 0);
      fit.setPart(0, 0, 1, kg: 9);
      expect(one().parts.map((p) => p.weight), [7.5, 7.5]);
      fit.setSessionWeight(0, 0, 5);
      expect(one().parts.map((p) => p.weight), [5, 5]);
    });

    test('in a finished workout', () {
      final e = did(3, {press: three(12, 10)}).exercises.single;
      fit.goLighterLogged(e, 0);
      fit.setLoggedPart(e, 0, 0, kg: 20);
      expect(e.sets.first.parts.single.weight, 10);
      fit.setLoggedWeight(e, 0, 5);
      expect(e.sets.first.parts.single.weight, 5);
    });

    test('more help on an assisted machine is the other way round', () {
      expect(partsUnder(20, [(reps: 4, weight: 10.0), (reps: 3, weight: 30.0)], help: true).map((p) => p.weight), [20.0, 30.0]);
      expect(partsUnder(20, [(reps: 4, weight: 10.0), (reps: 3, weight: 30.0)]).map((p) => p.weight), [10.0, 10.0]);
    });
  });
}
