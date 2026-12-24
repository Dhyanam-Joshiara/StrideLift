import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/screens/run_plan_screen.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/today_cards.dart';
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

  String card() => [for (final r in fit.coach!.reasons) coachReasonText(r)].join(' · ');

  group('sleep advice', () {
    test('an awful night is never praised, whatever the hours', () {
      night(8, quality: 1, tags: const ['woke']);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('Rough night'));
      expect(fit.coach!.load, CoachLoad.light);
      expect(fit.readinessFor('chest').tiring, isNotEmpty);
      expect(fit.readinessFor('chest').fine.map((f) => f.kind.name), isNot(contains('sleptFine')));
    });

    test('praise needs enough hours and a rating of okay or better', () {
      night(8, quality: 3);
      expect(card(), contains(t.coachGoodSleep));
    });

    test('without a rating only the hours are said', () {
      night(7 + 50 / 60);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('7h 50m of sleep'));
      expect(fit.coach!.load, CoachLoad.ready);
    });

    test('a night with waking is not praised', () {
      night(8, quality: 4, tags: const ['woke']);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('not a calm night'));
    });
  });

  testWidgets('the advice card follows a new mood at once', (tester) async {
    fit.saveMood(2);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: _Held())));
    expect(find.textContaining(t.coachLowMood), findsOneWidget);
    fit.saveMood(5);
    await tester.pump();
    expect(find.textContaining(t.coachLowMood), findsNothing);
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
      fit.logActivity('outdoor-run', end: DateTime.now(), sec: 2400, km: 5);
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
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) => const CoachCard();
}
