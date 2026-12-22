import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class TrackLanes extends StatelessWidget {
  const TrackLanes({super.key, this.progress = 0, this.lanes = 4, this.line, this.lit});

  final double progress;
  final int lanes;
  final Color? line;
  final Color? lit;

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: progress.clamp(0.0, 1.0)),
        duration: Duration(milliseconds: still ? 0 : 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => CustomPaint(
          painter: _LanesPainter(v, lanes, line ?? kLaneLine, lit ?? kBib),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

class TrackCard extends StatelessWidget {
  const TrackCard({super.key, required this.child, this.progress = 0, this.padding = const EdgeInsets.all(20), this.height});

  final Widget child;
  final double progress;
  final EdgeInsets padding;
  final double? height;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ColoredBox(
          color: kTrack,
          child: SizedBox(
            height: height,
            child: Stack(children: [
              Positioned.fill(child: TrackLanes(progress: progress)),
              Padding(padding: padding, child: child),
            ]),
          ),
        ),
      );
}

class _LanesPainter extends CustomPainter {
  const _LanesPainter(this.progress, this.lanes, this.line, this.lit);

  final double progress;
  final int lanes;
  final Color line;
  final Color lit;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final gap = (size.height * 0.105).clamp(9.0, 20.0);
    final center = Offset(size.width - size.height * 0.42, size.height * 0.5);
    final thin = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..shader = LinearGradient(
        colors: [line.withValues(alpha: 0), line.withValues(alpha: 0), line],
        stops: const [0, 0.42, 0.72],
      ).createShader(Offset.zero & size);
    final inner = size.height * 0.5 - gap * (lanes - 0.2);
    Path lane(double r) => Path()
      ..moveTo(-20, center.dy - r)
      ..lineTo(center.dx, center.dy - r)
      ..arcTo(Rect.fromCircle(center: center, radius: r), -math.pi / 2, math.pi, false)
      ..lineTo(-20, center.dy + r);
    for (var i = 0; i <= lanes; i++) {
      canvas.drawPath(lane(math.max(4, inner + gap * i)), thin);
    }
    if (progress <= 0) return;
    final bend = Path()..addArc(Rect.fromCircle(center: center, radius: inner + gap * (lanes - 0.5)), -math.pi / 2, math.pi);
    final metric = bend.computeMetrics().first;
    final at = metric.length * progress;
    canvas.drawPath(
      metric.extractPath(0, at),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = gap - 5
        ..strokeCap = StrokeCap.round
        ..color = lit,
    );
  }

  @override
  bool shouldRepaint(_LanesPainter old) =>
      old.progress != progress || old.lanes != lanes || old.line != line || old.lit != lit;
}
