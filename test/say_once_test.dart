import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit
      ..resetAllData()
      ..warmUpOn = false
      ..onboarded = true
      ..setUnits('kg');
    setAppLanguage('en');
    Guide.instance.skipAllTours();
  });
  tearDown(() => fit.resetAllData());

  testWidgets('last time is said once: by the suggestion, then by the header', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 1000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const id = 'EIeI8Vf';
    for (final ago in [6, 3]) {
      fit.sessions.add(LoggedSession(atClock(shiftDays(todayDate(), -ago), 9, 0), 1800, [
        LoggedExercise(id, 'Bench', 'chest', [LoggedSet(10, 30), LoggedSet(12, 27.5), LoggedSet(12, 27.5)]),
      ]));
    }
    fit.repeatSession(fit.sessions.last);
    await tester.pumpWidget(const GymManeApp());
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        fit.pendingAwards.clear();
        await tester.pump(const Duration(milliseconds: 200));
      }
    }

    await settle();
    expect(fit.hintFor(0), isNotNull);
    expect(find.byType(WeightHintCard), findsOneWidget);
    expect(find.textContaining('Last time'), findsOneWidget);
    expect(find.textContaining('would be a record'), findsNothing);
    fit.hideHint(0);
    await settle();
    expect(find.textContaining('Last time'), findsOneWidget);
    expect(find.descendant(of: find.byType(WeightHintCard), matching: find.textContaining('Last time')), findsNothing);
    expect(tester.takeException(), isNull);
    fit.discardSession();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
  });
}
