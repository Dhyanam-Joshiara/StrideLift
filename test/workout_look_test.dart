import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart' show muscleLabel;
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/muscle_parts.dart' show kMainShare;
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/lift_done.dart';
import 'package:gymmane/widgets/line_art.dart' show kLineArt;
import 'package:gymmane/widgets/look/big_clock.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/muscle_target_card.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:gymmane/widgets/zoom_view.dart';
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
    fit.warmUpOn = false;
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

  String idOf(String name) => fit.allExercises.firstWhere((e) => e.name.toLowerCase().contains(name)).id;
  List<LoggedSet> three(int reps, double kg, [String note = '']) =>
      [for (var i = 0; i < 3; i++) LoggedSet(reps, kg, note: i == 2 ? note : '')];

  void did(int ago, Map<String, List<LoggedSet>> all) => fit.sessions.add(LoggedSession(atClock(shiftDays(todayDate(), -ago), 9, 0), 2700, [
        for (final e in all.entries) LoggedExercise(e.key, fit.exerciseById(e.key)!.name, fit.exerciseById(e.key)!.primary, e.value),
      ]));

  void start(List<String> ids, {DateTime? on}) {
    final r = fit.createRoutine('Test');
    for (final id in ids) {
      fit.toggleRoutineExercise(r, id);
    }
    fit.startRoutine(fit.routineById(r)!, on: on);
  }

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    now = now.add(const Duration(seconds: 3));
  }

  Future<void> open(WidgetTester tester, [Size size = const Size(393, 852), double scale = 1]) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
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

  Finder main() => find.byType(GoButton);
  Finder lane(int i, int j) => find.byKey(ValueKey('lane-$i-$j'));
  Finder link(String text) => find.text(text);
  List<SessionSet> sets([int i = 0]) => fit.session!.exercises[i].sets;

  Future<void> tap(WidgetTester tester, Finder f, [int times = 6]) async {
    await tester.ensureVisible(f.first);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(f.first);
    await settle(tester, times);
  }

  group('the main button', () {
    testWidgets('says the set and rests for a moment after every tick', (tester) async {
      start([press, raise]);
      await open(tester);
      expect(find.widgetWithText(GoButton, t.lwSetDone(1)), findsOneWidget);
      await tester.tap(main());
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.widgetWithText(GoButton, t.lwSetDone(2)), findsOneWidget);
      now = now.add(const Duration(milliseconds: 700));
      await tester.tap(main());
      await tester.pump();
      expect(fit.sessionSetCount.done, 1, reason: 'the rest has only just begun');
      now = now.add(const Duration(milliseconds: 200));
      await tester.tap(main());
      await tester.pump();
      expect(fit.sessionSetCount.done, 2);
      fit.skipRest();
      now = now.add(const Duration(seconds: 5));
      fit.toggleSet(0, 2);
      await tester.pump();
      await tester.tap(main());
      await tester.pump();
      expect((fit.session!.complete, fit.session!.currentIndex), (false, 0), reason: 'a tick from anywhere counts');
      await tester.pump(const Duration(seconds: 2));
      await close(tester);
    });

    testWidgets('does the lane that was chosen', (tester) async {
      start([press]);
      await open(tester);
      await tap(tester, lane(0, 2));
      expect(find.widgetWithText(GoButton, t.lwSetDone(3)), findsOneWidget);
      await tap(tester, main());
      expect([for (final s in sets()) s.done], [false, false, true]);
      expect(find.widgetWithText(GoButton, t.lwSetDone(1)), findsOneWidget);
      await close(tester);
    });

    testWidgets('names warm-ups, sides and the end', (tester) async {
      fit.coolDownOn = false;
      did(3, {bench: three(8, 60)});
      fit.autoAdvance = false;
      start([bench]);
      fit.addWarmupSets(0);
      final warm = sets().where((s) => !s.counts).length;
      await open(tester);
      for (var i = 0; i < warm; i++) {
        expect(find.widgetWithText(GoButton, t.lwWarmDone), findsOneWidget);
        await tap(tester, main(), 2);
      }
      expect(find.widgetWithText(GoButton, t.lwSetDone(1)), findsOneWidget);
      expect(fit.previousFor(0, 0), isNull, reason: 'a warm-up is not compared with a work set');
      expect(fit.previousFor(0, warm)?.weight, 60);
      for (var i = 0; i < 3; i++) {
        await tap(tester, main(), 2);
      }
      expect(find.text(t.lwAllDone), findsNothing, reason: 'still resting');
      fit.skipRest();
      await settle(tester);
      expect(find.text(t.lwAllDone), findsOneWidget);
      expect(find.widgetWithText(GoButton, t.finishShort), findsOneWidget);
      await tap(tester, main());
      expect(fit.sessions, hasLength(2));
      await close(tester);
    });

    testWidgets('one side after the other', (tester) async {
      if (!fit.isSidedReps(raise)) fit.toggleSidedReps(raise);
      fit.sideRestSeconds = 20;
      start([raise]);
      await open(tester);
      expect(find.widgetWithText(GoButton, t.lwSideDone(1)), findsOneWidget);
      await tap(tester, main());
      expect((sets().first.half, sets().first.done), (true, false));
      expect(find.text(t.switchSides), findsOneWidget);
      expect(find.widgetWithText(GoButton, t.lwSetDone(1)), findsOneWidget);
      await tap(tester, main());
      expect(sets().first.done, isTrue);
      await close(tester);
    });

    testWidgets('starts and stops a hold', (tester) async {
      start([idOf('weighted front plank')]);
      await open(tester);
      await tap(tester, main(), 3);
      expect(fit.holding, isTrue);
      expect(find.text(t.getReady), findsOneWidget);
      await tap(tester, find.text(t.lwPause), 2);
      expect(fit.holdPaused, isTrue);
      await tap(tester, find.text(t.lwGoOn), 2);
      await tap(tester, main(), 2);
      expect(fit.holding, isFalse);
      await close(tester);
    });
  });

  group('lanes', () {
    testWidgets('a done set opens, can be corrected and taken back', (tester) async {
      did(3, {press: three(8, 10)});
      start([press]);
      await open(tester);
      await tap(tester, main());
      fit.skipRest();
      await settle(tester);
      await tap(tester, lane(0, 0));
      expect(find.text(t.lwNotYet), findsOneWidget);
      final reps = sets().first.reps;
      await tap(tester, find.descendant(of: lane(0, 0), matching: find.bySemanticsLabel(t.stepMore(t.repsTitle.toLowerCase()))));
      expect(sets().first.reps, reps + 1);
      await tap(tester, link(t.lwNotYet));
      expect(sets().first.done, isFalse);
      await close(tester);
    });

    testWidgets('typing, the kind, the note, copy and delete are all there', (tester) async {
      start([press]);
      fit.setTypeNumbers(true);
      await open(tester);
      await tester.tap(find.descendant(of: lane(0, 0), matching: find.bySemanticsLabel('${sets().first.reps} ${t.lwUnitReps}')));
      await settle(tester);
      expect(find.byType(TextField), findsOneWidget, reason: 'the number can be typed at once');
      await tester.binding.handlePopRoute();
      await settle(tester);
      await tap(tester, find.bySemanticsLabel('${t.setNumber(1)}, ${t.moreOptions}'));
      expect(find.text(t.deleteSet), findsOneWidget);
      expect(find.text(t.restAfterThisSet), findsOneWidget);
      await tap(tester, find.text(t.setTypeWarmup));
      expect(sets().first.kind, SetKind.warmup);
      await tester.binding.handlePopRoute();
      await settle(tester);
      await tester.drag(lane(0, 1), const Offset(-360, 0));
      await settle(tester);
      expect(sets(), hasLength(2));
      await tester.tap(find.text(t.undo));
      await settle(tester);
      expect(sets(), hasLength(3));
      await tester.pump(const Duration(seconds: 5));
      await tester.drag(lane(0, 2), const Offset(300, 0));
      await settle(tester);
      expect(sets(), hasLength(4));
      await close(tester);
    });

    testWidgets('twelve sets of 200.5 kg fold, the current one stays in sight', (tester) async {
      did(3, {bench: three(8, 200.5)});
      start([bench]);
      while (sets().length < 12) {
        fit.addSet(0);
      }
      for (var j = 0; j < 9; j++) {
        fit.toggleSet(0, j);
      }
      await open(tester, const Size(360, 780));
      expect(find.byKey(const ValueKey('lane-fold')), findsOneWidget);
      expect(tester.getRect(lane(0, 9)).bottom, lessThanOrEqualTo(tester.getRect(main()).top));
      await tap(tester, find.byKey(const ValueKey('lane-fold')));
      expect(lane(0, 0), findsOneWidget);
      await close(tester);
    });

    testWidgets('in the list every circle ticks, but not two at the start of a rest', (tester) async {
      fit.setSessionLayout('list');
      start([press, raise]);
      await open(tester);
      await tester.tap(find.bySemanticsLabel(t.markSet(1)).first);
      await tester.pump();
      await tester.tap(find.bySemanticsLabel(t.markSet(2)).first);
      await tester.pump();
      expect(fit.sessionSetCount.done, 1);
      now = now.add(const Duration(seconds: 1));
      await settle(tester);
      await tap(tester, find.bySemanticsLabel(t.markSet(2)).first);
      expect(fit.sessionSetCount.done, 2);
      await close(tester);
    });

    testWidgets('logging a past day ticks as fast as you tap', (tester) async {
      start([press], on: shiftDays(todayDate(), -1));
      await open(tester);
      for (var j = 1; j <= 3; j++) {
        await tester.tap(find.bySemanticsLabel(t.markSet(j)));
        await tester.pump();
      }
      expect(fit.sessionSetCount.done, 3);
      expect(find.byType(BigClock), findsNothing);
      await close(tester);
    });
  });

  testWidgets('the rest clock: less, more, skip and swipe', (tester) async {
    start([press, raise]);
    await open(tester);
    await tap(tester, main());
    final before = fit.session!.restRemaining!;
    await tap(tester, find.text('+15'), 1);
    expect(fit.session!.restRemaining, greaterThan(before + 10));
    await tap(tester, find.text('−15'), 1);
    expect(fit.session!.restRemaining, lessThan(before + 5));
    await tap(tester, find.text(t.skipShort));
    expect(fit.session!.restRemaining, isNull);
    expect(find.text(t.lwYourTurn), findsOneWidget);
    await tap(tester, main());
    await tester.drag(find.byType(BigClock), const Offset(380, 0));
    await settle(tester, 4);
    expect(fit.session!.restRemaining, isNull);
    await close(tester);
  });

  testWidgets('the lock: from the menu, held to open, sets still count', (tester) async {
    start([press, raise]);
    await open(tester);
    await tap(tester, find.bySemanticsLabel(t.workoutMenu));
    await tap(tester, find.text(t.lockWorkout));
    expect(fit.sessionLocked, isTrue);
    expect(find.text(t.finishShort), findsNothing);
    await tap(tester, main());
    expect(fit.sessionSetCount.done, 1);
    final hold = await tester.startGesture(tester.getCenter(find.text(t.holdToUnlock)));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 800));
    await hold.up();
    await settle(tester);
    expect(fit.sessionLocked, isFalse);
    await close(tester);
  });

  testWidgets('one hint at a time: pain first, the others behind the number', (tester) async {
    did(3, {press: three(12, 12.5, 'sharp pain in left shoulder')});
    start([press, raise]);
    await open(tester);
    expect(find.byType(WeightHintCard), findsOneWidget);
    expect(find.text(t.hintPain), findsOneWidget);
    expect(find.text(t.lastTimeNotes), findsOneWidget, reason: 'only beside the clock');
    await tap(tester, find.bySemanticsLabel(t.lwMoreHints(1)));
    expect(find.textContaining('sharp pain'), findsOneWidget);
    await close(tester);
  });

  testWidgets('finish is reachable three ways on the smallest phone', (tester) async {
    start([press, raise]);
    await open(tester, const Size(320, 640), 1.6);
    expect(find.text(t.finishShort), findsNothing);
    await tap(tester, find.bySemanticsLabel(t.workoutMenu));
    expect(find.text(t.lwFinish).hitTestable(), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester);
    await tester.ensureVisible(find.text(t.lwFinish));
    await settle(tester, 2);
    expect(find.text(t.lwFinish).hitTestable(), findsOneWidget);
    fit.doneAllSets();
    await settle(tester);
    expect(find.widgetWithText(GoButton, t.finishShort), findsOneWidget);
    await close(tester);
  });

  group('everything fits', () {
    for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.0), (Size(393, 852), 1.3)]) {
      for (final layout in const ['cards', 'list']) {
        testWidgets('$layout ${size.width.round()} x$scale', (tester) async {
          fit.setSessionLayout(layout);
          fit.logRpe = true;
          did(3, {bench: three(8, 200.5, 'elbows in')});
          final long = [...fit.allExercises]..sort((a, b) => b.name.length.compareTo(a.name.length));
          final plans = [
            [bench],
            [idOf('push-up'), idOf('plank'), 'outdoor-run'],
            [long.first.id, long[1].id, bench, for (final e in fit.allExercises.take(22)) e.id],
          ];
          await open(tester, size, scale);
          for (final (n, ids) in plans.indexed) {
            start(ids);
            if (n == 0) {
              while (sets().length > 1) {
                fit.removeSet(0, 1);
              }
            }
            await settle(tester);
            expect(tester.takeException(), isNull, reason: 'plan $n');
            for (var i = 0; i < 3 && i < fit.session!.exercises.length; i++) {
              fit.goToExercise(i);
              fit.toggleSet(i, 0);
              fit.goLighter(i, 0);
              fit.goToExercise(i);
              await settle(tester, 4);
              expect(tester.takeException(), isNull, reason: 'plan $n, exercise $i, resting');
              fit.skipRest();
              await settle(tester, 2);
              expect(tester.takeException(), isNull, reason: 'plan $n, exercise $i, your turn');
            }
            fit.finishSession();
            await settle(tester, 8);
            expect(tester.takeException(), isNull, reason: 'plan $n, finished');
            fit.saveAndExit();
            fit.openWorkout(fit.sessions.last);
            await settle(tester);
            expect(tester.takeException(), isNull, reason: 'plan $n, seen later');
            fit.openExercise(ids.first);
            await settle(tester);
            expect(tester.takeException(), isNull, reason: 'plan $n, exercise page');
            fit.goHome();
            await settle(tester, 2);
          }
          await close(tester);
        });
      }
    }
  });

  group('finished', () {
    test('the number reads like a race number', () {
      expect([for (final n in [1, 2, 3, 4, 11, 12, 13, 21, 38, 101, 111, 122]) nthWord(n)],
          ['1st', '2nd', '3rd', '4th', '11th', '12th', '13th', '21st', '38th', '101st', '111th', '122nd']);
    });

    testWidgets('five answers, records and what comes next', (tester) async {
      fit.gamification = true;
      did(6, {press: three(8, 10), raise: three(8, 5)});
      fit.startWithExercise(press);
      fit.addExerciseToSession(raise);
      for (var i = 0; i < 2; i++) {
        for (var j = 0; j < 3; j++) {
          fit.setSessionReps(i, j, 9);
          fit.toggleSetAt(i, j);
        }
      }
      fit.finishSession();
      await open(tester);
      await tester.pump(const Duration(seconds: 6));
      expect(find.text('2nd'), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('^Worked: ')), findsOneWidget);
      expect(find.text(t.lwAndMore(1)), findsOneWidget);
      await tap(tester, find.text(t.strainLevel3));
      expect(fit.sessions.last.strain, 3);
      await tap(tester, find.text(t.strainLevel3));
      expect(fit.sessions.last.strain, isNull);
      await tap(tester, find.text(t.lwAndMore(1)));
      expect(find.text(t.reportRecords), findsOneWidget);
      await tester.binding.handlePopRoute();
      await settle(tester);
      for (final word in [t.lwAddPhotos, t.mobCool, t.lwSaveRoutine, t.keepTraining]) {
        expect(find.text(word), findsOneWidget, reason: word);
      }
      expect(find.bySemanticsLabel(t.stickerOpen), findsOneWidget);
      await tap(tester, find.text(t.keepTraining));
      expect(fit.sessionOpen, isTrue);
      await close(tester);
    });
  });

  test('the legend of a drawing names every helper of the exercise', () {
    for (final ex in fit.allExercises) {
      final shares = fit.shownShares(ex);
      if (shares.isNotEmpty) expect(shares.values.any((v) => v >= kMainShare), isTrue, reason: '${ex.name} shows what works most');
      final main = {for (final e in shares.entries) if (e.value >= kMainShare) e.key.muscle};
      final legend = drawnHelpers(ex.primary, ex.secondary, shares);
      expect(legend.toSet().length, legend.length, reason: ex.name);
      expect(legend.contains(ex.primary), isFalse, reason: ex.name);
      for (final m in ex.secondary) {
        expect(m == ex.primary || main.contains(m) || legend.contains(m), isTrue, reason: '${ex.name} $m');
      }
    }
  });

  testWidgets('blue parts of the main muscle are in the legend, never "none"', (tester) async {
    await open(tester);
    final ex = fit.allExercises.firstWhere((e) =>
        kLineArt.contains(e.art) &&
        e.secondary.isEmpty &&
        fit.sharesOf(e).entries.any((x) => x.value < kMainShare && x.key.muscle == e.primary));
    openExercisePicture(tester.element(find.byType(Scaffold).first), ex);
    await settle(tester);
    expect(find.text(t.targetHelpers), findsOneWidget);
    expect(find.text(t.none), findsNothing, reason: ex.name);
    await close(tester);
  });

  testWidgets('helpers without parts of their own are on the exercise page too', (tester) async {
    await open(tester);
    final ex = fit.allExercises.firstWhere((e) {
      final known = {for (final a in fit.sharesOf(e).keys) a.muscle};
      return known.isNotEmpty && e.secondary.any((m) => m != e.primary && !known.contains(m));
    });
    final known = {for (final a in fit.sharesOf(ex).keys) a.muscle};
    fit.openExercise(ex.id);
    await settle(tester);
    if (find.text(t.exMoreParts).evaluate().isNotEmpty) await tap(tester, find.text(t.exMoreParts));
    for (final m in ex.secondary.where((m) => m != ex.primary && !known.contains(m))) {
      expect(find.text(upperFirst(muscleLabel(m))), findsOneWidget, reason: '${ex.name} $m');
    }
    await close(tester);
  });

  testWidgets('the exercise page names the parts and starts or adds', (tester) async {
    await open(tester);
    fit.openExercise(bench);
    await settle(tester);
    expect(find.text(t.exMost), findsWidgets);
    expect(find.text(t.exHelps), findsWidgets);
    expect(find.text(t.exNone), findsNothing);
    await tap(tester, find.text(t.exMoreParts));
    expect(find.text(t.exNone), findsWidgets);
    await tap(tester, find.widgetWithText(GoButton, t.exStart));
    expect(fit.session!.exercises.single.id, bench);
    fit.stepOutOfSession();
    fit.openExercise(raise);
    await settle(tester);
    await tap(tester, find.widgetWithText(GoButton, t.exAdd));
    expect(fit.session!.exercises.map((e) => e.id), [bench, raise]);
    await close(tester);
  });
}
