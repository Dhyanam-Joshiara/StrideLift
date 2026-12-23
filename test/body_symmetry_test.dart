import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/body_art.dart';
import 'package:gymmane/catalog/body_svg.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/widgets/body_map.dart';
import 'package:gymmane/widgets/share_looks.dart';

typedef _Shot = ({int w, int h, List<int> rgba});

Future<_Shot> _paint(CustomPainter painter, Size size) async {
  final rec = ui.PictureRecorder();
  painter.paint(Canvas(rec), size);
  final img = await rec.endRecording().toImage(size.width.round(), size.height.round());
  final data = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
  return (w: img.width, h: img.height, rgba: data!.buffer.asUint8List());
}

Rect _ink(_Shot s, [int from = 0, int? to]) {
  var l = s.w, t = s.h, r = 0, b = 0;
  for (var y = 0; y < s.h; y++) {
    for (var x = from; x < (to ?? s.w); x++) {
      if (s.rgba[(y * s.w + x) * 4 + 3] < 20) continue;
      l = math.min(l, x);
      r = math.max(r, x + 1);
      t = math.min(t, y);
      b = math.max(b, y + 1);
    }
  }
  return Rect.fromLTRB(l.toDouble(), t.toDouble(), r.toDouble(), b.toDouble());
}

double _unlike(_Shot s, double cx) {
  var all = 0, off = 0;
  for (var y = 0; y < s.h; y += 2) {
    for (var x = 2; x < cx - 2; x += 2) {
      final a = (y * s.w + x) * 4, b = (y * s.w + (2 * cx - x).round() - 1) * 4;
      if (s.rgba[a + 3] == 0 && s.rgba[b + 3] == 0) continue;
      all++;
      if ([for (var i = 0; i < 4; i++) (s.rgba[a + i] - s.rgba[b + i]).abs()].reduce(math.max) > 60) off++;
    }
  }
  return off / all;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const colours = [Color(0xFFFF0000), Color(0xFF00FF00), Color(0xFF0000FF), Color(0xFFFFFF00), Color(0xFF00FFFF)];
  final ids = maleBody.fills.keys.toList();
  Color paint(String id) => colours[ids.indexOf(id) % colours.length];

  for (final art in [maleBody, femaleBody]) {
    BodyPainter painter(Rect? crop) => BodyPainter(gc: GymColors.dark, art: art, token: '', color: paint, crop: crop);

    testWidgets('${art.id}: front and back are centred, uncut and equally tall', (tester) async {
      await tester.runAsync(() async {
        const size = Size(bodySideW * 2, bodyViewH * 2);
        final boxes = <Rect>[];
        for (final view in [kBodyFront, kBodyBack]) {
          final shot = await _paint(painter(view), size);
          final box = _ink(shot);
          boxes.add(box);
          expect((box.left - (size.width - box.right)).abs(), lessThan(size.width * 0.01));
          expect((box.top - (size.height - box.bottom)).abs(), lessThan(size.height * 0.01));
          expect(box.left, greaterThan(2));
          expect(box.top, greaterThan(0));
          expect(box.right, lessThan(size.width - 2));
          expect(box.bottom, lessThan(size.height));
          expect(_unlike(shot, size.width / 2), lessThan(0.09));
        }
        expect((boxes.first.top - boxes.last.top).abs(), lessThanOrEqualTo(2));
        expect((boxes.first.bottom - boxes.last.bottom).abs(), lessThanOrEqualTo(2));
      });
    });

    testWidgets('${art.id}: the pair has equal margins and stands on one line', (tester) async {
      await tester.runAsync(() async {
        const size = Size(bodyViewW * 2, bodyViewH * 2);
        for (final share in [false, true]) {
          fit.profile.sex = art.id == 'f' ? 'female' : 'male';
          final shot = await _paint(
              share ? ShareBodyPainter(muscles: const {'quads': 3, 'glutes': 2}, color: Colors.white, progress: 1) : painter(null), size);
          final front = _ink(shot, 0, (bodySplitX * 2).round()), back = _ink(shot, (bodySplitX * 2).round());
          final left = front.left, right = size.width - back.right, gap = back.left - front.right;
          expect((left - right).abs(), lessThan(size.width * 0.01));
          expect((gap - left - right).abs(), lessThan(size.width * 0.01));
          expect((front.top - back.top).abs(), lessThanOrEqualTo(2));
          expect((front.bottom - back.bottom).abs(), lessThanOrEqualTo(2));
        }
      });
    });
  }

  test('a tap on the middle of a muscle finds that muscle on both sides', () {
    for (final sex in ['male', 'female']) {
      fit.profile.sex = sex;
      for (final cx in [bodyFrontX, bodyBackX]) {
        final found = <String, Set<bool>>{};
        for (var y = 0.0; y < bodyViewH; y += 3) {
          for (var x = 2.0; x < 125; x += 3) {
            for (final side in [-1, 1]) {
              final id = muscleAt(Offset(cx + side * x, y));
              if (id != null) (found[id] ??= {}).add(side < 0);
            }
          }
        }
        expect(found.length, greaterThan(5));
        for (final e in found.entries) {
          expect(e.value, hasLength(2), reason: '$sex ${e.key}');
        }
      }
      expect(muscleAt(const Offset(bodyFrontX - 20, 100)), 'chest');
      expect(muscleAt(const Offset(bodyBackX - 22, 215)), 'glutes');
    }
  });
}
