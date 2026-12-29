import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../models/map_math.dart';
import '../services/map_tiles.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

const _dim = ColorFilter.matrix(<double>[
  0.0454, -0.6952, -0.0702, 0, 201.6, //
  -0.2066, -0.4432, -0.0702, 0, 201.6,
  -0.2066, -0.6952, 0.1818, 0, 201.6,
  0, 0, 0, 1, 0,
]);

class RouteMap extends StatefulWidget {
  const RouteMap({
    super.key,
    required this.lines,
    required this.color,
    this.head,
    this.under,
    this.onTap,
    this.interactive = false,
    this.inset = EdgeInsets.zero,
  });

  final List<List<Offset>> lines;
  final Color color;
  final Color? head;
  final Widget? under;
  final VoidCallback? onTap;
  final bool interactive;
  final EdgeInsets inset;

  @override
  State<RouteMap> createState() => RouteMapState();
}

class RouteMapState extends State<RouteMap> with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  static const _fadeMs = 220;

  late final Ticker _ticker;
  final _fade = <TileId, double>{};
  Duration _last = Duration.zero;
  MapCamera? _own;
  MapCamera? _camera;
  Size _size = Size.zero;
  MapCamera? _from;
  Offset _focus = Offset.zero;
  bool _awake = true;
  bool _first = true;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_step);
    WidgetsBinding.instance.addObserver(this);
    MapTiles.instance.addListener(_arrived);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    MapTiles.instance.removeListener(_arrived);
    MapTiles.instance.release(this);
    _ticker.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final awake = state == AppLifecycleState.resumed || state == AppLifecycleState.inactive;
    if (!awake) MapTiles.instance.release(this);
    if (awake != _awake) setState(() => _awake = awake);
  }

  void _arrived() {
    if (mounted) setState(() {});
  }

  void _step(Duration elapsed) {
    final d = (elapsed - _last).inMicroseconds / 1000 / _fadeMs;
    _last = elapsed;
    var done = true;
    for (final k in _fade.keys.toList()) {
      final v = math.min(1.0, _fade[k]! + d);
      _fade[k] = v;
      if (v < 1) done = false;
    }
    if (done) _ticker.stop();
    setState(() {});
  }

  void zoomBy(double levels) {
    final c = _camera;
    if (c == null) return;
    setState(() => _own = c.zoomedAt(c.zoom + levels, _size.center(Offset.zero), _size));
  }

  void showAll() => setState(() => _own = null);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final still = MediaQuery.disableAnimationsOf(context);
    final map = LayoutBuilder(builder: (context, box) {
      _size = box.biggest;
      final inner = widget.inset.deflateSize(_size);
      final fitted = MapCamera.fit(widget.lines.expand((l) => l), inner);
      final camera = _own ??
          MapCamera(fitted.center - (widget.inset.topLeft - widget.inset.bottomRight) / 2 / fitted.scale, fitted.zoom);
      _camera = camera;
      final tiles = camera.tiles(_size);
      if (_awake && TickerMode.valuesOf(context).enabled && widget.lines.any((l) => l.isNotEmpty)) {
        MapTiles.instance.want(this, [for (final (id, _) in tiles) id]);
      }
      var shown = 0.0;
      final draw = <(ui.Image, Rect, Rect, double)>[];
      for (final (id, rect) in tiles) {
        var image = MapTiles.instance.image(id);
        var opacity = 1.0;
        if (image != null) {
          opacity = _fade.putIfAbsent(id, () => still || _first ? 1 : 0);
          if (opacity < 1 && !_ticker.isActive) {
            _last = Duration.zero;
            _ticker.start();
          }
        }
        if (image == null || opacity < 1) {
          for (var up = 1; up <= 4 && id.z - up >= 0; up++) {
            final parent = MapTiles.instance.image((z: id.z - up, x: id.x >> up, y: id.y >> up));
            if (parent == null) continue;
            final side = parent.width / (1 << up), mask = (1 << up) - 1;
            draw.add((parent, Rect.fromLTWH((id.x & mask) * side, (id.y & mask) * side, side, side), rect, 1));
            shown = 1;
            break;
          }
        }
        if (image == null) continue;
        shown = math.max(shown, opacity);
        draw.add((image, Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()), rect, opacity));
      }
      _first = false;
      final paint = CustomPaint(
        size: _size,
        painter: _MapPainter(
          camera: camera,
          tiles: draw,
          lines: widget.lines,
          color: widget.color,
          head: widget.head,
          ground: gc.bgRaised,
          casing: dark ? const Color(0xCC000000) : const Color(0xE6FFFFFF),
          dim: dark,
          opacity: shown,
        ),
      );
      return Stack(fit: StackFit.expand, children: [
        if (widget.under != null && shown < 1) widget.under!,
        if (widget.interactive)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onScaleStart: (d) {
              _from = _camera;
              _focus = d.localFocalPoint;
            },
            onScaleUpdate: (d) {
              final from = _from;
              if (from == null) return;
              final held = from.toWorld(_focus, _size);
              final to = (from.zoom + math.log(math.max(d.scale, 0.01)) / math.ln2).clamp(kMapMinZoom, kMapMaxZoom.toDouble());
              final next = MapCamera(from.center, to);
              setState(() => _own = MapCamera(held - (d.localFocalPoint - _size.center(Offset.zero)) / next.scale, to));
            },
            onDoubleTapDown: (d) => _focus = d.localPosition,
            onDoubleTap: () => setState(() => _own = _camera!.zoomedAt(_camera!.zoom + 1, _focus, _size)),
            child: paint,
          )
        else if (shown > 0 && widget.onTap != null)
          Semantics(
            button: true,
            label: t.mapOpen,
            child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: widget.onTap, child: paint),
          )
        else
          IgnorePointer(child: paint),
        if (shown > 0)
          Positioned(right: widget.inset.right, bottom: widget.inset.bottom, child: const MapCredit()),
      ]);
    });
    return ClipRect(child: map);
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter({
    required this.camera,
    required this.tiles,
    required this.lines,
    required this.color,
    required this.head,
    required this.ground,
    required this.casing,
    required this.dim,
    required this.opacity,
  });

  final MapCamera camera;
  final List<(ui.Image, Rect, Rect, double)> tiles;
  final List<List<Offset>> lines;
  final Color color;
  final Color? head;
  final Color ground;
  final Color casing;
  final bool dim;
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    if (opacity <= 0) return;
    canvas.drawRect(Offset.zero & size, Paint()..color = ground.withValues(alpha: opacity));
    for (final (image, src, dst, alpha) in tiles) {
      canvas.drawImageRect(
          image,
          src,
          dst.inflate(0.4),
          Paint()
            ..isAntiAlias = false
            ..filterQuality = FilterQuality.medium
            ..color = Color.fromRGBO(0, 0, 0, alpha)
            ..colorFilter = dim ? _dim : null);
    }
    final path = Path();
    Offset? first, last;
    for (final line in lines) {
      var move = true;
      for (final p in line) {
        final at = camera.toScreen(p, size);
        move ? path.moveTo(at.dx, at.dy) : path.lineTo(at.dx, at.dy);
        move = false;
        first ??= at;
        last = at;
      }
    }
    if (first == null) return;
    Paint stroke(double width, Color c) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = c.withValues(alpha: c.a * opacity);
    Paint dot(Color c) => Paint()..color = c.withValues(alpha: c.a * opacity);
    canvas.drawPath(path, stroke(8, casing));
    canvas.drawPath(path, stroke(4.5, color));
    canvas.drawCircle(first, 6.5, dot(casing));
    canvas.drawCircle(first, 4.5, dot(color));
    canvas.drawCircle(last!, head == null ? 8 : 11, dot(head == null ? casing : color));
    canvas.drawCircle(last, head == null ? 6 : 7.5, dot(head ?? color));
  }

  @override
  bool shouldRepaint(_MapPainter old) => true;
}

