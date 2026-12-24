import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/mood_scale.dart';
import 'look_kit.dart';

class BigFace extends StatelessWidget {
  const BigFace(this.value, {super.key, this.size = 128, this.color = kInk, this.disc, this.label});

  factory BigFace.disc(int value, {Key? key, double size = 50, bool chosen = false, String? label}) =>
      BigFace(value, key: key, size: size, disc: chosen ? const Color(0xFFFFFFFF) : moodColor(value), label: label);

  final int? value;
  final double size;
  final Color color;
  final Color? disc;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final to = _Face.of(value);
    final face = TweenAnimationBuilder<_Face>(
      tween: _FaceTween(end: to),
      duration: Duration(milliseconds: lookStill(context) ? 0 : 220),
      curve: Curves.easeOutCubic,
      builder: (context, face, _) => CustomPaint(
        size: Size.square(size),
        painter: _BigFacePainter(face, color, disc),
      ),
    );
    final said = label;
    return said == null ? ExcludeSemantics(child: face) : Semantics(image: true, label: said, child: face);
  }
}

class _Face {
  const _Face(this.eye, this.smile, this.brow, this.y, this.half, this.pull, this.bend, this.open, this.mouth, this.ring);

  final double eye;
  final double smile;
  final double brow;
  final double y;
  final double half;
  final double pull;
  final double bend;
  final double open;
  final double mouth;
  final double ring;

  static _Face of(int? value) => switch (value) {
        null => const _Face(41, 0, 0, 65, 4, 1.3, 0, 0, 0, 1),
        <= 1 => const _Face(45, 0, 1, 74.5, 17, 5.7, -13.3, 0, 1, 0),
        2 => const _Face(41, 0, 0, 69, 16, 5.3, -6.7, 0, 1, 0),
        3 => const _Face(41, 0, 0, 65, 15, 5, 0, 0, 1, 0),
        4 => const _Face(41, 0, 0, 61, 18, 6, 9.3, 0, 1, 0),
        _ => const _Face(42, 1, 0, 55, 23, 23, 31, 1, 1, 0),
      };

  static _Face lerp(_Face a, _Face b, double t) {
    double m(double x, double y) => lerpDouble(x, y, t)!;
    return _Face(m(a.eye, b.eye), m(a.smile, b.smile), m(a.brow, b.brow), m(a.y, b.y), m(a.half, b.half), m(a.pull, b.pull),
        m(a.bend, b.bend), m(a.open, b.open), m(a.mouth, b.mouth), m(a.ring, b.ring));
  }
}

class _FaceTween extends Tween<_Face> {
  _FaceTween({super.end});

  @override
  _Face lerp(double t) => _Face.lerp(begin!, end!, t);
}

class _BigFacePainter extends CustomPainter {
  const _BigFacePainter(this.face, this.color, this.disc);

  final _Face face;
  final Color color;
  final Color? disc;

  @override
  void paint(Canvas canvas, Size size) {
    final f = face;
    final round = disc;
    final whole = round != null || f.ring > 0;
    final view = whole ? lerpDouble(64, 100, round != null ? 1 : f.ring)! : 64.0;
    canvas.scale(size.width / view);
    canvas.translate((view - 100) / 2, (view - 100) / 2);
    Paint line(double w, [double alpha = 1]) => Paint()
      ..color = color.withValues(alpha: alpha.clamp(0.0, 1.0))
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (round != null) {
      canvas.drawCircle(const Offset(50, 50), 48, Paint()..color = round);
      canvas.drawCircle(const Offset(50, 50), 48, line(3.5));
    } else if (f.ring > 0) {
      canvas.drawCircle(const Offset(50, 50), 46, line(5, f.ring));
    }
    for (final (x, side) in [(34.0, -1.0), (66.0, 1.0)]) {
      final half = 7.5 * f.smile;
      canvas.drawPath(
          Path()
            ..moveTo(x - half - 0.01, f.eye)
            ..quadraticBezierTo(x, f.eye - 11 * f.smile, x + half + 0.01, f.eye),
          line(11 - 3.5 * f.smile));
      if (f.brow > 0) {
        canvas.drawLine(Offset(x + side * 9, 34), Offset(x - side * 6, 27.5), line(6, f.brow));
      }
    }
    if (f.mouth <= 0) return;
    final a = Offset(50 - f.half, f.y), b = Offset(50 + f.half, f.y);
    final top = f.bend * (1 - f.open);
    final mouth = Path()
      ..moveTo(a.dx, a.dy)
      ..cubicTo(50 - f.pull, f.y + f.bend, 50 + f.pull, f.y + f.bend, b.dx, b.dy);
    if (f.open > 0) {
      mouth.cubicTo(50 + f.pull, f.y + top, 50 - f.pull, f.y + top, a.dx, a.dy);
      mouth.close();
      canvas.drawPath(mouth, Paint()..color = color.withValues(alpha: f.mouth));
    }
    canvas.drawPath(mouth, line(7.5 - 5.5 * f.open, f.mouth));
  }

  @override
  bool shouldRepaint(_BigFacePainter old) => old.face != face || old.color != color || old.disc != disc;
}
