import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../catalog/body_art.dart';
import '../catalog/body_svg.dart';
import '../l10n/l10n.dart';
import '../models/body_areas.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'muscle_colors.dart';
import 'recovery_hatch.dart';
import 'svg_icon.dart';

const double kBodyAspect = bodyViewH / bodyViewW;

BodyArt get currentBody => bodyArtFor(fit.figure);

String? muscleAt(Offset p) {
  final art = currentBody;
  for (final id in art.fills.keys) {
    final hits = art.hits[id];
    final probes = (hits != null && hits.isNotEmpty) ? hits : art.fills[id]!;
    for (final d in probes) {
      if (svgPath(d).contains(p)) return id;
    }
  }
  return null;
}

void paintBodyBase(Canvas canvas, BodyArt art, Color lite) {
  final paint = Paint()..isAntiAlias = true;
  for (final d in art.lite) {
    canvas.drawPath(svgPath(d), paint..color = lite);
  }
  for (final d in art.hair) {
    canvas.drawPath(svgPath(d), paint..color = hairColor(lite));
  }
}

Color hairColor(Color lite) => lite.a < 1
    ? lite
    : lite.computeLuminance() < 0.3
        ? Color.lerp(lite, const Color(0xFFFFFFFF), 0.3)!
        : Color.lerp(lite, const Color(0xFF101828), 0.3)!;

BodyArea? areaAt(Offset p, {BodyArt? art, Rect view = kBodyBoth}) {
  final body = art ?? currentBody;
  if (!view.contains(p)) return null;
  BodyArea? at(Offset p) {
    for (final a in BodyArea.values) {
      if (body.areaPaths(a).any((d) => svgPath(d).contains(p))) return a;
    }
    return null;
  }

  final hit = at(p);
  if (hit != null || body.fills.values.any((v) => v.any((d) => svgPath(d).contains(p)))) return hit;
  for (final r in const [2.0, 4.0]) {
    for (var i = 0; i < 8; i++) {
      final near = at(p + Offset.fromDirection(i * math.pi / 4, r));
      if (near != null) return near;
    }
  }
  return null;
}

Color idleMuscle(GymColors gc) => Color.lerp(gc.bgRaised2, gc.textSecondary, 0.32)!;

const Map<String, List<Color>> kHeatRampsDark = {
  'ember': [Color(0xFF7A4028), Color(0xFFB4632C), Color(0xFFE38B3A), Color(0xFFFFC168)],
  'green': [Color(0xFF1B4B2C), Color(0xFF2C7A44), Color(0xFF3FA95C), Color(0xFF63D67F)],
  'blue': [Color(0xFF1E3A5C), Color(0xFF2C5E96), Color(0xFF3D86C9), Color(0xFF6EB4F0)],
  'mono': [Color(0xFF3A3A3A), Color(0xFF5E5E5E), Color(0xFF8C8C8C), Color(0xFFD8D8D8)],
};

const Map<String, List<Color>> kHeatRampsLight = {
  'ember': [Color(0xFFD9B48A), Color(0xFFC07A3C), Color(0xFF9E4A24), Color(0xFF6E2A16)],
  'green': [Color(0xFFBBD9BE), Color(0xFF7FB88A), Color(0xFF488C58), Color(0xFF255E32)],
  'blue': [Color(0xFFBACFE8), Color(0xFF7EA5D2), Color(0xFF3F74AE), Color(0xFF1F4876)],
  'mono': [Color(0xFFCFC8BC), Color(0xFF9C958A), Color(0xFF6B655C), Color(0xFF3A352F)],
};

const List<String> kHeatTones = ['ember', 'green', 'blue', 'mono'];

List<Color> heatRamp(GymColors gc, String tone) {
  final table = gc.bg.computeLuminance() < 0.5 ? kHeatRampsDark : kHeatRampsLight;
  return table[tone == kByMuscle ? 'blue' : tone] ?? table['ember']!;
}

List<Color> bodyRamp(GymColors gc, String muscle, {bool? byMuscle}) =>
    byMuscle ?? fit.heatTone == kByMuscle
        ? muscleRamp(muscle, idleMuscle(gc), dark: gc.bg.computeLuminance() < 0.5)
        : heatRamp(gc, fit.heatTone);

List<Color> dotsByMuscle(GymColors gc) =>
    [for (final g in kColorGroups.take(heatLevels)) groupColor(g, dark: gc.bg.computeLuminance() < 0.5)];

