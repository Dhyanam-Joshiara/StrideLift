import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/guides.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/guide_steps.dart';
import 'package:gymmane/widgets/home_slot.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit
      ..onboarded = true
      ..nudgeAsked = true
      ..gamification = false;
    fit.setLanguage('en');
    Guide.instance = Guide()..init();
  });
  tearDown(() => Guide.instance = Guide());

  test('every button a guide names is really called that', () {
    final arb = jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync()) as Map<String, dynamic>;
    final labels = {
      for (final e in arb.entries)
        if (e.value is String && !e.key.startsWith('stp')) (e.value as String).toLowerCase(),
    };
    final guides = howTos();
    expect(guides.length, greaterThanOrEqualTo(8));
    expect(guides.map((g) => g.id).toSet().length, guides.length);
    for (final g in guides) {
      expect(g.steps.length, inInclusiveRange(3, 5), reason: g.id);
      for (final step in g.steps) {
        expect(step.trim(), isNotEmpty);
        for (final m in RegExp('"([^"]+)"').allMatches(step)) {
          expect(labels, contains(m[1]!.toLowerCase()), reason: '${g.id}: $step');
        }
      }
    }
  });

  test('the card is for new people only, after the tour, until it is closed', () {
    final guide = Guide.instance;
    fit.profile.since = todayDate();
    guide.welcome();
    expect(guide.guidesDue, isFalse, reason: 'the tour comes first');
    guide.finishTour();
    expect(guide.guidesDue, isTrue);
    expect(homeExtraShown(), HomeExtraKind.guides);
    fit.profile.since = shiftDays(todayDate(), -14);
    expect(guide.guidesDue, isFalse);
    fit.profile.since = todayDate();
    guide.closeGuides();
    expect((guide.guidesDue, (Guide()..init()).guidesDue), (false, false));
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(393, 852), 1.0)]) {
    testWidgets('guides open from Home and lead to their page at ${size.width.toInt()}', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      fit.profile.since = todayDate();
      fit.soreClock = () => atClock(todayDate(), 12, 0);
      (Guide.instance..skipAllTours()).markNews();
      await tester.pumpWidget(const GymManeApp());
      fit.goHome();
      await settle();
      await tester.ensureVisible(find.byType(GuidesCard));
      await settle();
      await tester.tap(find.text(t.stpCardTitle));
      await settle();
      expect(fit.route, 'tips');
      for (final g in howTos()) {
        fit.pushRoute('tips');
        await settle();
        final row = find.descendant(of: find.byType(GuideList), matching: find.text(g.title));
        await tester.ensureVisible(row);
        await settle();
        await tester.tap(row);
        await settle();
        expect(find.text(g.steps.first), findsOneWidget, reason: g.id);
        await tester.tap(find.byWidgetPredicate((w) => w is PrimaryButton && w.label == t.stpGo));
        await settle();
        expect(fit.route, isNot('tips'), reason: g.id);
      }
      fit.goHome();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(minutes: 3));
      await tester.pump(const Duration(minutes: 3));
    });
  }
}
