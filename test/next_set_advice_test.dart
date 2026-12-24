import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/progression.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const press = '3d7wHyd';
const bench = 'EIeI8Vf';

double _grid(double kg, double step, int dir) => ((kg / step).round() + dir) * step;

LiftSteps grid(double step, {double least = 0, double most = 999}) => LiftSteps(
      up: (kg) => _grid(kg, step, 1).clamp(least, most).toDouble(),
      down: (kg) => _grid(kg, step, -1).clamp(least, most).toDouble(),
      near: (kg, share) {
        final to = _grid(kg * share, step, 0).clamp(least, most).toDouble();
        return to < kg ? to : _grid(kg, step, -1).clamp(least, most).toDouble();
      },
    );

LiftSteps get assisted => LiftSteps(
      up: (kg) => _grid(kg, 5, -1).clamp(0, 999).toDouble(),
      down: (kg) => _grid(kg, 5, 1),
      near: (kg, share) => _grid(80 - (80 - kg) * share, 5, 0),
      load: (kg) => 80 - kg,
    );

LiftSteps get body => LiftSteps(up: (kg) => kg, down: (kg) => kg, near: (kg, _) => kg, repsOnly: true);

PastLift lift(double kg, List<int> reps, {int ago = 3, int place = 1, double? rpe, double? first, bool pain = false}) => PastLift([
      for (final (i, r) in reps.indexed) (reps: r, kg: i == 0 && first != null ? first : kg, rpe: rpe),
    ], daysAgo: ago, place: place, pain: pain);

typedef Case = ({
  String who,
  List<PastLift> past,
  LiftSteps steps,
  Readiness ready,
  AdviceKind kind,
  List<LiftSet> sets,
  AdviceFactKind? why,
});

