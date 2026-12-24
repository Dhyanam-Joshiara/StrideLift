import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/load_picture.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_kit.dart';

class Loads extends StatelessWidget {
  const Loads({super.key, required this.kg, required this.amount, this.span = '', this.hidden = false, this.onTap});

  final double kg;
  final String amount;
  final String span;
  final bool hidden;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final load = hidden ? null : loadPicture(kg);
    if (load == null) return const SizedBox.shrink();
    final gc = context.gc;
    final auto = load.thing == LoadThing.auto;
    final like = [
      auto ? t.loadsAutos(load.count) : t.loadsRice(load.count),
      if (load.step > 1) t.loadsEach(load.step),
    ].join(' ');
    final n = load.pictures.ceil();
    final last = load.pictures - (n - 1);
    return Semantics(
      container: true,
      button: onTap != null,
      label: '$amount $span. $like',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.end, children: [
              DisplayScale(child: Text(amount, style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text))),
              if (span.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(span, style: AppTheme.f(15, weight: FontWeight.w600, color: gc.textSecondary)),
                ),
            ]),
            const SizedBox(height: 8),
            LayoutBuilder(builder: (context, box) {
              const gap = 3.0;
              final wide = math.min(n <= 4 ? 52.0 : 40.0, (box.maxWidth - gap * (n - 1)) / n);
              final size = Size(wide, wide * (auto ? 0.8 : 1));
              return Row(children: [
                for (var i = 0; i < n; i++) ...[
                  if (i > 0) const SizedBox(width: gap),
                  ClipRect(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      widthFactor: i == n - 1 ? last : 1,
                      child: CustomPaint(size: size, painter: auto ? _AutoPainter(gc.bright) : _RicePainter(gc.bright)),
                    ),
                  ),
                ],
              ]);
            }),
            const SizedBox(height: 8),
            Text(like, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ]),
        ),
      ),
    );
  }
}

class _AutoPainter extends CustomPainter {
  const _AutoPainter(this.bright);

  final bool bright;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 60);
    final dark = Paint()..color = bright ? kInk : const Color(0xFF05080F);
    final wheel = Paint()..color = bright ? kInk : const Color(0xFF7486A6);
    final green = Paint()..color = const Color(0xFF4CC38F);
    canvas.drawPath(
        Path()
          ..moveTo(17, 6)
          ..cubicTo(18, 4, 20, 3, 22, 3)
          ..lineTo(52, 3)
          ..cubicTo(55, 3, 57, 5, 57, 8)
          ..lineTo(57, 13)
          ..lineTo(13, 13)
          ..close(),
        Paint()..color = kBib);
    canvas.drawPath(
        Path()
          ..moveTo(13, 13)
          ..lineTo(17, 13)
          ..lineTo(11, 27)
          ..lineTo(7, 27)
          ..close(),
        Paint()..color = const Color(0xFFBFD9CE));
    canvas.drawRect(const Rect.fromLTWH(27, 13, 4, 14), dark);
    canvas.drawRect(const Rect.fromLTWH(52, 13, 5, 14), dark);
    canvas.drawPath(
        Path()
          ..moveTo(4, 27)
          ..cubicTo(4, 25, 6, 24, 8, 24)
          ..lineTo(15, 24)
          ..lineTo(15, 34)
          ..lineTo(26, 34)
          ..lineTo(26, 26)
          ..lineTo(57, 26)
          ..lineTo(57, 36)
          ..cubicTo(57, 38, 56, 39, 54, 39)
          ..lineTo(8, 39)
          ..cubicTo(5, 39, 3, 37, 3, 34)
          ..close(),
        green);
    canvas.drawRect(const Rect.fromLTWH(31, 20, 19, 6), dark);
    for (final x in [12.0, 47.0]) {
      canvas.drawCircle(Offset(x, 40), 6, wheel);
      canvas.drawCircle(Offset(x, 40), 2.3, Paint()..color = const Color(0xFFFFFFFF));
    }
  }

  @override
  bool shouldRepaint(_AutoPainter old) => old.bright != bright;
}

class _RicePainter extends CustomPainter {
  const _RicePainter(this.bright);

  final bool bright;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 24);
    final sack = Path()
      ..moveTo(6.5, 6.5)
      ..cubicTo(2.5, 11, 2.5, 18, 4.5, 21)
      ..cubicTo(6, 22.6, 18, 22.6, 19.5, 21)
      ..cubicTo(21.5, 18, 21.5, 11, 17.5, 6.5)
      ..close();
    canvas.drawPath(sack, Paint()..color = const Color(0xFFE9D9B4));
    canvas.drawPath(
        Path()
          ..moveTo(7, 2.2)
          ..lineTo(17, 2.2)
          ..lineTo(15.6, 5.6)
          ..lineTo(8.4, 5.6)
          ..close(),
        Paint()..color = const Color(0xFFE9D9B4));
    canvas.drawRRect(RRect.fromLTRBR(6.6, 5, 17.4, 7.2, const Radius.circular(1.1)), Paint()..color = const Color(0xFFC4482C));
    canvas.drawRRect(RRect.fromLTRBR(7.6, 11, 16.4, 18.5, const Radius.circular(1.4)), Paint()..color = const Color(0xFF14734A));
    final grain = Paint()..color = const Color(0xFFFFFFFF);
    for (final (x, y, turn) in [(10.2, 13.6, 0.7), (13.6, 13.9, -0.6), (11.8, 16.2, 0.1)]) {
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(turn);
      canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 1.3, height: 2.9), grain);
      canvas.restore();
    }
    if (bright) {
      canvas.drawPath(
          sack,
          Paint()
            ..color = const Color(0xFFBFA76E)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 0.8);
    }
  }

  @override
  bool shouldRepaint(_RicePainter old) => old.bright != bright;
}
