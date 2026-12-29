import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/usual_workout.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/part_hints.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';
const bench2 = 'SpYC0Kp';
const incline = 'ns0SIbU';
const pushdown = 'rope-tricep-pushdown';
const front = '3d7wHyd';
const day = ['chest', 'triceps'];

LoggedSession logged(int daysAgo, List<(String, int)> work) => LoggedSession(atClock(shiftDays(todayDate(), -daysAgo), 12, 0), 1800, [
      for (final (id, n) in work)
        LoggedExercise(id, fit.exerciseById(id)!.name, fit.exerciseById(id)!.primary, [for (var i = 0; i < n; i++) LoggedSet(8, 40)]),
    ]);

void history() => fit.sessions.addAll([
      logged(16, [(bench, 3), (bench2, 3), (pushdown, 3)]),
      logged(9, [(incline, 4), (bench, 3), (pushdown, 2)]),
      logged(2, [(incline, 4), (bench, 4), (pushdown, 3), (front, 2)]),
    ]);

String? line(PartOffer? o) => o == null ? null : partLine(o);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final f in manifest) {
      final loader = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        loader.addFont(rootBundle.load(a['asset'] as String));
      }
      await loader.load();
    }
  });

  void clean() {
    fit.resetAllData();
    fit
      ..onboarded = true
      ..trained = 'regular'
      ..gamification = false;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    clean();
    setAppLanguage('en');
  });
  tearDown(fit.persistNow);

  group('the rule', () {
    UsualDay d(List<(String, String, int)> work) => [for (final (id, m, n) in work) (id: id, primary: m, sets: n)];
    UsualWorkout? of(List<UsualDay> days, [Set<String> muscles = const {'chest', 'triceps'}]) =>
        usualWorkout(days, muscles: muscles, usable: (id) => id != 'gone');

    test('two of the last three, in their order, with the middle number of sets', () {
      final got = of([
        d([('a', 'chest', 4), ('b', 'chest', 4), ('c', 'triceps', 3), ('x', 'chest', 1)]),
        d([('a', 'chest', 3), ('b', 'chest', 3), ('c', 'triceps', 2)]),
        d([('b', 'chest', 5), ('a', 'chest', 2), ('c', 'triceps', 3), ('y', 'triceps', 3)]),
        d([('x', 'chest', 3), ('z', 'triceps', 3)]),
      ])!;
      expect(got.sets.keys.toList(), ['a', 'b', 'c']);
      expect(got.sets, {'a': 3, 'b': 4, 'c': 3});
      expect(got.days, 3);
    });

    test('otherwise the last one, and other days do not count', () {
      final got = of([
        d([('p', 'back', 9), ('c', 'triceps', 1)]),
        d([('q', 'biceps', 6), ('c', 'triceps', 6)]),
        d([('a', 'chest', 3), ('gone', 'chest', 3), ('c', 'triceps', 3)]),
        d([('b', 'chest', 3), ('e', 'triceps', 3)]),
      ])!;
      expect(got.sets.keys.toList(), ['a', 'c']);
      expect(got.days, 1);
      expect(of([d([('q', 'biceps', 6), ('c', 'triceps', 6)])]), isNull);
      expect(of([]), isNull);
    });

    test('only the last six weeks, never archived ones, warm-ups not counted', () {
      fit.sessions.add(logged(50, [(bench, 3), (pushdown, 3)]));
      expect(fit.usualWorkoutFor(day), isNull);
      final s = logged(3, [(bench, 3), (incline, 3), (pushdown, 3)]);
      s.exercises.first.sets.add(LoggedSet(8, 20, kind: SetKind.warmup));
      fit.sessions.add(s);
      expect(fit.usualWorkoutFor(day)!.sets, {bench: 3, incline: 3, pushdown: 3});
      fit.toggleArchived(incline);
      expect(fit.usualWorkoutFor(day)!.sets.keys, [bench, pushdown]);
    });
  });

  group('the day', () {
    test('opens with the usual workout and starts with its order and sets', () {
      history();
      fit.startMuscles(day);
      expect(fit.pickMode, 'usual');
      expect(fit.sessionPicks.toList(), [incline, bench, pushdown]);
      expect(fit.timedPlan, isFalse);
      fit.startSession();
      expect([for (final e in fit.session!.exercises) e.id], [incline, bench, pushdown]);
      expect([for (final e in fit.session!.exercises) e.sets.where((x) => x.counts).length], [4, 3, 3]);
      fit.discardSession();
    });

    test('someone without history gets suggestions as before', () {
      fit.startMuscles(day);
      expect(fit.usual, isNull);
      expect(fit.pickMode, 'suggested');
      expect(fit.sessionPicks, isNotEmpty);
      fit.closeTrain();
    });

    test('the choice is remembered and kept in a backup', () {
      history();
      fit.startMuscles(day);
      fit.choosePicks('suggested');
      expect(fit.timedPlan, isTrue);
      expect(fit.pickPlans, isNotEmpty);
      fit.closeTrain();
      final saved = jsonDecode(jsonEncode(fit.trainingJson()));
      expect(saved['suggestedFirst'], true);
      fit.loadTraining(null);
      expect(fit.preferSuggested, isFalse);
      fit.loadTraining(saved);
      fit.startMuscles(day);
      expect(fit.pickMode, 'suggested');
      fit.choosePicks('usual');
      expect(fit.sessionPicks.toList(), [incline, bench, pushdown]);
      fit.closeTrain();
      fit.startMuscles(day);
      expect(fit.pickMode, 'usual');
      fit.resetAllData();
      expect(fit.preferSuggested, isFalse);
    });

    test('start empty keeps the order of the taps and is not remembered', () {
      history();
      fit.startMuscles(day);
      fit.choosePicks('empty');
      expect(fit.sessionPicks, isEmpty);
      fit
        ..togglePick(pushdown)
        ..togglePick(bench);
      fit.startSession();
      expect([for (final e in fit.session!.exercises) e.id], [pushdown, bench]);
      fit.discardSession();
      fit.startMuscles(day);
      expect(fit.pickMode, 'usual');
      fit.closeTrain();
    });

    test('swapping keeps the place and the rest of the usual workout', () {
      history();
      fit.startMuscles(day);
      expect(fit.swapPick(bench), isTrue);
      final ids = fit.sessionPicks.toList();
      expect(ids, hasLength(3));
      expect(ids.first, incline);
      expect(ids, isNot(contains(bench)));
      fit.startSession();
      expect([for (final e in fit.session!.exercises) e.sets.where((x) => x.counts).length], [4, 3, 3]);
      fit.discardSession();
    });

    test('adding in the workout offers those done before for these muscles first', () {
      history();
      fit.sessions.add(logged(1, [('eZyBC3j', 3)]));
      fit.startMuscles(day);
      fit.startSession();
      final list = [for (final e in fit.sessionSuggestions()) e.id];
      expect(fit.doneForSession().map((e) => e.id), [bench2]);
      expect(list.first, bench2);
      fit.discardSession();
    });
  });

  group('two exercises for one part', () {
    void start(List<String> ids) {
      final r = Routine('r', 'T', [...ids]);
      fit.routines.add(r);
      fit.startRoutine(r);
      fit.endCountdown();
    }

    test('two upper chest presses: the lower chest had none', () {
      start([incline]);
      fit.addExerciseToSession('pec-deck');
      expect(fit.partOffer, isNull);
      fit.discardSession();
      fit.routines.clear();
      final other = [for (final e in fit.allExercises) if (mainPart(fit.sharesOf(e)) == MusclePart.chestUpper && e.id != incline && e.primary == 'chest') e.id].first;
      start([incline]);
      fit.addExerciseToSession(other);
      expect(line(fit.partOffer), 'Two exercises for the upper chest today. The lower chest had none yet.');
      expect(fit.partOffer!.swapAt, 1);
      expect(fit.partOffer!.picks, isNotEmpty);
    });

    test('flat presses: it comes on the second one, not before', () {
      start([bench, bench2]);
      expect(fit.partOffer, isNull);
      fit.session!.currentIndex = 1;
      expect(line(fit.partOffer), 'Two exercises for the middle chest today. The upper chest had none yet.');
      fit.refuseParts(fit.partOffer);
      expect(fit.partOffer, isNull);
    });

    test('quiet when the other part had its own exercise this week', () {
      fit.sessions.add(logged(3, [(incline, 3)]));
      start([bench, bench2]);
      fit.session!.currentIndex = 1;
      expect(fit.partOffer, isNull);
    });

    test('quiet for a normal pair and for a neighbouring muscle', () {
      for (final ids in [
        [bench, incline],
        ['eZyBC3j', 'eZyBC3j'],
      ]) {
        fit.routines.clear();
        start(ids);
        fit.session!.currentIndex = fit.session!.exercises.length - 1;
        expect(fit.partOffer, isNull);
        fit.discardSession();
      }
    });

    test('before the start, and Not now holds for four weeks', () {
      history();
      fit.sessions.clear();
      fit.startPicking();
      fit
        ..togglePick(bench)
        ..togglePick(bench2);
      final offer = fit.partOfferForPicks!;
      expect(offer.repeat!.count, 2);
      fit.refuseParts(offer);
      expect(fit.partOfferForPicks, isNull);
      final saved = jsonDecode(jsonEncode(fit.partsJson())) as Map<String, dynamic>;
      expect(saved['two'], {'chestMiddle': shiftDays(todayDate(), 28).toIso8601String().substring(0, 10)});
      saved.remove('hush');
      saved.remove('hushed');
      fit.loadParts(saved);
      expect(fit.partOfferForPicks, isNull);
      saved['two'] = {'chestMiddle': todayDate().toIso8601String().substring(0, 10), 'gone': 4};
      fit.loadParts(saved);
      expect(fit.partOfferForPicks, isNotNull);
      fit.closeTrain();
    });

    test('the routine editor says it, unless a sister routine covers the part', () {
      final r = Routine('a', 'A', [bench, bench2], group: 'g');
      fit.routines.add(r);
      expect(fit.partOfferForRoutine(r)!.repeat!.count, 2);
      fit.routines.add(Routine('b', 'B', [incline], group: 'g'));
      expect(fit.partOfferForRoutine(r), isNull);
    });

    test('what the app builds itself is not answered with this', () {
      final bad = <String>[];
      for (final muscles in [day, const ['back', 'biceps'], const ['chest'], const ['shoulders'], const ['quads', 'hamstrings', 'glutes', 'calves']]) {
        for (final minutes in TrainingState.planChoices) {
          clean();
          fit.planMinutes = minutes;
          fit.startMuscles(muscles);
          if (fit.partOfferForPicks case final o?) bad.add('${muscles.join('+')} $minutes ${partLine(o)}');
          fit.closeTrain();
        }
      }
      expect(bad, isEmpty);
    });
  });

  testWidgets('started empty, the chosen exercises stand on top', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 1400)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    history();
    fit
      ..startMuscles(day)
      ..choosePicks('empty');
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.usualEmpty), findsOneWidget);
    expect(find.text(t.usualPicked), findsNothing);
    fit
      ..togglePick(pushdown)
      ..togglePick(bench);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(t.usualEmpty), findsNothing);
    final top = tester.getTopLeft(find.text(t.usualPicked)).dy;
    final first = tester.getTopLeft(find.text(exerciseName(fit.exerciseById(pushdown)!)).first).dy;
    final second = tester.getTopLeft(find.text(exerciseName(fit.exerciseById(bench)!)).first).dy;
    expect(top < first && first < second, isTrue);
    expect(find.text(exerciseName(fit.exerciseById(bench)!)), findsOneWidget);
    fit.closeTrain();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  });

  for (final (size, scale) in const [(Size(393, 852), 1.0), (Size(320, 640), 1.6)]) {
    testWidgets('choose, start empty, swap and the two-hint, ${size.width.round()}', (tester) async {
      tester.view
        ..physicalSize = size * 2
        ..devicePixelRatio = 2
        ..viewPadding = const FakeViewPadding(bottom: 96)
        ..padding = const FakeViewPadding(bottom: 96);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      final key = GlobalKey();
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      Future<void> shot(String name) async {
        final out = Platform.environment['OUT'];
        if (out == null) return;
        await tester.runAsync(() async {
          final img = await (key.currentContext!.findRenderObject()! as RenderRepaintBoundary).toImage(pixelRatio: 1.4);
          final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
          File('$out/$name-${size.width.round()}.png').writeAsBytesSync(Uint8List.view(bytes!.buffer));
        });
      }

      Future<void> tap(Finder f) async {
        await Scrollable.ensureVisible(tester.element(f.first), alignment: 0.6);
        await settle();
        await tester.tap(f.first);
        await settle();
      }

      history();
      await tester.pumpWidget(RepaintBoundary(key: key, child: const GymManeApp()));
      fit.startMuscles(day);
      await settle();
      expect(find.text('From your last 3 chest and triceps days'), findsOneWidget);
      await shot('usual');
      await tap(find.text(t.usualSuggested));
      expect(fit.pickMode, 'suggested');
      await shot('suggested');
      await tap(find.text(t.usualMine));
      expect(fit.sessionPicks.toList(), [incline, bench, pushdown]);
      await tap(find.text(t.usualStartEmpty));
      expect(fit.sessionPicks, isEmpty);
      expect(find.text(t.usualEmpty), findsOneWidget);
      await tester.scrollUntilVisible(find.text('You did these before'), 120, scrollable: find.byType(Scrollable).first);
      await shot('empty');
      fit.closeTrain();
      await settle();

      clean();
      fit.startPicking();
      fit
        ..togglePick(bench)
        ..togglePick(bench2);
      await settle();
      final hint = find.text(partLine(fit.partOfferForPicks!));
      expect(tester.getRect(hint).bottom, lessThan(size.height - 48));
      await shot('preview');
      await tap(hint);
      await shot('sheet');
      expect(find.text(t.partSwap), findsWidgets);
      expect(find.text(t.partAddInstead), findsOneWidget);
      await tap(find.text(t.partNotNow).last);
      expect(fit.partOfferForPicks, isNull);
      fit.closeTrain();
      await settle();

      clean();
      start() {
        fit.routines.add(Routine('r', 'T', [bench]));
        fit.startRoutine(fit.routines.last);
        fit.endCountdown();
      }

      start();
      fit.addExerciseToSession(bench2);
      await settle();
      final live = find.text(partLine(fit.partOffer!));
      expect(tester.getRect(live).top, lessThan(size.height - 160));
      await shot('session');
      fit.discardSession();
      await settle();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
  }
}
