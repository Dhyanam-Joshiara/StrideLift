import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../catalog/medal_look.dart';
import '../theme/app_theme.dart';

const _lockedMetal = MedalMetal(0x84868b, 0xcfd1d4, 0xd9dadd, 0x7b7d82, 0x0c0c0e);
const _lockedGem = 0x55575d;
const _centre = Offset(200, 200);

class PaintedMedal extends StatelessWidget {
  const PaintedMedal({super.key, required this.look, required this.size, this.locked = false});

  final MedalLook look;
  final double size;
  final bool locked;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: size,
        height: size,
        child: RepaintBoundary(child: CustomPaint(painter: PaintedMedalPainter(look, locked: locked))),
      );
}

Color _rgb(int v) => Color(0xFF000000 | v);

Color _dark(int v, double by) => Color.lerp(_rgb(v), Colors.black, by)!;

Color _light(int v, double by) => Color.lerp(_rgb(v), Colors.white, by)!;

Path _rounded(List<Offset> points, double radius) {
  final path = Path();
  for (var i = 0; i < points.length; i++) {
    final at = points[i];
    final before = points[(i - 1 + points.length) % points.length] - at;
    final after = points[(i + 1) % points.length] - at;
    final from = at + before / before.distance * math.min(radius, before.distance / 2);
    final to = at + after / after.distance * math.min(radius, after.distance / 2);
    i == 0 ? path.moveTo(from.dx, from.dy) : path.lineTo(from.dx, from.dy);
    path.quadraticBezierTo(at.dx, at.dy, to.dx, to.dy);
  }
  return path..close();
}

List<Offset> _polar(int count, double Function(int i) radius, [double turn = 0]) => [
      for (var i = 0; i < count; i++)
        _centre + Offset.fromDirection(-math.pi / 2 + turn + i * 2 * math.pi / count, radius(i)),
    ];

Path medalOutline(MedalShape shape) => switch (shape) {
      MedalShape.hex => _rounded(const [
          Offset(200, 49),
          Offset(338, 125),
          Offset(338, 275),
          Offset(200, 351),
          Offset(62, 275),
          Offset(62, 125),
        ], 36),
      MedalShape.round => Path()..addOval(Rect.fromCircle(center: _centre, radius: 153)),
      MedalShape.shield => Path()
        ..moveTo(200, 46)
        ..quadraticBezierTo(262, 68, 320, 66)
        ..quadraticBezierTo(342, 66, 342, 90)
        ..lineTo(342, 196)
        ..cubicTo(342, 280, 272, 330, 200, 356)
        ..cubicTo(128, 330, 58, 280, 58, 196)
        ..lineTo(58, 90)
        ..quadraticBezierTo(58, 66, 80, 66)
        ..quadraticBezierTo(138, 68, 200, 46)
        ..close(),
      MedalShape.octagon => _rounded(_polar(8, (_) => 162, math.pi / 8), 24),
      MedalShape.scallop => Path()
        ..addPolygon(_polar(180, (i) => 148 + 8 * math.cos(i * 2 * math.pi * 12 / 180)), true),
      MedalShape.squircle => Path()
        ..addRRect(RRect.fromRectAndRadius(Rect.fromCircle(center: _centre, radius: 141), const Radius.circular(78))),
      MedalShape.pentagon =>
        _rounded([for (final p in _polar(5, (_) => 172)) p + const Offset(0, 14)], 38),
      MedalShape.diamond => _rounded(_polar(4, (_) => 182), 52),
      MedalShape.burst => _rounded(_polar(32, (i) => i.isEven ? 161 : 143), 9),
    };

Path _inset(Path path, double by) {
  final m = Matrix4.identity()
    ..translateByDouble(_centre.dx, _centre.dy, 0, 1)
    ..scaleByDouble(by, by, 1, 1)
    ..translateByDouble(-_centre.dx, -_centre.dy, 0, 1);
  return path.transform(m.storage);
}

Paint _sheen(List<Color> colors, [List<double>? stops]) => Paint()
  ..shader = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: colors,
    stops: stops,
  ).createShader(Rect.fromCircle(center: _centre, radius: 160));

