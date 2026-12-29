import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/place.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/part_hints.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const _press = '3d7wHyd';
const _lateral = 'DsgkuIt';
const _reverseFly = 'myfUsKf';
const _bench = 'EIeI8Vf';
const _bench2 = 'SpYC0Kp';
const _incline = 'ns0SIbU';
const _pecDeck = 'pec-deck';
const _row = 'eZyBC3j';
const _pulldown = 'wide-grip-lat-pulldown';

PartShares _of(String id) => fit.sharesOf(fit.exerciseById(id)!);

List<PartWork> _work(List<(String, int)> list) => [for (final (id, n) in list) ?fit.partWork(id, n)];

LoggedSession _logged(int daysAgo, List<(String, int)> work) =>
    LoggedSession(atClock(shiftDays(todayDate(), -daysAgo), 10, 0), 3000, [
      for (final (id, n) in work)
        LoggedExercise(id, fit.exerciseById(id)!.name, fit.exerciseById(id)!.primary, [for (var i = 0; i < n; i++) LoggedSet(10, 10)]),
    ]);

void _start(List<String> ids) {
  final r = Routine('r${ids.join()}', 'T', [...ids]);
  fit.routines
    ..clear()
    ..add(r);
  fit.startRoutine(r);
  fit.endCountdown();
}

