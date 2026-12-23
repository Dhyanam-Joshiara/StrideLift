import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/share_sheet.dart';
import 'package:gymmane/screens/sticker_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/muscle_colors.dart';
import 'package:gymmane/widgets/share_cards.dart';
import 'package:gymmane/widgets/share_looks.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const _sight = {
  'normal': [1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0],
  'protan': [0.152286, 1.052583, -0.204868, 0.114503, 0.786281, 0.099216, -0.003882, -0.048116, 1.051998],
  'deutan': [0.367322, 0.860646, -0.227968, 0.280085, 0.672501, 0.047413, -0.011820, 0.042940, 0.968881],
};

double _line(double c) => c <= 0.04045 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

List<double> _lab(Color c, String sight) {
  final m = _sight[sight]!;
  final v = [_line(c.r), _line(c.g), _line(c.b)];
  double row(int i) => (m[i * 3] * v[0] + m[i * 3 + 1] * v[1] + m[i * 3 + 2] * v[2]).clamp(0.0, 1.0);
  final r = row(0), g = row(1), b = row(2);
  double root(double x) => math.pow(x, 1 / 3).toDouble();
  final l = root(0.4122214708 * r + 0.5363325363 * g + 0.0514459929 * b);
  final q = root(0.2119034982 * r + 0.6806995451 * g + 0.1073969566 * b);
  final s = root(0.0883024619 * r + 0.2817188376 * g + 0.6299787005 * b);
  return [
    0.2104542553 * l + 0.793617785 * q - 0.0040720468 * s,
    1.9779984951 * l - 2.428592205 * q + 0.4505937099 * s,
    0.0259040371 * l + 0.7827717662 * q - 0.808675766 * s,
  ];
}

double _gap(Color a, Color b, String sight) {
  final x = _lab(a, sight), y = _lab(b, sight);
  return 100 * math.sqrt([for (var i = 0; i < 3; i++) (x[i] - y[i]) * (x[i] - y[i])].reduce((p, q) => p + q));
}

double _contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}

LoggedSession _day(List<(String, int)> work) => LoggedSession(DateTime.now(), 3600, [
      for (final (id, n) in work)
        LoggedExercise(id, fit.exerciseById(id)!.name, fit.exerciseById(id)!.primary, [for (var i = 0; i < n; i++) LoggedSet(10, 20)]),
    ]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final f in manifest) {
      final loader = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        loader.addFont(rootBundle.load(a['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    setAppLanguage('en');
  });
  tearDown(fit.persistNow);

  test('the six group colours stay apart, also for colour-blind eyes', () {
    for (final dark in [true, false]) {
      final all = [for (final g in kColorGroups) groupColor(g, dark: dark)];
      for (var i = 0; i < all.length; i++) {
        expect(_contrast(all[i], dark ? const Color(0xFF111111) : Colors.white), greaterThan(3));
        for (var j = i + 1; j < all.length; j++) {
          expect(_gap(all[i], all[j], 'normal'), greaterThan(15), reason: '${kColorGroups[i]} ${kColorGroups[j]}');
          expect(_gap(all[i], all[j], 'protan'), greaterThan(8), reason: '${kColorGroups[i]} ${kColorGroups[j]}');
          expect(_gap(all[i], all[j], 'deutan'), greaterThan(8), reason: '${kColorGroups[i]} ${kColorGroups[j]}');
        }
      }
    }
  });

  test('every muscle has the colour of its group', () {
    for (final m in kMuscles) {
      expect(kColorGroups, contains(muscleGroup(m.id)));
      expect(muscleColor(m.id, dark: true), groupColor(muscleGroup(m.id), dark: true));
    }
  });

  test('more work is stronger, helping muscles are paler, the legend names the trained groups', () {
    final facts = ShareFacts.of(_day([('7zdxRTl', 6), ('nordic-curl', 2), ('DsgkuIt', 4)]), 0);
    final tones = facts.tones(Colors.white);
    expect(tones.dark, isTrue);
    expect(tones.groups, ['Legs', 'Shoulders']);
    expect(tones.strength('quads'), greaterThan(tones.strength('hamstrings')));
    expect(tones.strength('hamstrings'), greaterThan(tones.strength('trapezius')));
    expect(tones.strength('trapezius'), greaterThan(0));
    expect(tones.strength('chest'), 0);
  });

  test('the choice is remembered, old data and old readers are fine', () {
    fit.setShareByMuscle(true);
    fit.setHeatTone(kByMuscle);
    final saved = fit.toJson();
    fit.resetAllData();
    expect(fit.shareByMuscle, isFalse);
    expect(fit.toJson().containsKey('parts'), isFalse);
    fit.applyBackup(saved);
    expect(fit.shareByMuscle, isTrue);
    expect(fit.heatTone, kByMuscle);
    final merged = mergeStates(saved, {...saved}..remove('parts'), incomingNewer: false);
    expect((merged['parts'] as Map)['share'], isTrue);
    fit.applyBackup({...saved}..remove('parts'));
    expect(fit.shareByMuscle, isFalse);
    expect(heatRamp(GymColors.dark, 'something-new'), kHeatRampsDark['ember']);
    expect(heatRamp(GymColors.dark, kByMuscle), kHeatRampsDark['blue']);
  });

  testWidgets('the share editor and the share sheet offer it without overflow', (tester) async {
    fit.sessions.add(_day([('EIeI8Vf', 4), ('DsgkuIt', 4), ('3ZflifB', 3), ('TFqbd8t', 3), ('eZyBC3j', 4), ('7zdxRTl', 5)]));
    for (final (size, scale) in const [(Size(320, 640), 1.3), (Size(360, 780), 1.3)]) {
      for (final theme in [AppTheme.dark, AppTheme.light]) {
        fit.shareByMuscle = false;
        tester.view
          ..physicalSize = size * 2
          ..devicePixelRatio = 2;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        await tester.pumpWidget(MaterialApp(theme: theme, home: StickerEditor(key: UniqueKey(), session: fit.sessions.single)));
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(MuscleLegend), findsNothing);
        await tester.tap(find.bySemanticsLabel(t.stickerByMuscleHint));
        await tester.pump(const Duration(milliseconds: 300));
        expect(fit.shareByMuscle, isTrue);
        expect(find.byType(MuscleLegend), findsWidgets);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(MaterialApp(
            key: UniqueKey(),
            theme: theme,
            home: Scaffold(
                body: Builder(
                    builder: (context) => TextButton(
                        onPressed: () => showShareSheet(context, initial: ShareKind.body), child: const Text('open'))))));
        await tester.tap(find.text('open'));
        await tester.pump(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 500));
        expect(find.byType(MuscleLegend), findsOneWidget);
        await tester.tap(find.text(t.stickerByMuscleHint));
        await tester.pump(const Duration(milliseconds: 400));
        expect(fit.shareByMuscle, isFalse);
        expect(find.byType(MuscleLegend), findsNothing);
        expect(tester.takeException(), isNull);
      }
    }
    tester.view.reset();
    tester.platformDispatcher.clearAllTestValues();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 5));
  });
}
