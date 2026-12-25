import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/profile.dart';
import 'package:gymmane/screens/onboarding_screen.dart';
import 'package:gymmane/screens/progress_screen.dart';
import 'package:gymmane/screens/home_screen.dart';
import 'package:gymmane/screens/log_sport_sheet.dart';
import 'package:gymmane/screens/settings_screen.dart';
import 'package:gymmane/screens/tool_detail_screen.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/screens/run_plan_screen.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/weight_check.dart';
import 'package:gymmane/widgets/rolling_text.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/widgets/ready_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  void night(double hours, {int? quality, List<String> tags = const []}) {
    final wake = todayDate().add(const Duration(hours: 7));
    fit.saveSleep(bed: wake.subtract(Duration(minutes: (hours * 60).round())), wake: wake, quality: quality, tags: tags);
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  String card() => [for (final r in fit.ready!.reasons) readyReasonText(r)].join(' · ');

  group('sleep advice', () {
    test('an awful night is never praised, whatever the hours', () {
      night(8, quality: 1, tags: const ['woke']);
      expect(card(), isNot(contains('Slept well')));
      expect(card(), contains(t.rdWhyRough));
      expect(fit.ready!.level, ReadyLevel.steady);
      expect(fit.readinessFor('chest').tiring, isNotEmpty);
      expect(fit.readinessFor('chest').fine.map((f) => f.kind.name), isNot(contains('sleptFine')));
    });

    test('praise needs enough hours and a rating of okay or better', () {
      night(8, quality: 3);
      expect(card(), contains('Slept well'));
    });

    test('without a rating only the hours are said', () {
      night(7 + 50 / 60);
      expect(card(), isNot(contains('Slept well')));
      expect(card(), contains('7h 50m of sleep'));
      expect(fit.ready!.level, ReadyLevel.go);
    });

    test('a night with waking is not praised', () {
      night(8, quality: 4, tags: const ['woke']);
      expect(card(), isNot(contains('Slept well')));
      expect(card(), contains('not a calm night'));
    });
  });

  testWidgets('the advice card follows a new mood at once', (tester) async {
    fit.saveMood(2);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: _Held())));
    expect(find.textContaining(t.rdWhyLow), findsOneWidget);
    fit.saveMood(5);
    await tester.pump();
    expect(find.textContaining(t.rdWhyLow), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  group('running plan', () {
    final monday = DateTime(2026, 12, 21);
    PlannedRun run(RunKind kind, int minutes) => PlannedRun(kind, [RunStep(RunStepKind.work, sec: minutes * 60)]);
    final planned = [
      (day: addDays(monday, 1), run: run(RunKind.easy, 30)),
      (day: addDays(monday, 3), run: run(RunKind.easy, 30)),
      (day: addDays(monday, 6), run: run(RunKind.long, 60)),
    ];
    ({DateTime day, int minutes, String run}) did(int d, int min) => (day: addDays(monday, d), minutes: min, run: '$d');

    test('a run counts for its day, or one day beside it when that day has no run', () {
      expect(matchRuns(planned, [did(1, 30)]), ['1', null, null]);
      expect(matchRuns(planned, [did(4, 30)]), [null, '4', null]);
      expect(matchRuns(planned, [did(5, 60)]), [null, null, '5']);
      expect(matchRuns(planned, [did(7, 60)]), [null, null, '7']);
      expect(matchRuns(planned, [did(5, 20)]), [null, null, null], reason: 'far too short to replace the long run');
    });

    test('a run two days away does not tick a day', () {
      expect(matchRuns(planned.sublist(1), [did(1, 30)]), [null, null]);
      expect(matchRuns(planned, [did(1, 30), did(4, 30), did(8, 30)]), ['1', '4', null]);
    });

    testWidgets('a run the day before says which day it was done', (tester) async {
      tester.view.physicalSize = const Size(640, 1280);
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final today = todayDate();
      final next = shiftDays(today, 1);
      final days = [next.weekday, shiftDays(today, 3).weekday, shiftDays(today, 5).weekday]..sort();
      fit.startRunProgram(RunPlan(goal: RunGoal.tenK, days: days, from: today));
      fit.logActivity('outdoor-run', end: atClock(today, 23, 0), sec: 2400, km: 5);
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: RunPlanScreen())));
      await tester.pump(const Duration(seconds: 1));
      if (runMonday(next) == runMonday(today)) {
        expect(find.text(t.rpDoneOn(t.weekday(today.weekday))), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('a person who skipped the start', () {
    test('nothing is known and nothing is made up', () {
      expect(fit.bodyKnown, isFalse);
      expect(fit.weightKnown, isFalse);
      expect(fit.lacks('sex') && fit.lacks('age') && fit.lacks('height') && fit.lacks('weight'), isTrue);
      fit.updateProfile(sex: 'female');
      expect(fit.foodGoalKnown, isFalse, reason: 'a goal needs all four facts');
      expect(fit.lacks('age'), isTrue);
      expect(fit.bodyweightKgOn(todayDate()), 0);
    });

    test('what is given stays known after a restart, and old people keep theirs', () {
      fit.updateProfile(heightDelta: -15);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect((fit.lacks('height'), fit.lacks('age')), (false, true));
      final old = fit.toJson()..remove('bodyKnown');
      (old['profile'] as Map).remove('open');
      fit.resetAllData();
      fit.tryApplyBackup(old);
      expect(fit.bodyKnown, isTrue);
      expect(fit.profile.heightCm, 160);
    });

    test('facts given one by one bring the food goal in the end', () {
      fit.updateProfile(sex: 'female', ageDelta: 0, heightDelta: 0);
      expect(fit.foodGoalKnown, isFalse);
      fit.addBodyweight(60);
      expect(fit.bodyKnown, isTrue);
      expect(fit.foodGoalKnown, isTrue);
    });

    testWidgets('the profile says Not set and offers to fill it in', (tester) async {
      tester.view.physicalSize = const Size(640, 1280);
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () => showProfileSheet(context), child: const Text('open'))))));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text(t.notSetYet), findsNWidgets(4));
      for (final made in ['28', '175 cm', '75 kg', kDefaultName]) {
        expect(find.widgetWithText(TextField, made), made == kDefaultName ? findsOneWidget : findsNothing);
        if (made != kDefaultName) expect(find.text(made), findsNothing);
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('a body weight that cannot be', () {
    test('is not stored', () {
      for (final kg in [9999999.0, 351.0, 10.0]) {
        fit.addBodyweight(kg);
      }
      expect(fit.bodyweight, isEmpty);
      fit.addBodyweight(25);
      fit.addBodyweight(350);
      expect(fit.bodyweight, hasLength(2));
      fit.setWeightGoal(9999999);
      expect(fit.weightGoalKg, 0);
    });

    testWidgets('is refused with a kind message', (tester) async {
      double? kept = -1;
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () async => kept = await checkedWeight(context, 9999999, weighIn: true), child: const Text('go'))))));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      expect(find.textContaining('between 25 kg and 350 kg'), findsOneWidget);
      expect(find.text(t.wrongKeep), findsNothing);
      await tester.tap(find.text(t.wrongFix));
      await tester.pumpAndSettle();
      expect(kept, isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('no weekly goal yet', () {
    test('a new person has none, an old one keeps theirs', () {
      expect(fit.hasWeeklyGoal, isFalse);
      expect(fit.profile.weeklyGoal, 0);
      expect(Profile.fromJson({}).weeklyGoal, 4);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.hasWeeklyGoal, isFalse);
    });

    testWidgets('the start asks without an answer filled in', (tester) async {
      tester.view.physicalSize = const Size(720, 1560);
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.onboarded = false;
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const OnboardingScreen()));
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 250));
        }
      }
      await settle();
      for (var i = 0; i < 8 && find.text(t.onbGoalTitle).evaluate().isEmpty; i++) {
        await tester.tap(find.byType(GoButton).last);
        await settle();
      }
      expect(find.text(t.onbGoalTitle), findsOneWidget);
      await tester.tap(find.byType(GoButton).last);
      await settle();
      expect(find.text(t.onbGoalTitle), findsOneWidget, reason: 'Next waits for a choice');
      await tester.tap(find.text('3').last);
      await settle();
      expect(fit.profile.weeklyGoal, 3);
      await tester.tap(find.byType(GoButton).last);
      await settle();
      expect(find.text(t.onbGoalTitle), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });

    testWidgets('Home, Progress and the streak do not invent one', (tester) async {
      tester.view.physicalSize = const Size(640, 1280);
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      fit.sessions.add(LoggedSession(DateTime.now(), 1200, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)])]));
      for (final screen in [const HomeScreen(), const ProgressScreen()]) {
        await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: screen)));
        await tester.pump(const Duration(seconds: 1));
        expect(find.textContaining('/4'), findsNothing);
        expect(find.textContaining('of 4'), findsNothing);
        expect(tester.takeException(), isNull);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  testWidgets('a calculator asks before it answers for an unknown person', (tester) async {
    tester.view.physicalSize = const Size(640, 1280);
    tester.view.devicePixelRatio = 2;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    fit.activeToolId = 'bmi';
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: ListenableBuilder(listenable: fit, builder: (_, _) => ToolDetailScreen()))));
    expect(find.text('?'), findsOneWidget);
    expect(find.textContaining('175'), findsNothing);
    expect(find.text(t.notSetYet), findsNWidgets(2));
    for (final typed in ['160', '60']) {
      await tester.tap(find.text(t.notSetYet).first);
      for (var n = 0; n < 8; n++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
      await tester.enterText(find.byType(TextField).last, typed);
      await tester.tap(find.text(t.set));
      for (var n = 0; n < 8; n++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
    }
    expect(find.text('?'), findsNothing);
    expect(find.text('23.4'), findsOneWidget);
    expect(fit.lacks('height'), isTrue, reason: 'a calculator does not write the profile');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  group('typing the time of a run', () {
    Finder shows(String v) => find.byWidgetPredicate((w) => w is RollingText && w.text == v);

    Future<void> open(WidgetTester tester, Size size) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (context) => TextButton(onPressed: () => showLogSportSheet(context), child: const Text('open'))))));
      await tester.tap(find.text('open'));
      await settle(tester);
    }

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('32:40 can be entered at ${size.width}', (tester) async {
        await open(tester, size);
        await tester.ensureVisible(find.text(t.runLogSave));
        await tester.tap(find.text(t.runLogSave));
        await settle(tester);
        expect(fit.sessions, isEmpty, reason: 'no sport is chosen for them');
        await tester.ensureVisible(find.text(t.catalogName('outdoor-run', fit.exerciseById('outdoor-run')!.name)));
        await tester.tap(find.text(t.catalogName('outdoor-run', fit.exerciseById('outdoor-run')!.name)));
        await settle(tester);
        await tester.ensureVisible(shows(t.wellHours(1, 0)));
        await tester.tap(shows(t.wellHours(1, 0)));
        await settle(tester);
        final boxes = find.byType(TextField);
        await tester.enterText(boxes.at(boxes.evaluate().length - 3), '0');
        await tester.enterText(boxes.at(boxes.evaluate().length - 2), '32');
        await tester.enterText(boxes.at(boxes.evaluate().length - 1), '40');
        await tester.tap(find.text(t.set));
        await settle(tester);
        expect(shows('32:40'), findsOneWidget);
        await tester.ensureVisible(find.text('+'));
        await tester.tap(find.text('+'));
        await settle(tester);
        expect(shows('33:40'), findsOneWidget);
        await tester.tap(find.text('–'));
        await settle(tester);
        final hold = await tester.startGesture(tester.getCenter(find.text('+')));
        await tester.pump(const Duration(seconds: 2));
        await hold.up();
        await settle(tester);
        expect(shows('32:40'), findsNothing);
        await tester.tap(find.text('–'));
        await settle(tester);
        await tester.ensureVisible(find.text(t.runLogSave));
        await tester.tap(find.text(t.runLogSave));
        await settle(tester);
        expect(fit.sessions.single.exercises.single.sets.single.sec! % 60, 40);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });
    }

    testWidgets('the sport used last is chosen', (tester) async {
      fit.logActivity('yoga', end: DateTime.now(), sec: 1800);
      await open(tester, const Size(360, 780));
      await tester.ensureVisible(find.text(t.runLogSave));
      await tester.tap(find.text(t.runLogSave));
      await settle(tester);
      expect([for (final x in fit.sessions) x.exercises.single.id], ['yoga', 'yoga']);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });

  group('medals', () {
    test('finishing the start earns quiet medals only', () {
      fit.gamification = true;
      fit.onboarded = false;
      fit.updateProfile(weightDelta: -10);
      fit.addBodyweight(65);
      fit.completeOnboarding();
      expect(fit.awardCount, greaterThan(0));
      expect(fit.pendingAwards, isEmpty);
      expect(fit.nextCelebration, isNull);
      expect(fit.partyDue, isFalse);
    });

    test('nothing is praised before something was done', () {
      fit.gamification = true;
      fit.refreshAwards();
      expect(fit.pendingAwards, isEmpty);
      fit.logActivity('yoga', end: DateTime.now(), sec: 1800);
      expect(fit.pendingAwards, isNotEmpty);
      expect(fit.partyDue, isTrue);
    });

    test('a medal from days ago does not fill the screen', () {
      fit.gamification = true;
      fit.pendingAwards.add(AwardId.firstWorkout);
      fit.awards[AwardId.firstWorkout.name] = DateTime.now().subtract(const Duration(days: 3));
      expect(fit.partyDue, isFalse);
      expect(fit.nextCelebration, AwardId.firstWorkout, reason: 'it is still told in a small message');
    });
  });

  group('plain words', () {
    test('small totals are said in kilos and set lines carry the unit', () {
      expect(fit.volumeLabel(700), '700 kg');
      expect(fit.volumeLabel(1500), '1.5 t');
      expect(fit.loggedSetLabel(LoggedSet(12, 10), unit: true), '10 kg × 12');
      expect(fit.loggedSetLabel(LoggedSet(12, 10)), '10×12');
    });

    test('training time is counted in hours', () {
      for (var i = 0; i < 152; i++) {
        fit.sessions.add(LoggedSession(shiftDays(DateTime.now(), -i), 3600, const []));
      }
      expect(fit.trainedSpan, ('152', t.unitHours));
    });

    test('one word for one thing, and an honest food page', () {
      expect(t.volume, 'TOTAL LIFTED');
      expect(t.trendVolume, 'Total lifted');
      final about = [t.nutritionAboutSub, t.nutritionAboutWhat, t.nutritionAboutScanTitle, t.nutritionAboutScan, t.nutritionAboutBeta].join(' ');
      for (final old in ['ever', 'gym app first', 'GitHub']) {
        expect(about.toLowerCase().split(RegExp(r'[^a-z ]')).join(), isNot(contains(' ${old.toLowerCase()} ')));
      }
      expect(t.exportBackup, 'Save a backup file');
      expect(t.finishHeadline(prs: 0, streak: 0, goalHit: false, first: true), 'Your first workout is done');
    });
  });
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) => const ReadyCard();
}
