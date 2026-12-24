import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/models/soreness.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/soreness_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/recovery_hatch.dart';
import 'package:gymmane/widgets/soreness_card.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const _bench = 'EIeI8Vf';
const _names = {'chest': _bench, 'quads': 'qXTaZnJ', 'biceps': 'slDvUAU'};

LoggedSession _done(DateTime end, Map<String, int> work) => LoggedSession(end, 1800, [
      for (final MapEntry(key: m, value: n) in work.entries)
        LoggedExercise(_names[m] ?? 'x-$m', m, m, [for (var i = 0; i < n; i++) LoggedSet(8, 60)]),
    ]);

DateTime _at(int daysAgo, int hour) => atClock(shiftDays(todayDate(), -daysAgo), hour, 0);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SorenessReminder.instance.enabled = false;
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
      ..gamification = false
      ..soreClock = () => _at(0, 12);
    setAppLanguage('en');
  });
  tearDown(() {
    fit
      ..soreClock = DateTime.now
      ..persistNow();
  });

  group('formula', () {
    final start = DateTime(2026, 5, 4, 18);
    final loads = [(at: start, dose: 6.0)];
    double left(double hours, {double speed = 1, SoreAnswer? said, List<MuscleLoad>? more}) => fatigueLeft(
        start.add(Duration(minutes: (hours * 60).round())),
        loads: more ?? loads,
        usualHours: 60,
        speed: speed,
        said: said);

    test('without an answer it is the old estimate', () {
      expect(left(24), closeTo(6 * math.exp(-24 / doseHours(60, 6)), 1e-9));
      expect(left(-1), 0);
    });

    test('an answer sets the value now and the curve goes on from there', () {
      final said = SoreAnswer(muscle: 'chest', at: start.add(const Duration(hours: 24)), value: Soreness.very);
      expect(recoveredFrom(left(24, said: said)), closeTo(0.15, 1e-9));
      expect(recoveredFrom(left(48, said: said)), greaterThan(0.3));
      expect(recoveredFrom(left(120, said: said)), greaterThan(0.8));
      expect(left(23, said: said), left(23));
    });

    test('a workout after the answer counts on top, one before does not', () {
      final said = SoreAnswer(muscle: 'chest', at: start.add(const Duration(hours: 24)), value: Soreness.fresh);
      expect(left(30, said: said), 0);
      final two = [...loads, (at: start.add(const Duration(hours: 28)), dose: 4.0)];
      expect(left(30, said: said, more: two), greaterThan(3));
    });

    test('one odd answer changes little, many of the same kind change more, within limits', () {
      List<SoreAnswer> list(List<double> offs) =>
          [for (final o in offs) SoreAnswer(muscle: 'chest', at: start, value: Soreness.sore, off: o)];
      expect(learnedSpeed(const []), 1);
      final odd = learnedSpeed(list([2]));
      expect(odd, lessThan(1.12));
      expect((recoveredFrom(left(48, speed: odd)) - recoveredFrom(left(48))).abs(), lessThan(0.04));
      expect(learnedSpeed(list([1.5, 1.5, 1.5, 1.5])), inInclusiveRange(1.2, 1.35));
      expect(learnedSpeed(list(List.filled(40, 2))), kSpeedSlowest);
      expect(learnedSpeed(list(List.filled(40, 0.5))), kSpeedFastest);
      expect(learnedSpeed(list([2, 0.5])), closeTo(1, 1e-9));
    });

    test('an answer that fits the estimate teaches nothing, others point the right way', () {
      double at(double factor) => recoveredFrom(left(24, speed: factor));
      expect(answerOff(at, Soreness.near(at(1))), 1);
      expect(answerOff(at, Soreness.very), greaterThan(1));
      expect(answerOff(at, Soreness.fresh), lessThan(1));
      for (final s in Soreness.values) {
        expect(answerOff(at, s), inInclusiveRange(1 / kOddest, kOddest));
      }
    });
  });

  group('when it asks', () {
    test('on the first and the second day after, not at night, not on the day itself, not later', () {
      fit.sessions.add(_done(_at(1, 18), {'quads': 4}));
      expect(fit.soreAskAt(_at(1, 21)), isNull);
      expect(fit.soreAskAt(_at(0, 7)), isNull);
      expect(fit.soreAskAt(_at(0, 9))!.groups, {BodyGroup.legs: ['quads']});
      expect(fit.soreAskAt(_at(0, 9))!.daysAgo, 1);
      expect(fit.soreAskAt(_at(0, 23)), isNull);
      expect(fit.soreAskAt(_at(-1, 9))!.daysAgo, 2);
      expect(fit.soreAskAt(_at(-2, 9)), isNull);
    });

    test('a workout late in the evening is asked about after ten hours', () {
      fit.sessions.add(_done(_at(1, 23), {'quads': 4}));
      expect(fit.soreAskAt(_at(0, 8)), isNull);
      expect(fit.soreAskAt(_at(0, 10)), isNotNull);
    });

    test('never twice on a day, and on the second day only what was not Fresh', () {
      fit.sessions.add(_done(_at(1, 18), {'quads': 4, 'chest': 3}));
      final ask = fit.soreAskAt(_at(0, 9))!;
      expect(ask.groups.keys, [BodyGroup.legs, BodyGroup.chest]);
      fit.answerSoreness(['quads'], Soreness.sore, now: _at(0, 9));
      expect(fit.soreAskAt(_at(0, 10))!.groups.keys, [BodyGroup.chest]);
      fit.answerSoreness(['chest'], Soreness.fresh, now: _at(0, 10));
      expect(fit.soreAskAt(_at(0, 11)), isNull);
      expect(fit.soreAskAt(_at(-1, 9))!.groups.keys, [BodyGroup.legs]);
    });

    test('the second day is asked when the first was missed', () {
      fit.sessions.add(_done(_at(2, 18), {'quads': 4}));
      expect(fit.soreAskNow!.daysAgo, 2);
    });

    test('a muscle trained again today is not asked, one set is not a workout, at most three groups', () {
      fit.sessions.add(_done(_at(1, 18), {'quads': 4, 'biceps': 1}));
      expect(fit.soreAskNow!.groups.keys, [BodyGroup.legs]);
      fit.sessions.add(_done(_at(0, 11), {'quads': 4}));
      expect(fit.soreAskNow, isNull);
      fit.sessions
        ..clear()
        ..add(_done(_at(1, 18), {'quads': 6, 'chest': 5, 'shoulders': 4, 'back': 3, 'abdomen': 2}));
      expect(fit.soreAskNow!.groups, hasLength(kAskGroups));
    });

    test('Skip is quiet today, asks once more the day after, three skips in a row are quiet for two weeks', () {
      fit.sessions.add(_done(_at(1, 18), {'quads': 4}));
      fit.skipSoreness();
      expect(fit.soreAskNow, isNull);
      expect(fit.soreAskAt(_at(-1, 9)), isNotNull);
      fit.loadSoreness({'no': 2});
      fit.skipSoreness();
      expect(fit.soreAskAt(_at(-1, 9)), isNull);
      fit.setSoreAsk(false);
      fit.setSoreAsk(true);
      expect(fit.soreAskAt(_at(-1, 9)), isNotNull);
      fit.setSoreAsk(false);
      expect(fit.soreAskAt(_at(-1, 9)), isNull);
    });

    test('pain opens a pain note for the last exercise and is not soreness', () {
      fit.sessions.add(_done(_at(1, 18), {'chest': 4}));
      fit.writePain(['chest']);
      expect(fit.soreAnswers, isEmpty);
      expect(fit.noteDraftKind, NoteKind.pain);
      expect(fit.noteDraftExercise, _bench);
      expect(fit.soreAskNow, isNull);
      fit.closeNoteEditor();
    });

    test('a reminder only after an allowed reminder and a tap, only on days with a question', () {
      fit.sessions.add(_done(_at(0, 1), {'quads': 4}));
      final now = _at(0, 12);
      fit.setSoreRemind(true);
      expect(fit.soreRemind, isFalse);
      expect(fit.soreNotes(now), isEmpty);
      fit.bedReminderOn = true;
      expect(fit.soreReminderOffered, isTrue);
      expect(fit.soreNotes(now), isEmpty);
      fit.setSoreRemind(true);
      expect(fit.soreNotes(now), [_at(-1, 10), _at(-2, 10)]);
      fit.setSoreAsk(false);
      expect(fit.soreNotes(now), isEmpty);
    });
  });

  group('the chart and everything that uses it', () {
    test('the answer is the value, for that muscle only, and says where it comes from', () {
      final now = DateTime.now();
      fit.sessions.add(_done(now.subtract(const Duration(hours: 24)), {'chest': 6}));
      final before = fit.muscleRecovery();
      expect(fit.saidFor('chest'), isNull);
      expect(fit.workedMuscles(), contains('chest'));
      fit.answerSoreness(['chest'], Soreness.very);
      expect(fit.muscleRecovery()['chest'], closeTo(0.15, 0.01));
      expect(fit.muscleRecovery()['triceps'], closeTo(before['triceps']!, 0.01));
      expect(fit.saidFor('chest')!.value, Soreness.very);
      expect(fit.readinessFor('chest').muscle, closeTo(0.15, 0.01));
      fit.answerSoreness(['chest'], Soreness.fresh);
      expect(fit.soreAnswers, hasLength(1));
      expect(fit.muscleRecovery()['chest'], 1);
    });

    test('a new workout makes it an estimate again, and so do four days', () {
      fit.sessions.add(_done(_at(1, 18), {'chest': 6}));
      fit.answerSoreness(['chest'], Soreness.sore, now: _at(0, 9));
      expect(fit.saidFor('chest', now: _at(0, 10)), isNotNull);
      expect(fit.saidFor('chest', now: _at(-3, 10)), isNotNull);
      expect(fit.saidFor('chest', now: _at(-4, 10)), isNull);
      fit.sessions.add(_done(_at(0, 11), {'chest': 3}));
      expect(fit.saidFor('chest', now: _at(0, 12)), isNull);
    });

    test('suggested workouts leave out a muscle you called sore, and take one you called fresh', () {
      final now = DateTime.now();
      fit.sessions.add(_done(now.subtract(const Duration(hours: 5)), {'chest': 9}));
      fit.selectedMuscles
        ..clear()
        ..addAll(['chest', 'back']);
      fit.trainContinue();
      expect(fit.tiredMuscles, ['chest']);
      fit.answerSoreness(['chest'], Soreness.fresh);
      fit.trainContinue();
      expect(fit.tiredMuscles, isEmpty);
      fit.answerSoreness(['chest'], Soreness.sore);
      fit.trainContinue();
      expect(fit.tiredMuscles, ['chest']);
      fit.closeTrain();
    });

    test('a person who is always slower gets a slower chart, step by step', () {
      var last = 1.0;
      for (var i = 0; i < 12; i++) {
        final end = _at(120 - i * 7, 18);
        fit.sessions.add(_done(end, {'chest': 6}));
        fit.answerSoreness(['chest'], Soreness.very, now: end.add(const Duration(hours: 40)));
        final speed = fit.soreSpeedOf('chest');
        expect(speed / last, lessThan(1.12));
        last = speed;
      }
      expect(last, greaterThan(1.3));
      expect(last, lessThanOrEqualTo(kSpeedSlowest));
      expect(fit.soreSpeedOf('quads'), 1);
    });

    test('saved, merged, restored, reset, and broken data loads', () {
      fit.sessions.add(_done(_at(1, 18), {'chest': 6, 'quads': 3}));
      fit.answerSoreness(['chest'], Soreness.sore, now: _at(0, 9));
      fit.skipSoreness();
      final saved = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final merged = mergeStates(saved, {...saved}..remove('soreness'), incomingNewer: false);
      fit.resetAllData();
      expect(fit.soreAnswers, isEmpty);
      expect(fit.sorenessJson(), isNull);
      fit.applyBackup(merged);
      fit.soreClock = () => _at(0, 12);
      expect(fit.soreAnswers.single.value, Soreness.sore);
      expect(fit.soreAskNow, isNull);
      fit.applyBackup({...saved}..remove('soreness'));
      expect(fit.soreAnswers, isEmpty);
      expect(fit.soreAsk, isTrue);
      for (final raw in [null, 4, 'x', {'a': 3, 'no': 'x', 'done': 4}, {'a': [1, {'m': 3}, {'m': 'chest', 'at': 'x', 'v': 'sore'}, {'m': 'chest', 'at': '2026-01-01T10:00', 'v': 'new'}]}]) {
        fit.loadSoreness(raw);
        expect(fit.soreAnswers, isEmpty);
      }
    });
  });

  for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(320, 640), 1.6), (Size(360, 780), 1.3)]) {
    testWidgets('Home card and recovery chart, ${size.width.round()} x $scale', (tester) async {
      tester.view
        ..physicalSize = size * 2
        ..devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      Future<void> go(Finder f) async {
        await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
        await settle();
        await tester.tap(f);
        await settle();
      }

      fit.declineNudges();
      fit.sessions.add(_done(_at(1, 18), {'quads': 6, 'chest': 5, 'biceps': 4}));
      await tester.pumpWidget(GymManeApp(key: UniqueKey()));
      await settle();
      await tester.scrollUntilVisible(find.text(t.sorePain), 150, scrollable: find.byType(Scrollable).first);
      expect(find.byType(SorenessCard), findsOneWidget);
      expect(find.text('How do your legs, chest and arms feel today?'), findsOneWidget);
      expect(tester.takeException(), isNull);

      await go(find.descendant(of: find.byType(SorenessCard), matching: find.text('Chest')));
      expect(find.text('How does your chest feel today?'), findsOneWidget);
      await go(find.text(t.soreVery));
      expect(find.text('How do your legs and arms feel today?'), findsOneWidget);
      await go(find.text(t.soreFresh));
      expect(find.text('How do your legs and arms feel today?'), findsNothing);
      expect(fit.saidFor('chest')!.value, Soreness.very);
      expect(fit.saidFor('quads')!.value, Soreness.fresh);
      expect(tester.takeException(), isNull);
      await tester.pump(const Duration(seconds: 5));

      fit.goProgress();
      await settle();
      final page = find.byType(Scrollable).first;
      await tester.scrollUntilVisible(find.text(t.recoveryTab), 200, scrollable: page);
      await go(find.text(t.recoveryTab));
      expect(find.byWidgetPredicate((w) => w is CustomPaint && w.foregroundPainter is RecoveryHatch), findsOneWidget);
      expect(find.text(t.soreEstimate), findsOneWidget);
      expect(find.textContaining('worked muscles from your answers'), findsOneWidget);
      expect(tester.takeException(), isNull);
      final map = tester.widget<BodyRecoveryMap>(find.byType(BodyRecoveryMap));
      expect(map.said, {'chest', 'quads', 'biceps'});
      map.onTap!('chest');
      await settle();
      expect(find.text(t.soreYouSaidToday(t.soreVery)), findsOneWidget);
      await go(find.text(t.soreChange));
      await go(find.text(t.soreLittle));
      expect(fit.saidFor('chest')!.value, Soreness.little);
      map.onTap!('triceps');
      await settle();
      expect(find.text(t.soreEstimateWhy), findsOneWidget);
      expect(find.text(t.sorePain), findsOneWidget);
      expect(tester.takeException(), isNull);
      await go(find.text(t.recoveryAdjust));
      expect(find.text(t.soreAskSetting), findsOneWidget);
      expect(find.text(t.soreRemind), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
  }
}
