import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart' hide Image;
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/body_art.dart';
import 'package:gymmane/catalog/body_svg.dart';
import 'package:gymmane/catalog/detailed_muscles.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/body_areas.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/muscle_explorer.dart';
import 'package:gymmane/widgets/muscle_radar.dart';
import 'package:gymmane/widgets/muscle_target_card.dart';
import 'package:gymmane/widgets/svg_icon.dart';
import 'package:shared_preferences/shared_preferences.dart';

bool _in(Iterable<String> paths, Offset p) => paths.any((d) => svgPath(d).contains(p));

Iterable<Offset> _inside(String d, [double step = 1.5]) sync* {
  final path = svgPath(d), box = path.getBounds();
  for (var y = box.top + step / 2; y < box.bottom; y += step) {
    for (var x = box.left + step / 2; x < box.right; x += step) {
      if (path.contains(Offset(x, y))) yield Offset(x, y);
    }
  }
}

Widget _app(Widget child, {double scale = 1}) => MaterialApp(
      theme: AppTheme.dark,
      builder: (context, page) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)), child: page!),
      home: child,
    );

Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
  });

  for (final art in [maleBody, femaleBody]) {
    group('${art.id}:', () {
      test('every part has an area inside its muscle', () {
        expect({for (final a in BodyArea.values) a.part}, MusclePart.values.toSet());
        for (final area in BodyArea.values) {
          final paths = art.areaPaths(area);
          expect(paths, isNotEmpty, reason: area.name);
          final muscle = art.fills[area.muscle]!;
          var all = 0, out = 0;
          for (final d in paths) {
            for (final p in _inside(d)) {
              all++;
              if (!_in(muscle, p)) out++;
            }
          }
          expect(all, greaterThan(10), reason: area.name);
          expect(out / all, lessThan(0.01), reason: area.name);
        }
      });

      test('the areas fill each muscle and do not overlap, only the shin is left out', () {
        for (final e in art.fills.entries) {
          var all = 0, bare = 0, twice = 0;
          for (final d in e.value) {
            for (final p in _inside(d)) {
              if (e.key == 'calves' && p.dx < bodySplitX) continue;
              all++;
              final n = areasOfMuscle(e.key).where((a) => _in(art.areaPaths(a), p)).length;
              if (n == 0) bare++;
              if (n > 1) twice++;
            }
          }
          expect(bare / all, lessThan(0.01), reason: '${e.key} has gaps');
          expect(twice / all, lessThan(0.01), reason: '${e.key} overlaps');
        }
      });

      test('left and right are the same', () {
        for (final area in BodyArea.values) {
          final paths = art.areaPaths(area);
          var all = 0, off = 0;
          for (final d in paths) {
            for (final p in _inside(d, 2)) {
              final cx = p.dx < bodySplitX ? bodyFrontX : bodyBackX;
              all++;
              final other = Offset(2 * cx - p.dx, p.dy);
              if (!_in(paths, other) && ![for (final o in const [Offset(1.2, 0), Offset(-1.2, 0), Offset(0, 1.2), Offset(0, -1.2)]) o].any((o) => _in(paths, other + o))) {
                off++;
              }
            }
          }
          expect(off / all, lessThan(0.04), reason: area.name);
        }
      });

      test('a tap in the middle of a part finds that part', () {
        for (final area in BodyArea.values) {
          for (final d in art.areaPaths(area)) {
            final points = _inside(d).toList();
            expect(areaAt(points[points.length ~/ 2], art: art), area);
          }
        }
        expect(areaAt(const Offset(bodyFrontX, 30), art: art), isNull);
        expect(areaAt(const Offset(2, 2), art: art), isNull);
      });
    });
  }

  test('the woman is her own figure: hair, narrower shoulders, wider hips for her waist', () {
    double half(BodyArt art, double y) {
      var w = 0.0;
      for (var x = 0.0; x < 125; x += 0.5) {
        if (_in(art.lite, Offset(bodyFrontX + x, y))) {
          w = x;
        } else if (x > 3 && w > 0) {
          break;
        }
      }
      return w;
    }

    expect(maleBody.hair, isEmpty);
    expect(femaleBody.hair, hasLength(greaterThan(1)));
    expect(half(femaleBody, 95), lessThan(half(maleBody, 95) * 0.9));
    expect(half(femaleBody, 60), lessThan(half(maleBody, 60) * 0.7));
    expect(half(femaleBody, 215) / half(femaleBody, 157), greaterThan(1.35));
    final trap = femaleBody.fills['trapezius']!;
    for (final d in femaleBody.hair) {
      for (final p in _inside(d, 3)) {
        expect(_in(trap, p), isFalse);
      }
    }
  });

  test('a finer area is claimed only when the detailed list names it', () {
    const shares = {MusclePart.thighFront: 1.0, MusclePart.tricepsOuter: 0.5};
    expect(areaWork(shares, const ['muscle:vastus-lateralis']).keys.toSet(),
        {BodyArea.thighOut, BodyArea.tricepsOuter, BodyArea.tricepsInner});
    expect(areaWork(shares, const ['group:vasti']).keys.toSet().intersection({BodyArea.thighMid, BodyArea.thighOut, BodyArea.thighIn}),
        {BodyArea.thighOut, BodyArea.thighIn});
    for (final whole in const [<String>[], ['group:quadriceps'], ['group:quadriceps', 'muscle:rectus-femoris'], ['muscle:vastus-intermedius']]) {
      expect(areaWork(shares, whole).keys.toSet().containsAll({BodyArea.thighMid, BodyArea.thighOut, BodyArea.thighIn}), isTrue);
    }
    expect(underneath(const ['muscle:pectoralis-minor', 'muscle:pectoralis-major']), ['muscle:pectoralis-minor']);
  });

  test('every area and every hidden muscle has a name, and names exist in the detailed list', () {
    for (final a in BodyArea.values) {
      expect(t.areaName(a.name), isNot('muscle'));
      expect(areaReal(a), isNotEmpty);
      for (final n in a.names) {
        expect(DetailedTarget.byId, contains(n));
      }
    }
    for (final n in kUnderneath) {
      expect(DetailedTarget.byId, contains(n));
    }
  });

  test('every exercise with known parts opens on a side where its main part is drawn', () {
    for (final e in kExercises) {
      final work = areaWork(fit.sharesOf(e), fit.detailedTargetsOf(e.id));
      if (work.isEmpty) continue;
      final main = mainArea(work, e.primary)!;
      for (final art in [maleBody, femaleBody]) {
        expect(art.areaPaths(main).any((d) => (svgPath(d).getBounds().center.dx > bodySplitX) == main.back), isTrue,
            reason: e.name);
      }
    }
  });

  test('the figure follows the profile, can be chosen alone, is saved and is cleared', () async {
    expect(fit.figure, 'male');
    fit.updateProfile(sex: 'female');
    expect(currentBody.id, 'f');
    fit.setBodyFigure('male');
    expect(currentBody.id, 'm');
    expect(fit.profile.sex, 'female');
    final saved = fit.toJson();
    expect(saved['figure'], 'male');
    fit.resetAllData();
    expect(fit.bodyFigure, '');
    fit.profile.open.add('sex');
    fit.setBodyFigure('female');
    expect(fit.lacks('sex'), isTrue);
    expect(currentBody.id, 'f');
  });

  testWidgets('every body in the app is the person\'s own', (tester) async {
    fit.setBodyFigure('female');
    await tester.pumpWidget(_app(Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          const BodyMap(selected: {}),
          const BodyHeatMap(intensity: {}),
          const BodyRecoveryMap(recovery: {}),
          const BodyUntrainedMap(days: {}),
          const MiniBody(sets: {'chest': 1}, height: 40),
          const BodyHeatArt(gc: GymColors.dark, intensity: {}, width: 100),
          const BodyZoneArt(muscles: ['chest'], height: 60),
          const MuscleTargetCard(primary: 'chest', secondary: []),
          CustomPaint(painter: MuscleFigurePainter(gc: GymColors.dark, muscle: 'chest')),
        ]),
      ),
    )));
    final painters = [for (final p in tester.widgetList<CustomPaint>(find.byType(CustomPaint))) p.painter];
    final arts = [
      for (final p in painters)
        if (p is BodyPainter) p.art.id else if (p is MuscleFigurePainter) p.art.id,
    ];
    expect(arts, hasLength(9));
    expect(arts.toSet(), {'f'});
    await tester.pump(const Duration(seconds: 1));
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart') || f.path.contains('lib/catalog/')) continue;
      expect(f.readAsStringSync(), isNot(matches(RegExp(r'\b(maleBody|femaleBody|muscleFills|bodyBaseLite)\b'))), reason: f.path);
    }
  });

  for (final (size, scale) in [(const Size(320, 640), 1.6), (const Size(360, 780), 1.3), (const Size(393, 852), 1.0)]) {
    testWidgets('the explorer works at ${size.width} x$scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final handle = tester.ensureSemantics();
      fit.profile.open.add('sex');
      final incline = kExercises.firstWhere((e) => e.id == '3TZduzM');
      await tester.pumpWidget(_app(
        Scaffold(
          body: SingleChildScrollView(
            child: MuscleTargetCard(
                primary: incline.primary,
                secondary: incline.secondary,
                shares: fit.sharesOf(incline),
                targets: const ['muscle:pectoralis-major-clavicular', 'muscle:pectoralis-minor']),
          ),
        ),
        scale: scale,
      ));
      expect(find.text('Upper chest'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel(t.zoomBody));
      await _settle(tester);
      expect(find.text('Chest, 3 parts'), findsOneWidget);
      expect(find.text('Pectoralis major, clavicular part'), findsOneWidget);
      expect(find.textContaining('Pectoralis minor'), findsOneWidget);
      expect(find.text(t.areaMost), findsOneWidget);
      expect(find.text(t.areaNone), findsOneWidget);

      final picture = find.byWidgetPredicate((w) => w is CustomPaint && w.painter is BodyPainter);
      BodyPainter painter() => tester.widget<CustomPaint>(picture.last).painter! as BodyPainter;
      expect(painter().areas[BodyArea.chestUpper], GymColors.dark.ember);
      expect(painter().areas.containsKey(BodyArea.chestLower), isFalse);
      expect(painter().color('chest'), isNot(GymColors.dark.ember));

      final box = tester.renderObject<RenderBox>(picture.last);
      const at = Offset(bodyFrontX + 18, 91);
      final scaleBy = box.size.width / kBodyFront.width;
      await tester.tapAt(box.localToGlobal((at - kBodyFront.topLeft) * scaleBy));
      await _settle(tester);
      expect(find.text('Upper chest, works most here'), findsOneWidget);
      expect(painter().focus, {BodyArea.chestUpper});

      await tester.ensureVisible(find.text('Lower chest'));
      await tester.pump();
      await tester.tap(find.text('Lower chest'));
      await _settle(tester);
      expect(painter().focus, {BodyArea.chestLower});
      expect(find.text(t.areaNoneLine('Lower chest')), findsOneWidget);

      await tester.ensureVisible(find.text('Outer back of the upper arm'));
      await tester.pump();
      await tester.tap(find.text('Outer back of the upper arm'));
      await _settle(tester);
      expect(painter().crop, kBodyBack);

      expect(painter().art.id, 'm');
      await tester.tap(find.text(t.figureWoman));
      await _settle(tester);
      expect(painter().art.id, 'f');
      expect(fit.lacks('sex'), isTrue);
      expect(tester.takeException(), isNull);
      handle.dispose();
    });

    testWidgets('sets per part at ${size.width} x$scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(_app(
          const MuscleExplorer(primary: 'shoulders', sets: {MusclePart.shoulderFront: 4.5, MusclePart.shoulderSide: 1}, week: true),
          scale: scale));
      await _settle(tester);
      expect(find.text('4.5 sets'), findsOneWidget);
      expect(find.text('1 set'), findsOneWidget);
      expect(find.text('0 sets'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('screen readers can choose a part on the picture', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(const MuscleExplorer(primary: 'shoulders', shares: {MusclePart.shoulderSide: 1})));
    await _settle(tester);
    final node = find.semantics.byLabel('Side of the shoulder, works most here');
    expect(node, findsOne);
    tester.semantics.performAction(node, SemanticsAction.tap);
    await _settle(tester);
    final picture = find.byWidgetPredicate((w) => w is CustomPaint && w.painter is BodyPainter);
    expect((tester.widget<CustomPaint>(picture).painter! as BodyPainter).focus, {BodyArea.shoulderSide});
    handle.dispose();
  });
}