Color heatLevelColor(GymColors gc, int level, {String? tone}) {
  if (level <= 0) return idleMuscle(gc);
  final ramp = heatRamp(gc, tone ?? fit.heatTone);
  return ramp[(level - 1).clamp(0, heatLevels - 1)];
}

Color heatColor(GymColors gc, String muscle, double v, {bool? byMuscle}) {
  final level = heatLevel(v);
  return level <= 0 ? idleMuscle(gc) : bodyRamp(gc, muscle, byMuscle: byMuscle)[(level - 1).clamp(0, heatLevels - 1)];
}

String heatToken(Map<String, double> intensity) {
  final keys = intensity.keys.toList()..sort();
  return keys.map((k) => '$k${(intensity[k]! * 100).round()}').join(',');
}

class BodyMap extends StatelessWidget {
  const BodyMap(
      {super.key, required this.selected, this.onToggle, this.done, this.sets});

  final Set<String> selected;
  final ValueChanged<String>? onToggle;
  final Map<String, double>? done;
  final Map<String, double>? sets;


  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final muscle = idleMuscle(gc);

    final top = sets?.values.fold(0.0, (a, b) => b > a ? b : a) ?? 0.0;

    final idle = idleMuscle(gc);
    final ticked = done;

    Color colorOf(String id) {
      if (sets == null) return idle;
      final n = sets![id] ?? 0;
      if (n <= 0 || top <= 0) return idle;
      final ramp = bodyRamp(gc, id);
      final faint = Color.lerp(idle, ramp[1], 0.55)!;
      if (ticked == null) {
        return ramp[((n / top) * (heatLevels - 1)).round().clamp(
            0, heatLevels - 1)];
      }
      final d = ticked[id] ?? 0;
      if (d <= 0) return faint;
      return Color.lerp(faint, ramp[heatLevels - 1], (d / n).clamp(0.0, 1.0))!;
    }

    return _BodyCanvas(
      onTap: onToggle,
      chosen: selected,
      painter: BodyPainter(
        gc: gc,
        token: '${(selected.toList()..sort()).join(',')}|${heatToken(sets ?? const {})}|${done == null ? '' : heatToken(done!)}|${fit.heatTone}',
        color: (id) =>
        selected.contains(id) ? gc.ember : sets != null
            ? colorOf(id)
            : muscle,
      ),
    );
  }
}

class BodyHeatMap extends StatelessWidget {
  const BodyHeatMap({super.key, required this.intensity, this.focus, this.onTap});

  final Map<String, double> intensity;
  final String? focus;
  final ValueChanged<String>? onTap;

  String get _token => '${heatToken(intensity)}|${fit.heatTone}';

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return _BodyCanvas(
      onTap: onTap,
      chosen: {?focus},
      painter: BodyPainter(
        gc: gc,
        token: _token,
        color: (id) => heatColor(gc, id, intensity[id] ?? 0),
        outline: focus,
      ),
    );
  }
}

Color recoveryColor(GymColors gc, double recovered) {
  final v = recovered.clamp(0.0, 1.0);
  final fresh = Color.lerp(idleMuscle(gc), gc.sage, 0.62)!;
  if (v < 0.5) return Color.lerp(gc.danger, gc.warn, v / 0.5)!;
  return Color.lerp(gc.warn, fresh, (v - 0.5) / 0.5)!;
}

Color estimateColor(GymColors gc, double recovered) => Color.lerp(recoveryColor(gc, recovered), idleMuscle(gc), 0.4)!;

class BodyRecoveryMap extends StatelessWidget {
  const BodyRecoveryMap({super.key, required this.recovery, this.said = const {}, this.worked = const {}, this.focus, this.onTap});

  final Map<String, double> recovery;
  final Set<String> said;
  final Set<String> worked;
  final String? focus;
  final ValueChanged<String>? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return CustomPaint(
      foregroundPainter: RecoveryHatch(gc: gc, muscles: worked.difference(said)),
      child: _BodyCanvas(
        onTap: onTap,
        chosen: {?focus},
        painter: BodyPainter(
          gc: gc,
          token: 'r${heatToken(recovery)}|${said.join(',')}',
          color: (id) => said.contains(id) ? recoveryColor(gc, recovery[id] ?? 1) : estimateColor(gc, recovery[id] ?? 1),
          outline: focus,
        ),
      ),
    );
  }
}

class BodyHeatArt extends StatelessWidget {
  const BodyHeatArt({super.key, required this.gc, required this.intensity, required this.width, this.byMuscle});