void main() {
  const nothing = Readiness();
  final cases = <Case>[
    (
      who: 'the user: 12.5 kg dumbbells, 3 x 12, the next pair is 15',
      past: [lift(12.5, [12, 12, 12])],
      steps: grid(2.5),
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 5, kg: 15), (reps: 12, kg: 12.5), (reps: 12, kg: 12.5)],
      why: AdviceFactKind.bigStep,
    ),
    (
      who: 'the same, after the first try worked a little',
      past: [lift(12.5, [5, 12, 12], first: 15), lift(12.5, [12, 12, 12], ago: 6)],
      steps: grid(2.5),
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 6, kg: 15), (reps: 12, kg: 12.5), (reps: 12, kg: 12.5)],
      why: AdviceFactKind.tryAgain,
    ),
    (
      who: 'the same, when 15 kg went for eight',
      past: [lift(12.5, [8, 12, 11], first: 15), lift(12.5, [7, 12, 12], first: 15, ago: 6)],
      steps: grid(2.5),
      ready: nothing,
      kind: AdviceKind.allUp,
      sets: [(reps: 8, kg: 15), (reps: 8, kg: 15), (reps: 8, kg: 15)],
      why: AdviceFactKind.tryWorked,
    ),
    (
      who: 'the same, stuck after two tries',
      past: [
        lift(12.5, [4, 12, 12], first: 15),
        lift(12.5, [4, 12, 12], first: 15, ago: 6),
        lift(12.5, [5, 12, 12], first: 15, ago: 9),
      ],
      steps: grid(2.5),
      ready: nothing,
      kind: AdviceKind.moreReps,
      sets: [(reps: 13, kg: 12.5), (reps: 13, kg: 12.5), (reps: 12, kg: 12.5)],
      why: AdviceFactKind.twoTries,
    ),
    (
      who: 'beginner with 5 kg dumbbells: 7.5 kg would be half as much again',
      past: [lift(5, [12, 12, 12])],
      steps: grid(2.5),
      ready: nothing,
      kind: AdviceKind.moreReps,
      sets: [(reps: 13, kg: 5), (reps: 13, kg: 5), (reps: 12, kg: 5)],
      why: AdviceFactKind.bigStep,
    ),
    (
      who: 'steady lifter, bench 60 kg, 5 x 5 done',
      past: [lift(60, [5, 5, 5, 5, 5])],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 3, kg: 62.5), (reps: 5, kg: 60), (reps: 5, kg: 60), (reps: 5, kg: 60), (reps: 5, kg: 60)],
      why: AdviceFactKind.allReps,
    ),
    (
      who: 'steady lifter not at the top of the range yet',
      past: [lift(60, [10, 9, 8]), lift(60, [12, 9, 8], ago: 7)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.moreReps,
      sets: [(reps: 11, kg: 60), (reps: 10, kg: 60), (reps: 8, kg: 60)],
      why: AdviceFactKind.notAllReps,
    ),
    (
      who: 'rated effort left three reps in the tank',
      past: [lift(60, [10, 10, 10], rpe: 7), lift(57.5, [12, 12, 12], ago: 7)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 11, kg: 62.5), (reps: 10, kg: 60), (reps: 10, kg: 60)],
      why: AdviceFactKind.roomLeft,
    ),
    (
      who: 'slept 5 h 10 instead of 7: stays',
      past: [lift(12.5, [12, 12, 12])],
      steps: grid(2.5),
      ready: const Readiness(sleep: [5.17, 6.6], usualSleep: 7),
      kind: AdviceKind.same,
      sets: [(reps: 12, kg: 12.5), (reps: 12, kg: 12.5), (reps: 12, kg: 12.5)],
      why: AdviceFactKind.sleptLess,
    ),
    (
      who: 'slept four hours: lighter, and dumbbells are too far apart, so fewer reps',
      past: [lift(12.5, [12, 12, 12])],
      steps: grid(2.5),
      ready: const Readiness(sleep: [4], usualSleep: 7),
      kind: AdviceKind.lighter,
      sets: [(reps: 10, kg: 12.5), (reps: 10, kg: 12.5), (reps: 10, kg: 12.5)],
      why: AdviceFactKind.sleptLess,
    ),
    (
      who: 'no energy at all, barbell: one step lighter',
      past: [lift(60, [8, 8, 8])],
      steps: grid(2.5, least: 20),
      ready: const Readiness(energy: 1),
      kind: AdviceKind.lighter,
      sets: [(reps: 8, kg: 57.5), (reps: 8, kg: 57.5), (reps: 8, kg: 57.5)],
      why: AdviceFactKind.lowEnergy,
    ),
    (
      who: 'always sleeps five and a half hours: that is their usual',
      past: [lift(60, [8, 8, 8])],
      steps: grid(2.5, least: 20),
      ready: const Readiness(sleep: [5.5, 5.4], usualSleep: 5.5, energy: 4),
      kind: AdviceKind.firstUp,
      sets: [(reps: 6, kg: 62.5), (reps: 8, kg: 60), (reps: 8, kg: 60)],
      why: AdviceFactKind.allReps,
    ),
    (
      who: 'back after three weeks',
      past: [lift(60, [8, 8, 8], ago: 21)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.back,
      sets: [(reps: 8, kg: 55), (reps: 8, kg: 55), (reps: 8, kg: 55)],
      why: AdviceFactKind.breakLong,
    ),
    (
      who: 'back after half a year',
      past: [lift(60, [8, 8, 8], ago: 180)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.back,
      sets: [(reps: 8, kg: 42.5), (reps: 8, kg: 42.5), (reps: 8, kg: 42.5)],
      why: AdviceFactKind.breakLong,
    ),
    (
      who: 'empty bar after a break: fewer reps, never less than the bar',
      past: [lift(20, [10, 10, 10], ago: 20)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.back,
      sets: [(reps: 9, kg: 20), (reps: 9, kg: 20), (reps: 9, kg: 20)],
      why: AdviceFactKind.breakLong,
    ),
    (
      who: 'pounds: 25 lb pair, next is 30',
      past: [lift(25, [12, 12, 12])],
      steps: grid(5),
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 5, kg: 30), (reps: 12, kg: 25), (reps: 12, kg: 25)],
      why: AdviceFactKind.bigStep,
    ),
    (
      who: 'assisted pull-ups: 30 kg of help becomes 25',
      past: [lift(30, [8, 8, 8])],
      steps: assisted,
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 4, kg: 25), (reps: 8, kg: 30), (reps: 8, kg: 30)],
      why: AdviceFactKind.allReps,
    ),
    (
      who: 'assisted pull-ups with more reps in hand',
      past: [lift(30, [12, 12, 12])],
      steps: assisted,
      ready: nothing,
      kind: AdviceKind.firstUp,
      sets: [(reps: 8, kg: 25), (reps: 12, kg: 30), (reps: 12, kg: 30)],
      why: AdviceFactKind.allReps,
    ),
    (
      who: 'push-ups',
      past: [lift(0, [12, 10, 8])],
      steps: body,
      ready: nothing,
      kind: AdviceKind.moreReps,
      sets: [(reps: 13, kg: 0), (reps: 11, kg: 0), (reps: 8, kg: 0)],
      why: AdviceFactKind.notAllReps,
    ),
    (
      who: 'top of the machine',
      past: [lift(50, [12, 12])],
      steps: grid(5, most: 50),
      ready: nothing,
      kind: AdviceKind.moreReps,
      sets: [(reps: 13, kg: 50), (reps: 13, kg: 50)],
      why: AdviceFactKind.noStep,
    ),
    (
      who: 'an injury day off: never more',
      past: [lift(60, [8, 8, 8])],
      steps: grid(2.5, least: 20),
      ready: const Readiness(injured: true, energy: 5),
      kind: AdviceKind.same,
      sets: [(reps: 8, kg: 60), (reps: 8, kg: 60), (reps: 8, kg: 60)],
      why: AdviceFactKind.offInjury,
    ),
    (
      who: 'wrote about pain last time: never more',
      past: [lift(60, [8, 8, 8], pain: true)],
      steps: grid(2.5, least: 20),
      ready: nothing,
      kind: AdviceKind.pain,
      sets: [(reps: 8, kg: 57.5), (reps: 8, kg: 57.5), (reps: 8, kg: 57.5)],
      why: AdviceFactKind.painNote,
    ),
    (
      who: 'legs after a long run',
      past: [lift(80, [8, 8, 8])],
      steps: grid(2.5, least: 20),
      ready: const Readiness(legLoad: 0.5),
      kind: AdviceKind.same,
      sets: [(reps: 8, kg: 80), (reps: 8, kg: 80), (reps: 8, kg: 80)],
      why: AdviceFactKind.legsBusy,
    ),
  ];

  for (final c in cases) {
    test(c.who, () {
      final a = adviseNextSets(past: c.past, steps: c.steps, ready: c.ready, placeNow: 1)!;
      expect(a.kind, c.kind);
      expect(a.sets, c.sets);
      expect(a.reason?.kind, c.why);
    });
  }

  test('later in the workout than last time: no more weight, and it says so', () {
    final a = adviseNextSets(past: [lift(60, [8, 8, 8])], steps: grid(2.5), ready: nothing, placeNow: 4)!;
    expect((a.kind, a.reason!.kind), (AdviceKind.same, AdviceFactKind.later));
    expect(adviseNextSets(past: [lift(60, [8, 8, 8])], steps: grid(2.5), ready: nothing, placeNow: 2)!.kind, AdviceKind.firstUp);
  });

  test('a routine keeps its own rep range and number of sets', () {
    final a = adviseNextSets(past: [lift(60, [10, 10])], steps: grid(2.5), ready: nothing, count: 4, range: (low: 8, high: 10))!;
    expect(a.kind, AdviceKind.firstUp);
    expect(a.sets.length, 4);
    expect(a.sets.last, (reps: 10, kg: 60.0));
  });

  test('never more than one step and never without a reason, whatever comes in', () {
    for (final kg in [2.5, 7.5, 20.0, 47.5, 140.0]) {
      for (final reps in [[1], [3, 3], [12, 12, 12], [15, 8, 4], [30, 30], [8, 8, 8, 8]]) {
        for (final ready in [nothing, const Readiness(energy: 5, sleep: [9]), const Readiness(energy: 1), const Readiness(sick: true)]) {
          for (final ago in [0, 13, 14, 400]) {
            final a = adviseNextSets(past: [lift(kg, reps, ago: ago)], steps: grid(2.5), ready: ready)!;
            expect(a.sets.every((s) => s.kg <= kg + 2.5 + 0.001 && s.reps >= 1), isTrue, reason: '$kg $reps $ago');
            expect(a.reason, isNotNull);
            if (ready.sick || ready.energy == 1) expect(a.sets.every((s) => s.kg <= kg + 0.001), isTrue);
          }
        }
      }
    }
  });

  test('nothing known means unknown, not bad', () {
    final a = adviseNextSets(past: [lift(60, [8, 8, 8])], steps: grid(2.5), ready: nothing)!;
    expect(a.unknown, Unknown.values);
    expect(nothing.tiring, isEmpty);
    expect(adviseNextSets(past: const [], steps: grid(2.5), ready: nothing), isNull);
  });

  group('in the app', () {
    TestWidgetsFlutterBinding.ensureInitialized();

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.gamification = false;
      fit.startCountdown = false;
      fit.setLanguage('en');
    });

    LoggedSession logged(int ago, String id, List<LoggedSet> sets) {
      final ex = fit.exerciseById(id)!;
      return LoggedSession(DateTime.now().subtract(Duration(days: ago)), 1800, [LoggedExercise(id, ex.name, ex.primary, sets)]);
    }

    void three(int ago, String id, double kg, [int reps = 12]) =>
        fit.sessions.add(logged(ago, id, [for (var i = 0; i < 3; i++) LoggedSet(reps, kg)]));

    void night(int back, double hours) {
      final wake = shiftDays(todayDate(), -back).add(const Duration(hours: 7));
      fit.saveSleep(bed: wake.subtract(Duration(minutes: (hours * 60).round())), wake: wake);
    }

    List<(int, double)> now() => [for (final s in fit.session!.exercises.first.sets) (s.reps, s.weight)];

    test('numbers change only after Use this, and Undo brings them back', () {
      three(4, press, 12.5);
      fit.startWithExercise(press);
      final a = fit.hintFor(0)!;
      expect(t.hintLast(hintLastText(press)), 'Last time: 12.5 kg, 3 × 12.');
      expect(hintSentence(press, a), 'Try 15 kg for the first set, about 5 reps. Then 12.5 kg.');
      expect(now(), [(12, 12.5), (12, 12.5), (12, 12.5)]);
      final undo = fit.useHint(0)!;
      expect(now(), [(5, 15.0), (12, 12.5), (12, 12.5)]);
      expect(fit.hintFor(0), isNull);
      undo();
      expect(now(), [(12, 12.5), (12, 12.5), (12, 12.5)]);
      expect(fit.hintFor(0), isNotNull);
    });

    test('Not today is remembered for this workout, also after a restart', () {
      three(4, press, 12.5);
      fit.startWithExercise(press);
      fit.hideHint(0);
      expect(fit.hintFor(0), isNull);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.session!.hintsDone, {press});
      expect(fit.hintFor(0), isNull);
      fit.discardSession();
      fit.startWithExercise(press);
      expect(fit.hintFor(0), isNotNull);
    });

    test('gone after the first set, in past workouts, and when switched off', () {
      three(4, press, 12.5);
      fit.startWithExercise(press);
      fit.toggleWeightHints();
      expect(fit.hintFor(0), isNull);
      expect(fit.asksEnergyAt(0), isFalse);
      final saved = fit.toJson();
      fit.toggleWeightHints();
      expect(fit.hintFor(0), isNotNull);
      fit.toggleSet(0, 0);
      expect(fit.hintFor(0), isNull);
      fit.discardSession();
      fit.repeatSession(fit.sessions.first, on: shiftDays(todayDate(), -1));
      expect(fit.session!.manual, isTrue);
      expect(fit.hintFor(0), isNull);
      fit.discardSession();
      fit.tryApplyBackup(saved);
      expect(fit.weightHints, isFalse);
      fit.resetAllData();
      expect(fit.weightHints, isTrue);
    });

    test('the energy tap counts at once and is saved with the workout', () {
      three(4, press, 12.5);
      fit.startWithExercise(press);
      expect(fit.asksEnergyAt(0), isTrue);
      fit.setSessionEnergy(2);
      expect(fit.asksEnergy, isFalse);
      expect(fit.hintFor(0)!.kind, AdviceKind.same);
      expect(fit.hintFor(0)!.reason!.kind, AdviceFactKind.lowEnergy);
      fit.toggleSet(0, 0);
      fit.finishSession();
      expect(fit.sessions.last.energy, 2);
      fit.saveAndExit();
      fit.startWithExercise(press);
      expect(fit.asksEnergy, isFalse, reason: 'already said today');
    });

    test('mood given today is enough, nothing is asked twice', () {
      three(4, press, 12.5);
      fit.saveMood(4);
      fit.startWithExercise(press);
      expect(fit.asksEnergy, isFalse);
    });

    test('sleep is judged against the usual of this person', () {
      three(4, bench, 60, 8);
      for (var i = 2; i < 12; i++) {
        night(i, 7);
      }
      night(1, 5.2);
      night(0, 5.1);
      fit.startWithExercise(bench);
      final a = fit.hintFor(0)!;
      expect(a.reason!.kind, AdviceFactKind.sleptLess);
      expect(hintFactText(bench, a, a.reason!), contains('less than your usual'));
      expect(a.sets.every((s) => s.kg <= 60), isTrue);
    });

    test('my plan answers and a sick day: never more weight', () {
      three(4, bench, 60, 8);
      fit.startWithExercise(bench);
      expect(fit.hintFor(0)!.kind, AdviceKind.firstUp);
      fit.setPlanSafety(const PlanSafety({HealthFact.heart}));
      expect(fit.hintFor(0)!.kind, AdviceKind.same);
      expect(hintFactText(bench, fit.hintFor(0)!, fit.hintFor(0)!.reason!), isNot(contains('heart')));
      fit.forgetPlanSafety();
      expect(fit.hintFor(0)!.kind, AdviceKind.firstUp);
      fit.setDayOff(todayDate(), 'sick');
      expect(fit.hintFor(0)!.kind, AdviceKind.same);
    });

    test('a note about pain holds the weight, "no pain" does not', () {
      fit.sessions.add(logged(4, bench, [LoggedSet(8, 60, note: 'shoulder hurts a bit'), LoggedSet(8, 60)]));
      fit.startWithExercise(bench);
      expect(fit.hintFor(0)!.reason!.kind, AdviceFactKind.painNote);
      fit.discardSession();
      fit.sessions.clear();
      fit.sessions.add(logged(4, bench, [LoggedSet(8, 60, note: 'no pain today'), LoggedSet(8, 60)]));
      fit.startWithExercise(bench);
      expect(fit.hintFor(0)!.kind, AdviceKind.firstUp);
    });

    test('the own rule of a person decides, the hint only speaks on a tired day', () {
      three(4, bench, 60, 8);
      fit.setProgressRule(bench, const ProgressRule());
      fit.toggleProgress(bench);
      if (!fit.hasProgress(bench)) fit.toggleProgress(bench);
      fit.startWithExercise(bench);
      expect(now().first, (8, 62.5));
      expect(fit.hintFor(0), isNull);
      expect(fit.hintSpeaksFor(bench), isFalse);
      fit.setSessionEnergy(2);
      final a = fit.hintFor(0)!;
      expect(hintSentence(bench, a), 'Your plan goes up today. Staying at 60 kg is fine too.');
      expect(fit.hintSpeaksFor(bench), isTrue);
      fit.useHint(0);
      expect(now(), [(8, 60.0), (8, 60.0), (8, 60.0)]);
      expect(fit.hintSpeaksFor(bench), isTrue, reason: 'the other target stays hidden');
    });

    test('a person who set an exercise to by hand gets no hint', () {
      three(4, bench, 60, 8);
      fit.setProgressRule(bench, const ProgressRule(kind: ProgressKind.manual));
      fit.startWithExercise(bench);
      expect(fit.hintFor(0), isNull);
    });

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('card and reasons fit at ${size.width.round()}', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);
        three(4, press, 12.5);
        await tester.pumpWidget(const GymManeApp());
        for (final layout in ['cards', 'list']) {
          fit.setSessionLayout(layout);
          fit.startWithExercise(press);
          await tester.pump(const Duration(seconds: 1));
          expect(find.byType(WeightHintCard), findsOneWidget);
          expect(find.text(t.slimEnergy), findsOneWidget);
          if (find.text(t.hintWhy).evaluate().isEmpty) {
            await tester.tap(find.text(hintShort(press, fit.hintFor(0)!)));
            await tester.pump();
            await tester.pump(const Duration(seconds: 1));
            expect(find.text(t.hintUse), findsOneWidget);
            expect(tester.takeException(), isNull);
            await tester.ensureVisible(find.text(t.hintUse));
            await tester.pump();
            await tester.tap(find.text(t.hintUse));
            await tester.pump(const Duration(seconds: 1));
            expect(now().first, (5, 15.0));
            expect(tester.takeException(), isNull);
            await tester.pump(const Duration(seconds: 6));
            fit.discardSession();
            await tester.pump(const Duration(seconds: 1));
            continue;
          }
          await tester.ensureVisible(find.text(t.hintWhy));
          await tester.pump();
          await tester.tap(find.text(t.hintWhy));
          await tester.pump(const Duration(seconds: 1));
          expect(find.text(t.hintWhyTitle), findsOneWidget);
          expect(tester.takeException(), isNull);
          Navigator.of(tester.element(find.text(t.hintWhyTitle))).pop();
          await tester.pump(const Duration(seconds: 1));
          await tester.ensureVisible(find.text(t.hintUse));
          await tester.pump();
          await tester.tap(find.text(t.hintUse));
          await tester.pump(const Duration(milliseconds: 500));
          expect(now().first, (5, 15.0));
          expect(find.text(t.hintUse), findsNothing);
          expect(tester.takeException(), isNull);
          await tester.pump(const Duration(seconds: 6));
          fit.discardSession();
          await tester.pump(const Duration(seconds: 1));
        }
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });
    }
  });

  test('one night of four hours means lighter, also after a long night before', () {
    int points(Readiness r) => r.tiring.fold(0, (n, x) => n + x.points);
    const bad = Readiness(sleep: [4.2, 7.6], lastNight: 4.2, usualSleep: 7.5);
    expect(points(bad), 2);
    expect(bad.tiring.single.fact.a, 4.2);
    expect(points(const Readiness(sleep: [4.8, 5.0], lastNight: 4.8, usualSleep: 5.0)), 2, reason: 'the average is under five hours');
    expect(points(const Readiness(sleep: [4.8, 5.4], lastNight: 4.8, usualSleep: 5.0)), 0, reason: 'a normal night for this person');
    expect(points(const Readiness(sleep: [5.5, 7.6], lastNight: 5.5, usualSleep: 7.5)), 0);
    expect(points(const Readiness(sleep: [7.6], usualSleep: 7.5)), 0);
  });
}
