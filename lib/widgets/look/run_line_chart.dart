import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import 'line_track.dart' show LineKind;
import 'look_icon.dart';
import 'look_kit.dart';

class ChartLine {
  const ChartLine({
    required this.values,
    required this.write,
    this.name = '',
    this.kind = LineKind.run,
    this.icon,
    this.lowIsGood = false,
  });

  final List<double?> values;
  final String Function(double value) write;
  final String name;
  final LineKind kind;
  final LookIconData? icon;
  final bool lowIsGood;
}

class ChartGoal {
  const ChartGoal({required this.value, required this.title, this.detail = '', this.onTap});

  final double value;
  final String title;
  final String detail;
  final VoidCallback? onTap;
}

class RunLineChart extends StatefulWidget {
  const RunLineChart({
    super.key,
    required this.labels,
    required this.lines,
    required this.said,
    this.goal,
    this.tone,
    this.single = '',
    this.height = 190,
    this.onOpen,
  }) : assert(lines.length == 1 || lines.length == 2);

  final List<String> labels;
  final List<ChartLine> lines;
  final String said;
  final ChartGoal? goal;
  final GroundTone? tone;
  final String single;
  final double height;
  final void Function(int line, int at)? onOpen;

  @override
  State<RunLineChart> createState() => _RunLineChartState();
}

class _RunLineChartState extends State<RunLineChart> {
  int? _at;

  static const _foot = 26.0;

  int get _count => widget.labels.length;

  double get _tail => widget.goal != null && widget.lines.length == 1 ? 60 : 26;

  bool _known(int i) => widget.lines.any((l) => i < l.values.length && l.values[i] != null);

  int? _near(double x, double width) {
    int? best;
    var gap = double.infinity;
    for (var i = 0; i < _count; i++) {
      if (!_known(i)) continue;
      final d = (x - _x(i, width)).abs();
      if (d < gap) (gap, best) = (d, i);
    }
    return best;
  }

  double _x(int i, double width) => _count < 2 ? width / 2 : 20 + (width - 20 - _tail) * i / (_count - 1);

  void _read(double x, double width) {
    final at = _near(x, width);
    if (at != _at) setState(() => _at = at);
  }

  int? _next(int by) {
    var i = (_at ?? (by > 0 ? -1 : _count)) + by;
    while (i >= 0 && i < _count && !_known(i)) {
      i += by;
    }
    return i >= 0 && i < _count ? i : null;
  }