class PaintedMedalPainter extends CustomPainter {
  PaintedMedalPainter(this.look, {this.locked = false, this.scale = 1, this.back});

  final MedalLook look;
  final bool locked;
  final double scale;
  final List<String>? back;

  @override
  void paint(Canvas canvas, Size size) {
    final metal = locked ? _lockedMetal : look.metal;
    final gem = look.gem == null ? null : (locked ? _lockedGem : look.gem!);
    final unit = math.min(size.width, size.height) / 400 * scale;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(unit);
    canvas.translate(-_centre.dx, -_centre.dy);

    final outer = medalOutline(look.shape);
    canvas.drawPath(
      outer,
      _sheen([_light(metal.lip, 0.35), _rgb(metal.base), _rgb(metal.lip), _dark(metal.base, 0.38)],
          const [0, 0.38, 0.62, 1]),
    );
    canvas.drawPath(outer, _line(_dark(metal.base, 0.45), 3));
    canvas.drawPath(
        _inset(outer, 0.935), _sheen([_dark(metal.base, 0.3), _rgb(metal.base), _light(metal.lip, 0.3)]));
    canvas.drawPath(
        _inset(outer, 0.905), _sheen([_light(metal.lip, 0.4), _rgb(metal.lip), _dark(metal.base, 0.18)]));

    if (gem != null) {
      final ring = _inset(outer, 0.875);
      canvas.drawPath(ring, Paint()..color = _rgb(gem));
      canvas.save();
      canvas.clipPath(ring);
      canvas.drawRect(
        Rect.fromCircle(center: _centre, radius: 180),
        Paint()
          ..shader = SweepGradient(
            colors: [
              for (var i = 0; i <= 48; i++)
                i.isEven ? Colors.white.withValues(alpha: 0.34) : Colors.black.withValues(alpha: 0.30),
            ],
          ).createShader(Rect.fromCircle(center: _centre, radius: 180)),
      );
      canvas.restore();
      canvas.drawPath(_inset(outer, 0.75), _sheen([_dark(metal.base, 0.25), _light(metal.lip, 0.35)]));
    } else {
      canvas.drawPath(
          _inset(outer, 0.855), _sheen([_dark(metal.base, 0.22), _rgb(metal.base), _light(metal.lip, 0.35)]));
      canvas.drawPath(
          _inset(outer, 0.79), _sheen([_light(metal.lip, 0.35), _rgb(metal.lip), _dark(metal.base, 0.2)]));
    }

    final plate = _inset(outer, gem != null ? 0.72 : 0.755);
    canvas.drawPath(
        plate, _sheen([_rgb(metal.plateTop), _rgb(metal.plateLow), _rgb(metal.plateTop), _rgb(metal.plateLow)],
            const [0, 0.34, 0.6, 1]));
    canvas.save();
    canvas.clipPath(plate);
    final dim = metal.plateLow < 0x333333 ? 0.4 : 1.0;
    Color white(double a) => Colors.white.withValues(alpha: a * dim);
    canvas.drawRect(
      Rect.fromCircle(center: _centre, radius: 180),
      Paint()
        ..shader = SweepGradient(
          transform: const GradientRotation(math.pi * 0.12),
          colors: [white(0), white(0.42), white(0), white(0), white(0.34), white(0), white(0)],
          stops: const [0, 0.09, 0.2, 0.46, 0.57, 0.7, 1],
        ).createShader(Rect.fromCircle(center: _centre, radius: 180)),
    );
    canvas.restore();
    canvas.drawPath(plate, _line(_dark(metal.base, 0.35).withValues(alpha: 0.55), 2.5));

    final lines = back;
    if (lines == null) {
      _face(canvas, metal);
    } else {
      _engrave(canvas, metal, lines);
    }
    canvas.restore();
  }

  Paint _line(Color color, double width) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..color = color;

