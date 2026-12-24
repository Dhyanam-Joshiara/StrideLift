import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/sticker_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/share_looks.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> loadFonts() async {
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final f in manifest) {
    final loader = FontLoader(f['family'] as String);
    for (final a in f['fonts'] as List) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
}

LoggedSession longSession(int groups, {bool parts = true}) {
  const lifts = [
    ('EIeI8Vf', 'Barbell Bench Press', 'chest'),
    ('shoulder-press', 'Seated Dumbbell Shoulder Press', 'shoulders'),
    ('pushdown', 'Triceps Pushdown', 'triceps'),
    ('squat', 'Barbell Back Squat', 'quads'),
    ('row', 'Barbell Row', 'back'),
    ('curl', 'Biceps Curl', 'biceps'),
  ];
  return LoggedSession(DateTime(2026, 12, 30, 22, 15), 6300, [
    for (final (i, e) in lifts.take(groups).indexed)
      LoggedExercise(e.$1, e.$2, e.$3, [
        for (var s = 0; s < 45 ~/ groups; s++)
          LoggedSet(12, i == 0 ? 1000 : 102.5, parts: parts && s == 0 ? [(reps: 8, weight: 80.0)] : const []),
      ]),
  ], name: 'Very long push and pull day with everything in it');
}

List<String> cut(WidgetTester tester, Set<String> names) {
  final out = <String>[];
  for (final p in tester.allRenderObjects.whereType<RenderParagraph>()) {
    final text = p.text.toPlainText();
    if (names.contains(text) || !RegExp(r'\d|VERY|Very').hasMatch(text)) continue;
    final wide = p.maxLines == 1 && p.getMaxIntrinsicWidth(double.infinity) > p.size.width + 0.5;
    if (p.didExceedMaxLines || wide) out.add('"$text" ${p.size.width.round()}');
  }
  return out;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
  });

  for (final groups in [4, 6]) {
    testWidgets('no value is cut on any share look, $groups muscle groups', (tester) async {
      await tester.runAsync(loadFonts);
      final session = longSession(groups);
      fit.sessions.add(session);
      final names = {for (final e in session.exercises) e.name, for (final e in session.exercises) e.name.toUpperCase()};
      final bad = <String>[];
      for (var look = 0; look < shareLookCount(session); look++) {
        for (final byMuscle in [false, true]) {
          for (final color in [Colors.white, const Color(0xFF111111)]) {
            await tester.pumpWidget(MaterialApp(
              theme: AppTheme.dark,
              home: Center(child: FittedBox(child: stickerForTest(session, look, color: color, byMuscle: byMuscle))),
            ));
            final error = tester.takeException();
            if (error != null) bad.add('look $look: ${error.toString().split('\n').first}');
            bad.addAll(cut(tester, names).map((e) => 'look $look muscles $byMuscle: $e'));
          }
        }
      }
      expect(bad.toSet().toList(), isEmpty);
    });
  }

  testWidgets('every look shows the time the workout started', (tester) async {
    final session = longSession(4);
    fit.sessions.add(session);
    for (var look = 0; look < shareLookCount(session); look++) {
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Center(child: FittedBox(child: stickerForTest(session, look)))));
      final all = tester.allRenderObjects.whereType<RenderParagraph>().map((p) => p.text.toPlainText().toUpperCase()).join('\n');
      expect(all.contains(t.clockTime(session.date).toUpperCase()), isFalse, reason: 'look $look shows the end time');
    }
  });

  testWidgets('the list looks show the lighter parts of a set', (tester) async {
    final session = LoggedSession(DateTime(2026, 12, 30, 18), 2700, [
      LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 10, parts: const [(reps: 4, weight: 8.0)])]),
    ]);
    fit.sessions.add(session);
    var seen = 0;
    for (var look = 0; look < shareLookCount(session); look++) {
      await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Center(child: FittedBox(child: stickerForTest(session, look)))));
      if (find.textContaining('10 kg × 8 + 8 kg × 4').evaluate().isNotEmpty) seen++;
    }
    expect(seen, 2);
  });
}