class MapCredit extends StatelessWidget {
  const MapCredit({super.key});

  Future<void> _open() async {
    try {
      await launchUrl(Uri.parse(kOsmCopyrightUrl), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      link: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _open,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
          child: Align(
            alignment: Alignment.bottomRight,
            widthFactor: 1,
            heightFactor: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: gc.bgRaised.withValues(alpha: 0.85),
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(8)),
              ),
              child: Text('© OpenStreetMap contributors',
                  textDirection: TextDirection.ltr,
                  textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
                  style: AppTheme.f(11, weight: FontWeight.w600, color: gc.text)),
            ),
          ),
        ),
      ),
    );
  }
}

class MapAsk extends StatelessWidget {
  const MapAsk({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget button(String label, bool yes) => Semantics(
          button: true,
          child: Pressable(
            onTap: () => fit.setMapOn(yes),
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: yes ? gc.text : gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
              child: Text(label,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(14.5, weight: FontWeight.w800, color: yes ? gc.bgRaised : gc.text)),
            ),
          ),
        );
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.mapAskTitle, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text, height: 1.25)),
      const SizedBox(height: 4),
      Text(t.mapAskBody, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      const SizedBox(height: 12),
      button(t.mapAskYes, true),
      const SizedBox(height: 8),
      button(t.mapAskNo, false),
    ]);
  }
}

