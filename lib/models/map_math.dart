import 'dart:math' as math;
import 'dart:ui';

const kTileSize = 256.0;
const kMapMaxZoom = 19;
const kMapFitZoom = 17.0;
const kMapMinZoom = 2.0;

typedef TileId = ({int z, int x, int y});

Offset mercator(double lat, double lon) {
  final phi = lat.clamp(-85.05112878, 85.05112878) * math.pi / 180;
  return Offset((lon + 180) / 360, (1 - math.log(math.tan(phi) + 1 / math.cos(phi)) / math.pi) / 2);
}

class MapCamera {
  const MapCamera(this.center, this.zoom);

  final Offset center;
  final double zoom;

  double get scale => kTileSize * math.pow(2, zoom);

  Offset toScreen(Offset world, Size size) => size.center(Offset.zero) + (world - center) * scale;

  Offset toWorld(Offset at, Size size) => center + (at - size.center(Offset.zero)) / scale;

  static MapCamera fit(Iterable<Offset> points, Size size, {double pad = 28}) {
    var x0 = double.infinity, y0 = double.infinity, x1 = -double.infinity, y1 = -double.infinity;
    for (final p in points) {
      x0 = math.min(x0, p.dx);
      y0 = math.min(y0, p.dy);
      x1 = math.max(x1, p.dx);
      y1 = math.max(y1, p.dy);
    }
    if (!x0.isFinite) return const MapCamera(Offset(0.5, 0.5), kMapMinZoom);
    final w = math.max(size.width - 2 * pad, 1), h = math.max(size.height - 2 * pad, 1);
    final scale = math.min(w / math.max(x1 - x0, 1e-12), h / math.max(y1 - y0, 1e-12));
    final zoom = (math.log(scale / kTileSize) / math.ln2 * 2).floor() / 2;
    return MapCamera(Offset((x0 + x1) / 2, (y0 + y1) / 2), zoom.clamp(kMapMinZoom, kMapFitZoom));
  }

  MapCamera zoomedAt(double to, Offset focus, Size size) {
    final next = to.clamp(kMapMinZoom, kMapMaxZoom.toDouble());
    final held = toWorld(focus, size);
    final moved = MapCamera(center, next);
    return MapCamera(held - (focus - size.center(Offset.zero)) / moved.scale, next);
  }

  List<(TileId, Rect)> tiles(Size size) {
    if (size.isEmpty) return const [];
    final z = zoom.round().clamp(0, kMapMaxZoom);
    final n = 1 << z;
    final a = toWorld(Offset.zero, size), b = toWorld(size.bottomRight(Offset.zero), size);
    final out = <(TileId, Rect)>[];
    for (var y = math.max(0, (a.dy * n).floor()); y <= math.min(n - 1, (b.dy * n).floor()); y++) {
      for (var x = (a.dx * n).floor(); x <= (b.dx * n).floor(); x++) {
        final rect = Rect.fromPoints(toScreen(Offset(x / n, y / n), size), toScreen(Offset((x + 1) / n, (y + 1) / n), size));
        out.add(((z: z, x: x % n, y: y), rect));
      }
    }
    final mid = size.center(Offset.zero);
    out.sort((p, q) => (p.$2.center - mid).distanceSquared.compareTo((q.$2.center - mid).distanceSquared));
    return out;
  }
}
