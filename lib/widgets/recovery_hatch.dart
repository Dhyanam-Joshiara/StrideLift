import 'package:flutter/material.dart';

import '../catalog/body_art.dart';
import '../catalog/body_svg.dart';
import '../theme/app_colors.dart';
import 'body_map.dart';
import 'svg_icon.dart';

class RecoveryHatch extends CustomPainter {
  RecoveryHatch({required this.gc, required this.muscles, BodyArt? art}) : art = art ?? currentBody;

  final GymColors gc;
  final Set<String> muscles;
  final BodyArt art;

  @override
  void paint(Canvas canvas, Size size) {
    if (muscles.isEmpty) return;
    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..scale(size.width / bodyViewW);
    clipMuscles(canvas, art);
    final area = Path();
    for (final id in muscles) {
      for (final d in art.fills[id] ?? const <String>[]) {
        area.addPath(svgPath(d), Offset.zero);
      }
    }
    canvas.clipPath(area);
    hatch(canvas, const Rect.fromLTWH(0, 0, bodyViewW, bodyViewH), gc.bg, gap: 13, width: 3.6);
    canvas.restore();
  }

  static void hatch(Canvas canvas, Rect box, Color color, {required double gap, required double width}) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..strokeWidth = width
      ..isAntiAlias = true;
    for (var x = box.left - box.height; x < box.right; x += gap) {
      canvas.drawLine(Offset(x, box.bottom), Offset(x + box.height, box.top), paint);
    }
  }

  @override
  bool shouldRepaint(RecoveryHatch old) =>
      old.gc != gc || old.art != art || old.muscles.length != muscles.length || !old.muscles.containsAll(muscles);
}

class HatchSwatch extends StatelessWidget {
  const HatchSwatch({super.key, required this.color, this.hatched = false});

  final Color color;
  final bool hatched;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(3),
        child: CustomPaint(size: const Size(20, 12), painter: _Swatch(color, hatched ? context.gc.bg : null)),
      );
}

class _Swatch extends CustomPainter {
  _Swatch(this.color, this.line);

  final Color color;
  final Color? line;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = color);
    if (line case final c?) RecoveryHatch.hatch(canvas, Offset.zero & size, c, gap: 5, width: 1.5);
  }

  @override
  bool shouldRepaint(_Swatch old) => old.color != color || old.line != line;
}
