import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/cycle.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/missions.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/race_setup.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/plan_parts.dart';
import 'package:gymmane/widgets/race_parts.dart';
import 'package:gymmane/widgets/ready_card.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const benchId = 'EIeI8Vf';

void onCyclePage() => fit.switchCycleOn(life: CycleLife.pregnant);
void inMyPlan() => fit
  ..setPlanSafety(const PlanSafety({HealthFact.pregnant}))
  ..keepLimits();

void lifts() {
  for (var i = 4; i >= 1; i--) {
    fit.sessions.add(LoggedSession(atClock(shiftDays(todayDate(), -i * 3), 12, 0), 2400, [
      LoggedExercise(benchId, 'Bench', 'chest', [for (var n = 0; n < 3; n++) LoggedSet(12, 40)]),
    ]));
  }
  fit.persistNow();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit
      ..resetAllData()
      ..onboarded = true
      ..bodyKnown = true
      ..setUnits('kg');
    setAppLanguage('en');
    fit.profile
      ..sex = 'female'
      ..age = 31
      ..heightCm = 165
      ..weightKg = 80;
  });
  tearDown(() => fit.resetAllData());

  for (final (where, say) in [('the Cycle page', onCyclePage), ('My plan', inMyPlan)]) {
    group('said on $where', () {
      test('fasting asks for the doctor first', () {
        expect(fit.fastNeedsDoctor, isFalse);
        say();
        expect(fit.expecting, isTrue);
        expect(fit.fastNeedsDoctor, isTrue);
      });

      test('a fast that runs ends at once, one allowed by the doctor later goes on', () {
        fit.keepLimits();
        fit.startFast(at: DateTime.now().subtract(const Duration(hours: 3)));
        expect(fit.fasting, isTrue);
        say();
        expect(fit.fasting, isFalse);
        expect(fit.fasts, hasLength(1));
        fit.startFast();
        fit.keepLimits();
        expect(fit.fasting, isTrue);
      });

      test('no calorie cut is suggested, with or without a plan', () {
        fit.setWeightGoal(65);
        final keep = ((10 * 80 + 6.25 * 165 - 5 * 31 - 161) * fit.profile.activity).round();
        expect(fit.suggestedGoals.kcal, keep - 500);
        say();
        expect(fit.mayCutCalories, isFalse);
        expect(fit.suggestedGoals.kcal, keep);
        final input = fit.planInput(goal: PlanGoal.lose);
        expect((input.habitsOnly, input.mayCut, input.options.length), (true, false, 0));
        expect(input.notes, contains(PlanNote.pregnant));
      });

      test('a running diet is no longer pushed', () {
        final p = fit.planInput(goal: PlanGoal.lose, sessions: 3, targetKg: 65, safety: const PlanSafety({}));
        fit.useEnergyPlan(p, option: p.options.where((o) => o.pace == p.recommended).first);
        final cut = fit.activeGoals.kcal;
        expect(fit.effectiveWeightAim, 'lose');
        say();
        expect(fit.effectiveWeightAim, '');
        expect(fit.paceBand, isNull);
        expect(fit.foodRules.mayAimWeight, isFalse);
        expect(fit.weightGoalKg, 0);
        final keep = fit.planInput().maintenance;
        expect(cut, lessThan(keep));
        expect(fit.activeGoals.kcal, greaterThanOrEqualTo(keep.floor()));
        expect(fit.suggestedGoals.kcal, greaterThanOrEqualTo(keep.floor()));
        expect(fit.planReview!.proposes, isFalse);
        expect(fit.foodInsightsAllowed, isFalse);
      });

      test('no body weight goal and no goal offer', () {
        fit.addBodyweight(80);
        fit.setWeightGoal(65);
        lifts();
        expect(fit.weightAimAllowed, isTrue);
        expect(fit.goalViews, isNotEmpty);
        say();
        expect(fit.weightAimAllowed, isFalse);
        expect(fit.goalViews, isEmpty);
        expect(fit.goalOffer, isNull);
      });

      test('hints never add weight', () {
        lifts();
        expect(fit.readinessFor('chest').steadyPlan, isFalse);
        say();
        expect(fit.readinessFor('chest').steadyPlan, isTrue);
        expect(fit.readinessFor('chest').holdsBack, isTrue);
      });

      test('races ask for the doctor', () {
        expect(fit.raceCare, isNot(contains(RaceCare.pregnant)));
        say();
        expect(fit.raceCare, contains(RaceCare.pregnant));
      });

      test('missions stay off', () {
        lifts();
        expect(fit.missionCare, isNot(MissionCare.off));
        say();
        expect(fit.missionCare, MissionCare.off);
      });

      test('the ready score never asks for more than last time, and says why without the word', () {
        fit.sessions.add(LoggedSession(atClock(shiftDays(todayDate(), -3), 12, 0), 2400, [
          LoggedExercise(benchId, 'Bench', 'chest', [LoggedSet(12, 40)]),
        ]));
        fit.persistNow();
        fit.saveSleep(bed: atClock(shiftDays(todayDate(), -1), 23, 0), wake: atClock(todayDate(), 7, 0), quality: 5);
        fit.saveMood(5);
        expect(fit.ready!.level, ReadyLevel.go);
        say();
        final r = fit.ready!;
        expect((r.level, r.number! <= 74), (ReadyLevel.steady, true));
        expect(r.reasons.first.why, ReadyWhy.careful);
        expect(readyReasonText(r.reasons.first), 'No extra weight, because of an answer you gave');
      });
    });
  }

  test('the word stays on the Cycle page and in My plan', () {
    for (final s in [
      t.rcDoctorPregnant,
      t.fastAskPregnant,
      t.rdWhyAnswer,
      hintFactText(benchId, const NextSetAdvice(AdviceKind.same, [], base: 0), (kind: AdviceFactKind.planSteady, a: 0, b: 0)),
    ]) {
      expect(s.toLowerCase(), isNot(anyOf(contains('pregnan'), contains('midwife'), contains('birth'), contains('cycle'))));
      expect(s, contains('an answer you gave'));
    }
  });

  test('My plan names the Cycle page only when the answer came from there', () {
    onCyclePage();
    final a = fit.planInput(safety: const PlanSafety({}));
    expect(planNoteText(a.notes.first, a), contains('Cycle page'));
    expect(fit.planSafety, isNull);
    fit.deleteCycle();
    expect(fit.expecting, isFalse);
    inMyPlan();
    final b = fit.planInput();
    expect(planNoteText(b.notes.first, b), isNot(contains('Cycle page')));
  });

  test('using a plan does not store the Cycle answer in My plan', () {
    onCyclePage();
    fit.useEnergyPlan(fit.planInput(goal: PlanGoal.lose, safety: const PlanSafety({})));
    expect(fit.energyPlan!.habits, isTrue);
    expect(fit.planSafety!.facts, isEmpty);
    fit.setCycleLife(CycleLife.natural);
    expect(fit.expecting, isFalse);
  });

  test('another situation on the Cycle page, or the page off, changes nothing', () {
    for (final life in CycleLife.values.where((l) => l != CycleLife.pregnant)) {
      fit.switchCycleOn(life: life);
      expect(fit.expecting, isFalse, reason: life.name);
    }
    onCyclePage();
    fit.switchCycleOff();
    expect(fit.expecting, isFalse);
  });

  testWidgets('every running goal says a word about the doctor', (tester) async {
    tester.view.physicalSize = const Size(393, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    onCyclePage();
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    openRaceSetup(const RaceChoice.run(RunGoal.faster5k));
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 350));
    }
    expect(find.text(t.rcDoctorPregnant), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
  });
}