void _tick([int from = 0, int? to]) {
  fit.session!.currentIndex = fit.session!.exercises.length - 1;
  for (final e in fit.session!.exercises.sublist(from, to)) {
    for (final s in e.sets) {
      s.done = true;
      if (s.reps == 0) s.reps = 10;
    }
  }
}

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

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit
      ..onboarded = true
      ..trained = 'regular'
      ..gamification = false;
    setAppLanguage('en');
  });
  tearDown(fit.persistNow);

  group('which exercise works which part', () {
    test('presses help the front shoulder, rows the back of it, flat and incline differ', () {
      expect(mainPart(_of(_press)), MusclePart.shoulderFront);
      expect(mainPart(_of(_lateral)), MusclePart.shoulderSide);
      expect(mainPart(_of(_reverseFly)), MusclePart.shoulderBack);
      expect(_of(_bench)[MusclePart.shoulderFront], kHelpShare);
      expect(_of(_row)[MusclePart.shoulderBack], kHelpShare);
      expect(mainPart(_of(_row)), MusclePart.backMiddle);
      expect(mainPart(_of(_pulldown)), MusclePart.backSides);
      expect(mainPart(_of(_bench)), MusclePart.chestMiddle);
      expect(mainPart(_of(_incline)), MusclePart.chestUpper);
      expect(mainPart(_of('decline-push-up')), MusclePart.chestUpper);
      expect(mainPart(_of('2IxROQ1')), MusclePart.tricepsLong);
      expect(mainPart(_of('3ZflifB')), MusclePart.tricepsOuter);
      expect(mainPart(_of('slDvUAU')), MusclePart.bicepsSide);
      expect(mainPart(_of('ktsFQAZ')), MusclePart.calfDeep);
      expect(mainPart(_of('hip-adduction-machine')), MusclePart.thighInner);
      expect(mainPart(_of('hip-abduction-machine')), MusclePart.hipSide);
    });

    test('names that look alike are not mixed up', () {
      for (final id in ['3eGE2JC', 'u2X71Np', 'e4aFmFY']) {
        expect(mainPart(_of(id)), MusclePart.shoulderFront, reason: id);
      }
      expect(mainPart(_of('high-pull-up')), MusclePart.backSides);
      expect(mainPart(_of('side-plank-hip-dip')), MusclePart.absSide);
      expect(mainPart(_of('dragon-flag')), MusclePart.absFront);
    });

    test('nearly every strength exercise has a main part in its own muscle group', () {
      final odd = <String>[];
      for (final e in kExercises) {
        final shares = fit.sharesOf(e);
        if (!fit.countsForMuscles(e.id)) {
          expect(shares, isEmpty, reason: e.name);
          continue;
        }
        for (final v in shares.values) {
          expect([kMainShare, kHelpShare], contains(v), reason: e.name);
        }
        if (!mainParts(shares).any((p) => p.group.muscles.contains(e.primary))) odd.add(e.name);
      }
      expect(odd, unorderedEquals([
        'Scapular Push-up',
        'Seal Jack',
        'Barbell One Arm Snatch',
        'Bird Dog',
        'Barbell Push Press',
        'Quick Feet',
        'Side Plank Hip Adduction',
        'Basic Toe Touch',
        'Barbell High Pull',
        'Cable Internal Rotation',
        'Cable External Rotation',
        'Kettlebell Halo',
      ]));
    });

    test('own muscle details win over the rules', () {
      fit.setDetailedTargets(_bench, (targets: ['muscle:deltoid-posterior'], labels: const {}, inherit: false));
      expect(_of(_bench), {MusclePart.shoulderBack: kMainShare});
      fit.setDetailedTargets(_bench, (targets: const [], labels: const {}, inherit: true));
      expect(mainPart(_of(_bench)), MusclePart.chestMiddle);
    });
  });

  group('what is missing', () {
    test('front and side done, the back of the shoulder is missing', () {
      final gap = partGap(_work([(_press, 3), (_lateral, 3)]))!;
      expect(gap.group, PartGroup.shoulders);
      expect(gap.done, [MusclePart.shoulderFront, MusclePart.shoulderSide]);
      expect(gap.missing, MusclePart.shoulderBack);
      expect(gap.repeated, isEmpty);
    });

    test('a part trained on another day of the week is not missing', () {
      final work = _work([(_press, 3), (_lateral, 3)]);
      expect(partGap(work, week: {MusclePart.shoulderBack: 3}), isNull);
      expect(partGap(work, week: {MusclePart.shoulderBack: 1}), isNotNull);
      expect(partGap([...work, ..._work([(_row, 4)])]), isNull);
    });

    test('one exercise for a muscle is not enough to judge', () {
      expect(partGap(_work([(_press, 3), ('7zdxRTl', 3)])), isNull);
    });

    test('three times the same part is seen as a repeat', () {
      final gap = partGap(_work([(_bench, 3), (_bench2, 3), (_pecDeck, 0)]));
      expect(gap?.repeated, isEmpty);
      final three = partGap(_work([(_bench, 1), (_bench2, 1), (_pecDeck, 1)]))!;
      expect(three.missing, MusclePart.chestUpper);
      expect(three.repeated, [_bench, _bench2, _pecDeck]);
    });

    test('the last 7 days count, older work does not', () {
      fit.sessions.add(_logged(8, [(_reverseFly, 4)]));
      expect(fit.partSetsOver(7)[MusclePart.shoulderBack], isNull);
      fit.sessions.add(_logged(6, [(_reverseFly, 4)]));
      expect(fit.partSetsOver(7)[MusclePart.shoulderBack], 4);
      expect({for (final r in fit.partsOfMuscle('shoulders')) r.part: r.sets}[MusclePart.shoulderBack], 4);
      expect(fit.partsOfMuscle('hamstrings'), isEmpty);
    });
  });

  group('the app picks all parts', () {
    const gear = {
      'gym': {'Barbell', 'Dumbbell', 'Cable', 'Machine'},
      'dumbbells': {'Dumbbell'},
      'nothing': <String>{},
    };
    const days = [
      ['shoulders'],
      ['back'],
      ['chest'],
      ['biceps', 'triceps'],
      ['quads', 'hamstrings', 'glutes', 'calves'],
    ];

    List<PartWork> pick(List<String> muscles, int minutes) {
      fit
        ..preferSuggested = true
        ..planMinutes = minutes;
      fit.selectedMuscles
        ..clear()
        ..addAll(muscles);
      fit.trainContinue();
      return _work([for (final id in fit.sessionPicks) (id, fit.pickPlans[id]?.sets ?? 3)]);
    }

    List<MusclePart> open(List<String> muscles, Map<MusclePart, double> sets) =>
        [for (final p in MusclePart.values) if (p.needed && muscles.contains(p.muscle) && (sets[p] ?? 0) < kPartDone) p];

    for (final MapEntry(key: name, value: kit) in gear.entries) {
      for (final muscles in days) {
        test('$name, ${muscles.join(' ')}: in one workout of 40 minutes', () {
          fit.places.add(GymPlace(id: 'x', name: 'x', equipment: kit));
          fit.activePlaceId = 'x';
          final work = pick(muscles, 40);
          expect(open(muscles, partSets(work)), isEmpty, reason: work.map((w) => fit.exerciseById(w.id)!.name).join(', '));
        });

        test('$name, ${muscles.join(' ')}: over the week when there are only 20 minutes', () {
          fit.places.add(GymPlace(id: 'x', name: 'x', equipment: kit));
          fit.activePlaceId = 'x';
          for (final ago in [6, 3]) {
            final work = pick(muscles, 20);
            fit.sessions.add(_logged(ago, [for (final w in work) (w.id, w.sets)]));
          }
          expect(open(muscles, fit.partSetsOver(7)), isEmpty,
              reason: [for (final s in fit.sessions) s.exercises.map((e) => e.name).join(', ')].join(' / '));
        });
      }
    }
  });

  group('one tip at a time, and only when it helps', () {
    test('it speaks on the last exercise, adds after a tap and is quiet then', () {
      _start([_press, _lateral]);
      expect(fit.partOffer, isNull);
      _tick(0, 1);
      expect(fit.partOffer, isNotNull);
      final offer = fit.partOffer!;
      expect(offer.gap.missing, MusclePart.shoulderBack);
      expect(offer.picks, isNotEmpty);
      expect(offer.picks.length, lessThanOrEqualTo(2));
      expect(partLine(offer), 'Front and side of the shoulder are done. Add one for the back of the shoulder?');
      final before = fit.session!.exercises.length;
      fit.takePart(offer, offer.picks.first);
      expect(fit.session!.exercises.length, before + 1);
      expect(fit.session!.exercises[fit.session!.currentIndex].id, _lateral);
      expect(fit.partOffer, isNull);
      expect(fit.partOfferWhenAdding, isNull);
    });

    test('Not now is respected for this workout, three times makes it quiet for two weeks', () {
      for (var i = 0; i < 3; i++) {
        _start([_press, _lateral]);
        _tick(0, 1);
        expect(fit.partOffer, isNotNull, reason: '$i');
        fit.refuseParts();
        expect(fit.partOffer, isNull);
        _tick();
        fit.finishSession();
        expect(fit.partNextTime, isNull);
        fit.sessions.clear();
        fit.saveAndExit();
      }
      expect(fit.partsQuiet, isTrue);
      _start([_press, _lateral]);
      _tick(0, 1);
      expect(fit.partOffer, isNull);
      fit.setPartHints(false);
      fit.setPartHints(true);
      expect(fit.partOffer, isNotNull);
      fit.setPartHints(false);
      expect(fit.partOffer, isNull);
    });

    test('a very first workout and an already covered week get no tip', () {
      fit.trained = 'never';
      _start([_press, _lateral]);
      _tick(0, 1);
      expect(fit.partOffer, isNull);
      fit.trained = 'regular';
      expect(fit.partOffer, isNotNull);
      fit.sessions.add(_logged(2, [(_reverseFly, 3)]));
      expect(fit.partOffer, isNull);
    });

    test('the exercise fits the place', () {
      fit.places.add(const GymPlace(id: 'x', name: 'x', equipment: {'Band'}));
      fit.activePlaceId = 'x';
      for (final part in [MusclePart.shoulderBack, MusclePart.chestMiddle, MusclePart.backSides, MusclePart.glutes]) {
        for (final e in fit.partChoices(part)) {
          expect(['Band', 'Bodyweight'], contains(e.equipment));
        }
      }
    });

    test('three for the same part: one is swapped, what was done stays', () {
      _start([_bench, _bench2, _pecDeck]);
      _tick(0, 1);
      final offer = fit.partOffer!;
      expect(offer.swapAt, 2);
      expect(partLine(offer), 'Three exercises for the middle chest today. The upper chest had none yet.');
      fit.takePart(offer, offer.picks.first);
      expect(fit.session!.exercises, hasLength(3));
      expect(fit.session!.exercises.first.sets.every((s) => s.done), isTrue);
      expect(mainParts(_of(fit.session!.exercises[2].id)), contains(MusclePart.chestUpper));
    });

    test('Next time: saved, kept in backups, in the next workout, removable, gone when done', () {
      _start([_press, _lateral]);
      _tick();
      fit.finishSession();
      final offer = fit.partNextTime!;
      fit.savePartForNext(offer, offer.picks.first);
      final id = offer.picks.first.id;
      expect(fit.savedNextPart?.id, id);
      expect(fit.partNextTime, isNull);
      fit.saveAndExit();

      final saved = fit.toJson();
      final merged = mergeStates(saved, {...saved}..remove('parts'), incomingNewer: false);
      fit.resetAllData();
      expect(fit.nextParts, isEmpty);
      fit.applyBackup(merged);
      expect(fit.nextParts.single.id, id);
      expect(fit.nextParts.single.part, MusclePart.shoulderBack);

      fit.selectedMuscles
        ..clear()
        ..add('shoulders');
      fit.trainContinue();
      expect(fit.sessionPicks, contains(id));
      fit.closeTrain();

      final r = fit.routines.last;
      fit.startRoutine(r);
      fit.endCountdown();
      expect(fit.session!.exercises.last.id, id);
      expect(fit.session!.currentIndex, 0);
      expect(r.exerciseIds, hasLength(2));
      expect(fit.broughtPart?.id, id);
      fit.removeBrought();
      expect(fit.session!.exercises, hasLength(2));
      expect(fit.nextParts, isEmpty);
    });

    test('old and broken data load', () {
      for (final raw in [null, 3, 'x', <String, dynamic>{'next': 4, 'no': 'a', 'quiet': 5}, {'next': [1, {'id': 'a', 'p': 'gone', 'at': 'x'}]}]) {
        fit.loadParts(raw);
        expect(fit.partHints, isTrue);
        expect(fit.nextParts, isEmpty);
      }
    });
  });

  testWidgets('the weight hint speaks first, the part tip waits', (tester) async {
    fit.sessions.add(_logged(4, [(_lateral, 3)]));
    _start([_press, _lateral]);
    _tick(0, 1);
    expect(fit.partOffer, isNotNull);
    expect(WeightHintCard.shows(1), isTrue);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: PartHint())));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(partLine(fit.partOffer!)), findsNothing);
    for (final s in fit.session!.exercises.last.sets.take(1)) {
      s.done = true;
    }
    fit.toggleSetHints();
    await tester.pump(const Duration(seconds: 1));
    expect(WeightHintCard.shows(1), isFalse);
    expect(find.text(partLine(fit.partOffer!)), findsOneWidget);
    fit.discardSession();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('the tip, the result card and the parts list fit small screens', (tester) async {
    for (final size in const [Size(320, 640), Size(360, 780)]) {
      fit.resetAllData();
      fit
        ..onboarded = true
        ..trained = 'regular'
        ..gamification = false;
      tester.view
        ..physicalSize = size * 2
        ..devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      _start([_press, _lateral]);
      _tick(0, 1);
      await tester.pumpWidget(GymManeApp(key: UniqueKey()));
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      await settle();
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text(partLine(fit.partOffer!)));
      if (find.text(t.partNotNow).evaluate().isEmpty) {
        await tester.tap(find.text(partLine(fit.partOffer!)));
      } else {
        await tester.tap(find.text(t.partSee));
      }
      await settle();
      expect(find.text(t.partNotNow), findsWidgets);
      expect(find.text(t.partHow), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.ensureVisible(find.text(t.partNotNow).last);
      await tester.tap(find.text(t.partNotNow).last);
      await settle();
      expect(find.text(t.partNotNow), findsNothing);
      fit.saveAndExit();
      await settle();

      _start([_press, _lateral]);
      _tick();
      fit.finishSession();
      await settle();
      await tester.ensureVisible(find.text(t.partNextAdd));
      await tester.tap(find.text(t.partNextAdd));
      await settle();
      expect(find.text(t.partUndo), findsOneWidget);
      expect(tester.takeException(), isNull);
      fit.saveAndExit();
      await settle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark, home: const Scaffold(body: SingleChildScrollView(child: PartWeekRows('shoulders')))));
      expect(find.text('Back of the shoulder'), findsOneWidget);
      expect(tester.takeException(), isNull);
    }
    tester.view.reset();
    tester.platformDispatcher.clearAllTestValues();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}
