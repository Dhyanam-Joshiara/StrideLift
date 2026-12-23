import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';

const String kByMuscle = 'muscle';

const List<String> kColorGroups = ['Legs', 'Shoulders', 'Chest', 'Back', 'Arms', 'Core'];

const Map<String, Color> _onDark = {
  'Legs': Color(0xFF66A4FA),
  'Shoulders': Color(0xFFEFCB24),
  'Chest': Color(0xFFF95E50),
  'Back': Color(0xFF68C795),
  'Arms': Color(0xFFA861FF),
  'Core': Color(0xFFFCA9D2),
};

const Map<String, Color> _onLight = {
  'Legs': Color(0xFF0956E7),
  'Shoulders': Color(0xFFC58709),
  'Chest': Color(0xFFD63728),
  'Back': Color(0xFF1F8962),
  'Arms': Color(0xFF8041AE),
  'Core': Color(0xFFE248A9),
};

Color groupColor(String group, {required bool dark}) {
  final table = dark ? _onDark : _onLight;
  return table[group] ?? table['Core']!;
}

Color muscleColor(String muscle, {required bool dark}) => groupColor(muscleGroup(muscle), dark: dark);

List<Color> muscleRamp(String muscle, Color idle, {required bool dark}) {
  final full = muscleColor(muscle, dark: dark);
  return [for (final k in const [0.4, 0.6, 0.8, 1.0]) Color.lerp(idle, full, k)!];
}

class MuscleTones {
  MuscleTones(this.sets, this.mains, {required this.dark});

  final Map<String, double> sets;
  final Set<String> mains;
  final bool dark;

  late final Map<String, double> _byGroup = () {
    final out = <String, double>{};
    for (final e in sets.entries) {
      if (e.value <= 0) continue;
      final g = muscleGroup(e.key);
      out[g] = math.max(out[g] ?? 0, e.value);
    }
    return out;
  }();

  late final double _top = _byGroup.values.fold(0.0, math.max);

  double strength(String muscle) {
    final n = sets[muscle] ?? 0;
    final group = _byGroup[muscleGroup(muscle)] ?? 0;
    if (n <= 0 || group <= 0) return 0;
    final share = 0.65 * n / group + 0.35 * n / _top;
    return mains.contains(muscle) ? 0.6 + 0.4 * share : 0.32 + 0.2 * share;
  }

  Color of(String muscle) {
    final full = muscleColor(muscle, dark: dark);
    return full.withValues(alpha: strength(muscle));
  }

  late final List<String> groups = [
    for (final g in kColorGroups)
      if (mains.any((m) => muscleGroup(m) == g && (sets[m] ?? 0) > 0)) g,
  ]..sort((a, b) => _byGroup[b]!.compareTo(_byGroup[a]!));
}

Shader muscleShader(Color tone, Rect box) => LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color.lerp(tone, Colors.white.withValues(alpha: tone.a), 0.26)!, tone, Color.lerp(tone, Colors.black.withValues(alpha: tone.a), 0.14)!],
      stops: const [0, 0.55, 1],
    ).createShader(box);

class MuscleLegend extends StatelessWidget {
  const MuscleLegend({super.key, required this.groups, required this.dark, required this.style, this.dot = 8, this.alignment = WrapAlignment.start});

  final List<String> groups;
  final bool dark;
  final TextStyle style;
  final double dot;
  final WrapAlignment alignment;

  @override
  Widget build(BuildContext context) => Wrap(
        alignment: alignment,
        spacing: dot * 1.4,
        runSpacing: dot * 0.7,
        children: [
          for (final g in groups)
            Row(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: dot,
                height: dot,
                decoration: BoxDecoration(color: groupColor(g, dark: dark), shape: BoxShape.circle),
              ),
              SizedBox(width: dot * 0.7),
              Text(t.muscleGroupName(g), maxLines: 1, style: style),
            ]),
        ],
      );
}

class MuscleSwatch extends StatelessWidget {
  const MuscleSwatch({super.key, required this.dark, this.groups = const ['Legs', 'Shoulders', 'Chest', 'Back']});

  final bool dark;
  final List<String> groups;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: _SwatchPainter([for (final g in groups) groupColor(g, dark: dark)]),
        child: const SizedBox.expand(),
      );
}

class _SwatchPainter extends CustomPainter {
  _SwatchPainter(this.colors);

  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final box = Offset.zero & size;
    final step = 2 * math.pi / colors.length;
    for (final (i, c) in colors.indexed) {
      canvas.drawArc(box, -math.pi / 2 + i * step, step + 0.02, true, Paint()..color = c);
    }
  }

  @override
  bool shouldRepaint(_SwatchPainter old) => !colorsMatch(old.colors, colors);

  static bool colorsMatch(List<Color> a, List<Color> b) =>
      a.length == b.length && [for (var i = 0; i < a.length; i++) a[i] == b[i]].every((x) => x);
}
