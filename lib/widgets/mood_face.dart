import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/mood_scale.dart';

class MoodFace extends StatelessWidget {
  const MoodFace(this.value, {super.key, this.size = 36, this.strong = true});

  final int value;
  final double size;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return CustomPaint(
      size: Size.square(size),
      painter: _FacePainter(
        value: value.clamp(1, 5),
        disc: strong ? moodColor(value) : moodSoftColor(gc, value),
        edge: strong ? kInk.withValues(alpha: 0.55) : moodColor(value),
        lines: strong ? kInk : gc.text,
      ),
    );
  }
}

class _FacePainter extends CustomPainter {
  const _FacePainter({required this.value, required this.disc, required this.edge, required this.lines});

  final int value;
  final Color disc;
  final Color edge;
  final Color lines;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    final c = Offset(s / 2, s / 2);
    final rim = s * 0.035;
    canvas.drawCircle(c, s / 2 - rim / 2, Paint()..color = disc);
    canvas.drawCircle(
        c,
        s / 2 - rim / 2,
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = rim);
    final line = Paint()
      ..color = lines
      ..style = PaintingStyle.stroke
      ..strokeWidth = s * 0.075
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final fill = Paint()..color = lines;
    Offset at(double x, double y) => Offset(s * x, s * y);

    for (final (x, side) in [(0.34, -1.0), (0.66, 1.0)]) {
      if (value == 5) {
        canvas.drawPath(
            Path()
              ..moveTo(s * (x - 0.075), s * 0.42)
              ..quadraticBezierTo(s * x, s * 0.31, s * (x + 0.075), s * 0.42),
            line);
      } else {
        canvas.drawCircle(at(x, value == 1 ? 0.45 : 0.41), s * 0.055, fill);
      }
      if (value == 1) {
        canvas.drawLine(at(x + side * 0.09, 0.34), at(x - side * 0.06, 0.275), line..strokeWidth = s * 0.06);
        line.strokeWidth = s * 0.075;
      }
    }

    final (y, bend, half) = switch (value) {
      1 => (0.745, -0.2, 0.17),
      2 => (0.69, -0.1, 0.16),
      3 => (0.65, 0.0, 0.15),
      4 => (0.61, 0.14, 0.18),
      _ => (0.55, 0.0, 0.23),
    };
    if (value == 5) {
      canvas.drawPath(
          Path()
            ..moveTo(s * (0.5 - half), s * y)
            ..lineTo(s * (0.5 + half), s * y)
            ..cubicTo(s * (0.5 + half), s * 0.86, s * (0.5 - half), s * 0.86, s * (0.5 - half), s * y)
            ..close(),
          Paint()..color = lines);
      return;
    }
    canvas.drawPath(
        Path()
          ..moveTo(s * (0.5 - half), s * y)
          ..quadraticBezierTo(s * 0.5, s * (y + bend), s * (0.5 + half), s * y),
        line);
  }

  @override
  bool shouldRepaint(_FacePainter old) =>
      old.value != value || old.disc != disc || old.edge != edge || old.lines != lines;
}
