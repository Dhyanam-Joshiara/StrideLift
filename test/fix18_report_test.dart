import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/progress_report.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reports.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/progress_report_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime day(int y, int m, [int d = 1]) => DateTime(y, m, d);

const three = 3;

ProgressPeriod quarter() => ProgressPeriod(ProgressKind.milestone, day(2026, 1, 5), day(2026, 3, 30), months: three);

ReportWorkout work(DateTime d, {double kg = 50, bool light = false}) =>
    ReportWorkout(d, seconds: 3000, muscles: const {'chest': 3}, lifts: {'bench': kg}, light: light);

List<ReportWorkout> weeks(List<int> perWeek, {double Function(int week)? kg}) => [
      for (final (w, n) in perWeek.indexed)
        for (var i = 0; i < n; i++) work(addDays(day(2026, 1, 5), w * 7 + i), kg: kg?.call(w) ?? 50),
    ];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('weeks in a row', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.gamification = false;
      setAppLanguage('en');
    });

    test('are the same number as on Home, with rest passes', () {
      final today = todayDate();
      final start = fit.weekStartOf(today);
      for (var w = 12; w >= 1; w--) {
        if (w == 3) continue;
        fit.sessions.add(LoggedSession(shiftDays(start, -7 * w).add(const Duration(hours: 18)), 1800, [
          LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
        ]));
      }
      final home = fit.weekStreak.current;
      expect(home, 11);
      final period = ProgressPeriod(ProgressKind.milestone, shiftDays(start, -84), start, months: 3);
      final r = ProgressReports.instance.build(period);
      expect(r.weeksInARow, home);
      expect(r.passed, 1);
    });
  });

  group('a quieter time', () {
    test('one easy week is not one', () {
      final r = buildReport(ReportLog(workouts: weeks([4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 1])), quarter());
      expect(r.quieter, isFalse);
    });

    test('a planned light week, a holiday or an illness is not one', () {
      final log = ReportLog(
        workouts: weeks([4, 4, 4, 4, 4, 4, 4, 4, 4, 1, 0, 4]),
        excused: {for (var i = 0; i < 7; i++) addDays(day(2026, 3, 9), i), for (var i = 0; i < 7; i++) addDays(day(2026, 3, 16), i)},
      );
      expect(buildReport(log, quarter()).quieter, isFalse);
    });

    test('clearly fewer workouts is one', () {
      final r = buildReport(ReportLog(workouts: weeks([4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2])), quarter());
      expect((r.quieter, r.calmer), (true, false));
    });

    test('a little fewer only gets a neutral line', () {
      final r = buildReport(ReportLog(workouts: weeks([4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 3, 3])), quarter());
      expect((r.quieter, r.calmer), (false, true));
    });
  });

  test('the month that is not over is marked', () {
    final open = ProgressPeriod(ProgressKind.milestone, day(2026, 1, 5), day(2026, 7, 5), months: 6);
    expect(buildReport(ReportLog(workouts: weeks([4, 4, 4])), open).lastBarOpen, isTrue);
    final whole = ProgressPeriod(ProgressKind.milestone, day(2026, 1, 1), day(2026, 7, 1), months: 6);
    expect(buildReport(ReportLog(workouts: weeks([4, 4, 4])), whole).lastBarOpen, isFalse);
  });

  testWidgets('the calm words come after the results, and the pass is named', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final log = ReportLog(workouts: weeks([4, 4, 4, 4, 4, 4, 0, 4, 2, 2, 2, 2], kg: (w) => 50 + w * 2.5));
    final r = buildReport(log, quarter());
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: Scaffold(body: Builder(builder: (c) => SingleChildScrollView(child: Column(children: reportSections(c, r))))),
    ));
    expect(find.text(t.repCalm), findsOneWidget);
    expect(find.text(t.repQuieter), findsNothing);
    expect(find.text(t.repPassUsed(1)), findsOneWidget);
    expect(tester.getTopLeft(find.text(t.repCalm)).dy, greaterThan(tester.getTopLeft(find.text(t.repThenNow)).dy));
    expect(tester.takeException(), isNull);
  });

  testWidgets('weekly, monthly, three month reports and their lists have a close button', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    setAppLanguage('en');
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (var i = 1; i < 120; i += 3) {
      fit.sessions.add(LoggedSession(shiftDays(todayDate(), -i).add(const Duration(hours: 18)), 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
      ]));
    }
    fit.sessions.sort((a, b) => a.date.compareTo(b.date));
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (c) {
      context = c;
      return const SizedBox();
    }))));
    final periods = ProgressReports.instance.periods();
    final open = <void Function()>[
      for (final kind in ProgressKind.values) () => openProgressReport(context, periods.firstWhere((p) => p.kind == kind)),
      () => showAllReports(context, periods),
      () => showReportSettings(context),
    ];
    for (final show in open) {
      show();
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      final close = find.bySemanticsLabel(const DefaultMaterialLocalizations().closeButtonLabel);
      expect(close, findsOneWidget);
      expect(tester.getSize(close).height, greaterThanOrEqualTo(44));
      expect(tester.takeException(), isNull);
      await tester.tap(close);
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(close, findsNothing);
    }
  });
}
