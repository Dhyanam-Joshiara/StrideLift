import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_kit.dart';

class Laps extends StatelessWidget {
  const Laps({super.key, required this.weeks, required this.share, required this.title, this.summary = '', this.foot = '', this.onTap});

  static const most = 12;

  final int weeks;
  final double share;
  final String title;
  final String summary;
  final String foot;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final full = share >= 1;
    final before = math.max(0, weeks - (full ? 1 : 0));
    final older = math.max(0, before - (most - 1));
    final shown = before - older;
    final still = lookStill(context);
    final cells = [
      if (older > 0)
        FittedBox(
            fit: BoxFit.scaleDown,
            child: Text('+${older + 1}',
                maxLines: 1, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text).copyWith(fontFeatures: kTabular))),
      for (var i = older > 0 ? 1 : 0; i < shown; i++) CustomPaint(painter: _LapPainter(gc, 1, false)),
      TweenAnimationBuilder<double>(
        tween: Tween(end: share.clamp(0.0, 1.0)),
        duration: Duration(milliseconds: still ? 0 : 600),
        curve: Curves.easeInOutCubic,
        builder: (context, v, _) => CustomPaint(painter: _LapPainter(gc, v, true)),
      ),
    ];
    return Semantics(
      container: true,
      button: onTap != null,
      label: [title, summary, foot].where((w) => w.isNotEmpty).join(', '),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
              Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3)),
              if (summary.isNotEmpty)
                Text(summary, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
            ]),
            const SizedBox(height: 10),
            for (var row = 0; row < cells.length; row += 6) ...[
              if (row > 0) const SizedBox(height: 7),
              Row(children: [
                for (var i = row; i < row + 6; i++)
                  Expanded(
                    child: i < cells.length
                        ? Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 3),
                            child: Center(child: SizedBox(width: 44, height: 26, child: cells[i])),
                          )
                        : const SizedBox(),
                  ),
              ]),
            ],
            if (foot.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(foot, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
            ],
          ]),
        ),
      ),
    );
  }
}

class _LapPainter extends CustomPainter {
  const _LapPainter(this.gc, this.share, this.open);

  final GymColors gc;
  final double share;
  final bool open;

  @override
  void paint(Canvas canvas, Size size) {
    final color = gc.iconSolid;
    final box = Rect.fromCenter(center: size.center(Offset.zero), width: size.width, height: size.width * 0.52);
    if (!open || share >= 1) {
      canvas.drawRRect(RRect.fromRectAndRadius(box, Radius.circular(box.height / 2)), Paint()..color = color);
      return;
    }
    final inner = box.deflate(2.5);
    final r = inner.height / 2;
    final track = Path()
      ..moveTo(inner.center.dx, inner.top)
      ..lineTo(inner.right - r, inner.top)
      ..arcToPoint(Offset(inner.right - r, inner.bottom), radius: Radius.circular(r))
      ..lineTo(inner.left + r, inner.bottom)
      ..arcToPoint(Offset(inner.left + r, inner.top), radius: Radius.circular(r))
      ..close();
    final metric = track.computeMetrics().first;
    final dash = Paint()
      ..color = gc.textSecondary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2;
    final n = (metric.length / 8).round();
    final step = metric.length / n;
    for (var i = 0; i < n; i++) {
      canvas.drawPath(metric.extractPath(step * i, step * i + step * 0.55), dash);
    }
    if (share <= 0) return;
    canvas.drawPath(
        metric.extractPath(0, metric.length * share),
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5);
  }

  @override
  bool shouldRepaint(_LapPainter old) => old.gc != gc || old.share != share || old.open != open;
}
