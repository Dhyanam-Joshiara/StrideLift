import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_rulers.dart';
import 'package:gymmane/widgets/home_week.dart';
import 'package:gymmane/widgets/look/week_lines.dart';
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
    expect((day.lift, day.run, day.both), (DayStop.missed, DayStop.missed, false));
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
}
