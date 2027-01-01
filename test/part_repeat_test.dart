import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/live_session.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/place.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/part_hints.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _bench = 'EIeI8Vf';
const _bench2 = 'SpYC0Kp';
const _pecDeck = 'pec-deck';
const _incline = 'ns0SIbU';
const _flat = [_bench, _bench2, _pecDeck];
const _front = ['3d7wHyd', '3eGE2JC', 'u2X71Np'];
const _lateral = 'DsgkuIt';
const _reverseFly = 'myfUsKf';

LoggedSession _logged(int daysAgo, List<(String, int)> work, {int hoursAgo = 1}) => LoggedSession(
    atClock(shiftDays(todayDate(), -daysAgo), 12 - hoursAgo, 0), 0, [
      for (final (id, n) in work)
        LoggedExercise(id, fit.exerciseById(id)!.name, fit.exerciseById(id)!.primary, [for (var i = 0; i < n; i++) LoggedSet(10, 10)]),
    ]);

void _start(List<String> ids, {String group = ''}) {
  final r = Routine('r${ids.join()}', 'T', [...ids], group: group);
  fit.routines.add(r);
  fit.startRoutine(r);
  fit.endCountdown();
}

void _tick(int at, [int? sets]) {
  fit.session!.currentIndex = at;
  for (final s in fit.session!.exercises[at].sets.take(sets ?? 99)) {
    s
      ..done = true
      ..reps = 10;
  }
}

void _oneByOne(List<String> ids) {
  _start([ids.first]);
  _tick(0);
  for (var i = 1; i < ids.length; i++) {
    fit.addExerciseToSession(ids[i]);
    if (i < ids.length - 1) _tick(i);
  }
}

String? get _line => switch (fit.partOffer) { final o? => partLine(o), null => null };

