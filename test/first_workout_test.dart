import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/starter_load.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/award_celebration.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';
const raise = 'DsgkuIt';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var now = DateTime(2026, 6, 15, 12);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit.resetAllData();
    fit
      ..onboarded = true
      ..startCountdown = false
      ..autoAdvance = false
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

  LoggedSession lift(int daysAgo, double kg, {String id = bench, int reps = 8}) => LoggedSession(
      DateTime.now().subtract(Duration(days: daysAgo)), 1800, [
        LoggedExercise(id, id, 'chest', [LoggedSet(reps, kg)]),
      ]);

  void start([List<String> ids = const [bench], DateTime? on]) {
    fit.startPicking(on: on);
    ids.forEach(fit.togglePick);
    fit.startSession();
  }

  String nameOf(String id) => fit.exerciseById(id)!.name;

  double starter(String movement, String gear,
          {bool compound = false, bool male = false, int level = 0, double step = 2.5, double perKg = 1, bool helps = false}) =>
      starterLoad(
          movement: movement,
          compound: compound,
          equipment: gear,
          male: male,
          level: level,
          step: step,
          bar: 20,
          perKg: perKg,
          helps: helps);

  group('the first weight', () {
    test('small moves stay small, presses a little more, barbells are empty', () {
      expect(starter('lateral-raise', 'Dumbbell'), 2.5);
      expect(starter('lateral-raise', 'Dumbbell', male: true, level: 2, step: 1), 4);
      expect(starter('flat-press', 'Dumbbell', compound: true), 5);
      expect(starter('flat-press', 'Dumbbell', compound: true, male: true, level: 2), 7.5);
      expect(starter('flat-press', 'Barbell', compound: true, male: true, level: 2), 20);
      expect(starter('leg-extension', 'Machine'), 5);
      expect(starter('curl', 'Band'), 0);
      expect(starter('vertical-pull', 'Machine', helps: true), greaterThan(starter('vertical-pull', 'Machine')));
    });

    test('pounds land on the pound step', () {
      expect(starter('lateral-raise', 'Dumbbell', step: 5, perKg: 2.20462), 5);
      expect(starter('flat-press', 'Dumbbell', compound: true, male: true, level: 2, step: 5, perKg: 2.20462), 15);
    });

    test('a new person never gets 20 kg on a side raise', () {
      expect(nameOf(raise), 'Dumbbell Lateral Raise');
      start([raise, bench]);
      final sets = {for (final e in fit.session!.exercises) e.id: e.sets.first.weight};
      expect(sets[raise], 2.5);
      expect(sets[bench], 20);
      expect(fit.neverDone(raise), isTrue);
    });

    test('nobody starts a loaded lift above the empty bar', () {
      for (final e in fit.allExercises.where((e) => fit.modeOf(e.id).isEmpty && !fit.isAssisted(e.id))) {
        expect(fit.starterWeight(e.id), lessThanOrEqualTo(math.max(20, fit.countedBar(e.id))), reason: e.name);
      }
    });

    test('in pounds the page shows round numbers', () {
      fit.setUnits('lb');
      start([raise, bench]);
      expect(fit.weightValueFor(raise, fit.starterWeight(raise)), '5');
      expect(fit.weightValueFor(bench, fit.starterWeight(bench)), '45');
    });

    test('someone with history keeps their own numbers', () {
      fit.sessions.add(lift(3, 14, id: raise));
      start([raise]);
      expect(fit.session!.exercises.single.sets.first.weight, greaterThanOrEqualTo(14));
      expect(fit.neverDone(raise), isFalse);
    });
  });

  group('taps', () {
    test('a fast second tap on the big button does nothing', () {
      start();
      void done() => fit.tapMain(
          () => fit.toggleSet(0, fit.session!.exercises.first.sets.indexWhere((s) => !s.done)));
      done();
      now = now.add(const Duration(milliseconds: 200));
      done();
      expect(fit.sessionSetCount.done, 1);
      now = now.add(const Duration(milliseconds: 700));
      done();
      expect(fit.sessionSetCount.done, 2);
    });

    test('a double tap on a circle ticks once, other circles stay quick', () {
      start();
      fit.tapSet(0, 0);
      fit.tapSet(0, 0);
      expect(fit.session!.exercises.first.sets[0].done, isTrue);
      fit.tapSet(0, 1);
      expect(fit.sessionSetCount.done, 2);
    });

    test('taking the tick away stops the rest, an older one does not', () {
      start();
      fit.toggleSet(0, 0);
      expect(fit.session!.restRemaining, isNotNull);
      fit.toggleSet(0, 0);
      expect(fit.session!.restRemaining, isNull);
      fit.toggleSet(0, 0);
      fit.toggleSet(0, 1);
      fit.toggleSet(0, 0);
      expect(fit.session!.restRemaining, isNotNull);
    });
  });

  group('finishing', () {
    test('all sets done files a past workout', () {
      final day = shiftDays(todayDate(), -1);
      start([bench, raise], day);
      expect(fit.openSets, greaterThan(3));
      fit.doneAllSets();
      expect(fit.openSets, 0);
      expect(fit.session!.restRemaining, isNull);
      fit.finishSession();
      expect(fit.nothingSaved, isFalse);
      expect(fit.sessions.single.dayKey, dayOf(day));
      expect(fit.sessions.single.exercises, hasLength(2));
    });

    test('sets without numbers are not counted', () {
      start();
      for (final st in fit.session!.exercises.first.sets) {
        st.reps = 0;
      }
      expect(fit.openSets, 0);
      fit.doneAllSets();
      expect(fit.anySetDone, isFalse);
    });

    test('nothing ticked is never a logged workout', () {
      start();
      fit.finishSession();
      expect(fit.nothingSaved, isTrue);
      expect(fit.sessions, isEmpty);
      fit.continueSession();
      expect(fit.nothingSaved, isFalse);
      expect(fit.sessionOpen, isTrue);
    });
  });

  group('first workouts', () {
    test('asks once, then offers five easy moves until three are logged', () {
      fit.startMuscles(const ['chest', 'shoulders']);
      expect(fit.askTrained, isTrue);
      fit.answerTrained('never');
      expect(fit.askTrained, isFalse);
      expect(fit.trainKind, 'first');
      expect(fit.pickSeed, hasLength(5));
      expect(fit.trainMinutes, inInclusiveRange(12, 24));
      for (final id in fit.pickSeed) {
        final e = fit.exerciseById(id)!;
        expect((e.equipment, e.difficulty), ('Bodyweight', 'Beginner'), reason: e.name);
        expect(e.steps, isNotEmpty);
      }
      fit.startSession();
      expect(fit.session!.exercises, hasLength(5));
      expect(fit.session!.exercises.every((e) => e.sets.length == 2 && e.sets.every((s) => s.weight == 0)), isTrue);
      fit.doneAllSets();
      fit.finishSession();
      fit.saveAndExit();
      expect(fit.liftCount, 1);
      fit.startSuggested();
      expect((fit.askTrained, fit.trainKind), (false, 'first'));
      fit.showNormalPlan();
      expect(fit.trainKind, isNull);
      expect(fit.pickSeed.map((id) => fit.exerciseById(id)!.primary).any(fit.suggestedFocus.muscles.contains), isTrue);
      fit.closeTrain();
      fit.sessions
        ..add(lift(2, 30))
        ..add(lift(1, 30));
      fit.startSuggested();
      expect(fit.trainKind, isNull);
    });

    test('people with history and past days are not asked', () {
      fit.startMuscles(const ['chest'], on: shiftDays(todayDate(), -1));
      expect(fit.askTrained, isFalse);
      fit.closeTrain();
      fit.sessions.addAll([lift(9, 40), lift(6, 40), lift(3, 40)]);
      fit.startMuscles(const ['chest']);
      expect(fit.askTrained, isFalse);
    });

    test('the answer is kept and cleared with everything else', () async {
      fit.trained = 'bit';
      final saved = fit.trainingJson();
      fit.loadTraining(null);
      expect(fit.trained, isNull);
      fit.loadTraining(saved);
      expect(fit.trained, 'bit');
      fit.loadTraining({'trained': 'huh'});
      expect(fit.trained, isNull);
      fit
        ..trained = 'never'
        ..partyDay = todayDate();
      fit.persistNow();
      fit
        ..trained = null
        ..partyDay = null;
      fit.loadFromStore();
      expect((fit.trained, fit.partyDay), ('never', todayDate()));
      fit.resetAllData();
      expect((fit.trained, fit.partyDay), (null, null));
    });
  });

  group('first record', () {
    test('needs an earlier day to beat', () {
      fit.sessions.add(lift(0, 60));
      expect(fit.awardValue(AwardId.firstRecord), 0);
      fit.sessions.add(lift(0, 70));
      expect(fit.awardValue(AwardId.firstRecord), 0);
      fit.sessions.insert(0, lift(4, 60));
      fit.refreshWidgets();
      expect(fit.awardValue(AwardId.firstRecord), 1);
    });

    test('a medal already earned stays', () {
      fit.awards['firstRecord'] = DateTime(2026);
      fit.refreshAwards(silent: true);
      expect(fit.hasAward(AwardId.firstRecord), isTrue);
    });
  });

  test('last time reads as weight and reps', () {
    fit.sessions.add(LoggedSession(DateTime.now().subtract(const Duration(days: 2)), 1800, [
      LoggedExercise(bench, bench, 'chest', [LoggedSet(10, 40), LoggedSet(8, 40), LoggedSet(6, 45)]),
    ]));
    expect(fit.lastWordsFor(bench), contains('40 kg × 10, 8'));
    expect(fit.minutesOf(100), 2);
  });

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> finish(WidgetTester tester) async {
    if (find.text(t.finishShort).evaluate().isEmpty) {
      await tester.tap(find.bySemanticsLabel(t.workoutMenu));
      await settle(tester);
      await tester.tap(find.text(t.lwFinish).hitTestable());
    } else {
      await tester.tap(find.text(t.finishShort).first);
    }
  }

  Future<void> close(WidgetTester tester) async {
    if (fit.session != null) fit.saveAndExit();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  void phone(WidgetTester tester, Size size, double scale) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
  }

  for (final (size, scale) in const [(Size(320, 640), 1.0), (Size(320, 640), 1.3), (Size(360, 780), 1.3)]) {
    for (final layout in const ['cards', 'list']) {
      testWidgets('$layout workout keeps Set done in sight at ${size.width} x$scale', (tester) async {
        phone(tester, size, scale);
        fit.sessionLayout = layout;
        start([raise, bench]);
        await tester.pumpWidget(const GymManeApp());
        await settle(tester);
        expect(find.widgetWithText(GoButton, t.lwSetDone(1)), findsOneWidget);
        final button = find.byType(GoButton);
        final before = tester.getRect(button);
        expect(before.bottom, lessThanOrEqualTo(size.height));
        if (size.width / scale >= 270) {
          expect(tester.getRect(find.text(t.finishShort)).bottom, lessThan(80));
        } else {
          await tester.tap(find.bySemanticsLabel(t.workoutMenu));
          await settle(tester);
          expect(find.text(t.lwFinish).hitTestable(), findsOneWidget);
          await tester.binding.handlePopRoute();
          await settle(tester);
        }
        await tester.tap(button);
        await settle(tester);
        expect(find.text(t.lwRest), findsOneWidget);
        expect(tester.getRect(button), before);
        expect(find.widgetWithText(GoButton, t.lwSetDone(2)), findsOneWidget);
        if (layout == 'cards') expect(tester.getRect(find.byKey(const ValueKey('lane-0-1'))).top + 100, lessThan(before.top));
        await tester.tap(button);
        await settle(tester);
        expect(fit.sessionSetCount.done, 1);
        expect(tester.takeException(), isNull);
        await close(tester);
      });
    }

    testWidgets('question, first plan and sheets fit ${size.width} x$scale', (tester) async {
      phone(tester, size, scale);
      fit.startMuscles(const ['chest', 'shoulders']);
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      expect(find.text(t.trainedTitle), findsWidgets);
      await tester.tap(find.text(t.trainedNever));
      await settle(tester);
      expect(find.text(t.firstPlanTitle), findsWidgets);
      expect(find.text(t.howToDoIt), findsNWidgets(5));
      expect(tester.takeException(), isNull);
      fit.startSession();
      await settle(tester);
      expect(find.text(t.howToDoIt), findsOneWidget);
      await tester.tap(find.text(t.howToDoIt));
      await settle(tester);
      expect(find.text(titleCase(t.howTo)), findsOneWidget);
      await tester.binding.handlePopRoute();
      await settle(tester);
      await tester.ensureVisible(find.bySemanticsLabel('${t.setNumber(1)}, ${t.moreOptions}'));
      await tester.tap(find.bySemanticsLabel('${t.setNumber(1)}, ${t.moreOptions}'));
      await settle(tester);
      expect(find.text(t.deleteSet), findsOneWidget);
      expect(find.text(t.setTypeCluster), findsNothing);
      await tester.ensureVisible(find.text(t.setMoreKinds));
      await settle(tester, 2);
      await tester.tap(find.text(t.setMoreKinds));
      await settle(tester, 2);
      expect(find.text(t.setTypeCluster), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.binding.handlePopRoute();
      await settle(tester);
      await tester.tap(find.bySemanticsLabel(t.workoutMenu));
      await settle(tester);
      expect(find.text(t.discardWorkout), findsOneWidget);
      expect(tester.takeException(), isNull);
      await close(tester);
    });

    testWidgets('a past workout is saved in three taps at ${size.width} x$scale', (tester) async {
      phone(tester, size, scale);
      start([bench, raise], shiftDays(todayDate(), -1));
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      expect(find.text(t.firstTimeLight), findsNothing);
      await tester.tap(find.text(t.tickAllExercises(2)));
      await settle(tester);
      now = now.add(const Duration(seconds: 2));
      await tester.tap(find.widgetWithText(GoButton, t.finishShort));
      await settle(tester);
      expect(fit.sessions, hasLength(1));
      expect(find.text(t.lwWorkoutWord), findsOneWidget);
      expect(tester.takeException(), isNull);
      await close(tester);
    });

    testWidgets('finish asks about unticked sets at ${size.width} x$scale', (tester) async {
      phone(tester, size, scale);
      start();
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      await finish(tester);
      await settle(tester);
      expect(find.text(t.finishAskTitle), findsOneWidget);
      expect(find.text(t.finishAskTicked), findsNothing);
      await tester.tap(find.text(t.keepTraining));
      await settle(tester);
      expect(fit.sessionOpen, isTrue);
      fit.toggleSet(0, 0);
      fit.skipRest();
      await settle(tester, 2);
      await finish(tester);
      await settle(tester);
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(t.finishAskTicked));
      await settle(tester);
      expect(fit.sessions.single.exercises.single.sets, hasLength(1));
      expect(find.text(t.lwWorkoutWord), findsOneWidget);
      expect(tester.takeException(), isNull);
      await close(tester);
    });
  }

  testWidgets('the result opens at the top and an empty one says so', (tester) async {
    phone(tester, const Size(360, 780), 1);
    start([bench, raise]);
    fit.toggleSet(0, 0);
    fit.skipRest();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    await tester.drag(find.byType(SingleChildScrollView).first, const Offset(0, -500));
    await settle(tester, 3);
    fit.finishSession();
    await settle(tester);
    expect(tester.getRect(find.text(t.lwWorkoutWord)).top, inInclusiveRange(0, 200));
    fit.saveAndExit();
    fit.sessions.clear();
    start();
    fit.finishSession();
    await settle(tester);
    expect(find.text(t.nothingSavedTitle), findsOneWidget);
    expect(find.text(t.lwWorkoutWord), findsNothing);
    await close(tester);
  });

  testWidgets('back keeps the workout, only the menu throws it away', (tester) async {
    phone(tester, const Size(360, 780), 1);
    start();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    await tester.binding.handlePopRoute();
    await settle(tester, 4);
    expect((fit.route, fit.sessionParked), ('home', true));
    expect(find.text(t.keepsRunning), findsOneWidget);
    fit.stepBackIntoSession();
    fit.toggleSessionLock();
    await settle(tester);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(fit.route, 'session');
    fit.toggleSessionLock();
    await settle(tester);
    await tester.tap(find.bySemanticsLabel(t.workoutMenu));
    await settle(tester);
    await tester.tap(find.text(t.discardWorkout));
    await settle(tester);
    expect(find.text(t.discardTitle), findsOneWidget);
    await tester.tap(find.text(t.keepTraining));
    await settle(tester);
    expect(fit.sessionOpen, isTrue);
    await tester.tap(find.bySemanticsLabel(t.workoutMenu));
    await settle(tester);
    await tester.tap(find.text(t.discardWorkout));
    await settle(tester);
    await tester.tap(find.text(t.discard));
    await settle(tester);
    expect(fit.session, isNull);
    await close(tester);
  });

  group('medals', () {
    Future<void> open(WidgetTester tester) async {
      phone(tester, const Size(360, 780), 1);
      fit.gamification = true;
      fit.pendingAwards.clear();
      await tester.pumpWidget(const GymManeApp());
      await settle(tester, 2);
    }

    testWidgets('one full screen a day, the next is a small message', (tester) async {
      await open(tester);
      fit.pendingAwards.add(AwardId.firstWorkout);
      fit.refreshWidgets();
      fit.goHome();
      await settle(tester, 26);
      expect(find.byType(AwardCelebration), findsOneWidget);
      expect(fit.partyDay, todayDate());
      await tester.tap(find.text(t.awardNice));
      await settle(tester, 2);
      fit.pendingAwards.add(AwardId.firstRoutine);
      fit.goHome();
      await settle(tester, 34);
      expect(find.byType(AwardCelebration), findsNothing);
      expect(find.text(t.medalToast), findsOneWidget);
      expect(fit.pendingAwards, isEmpty);
      await close(tester);
    });

    testWidgets('the first step medal never fills the screen', (tester) async {
      await open(tester);
      fit.pendingAwards.add(AwardId.firstStep);
      fit.goHome();
      await settle(tester, 26);
      expect(find.byType(AwardCelebration), findsNothing);
      expect(find.text(t.medalToast), findsOneWidget);
      expect(fit.partyDue, isFalse);
      await close(tester);
    });

    testWidgets('waits for an open sheet', (tester) async {
      await open(tester);
      fit.pendingAwards.add(AwardId.firstWorkout);
      showAddSheet(tester.element(find.byType(Scaffold).first));
      fit.goHome();
      await settle(tester, 40);
      expect(find.byType(AwardCelebration), findsNothing);
      await tester.binding.handlePopRoute();
      await settle(tester, 16);
      expect(find.byType(AwardCelebration), findsOneWidget);
      await close(tester);
    });

    testWidgets('waits until the first tour is over', (tester) async {
      Guide.instance = Guide();
      addTearDown(() => Guide.instance = Guide());
      Guide.instance.init();
      Guide.instance.welcome();
      await open(tester);
      fit.pendingAwards.add(AwardId.firstWorkout);
      fit.goHome();
      await settle(tester, 40);
      expect(find.byType(AwardCelebration), findsNothing);
      expect(find.text(t.tipsSkip), findsOneWidget);
      await tester.tap(find.text(t.tipsSkip));
      await settle(tester, 20);
      expect(Guide.instance.tourDue, isFalse);
      expect(find.byType(AwardCelebration), findsOneWidget);
      await close(tester);
    });

    testWidgets('a very long name stays on the medal', (tester) async {
      phone(tester, const Size(320, 640), 1.3);
      fit.profile.name = 'Maximiliana Konstantinopolitanska Venkatanarasimharajuvaripeta';
      await tester.pumpWidget(const GymManeApp());
      await tester.pump();
      Navigator.of(tester.element(find.byType(Scaffold).first)).push(MaterialPageRoute<void>(
          builder: (_) => AwardCelebration(id: AwardId.firstWorkout, onClose: () {})));
      await settle(tester, 12);
      expect(tester.takeException(), isNull);
      for (final e in find.text(fit.displayName).evaluate()) {
        final box = e.renderObject! as RenderBox;
        final right = box.localToGlobal(Offset(box.size.width, 0)).dx;
        expect(right, lessThanOrEqualTo(320));
      }
      await close(tester);
    });
  });

  test('a set without numbers stays out of the count', () {
    expect(SessionSet(0, 20, false).logged.reps, 0);
  });
}
