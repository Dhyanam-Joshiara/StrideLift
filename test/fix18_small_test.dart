import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/part_hints.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    setAppLanguage('en');
  });

  testWidgets('the muscle map parts count the same days as the card', (tester) async {
    final monday = fit.weekStartOf(todayDate());
    fit.sessions.add(LoggedSession(shiftDays(monday, -1).add(const Duration(hours: 12)), 1800, [
      LoggedExercise('shoulder-press', 'Overhead Press', 'shoulders', [LoggedSet(8, 20), LoggedSet(8, 20)]),
    ]));
    final id = fit.matchExerciseByName('Lateral Raise')!.id;
    fit.sessions.add(LoggedSession(shiftDays(monday, -2).add(const Duration(hours: 12)), 1800, [
      LoggedExercise(id, 'Lateral Raise', 'shoulders', [LoggedSet(12, 8), LoggedSet(12, 8)]),
    ]));
    double total(bool week) => fit.partsOfMuscle('shoulders', week: week).fold(0.0, (a, r) => a + r.sets);
    expect(total(true), 0);
    expect(total(false), greaterThan(0));
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SingleChildScrollView(child: PartWeekRows('shoulders', week: true)))));
    expect(find.text(t.partThisWeek.toUpperCase()), findsOneWidget);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SingleChildScrollView(child: PartWeekRows('shoulders', week: false)))));
    expect(find.text(t.partLast30.toUpperCase()), findsOneWidget);
    expect(MusclePart.shoulderSide.muscle, 'shoulders');
  });
}
