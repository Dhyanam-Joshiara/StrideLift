import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui';

const kLineArt = {
  'ab-wheel',
  'active-hang',
  'adv-tuck-back-lever',
  'adv-tuck-front-lever',
  'adv-tuck-planche',
  'advanced-shrimp-squat',
  'arch-hang',
  'archer-pull-up',
  'archer-push-up',
  'arm-circles',
  'arnold-press',
  'assault-bike',
  'assisted-chin-up',
  'assisted-dip',
  'assisted-dip-kneeling',
  'assisted-pistol-squat',
  'assisted-pull-up',
  'assisted-squat',
  'back-extension',
  'ball-curl-leg-raised',
  'ball-seated-curl',
  'ball-side-bend',
  'band-biceps-curl',
  'band-calf-raise',
  'band-chest-fly',
  'band-muscle-up',
  'band-pull-apart',
  'band-reverse-fly',
  'band-upright-row',
  'banded-clamshell',
  'banded-dead-bug',
  'banded-donkey-kick',
  'banded-face-pull',
  'banded-fire-hydrant',
  'banded-frog-pump',
  'banded-glute-bridge',
  'banded-hip-thrust',
  'banded-kickback',
  'banded-lat-pulldown',
  'banded-lateral-walk',
  'banded-monster-walk',
  'banded-overhead-pull-apart',
  'banded-pallof-press',
  'banded-row',
  'banded-seated-hip-abduction',
  'banded-squat',
  'banded-standing-hip-abduction',
  'banded-woodchop',
  'bar-muscle-up',
  'barbell-behind-head-triceps-extension',
  'barbell-bench-front-squat',
  'barbell-bench-squat',
  'barbell-bent-arm-pullover',
  'barbell-bulgarian-split-squat',
  'barbell-close-grip-curl',
  'barbell-concentration-curl',
  'barbell-decline-wide-grip-press',
  'barbell-decline-wide-grip-pullover',
  'barbell-floor-press',
  'barbell-front-raise',
  'barbell-front-raise-and-pullover',
  'barbell-glute-bridge',
  'barbell-hack-squat',
  'barbell-incline-triceps-extension',
  'barbell-lunge',
  'barbell-one-arm-snatch',
  'barbell-one-leg-squat',
  'barbell-rear-delt-row',
  'barbell-reverse-lunge',
  'barbell-row',
  'barbell-seated-calf-raise',
  'barbell-seated-overhead-press',
  'barbell-seated-overhead-triceps-extension',
  'barbell-step-up',
  'barbell-wide-bench-press',
  'barbell-wide-squat',
  'battle-ropes',
  'bayesian-cable-curl',
  'bear-crawl',
  'bear-plank',
  'belt-squat',
  'bench-dip',
  'bench-leg-raise',
  'bench-press',
  'bicep-curl',
  'bicycle-crunch',
  'bird-dog',
  'bodyweight-cossack-squat',
  'bodyweight-romanian-deadlift',
  'bodyweight-single-leg-calf-raise',
  'bodyweight-single-leg-deadlift',
  'bodyweight-split-squat',
  'bodyweight-squat',
  'bodyweight-tricep-extension',
  'box-jump',
  'bulgarian-split-squat',
  'burpee',
  'burpee-broad-jump',
  'butterfly-stretch',
  'cable-bent-over-rear-delt-raise',
  'cable-chest-press',
  'cable-cross-body-triceps-extension',
  'cable-crunch',
  'cable-curl',
  'cable-external-rotation',
  'cable-fly',
  'cable-front-raise',
  'cable-high-to-low-fly',
  'cable-high-to-low-press',
  'cable-incline-triceps-extension',
  'cable-internal-rotation',
  'cable-kickback',
  'cable-kneeling-concentration-extension',
  'cable-lateral-raise',
  'cable-lift',
  'cable-low-to-high-fly',
  'cable-low-to-high-press',
  'cable-lying-close-grip-curl',
  'cable-lying-curl',
  'cable-lying-triceps-extension',
  'cable-pallof-hold',
  'cable-preacher-curl',
  'cable-pull-through',
  'cable-rear-delt-fly',
  'cable-rear-delt-row',
  'cable-romanian-deadlift',
  'cable-shoulder-press',
  'cable-shrug',
  'cable-side-bend',
  'cable-squat',
  'cable-standing-hip-abduction',
  'cable-standing-hip-adduction',
  'cable-triceps-kickback',
  'cable-upright-row',
  'cable-woodchop',
  'cable-y-raise',
  'calf-raise',
  'captains-chair-knee-raise',
  'cat-cow-stretch',
  'chair-dip',
  'chair-pose',
  'chest-dip',
  'chest-supported-row',
  'childs-pose',
  'chin-up',
  'clamshell',
  'close-grip-bench-press',
  'close-grip-lat-pulldown',
  'cobra-pose',
  'commando-pull-up',
  'concentration-curl',
  'copenhagen-plank',
  'corpse-pose',
  'cossack-squat',
  'crab-walk',
  'cross-body-crunch',
  'cross-body-hammer-curl',
  'cross-body-shoulder-stretch',
  'crunch',
  'curtsy-lunge',
  'cycling',
  'dead-bug',
  'dead-hang',
  'deadlift',
  'decline-bench-press',
  'decline-chest-press-machine',
  'decline-close-grip-skull-press',
  'decline-dumbbell-press',
  'decline-push-up',
  'decline-sit-up',
  'deep-squat',
  'deficit-reverse-lunge',
  'diamond-push-up',
  'donkey-calf-raise',
  'donkey-calf-raise-bodyweight',
  'donkey-kick',
  'doorway-chest-stretch',
  'doorway-row',
  'downward-dog',
  'drag-curl',
  'dragon-flag',
  'dumbbell-around-pullover',
  'dumbbell-bench-press',
  'dumbbell-bench-squat',
  'dumbbell-bent-over-row',
  'dumbbell-close-grip-press',
  'dumbbell-curtsy-lunge',
  'dumbbell-decline-fly',
  'dumbbell-farmer-carry',
  'dumbbell-glute-bridge',
  'dumbbell-hammer-preacher-curl',
  'dumbbell-hip-thrust',
  'dumbbell-incline-row',
  'dumbbell-lateral-lunge',
  'dumbbell-lying-triceps-extension',
  'dumbbell-one-arm-preacher-curl',
  'dumbbell-overhead-tricep-extension',
  'dumbbell-preacher-curl',
  'dumbbell-pullover',
  'dumbbell-reverse-curl',
  'dumbbell-romanian-deadlift',
  'dumbbell-seated-one-leg-calf-raise',
  'dumbbell-shrug',
  'dumbbell-side-bend',
  'dumbbell-skull-crusher',
  'dumbbell-squat',
  'dumbbell-sumo-deadlift',
  'dumbbell-sumo-squat',
  'dumbbell-upright-row',
  'dumbbell-wrist-curl',
  'eccentric-pistol-squat',
  'eight-limb-pose',
  'elliptical',
  'explosive-push-up',
  'ez-bar-curl',
  'face-pull',
  'farmer-carry',
  'fast-feet',
  'feet-elevated-pike-push-up',
  'fire-hydrant',
  'flat-cable-fly',
  'flat-dumbbell-fly',
  'flutter-kick',
  'forward-lunge',
  'freestanding-handstand',
  'frog-pump',
  'frog-stand',
  'front-foot-elevated-split-squat',
  'front-raise',
  'front-squat',
  'full-back-lever',
  'full-front-lever',
  'full-planche',
  'glute-bridge',
  'glute-bridge-march',
  'glute-focused-back-extension',
  'goblet-squat',
  'good-morning',
  'hack-squat',
  'half-burpee',
  'half-kneeling-cable-pulldown',
  'half-kneeling-pallof-press',
  'hammer-curl',
  'hamstring-stretch',
  'handgrip',
  'handstand-push-up',
  'hanging-knee-raise',
  'hanging-leg-raise',
  'heel-elevated-goblet-squat',
  'heel-tap',
  'high-cable-curl',
  'high-knees',
  'high-pull-up',
  'hiking',
  'hindu-push-up',
  'hip-abduction-machine',
  'hip-adduction-machine',
  'hip-airplane',
  'hip-thrust',
  'hollow-body-hold',
  'hollow-rock',
  'human-flag-hold',
  'inchworm',
  'incline-bench-press',
  'incline-cable-fly',
  'incline-chest-press-machine',
  'incline-dumbbell-curl',
  'incline-dumbbell-fly',
  'incline-dumbbell-hammer-press',
  'incline-dumbbell-press',
  'incline-hammer-curl',
  'incline-push-up',
  'inverted-row',
  'jm-press',
  'jump-rope',
  'jump-squat',
  'jumping-jack',
  'kettlebell-arnold-press',
  'kettlebell-clean-and-press',
  'kettlebell-front-squat',
  'kettlebell-goblet-squat',
  'kettlebell-halo',
  'kettlebell-high-pull',
  'kettlebell-lunge-pass-through',
  'kettlebell-one-arm-military-press',
  'kettlebell-overhead-triceps-extension',
  'kettlebell-push-press',
  'kettlebell-reverse-lunge',
  'kettlebell-romanian-deadlift',
  'kettlebell-russian-twist',
  'kettlebell-seated-military-press',
  'kettlebell-shrug',
  'kettlebell-side-bend',
  'kettlebell-single-arm-row',
  'kettlebell-single-leg-deadlift',
  'kettlebell-snatch',
  'kettlebell-sumo-deadlift',
  'kettlebell-swing',
  'kettlebell-turkish-get-up',
  'kettlebell-two-arm-military-press',
  'kettlebell-windmill',
  'knee-push-up',
  'kneeling-hip-flexor-stretch',
  'l-sit-hold',
  'l-sit-pull-up',
  'landmine-press',
  'landmine-romanian-deadlift',
  'landmine-rotation',
  'landmine-squat',
  'lat-pulldown',
  'lateral-lunge',
  'lateral-raise',
  'lateral-shuffle',
  'leg-curl',
  'leg-extension',
  'leg-press',
  'leg-press-calf-raise',
  'leg-swings-stretch',
  'low-lunge-pose',
  'lying-hamstring-walkout',
  'lying-leg-curl',
  'lying-leg-raise',
  'lying-rear-lateral-raise',
  'machine-biceps-curl',
  'machine-chest-press',
  'machine-crunch',
  'machine-glute-kickback',
  'machine-hip-thrust',
  'machine-lateral-raise',
  'machine-row',
  'machine-shoulder-press',
  'machine-triceps-extension',
  'meadows-row',
  'mountain-climber',
  'narrow-stance-squat',
  'negative-dip',
  'negative-pull-up',
  'negative-push-up',
  'neutral-grip-floor-press',
  'neutral-grip-pull-up',
  'nordic-curl',
  'nordic-hamstring-curl',
  'one-arm-dumbbell-row',
  'one-arm-push-up',
  'one-leg-front-lever',
  'outdoor-cycling',
  'outdoor-hike',
  'outdoor-run',
  'outdoor-walk',
  'overhead-press',
  'overhead-squat',
  'overhead-tricep-extension',
  'pallof-press',
  'parallel-bar-support-hold',
  'pec-deck',
  'pendlay-row',
  'pike-push-up',
  'pistol-squat',
  'planche-lean',
  'plank',
  'plank-jack',
  'plank-shoulder-tap',
  'plate-front-raise',
  'prayer-pose',
  'preacher-curl',
  'prone-t-raise',
  'prone-y-raise',
  'pseudo-planche-push-up',
  'pull-up',
  'push-press',
  'push-up',
  'push-up-shoulder-tap',
  'rack-pull',
  'raised-arms-pose',
  'rear-delt-fly',
  'reverse-crunch',
  'reverse-curl',
  'reverse-grip-bench-press',
  'reverse-grip-lat-pulldown',
  'reverse-grip-triceps-pushdown',
  'reverse-hyperextension',
  'reverse-lunge',
  'reverse-pec-deck',
  'reverse-snow-angel',
  'ring-ab-rollout',
  'ring-bicep-curl',
  'ring-chest-fly',
  'ring-chin-up',
  'ring-dip',
  'ring-face-pull',
  'ring-hamstring-curl',
  'ring-l-sit',
  'ring-muscle-up',
  'ring-pull-up',
  'ring-push-up',
  'ring-row',
  'ring-support-hold',
  'ring-tricep-extension',
  'rocking-calf-raise',
  'romanian-deadlift',
  'rope-hammer-curl',
  'rope-tricep-pushdown',
  'rowing',
  'running',
  'russian-twist',
  'sandbag-lunge',
  'scapula-dips',
  'scapular-pull-up',
  'scapular-push-up',
  'seal-jack',
  'seated-cable-fly',
  'seated-calf-raise',
  'seated-dumbbell-curl',
  'seated-dumbbell-press',
  'seated-forward-fold-stretch',
  'seated-knee-tuck',
  'seated-leg-curl',
  'seated-row',
  'shrimp-squat',
  'shrug',
  'side-lying-hip-abduction',
  'side-lying-leg-raise',
  'side-plank',
  'side-plank-hip-dip',
  'single-arm-cable-curl',
  'single-arm-cable-fly',
  'single-arm-cable-pushdown',
  'single-arm-cable-row',
  'single-arm-dumbbell-bench-press',
  'single-arm-dumbbell-shoulder-press',
  'single-arm-dumbbell-tricep-extension',
  'single-dumbbell-skullcrusher',
  'single-leg-box-squat',
  'single-leg-calf-raise',
  'single-leg-glute-bridge',
  'single-leg-romanian-deadlift',
  'sissy-squat',
  'sit-up',
  'skater-hop',
  'skater-squat',
  'skierg',
  'skin-the-cat',
  'skull-crusher',
  'sled-pull',
  'sled-push',
  'smith-bulgarian-split-squat',
  'smith-close-grip-bench-press',
  'smith-good-morning',
  'smith-hack-squat',
  'smith-incline-bench-press',
  'smith-machine-bench-press',
  'smith-machine-hip-thrust',
  'smith-machine-reverse-lunge',
  'smith-machine-romanian-deadlift',
  'smith-machine-split-squat',
  'smith-machine-squat',
  'smith-rear-delt-row',
  'smith-reverse-calf-raise',
  'smith-shoulder-press',
  'smith-shrug',
  'smith-upright-row',
  'spider-curl',
  'split-squat',
  'sprawl',
  'squat',
  'squat-thrust',
  'squat-to-overhead-reach',
  'stability-ball-hamstring-curl',
  'stair-climber',
  'standing-calf-raise',
  'standing-dumbbell-press',
  'standing-forward-fold',
  'standing-quad-stretch',
  'step-down',
  'step-up',
  'stork-stance-curl',
  'straddle-back-lever',
  'straddle-front-lever',
  'straddle-planche',
  'straight-arm-pulldown',
  'sumo-deadlift',
  'superman',
  'superman-hold',
  'swim',
  'swimming',
  't-bar-row',
  'tate-press',
  'toe-touch',
  'towel-hamstring-curl',
  'towel-pull-up',
  'towel-row',
  'trap-bar-deadlift',
  'treadmill-incline-walk',
  'tree-pose',
  'triangle-pose',
  'tricep-kickback',
  'tricep-pushdown',
  'tuck-back-lever',
  'tuck-front-lever',
  'tuck-human-flag',
  'tuck-planche',
  'typewriter-push-up',
  'upright-row',
  'v-bar-pushdown',
  'v-up',
  'walking',
  'walking-lunge',
  'wall-ball',
  'wall-calf-stretch',
  'wall-handstand-hold',
  'wall-handstand-push-up',
  'wall-push-up',
  'wall-sit',
  'wall-walk',
  'warrior-two',
  'weighted-bench-dip',
  'weighted-chin-up',
  'weighted-crunch',
  'weighted-dip',
  'weighted-inverted-row',
  'weighted-plank',
  'weighted-pull-up',
  'weighted-push-up',
  'weighted-russian-twist',
  'weighted-shrimp-squat',
  'weighted-sissy-squat',
  'wide-grip-barbell-curl',
  'wide-grip-lat-pulldown',
  'wide-push-up',
  'wide-row',
  'worlds-greatest-stretch',
  'wrist-curl',
  'wrist-extension',
  'wrist-prep',
  'yuris-shoulder-band-warmup',
  'zercher-squat',
  'zottman-curl',
};