  void _face(Canvas canvas, MedalMetal metal) {
    final icon = String.fromCharCode(look.icon.codePoint);
    final label = look.label;
    TextStyle iconStyle(double size) =>
        TextStyle(fontFamily: look.icon.fontFamily, package: look.icon.fontPackage, fontSize: size, height: 1);
    if (label.isEmpty) {
      _stamp(canvas, metal, icon, iconStyle(136), _centre);
      return;
    }
    _stamp(canvas, metal, icon, iconStyle(92), const Offset(200, 155));
    _stamp(
      canvas,
      metal,
      label,
      TextStyle(
        fontFamily: AppTheme.round,
        fontSize: label.length > 3 ? 62 : 72,
        fontWeight: FontWeight.w900,
        height: 1,
      ),
      const Offset(200, 244),
    );
  }

  void _stamp(Canvas canvas, MedalMetal metal, String text, TextStyle style, Offset at) {
    void draw(Color color, Offset nudge) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style.copyWith(color: color)),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, at + nudge - Offset(painter.width / 2, painter.height / 2));
      painter.dispose();
    }

    final dim = metal.plateLow < 0x333333;
    draw(dim ? Colors.black.withValues(alpha: 0.7) : Colors.white.withValues(alpha: 0.75), const Offset(2.5, 3));
    draw(_dark(metal.ink, 0.45), const Offset(-1.2, -1.5));
    draw(_rgb(metal.ink), Offset.zero);
  }

  void _engrave(Canvas canvas, MedalMetal metal, List<String> lines) {
    final painters = [
      for (final (i, text) in lines.indexed)
        TextPainter(
          text: TextSpan(
            text: text,
            style: TextStyle(
              fontFamily: AppTheme.round,
              fontSize: i == 0 ? 27 : (i == lines.length - 1 ? 17 : 21),
              fontWeight: FontWeight.w800,
              letterSpacing: i == lines.length - 1 ? 3 : 0.5,
              color: _rgb(metal.ink),
              height: 1.15,
            ),
          ),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          maxLines: 2,
          ellipsis: '…',
        )..layout(maxWidth: 178),
    ];
    var y = 200 - (painters.fold(0.0, (s, p) => s + p.height) + 14 * (painters.length - 1)) / 2;
    for (final p in painters) {
      p.paint(canvas, Offset(200 - p.width / 2, y));
      y += p.height + 14;
      p.dispose();
    }
  }

  @override
  bool shouldRepaint(PaintedMedalPainter old) =>
      old.look != look || old.locked != locked || old.scale != scale || old.back?.join() != back?.join();
}

class PaintedMedalSpin extends StatefulWidget {
  const PaintedMedalSpin({
    super.key,
    required this.look,
    required this.back,
    required this.size,
    this.locked = false,
    this.spinIn = false,
  });

  final MedalLook look;
  final List<String> back;
  final double size;
  final bool locked;
  final bool spinIn;

  @override
  State<PaintedMedalSpin> createState() => _PaintedMedalSpinState();
}

class _PaintedMedalSpinState extends State<PaintedMedalSpin> with SingleTickerProviderStateMixin {
  late final AnimationController _yaw = AnimationController.unbounded(vsync: this);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (widget.spinIn && !_still) {
      _yaw.value = -math.pi * 2;
      _to(0, 1400);
    }
  }

  bool get _still => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  void _to(double target, [int ms = 700]) {
    if (_still) {
      _yaw.value = target;
    } else {
      _yaw.animateTo(target, duration: Duration(milliseconds: ms), curve: Curves.easeOutCubic);
    }
  }

  @override
  void dispose() {
    _yaw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        HapticFeedback.selectionClick();
        _to(((_yaw.value / math.pi).round() + 1) * math.pi);
      },
      onPanStart: (_) => _yaw.stop(),
      onPanUpdate: (d) => _yaw.value += d.delta.dx * 0.017,
      onPanEnd: (d) {
        final flung = _yaw.value + d.velocity.pixelsPerSecond.dx * 0.004;
        _to((flung / math.pi).round() * math.pi);
      },
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: AnimatedBuilder(
          animation: _yaw,
          builder: (context, _) {
            final front = math.cos(_yaw.value) >= 0;
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0014)
                ..rotateY(front ? _yaw.value : _yaw.value + math.pi),
              child: CustomPaint(
                painter: PaintedMedalPainter(
                  widget.look,
                  locked: widget.locked,
                  scale: 1.15,
                  back: front ? null : widget.back,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
