import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/state/fit_state.dart';

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final photo = find.byKey(const ValueKey('tab-photo'));

  setUp(() {
    fit.resetAllData();
    fit.onboarded = true;
    fit.session = null;
    fit.route = 'home';
  });
  tearDown(() => fit.clearProfilePhoto());

  Future<void> open(WidgetTester tester, Size size, double text) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = text;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(milliseconds: 400));
  }

  for (final (size, text) in const [(Size(320, 640), 1.6), (Size(393, 852), 1.0), (Size(1200, 800), 1.0)]) {
    testWidgets('the profile tab shows the own photo at $size', (tester) async {
      await open(tester, size, text);
      expect(photo, findsNothing);
      fit.setProfilePhoto(_png);
      await tester.pump(const Duration(milliseconds: 300));
      expect(photo, findsOneWidget);
      if (size.width > 320) {
        await tester.tap(photo);
        await tester.pump(const Duration(milliseconds: 600));
        expect(fit.route, 'settings');
      }
      fit.clearProfilePhoto();
      await tester.pump(const Duration(milliseconds: 300));
      expect(photo, findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
    });
  }

  testWidgets('a broken picture falls back to the icon', (tester) async {
    fit.setProfilePhoto(Uint8List.fromList(const [1, 2, 3, 4]));
    await open(tester, const Size(393, 852), 1);
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.descendant(of: photo, matching: find.byType(Icon)), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
  });
}