class LineFrame {
  LineFrame._(this._data, this._outline, this._detail, this._main, this._helpers, this._fibres);

  final ByteData _data;
  final int _outline;
  final int _detail;
  final int _main;
  final int _helpers;
  final int _fibres;

  late final Path outline = LineArt._lines(_Reader(_data, _outline));
  late final Path detail = LineArt._lines(_Reader(_data, _detail));
  late final Path main = LineArt._lines(_Reader(_data, _main))..fillType = PathFillType.evenOdd;
  late final Path helpers = LineArt._lines(_Reader(_data, _helpers))..fillType = PathFillType.evenOdd;
  late final Path fibres = LineArt._lines(_Reader(_data, _fibres));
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

  bool held = false;

  int get stillFrame => forward && !held ? (frames.length * 0.3).round() : frames.length - 1;

  static LineArt parse(ByteData data) {
    final r = _Reader(data);
    if (r.byte() != 0x4C || r.byte() != 0x32) throw const FormatException('line art');
    final width = (r.byte() | r.byte() << 8).toDouble();
    final count = r.byte();
    final flags = r.byte(), forward = flags & 1 == 1, round = flags & 2 == 2;
    final arrows = [for (var i = r.byte(); i > 0; i--) _arrow(r.line())];
    final frames = <LineFrame>[];
    for (var i = 0; i < count; i++) {
      final outline = r.at;
      r.skipLines(measure: true);
      final detail = r.at;
      r.skipLines();
      final main = r.at;
      r.skipLines();
      final helpers = r.at;
      r.skipLines();
      final fibres = r.at;
      r.skipLines();
      frames.add(LineFrame._(data, outline, detail, main, helpers, fibres));
    }
    if (frames.isEmpty) throw const FormatException('line art');
    var bounds = r.seen;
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

  void paint(Canvas canvas, Size size, {required Color ink, required Color work, required Color help, double? t, double pad = 0.05, double strength = 1}) {
    if (size.isEmpty || bounds.isEmpty) return;
    final gap = size.shortestSide * pad;
    final k = math.min((size.width - gap * 2) / bounds.width, (size.height - gap * 2) / bounds.height);
    if (k <= 0) return;
    final now = t == null ? (frame: stillFrame, effort: true, arrow: 0.0) : at(t);
    final f = frames[now.frame];
    final px = (k * 4).clamp(size.shortestSide < 90 ? 0.8 : 1.15, 3.2);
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
      ..drawPath(f.helpers, Paint()..color = help.withValues(alpha: math.min(1, help.a * (now.effort ? 0.78 : 0.62) * strength)))
      ..drawPath(f.main, Paint()..color = work.withValues(alpha: math.min(1, work.a * (now.effort ? 0.9 : 0.7) * strength)));
    if (k > 0.12) {
      canvas
        ..drawPath(f.fibres, line(Color.lerp(work, const Color(0xFF000000), 0.5)!.withValues(alpha: work.a * 0.55), px * 0.6))
        ..drawPath(f.detail, line(ink, px * 0.6));
    }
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
  _Reader(this._data, [this.at = 0]);

  final ByteData _data;
  int at;
  int _left = 1 << 30, _top = 1 << 30, _right = -(1 << 30), _bottom = -(1 << 30);

  Rect get seen => _right < _left ? Rect.zero : Rect.fromLTRB(_left / 4, _top / 4, _right / 4, _bottom / 4);

  int byte() => _data.getUint8(at++);

  void skipLines({bool measure = false}) {
    for (var i = number(); i > 0; i--) {
      var x = 0, y = 0;
      for (var n = number(); n > 0; n--) {
        if (!measure) {
          while (byte() > 127) {}
          while (byte() > 127) {}
          continue;
        }
        x += _signed();
        y += _signed();
        if (x < _left) _left = x;
        if (x > _right) _right = x;
        if (y < _top) _top = y;
        if (y > _bottom) _bottom = y;
      }
    }
  }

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
    return n.isOdd ? -((n + 1) ~/ 2) : n ~/ 2;
  }

  List<Offset> line() {
    var x = 0, y = 0;
    return [
      for (var i = number(); i > 0; i--)
        Offset((x += _signed()) / 4, (y += _signed()) / 4),
    ];
  }
}