  String _said(int i) => [
        widget.labels[i],
        for (final l in widget.lines)
          if (l.values[i] case final v?) '${l.name.isEmpty ? '' : '${l.name} '}${l.write(v)}',
      ].join(', ');

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final tone = widget.tone;
    final text = tone?.text ?? gc.text;
    final soft = tone?.soft ?? gc.textSecondary;
    final two = widget.lines.length == 2;
    final at = _at;
    final filled = [
      for (var i = 0; i < _count; i++)
        if (_known(i)) i,
    ];
    final later = _next(1), earlier = _next(-1);
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.25);
    final foot = _foot * scaler.scale(10) / 10;
    final band = _band(foot);
    final height = band * widget.lines.length + foot;
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: scaler),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: widget.said,
        value: at == null ? null : _said(at),
        increasedValue: at == null || later == null ? null : _said(later),
        decreasedValue: at == null || earlier == null ? null : _said(earlier),
        onIncrease: later == null ? null : () => setState(() => _at = later),
        onDecrease: earlier == null ? null : () => setState(() => _at = earlier),
        child: SizedBox(
          height: height,
          child: LayoutBuilder(builder: (context, box) {
            final width = box.maxWidth;
            final goal = two ? null : widget.goal;
            final longest = widget.labels.fold(0, (n, l) => math.max(n, l.length));
            final gap = _count < 2 ? width : _x(1, width) - _x(0, width);
            final every = math.max(1, ((longest * scaler.scale(13) * 0.62 + 6) / gap).ceil());
            final plots = [
              for (var l = 0; l < widget.lines.length; l++)
                _plot(widget.lines[l], goal?.value, band * l, band, two, scaler.scale(10) / 10),
            ];
            return Directionality(
              textDirection: TextDirection.ltr,
              child: Stack(clipBehavior: Clip.none, children: [
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    excludeFromSemantics: true,
                    onHorizontalDragStart: (d) => _read(d.localPosition.dx, width),
                    onHorizontalDragUpdate: (d) => _read(d.localPosition.dx, width),
                    onHorizontalDragEnd: (_) => setState(() => _at = null),
                    onHorizontalDragCancel: () => setState(() => _at = null),
                    onTapUp: (d) {
                      final i = _near(d.localPosition.dx, width);
                      if (i == null) return;
                      final line = two && d.localPosition.dy > band ? 1 : 0;
                      final open = widget.onOpen;
                      if (open != null && widget.lines[line].values[i] != null) return open(line, i);
                      setState(() => _at = _at == i ? null : i);
                    },
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: _ChartPainter(
                          xs: [for (var i = 0; i < _count; i++) _x(i, width)],
                          plots: plots,
                          kinds: [for (final l in widget.lines) l.kind],
                          gc: gc,
                          tone: tone,
                          at: at,
                          goal: goal == null ? null : Offset(width - 12, plots.first.goal!),
                          bottom: height - foot + 2,
                        ),
                      ),
                    ),
                  ),
                ),
                for (var i = 0; i < _count; i++)
                  if ((_count - 1 - i) % every == 0 || i == at)
                    Positioned(
                      left: _x(i, width) - 30,
                      width: 60,
                      bottom: 0,
                      child: IgnorePointer(
                        child: ExcludeSemantics(
                          child: Text(widget.labels[i],
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.visible,
                              textAlign: TextAlign.center,
                              style: AppTheme.f(13,
                                  weight: i == at ? FontWeight.w700 : FontWeight.w600, color: i == at ? text : soft)),
                        ),
                      ),
                    ),
                for (var l = 0; l < widget.lines.length; l++) ...[
                  if (two)
                    Positioned(
                      left: 0,
                      right: 0,
                      top: band * l + 4,
                      child: ExcludeSemantics(
                        child: Row(children: [
                          if (widget.lines[l].icon case final icon?) ...[
                            LookIcon(icon, size: 24, color: text, accent: tone == null ? null : kBib),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                              child: Text(widget.lines[l].name,
                                  maxLines: 1,
                                  overflow: TextOverflow.fade,
                                  softWrap: false,
                                  style: AppTheme.f(15, weight: FontWeight.w700, color: text))),
                        ]),
                      ),
                    ),
                  if (at == null) ..._ends(widget.lines[l], plots[l], width, text, filled.length == 1),
                ],
                if (at != null) _bubble(gc, at, width, plots),
                if (goal != null && at == null) _goal(goal),
                if (filled.length == 1 && widget.single.isNotEmpty)
                  Positioned(
                    left: 0,
                    right: 0,
                    top: 0,
                    child: Text(widget.single,
                        textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w600, color: soft)),
                  ),
              ]),
            );
          }),
        ),
      ),
    );
  }

  double _band(double foot) {
    final height = widget.height * foot / _foot;
    return widget.lines.length == 2 ? height * 0.88 : height - foot;
  }

  bool _climbs(ChartLine line, double from, double to) => line.lowIsGood ? to <= from : to >= from;

  _Plot _plot(ChartLine line, double? goal, double start, double band, bool two, double grown) {
    final seen = [...line.values.nonNulls];
    final many = seen.length > 1;
    final falls = many && goal == null && !_climbs(line, seen[seen.length - 2], seen.last);
    final starts = many && _climbs(line, seen[0], seen[1]);
    final top = start + (goal != null ? 80 : (falls ? 30 : 46)) * grown + (two ? 14 : 0);
    final bottom = start + band - (falls ? 40 : (starts ? 26 : 14)) * grown;
    final known = seen;
    if (known.isEmpty) return _Plot([for (final _ in line.values) null], null);
    var low = known.reduce(math.min), high = known.reduce(math.max);
    final least = (high.abs() * 0.04).clamp(1e-6, double.infinity);
    if (high - low < least) {
      final middle = (high + low) / 2;
      low = middle - least / 2;
      high = middle + least / 2;
    }
    double y(double v) {
      final share = (v - low) / (high - low);
      return line.lowIsGood ? top + (bottom - top) * share : bottom - (bottom - top) * share;
    }

    return _Plot([for (final v in line.values) v == null ? null : y(v)], goal == null ? null : y(goal).clamp(start + 36 * grown, bottom));
  }

  List<Widget> _ends(ChartLine line, _Plot plot, double width, Color text, bool alone) {
    final known = [
      for (var i = 0; i < _count; i++)
        if (plot.ys[i] != null) i,
    ];
    if (known.isEmpty) return const [];
    Widget label(int i, double size, bool above, bool big) {
      final x = _x(i, width), y = plot.ys[i]!;
      final right = big && !alone;
      final beside = right && widget.goal != null && widget.lines.length == 1;
      final middle = (x - 80).clamp(0.0, math.max(0.0, width - 160)).toDouble();
      return Positioned(
        left: alone ? middle : (right ? math.max(0, x - 130) : math.max(0, x - 16)).toDouble(),
        width: alone ? 160 : (right ? math.min(130, x) + (beside ? -16 : 12) : 90),
        top: above ? null : y + (big ? 14 : 11),
        bottom: above ? widgetHeight - y + (beside ? 7 : big ? 15 : 10) : null,
        child: IgnorePointer(
          child: ExcludeSemantics(
            child: Text(line.write(line.values[i]!),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.visible,
                textAlign: alone
                    ? (middle < x - 81 ? TextAlign.right : middle > x - 79 ? TextAlign.left : TextAlign.center)
                    : (right ? TextAlign.right : TextAlign.left),
                style: AppTheme.f(big && widget.lines.length == 2 ? 20 : size, weight: big ? FontWeight.w800 : FontWeight.w700, color: text)
                    .copyWith(fontFeatures: kTabular)),
          ),
        ),
      );
    }

    final first = known.first, last = known.last;
    if (known.length == 1) return [label(last, 24, true, true)];
    final before = known[known.length - 2], after = known[1];
    return [
      label(first, 14, !_climbs(line, line.values[first]!, line.values[after]!), false),
      label(last, 24, widget.goal != null || _climbs(line, line.values[before]!, line.values[last]!), true),
    ];
  }

  double get widgetHeight {
    final foot = _foot * MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.25).scale(10) / 10;
    return _band(foot) * widget.lines.length + foot;
  }

  Widget _bubble(GymColors gc, int at, double width, List<_Plot> plots) {
    final on = widget.tone != null || !gc.bright;
    final bg = on ? const Color(0xFFFFFFFF) : kInk;
    final fg = on ? kInk : const Color(0xFFFFFFFF);
    final x = _x(at, width);
    final right = x > width / 2;
    return Positioned(
      left: right ? null : math.max(0, x + 14),
      right: right ? math.max(0, width - x + 14) : null,
      top: 0,
      child: IgnorePointer(
        child: ExcludeSemantics(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(widget.labels[at], style: AppTheme.f(13, weight: FontWeight.w600, color: fg.withValues(alpha: 0.75))),
              for (final l in widget.lines)
                if (l.values[at] case final v?)
                  Text(l.write(v),
                      style: AppTheme.f(17, weight: FontWeight.w700, color: fg).copyWith(fontFeatures: kTabular)),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _goal(ChartGoal goal) => Positioned(
        right: 0,
        top: -4,
        child: Semantics(
          button: goal.onTap != null,
          label: [goal.title, goal.detail].where((w) => w.isNotEmpty).join(', '),
          excludeSemantics: true,
          onTap: goal.onTap,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: goal.onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(goal.title, style: AppTheme.f(15, weight: FontWeight.w700, color: kInk, height: 1.2)),
                    if (goal.detail.isNotEmpty)
                      Text(goal.detail,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: const Color(0xFF475570), height: 1.2)),
                  ]),
            ),
          ),
        ),
      );
}

