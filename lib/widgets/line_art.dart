import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

const kLineArt = {
  'barbell-row',
  'bench-dip',
  'bench-press',
  'bicep-curl',
  'cable-chest-press',
  'cable-curl',
  'cable-fly',
  'cable-high-to-low-fly',
  'cable-high-to-low-press',
  'cable-low-to-high-fly',
  'calf-raise',
  'chest-dip',
  'chin-up',
  'close-grip-bench-press',
  'crunch',
  'deadlift',
  'dumbbell-bench-press',
  'dumbbell-bent-over-row',
  'dumbbell-shrug',
  'ez-bar-curl',
  'face-pull',
  'flat-dumbbell-fly',
  'front-raise',
  'front-squat',
  'glute-bridge',
  'goblet-squat',
  'hammer-curl',
  'hanging-leg-raise',
  'hip-thrust',
  'incline-bench-press',
  'incline-dumbbell-curl',
  'incline-dumbbell-press',
  'lat-pulldown',
  'lateral-raise',
  'leg-curl',
  'leg-extension',
  'leg-press',
  'machine-chest-press',
  'one-arm-dumbbell-row',
  'overhead-press',
  'overhead-tricep-extension',
  'pec-deck',
  'plank',
  'preacher-curl',
  'pull-up',
  'push-up',
  'rear-delt-fly',
  'romanian-deadlift',
  'rope-tricep-pushdown',
  'russian-twist',
  'seated-dumbbell-press',
  'seated-row',
  'skull-crusher',
  'split-squat',
  'squat',
  'straight-arm-pulldown',
  'tricep-pushdown',
  'walking-lunge',
};

class LineFrame {
  const LineFrame(this.outline, this.detail, this.muscle);

  final Path outline;
  final Path detail;
  final Path muscle;
}

class LineArt {
  LineArt._(this.width, this.frames, this.arrows, this.bounds, {required this.forward, required this.round});

  static const height = 1000.0;
  static const _arrowHead = 19.0;

  final double width;
  final List<LineFrame> frames;
  final List<Path> arrows;
  final Rect bounds;
  final bool forward;
  final bool round;

  int get stillFrame => forward ? (frames.length * 0.3).round() : frames.length - 1;

  static LineArt parse(ByteData data) {
    final r = _Reader(data);
    if (r.byte() != 0x4C || r.byte() != 0x31) throw const FormatException('line art');
    final width = (r.byte() | r.byte() << 8).toDouble();
    final count = r.byte();
    final flags = r.byte(), forward = flags & 1 == 1, round = flags & 2 == 2;
    final arrows = [for (var i = r.byte(); i > 0; i--) _arrow(r.line())];
    final frames = [
      for (var i = 0; i < count; i++)
        LineFrame(_lines(r), _lines(r), _lines(r)..fillType = PathFillType.evenOdd),
    ];
    if (frames.isEmpty) throw const FormatException('line art');
    var bounds = frames.first.outline.getBounds();
    for (final f in frames.skip(1)) {
      bounds = bounds.expandToInclude(f.outline.getBounds());
    }
    for (final a in arrows) {
      bounds = bounds.expandToInclude(a.getBounds());
    }
    return LineArt._(width, frames, arrows, bounds.intersect(Rect.fromLTWH(0, 0, width, height)), forward: forward, round: round);
  }

  static Path _lines(_Reader r) {
    final path = Path();
    for (var i = r.number(); i > 0; i--) {
      addRound(path, r.line());
    }
    return path;
  }

  static Path _arrow(List<Offset> p) {
    final path = addRound(Path(), p);
    if (p.length < 2) return path;
    final tip = p.last, d = tip - p[math.max(0, p.length - 3)];
    final u = d / math.max(d.distance, 0.001), n = Offset(-u.dy, u.dx);
    final a = tip + n * _arrowHead - u * _arrowHead, b = tip - n * _arrowHead - u * _arrowHead;
    return path
      ..moveTo(a.dx, a.dy)
      ..lineTo(tip.dx, tip.dy)
      ..lineTo(b.dx, b.dy);
  }

