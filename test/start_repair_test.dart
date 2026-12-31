import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/circuit.dart';
import 'package:gymmane/models/exercise.dart' show exerciseName;
import 'package:gymmane/models/place.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/onboarding_screen.dart';
import 'package:gymmane/screens/session_screen.dart';
import 'package:gymmane/screens/split_screen.dart' show PickChip;
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_rulers.dart';
import 'package:gymmane/widgets/home_next.dart';
import 'package:gymmane/widgets/log_sheet.dart' show LogTile;
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/ui_kit.dart' show sentenceCase;
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession did(String id, int ago) => LoggedSession(DateTime.now().subtract(Duration(days: ago)), 1800, [
      LoggedExercise(id, id, 'back', [LoggedSet(5, 0)]),
    ]);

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
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  void at(Set<String> gear) => fit.setActivePlace(fit.addPlace('Home', equipment: gear));

  group('what an exercise needs', () {
    test('only a mat: no plan asks for a bar, dip bars or a bench, and none says bodyweight', () {
      at(const {});
      for (final plan in kProgramTemplates) {
        final moves = [for (final w in fit.templateWorkouts(plan)) ...w.moves.map((m) => m.$1)];
        expect(moves, isNotEmpty, reason: plan.name);
        expect(fit.gearFor(moves), isEmpty, reason: '${plan.name}: ${moves.map((e) => e.name)}');
      }
    });

    test('only a mat: suggestions and first moves need nothing', () {
      at(const {});
      for (final m in kFilterMuscles) {
        expect(fit.gearFor(fit.getFilteredExercises([m])), isEmpty, reason: m);
      }
      expect(fit.firstMoveIds, hasLength(5));
      expect(fit.sessionSuggestions(), isNotEmpty);
    });

    test('a strength move is never swapped for a stretch', () {
      for (final gear in const [<String>{}, {'Dumbbell'}, {'Band'}, {'Kettlebell', kPullUpBar}]) {
        fit.resetAllData();
        at(gear);
        for (final plan in kProgramTemplates) {
          for (final w in fit.templateWorkouts(plan)) {
            for (final (ex, _) in w.moves) {
              expect(fit.countsForMuscles(ex.id), isTrue, reason: '$gear ${plan.name}: ${ex.name}');
            }
          }
        }
      }
      at(const {});
      final hinge = fit.allExercises.firstWhere((e) => e.name == 'Barbell Romanian Deadlift');
      expect(fit.alternativesHere(hinge, 1).single.name, 'Bodyweight Romanian Deadlift');
      expect(fit.swapOptions(hinge.id, n: 5).map(fit.sameWorkKind), everyElement('strength'));
    });

    test('moves with nothing in their place are named, not kept', () {
      at(const {});
      final plan = kProgramTemplates.firstWhere((p) => p.id == 'ppl');
      expect(fit.templateLeftOut(plan).map((e) => e.name), ['Barbell Curl']);
    });

    test('a ticked bar brings the pull-ups back', () {
      at(const {kPullUpBar});
      final plan = kProgramTemplates.firstWhere((p) => p.id == 'home');
      final names = {for (final w in fit.templateWorkouts(plan)) for (final m in w.moves) m.$1.name};
      expect(names, containsAll(['Pull-up', 'Chin-up', 'Split Squat']));
      expect(names, isNot(contains('Bench Dip')));
      expect(fit.gearMissing(fit.exerciseById('RrLske5')!), kBench);
    });

    test('people from before keep what they train', () {
      GymPlace old() => GymPlace.fromJson(const {'id': 'x', 'n': 'Home', 'e': ['Bodyweight', 'Dumbbell']});
      fit.places.add(old());
      fit.activePlaceId = 'x';
      final pull = fit.exerciseById('lBDjFxJ')!;
      expect(fit.fitsHere(pull), isFalse);
      expect(fit.fitsHere(fit.exerciseById('SpYC0Kp')!), isTrue, reason: 'a bench was never asked');
      fit.sessions.add(did('T2mxWqc', 3));
      expect(fit.fitsHere(pull), isTrue);
      fit.togglePlaceGear('x', kPullUpBar);
      expect(fit.fitsHere(pull), isFalse, reason: 'their own word counts more');
      final back = GymPlace.fromJson(jsonDecode(jsonEncode(fit.places.single.toJson())) as Map<String, dynamic>);
      expect(back.fixtures, fit.places.single.fixtures);
      fit.places
        ..clear()
        ..add(GymPlace.fromJson(const {'id': 'x', 'n': 'Gym', 'e': ['Machine']}));
      expect(fit.fixturesOf(fit.places.single), kFixtures.toSet());
    });
  });

  testWidgets('a saved circuit is in the list at once', (tester) async {
    fit.goRoutines();
    await open(tester, const Size(393, 1800), 1);
    fit.saveCircuit(Circuit('c1', 'Morning floor', rounds: 2, steps: [CircuitStep('plank-hold')]));
    await settle(tester);
    expect(find.text('Morning floor'), findsOneWidget);
    await close(tester);
  });

  for (final (size, scale) in const [(Size(393, 852), 1.0), (Size(320, 640), 1.6)]) {
    testWidgets('setting up without equipment and without a number of days, ${size.width.round()}', (tester) async {
      final handle = tester.ensureSemantics();
      fit.onboarded = false;
      Store.instance.setNote('onboarding', jsonEncode({'at': 6}));
      await open(tester, size, scale);
      expect(find.byType(OnboardingScreen), findsOneWidget);
      for (var n = 1; n <= 7; n++) {
        final box = tester.getSize(find.bySemanticsLabel(t.perWeek(n)));
        expect(box.width, greaterThanOrEqualTo(44));
        expect(box.height, greaterThanOrEqualTo(44));
      }
      GoButton next() => tester.widget<GoButton>(find.byType(GoButton).last);
      expect(next().onTap, isNull);
      await tester.ensureVisible(find.text(t.onbGoalLater));
      await tester.tap(find.text(t.onbGoalLater));
      await settle(tester);
      expect(next().onTap, isNotNull);
      next().onTap!();
      await settle(tester);
      await tester.ensureVisible(find.text(t.placeHome));
      await settle(tester, 2);
      await tester.tap(find.text(t.placeHome));
      await settle(tester);
      final on = [for (final c in tester.widgetList<PickChip>(find.byType(PickChip))) if (c.on) c.label];
      expect(on, [t.onbNoGear]);
      await tester.ensureVisible(find.text(t.equipPullUpBar));
      await settle(tester, 2);
      await tester.tap(find.text(t.equipPullUpBar));
      await settle(tester);
      expect(
          tester.getSemantics(find.widgetWithText(PickChip, t.equipPullUpBar)), isSemantics(isSelected: true, isButton: true));
      next().onTap!();
      await settle(tester);
      expect(fit.onboarded, isFalse);
      expect(find.text(t.onbSafeTitle), findsOneWidget);
      await tester.tap(find.text(t.partNotNow));
      await settle(tester);
      expect(fit.onboarded, isTrue);
      expect(fit.hasWeeklyGoal, isFalse);
      expect(fit.activePlace!.equipment, {'Bodyweight'});
      expect(fit.activePlace!.fixtures, {kPullUpBar});
      handle.dispose();
      await close(tester);
    });
  }

  testWidgets('the year of birth can be typed', (tester) async {
    await open(tester, const Size(320, 640), 1.6);
    DateTime? got;
    askBirthday(tester.element(find.byType(Scaffold).first), null).then((v) => got = v);
    await settle(tester);
    await tester.enterText(find.byType(TextField), '1963');
    await tester.tap(find.text(t.set));
    await settle(tester);
    expect(find.textContaining('1963'), findsWidgets);
    await tester.tap(find.text('OK'));
    await settle(tester);
    expect(got?.year, 1963);
    await close(tester);
  });

  testWidgets('a ruler speaks its value and moves one step at a time', (tester) async {
    final handle = tester.ensureSemantics();
    await open(tester, const Size(393, 852), 1);
    askHeight(tester.element(find.byType(Scaffold).first), 165);
    await settle(tester);
    final ruler = find.bySemanticsLabel(sentenceCase(t.heightLabel)).last;
    expect(tester.getSemantics(ruler),
        isSemantics(isSlider: true, value: '165 cm', increasedValue: '166 cm', decreasedValue: '164 cm', hasIncreaseAction: true));
    tester.semantics.increase(find.semantics.byValue('165 cm'));
    await settle(tester);
    expect(find.semantics.byValue('166 cm'), findsOne);
    expect(find.bySemanticsLabel(t.typeNumber), findsOneWidget);
    handle.dispose();
    await close(tester);
  });

  testWidgets('adding an exercise offers some before you type, with named pictures', (tester) async {
    final handle = tester.ensureSemantics();
    fit.startMuscles(const ['chest']);
    fit.startSession();
    await open(tester, const Size(393, 852), 1);
    showAddToSessionSheet(tester.element(find.byType(Scaffold).first));
    await settle(tester);
    expect(find.text(t.noMatches), findsNothing);
    expect(find.bySemanticsLabel(t.a11yHowTo(exerciseName(fit.sessionSuggestions().first))), findsWidgets);
    fit.discardSession();
    handle.dispose();
    await close(tester);
  });

  for (var n = 1; n <= 7; n++) {
    testWidgets('$n quick tiles fit on a small phone with large text', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final names = ['Sleep', 'Mood', 'Weight', 'Sport', 'Food', 'Water', 'Something long'].take(n).toList();
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.light,
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 1.6,
          maxScaleFactor: 1.6,
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: HomeQuickRow(tiles: [for (final x in names) LogTile(Icons.add, x, () {})]),
            ),
          ),
        ),
      ));
      expect(tester.takeException(), isNull);
      for (final x in names) {
        expect(find.text(x), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('sleep and mood are offered once on Home', (tester) async {
    fit.sessions.add(did('T2mxWqc', 1));
    for (var i = 1; i < 4; i++) {
      final wake = atClock(shiftDays(todayDate(), -i), 7, 0);
      fit.saveSleep(bed: wake.subtract(const Duration(hours: 7)), wake: wake, quality: 4);
    }
    fit.soreClock = () => atClock(todayDate(), 9, 0);
    addTearDown(() => fit.soreClock = DateTime.now);
    await open(tester, const Size(320, 640), 1.6);
    expect(find.descendant(of: find.byType(HomeNextCard), matching: find.text(t.hmSlept)), findsOneWidget);
    expect(find.descendant(of: find.byType(HomeQuickRow), matching: find.text(t.wellSleep)), findsNothing);
    await close(tester);
  });
}