String _on(int daysAgo) => t.weekdayInline(shiftDays(todayDate(), -daysAgo).weekday);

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
    fit.warmUpOn = false;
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

  group('the third exercise for one part', () {
    test('free workout, one exercise after the other', () {
      _oneByOne(_flat);
      expect(_line, 'Three exercises for the middle chest today. The upper chest had none yet.');
      expect(fit.partOffer!.swapAt, 2);
      expect(fit.partOffer!.picks, isNotEmpty);
      for (final e in fit.partOffer!.picks) {
        expect(mainParts(fit.sharesOf(e)), contains(MusclePart.chestUpper));
      }
      _tick(2, 1);
      expect(fit.partOffer!.swapAt, isNull);
    });

    test('three for the front of the shoulder', () {
      _oneByOne(_front);
      expect(_line, 'Three exercises for the front of the shoulder today. The back of the shoulder had none yet.');
    });

    test('it says the day when the missing part was trained earlier this week', () {
      fit.sessions.add(_logged(3, [(_incline, 3)]));
      _oneByOne(_flat);
      expect(_line, 'Three exercises for the middle chest today. The upper chest was last on ${_on(3)}.');
    });

    test('several short workouts on one day count together', () {
      fit.sessions
        ..add(_logged(0, [(_bench, 3)], hoursAgo: 2))
        ..add(_logged(0, [(_bench2, 3)]));
      _start([_pecDeck]);
      expect(_line, 'Three exercises for the middle chest today. The upper chest had none yet.');
      fit.discardSession();
      _start([_lateral]);
      expect(fit.partOffer, isNull);
    });

    test('yesterday is another day', () {
      fit.sessions.add(_logged(1, [(_bench, 3), (_bench2, 3)]));
      _start([_pecDeck]);
      expect(fit.partOffer, isNull);
    });

    test('someone who never trained before hears it too', () {
      fit.trained = 'never';
      _oneByOne(_flat);
      expect(_line, isNotNull);
      expect(fit.partOffer!.picks.first.difficulty, 'Beginner');
    });

    test('nothing is said when all parts got work', () {
      _oneByOne([_bench, _bench2, _incline, _pecDeck]);
      expect(fit.partOffer, isNull);
      fit.discardSession();
      fit.sessions.add(_logged(0, [(_incline, 3)]));
      _oneByOne(_flat);
      expect(fit.partOffer, isNull);
    });

    test('a part that only helped is offered, unless it had its own exercise this week', () {
      final lats = [for (final e in kExercises) if (mainPart(fit.sharesOf(e)) == MusclePart.backSides && e.primary == 'back') e.id].take(3).toList();
      _oneByOne(lats);
      expect(fit.partOffer!.gap.missing, MusclePart.backMiddle);
      expect(_line, endsWith('The middle of the back only helped.'));
      fit.discardSession();
      fit.sessions.add(_logged(2, [('eZyBC3j', 3)]));
      _oneByOne(lats);
      expect(fit.partOffer?.gap.missing, isNot(MusclePart.backMiddle));
    });

    test('a split day with its own day for the other muscle stays quiet', () {
      final today = todayDate().weekday;
      final quads = [for (final e in kExercises) if (mainPart(fit.sharesOf(e)) == MusclePart.thighFront && e.primary == 'quads') e.id].take(3).toList();
      _oneByOne(quads);
      expect(fit.partOffer, isNotNull);
      fit.discardSession();
      fit.setSplitDay(today, const SplitDay(muscles: ['quads']));
      fit.setSplitDay(today % 7 + 1, const SplitDay(muscles: ['hamstrings', 'glutes', 'calves']));
      _oneByOne(quads);
      expect(fit.partOffer, isNull);
    });

    test('it waits for the weight hint and comes right after it', () {
      fit.sessions.add(_logged(9, [for (final id in _flat) (id, 3)]));
      _oneByOne(_flat);
      expect(WeightHintCard.shows(2), isTrue);
      fit.hideHint(2);
      expect(WeightHintCard.shows(2), isFalse);
      expect(_line, isNotNull);
    });

    test('every muscle group with parts gets an answer, or all its parts were done', () {
      final silent = <String>[];
      for (final part in MusclePart.values) {
        clean();
        final ids = [
          for (final e in kExercises)
            if (e.primary == part.muscle && mainPart(fit.sharesOf(e)) == part && fit.countsForMuscles(e.id)) e.id,
        ].take(3).toList();
        if (ids.length < 3) continue;
        _oneByOne(ids);
        if (fit.partOffer == null) silent.add(part.name);
        fit.discardSession();
      }
      expect(silent, isEmpty);
    });

    test('three curls name the side of the upper arm, a hammer curl among them keeps it quiet', () {
      String of(String name) => kExercises.firstWhere((e) => e.name == name).id;
      final curls = [for (final n in ['Barbell Curl', 'Dumbbell Biceps Curl', 'Barbell Preacher Curl']) of(n)];
      _oneByOne(curls);
      expect(fit.partOffer!.gap.missing, MusclePart.bicepsSide);
      expect(_line, 'Three exercises for the front of the upper arm today. The side of the upper arm only helped.');
      expect(mainPart(fit.sharesOf(fit.partOffer!.picks.first)), MusclePart.bicepsSide);
      fit.discardSession();
      _oneByOne([...curls, of('Dumbbell Hammer Curl')]);
      expect(fit.partOffer, isNull);
      fit.discardSession();
      fit.sessions.add(_logged(2, [(of('Dumbbell Hammer Curl'), 3)]));
      _oneByOne(curls);
      expect(fit.partOffer, isNull, reason: 'it had its own exercise this week');
    });

    testWidgets('it stands beside the weight hint while the exercise can still be swapped', (tester) async {
      tester.view
        ..physicalSize = const Size(393, 852)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      fit.sessions.add(_logged(9, [for (final id in _flat) (id, 3)]));
      await tester.pumpWidget(const GymManeApp());
      _oneByOne(_flat);
      fit.endCountdown();
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      final at = fit.session!.currentIndex;
      expect(WeightHintCard.shows(at), isTrue);
      expect(PartHint.early, isTrue);
      expect(find.text(_line!), findsOneWidget);
      expect(tester.getRect(find.text(_line!)).bottom, lessThan(700), reason: 'seen without scrolling');
      expect(tester.takeException(), isNull);
      fit.discardSession();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
    });
  });

  group('answers', () {
    test('Swap keeps the number of exercises, Add keeps all, both are quiet after', () {
      _oneByOne(_flat);
      final offer = fit.partOffer!;
      fit.takePart(offer, offer.picks.first);
      expect(fit.session!.exercises, hasLength(3));
      expect(fit.partOffer, isNull);
      fit.discardSession();
      clean();
      _oneByOne(_flat);
      final again = fit.partOffer!;
      fit.takePart(again, again.picks.first, add: true);
      expect(fit.session!.exercises, hasLength(4));
      expect(fit.session!.exercises[2].id, _pecDeck);
      expect(fit.partOffer, isNull);
    });

    test('Not now holds for the workout, after a restart, and for that part all day', () {
      _oneByOne(_flat);
      fit.refuseParts(fit.partOffer);
      expect(fit.partOffer, isNull);
      expect(fit.partOfferWhenAdding, isNull);
      expect(WorkoutSession.fromJson(jsonDecode(jsonEncode(fit.session!.toJson())) as Map<String, dynamic>).partsNo, isTrue);
      final saved = jsonDecode(jsonEncode(fit.partsJson()));
      fit.discardSession();
      fit.loadParts(null);
      fit.loadParts(saved);
      _oneByOne(_flat);
      expect(fit.partOffer, isNull);
      fit.discardSession();
      _oneByOne(_front);
      expect(fit.partOffer, isNotNull);
    });

    test('after three refusals it is quiet, and speaks again after two more days like that', () {
      String day(DateTime d) => d.toIso8601String().substring(0, 10);
      fit.loadParts({'quiet': day(shiftDays(todayDate(), 6))});
      fit.sessions.add(_logged(12, [for (final id in _flat) (id, 3)]));
      fit.sessions.add(_logged(6, [for (final id in _flat) (id, 3)]));
      _oneByOne(_flat);
      expect(fit.partOffer, isNull, reason: 'one day since the refusal');
      fit.discardSession();
      fit.sessions.add(_logged(3, [for (final id in _flat) (id, 3)]));
      _oneByOne(_flat);
      expect(fit.partOffer, isNotNull, reason: 'two days since the refusal');
      fit.refuseParts(fit.partOffer);
      expect(fit.partsJson()!['quiet'], day(shiftDays(todayDate(), 14)));
      fit.setPartHints(false);
      expect(fit.partOffer, isNull);
    });

    test('after the workout it comes as Next time', () {
      fit.sessions.add(_logged(3, [(_incline, 3)]));
      _start(_flat);
      for (final i in [0, 1, 2]) {
        _tick(i);
      }
      fit.finishSession();
      expect(fit.partNextTime?.gap.missing, MusclePart.chestUpper);
      expect(fit.partNextTime?.repeat?.count, 3);
    });

    test('old, broken and unknown saved values load', () {
      for (final raw in [
        {'hush': 4, 'hushed': 5, 'plans': 6},
        {'hush': 'x', 'hushed': ['gone', 3], 'plans': [1, 'a|chestMiddle']},
      ]) {
        fit.loadParts(raw);
        expect(fit.partHints, isTrue);
      }
      fit.resetAllData();
      fit.warmUpOn = false;
      expect(fit.partsJson(), isNull);
    });
  });

  group('before the start', () {
    test('picked exercises: swap, add, not now', () {
      fit.startMuscles(const ['chest']);
      expect(fit.partOfferForPicks, isNull);
      fit.clearPicks();
      _flat.forEach(fit.togglePick);
      final offer = fit.partOfferForPicks!;
      expect(partLine(offer), 'Three exercises for the middle chest today. The upper chest had none yet.');
      fit.takePartInPicks(offer, offer.picks.first);
      expect(fit.sessionPicks, hasLength(3));
      expect(fit.sessionPicks, isNot(contains(_pecDeck)));
      expect(fit.partOfferForPicks, isNull);
      fit.closeTrain();

      clean();
      fit.startPicking();
      _flat.forEach(fit.togglePick);
      final more = fit.partOfferForPicks!;
      fit.takePartInPicks(more, more.picks.first, add: true);
      expect(fit.sessionPicks, hasLength(4));
      fit.startSession();
      expect(fit.session!.exercises, hasLength(4));
      expect(fit.partOffer, isNull);
      fit.discardSession();

      clean();
      fit.startPicking();
      _flat.forEach(fit.togglePick);
      fit.refuseParts(fit.partOfferForPicks);
      expect(fit.partOfferForPicks, isNull);
      fit.closeTrain();
    });

    test('a routine is only changed by a tap', () {
      final r = Routine('mine', 'Mine', [..._flat]);
      fit.routines.add(r);
      final offer = fit.partOfferForRoutine(r)!;
      expect(partLine(offer, plan: true), 'Three exercises for the middle chest. The upper chest has none.');
      expect(r.exerciseIds, _flat);
      fit.refusePartInRoutine(r, offer);
      expect(fit.partOfferForRoutine(r), isNull);
      expect(r.exerciseIds, _flat);
      final again = Routine('b', 'B', [..._flat]);
      fit.routines.add(again);
      fit.takePartInRoutine(again, offer, offer.picks.first);
      expect(again.exerciseIds, hasLength(3));
      expect(again.exerciseIds, contains(offer.picks.first.id));
    });
  });

  group('what the app builds itself', () {
    List<String> faults(List<PartWork> work, bool Function(MusclePart) otherDay) =>
        [for (final r in partRepeats(work, otherDay: otherDay)) '${r.count} x ${r.part.name}, ${r.missing.name} ${r.need.name}'];

    test('ready-made plans', () {
      final bad = <String, List<String>>{};
      for (final tpl in kProgramTemplates) {
        List<PartWork> work(ProgramDay d) =>
            [for (final e in d.entries) if (fit.matchExerciseByName(e.name) case final x?) ?fit.partWork(x.id, e.sets)];
        for (final d in tpl.days) {
          final other = partSets([for (final x in tpl.days) if (x != d) ...work(x)]);
          final found = partRepeats(work(d), elsewhere: (p) => (other[p] ?? 0) >= kPartDone);
          if (found.isNotEmpty) bad['${tpl.id} ${d.name}'] = [for (final r in found) '${r.part.name} ${r.missing.name}'];
        }
      }
      expect(bad, isEmpty);
    });

    const kits = {
      'everything': null,
      'gym': {'Barbell', 'Dumbbell', 'Cable', 'Machine'},
      'dumbbells': {'Dumbbell'},
      'band': {'Band'},
      'nothing': <String>{},
    };
    for (final MapEntry(key: name, value: kit) in kits.entries) {
      test('suggested workouts and split days, $name', () {
        if (kit != null) {
          fit.places.add(GymPlace(id: 'x', name: 'x', equipment: kit));
          fit.activePlaceId = 'x';
        }
        final days = {
          ...kMuscleSets,
          for (final m in kMuscles) m.id: [m.id],
          for (final p in kSplitPresets.entries)
            for (final d in p.value.entries)
              if (d.value.muscles.isNotEmpty) '${p.key} ${d.key}': d.value.muscles,
        };
        final bad = <String, List<String>>{};
        for (final MapEntry(key: day, value: muscles) in days.entries) {
          for (final minutes in TrainingState.planChoices) {
            for (final level in const ['never', 'regular']) {
              for (var shuffles = 0; shuffles < 3; shuffles++) {
                fit
                  ..trained = level
                  ..planMinutes = minutes;
                fit.selectedMuscles
                  ..clear()
                  ..addAll(muscles);
                fit.trainContinue();
                for (var i = 0; i < shuffles; i++) {
                  fit.shufflePicks();
                }
                expect(fit.sessionPicks, isNotEmpty);
                final found = faults([for (final id in fit.sessionPicks) ?fit.partWork(id, fit.pickPlans[id]?.sets ?? 3)],
                    (p) => !muscles.contains(p.muscle));
                if (found.isNotEmpty) bad['$day $minutes $level $shuffles'] = found;
              }
            }
          }
        }
        expect(bad, isEmpty);
      });
    }
  });

  for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(320, 640), 1.6), (Size(360, 780), 1.0), (Size(360, 780), 1.3)]) {
    testWidgets('it is on the screen without scrolling, ${size.width.round()} x $scale', (tester) async {
      tester.view
        ..physicalSize = size * 2
        ..devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      for (final list in [false, true]) {
        clean();
        fit.sessions.add(_logged(3, [(_incline, 3)]));
        _oneByOne(_flat);
        fit.sessionLayout = list ? 'list' : 'cards';
        await tester.pumpWidget(GymManeApp(key: UniqueKey()));
        await settle();
        expect(tester.takeException(), isNull);
        final line = find.text(partLine(fit.partOffer!));
        expect(line, findsOneWidget);
        if (list) {
          await tester.ensureVisible(line);
        } else {
          expect(tester.getRect(line).top, lessThan(size.height - 160));
        }
        if (find.text(t.partSee).evaluate().isEmpty) {
          await tester.tap(line);
        } else {
          await tester.ensureVisible(find.text(t.partSee));
          await tester.tap(find.text(t.partSee));
        }
        await settle();
        expect(find.text(t.partAddInstead), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text(t.partNotNow).last);
        await tester.tap(find.text(t.partNotNow).last);
        await settle();
        expect(fit.partOffer, isNull);
        fit.discardSession();
        await settle();
      }

      clean();
      fit.startPicking();
      _flat.forEach(fit.togglePick);
      await tester.pumpWidget(GymManeApp(key: UniqueKey()));
      await settle();
      expect(find.text(partLine(fit.partOfferForPicks!)), findsOneWidget);
      expect(tester.takeException(), isNull);
      fit.closeTrain();

      fit.routines.add(Routine('mine', 'Mine', [..._flat]));
      fit.openRoutine('mine');
      await settle();
      final planned = find.text(partLine(fit.partOfferForRoutine(fit.routines.last)!, plan: true));
      await tester.scrollUntilVisible(planned, 200, scrollable: find.byType(Scrollable).first);
      await tester.tap(planned);
      await settle();
      expect(find.text(t.partSwap), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
  }

  test('front, back and side done: nothing is said', () {
    _oneByOne([..._front, _reverseFly, _lateral]);
    expect(fit.partOffer, isNull);
  });
}
