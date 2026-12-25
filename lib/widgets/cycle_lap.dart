import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/cycle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'cycle_parts.dart' show cyclePhaseName;
import 'look/look_kit.dart';

const kNight = Color(0xFF22305A);
const kNightDeep = Color(0xFF34457A);
const kNightTone = GroundTone(kNight, kNightDeep, Color(0xFFFFFFFF), Color(0xFFD5DEF8));

Color cycleLapColor(CyclePhase p) => switch (p) {
      CyclePhase.period => const Color(0xFFFF8A85),
      CyclePhase.follicular => const Color(0xFF6FD79B),
      CyclePhase.ovulation => kBib,
      CyclePhase.luteal => const Color(0xFFA9BCFF),
    };

class CycleLap extends StatelessWidget {
  const CycleLap({super.key, this.child});

  final Widget? child;

  static const band = 28.0;

  @override
  Widget build(BuildContext context) {
    final today = fit.cycleToday;
    final log = fit.cycle;
    final start = log.startedBy(today)?.start;
    final guess = log.guess(today).$1;
    final day = start == null ? null : cycleDays(start, today);
    return LayoutBuilder(builder: (context, box) {
      final wide = math.min(box.maxWidth, 420.0);
      final high = wide * (lookBig(context) ? 0.68 : 0.606);
      return Center(
        child: SizedBox(
          width: wide,
          height: high,
          child: CustomPaint(
            painter: _LapPainter(
              parts: guess?.parts ?? const [],
              total: guess?.usual ?? 0,
              at: day,
              number: AppTheme.f(15, weight: FontWeight.w800, color: kInk, height: 1),
            ),
            child: Padding(padding: const EdgeInsets.all(band + 14), child: Center(child: child)),
          ),
        ),
      );
    });
  }
}

class _LapPainter extends CustomPainter {
  const _LapPainter({required this.parts, required this.total, required this.at, required this.number});

  final List<(CyclePhase, int, int)> parts;
  final int total;
  final int? at;
  final TextStyle number;

  static const _band = CycleLap.band;
  static const _dot = 18.0;

  @override
  void paint(Canvas canvas, Size size) {
    const inset = _dot + 1;
    final box = Rect.fromLTRB(inset, inset, size.width - inset, size.height - inset);
    final r = box.height / 2;
    final path = Path()
      ..moveTo(box.center.dx, box.top)
      ..lineTo(box.right - r, box.top)
      ..arcToPoint(Offset(box.right - r, box.bottom), radius: Radius.circular(r))
      ..lineTo(box.left + r, box.bottom)
      ..arcToPoint(Offset(box.left + r, box.top), radius: Radius.circular(r))
      ..close();
    final lap = path.computeMetrics().first;
    Paint line(Color c, double w) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = w;
    canvas.drawPath(path, line(const Color(0xFF16224A), _band + 5));
    if (parts.isEmpty || total <= 0) {
      canvas.drawPath(path, line(kNightDeep, _band));
      return;
    }
    double place(num day) => lap.length * day / total;
    for (final (phase, from, to) in parts) {
      final a = place(from) + 3, b = place(math.min(to, total)) - 3;
      if (b > a) canvas.drawPath(lap.extractPath(a, b), line(cycleLapColor(phase), _band));
    }
    final day = at;
    if (day == null) return;
    final spot = lap.getTangentForOffset(place(math.min(day, total - 1) + 0.5))!.position;
    canvas
      ..drawCircle(spot, _dot, Paint()..color = kInk)
      ..drawCircle(spot, _dot - 3.5, Paint()..color = const Color(0xFFFFFFFF));
    final text = TextPainter(text: TextSpan(text: '${day + 1}', style: number), textDirection: TextDirection.ltr)..layout();
    final k = math.min(1.0, 21 / text.width);
    canvas
      ..save()
      ..translate(spot.dx, spot.dy)
      ..scale(k);
    text.paint(canvas, Offset(-text.width / 2, -text.height / 2));
    canvas.restore();
    text.dispose();
  }

  @override
  bool shouldRepaint(_LapPainter old) => old.at != at || old.total != total || '${old.parts}' != '$parts';
}

class CycleLegend extends StatelessWidget {
  const CycleLegend({super.key});

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final two = lookBig(context) || box.maxWidth < 320;
        Widget name(CyclePhase p) => Row(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(color: cycleLapColor(p), borderRadius: BorderRadius.circular(4)),
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(cyclePhaseName(p),
                    style: AppTheme.f(13, weight: FontWeight.w600, color: kNightTone.text, height: 1.2)),
              ),
            ]);
        return ExcludeSemantics(
          child: two
              ? Wrap(runSpacing: 8, children: [
                  for (final p in CyclePhase.values) SizedBox(width: box.maxWidth / 2, child: name(p)),
                ])
              : Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  for (final p in CyclePhase.values) Flexible(child: name(p)),
                ]),
        );
      });
}
