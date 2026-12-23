import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/challenge.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/insights.dart';
import 'package:gymmane/screens/energy_plan_steps.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/glass.dart';
import 'package:gymmane/widgets/ui_kit.dart' show titleCase;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.setLanguage('en');
    fit.gamification = false;
  });

  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  testWidgets('the shopping list shows a new item and its tick at once', (tester) async {
    await tester.pumpWidget(const GymManeApp());
    fit.goNutrition();
    await settle(tester);
    showShoppingSheet(tester.element(find.byType(NutritionScreen)));
    await settle(tester);
    fit.addShopItems('Milk');
    await settle(tester);
    expect(find.text('Milk'), findsOneWidget);
    await tester.ensureVisible(find.text('Milk'));
    await settle(tester);
    await tester.tap(find.text('Milk'));
    await settle(tester);
    expect(fit.shopMine.single.done, isTrue);
    expect(tester.widget<Text>(find.text('Milk')).style?.decoration, TextDecoration.lineThrough);
    await leave(tester);
  });

  testWidgets('a page edge covers the full width without blur', (tester) async {
    addTearDown(() => blurEffects = true);
    for (final on in [true, false]) {
      blurEffects = on;
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Align(alignment: Alignment.topCenter, child: EdgeBlur(key: ValueKey(on), height: 90)),
      ));
      expect(tester.getSize(find.byKey(ValueKey(on))), const Size(800, 90), reason: 'blur $on');
      final shade = find.descendant(of: find.byKey(ValueKey(on)), matching: find.byType(DecoratedBox)).last;
      expect(tester.getSize(shade).width, 800, reason: 'blur $on');
    }
  });

  testWidgets('My plan goes on where the person stopped, health answers are asked again', (tester) async {
    fit.markBodyKnown();
    fit.keepPlanDraft(PlanDraft(
        step: PlanStep.style.name, at: DateTime.now(), goal: PlanGoal.healthy, move: DayMove.light, train: 3));
    fit.loadEnergyPlan(fit.energyPlanJson());
    expect(fit.planDraft?.step, PlanStep.style.name);
    expect('${fit.energyPlanJson()}', isNot(contains('facts')));
    await tester.pumpWidget(const GymManeApp());
    fit.goPlan();
    await settle(tester);
    expect(find.text(t.epStyleVegetarian), findsOneWidget);
    await tester.tap(find.text(t.epStyleVegetarian));
    await settle(tester);
    await tester.tap(find.text(titleCase(t.epNext)));
    await settle(tester);
    expect(find.text(t.epFactNone), findsOneWidget);
    expect(fit.planDraft?.style, EatStyle.vegetarian);
    await leave(tester);
  });

  test('an old draft is forgotten', () {
    final old = PlanDraft(step: 'move', at: DateTime.now().subtract(const Duration(days: 8)), goal: PlanGoal.lose);
    expect(PlanDraft.fromJson(old.toJson()), isNull);
  });

  test('a removed challenge comes back in its place', () {
    final today = todayDate();
    for (final id in ['a', 'b', 'c']) {
      fit.ownChallenges.add(OwnChallenge(
          id: id, metric: OwnMetric.workouts, target: 5, start: today, days: 7));
    }
    final undo = fit.removeChallenge(fit.ownChallenges[1]);
    expect([for (final c in fit.ownChallenges) c.id], ['a', 'c']);
    undo();
    expect([for (final c in fit.ownChallenges) c.id], ['a', 'b', 'c']);
  });

  test('nobody is given a weight they never entered', () {
    expect(fit.weightKnown, isFalse);
    fit.addBodyweight(61);
    expect(fit.weightKnown, isTrue);
  });

  test('lifting notes and food notes do not mix', () {
    const training = {InsightKind.best, InsightKind.stalled, InsightKind.volume};
    for (final k in InsightKind.values) {
      expect(k.training, training.contains(k), reason: k.name);
    }
  });
}