class _Plot {
  const _Plot(this.ys, this.goal);

  final List<double?> ys;
  final double? goal;
}

class _ChartPainter extends CustomPainter {
  const _ChartPainter({
    required this.xs,
    required this.plots,
    required this.kinds,
    required this.gc,
    required this.tone,
    required this.at,
    required this.goal,
    required this.bottom,
  });

  final List<double> xs;
  final List<_Plot> plots;
  final List<LineKind> kinds;
  final GymColors gc;
  final GroundTone? tone;
  final int? at;
  final Offset? goal;
  final double bottom;

  @override
  void paint(Canvas canvas, Size size) {
    final ground = tone;
    final surface = ground?.color ?? gc.bgRaised;
    final text = ground?.text ?? gc.text;
    final grid = Paint()
      ..color = ground == null ? gc.border : text.withValues(alpha: 0.2)
      ..strokeWidth = 1.5;
    for (var i = 0; i < xs.length; i++) {
      if (xs.length > 14 && i != at) continue;
      canvas.drawLine(Offset(xs[i], 26), Offset(xs[i], bottom),
          i == at ? (Paint()..color = text..strokeWidth = 2) : grid);
    }
    for (var l = 0; l < plots.length; l++) {
      final color = kinds[l] == LineKind.run ? gc.runLine : (ground == null ? gc.liftLine : ground.soft);
      final edge = kinds[l] == LineKind.run && (ground == null ? gc.bright : ground.color == kBib) ? kInk : null;
      final points = [
        for (var i = 0; i < xs.length; i++)
          if (plots[l].ys[i] case final y?) (i, Offset(xs[i], y)),
      ];
      if (points.isEmpty) continue;
      final last = points.last.$2;
      if (goal case final to?) {
        _dots(canvas, last, to, text, 2.5, 11);
      }
      Paint stroke(double w, Color c) => Paint()
        ..color = c
        ..strokeWidth = w
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      final path = Path();
      for (var p = 0; p < points.length; p++) {
        final (i, o) = points[p];
        final gap = p > 0 && i - points[p - 1].$1 > 1;
        if (gap) _dots(canvas, points[p - 1].$2, o, color, 2.5, 10);
        p == 0 || gap ? path.moveTo(o.dx, o.dy) : path.lineTo(o.dx, o.dy);
      }
      if (edge != null) canvas.drawPath(path, stroke(11, edge));
      canvas.drawPath(path, stroke(7, color));
      final many = points.length > 14;
      for (final (i, o) in points) {
        final end = o == last;
        if (many && !end && i != at) continue;
        final r = end ? 12.0 : (i == at ? 9.0 : 6.5);
        canvas.drawCircle(o, r + (end ? 2 : 1.75), Paint()..color = text);
        canvas.drawCircle(o, r - (end ? 2 : 1.75), Paint()..color = end ? kBib : surface);
      }
    }
  }

  void _dots(Canvas canvas, Offset a, Offset b, Color color, double r, double step) {
    final long = (b - a).distance;
    final paint = Paint()..color = color;
    for (var d = step; d < long; d += step) {
      canvas.drawCircle(Offset.lerp(a, b, d / long)!, r, paint);
    }
  }

  @override
  bool shouldRepaint(_ChartPainter old) => true;
}
