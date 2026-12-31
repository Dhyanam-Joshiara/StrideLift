import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/part_filter.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
  });

  List<String> names() => [for (final e in fit.exercisesMatching('')) e.name];

  test('lower back: its own exercises first, then those that train it too', () {
    fit.setZoneFilter('Back');
    expect(fit.partsToFilter, [MusclePart.backTop, MusclePart.backLower, MusclePart.backSides, MusclePart.backMiddle]);
    fit.setPartFilter(MusclePart.backLower);
    final list = names();
    expect(list.take(3).toSet(), {'Back Extension', 'Superman', 'Superman Hold'});
    expect(list, containsAll(['Barbell Deadlift', 'Barbell Good Morning']));
    expect(list.indexOf('Barbell Deadlift'), lessThan(list.indexOf('Full Planche')), reason: 'rare moves come last');
    expect(list, isNot(contains('Barbell Bench Press')));
    expect(list, isNot(contains('Cable Pulldown')));
  });

  test('every part of every area leads to exercises, the main ones on top', () {
    for (final zone in kBodyZones.keys) {
      fit.setZoneFilter(zone);
      expect(fit.partsToFilter.length, greaterThan(1), reason: zone);
      for (final p in fit.partsToFilter) {
        fit.setPartFilter(p);
        final list = fit.exercisesMatching('');
        expect(fit.mainForPart(list.first, p), isTrue, reason: '$zone ${p.name}');
        final help = list.indexWhere((e) => !fit.mainForPart(e, p));
        if (help >= 0) expect(list.skip(help).any((e) => fit.mainForPart(e, p)), isFalse);
        expect(list.every((e) => fit.trainsPart(e, p)), isTrue);
      }
    }
  });

  test('another area, another muscle or clearing drops the part', () {
    fit.setZoneFilter('Chest');
    fit.setPartFilter(MusclePart.chestUpper);
    fit.setZoneFilter('Legs');
    expect(fit.exPartFilter, isNull);
    fit.setPartFilter(MusclePart.thighBack);
    fit.setMuscleFilter('forearm');
    expect(fit.exPartFilter, isNull);
    expect(fit.partsToFilter, isEmpty);
    fit.setMuscleFilter('chest');
    fit.setPartFilter(MusclePart.chestLower);
    fit.clearExFilters();
    expect((fit.exPartFilter, names().length), (null, fit.allExercises.length));
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(393, 852), 1.0)]) {
    testWidgets('filter for a part at ${size.width} x$scale', (tester) async {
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
      }

      Future<void> tap(String text) async {
        final f = find.descendant(of: find.byType(PartFilter), matching: find.widgetWithText(Pill, text));
        unawaited(Scrollable.ensureVisible(tester.element(f), alignment: 0.5));
        await settle();
        await tester.tap(f);
        await settle();
        expect(tester.takeException(), isNull);
      }

      await tester.pumpWidget(const GymManeApp());
      fit.goExercises();
      await settle();
      await tap('Back');
      expect(tester.getRect(find.text('Lower back')).left, lessThan(tester.getRect(find.text('Sides of the back')).left));
      await tap('Lower back');
      expect(fit.exPartFilter, MusclePart.backLower);
      expect(find.text('LOWER BACK'), findsOneWidget);
      expect(find.text('Back Extension'), findsOneWidget);
      final row = tester.getRect(find.byType(PartFilter));
      expect(tester.getRect(find.text('LOWER BACK')).top, greaterThanOrEqualTo(row.bottom), reason: 'nothing under the chips');
      await tap('Back');
      expect((fit.exPartFilter, fit.exZoneFilter), (null, 'Back'));
      await tap('Back');
      expect(fit.exZoneFilter, isNull);

      fit.goHome();
      fit.trained = 'regular';
      fit.startMuscles(['chest']);
      await settle();
      for (var i = 0; i < 12 && find.byType(PartFilter).evaluate().isEmpty; i++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -120), warnIfMissed: false);
        await settle();
      }
      final all = fit.reviewExercises().length;
      expect(all, greaterThan(50));
      await tap('Upper chest');
      for (var i = 0; i < 12 && find.text('Cable Incline Fly').evaluate().isEmpty; i++) {
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -200), warnIfMissed: false);
        await settle();
      }
      expect(find.text('Cable Incline Fly'), findsOneWidget);
      expect(find.text('Barbell Bench Press'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }

  test('names start with a capital', () {
    expect(partTitle(MusclePart.backLower), 'Lower back');
    expect(MusclePart.values.map(partTitle), everyElement(matches('^[A-Z]')));
    expect(t.partName('nope'), 'muscle');
  });
}
