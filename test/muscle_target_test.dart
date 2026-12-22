import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/muscle_target_card.dart';

void main() {
  test('every exercise targets a muscle the body drawing can light up', () {
    final drawn = currentBody.fills.keys.toSet();
    for (final m in kMuscles) {
      expect(drawn, contains(m.id));
      expect(muscleGroupLabel(m.id), isNotEmpty);
    }
    for (final e in kExercises) {
      expect(drawn, contains(e.primary), reason: e.name);
      expect(drawn, containsAll(e.secondary), reason: e.name);
    }
  });

  for (final (width, scale) in [(320.0, 1.0), (393.0, 1.0), (360.0, 1.3)]) {
    testWidgets('all muscle names show in full at $width x$scale', (tester) async {
      tester.view
        ..physicalSize = Size(width, 800)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var edits = 0;
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: MediaQuery(
          data: MediaQueryData(size: Size(width, 800), textScaler: TextScaler.linear(scale)),
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: MuscleTargetCard(
                  primary: 'back', secondary: const ['biceps', 'forearm', 'shoulders'], onEdit: () => edits++),
            ),
          ),
        ),
      ));
      expect(find.text('Back'), findsNWidgets(2));
      final helpers = tester.widget<Text>(find.text('Biceps, Forearm, Shoulders'));
      expect(helpers.maxLines, isNull);
      await tester.tap(find.text('Also working'));
      expect(edits, 1);
      expect(tester.takeException(), isNull);
    });
  }
}
