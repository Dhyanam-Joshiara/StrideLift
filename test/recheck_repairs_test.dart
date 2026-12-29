import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/circuit_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_rulers.dart';
import 'package:gymmane/widgets/exercise_media.dart';
import 'package:gymmane/widgets/home_week.dart';
import 'package:gymmane/widgets/look/ground.dart';
import 'package:gymmane/widgets/look/week_lines.dart';
import 'package:gymmane/widgets/ui_kit.dart' show RoundBtn;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit
      ..resetAllData()
      ..onboarded = true;
    setAppLanguage('en');
  });
  tearDown(() => fit.resetAllData());

  test('a missed plan stays on the week line and is no stop that is done', () {
    fit.setWeekStart(todayDate().weekday == DateTime.monday ? DateTime.saturday : DateTime.monday);
    fit.setSplitDay(shiftDays(todayDate(), -1).weekday, const SplitDay(muscles: ['chest'], sports: ['outdoor-run']));
    final w = homeWeek();
    final day = w.days[w.today - 1];
    expect([for (final l in w.lines) l.id], ['gym', 'run']);
    expect((day.at(0).stop, day.at(1).stop, day.joined), (DayStop.missed, DayStop.missed, false));
    expect(day.said, contains(t.hmLiftMissed));
    expect(day.said, contains(t.hmRunMissed));
  });

  for (final first in [DateTime.monday, DateTime.sunday, DateTime.saturday]) {
    testWidgets('date pickers start on the chosen day $first', (tester) async {
      fit.setWeekStart(first);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      final context = tester.element(find.byType(Scaffold).first);
      expect(MaterialLocalizations.of(context).firstDayOfWeekIndex, first % 7);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 5));
    });
  }

  for (final (age, month) in [(30, 6), (18, 12)]) {
    testWidgets('the year alone is enough for a birthday, $age years ago', (tester) async {
      DateTime? got;
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.light,
          home: Builder(builder: (context) => TextButton(onPressed: () async => got = await askBirthday(context, null), child: const Text('go')))));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      final year = DateTime.now().year - age;
      await tester.enterText(find.byType(TextField), '$year');
      await tester.tap(find.text('Set'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.birthYearOnly));
      await tester.pumpAndSettle();
      expect((got!.year, got!.month <= month), (year, true));
      if (age == 18) expect(got!.isAfter(DateTime(DateTime.now().year - 18, DateTime.now().month, DateTime.now().day - 1)), isTrue);
    });
  }

  test('a date far ahead names its year', () {
    final far = shiftDays(todayDate(), 500), near = shiftDays(todayDate(), 40);
    expect(t.longDate(far), contains('${far.year}'));
    expect(t.longDate(near), isNot(contains('${near.year}')));
  });

  test('a swim reads in metres, a ride in kilometres', () {
    fit.setUnits('kg');
    expect(fit.loggedSetLabel(LoggedSet(0, 0, sec: 1800, km: 0.75), id: 'swim'), contains('750'));
    expect(fit.distanceLabelFor('cycling', 12.5), '12.5 km');
  });

  test('the plates of a set and of the calculator agree', () {
    fit.setUnits('lb');
    final hint = fit.plateHint('Barbell', fit.fromDisplayWeight(93.7))!;
    final total = fit.closestTotal(93.7, fit.defaultBar);
    expect(hint, contains('${total.round()} lb'));
    expect(fit.plateHint('Barbell', fit.fromDisplayWeight(95)), isNot(contains('lb')));
    fit.setUnits('kg');
  });

  test('a new calorie goal clears the old sentence about a low one', () {
    fit
      ..bodyKnown = true
      ..setUnits('kg');
    fit.profile
      ..sex = 'male'
      ..age = 45
      ..heightCm = 170
      ..weightKg = 96;
    fit.limitNotes.add('kcal');
    fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy));
    expect(fit.limitNotes, isEmpty);
    fit.limitNotes.add('kcal');
    fit.setOwnCalories(2200);
    expect(fit.limitNotes, isEmpty);
  });

  testWidgets('with only a mat the circuit list offers only what fits', (tester) async {
    fit.addPlace('Home', equipment: const {'Bodyweight'});
    fit.setActivePlace(fit.places.last.id);
    await tester.pumpWidget(MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () => pickCircuitExercise(context), child: const Text('go'))))));
    await tester.tap(find.text('go'));
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ExerciseMedia), findsWidgets);
    for (final x in tester.widgetList<ExerciseMedia>(find.byType(ExerciseMedia))) {
      expect(fit.fitsHere(x.ex), isTrue, reason: x.ex.name);
    }
    await tester.enterText(find.byType(TextField), 'barbell bench');
    await tester.pump();
    expect(find.text(t.notWithYou(t.equipment('Barbell').toLowerCase())), findsWidgets);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });

  for (final route in ['wellness', 'recovery', 'form', 'split', 'tips', 'routes', 'lifestyle', 'plan']) {
    testWidgets('Back stays in sight after scrolling on $route', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 640)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      fit
        ..bodyKnown = true
        ..setUnits('kg');
      fit.profile
        ..sex = 'female'
        ..age = 63
        ..heightCm = 160
        ..weightKg = 66;
      if (route == 'plan') fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy));
      fit.setTextSize('xlarge');
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      fit.pushRoute(route);
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      await tester.dragFrom(const Offset(160, 420), const Offset(0, -130));
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(fit.route, route);
      final back = find.byWidgetPredicate((w) => w is RoundBtn || w is GroundButton).hitTestable();
      expect(back, findsWidgets);
      await tester.tap(back.last);
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(fit.route, isNot(route));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
    });
  }
}
