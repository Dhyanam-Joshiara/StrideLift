import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/look/lanes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  for (final (id, fields) in [('badminton', 1), ('outdoor-run', 2)]) {
    testWidgets('$id has $fields fields in a workout', (tester) async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit
        ..resetAllData()
        ..onboarded = true
        ..gamification = false
        ..startCountdown = false
        ..setLanguage('en');
      tester.view
        ..physicalSize = const Size(393, 852)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      fit.startWithExercise(id);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(LaneStepper), findsNWidgets(fields));
      expect(tester.takeException(), isNull);
      fit.discardSession();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    });
  }

  test('every sport without a distance is a sport of the app', () {
    for (final id in kNoDistance) {
      expect(fit.exerciseById(id), isNotNull, reason: id);
    }
  });
}