  static Path addRound(Path path, List<Offset> p) {
    if (p.length < 2) return path;
    path.moveTo(p.first.dx, p.first.dy);
    final n = p.length, closed = n > 3 && (p.first - p.last).distance < 0.3;
    final long = [for (var i = 0; i < n - 1; i++) math.max((p[i + 1] - p[i]).distance, 1e-6)];
    final way = [for (var i = 0; i < n - 1; i++) (p[i + 1] - p[i]) / long[i]];
    Offset at(int i, int own) {
      final a = i > 0 ? i - 1 : (closed ? n - 2 : -1), b = i < n - 1 ? i : (closed ? 0 : -1);
      if (a < 0 || b < 0 || way[a].dx * way[b].dx + way[a].dy * way[b].dy < 0.62) return way[own];
      final t = way[a] * long[b] + way[b] * long[a];
      return t / math.max(t.distance, 1e-6);
    }

    for (var i = 0; i < n - 1; i++) {
      final from = p[i], to = p[i + 1], third = long[i] / 3;
      final c1 = (at(i, i) - way[i]) * third, c2 = (way[i] - at(i + 1, i)) * third;
      final bulge = math.max((c1 * 0.42 + c2 * 0.14).distance, math.max((c1 * 0.14 + c2 * 0.42).distance, (c1 + c2).distance * 0.375));
      final k = bulge > 0.55 ? 0.55 / bulge : 1.0;
      final a = from + way[i] * third + c1 * k, b = to - way[i] * third + c2 * k;
      path.cubicTo(a.dx, a.dy, b.dx, b.dy, to.dx, to.dy);
    }
    return path;
  }

  ({int frame, bool effort, double arrow}) at(double t) {
    final n = frames.length, hold = n * _hold, all = 2 * (n + hold);
    if (round) return (frame: ((t % 1) * n).floor().clamp(0, n - 1), effort: true, arrow: 0);
    final x = (t % 1) * all;
    final (int frame, bool second, double part) = x < hold
        ? (0, false, 0)
        : x < hold + n
            ? ((x - hold).floor(), false, (x - hold) / n)
            : x < 2 * hold + n
                ? (n - 1, true, 0)
                : (n - 1 - (x - 2 * hold - n).floor(), true, (x - 2 * hold - n) / n);
    final effort = second != forward && part > 0;
    return (frame: frame.clamp(0, n - 1), effort: effort, arrow: effort ? math.min(1, math.min(part, 1 - part) * 7) : 0);
  }

  static const _hold = 0.28;

  void paint(Canvas canvas, Size size, {required Color ink, required Color work, double? t, double pad = 0.05}) {
    if (size.isEmpty || bounds.isEmpty) return;
    final gap = size.shortestSide * pad;
    final k = math.min((size.width - gap * 2) / bounds.width, (size.height - gap * 2) / bounds.height);
    if (k <= 0) return;
    final now = t == null ? (frame: stillFrame, effort: true, arrow: 0.0) : at(t);
    final f = frames[now.frame];
    final px = (k * 4).clamp(1.15, 3.2);
    Paint line(Color c, double w) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = w / k;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(k)
      ..translate(-bounds.center.dx, -bounds.center.dy)
      ..drawPath(f.muscle, Paint()..color = work.withValues(alpha: work.a * (now.effort ? 0.72 : 0.5)));
    if (k > 0.12) canvas.drawPath(f.detail, line(ink, px * 0.6));
    canvas.drawPath(f.outline, line(ink, px));
    if (now.arrow > 0) {
      final c = work.withValues(alpha: work.a * now.arrow);
      for (final a in arrows) {
        canvas.drawPath(a, line(c, px * 1.35));
      }
    }
    canvas.restore();
  }
}

class _Reader {
  _Reader(this._data);

  final ByteData _data;
  int _at = 0;

  int byte() => _data.getUint8(_at++);

  int number() {
    var out = 0, shift = 0;
    while (true) {
      final b = byte();
      out |= (b & 127) << shift;
      if (b < 128) return out;
      shift += 7;
    }
  }

  int _signed() {
    final n = number();
    return (n >> 1) ^ -(n & 1);
  }

  List<Offset> line() {
    var x = 0, y = 0;
    return [
      for (var i = number(); i > 0; i--)
        Offset((x += _signed()) / 4, (y += _signed()) / 4),
    ];
  }
}
