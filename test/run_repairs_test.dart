import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/sanity.dart';
import 'package:gymmane/screens/log_sport_sheet.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/rolling_text.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> settle(WidgetTester tester) async {
  for (var n = 0; n < 8; n++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
}

void sized(WidgetTester tester, Size size, double scale) {
  tester.view.physicalSize = size * 2;
  tester.view.devicePixelRatio = 2;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    fit.onboarded = true;
  });

  tearDown(fit.persistNow);

  group('logging a sport by hand', () {
    test('impossible distances and speeds are noticed, real ones are not', () {
      expect(sportSlip('swim', 750, 1800), SportSlip.long);
      expect(sportSlip('swim', 0.75, 1800), isNull);
      expect(sportSlip('swim', 1.5, 300), SportSlip.fast);
      expect(sportSlip('swim', 0.001, 1800), SportSlip.short);
      expect(sportSlip('outdoor-run', 42.195, 3 * 3600), isNull);
      expect(sportSlip('outdoor-run', 5, 15 * 60), isNull);
      expect(sportSlip('outdoor-run', 50, 1800), SportSlip.fast);
      expect(sportSlip('outdoor-walk', 5, 3600), isNull);
      expect(sportSlip('outdoor-cycling', 180, 6 * 3600), isNull);
      expect(sportSlip('outdoor-cycling', 25, 600), SportSlip.fast);
      expect(sportSlip('skiing', 900, 3600), SportSlip.long);
    });

    Future<void> open(WidgetTester tester, {required String sport, int minutes = 0}) async {
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
              body: Builder(
                  builder: (context) => TextButton(
                      onPressed: () => showLogSportSheet(context, sport: sport, minutes: minutes),
                      child: const Text('open'))))));
      await tester.tap(find.text('open'));
      await settle(tester);
    }

    Future<void> save(WidgetTester tester) async {
      await tester.ensureVisible(find.text(t.runLogSave));
      await tester.tap(find.text(t.runLogSave));
      await settle(tester);
    }

    for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3)]) {
      testWidgets('750 for a swim means metres at ${size.width} x$scale', (tester) async {
        sized(tester, size, scale);
        await open(tester, sport: 'swim', minutes: 25);
        expect(find.byWidgetPredicate((w) => w is RollingText && w.text == t.wellHours(0, 25)), findsOneWidget);
        expect(find.text(t.runLogMeters), findsOneWidget);
        await tester.enterText(find.byType(TextField), '750');
        await save(tester);
        final set = fit.sessions.single.exercises.single.sets.single;
        expect((set.km, set.sec), (0.75, 1500));
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });
    }

    testWidgets('a distance nobody runs is asked about first', (tester) async {
      sized(tester, const Size(320, 640), 1.3);
      await open(tester, sport: 'outdoor-run');
      await tester.enterText(find.byType(TextField), '500');
      await save(tester);
      expect(fit.sessions, isEmpty);
      expect(find.text(t.runLogCheckTitle), findsOneWidget);
      await tester.tap(find.text(t.runLogCheckBack));
      await settle(tester);
      expect(fit.sessions, isEmpty);
      await tester.enterText(find.byType(TextField), '50');
      await save(tester);
      expect(find.textContaining('per hour'), findsOneWidget);
      await tester.tap(find.text(t.runLogCheckKeep));
      await settle(tester);
      expect(fit.sessions.single.exercises.single.sets.single.km, 50);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });
}
