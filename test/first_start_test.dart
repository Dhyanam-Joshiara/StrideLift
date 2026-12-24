import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/movements.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/start_sheet.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/easy_plan_ask.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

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
    fit.goHome();
  });

  void lifted(int n) {
    for (var i = 1; i <= n; i++) {
      fit.sessions.insert(0, LoggedSession(DateTime.now().subtract(Duration(days: 3 * i)), 1800, [
        LoggedExercise(bench, 'Bench', 'chest', [LoggedSet(8, 20)]),
      ]));
    }
  }

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> open(WidgetTester tester, Size size, double scale) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    if (fit.session != null) fit.saveAndExit();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(360, 780), 1.3), (Size(393, 852), 1.0)]) {
    testWidgets('Home, the start window and the workout are the same at ${size.width.round()}', (tester) async {
      fit.trained = 'never';
      await open(tester, size, scale);
      expect(find.text(t.heroFirst), findsWidgets);
      expect(find.text(t.heroFirstMoves(5)), findsOneWidget);
      expect(find.text(sentenceCase(fit.suggestedFocus.title)), findsNothing);
      await tester.tap(find.widgetWithText(PrimaryButton, titleCase(t.startWorkout)).evaluate().isEmpty
          ? find.widgetWithText(PrimaryButton, t.startWorkout)
          : find.widgetWithText(PrimaryButton, titleCase(t.startWorkout)));
      await settle(tester);
      expect(fit.trainKind, 'first');
      expect(fit.pickSeed.toList(), fit.firstMoveIds);
      fit.closeTrain();
      await settle(tester);
      final page = tester.element(find.byType(Scaffold).first);
      showStartSheet(page);
      await settle(tester);
      await tester.tap(find.descendant(of: find.byType(StartSheet), matching: find.text(t.heroFirst)));
      await settle(tester);
      expect(fit.trainKind, 'first');
      fit.closeTrain();
      await settle(tester);
      showAddSheet(tester.element(find.byType(Scaffold).first));
      await settle(tester);
      expect(find.descendant(of: find.byType(AddSheet), matching: find.textContaining(t.heroFirst)), findsOneWidget);
      await close(tester);
    });
  }

  testWidgets('the normal suggestions are one tap away', (tester) async {
    fit.trained = 'never';
    await open(tester, const Size(393, 852), 1);
    await tester.ensureVisible(find.text(t.heroNormal));
    await tester.tap(find.text(t.heroNormal));
    await settle(tester);
    expect(fit.trainStep, 'review');
    expect(fit.trainKind, isNull);
    expect(fit.selectedMuscles, fit.suggestedFocus.muscles);
    await close(tester);
  });

  test('muscles you choose yourself are what opens, also as a beginner', () {
    fit.trained = 'never';
    fit.startMuscles(const ['back']);
    expect(fit.trainKind, isNull);
    expect(fit.pickSeed.map((id) => fit.exerciseById(id)!.primary), contains('back'));
    fit.closeTrain();
    fit.startSuggested();
    expect(fit.trainKind, 'first');
    fit.closeTrain();
    lifted(3);
    fit.startSuggested();
    expect(fit.trainKind, isNull);
  });

  group('ready-made plans for beginners', () {
    for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(360, 780), 1.3)]) {
      testWidgets('asked in one window, yes is the big button at ${size.width.round()}', (tester) async {
        await open(tester, size, scale);
        final plan = kProgramTemplates.firstWhere((p) => p.id == 'stronglifts');
        final page = tester.element(find.byType(Scaffold).first);
        bool? answer;
        askEasyPlan(page, plan).then((v) => answer = v);
        await settle(tester);
        expect(find.widgetWithText(PrimaryButton, t.easyPlanYes), findsOneWidget);
        await tester.tap(find.text(t.easyPlanYes));
        await settle(tester);
        expect(answer, isTrue);
        askEasyPlan(page, kProgramTemplates.firstWhere((p) => p.id == 'home')).then((v) => answer = v);
        await settle(tester);
        expect(answer, isFalse, reason: 'no barbell in it, nothing to ask');
        for (final prepare in [() => fit.trained = 'regular', () => lifted(3)]) {
          fit.trained = null;
          answer = null;
          prepare();
          askEasyPlan(page, plan).then((v) => answer = v);
          await settle(tester);
          expect(answer, isFalse);
        }
        await close(tester);
      });
    }


    Set<String> gear() => {for (final r in fit.routines) for (final s in r.exerciseIds) fit.exerciseById(slotExercise(s))!.equipment};

    for (final plan in kProgramTemplates) {
      test('${plan.name}: no barbell, the same movements', () {
        final asks = fit.barbellsIn(plan);
        fit.applyTemplate(plan);
        final before = [for (final r in fit.routines) [for (final s in r.exerciseIds) fit.exerciseById(slotExercise(s))!]];
        expect(gear().contains('Barbell'), asks > 0);
        for (final r in [...fit.routines]) {
          fit.deleteRoutine(r.id);
        }
        fit.applyTemplate(plan, easy: true);
        final after = [for (final r in fit.routines) [for (final s in r.exerciseIds) fit.exerciseById(slotExercise(s))!]];
        expect(gear(), isNot(contains('Barbell')));
        expect(after.length, before.length);
        for (final (d, day) in before.indexed) {
          expect(after[d].length, day.length, reason: '${plan.name}: ${[for (final e in after[d]) e.name]}');
          for (final (i, e) in day.indexed) {
            if (e.equipment != 'Barbell') {
              expect(after[d][i].id, e.id);
            } else {
              expect(movementOf(after[d][i]).id, movementOf(e).id, reason: '${e.name} -> ${after[d][i].name}');
              expect(after[d][i].primary, e.primary, reason: '${e.name} -> ${after[d][i].name}');
            }
          }
        }
      });
    }
  });
}
