import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/live_workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/start_countdown.dart';
import 'package:gymmane/widgets/workout/flow_parts.dart';
import 'package:gymmane/widgets/workout/workout_hints.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';
const press = '3d7wHyd';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var now = DateTime(2026, 6, 15, 12);
  final key = GlobalKey();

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
    fit.setThemeDark();
    fit.setUnits('kg');
    fit.goHome();
    now = now.add(const Duration(minutes: 1));
    WorkoutState.tapNow = () => now;
  });

  tearDown(() {
    WorkoutState.tapNow = DateTime.now;
    if (fit.session != null) fit.saveAndExit();
  });

  void history([int ago = 3]) => fit.sessions.add(LoggedSession(atClock(shiftDays(todayDate(), -ago), 9, 0), 2700, [
        LoggedExercise(bench, fit.exerciseById(bench)!.name, fit.exerciseById(bench)!.primary,
            [for (var i = 0; i < 3; i++) LoggedSet(10, 30)]),
      ]));

  String routine([List<String> ids = const [bench, press]]) {
    final r = fit.createRoutine('Chest and triceps');
    for (final id in ids) {
      fit.toggleRoutineExercise(r, id);
    }
    return r;
  }

  void start([List<String> ids = const [bench, press]]) => fit.startRoutine(fit.routineById(routine(ids))!);

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    now = now.add(const Duration(seconds: 3));
  }

  Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double scale = 1, double bottom = 0}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = FakeViewPadding(bottom: bottom);
    tester.view.viewPadding = FakeViewPadding(bottom: bottom);
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(RepaintBoundary(key: key, child: const GymManeApp()));
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    if (fit.session != null) fit.saveAndExit();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  Future<void> shot(WidgetTester tester, String name) async {
    final out = Platform.environment['OUT'];
    if (out == null) return;
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.runAsync(() async {
      final img = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage(pixelRatio: 2);
      final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
      File('$out/$name.png').writeAsBytesSync(Uint8List.view(bytes!.buffer));
    });
  }

  Future<void> tap(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f.first);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(f.first);
    await settle(tester);
  }

  Finder go(String label) => find.widgetWithText(GoButton, label);

  Future<void> tickAll(WidgetTester tester) async {
    while (fit.session!.exercises.any((e) => e.hasUndone)) {
      await tester.tap(find.byType(GoButton));
      await tester.pump(const Duration(milliseconds: 100));
      now = now.add(const Duration(seconds: 3));
      fit.skipRest();
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pump(const Duration(seconds: 4));
    await settle(tester);
  }

  testWidgets('the countdown names what comes first', (tester) async {
    history();
    fit.startCountdown = true;
    start();
    await open(tester);
    expect(fit.countdownUntil, isNotNull);
    expect(find.text(t.lwWarm), findsWidgets);
    expect(
        find.descendant(of: find.byType(StartCountdown), matching: find.text(flowMoveName(fit.flowRun!.move))), findsOneWidget);
    expect(find.descendant(of: find.byType(StartCountdown), matching: find.text(fit.exerciseById(bench)!.name)), findsNothing);
    fit.startCountdown = false;
    await close(tester);
  });

  testWidgets('one start, warm-up, sets, cool-down and one result', (tester) async {
    history();
    start();
    await open(tester);
    final s = fit.session!;
    final moves = s.run!.moves;
    expect((s.flow, s.run!.warm, moves.length > 2), (true, true, true));
    expect(find.text(t.flowMove(1, moves.length)), findsOneWidget);
    expect(go(t.flowNextMove), findsOneWidget);
    expect(find.text(t.flowSkipWarm), findsOneWidget);
    expect(fit.screenStaysOn, isTrue);

    await tester.pump(Duration(seconds: moves.first.seconds));
    expect(s.run!.at, 1, reason: 'moves run by themselves');
    await tester.pump(const Duration(seconds: 12));
    await shot(tester, 'flow_1_warmup');

    final left = s.run!.left;
    fit.toggleSessionPause();
    await tester.pump(const Duration(seconds: 30));
    expect(s.run!.left, left, reason: 'pause holds the move');
    fit.toggleSessionPause();

    fit.stepOutOfSession();
    await tester.pump(const Duration(seconds: 30));
    expect(s.run!.left, left, reason: 'the place is kept outside the workout');
    fit.stepBackIntoSession();
    await settle(tester);

    while (s.run != null) {
      await tap(tester, find.byType(GoButton));
    }
    expect(s.warmDone!.moves, moves.length);
    expect(fit.warmedToday, isTrue);
    expect(fit.sessionSetCount.done, 0, reason: 'the warm-up ticks no set');
    expect(go(t.lwSetDone(1)), findsOneWidget);
    expect(find.text(t.flowWarmToast(s.warmDone!.minutes)), findsOneWidget);
    await shot(tester, 'flow_2_first_set');
    await tester.pump(const Duration(seconds: 6));

    await tickAll(tester);
    expect((s.complete, s.atEnd), (false, true));
    expect(find.text(t.flowLastTitle), findsOneWidget);
    expect(find.text(t.flowFinishNow), findsOneWidget);
    expect(go(t.hmCoolMin(fit.flowMinutes(warm: false))), findsOneWidget);
    await shot(tester, 'flow_3_last_set');

    await tap(tester, find.text(t.lwAddSet));
    expect((s.atEnd, s.exercises.last.hasUndone), (false, true), reason: 'one more set is one tap');
    await tickAll(tester);
    expect(s.atEnd, isTrue);

    await tap(tester, find.byType(GoButton));
    final cool = s.run!.moves;
    expect(s.run!.warm, isFalse);
    expect(find.text(t.flowStretch(1, cool.length)), findsOneWidget);
    expect(find.text(t.flowSkipCool), findsOneWidget);
    await tester.pump(const Duration(seconds: 11));
    await shot(tester, 'flow_4_cooldown');
    for (final m in cool) {
      await tester.pump(Duration(seconds: m.seconds));
    }
    await settle(tester);

    expect(s.complete, isTrue);
    final saved = fit.sessions.last;
    expect((saved.warm!.moves, saved.cool!.moves), (moves.length, cool.length));
    final sets = saved.exercises.fold(0, (a, e) => a + e.sets.length);
    expect(saved.setCount, sets, reason: 'moves are not sets');
    expect(saved.exercises.length, 2);
    expect(find.byType(FlowResult), findsOneWidget);
    expect(find.text(t.flowMovesDone(saved.warm!.moves, saved.warm!.minutes)), findsOneWidget);
    expect(find.text(t.mobCool), findsNothing, reason: 'no second cool-down is offered');
    expect(fit.mobilityDays.where((d) => d == todayDate()), hasLength(1));
    await shot(tester, 'flow_5_result');

    final back = LoggedSession.fromJson(jsonDecode(jsonEncode(saved.toJson())) as Map<String, dynamic>);
    expect((back.warm!.seconds, back.cool!.moves), (saved.warm!.seconds, saved.cool!.moves));
    await close(tester);
  });

  testWidgets('skipping is one tap, and after the third time the app asks once', (tester) async {
    history();
    await open(tester);
    for (var i = 1; i <= 3; i++) {
      start();
      await settle(tester);
      await tap(tester, find.text(t.flowSkipWarm));
      expect(go(t.lwSetDone(1)), findsOneWidget);
      expect(fit.warmSkips, i);
      expect(find.byType(FlowAskCard), i < 3 ? findsNothing : findsOneWidget);
      expect(find.byType(WorkoutHints), i < 3 ? findsOneWidget : findsNothing);
      if (i < 3) {
        fit.saveAndExit();
        await settle(tester);
      }
    }
    await tap(tester, find.text(t.flowLeaveOut));
    expect((fit.warmUpOn, fit.warmAsked, find.byType(FlowAskCard).evaluate().length), (false, true, 0));
    fit.saveAndExit();
    start();
    await settle(tester);
    expect(fit.session!.run, isNull);

    await tickAll(tester);
    await tap(tester, find.text(t.flowFinishNow));
    expect((fit.session!.complete, fit.coolSkips), (true, 1));
    for (var i = 2; i <= 3; i++) {
      fit.saveAndExit();
      start();
      await settle(tester);
      await tickAll(tester);
      await tap(tester, find.byType(GoButton));
      await tap(tester, find.text(t.flowSkipCool));
      expect((fit.session!.complete, fit.coolSkips), (true, i));
    }
    expect(find.text(t.flowAskCool), findsOneWidget);
    await tap(tester, find.text(t.flowKeep));
    expect((fit.coolDownOn, fit.coolAsked, fit.coolSkips), (true, true, 0));
    expect(find.text(t.flowAskCool), findsNothing);
    await close(tester);
  });

  testWidgets('doing a part breaks the row of skips', (tester) async {
    history();
    fit.warmSkips = 2;
    start();
    while (fit.session!.run != null) {
      fit.nextMove();
    }
    expect(fit.warmSkips, 0);
    await tester.pump(const Duration(seconds: 1));
    fit.saveAndExit();
  });

  testWidgets('the place is kept after the app was closed', (tester) async {
    history();
    start();
    await tester.pump(const Duration(seconds: 47));
    final run = fit.session!.run!;
    final at = (run.at, run.left);
    fit.persistNow();
    fit.saveAndExit(stay: true);
    final stored = WorkoutSession.fromJson(jsonDecode(jsonEncode((WorkoutSession()
          ..flow = true
          ..run = run
          ..warmDone = null).toJson())) as Map<String, dynamic>);
    expect((stored.run!.at, stored.run!.left, stored.run!.moves.length, stored.flow), (at.$1, at.$2, run.moves.length, true));
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('after reopening, the same move goes on', (tester) async {
    history();
    start();
    await tester.pump(const Duration(seconds: 47));
    final run = fit.session!.run!;
    final at = (run.at, run.left);
    fit.persistNow();
    await tester.pump(const Duration(seconds: 1));
    fit.loadFromStore();
    expect((fit.session!.run!.at, fit.session!.run!.left, fit.route), (at.$1, at.$2, 'session'));
    await tester.pump(const Duration(seconds: 1));
    expect(fit.session!.run!.left, at.$2 - 1);
    fit.saveAndExit();
  });

  testWidgets('not forced where it does not belong', (tester) async {
    start();
    expect((fit.session!.flow, fit.session!.run), (false, null), reason: 'the very first workout');
    fit.saveAndExit();
    history();
    fit.startRoutine(fit.routineById(routine())!, on: shiftDays(todayDate(), -1));
    expect(fit.session!.run, isNull, reason: 'logging a past day');
    fit.saveAndExit();
    fit.startWithExercise(bench);
    expect((fit.session!.flow, fit.session!.run), (false, null), reason: 'one exercise from the library');
    fit.saveAndExit();
    fit.setWarmUp(false);
    fit.setCoolDown(false);
    start();
    expect(fit.session!.run, isNull);
    fit.toggleSet(0, 0);
    expect(fit.coolOffered, isFalse);
    fit.saveAndExit();
    fit.setWarmUp(true);
    fit.markWarm();
    start();
    expect(fit.session!.run, isNull, reason: 'warm already today');
    await tester.pump(const Duration(seconds: 2));
    fit.saveAndExit();
  });

  testWidgets('the switches work during the workout', (tester) async {
    history();
    start();
    fit.setWarmUp(false);
    expect((fit.session!.run, fit.warmSkips), (null, 0));
    fit.setWarmUp(true);
    expect(fit.session!.run?.warm, isTrue);
    await open(tester);
    await tap(tester, find.bySemanticsLabel(t.workoutMenu));
    expect(find.text(t.lwWarm), findsWidgets);
    expect(find.text(t.intCool), findsWidgets);
    await close(tester);
  });

  testWidgets('the notification never ticks a set during the warm-up', (tester) async {
    history();
    start();
    LiveWorkout.replayPending({'ids': ['done'], 'index': 0, 'progress': 0});
    expect(fit.sessionSetCount.done, 0);
    LiveWorkout.replayPending({'ids': ['flownext'], 'index': 0, 'progress': 0});
    expect(fit.session!.run!.at, 1);
    await tester.pump(const Duration(seconds: 1));
    fit.saveAndExit();
  });

  testWidgets('a forgotten workout keeps the cool-down it had', (tester) async {
    history();
    fit.setWarmUp(false);
    start([bench]);
    for (var j = 0; j < fit.session!.exercises[0].sets.length; j++) {
      fit.toggleSet(0, j);
    }
    fit.startCoolDown();
    fit.nextMove();
    fit.finishSession(atLastSet: true);
    expect(fit.sessions.last.cool!.moves, 1);
    expect(fit.coolSkips, 0, reason: 'the app ended it, nobody skipped');
    await tester.pump(const Duration(seconds: 2));
  });

  for (final (name, dark, scale, size) in [
    ('small_dark', true, 1.6, const Size(320, 640)),
    ('small_light', false, 1.6, const Size(320, 640)),
    ('light', false, 1.0, const Size(393, 852)),
  ]) {
    testWidgets('every page fits, $name, over three buttons', (tester) async {
      if (!dark) fit.setThemeLight();
      history();
      start();
      await open(tester, size: size, scale: scale, bottom: 48);
      final semantics = tester.ensureSemantics();
      void clear() {
        expect(tester.takeException(), isNull);
        expect(tester.getRect(find.byType(GoButton)).bottom, lessThanOrEqualTo(size.height - 48));
      }

      clear();
      final run = fit.session!.run!;
      expect(find.bySemanticsLabel(RegExp('${t.lwWarm}, ${t.flowMove(1, run.moves.length)}')), findsOneWidget);
      expect(find.bySemanticsLabel(t.flowLeft(run.left)), findsOneWidget);
      await shot(tester, 'flow_${name}_1_warmup');
      await tap(tester, find.text(t.flowSkipWarm));
      clear();
      await shot(tester, 'flow_${name}_2_first_set');
      await tickAll(tester);
      clear();
      await shot(tester, 'flow_${name}_3_last_set');
      await tap(tester, find.byType(GoButton));
      clear();
      await shot(tester, 'flow_${name}_4_cooldown');
      while (fit.session!.run != null) {
        fit.nextMove();
      }
      await settle(tester);
      expect(tester.takeException(), isNull);
      await shot(tester, 'flow_${name}_5_result');
      semantics.dispose();
      if (!dark) fit.setThemeDark();
      await close(tester);
    });
  }
}
