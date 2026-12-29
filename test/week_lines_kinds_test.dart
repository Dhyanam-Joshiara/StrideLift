import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/home_week.dart';
import 'package:gymmane/widgets/look/week_lines.dart';
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession lift(DateTime day) =>
    LoggedSession(day.add(const Duration(hours: 9)), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)])]);

void plan(int from, List<SplitDay> days) {
  fit.useSplit('ppl6');
  for (var i = 0; i < 7; i++) {
    fit.setSplitDay(shiftDays(todayDate(), from + i).weekday, i < days.length ? days[i] : SplitDay.rest);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit
      ..resetAllData()
      ..onboarded = true;
    setAppLanguage('en');
    fit.weekStartDay = todayDate().weekday;
  });
  tearDown(() => fit.resetAllData());

  List<String> ids() => [for (final l in homeWeek().lines) l.id];

  const gymBad = SplitDay(muscles: ['chest'], sports: ['badminton']);

  test('gym first, then the most frequent sport, then the fixed order', () {
    plan(0, const [
      gymBad,
      SplitDay(sports: ['badminton']),
      SplitDay(sports: ['swim']),
      SplitDay(sports: ['outdoor-run']),
    ]);
    expect(ids(), ['gym', 'badminton', 'run', 'swim']);
    final w = homeWeek();
    expect(w.summary, '0 of 1 gym, 0 of 2 badminton, 0 of 1 run, 0 of 1 swimming');
    expect(w.days.first.joined, isTrue);
    expect(w.days.first.at(2).counts, isFalse);
    expect(w.days.first.said, allOf(contains(t.hmLiftPlan), contains(t.hmNamedPlan('Badminton'))));
  });

  test('both kinds of run are one line', () {
    fit.logActivity('outdoor-run', end: todayDate().add(const Duration(hours: 7)), sec: 1800, km: 5);
    fit.logActivity('running', end: todayDate().add(const Duration(hours: 8)), sec: 900, km: 2);
    expect(ids(), ['run']);
    expect(homeWeek().summary, '1 run');
  });

  test('a fifth kind shares the last line and each stop keeps its own icon', () {
    plan(0, const [
      gymBad,
      SplitDay(sports: ['badminton', 'outdoor-run']),
      SplitDay(sports: ['swim']),
      SplitDay(sports: ['tennis']),
      SplitDay(sports: ['football']),
    ]);
    final w = homeWeek();
    expect(ids(), ['gym', 'badminton', 'run', 'more']);
    expect(w.lines.last.more, isTrue);
    expect(w.days[2].at(3).look, isNotNull);
    expect(w.days[3].at(3).glyph, isNotNull);
    expect(w.summary, endsWith('0 of 3 other'));
    expect(w.days[3].said, contains(t.hmNamedPlan('Tennis')));
  });

  test('doing what was planned keeps the order of the lines', () {
    plan(0, const [
      SplitDay(sports: ['swim']),
      SplitDay(sports: ['badminton']),
    ]);
    expect(ids(), ['badminton', 'swim']);
    fit.logActivity('swim', end: todayDate().add(const Duration(hours: 7)), sec: 1800);
    expect(ids(), ['badminton', 'swim']);
    expect(homeWeek().summary, '0 of 1 badminton, 1 of 1 swimming');
  });

  test('another sport does not stand in for the planned one', () {
    fit.weekStartDay = shiftDays(todayDate(), -1).weekday;
    plan(-1, const [SplitDay(sports: ['swim'])]);
    fit.logActivity('badminton', end: shiftDays(todayDate(), -1).add(const Duration(hours: 7)), sec: 1800);
    final w = homeWeek();
    final swim = w.lines.indexWhere((l) => l.id == 'swim');
    expect(w.days.first.at(swim).stop, DayStop.missed);
  });

  test('an empty week shows the lines of the last weeks, a new person two dotted ones', () {
    expect(ids(), ['gym', 'run']);
    fit.weekStartDay = todayDate().weekday;
    fit.sessions.add(lift(shiftDays(todayDate(), -9)));
    fit.logActivity('badminton', end: shiftDays(todayDate(), -10).add(const Duration(hours: 9)), sec: 1800);
    expect(ids(), ['gym', 'badminton']);
  });

  for (final (size, scale) in [(const Size(393, 852), 1.0), (const Size(320, 640), 1.6)]) {
    testWidgets('four lines fit on Home at ${size.width.toInt()} with text $scale', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      plan(0, const [
        gymBad,
        SplitDay(sports: ['swim']),
        SplitDay(sports: ['outdoor-run']),
        SplitDay(sports: ['tennis']),
        SplitDay(sports: ['football']),
      ]);
      fit.sessions.add(lift(shiftDays(todayDate(), -10)));
      await tester.pumpWidget(const GymManeApp());
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 400));
      }
      await tester.ensureVisible(find.byType(WeekLines));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull);
      expect(tester.widget<WeekLines>(find.byType(WeekLines)).lines, hasLength(4));
      expect(find.bySemanticsLabel(RegExp('Badminton planned')), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(RegExp('Swimming planned')));
      for (var i = 0; i < 3; i++) {
        await tester.pump(const Duration(milliseconds: 400));
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      semantics.dispose();
    });
  }
}
