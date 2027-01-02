import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/soreness.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/evening_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart' show kTrack;
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ready_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _bench = 'EIeI8Vf';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    EveningReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  DateTime at(int ago, int hour) => atClock(shiftDays(todayDate(), -ago), hour, 0);

  void sleep(int ago, double hours, {int? quality}) =>
      fit.saveSleep(bed: at(ago, 7).subtract(Duration(minutes: (hours * 60).round())), wake: at(ago, 7), quality: quality);

  LoggedSession lift(int ago, {String id = _bench, String muscle = 'chest', int sets = 3, int reps = 12, double kg = 60}) {
    final s = LoggedSession(at(ago, 1), 3000, [LoggedExercise(id, id, muscle, [for (var i = 0; i < sets; i++) LoggedSet(reps, kg)])]);
    fit.sessions
      ..add(s)
      ..sort((a, b) => a.date.compareTo(b.date));
    return s;
  }

  String card() => '${readyTipText(fit.ready!)} | ${fit.ready!.reasons.map(readyReasonText).join(' · ')}';

  group('the parts', () {
    test('sleep is measured against the own usual', () {
      expect(sleepPart(hours: 7.5, usual: 7.5), 100);
      expect(sleepPart(hours: 9, usual: 7.5), 100);
      expect(sleepPart(hours: 6.5, usual: 7.5), 75);
      expect(sleepPart(hours: 5.6, usual: 5.5), 100, reason: 'a short sleeper is not marked down');
      expect(sleepPart(hours: 4.5, usual: 5), lessThanOrEqualTo(40));
      expect(sleepPart(hours: 8, usual: 8, quality: 1), 64);
    });

    test('the number needs three of the four parts', () {
      expect(readyAverage({ReadyPart.muscles: 100, ReadyPart.load: 100}), isNull);
      expect(readyAverage({ReadyPart.sleep: 100}), isNull);
      expect(readyAverage({ReadyPart.sleep: 80, ReadyPart.mood: 80}), isNull);
      expect(readyAverage({ReadyPart.mood: 80, ReadyPart.muscles: 80, ReadyPart.load: 80}), 80);
      expect(kReadyWeights.values.reduce((a, b) => a + b), 100);
    });

    test('taking away a part never pulls the number down like a bad value would', () {
      for (final part in ReadyPart.values) {
        final all = {for (final p in ReadyPart.values) p: 80};
        final less = {...all}..remove(part);
        expect(readyAverage(less), 80);
        expect(readyAverage({...all, part: 20})!, lessThan(readyAverage(less)!));
      }
    });
  });

  test('number, advice and weight hint agree for 20,000 random days', () {
    final rnd = math.Random(7);
    T? maybe<T>(T Function() v) => rnd.nextBool() ? v() : null;
    final steps = LiftSteps(up: (k) => k + 2.5, down: (k) => k - 2.5, near: (k, s) => k * s);
    var seen = <ReadyTip>{};
    for (var i = 0; i < 20000; i++) {
      final quality = maybe(() => 1 + rnd.nextInt(5));
      final last = maybe(() => 3 + rnd.nextDouble() * 6);
      final mood = maybe(() => 1 + rnd.nextInt(5));
      final hardRow = rnd.nextInt(5) == 0 ? rnd.nextInt(9) : 0;
      final sick = rnd.nextInt(12) == 0, injured = rnd.nextInt(14) == 0;
      final sickToday = sick && rnd.nextBool();
      final hardWeek = rnd.nextInt(10) == 0;
      final tired = rnd.nextInt(8) == 0;
      final gap = maybe(() => rnd.nextInt(30));
      final habits = rnd.nextInt(6) == 0 ? rnd.nextInt(3) : 0;
      final off = habits * 10 + (rnd.nextInt(6) == 0 ? 5 : 0);
      Readiness of(double? muscle, double legs) => Readiness(
            sleep: [?last],
            usualSleep: 7.5,
            roughNight: (quality ?? 5) <= 2 ? quality : null,
            mood: mood,
            feltTired: tired,
            muscle: muscle,
            daysSinceMuscle: muscle == null ? null : 1,
            legLoad: legs,
            sick: sick,
            injured: injured,
            hardRow: hardRow,
            hardWeek: hardWeek,
            habits: habits,
          );
      final muscles = {
        for (final m in ['quads', 'hamstrings', 'calves']) m: of(maybe(() => rnd.nextDouble()), rnd.nextInt(4) == 0 ? 0.5 : 0),
      };
      final work = [ReadyWork.workout, ReadyWork.open][rnd.nextInt(2)];
      final r = readyScore(ReadyInput(
        day: of(null, 0),
        muscles: muscles,
        recovered: rnd.nextDouble(),
        lastNight: last,
        quality: quality,
        mood: mood,
        feltTired: tired,
        hardRow: hardRow,
        sickToday: sickToday,
        breakDays: gap,
        work: work,
        habitsOff: off,
      ));
      seen.add(r.tip);
      final band = kReadyBands[r.level]!;
      if (r.number case final n?) expect(n >= band.low && n <= band.high, isTrue);
      expect(r.reasons.length, inInclusiveRange(2, 3));
      for (final m in muscles.values) {
        final hint = adviseNextSets(
          past: [PastLift([for (var k = 0; k < 3; k++) (reps: 12, kg: 60.0, rpe: null)], daysAgo: gap ?? 1)],
          steps: steps,
          ready: m,
          daysSinceAny: gap,
        )!;
        final less = hint.kind == AdviceKind.lighter || hint.kind == AdviceKind.same || hint.kind == AdviceKind.back;
        if (r.level == ReadyLevel.go) {
          expect(hint.asksMore, isTrue, reason: 'a good day and a hint that holds back: ${hint.reason?.kind}');
        } else if (const {ReadyTip.same, ReadyTip.lighter, ReadyTip.walk, ReadyTip.sick, ReadyTip.comeBack, ReadyTip.careful}.contains(r.tip)) {
          expect(less, isTrue, reason: '${r.tip} but the hint asks for ${hint.kind}');
        }
      }
    }
    expect(seen, containsAll([ReadyTip.train, ReadyTip.same, ReadyTip.lighter, ReadyTip.swap, ReadyTip.goEasyOn, ReadyTip.walk, ReadyTip.sick]));
  });

  group('simulated people', () {
    test('a new person sees nothing, and with one entry a first tip without a number', () {
      expect(fit.ready, isNull);
      sleep(0, 7.5);
      final r = fit.ready!;
      expect(r.number, isNull);
      expect(r.level, ReadyLevel.go);
      expect(readyAsk(r), t.rdNeedWork);
      fit.saveMood(4);
      expect(fit.ready!.number, isNull);
      expect(readyAsk(fit.ready!), t.rdNeedWork);
      lift(2);
      expect(fit.ready!.number, isNotNull);
      expect(readyAsk(fit.ready!), isNull);
    });

    test('a steady person with everything logged gets a sure number and a good day', () {
      for (var i = 1; i < 30; i++) {
        sleep(i, 7.5, quality: 4);
      }
      for (final d in [4, 7, 11, 14, 18, 21, 25, 28]) {
        lift(d);
      }
      sleep(0, 7.6, quality: 4);
      fit.saveMood(4);
      final r = fit.ready!;
      expect(r.level, ReadyLevel.go);
      expect(r.number, greaterThanOrEqualTo(85));
      expect(r.rough, isFalse);
      expect(r.reasons.length, 3);
      expect(readyAction(r)!.label, t.rdGoStart);
    });

    test('a person who always sleeps short is measured by the own usual', () {
      for (var i = 1; i < 30; i++) {
        sleep(i, 5.7);
      }
      lift(4);
      sleep(0, 5.6);
      fit.saveMood(4);
      expect(fit.ready!.level, ReadyLevel.go);
      expect(fit.ready!.parts[ReadyPart.sleep], greaterThan(95));
    });

    test('one short night keeps the weights, a very short one means lighter', () {
      for (var i = 2; i < 30; i++) {
        sleep(i, 7.5);
      }
      lift(4);
      sleep(1, 7.5);
      sleep(0, 5.2);
      expect(fit.ready!.tip, ReadyTip.same);
      expect(card(), contains('5h 12m of sleep, your usual is 7h 30m'));
      sleep(0, 3);
      expect(fit.ready!.tip, ReadyTip.lighter);
      expect(readyAction(fit.ready!)!.label, t.rdGoLighter);
    });

    test('a sick person is told to rest and the plan can move', () {
      lift(4);
      final today = todayDate();
      fit.pickDay(today, const SplitDay(muscles: ['quads', 'glutes']));
      fit.setDayOff(today, 'sick');
      sleep(0, 8, quality: 5);
      fit.saveMood(5);
      final r = fit.ready!;
      expect(r.tip, ReadyTip.sick);
      expect(r.number, lessThanOrEqualTo(34));
      expect(readyMove(), isNotNull);
      fit.setDayOff(today, null);
      fit.saveMood(2, tags: ['unwell']);
      expect(fit.ready!.tip, ReadyTip.sick);
    });

    test('an injury never gives a good day', () {
      lift(4);
      sleep(0, 8);
      fit.setDayOff(shiftDays(todayDate(), -2), 'injury');
      expect(fit.ready!.level, ReadyLevel.steady);
      expect(fit.ready!.tip, ReadyTip.careful);
    });

    test('a runner on a planned run day after a big run keeps it short', () {
      for (final d in [9, 16, 23, 30]) {
        fit.logActivity('outdoor-run', end: at(d, 9), sec: 1800, km: 5);
      }
      fit.logActivity('outdoor-run', end: at(2, 9), sec: 6000, km: 15);
      fit.pickToday(const SplitDay(sports: ['outdoor-run']));
      sleep(0, 8);
      final r = fit.ready!;
      expect(fit.readyWork.work, ReadyWork.run);
      expect(r.tip, isIn([ReadyTip.runShort, ReadyTip.runEasy]));
      expect(readyAction(r)!.label, t.rdGoRun);
    });

    test('someone who logs only workouts gets a tip and is asked, never marked down', () {
      for (final d in [3, 6, 10, 13]) {
        lift(d);
      }
      final r = fit.ready!;
      expect(r.number, isNull);
      expect(r.level, ReadyLevel.go);
      expect(readyAsk(r), t.rdNeedOne);
      expect(r.reasons.length, greaterThanOrEqualTo(2));
    });

    test('a daily walker is not told to rest', () {
      lift(9);
      for (var d = 1; d < 10; d++) {
        fit.logActivity('outdoor-walk', end: at(d, 1), sec: 2400, km: 3);
      }
      expect(fit.hardDaysInARow, 0);
      expect(fit.ready!.level, ReadyLevel.go);
    });

    test('sore legs on leg day: other muscles', () {
      lift(1, muscle: 'quads', sets: 6);
      fit.pickToday(const SplitDay(muscles: ['quads']));
      fit.answerSoreness(['quads'], Soreness.very);
      expect(fit.ready!.tip, ReadyTip.swap);
      expect(card(), contains('You said still sore: quads'.split(':').first));
    });

    test('a free day in the plan stays free', () {
      lift(4);
      sleep(0, 8);
      fit.setDayOff(todayDate(), 'rest');
      expect(fit.ready!.tip, ReadyTip.freeDay);
      expect(fit.ready!.level, ReadyLevel.go);
    });
  });

  test('the private pages are never named', () {
    lift(4);
    sleep(0, 8);
    fit.updateProfile(sex: 'female');
    fit.saveSleep(bed: at(1, 23), wake: at(0, 7), quality: 3, tags: ['alcohol']);
    final all = card().toLowerCase();
    for (final word in ['alcohol', 'cycle', 'period', 'drink']) {
      expect(all, isNot(contains(word)));
    }
  });

  group('start lighter', () {
    test('takes one set and one step off, and can be undone', () {
      lift(4);
      fit.startLighter(() => fit.repeatSession(fit.sessions.single));
      final e = fit.session!.exercises.single;
      expect(fit.session!.deload, isTrue);
      expect(e.sets.where((s) => s.counts).length, 2);
      expect(e.sets.last.weight, lessThan(60));
      expect(fit.hintFor(0), isNull, reason: 'one voice');
      expect(fit.canSkipDeload, isTrue);
      fit.skipDeload();
      expect(e.sets.where((s) => s.counts).length, 3);
      expect(e.sets.last.weight, 60);
      expect(fit.session!.deload, isFalse);
      fit.discardSession();
    });

    test('works through the page that picks the exercises, and only there', () {
      lift(4);
      fit.startLighter(() => fit.startMuscles(['chest']));
      expect(fit.route, 'train');
      fit.startSession();
      expect(fit.session!.eased, isTrue);
      fit.discardSession();
      fit.startLighter(() => fit.startMuscles(['chest']));
      fit.closeTrain();
      fit.repeatSession(fit.sessions.first);
      expect(fit.session!.eased, isFalse);
      fit.discardSession();
    });
  });

  for (final (name, size, scale) in [
    ('small', const Size(320, 640), 1.6),
    ('phone', const Size(360, 780), 1.3),
  ]) {
    testWidgets('card and explanation fit, $name', (tester) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
      }

      lift(4);
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark, home: Scaffold(body: ListView(padding: const EdgeInsets.all(20), children: const [_Held()]))));
      await settle();
      expect(find.text(t.rdNeedOne), findsOneWidget);
      expect(tester.takeException(), isNull);
      sleep(0, 4, quality: 1);
      fit.saveMood(3, tags: ['tired']);
      await settle();
      expect(find.text(t.rdNeedOne), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byType(ReadyRing));
      await settle();
      expect(find.text(t.rdTitle), findsOneWidget);
      expect(find.text(t.rdNoHealth), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(backgroundColor: kTrack, body: ListView(padding: const EdgeInsets.all(16), children: const [ReadyLine()]))));
      await settle();
      expect(find.text(t.rdShortWalk), findsOneWidget);
      await tester.tap(find.text(t.rdShortWalk));
      await settle();
      expect(find.text(t.rdNoHealth), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) => const ReadyCard();
}
