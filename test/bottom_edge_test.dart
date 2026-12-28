import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bar = 48.0;
const routes = [
  'home', 'nutrition', 'progress', 'settings', 'exercises', 'exercise-detail', 'tools', 'tools-detail', 'preferences', 'preferences/general',
  'preferences/training', 'preferences/reminders', 'preferences/data', 'moments', 'awards', 'challenges', 'passes', 'about', 'routines', 'ai-plan',
  'measures', 'places', 'timeline', 'compare', 'notes', 'history', 'workout', 'recovery', 'routes', 'run', 'races', 'split', 'form', 'plan',
  'wellness', 'evening', 'cycle', 'lifestyle', 'health', 'tips',
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit
      ..resetAllData()
      ..onboarded = true
      ..bodyKnown = true
      ..setUnits('kg');
    setAppLanguage('en');
    fit.profile
      ..sex = 'male'
      ..age = 30
      ..heightCm = 175
      ..weightKg = 75;
    Guide.instance.skipAllTours();
    final ids = [for (final e in fit.allExercises) if (e.equipment == 'Barbell') e.id].take(6).toList();
    fit.sessions.add(LoggedSession(atClock(todayDate(), 9, 0), 3600, [
      for (final id in ids) LoggedExercise(id, fit.exerciseById(id)!.name, 'chest', [for (var i = 0; i < 3; i++) LoggedSet(12, 20)]),
      LoggedExercise('badminton', 'Badminton', 'cardio', [LoggedSet(0, 0, sec: 1800)]),
    ]));
    fit.useEnergyPlan(fit.planInput(goal: PlanGoal.healthy));
    fit.persistNow();
    fit.pendingAwards.clear();
  });
  tearDown(() => fit.resetAllData());

  testWidgets('room for the buttons of the phone is kept once, not twice', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1
      ..padding = const FakeViewPadding(top: 28, bottom: bar)
      ..viewPadding = const FakeViewPadding(top: 28, bottom: bar);
    addTearDown(tester.view.reset);
    fit
      ..saveSleep(bed: todayDate().subtract(const Duration(hours: 1)), wake: atClock(todayDate(), 7, 0))
      ..saveMood(4);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
    fit.goWellness();
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    final done = tester.getRect(find.widgetWithText(GoButton, 'Done'));
    expect(852 - bar - done.bottom, inInclusiveRange(8, 24));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
  });

  for (final (w, h) in const [(393.0, 852.0), (320.0, 640.0)]) {
    for (final route in routes) {
      testWidgets('$route keeps its last line above the buttons of the phone at $w', (tester) async {
        tester.view
          ..physicalSize = Size(w, h)
          ..devicePixelRatio = 1
          ..padding = const FakeViewPadding(top: 28, bottom: bar)
          ..viewPadding = const FakeViewPadding(top: 28, bottom: bar);
        addTearDown(tester.view.reset);
        await tester.pumpWidget(const GymManeApp());
        await tester.pump(const Duration(seconds: 1));
        switch (route) {
          case 'home': fit.goHome();
          case 'nutrition': fit.goNutrition();
          case 'progress': fit.goProgress();
          case 'settings': fit.goSettings();
          case 'exercises': fit.goExercises();
          case 'exercise-detail': fit.openExercise(fit.sessions.last.exercises.first.id);
          case 'workout': fit.openWorkout(fit.sessions.last);
          case 'tools-detail': fit.openTool('plate');
          default: fit.pushRoute(route);
        }
        for (var i = 0; i < 8; i++) {
          fit.pendingAwards.clear();
          await tester.pump(const Duration(milliseconds: 200));
        }
        final long = [
          for (final s in tester.stateList<ScrollableState>(find.byType(Scrollable)))
            if (s.position.axis == Axis.vertical && s.position.hasContentDimensions && s.context.size!.height > h * 0.4) s,
        ];
        for (final s in long) {
          for (var i = 0; i < 6 && s.position.pixels < s.position.maxScrollExtent; i++) {
            s.position.jumpTo(s.position.maxScrollExtent);
            await tester.pump(const Duration(milliseconds: 200));
          }
        }
        await tester.pump(const Duration(milliseconds: 600));
        final low = <String>[];
        for (final e in find.byType(RichText).evaluate()) {
          final box = e.renderObject! as RenderParagraph;
          final text = box.text.toPlainText().trim();
          if (text.isEmpty || !box.hasSize) continue;
          final r = box.localToGlobal(Offset.zero) & box.size;
          if (r.bottom <= h - bar + 0.5 || r.top >= h || r.right <= 0 || r.left >= w) continue;
          low.add('"$text" at ${r.bottom.round()}');
        }
        expect(low, isEmpty);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 6));
        while (tester.takeException() != null) {}
      });
    }
  }
}