  final GymColors gc;
  final Map<String, double> intensity;
  final double width;
  final bool? byMuscle;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, width * kBodyAspect),
      painter: BodyPainter(
        gc: gc,
        token: '${heatToken(intensity)}|$byMuscle|${fit.heatTone}',
        color: (id) => heatColor(gc, id, intensity[id] ?? 0, byMuscle: byMuscle),
      ),
    );
  }
}

class _BodyCanvas extends StatelessWidget {
  const _BodyCanvas({required this.painter, this.onTap, this.chosen = const {}});

  final Set<String> chosen;

  final BodyPainter painter;
  final ValueChanged<String>? onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = c.maxWidth;
      final scale = w / bodyViewW;
      return TapRegion(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          excludeFromSemantics: true,
          onTapUp: onTap == null
              ? null
              : (d) {
            final p = Offset(
                d.localPosition.dx / scale, d.localPosition.dy / scale);
            final id = muscleAt(p);
            if (id != null) onTap!(id);
          },
          child: CustomPaint(
            size: Size(w, w * kBodyAspect),
            painter: painter,
            foregroundPainter: onTap == null ? null : _MuscleNodes(painter.art, chosen, onTap!),
          ),
        ),
      );
    });
  }
}

class _MuscleNodes extends CustomPainter {
  _MuscleNodes(this.art, this.chosen, this.onTap);

  final BodyArt art;
  final Set<String> chosen;
  final ValueChanged<String> onTap;

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(_MuscleNodes old) => false;

  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) {
        final scale = size.width / bodyViewW;
        Rect widest(List<String> paths) => paths
            .map((d) => svgPath(d).getBounds())
            .reduce((a, b) => a.width * a.height >= b.width * b.height ? a : b);
        final boxes = [
          for (final e in art.fills.entries)
            if (e.value.isNotEmpty) (id: e.key, box: widest(e.value)),
        ]..sort((a, b) => a.box.top.compareTo(b.box.top));
        return [
          for (final (:id, :box) in boxes)
            CustomPainterSemantics(
              key: ValueKey(id),
              rect: Rect.fromLTRB(box.left * scale, box.top * scale, box.right * scale, box.bottom * scale),
              properties: SemanticsProperties(
                label: t.muscle(id),
                button: true,
                selected: chosen.contains(id),
                textDirection: TextDirection.ltr,
                onTap: () => onTap(id),
              ),
            ),
        ];
      };

  @override
  bool shouldRebuildSemantics(_MuscleNodes old) => old.art != art || !setEquals(old.chosen, chosen) || old.onTap != onTap;
}

class BodyPainter extends CustomPainter {
  BodyPainter({required this.gc, required this.color, required this.token, this.outline, this.crop, this.quiet = false, this.areas = const {}, this.focus = const {}, this.skin, BodyArt? art})
      : art = art ?? currentBody;

  final BodyArt art;
  final bool quiet;
  final Color? skin;
  final GymColors gc;
  final Color Function(String id) color;
  final String token;
  final String? outline;
  final Rect? crop;
  final Map<BodyArea, Color> areas;
  final Set<BodyArea> focus;

  @override
  void paint(Canvas canvas, Size size) {
    final view = crop ?? kBodyBoth;
    canvas.clipRect(Offset.zero & size);
    canvas.scale(size.width / view.width);
    canvas.translate(-view.left, -view.top);

    final bodyLite = skin ?? Color.lerp(gc.bgRaised2, gc.textTertiary, quiet ? 0.22 : 0.14)!;

    void fill(String d, Color c) =>
        canvas.drawPath(svgPath(d), Paint()..color = c..style = PaintingStyle.fill..isAntiAlias = true);

    paintBodyBase(canvas, art, bodyLite);
    for (final entry in art.fills.entries) {
      final c = color(entry.key);
      for (final d in entry.value) {
        fill(d, c);
      }
    }
    for (final e in areas.entries) {
      for (final d in art.areaPaths(e.key)) {
        fill(d, e.value);
      }
    }
    if (areas.isNotEmpty) {
      final seam = Paint()
        ..color = bodyLite
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.9;
      final near = {for (final a in areas.keys) a.muscle};
      for (final a in BodyArea.values) {
        if (!near.contains(a.muscle)) continue;
        for (final d in art.areas[a.name] ?? const <String>[]) {
          canvas.drawPath(svgPath(d), seam);
        }
      }
    }

    final id = outline;
    final ringed = [
      if (id != null) ...art.fills[id] ?? const <String>[],
      for (final a in focus) ...art.areaPaths(a),
    ];
    final stroke = Paint()
      ..color = gc.text
      ..style = PaintingStyle.stroke
      ..strokeWidth = focus.isEmpty ? 2.5 : 1.4
      ..isAntiAlias = true;
    for (final d in ringed) {
      canvas.drawPath(svgPath(d), stroke);
    }
  }

