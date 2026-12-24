import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/look/look_icon.dart';
import 'package:path_drawing/path_drawing.dart';

void main() {
  test('all icons stay inside the 24 grid and have one solid part', () {
    expect(LookIcons.all, hasLength(54));
    expect(LookIcons.all.values.toSet(), hasLength(54));
    for (final MapEntry(:key, :value) in LookIcons.all.entries) {
      expect(value.solid.isEmpty, key == 'swap', reason: key);
      for (final d in [value.line, if (value.solid.isNotEmpty) value.solid]) {
        for (final metric in parseSvgPathData(d).computeMetrics()) {
          for (var at = 0.0; at <= metric.length; at += 0.5) {
            final p = metric.getTangentForOffset(at)!.position;
            expect(p.dx >= 0.9 && p.dx <= 23.1 && p.dy >= 0.9 && p.dy <= 23.1, isTrue, reason: '$key $p');
          }
        }
      }
    }
  });

  test('every muscle has the icon of its group', () {
    for (final m in kMuscles) {
      expect(muscleLook(m.id), isNotNull, reason: m.id);
    }
    expect(muscleLook('triceps'), same(muscleLook('biceps')));
    expect(muscleLook('calves'), same(LookIcons.leg));
    expect(sportLook('golf'), isNull);
    expect(sportLook('cricket'), same(LookIcons.cricket));
  });

  testWidgets('an icon is quiet unless it has a label', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: const Row(children: [LookIcon(LookIcons.run), LookIcon(LookIcons.bed, size: 20, label: 'Sleep')]),
    ));
    expect(find.bySemanticsLabel('Sleep'), findsOneWidget);
    expect(tester.getSize(find.byType(LookIcon).first), const Size.square(24));
    expect(tester.getSize(find.byType(LookIcon).last), const Size.square(20));
    semantics.dispose();
  });
}
