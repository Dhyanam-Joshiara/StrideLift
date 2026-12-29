import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/movements.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/profile.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/start_sheet.dart';
import 'package:gymmane/services/idle_check.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/form_video.dart';
import 'package:gymmane/widgets/strength_level_card.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf', incline = 'ns0SIbU', shoulder = '3d7wHyd', pushdown = 'rope-tricep-pushdown', assisted = 'kiJ4Z2K';

DateTime ago({int days = 0, int minutes = 0}) => DateTime.now().subtract(Duration(days: days, minutes: minutes));

LoggedSession logged(DateTime at, Map<String, List<LoggedSet>> work, {String? routine}) =>
    LoggedSession(at, 1800, [
      for (final e in work.entries) LoggedExercise(e.key, fit.exerciseById(e.key)!.name, fit.exerciseById(e.key)!.primary, e.value),
    ], routineId: routine);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.warmUpOn = false;
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
    fit.startCountdown = false;
    fit.autoAdvance = false;
    fit.trained = 'regular';
  });

  tearDown(() {
    IdleCheck.instance.wasShownForTest = null;
    if (fit.session != null) fit.saveAndExit();
    fit.closeTrain();
  });

  void plan(List<String> muscles, [int minutes = 40]) {
    fit.preferSuggested = true;
    fit.setPlanMinutes(minutes);
    fit.startMuscles(muscles);
  }

  group('a session that fits the time', () {
    test('lands within about three minutes and never repeats a movement', () {
      for (final muscles in kMuscleSets.entries) {
        for (final n in const [20, 40]) {
          plan(muscles.value, n);
          expect(fit.trainMinutes, inInclusiveRange(n - 3.5, n + 3.5), reason: '${muscles.key} $n');
          final moves = [for (final id in fit.sessionPicks) movementOf(fit.exerciseById(id)!).id];
          expect(moves.toSet().length, moves.length, reason: '$moves');
          expect(moves.length, lessThanOrEqualTo(9));
          fit.closeTrain();
        }
      }
    });

    test('caps per muscle, and extra sets when one muscle has time left', () {
      plan(const ['chest'], 60);
      expect(fit.sessionPicks.length, 4);
      expect(fit.pickPlans[bench]!.sets, 5);
      expect(fit.pickPlans.values.every((p) => p.sets <= 5), isTrue);
      fit.closeTrain();
      plan(kMuscleSets['push']!, 60);
      int of(String m) => fit.sessionPicks.where((id) => fit.exerciseById(id)!.primary == m).length;
      expect(of('chest'), lessThanOrEqualTo(3));
      expect(of('triceps'), lessThanOrEqualTo(2));
    });

    test('new lifts start with the suggested sets and rest, known lifts keep their own', () {
      fit.sessions.add(logged(ago(days: 5), {bench: [LoggedSet(6, 70), LoggedSet(6, 70), LoggedSet(5, 70), LoggedSet(5, 70)]}));
      plan(const ['chest', 'triceps']);
      fit.startSession();
      final s = fit.session!;
      expect(s.exercises.first.id, bench);
      expect([for (final st in s.exercises.first.sets) (st.reps, st.weight)], [(6, 70.0), (6, 70.0), (5, 70.0), (5, 70.0)]);
      final push = s.exercises.firstWhere((e) => e.id == pushdown);
      expect(push.sets.map((st) => st.reps).toSet(), {12});
      expect(fit.sessionRestFor(push), 75);
      expect(fit.sessionRestFor(s.exercises.first), 120);
      fit.setExerciseRest(pushdown, 45);
      expect(fit.sessionRestFor(push), 45);
    });

    test('done yesterday moves back, favourites come first', () {
      fit.sessions.add(logged(ago(days: 1), {bench: [LoggedSet(8, 60)]}));
      fit.toggleFavorite(incline);
      plan(const ['chest'], 20);
      expect(fit.sessionPicks.first, incline);
      expect(fit.sessionPicks, isNot(contains(bench)));
    });

    test('a tired muscle sits out until it is asked back', () {
      fit.sessions.add(logged(ago(minutes: 60), {bench: [for (var i = 0; i < 12; i++) LoggedSet(8, 60)]}));
      plan(const ['chest', 'back']);
      expect(fit.tiredMuscles, ['chest']);
      expect(fit.sessionPicks.every((id) => fit.exerciseById(id)!.primary == 'back'), isTrue);
      fit.trainTiredAnyway('chest');
      expect(fit.tiredMuscles, isEmpty);
      expect(fit.sessionPicks.any((id) => fit.exerciseById(id)!.primary == 'chest'), isTrue);
      fit.closeTrain();
      plan(const ['chest']);
      expect(fit.allTired, isTrue);
      expect(fit.sessionPicks, isNotEmpty);
    });

    test('swap keeps the place and the muscle, shuffle brings others', () {
      plan(const ['chest', 'back']);
      final before = fit.pickSeed.toList();
      expect(fit.swapPick(before[1]), isTrue);
      final after = fit.pickSeed.toList();
      expect(after[1], isNot(before[1]));
      expect(fit.exerciseById(after[1])!.primary, fit.exerciseById(before[1])!.primary);
      expect(movementOf(fit.exerciseById(after[1])!).id, isNot(movementOf(fit.exerciseById(before[1])!).id));
      expect([after[0], ...after.skip(2)], [before[0], ...before.skip(2)]);
      expect(fit.sessionPicks.toList(), after);
      fit.shufflePicks();
      expect(fit.pickSeed.toSet(), isNot(after.toSet()));
      expect(fit.reviewExercises().take(fit.pickSeed.length).map((e) => e.id), fit.pickSeed);
    });

    test('own additions survive another time, the choice is remembered', () {
      plan(const ['chest']);
      fit.togglePick('qXTaZnJ');
      fit.setPlanMinutes(20);
      expect(fit.sessionPicks, contains('qXTaZnJ'));
      final saved = fit.toJson();
      fit.resetAllData();
      fit.warmUpOn = false;
      expect(fit.planMinutes, 40);
      fit.tryApplyBackup(saved);
      expect(fit.planMinutes, 20);
      expect(() => fit.loadTraining({'min': 'x', 'left': 3, 'idle': 7}), returnsNormally);
      expect((fit.planMinutes, fit.idleMinutes, fit.setHints), (40, 45, true));
    });
  });

  group('records in words', () {
    void open(List<LoggedSet> before, String id) {
      fit.sessions.add(logged(ago(days: 5), {id: before}));
      fit.startWithExercise(id);
    }

    RecordWord? tick(int i, int reps, double kg, {SetKind kind = SetKind.normal}) {
      while (fit.session!.exercises.first.sets.length <= i) {
        fit.addSet(0);
      }
      fit.setSetKind(0, i, kind);
      fit.setSessionReps(0, i, reps);
      fit.setSessionWeight(0, i, kg);
      if (!fit.session!.exercises.first.sets[i].done) fit.toggleSet(0, i);
      return fit.recordWord(0, i);
    }

    test('each kind has its own words', () {
      open([LoggedSet(5, 100), LoggedSet(10, 80), LoggedSet(20, 50)], bench);
      expect(tick(0, 4, 90, kind: SetKind.warmup), isNull);
      expect(tick(1, 5, 80), isNull);
      expect(tick(2, 11, 80), RecordWord.repsAtWeight);
      expect(tick(3, 8, 97.5), RecordWord.bestMax);
      expect(tick(4, 1, 102.5), RecordWord.heaviest);
      expect(tick(5, 21, 60), RecordWord.biggestSet);
    });

    test('nothing the first time an exercise is done', () {
      fit.startWithExercise(bench);
      expect(tick(0, 5, 60), isNull);
      expect(tick(1, 6, 70), isNull);
      expect(fit.liveSetIsRecord(0, 1), isFalse);
      fit.finishSession();
      expect(fit.summaryPrs, 0);
    });

    test('less help is better on an assisted machine', () {
      open([LoggedSet(8, 30)], assisted);
      expect(fit.isAssisted(assisted), isTrue);
      expect(tick(0, 8, 25), RecordWord.leastHelp);
      expect(fit.setTrend(0, 0), 1);
      expect(tick(1, 8, 35), isNull);
    });

    test('arrows compare with the same set last time', () {
      open([LoggedSet(8, 80), LoggedSet(8, 80), LoggedSet(8, 80), LoggedSet(8, 80)], bench);
      tick(0, 9, 80);
      tick(1, 8, 80);
      tick(2, 7, 80);
      tick(3, 3, 85);
      expect([for (var i = 0; i < 4; i++) fit.setTrend(0, i)], [1, 0, -1, -1]);
      fit.toggleSetHints();
      expect(fit.setTrend(0, 0), isNull);
      expect(fit.recordWord(0, 0), isNull);
      expect(fit.liveSetIsRecord(0, 0), isTrue);
    });

    test('a hint only when one or two reps away', () {
      open([LoggedSet(9, 80), LoggedSet(5, 90)], bench);
      fit.setSessionWeight(0, 0, 80);
      fit.setSessionReps(0, 0, 8);
      expect(fit.closeToRecord(0, 0), 2);
      fit.setSessionReps(0, 0, 9);
      expect(fit.closeToRecord(0, 0), 1);
      fit.setSessionReps(0, 0, 5);
      expect(fit.closeToRecord(0, 0), isNull);
      fit.setSessionWeight(0, 0, 72.5);
      fit.setSessionReps(0, 0, 9);
      expect(fit.closeToRecord(0, 0), isNull);
    });
  });

  group('exercises not reached', () {
    late Routine r;
    setUp(() {
      final id = fit.createRoutine('Push');
      for (final e in const [bench, shoulder, incline, pushdown]) {
        fit.toggleRoutineExercise(id, e);
      }
      r = fit.routineById(id)!;
    });

    void doFirst(int n) {
      for (var i = 0; i < n; i++) {
        fit.toggleSetAt(i, 0);
      }
      fit.finishSession();
      fit.saveAndExit();
    }

    test('the next start asks once and can put them first', () {
      fit.startRoutine(r);
      expect(fit.leftoverAsk, isEmpty);
      fit.swapSessionExercise(1, '67n3r98');
      doFirst(2);
      final saved = fit.toJson();
      fit.tryApplyBackup(saved);
      r = fit.routineById(r.id)!;
      expect(fit.leftoversOf(r), [incline, pushdown]);
      fit.startRoutine(r);
      expect([for (final e in fit.leftoverAsk) e.id], [incline, pushdown]);
      fit.answerLeftovers(true);
      expect([for (final e in fit.session!.exercises) e.id], [incline, pushdown, bench, shoulder]);
      expect(fit.leftoverAsk, isEmpty);
      fit.saveAndExit();
      fit.startRoutine(r);
      expect(fit.leftoverAsk, isEmpty);
    });

    testWidgets('a pain warning does not wait for the question about leftovers', (tester) async {
      fit.startRoutine(r);
      fit.session!.exercises.first.sets.first.note = 'sharp pain in left shoulder';
      doFirst(1);
      fit.startRoutine(r);
      fit.endCountdown();
      expect(fit.leftoverAsk, isNotEmpty);
      await tester.pumpWidget(const GymManeApp());
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.textContaining('You wrote about pain last time'), findsOneWidget);
      fit.discardSession();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 5));
    });

    test('old, deleted or finished workouts do not ask', () {
      fit.startRoutine(r);
      doFirst(1);
      final undo = fit.deleteSession(fit.sessions.single);
      expect(fit.leftoversOf(r), isEmpty);
      undo();
      expect(fit.leftoversOf(r), hasLength(3));
      fit.leftovers[r.id] = (at: ago(days: 8), slots: const [incline]);
      expect(fit.leftoversOf(r), isEmpty);
      fit.startRoutine(r);
      doFirst(4);
      expect(fit.leftovers, isEmpty);
    });
  });

  group('still training', () {
    void quiet(int minutes, {bool ticked = true}) {
      fit.startWithExercise(bench);
      if (ticked) fit.toggleSet(0, 0);
      fit.skipRest();
      final at = ago(minutes: minutes);
      fit.session!
        ..quietFrom = at
        ..lastDoneAt = ticked ? at : null
        ..lastDoneElapsed = ticked ? 600 : null;
    }

    test('asks after quiet minutes, not while paused, off or resting', () {
      quiet(46);
      expect(fit.idleAsking, isTrue);
      fit.setIdleMinutes(0);
      expect(fit.idleAsking, isFalse);
      fit.setIdleMinutes(45);
      fit.toggleSessionPause();
      expect(fit.idleAsking, isFalse);
      fit.toggleSessionPause();
      expect(fit.idleAsking, isFalse);
      fit.answerIdle(true);
      expect(fit.sessionOpen, isTrue);
      fit.session!.quietFrom = ago(minutes: 46);
      fit.answerIdle(false);
      expect(fit.idleAsking, isFalse);
      expect(fit.sessionOpen, isTrue);
    });

    test('is saved at the last set only when the question was shown', () async {
      quiet(56);
      final end = fit.session!.lastDoneAt!;
      IdleCheck.instance.wasShownForTest = () async => false;
      await fit.checkIdle();
      expect(fit.sessionOpen, isTrue);
      IdleCheck.instance.wasShownForTest = () async => true;
      await fit.checkIdle();
      expect(fit.isSessionComplete, isTrue);
      final saved = fit.sessions.single;
      expect(saved.date, end.add(const Duration(minutes: 1)));
      expect(saved.durationSec, 660);
      expect(fit.forgotEndAt, isNull);
      expect(fit.session!.autoEnded, isTrue);
      fit.continueSession();
      expect(fit.sessionOpen, isTrue);
      expect(fit.sessions, isEmpty);
      expect(fit.idleAsking, isFalse);
    });

    test('waits ten minutes, and never throws away a workout with nothing ticked', () async {
      IdleCheck.instance.wasShownForTest = () async => true;
      quiet(50);
      await fit.checkIdle();
      expect(fit.sessionOpen, isTrue);
      fit.saveAndExit();
      quiet(90, ticked: false);
      await fit.checkIdle();
      expect(fit.sessionOpen, isTrue);
      expect(fit.sessionPaused, isTrue);
    });

    test('a parked workout is saved without moving the person', () async {
      IdleCheck.instance.wasShownForTest = () async => true;
      quiet(70);
      fit.parkSession();
      fit.goNutrition();
      await fit.checkIdle();
      expect(fit.route, 'nutrition');
      expect(fit.session, isNull);
      expect(fit.sessions, hasLength(1));
    });

    test('the offer after finishing late ends at the same time', () {
      quiet(40);
      final end = fit.session!.lastDoneAt!;
      fit.session!.lastDoneElapsed = fit.sessionElapsed - 2400;
      fit.finishSession();
      expect(fit.forgotEndAt, end);
      fit.endAtLastSet();
      expect(fit.sessions.single.date, end.add(const Duration(minutes: 1)));
      expect(fit.forgotEndAt, isNull);
    });

    test('survives a restart', () {
      quiet(46);
      final saved = fit.session!.toJson();
      final back = WorkoutSession.fromJson(saved);
      expect(back.quietFrom, fit.session!.quietFrom);
      expect(WorkoutSession.fromJson({'ex': [], 'i': 0}).quietFrom, isNull);
    });
  });

  group('small things', () {
    test('the rest notification names the next set', () {
      fit.sessions.add(logged(ago(days: 5), {bench: [LoggedSet(8, 80), LoggedSet(8, 80)]}));
      fit.startWithExercise(bench);
      fit.toggleSet(0, 0);
      expect(fit.nextSetText, contains('Barbell Bench Press, '));
      expect(fit.nextSetText, contains('80 kg × 8'));
      fit.setSessionWeight(0, 1, 82.5);
      expect(fit.nextSetText, contains('82.5 kg × 8'));
    });

    test('deleting a workout or a set can be undone', () {
      final a = logged(ago(days: 3), {bench: [LoggedSet(8, 80)], incline: [LoggedSet(9, 30), LoggedSet(8, 30)]});
      final b = logged(ago(days: 1), {bench: [LoggedSet(8, 80)]});
      fit.sessions.addAll([a, b]);
      final undo = fit.deleteSession(a);
      expect(fit.sessions, [b]);
      undo();
      undo();
      expect(fit.sessions, [a, b]);
      final set = fit.removeLoggedSet(b, b.exercises.single, 0)!;
      expect(fit.sessions, [a]);
      set();
      expect(fit.sessions, [a, b]);
      expect(b.exercises.single.sets.single.reps, 8);
    });

    test('the video search uses the English name', () {
      fit.setLanguage('es');
      expect(formVideoSearch(fit.exerciseById(bench)!).toString(),
          'https://www.youtube.com/results?search_query=Barbell+Bench+Press+form');
    });

    test('a routine shows about how long it takes', () {
      final id = fit.createRoutine('Push');
      expect(fit.routineMinutes(fit.routineById(id)!), 0);
      fit.toggleRoutineExercise(id, bench);
      fit.toggleRoutineExercise(id, shoulder);
      expect(fit.routineMinutes(fit.routineById(id)!), 15);
      expect(fit.routineSize(fit.routineById(id)!), '2 exercises · ≈ 15 min');
    });
  });

  group('strength level', () {
    test('needs a weigh-in near that day', () {
      fit.profile = Profile(weightKg: 80, age: 30);
      fit.sessions.add(logged(ago(days: 5), {bench: [LoggedSet(1, 88)]}));
      expect(fit.strengthLevelOf(bench), isNull);
      fit.bodyweight.add(BodyweightEntry(ago(days: 60), 80));
      expect(fit.strengthLevelOf(bench), isNull);
      fit.bodyweight.add(BodyweightEntry(ago(days: 20), 80));
      final s = fit.strengthLevelOf(bench)!;
      expect(s.level, 2);
      expect(s.nextKg, closeTo(116, 0.1));
      expect(strengthLevelName(s.level), 'Intermediate');
      expect(fit.strengthLevelOf(incline), isNull);
    });

    test('eases with age and differs by sex', () {
      fit.bodyweight.add(BodyweightEntry(ago(days: 2), 80));
      fit.sessions.add(logged(ago(days: 5), {bench: [LoggedSet(1, 80)]}));
      fit.profile = Profile(weightKg: 80, age: 30);
      expect(fit.strengthLevelOf(bench)!.level, 1);
      fit.profile = Profile(weightKg: 80, age: 60);
      expect(fit.strengthLevelOf(bench)!.level, 2);
      fit.profile = Profile(weightKg: 80, age: 30, sex: 'female');
      expect(fit.strengthLevelOf(bench)!.level, 3);
      expect(fit.strengthLevelOf(bench)!.nextKg, isNull);
      expect(strengthAgeFactor(40), 1);
      expect(strengthAgeFactor(95), 0.6);
    });
  });

  group('screens', () {
    for (final size in const [Size(320, 640), Size(360, 780)]) {
      Future<void> pump(WidgetTester tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpWidget(const GymManeApp());
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pump(const Duration(milliseconds: 600));
      }

      testWidgets('step 2 at $size', (tester) async {
        fit.sessions.add(logged(ago(minutes: 60), {bench: [for (var i = 0; i < 12; i++) LoggedSet(8, 60)]}));
        plan(const ['chest', 'back']);
        await pump(tester);
        expect(tester.takeException(), isNull);
        expect(find.text(t.planTired('Chest')), findsOneWidget);
        await Scrollable.ensureVisible(tester.element(find.text(t.planTiredAnyway)), alignment: 0.5);
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text(t.planTiredAnyway));
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text(t.planTired('Chest')), findsNothing);
        final n = fit.trainMinutes;
        await Scrollable.ensureVisible(tester.element(find.text('20 min')), alignment: 0.5);
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('20 min'));
        await tester.pump(const Duration(milliseconds: 400));
        expect(fit.trainMinutes, lessThan(n));
        expect(find.textContaining('≈\u00a0${fit.trainMinutes}\u00a0', findRichText: true), findsOneWidget);
        final first = fit.pickSeed.first;
        final swap = find.bySemanticsLabel(t.planSwap(t.catalogName(first, fit.exerciseById(first)!.name)));
        await tester.ensureVisible(swap);
        await tester.tap(swap, warnIfMissed: false);
        await tester.pump(const Duration(milliseconds: 400));
        expect(tester.takeException(), isNull);
      });

      for (final layout in const ['cards', 'list']) {
        testWidgets('workout $layout at $size', (tester) async {
          fit.sessionLayout = layout;
          fit.sessions.add(logged(ago(days: 5), {bench: [LoggedSet(9, 80), LoggedSet(8, 80), LoggedSet(8, 80)]}));
          fit.startWithExercise(bench);
          fit.setSessionReps(0, 0, 10);
          fit.toggleSet(0, 0);
          fit.skipRest();
          fit.setSessionReps(0, 1, 9);
          await pump(tester);
          expect(tester.takeException(), isNull);
          expect(find.text(t.recRepsAtWeight), findsOneWidget);
          expect(find.bySemanticsLabel(RegExp(t.trendUpSet)), findsOneWidget);
          expect(find.text(t.recClose(2)), findsOneWidget);
          fit.session!.quietFrom = ago(minutes: 46);
          fit.setSessionReps(0, 1, 8);
          await tester.pump(const Duration(milliseconds: 500));
          expect(find.text(t.idleTitle), findsOneWidget);
          await tester.ensureVisible(find.text(t.idleKeep));
          await tester.tap(find.text(t.idleKeep));
          await tester.pump(const Duration(milliseconds: 500));
          expect(find.text(t.idleTitle), findsNothing);
          expect(tester.takeException(), isNull);
          fit.saveAndExit();
          await tester.pump(const Duration(milliseconds: 600));
        });
      }

      testWidgets('leftovers, saved note and exercise page at $size', (tester) async {
        final id = fit.createRoutine('Push');
        for (final e in const [bench, shoulder, pushdown]) {
          fit.toggleRoutineExercise(id, e);
        }
        fit.bodyweight.add(BodyweightEntry(ago(days: 2), 80));
        fit.bodyKnown = true;
        fit.startRoutine(fit.routineById(id)!);
        fit.toggleSetAt(0, 0);
        fit.finishSession();
        fit.saveAndExit();
        fit.startRoutine(fit.routineById(id)!);
        await pump(tester);
        await tester.tap(find.textContaining(t.leftTitle));
        await pump(tester);
        await tester.pump(const Duration(milliseconds: 500));
        expect(find.text(t.leftFirst), findsOneWidget);
        await tester.ensureVisible(find.text(t.leftFirst));
        await tester.tap(find.text(t.leftFirst));
        await tester.pump(const Duration(milliseconds: 500));
        expect(fit.session!.exercises.first.id, shoulder);
        await tester.pump(const Duration(milliseconds: 500));
        expect(find.text(t.leftFirst), findsNothing);
        fit.toggleSetAt(0, 0);
        fit.session!.autoEnded = true;
        fit.finishSession(atLastSet: true);
        await tester.pump(const Duration(seconds: 2));
        expect(find.textContaining('It was quiet for a while'), findsOneWidget);
        expect(tester.takeException(), isNull);
        fit.saveAndExit();
        fit.openExercise(bench);
        await tester.pump(const Duration(seconds: 1));
        expect(find.text(t.strengthTitle.toUpperCase(), skipOffstage: false), findsOneWidget);
        await tester.tap(find.text(t.howToDoIt));
        await tester.pump(const Duration(seconds: 1));
        expect(find.text(t.youtubeForm), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pump(const Duration(seconds: 1));
        expect(tester.takeException(), isNull);
        fit.goHome();
        await tester.pump(const Duration(seconds: 1));
      });

      testWidgets('start sheet at $size', (tester) async {
        final id = fit.createRoutine('Push');
        fit.toggleRoutineExercise(id, bench);
        await pump(tester);
        showStartSheet(tester.element(find.byType(Pressable).first));
        await tester.pump(const Duration(milliseconds: 600));
        await tester.pump(const Duration(milliseconds: 600));
        expect(find.textContaining('≈'), findsWidgets);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