  @override
  bool shouldRepaint(BodyPainter old) =>
      old.gc != gc ||
      old.token != token ||
      old.skin != skin ||
      old.outline != outline ||
      old.crop != crop ||
      old.quiet != quiet ||
      !mapEquals(old.areas, areas) ||
      !setEquals(old.focus, focus) ||
      old.art != art;
}

Color untrainedColor(GymColors gc, int? days) {
  final idle = idleMuscle(gc);
  if (days == null || days >= 14) return gc.danger;
  if (days >= 7) return Color.lerp(gc.warn, gc.danger, (days - 7) / 7)!;
  if (days >= 4) return Color.lerp(idle, gc.warn, 0.35 + (days - 4) * 0.2)!;
  return Color.lerp(idle, gc.sage, 0.35)!;
}

class BodyUntrainedMap extends StatelessWidget {
  const BodyUntrainedMap({super.key, required this.days, this.focus, this.onTap});

  final Map<String, int?> days;
  final String? focus;
  final ValueChanged<String>? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final keys = days.keys.toList()..sort();
    return _BodyCanvas(
      onTap: onTap,
      chosen: {?focus},
      painter: BodyPainter(
        gc: gc,
        token: 'u${keys.map((k) => '$k${days[k] ?? 'n'}').join(',')}',
        color: (id) => untrainedColor(gc, days[id]),
        outline: focus,
      ),
    );
  }
}

final Map<String, Rect> _zoneViews = {};

Rect bodyViewFor(List<String> muscles) => _zoneViews.putIfAbsent('${currentBody.id}${muscles.join(',')}', () {
      var front = 0.0, back = 0.0;
      for (final id in muscles) {
        for (final d in currentBody.fills[id] ?? const <String>[]) {
          final box = svgPath(d).getBounds();
          if (box.center.dx < bodySplitX) {
            front += box.width * box.height;
          } else {
            back += box.width * box.height;
          }
        }
      }
      if (front > back * 8) return kBodyFront;
      if (back > front * 8) return kBodyBack;
      return kBodyBoth;
    });

class BodyZoneArt extends StatelessWidget {
  const BodyZoneArt({super.key, required this.muscles, required this.height, this.color});

  final List<String> muscles;
  final double height;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final view = bodyViewFor(muscles);
    final idle = idleMuscle(gc);
    return CustomPaint(
      size: Size(height * view.width / view.height, height),
      painter: BodyPainter(
        gc: gc,
        token: 'z${muscles.join(',')}$color${fit.heatTone}',
        crop: view,
        color: (id) => muscles.contains(id) ? color ?? bodyRamp(gc, id)[2] : idle,
      ),
    );
  }
}

class MiniBody extends StatelessWidget {
  const MiniBody({super.key, required this.sets, this.done, required this.height});

  final Map<String, double> sets;
  final Map<String, double>? done;
  final double height;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final top = sets.values.fold(0.0, (a, b) => b > a ? b : a);
    final idle = idleMuscle(gc);
    final ticked = done;
    Color colorOf(String id) {
      final n = sets[id] ?? 0;
      if (n <= 0 || top <= 0) return idle;
      final ramp = bodyRamp(gc, id);
      final faint = Color.lerp(idle, ramp[1], 0.55)!;
      if (ticked == null) return ramp[((n / top) * (heatLevels - 1)).round().clamp(0, heatLevels - 1)];
      final d = ticked[id] ?? 0;
      if (d <= 0) return faint;
      return Color.lerp(faint, ramp[heatLevels - 1], (d / n).clamp(0.0, 1.0))!;
    }

    final keys = sets.keys.toList()..sort();
    final token = 'm${keys.map((k) => '$k${sets[k]!.toStringAsFixed(1)}/${ticked?[k]?.toStringAsFixed(1) ?? '-'}').join(',')}';
    return RepaintBoundary(
      child: CustomPaint(
        size: Size(height / kBodyAspect, height),
        painter: BodyPainter(gc: gc, token: '$token${fit.heatTone}', color: colorOf, quiet: true),
      ),
    );
  }
}