List<List<Offset>> mapLines(Iterable<(double, double, int)> points) {
  final out = <List<Offset>>[];
  int? seg;
  for (final (lat, lon, s) in points) {
    if (s != seg) out.add([]);
    seg = s;
    out.last.add(mercator(lat, lon));
  }
  return out;
}

Future<void> openLargeMap(BuildContext context,
        {required List<List<Offset>> Function() lines, required Color Function(GymColors) color, Color? head, Listenable? changes}) =>
    Navigator.of(context, rootNavigator: true)
        .push(MaterialPageRoute<void>(builder: (_) => LargeMap(lines: lines, color: color, head: head, changes: changes)));

class LargeMap extends StatefulWidget {
  const LargeMap({super.key, required this.lines, required this.color, this.head, this.changes});

  final List<List<Offset>> Function() lines;
  final Color Function(GymColors) color;
  final Color? head;
  final Listenable? changes;

  @override
  State<LargeMap> createState() => _LargeMapState();
}

class _LargeMapState extends State<LargeMap> {
  final _map = GlobalKey<RouteMapState>();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final pad = MediaQuery.viewPaddingOf(context);
    Widget round(String label, IconData icon, VoidCallback onTap) => Padding(
          padding: const EdgeInsets.only(top: 8),
          child: RoundAction(label: label, size: 46, bg: gc.bgRaised, onTap: onTap, child: Icon(icon, size: 19, color: gc.text)),
        );
    return Scaffold(
      backgroundColor: gc.bgRaised,
      body: Stack(children: [
        Positioned.fill(
          child: ListenableBuilder(
            listenable: Listenable.merge([fit, ?widget.changes]),
            builder: (context, _) => RouteMap(
              key: _map,
              lines: widget.lines(),
              color: widget.color(gc),
              head: widget.head,
              interactive: true,
              inset: pad,
              under: CustomPaint(painter: _MapPainter(
                camera: MapCamera.fit(widget.lines().expand((l) => l), MediaQuery.sizeOf(context)),
                tiles: const [],
                lines: widget.lines(),
                color: widget.color(gc),
                head: widget.head,
                ground: gc.bgRaised,
                casing: Colors.transparent,
                dim: false,
                opacity: 1,
              )),
            ),
          ),
        ),
        PositionedDirectional(
          top: pad.top + 8,
          start: pad.left + 12,
          child: round(MaterialLocalizations.of(context).closeButtonTooltip, PhosphorIconsBold.x,
              () => Navigator.of(context).pop()),
        ),
        PositionedDirectional(
          top: pad.top + 8,
          end: pad.right + 12,
          child: Column(children: [
            round(t.mapZoomIn, PhosphorIconsBold.plus, () => _map.currentState?.zoomBy(1)),
            round(t.mapZoomOut, PhosphorIconsBold.minus, () => _map.currentState?.zoomBy(-1)),
            round(t.mapWhole, PhosphorIconsBold.cornersOut, () => _map.currentState?.showAll()),
          ]),
        ),
      ]),
    );
  }
}
