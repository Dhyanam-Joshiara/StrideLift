import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    fit.onboarded = true;
    setAppLanguage('en');
  });

  ProgramTemplate plan(String id) => kProgramTemplates.firstWhere((p) => p.id == id);

  test('no ready plan makes two routines with one name, even when added twice', () {
    for (final p in kProgramTemplates) {
      fit.resetAllData();
      fit.applyTemplate(p);
      fit.applyTemplate(p);
      final names = [for (final r in fit.routines) r.name];
      expect(names.toSet().length, names.length, reason: '${p.id}: $names');
    }
  });

  test('upper and lower days are told apart', () {
    fit.applyTemplate(plan('upperlower'));
    expect([for (final r in fit.routines) r.name], ['Upper A', 'Lower A', 'Upper B', 'Lower B']);
  });

  test('StrongLifts is 2 workouts on 3 days', () {
    expect(fit.applyTemplate(plan('stronglifts')), 2);
    expect(fit.weeklyPlan.length, 3);
    expect(fit.weeklyPlan[1], fit.weeklyPlan[5]);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> press(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await settle(tester);
    await tester.tap(f);
    await settle(tester);
  }

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('a plan is shown first, then added, and can be undone at ${size.width}', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final mine = fit.createRoutine('My own');
      fit.weeklyPlan[2] = mine;
      fit.goRoutines();
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      await press(tester, find.text(t.templates));
      await press(tester, find.text('StrongLifts 5×5'));
      expect(fit.routines.length, 1, reason: 'a tap only looks inside');
      expect(find.text(t.planShape(2, 3)), findsWidgets);
      expect(find.textContaining('Workout A'), findsOneWidget);
      expect(find.textContaining('Barbell'), findsWidgets);
      expect(tester.takeException(), isNull);
      await press(tester, find.text(t.planAdd));
      expect(find.text(t.easyPlanTitle), findsOneWidget, reason: 'a new person is asked about barbells');
      expect(fit.routines.length, 1);
      await press(tester, find.text(t.easyPlanYes));
      if (find.text(t.weekUseNew).evaluate().isNotEmpty) await press(tester, find.text(t.weekUseNew));
      expect(fit.routines.length, 3);
      expect(fit.weeklyPlan.length, 3);
      for (final r in fit.routines.skip(1)) {
        for (final id in r.exerciseIds) {
          expect(fit.exerciseById(id)!.equipment, isNot('Barbell'));
        }
      }
      await tester.tap(find.text(t.undo));
      await settle(tester);
      expect([for (final r in fit.routines) r.name], ['My own']);
      expect(fit.weeklyPlan, {2: mine});
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    });
  }
}
