import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';

class RoadPicture extends StatefulWidget {
  const RoadPicture({super.key});

  @override
  State<RoadPicture> createState() => _RoadPictureState();
}

class _RoadPictureState extends State<RoadPicture> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final _go = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  bool _begun = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_begun) return;
    _begun = true;
    lookStill(context) ? _c.value = 1 : _c.forward();
  }

  @override
  void dispose() {
    _go.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    return Semantics(
      image: true,
      label: t.hmRoadSaid,
      child: RepaintBoundary(
        child: AnimatedBuilder(
          animation: _go,
          builder: (context, _) => CustomPaint(
            size: Size.infinite,
            painter: _RoadPainter(
              share: _go.value,
              scaler: scaler,
              style: DefaultTextStyle.of(context)
                  .style
                  .merge(AppTheme.f(14, weight: FontWeight.w600, color: Colors.white, height: 1.2)),
              words: (you: t.hmRoadYou, lift: t.hmRoadLift, run: t.hmRoadRun, medal: t.hmRoadMedal, race: t.hmRoadRace),
            ),
          ),
        ),
      ),
    );
  }
}

typedef _Words = ({String you, String lift, String run, String medal, String race});

class _RoadPainter extends CustomPainter {
  const _RoadPainter({required this.share, required this.scaler, required this.style, required this.words});

  final double share;
  final TextScaler scaler;
  final TextStyle style;
  final _Words words;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.height < 60 || size.width < 120) return;
    final w = size.width, h = size.height;
    final tall = h >= 235 * scaler.scale(1).clamp(1.0, 1.2);
    final top = tall ? math.max(32.0, h * 0.14) : 32.0;
    final low = h - (tall ? math.max(26.0, h * 0.1) : 22.0);
    final gap = tall ? (low - top) / 2 : low - top;
    final r = gap / 2;
    final right = w - math.max(28.0, w * 0.07) - r, left = math.max(28.0, w * 0.07) + r;
    final road = Path()
      ..moveTo(-30, top)
      ..lineTo(right, top)
      ..arcTo(Rect.fromCircle(center: Offset(right, top + r), radius: r), -math.pi / 2, math.pi, false);
    if (tall) {
      road
        ..lineTo(left, top + gap)
        ..arcTo(Rect.fromCircle(center: Offset(left, top + gap + r), radius: r), -math.pi / 2, -math.pi, false)
        ..lineTo(w + 30, low);
    } else {
      road.lineTo(-30, low);
    }
    Paint pen(Color c, double thick) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thick
      ..color = c;
    canvas.drawPath(road, pen(kTrackDeep, 28));
    final metric = road.computeMetrics().first;
    final here = 30 + w * 0.36;
    final at = here * share;
    final dash = pen(Colors.white, 2.6)..strokeCap = StrokeCap.round;
    for (var d = here + 34; d < metric.length; d += 11) {
      canvas.drawPath(metric.extractPath(d, math.min(d + 4, metric.length)), dash);
    }
    canvas.drawPath(metric.extractPath(0, at), pen(kBib, 20));

    void stop(Offset o, LookIconData icon) {
      canvas.drawCircle(o, 17, Paint()..color = Colors.white);
      paintLookIcon(canvas, icon, Rect.fromCenter(center: o, width: 22, height: 22), color: kInk, accent: kTrack);
    }

    void say(String text, Offset o, Alignment from, {FontWeight weight = FontWeight.w600}) {
      final p = TextPainter(
          text: TextSpan(text: text, style: style.copyWith(fontWeight: weight)),
          textDirection: TextDirection.ltr,
          textScaler: scaler,
          maxLines: 1)
        ..layout();
      final x = o.dx - p.width * (from.x + 1) / 2, y = o.dy - p.height * (from.y + 1) / 2;
      p.paint(canvas, Offset(x.clamp(8.0, math.max(8.0, w - p.width - 8)), y));
      p.dispose();
    }

    final first = Offset(right + r, top + r);
    stop(first, LookIcons.barbell);
    say(words.lift, first - Offset(25, tall ? 0 : -9), Alignment.centerRight);
    if (tall) {
      final run = Offset(w * 0.5, top + gap), medal = Offset(left - r, top + gap + r), race = Offset(w * 0.68, low);
      stop(run, LookIcons.shoe);
      say(words.run, run - const Offset(0, 22), Alignment.bottomCenter);
      stop(medal, LookIcons.medal);
      say(words.medal, medal + const Offset(25, 0), Alignment.centerLeft);
      stop(race, LookIcons.finish);
      say(words.race, race - const Offset(0, 22), Alignment.bottomCenter);
    }
    final you = Offset(at - 30, top);
    canvas.drawCircle(you, 26, Paint()..color = Colors.white);
    canvas.drawCircle(you, 22, Paint()..color = kBib);
    paintLookIcon(canvas, LookIcons.run, Rect.fromCenter(center: you, width: 28, height: 28), color: kInk, accent: kInk);
    if (share > 0.98) say(words.you, Offset(you.dx, top + 30), Alignment.topCenter, weight: FontWeight.w700);
  }

  @override
  bool shouldRepaint(_RoadPainter old) =>
      old.share != share || old.scaler != scaler || old.words != words || old.style != style;
}

class RoadStrip extends StatelessWidget {
  const RoadStrip({super.key, required this.at, required this.stops});

  final int at;
  final int stops;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(end: stops < 2 ? 0 : at / (stops - 1)),
        duration: Duration(milliseconds: lookStill(context) ? 0 : 400),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) =>
            CustomPaint(size: const Size(double.infinity, 34), painter: _StripPainter(v, stops, Directionality.of(context) == TextDirection.rtl)),
      );
}

class _StripPainter extends CustomPainter {
  const _StripPainter(this.at, this.stops, this.rtl);

  final double at;
  final int stops;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final y = size.height / 2;
    const from = 17.0;
    final to = size.width - 17;
    Paint pen(Color c) => Paint()
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = c;
    canvas.drawLine(Offset(from - 6, y), Offset(to + 6, y), pen(kTrackDeep));
    final x = from + (to - from) * at;
    for (var i = 0; i < stops; i++) {
      final s = from + (to - from) * i / math.max(1, stops - 1);
      if (s > x) canvas.drawCircle(Offset(s, y), 3, Paint()..color = Colors.white);
    }
    canvas.drawLine(Offset(from - 6, y), Offset(x, y), pen(kBib)..strokeWidth = 10);
    canvas.drawCircle(Offset(x, y), 16, Paint()..color = Colors.white);
    canvas.drawCircle(Offset(x, y), 13, Paint()..color = kBib);
    canvas.save();
    if (rtl) {
      canvas.translate(x, 0);
      canvas.scale(-1, 1);
      canvas.translate(-x, 0);
    }
    paintLookIcon(canvas, LookIcons.run, Rect.fromCenter(center: Offset(x, y), width: 18, height: 18), color: kInk, accent: kInk);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_StripPainter old) => old.at != at || old.stops != stops || old.rtl != rtl;
}
