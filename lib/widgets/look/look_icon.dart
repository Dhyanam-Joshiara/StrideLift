import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

import '../../theme/app_colors.dart';

class LookIconData {
  const LookIconData(this.line, this.solid);

  final String line;
  final String solid;
}

class LookIcon extends StatelessWidget {
  const LookIcon(this.icon, {super.key, this.size = 24, this.color, this.accent, this.label});

  final LookIconData icon;
  final double size;
  final Color? color;
  final Color? accent;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final art = CustomPaint(
      size: Size.square(size),
      painter: _LookIconPainter(icon, color ?? gc.text, accent ?? gc.ember),
    );
    final said = label;
    return said == null ? ExcludeSemantics(child: art) : Semantics(image: true, label: said, child: art);
  }
}

LookIconData? sportLook(String id) => switch (id) {
      'outdoor-run' => LookIcons.run,
      'outdoor-walk' => LookIcons.steps,
      'outdoor-hike' => LookIcons.hill,
      'outdoor-cycling' => LookIcons.bike,
      'swim' => LookIcons.swim,
      'jump-rope' => LookIcons.skipping,
      'cricket' => LookIcons.cricket,
      'badminton' => LookIcons.badminton,
      'yoga' => LookIcons.yogaMat,
      _ => null,
    };

LookIconData? muscleLook(String id) => switch (id) {
      'chest' => LookIcons.chest,
      'shoulders' => LookIcons.shoulder,
      'back' || 'lowerback' || 'trapezius' => LookIcons.back,
      'abdomen' || 'obliques' => LookIcons.core,
      'biceps' || 'triceps' || 'forearm' => LookIcons.arm,
      'quads' || 'hamstrings' || 'glutes' || 'calves' => LookIcons.leg,
      _ => null,
    };

final Map<LookIconData, (Path, Path)> _paths = {};

void paintLookIcon(Canvas canvas, LookIconData icon, Rect box, {required Color color, required Color accent}) {
  final (line, solid) = _paths.putIfAbsent(icon, () => (parseSvgPathData(icon.line), icon.solid.isEmpty ? Path() : parseSvgPathData(icon.solid)));
  canvas.save();
  canvas.translate(box.left, box.top);
  canvas.scale(box.width / 24);
  canvas.drawPath(solid, Paint()..color = accent);
  canvas.drawPath(
      line,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.9
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round);
  canvas.restore();
}

class _LookIconPainter extends CustomPainter {
  const _LookIconPainter(this.icon, this.color, this.accent);

  final LookIconData icon;
  final Color color;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) => paintLookIcon(canvas, icon, Offset.zero & size, color: color, accent: accent);

  @override
  bool shouldRepaint(_LookIconPainter old) => old.icon != icon || old.color != color || old.accent != accent;
}

class LookIcons {
  LookIcons._();

  static const home = LookIconData(
    'M3.500 11L12 3.500 20.500 11v8a1.500 1.500 0 0 1-1.500 1.500H5A1.500 1.500 0 0 1 3.500 19z',
    'M10.4 13.5h3.2a0.8 0.8 0 0 1 0.8 0.8v5.4a0.8 0.8 0 0 1 -0.8 0.8h-3.2a0.8 0.8 0 0 1 -0.8 -0.8v-5.4a0.8 0.8 0 0 1 0.8 -0.8z',
  );
  static const progress = LookIconData(
    'M3 3.500V19A1.500 1.500 0 0 0 4.500 20.500H21M7 15.500l4-4.500 3 2.500 5.500-7',
    'M16.9 6.3a2.4 2.4 0 1 0 4.8 0a2.4 2.4 0 1 0 -4.8 0z',
  );
  static const liftAndRun = LookIconData(
    'M10.800 2.800A9.500 9.500 0 0 0 10.800 21.200zM14 2.800a9.500 9.500 0 0 1 0 18.400M14 7.300a4.900 4.900 0 0 1 0 9.400',
    'M10.800 7.500a4.700 4.700 0 0 0 0 9z',
  );
  static const medal = LookIconData(
    'M7.500 2.500l3 6M16.500 2.500l-3 6M6 15.3a6 6 0 1 0 12 0a6 6 0 1 0 -12 0z',
    'M9.4 15.3a2.6 2.6 0 1 0 5.2 0a2.6 2.6 0 1 0 -5.2 0z',
  );
  static const streak = LookIconData(
    'M12 2.500c.8 3.500 6.500 6 6.500 11.500a6.500 6.500 0 0 1-13 0c0-2.500 1.300-4 2.700-5.200C8.500 10.500 9 11 10 11.200 10.200 8 10.500 5 12 2.500z',
    'M12 13c1.500 1.400 2.600 2.500 2.600 4a2.600 2.600 0 0 1-5.200 0c0-1.500 1.300-2.500 2.600-4z',
  );
  static const barbell = LookIconData(
    'M1.500 12h21M3.800 9v6M20.200 9v6',
    'M7.2 5h0.8a1.2 1.2 0 0 1 1.2 1.2v11.6a1.2 1.2 0 0 1 -1.2 1.2h-0.8a1.2 1.2 0 0 1 -1.2 -1.2v-11.6a1.2 1.2 0 0 1 1.2 -1.2zM16 5h0.8a1.2 1.2 0 0 1 1.2 1.2v11.6a1.2 1.2 0 0 1 -1.2 1.2h-0.8a1.2 1.2 0 0 1 -1.2 -1.2v-11.6a1.2 1.2 0 0 1 1.2 -1.2z',
  );
  static const dumbbell = LookIconData(
    'M8.500 12h7M4.6 7.2h2.3a1.6 1.6 0 0 1 1.6 1.6v6.4a1.6 1.6 0 0 1 -1.6 1.6h-2.3a1.6 1.6 0 0 1 -1.6 -1.6v-6.4a1.6 1.6 0 0 1 1.6 -1.6zM17.1 7.2h2.3a1.6 1.6 0 0 1 1.6 1.6v6.4a1.6 1.6 0 0 1 -1.6 1.6h-2.3a1.6 1.6 0 0 1 -1.6 -1.6v-6.4a1.6 1.6 0 0 1 1.6 -1.6z',
    'M5.5 9h0.6a0.8 0.8 0 0 1 0.8 0.8v4.4a0.8 0.8 0 0 1 -0.8 0.8h-0.6a0.8 0.8 0 0 1 -0.8 -0.8v-4.4a0.8 0.8 0 0 1 0.8 -0.8zM17.9 9h0.6a0.8 0.8 0 0 1 0.8 0.8v4.4a0.8 0.8 0 0 1 -0.8 0.8h-0.6a0.8 0.8 0 0 1 -0.8 -0.8v-4.4a0.8 0.8 0 0 1 0.8 -0.8z',
  );
  static const kettlebell = LookIconData(
    'M8.300 10L7.600 6.300C7.300 4.600 8.400 3.200 10 3.200h4c1.600 0 2.700 1.400 2.400 3.100L15.700 10M5.8 14.8a6.2 6.2 0 1 0 12.4 0a6.2 6.2 0 1 0 -12.4 0z',
    'M9.5 14.8a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0z',
  );
  static const plate = LookIconData(
    'M2.7 12a9.3 9.3 0 1 0 18.6 0a9.3 9.3 0 1 0 -18.6 0zM6.500 12A5.500 5.500 0 0 1 12 6.500M17.500 12a5.500 5.500 0 0 1-5.500 5.500',
    'M9.7 12a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0z',
  );
  static const loadedBar = LookIconData(
    'M1.800 12H5M18.700 12h3.500M11.7 5.5h1.2a1.2 1.2 0 0 1 1.2 1.2v10.6a1.2 1.2 0 0 1 -1.2 1.2h-1.2a1.2 1.2 0 0 1 -1.2 -1.2v-10.6a1.2 1.2 0 0 1 1.2 -1.2zM16.7 8h1a1 1 0 0 1 1 1v6a1 1 0 0 1 -1 1h-1a1 1 0 0 1 -1 -1v-6a1 1 0 0 1 1 -1z',
    'M6.2 3h1.6a1.2 1.2 0 0 1 1.2 1.2v15.6a1.2 1.2 0 0 1 -1.2 1.2h-1.6a1.2 1.2 0 0 1 -1.2 -1.2v-15.6a1.2 1.2 0 0 1 1.2 -1.2z',
  );
  static const bench = LookIconData(
    'M6 14.500v6M15 14.500v6M19 3v17.500M15.500 5.500h7',
    'M4.1 10.8h11.3a1.6 1.6 0 0 1 1.6 1.6v0.6a1.6 1.6 0 0 1 -1.6 1.6h-11.3a1.6 1.6 0 0 1 -1.6 -1.6v-0.6a1.6 1.6 0 0 1 1.6 -1.6z',
  );
  static const pullUp = LookIconData(
    'M2.500 3h19M7.500 3l1.200 6L12 10.800 15.300 9l1.200-6M12 10.800v5.200l-2.200 5M12 16l2.200 5',
    'M9.9 6.6a2.1 2.1 0 1 0 4.2 0a2.1 2.1 0 1 0 -4.2 0z',
  );
  static const skipping = LookIconData(
    'M7 8.500C-4 25.500 28 25.500 17 8.500',
    'M8.967 2.316L9.231 2.457A1.3 1.3 0 0 1 9.769 4.215L7.703 8.1A1.3 1.3 0 0 1 5.945 8.637L5.68 8.496A1.3 1.3 0 0 1 5.143 6.738L7.208 2.853A1.3 1.3 0 0 1 8.967 2.316zM14.769 2.457L15.033 2.316A1.3 1.3 0 0 1 16.792 2.853L18.857 6.738A1.3 1.3 0 0 1 18.32 8.496L18.055 8.637A1.3 1.3 0 0 1 16.297 8.1L14.231 4.215A1.3 1.3 0 0 1 14.769 2.457z',
  );
  static const run = LookIconData(
    'M13.500 8.500L10 14l4 2.700-1.300 5M10 14l-2.300 3.800H3.800M13.500 8.500L9 8 6.500 11.300M13.500 8.500l2.600 3.200 3.700-.7',
    'M13.2 4.4a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0z',
  );
  static const shoe = LookIconData(
    'M2.800 16.300V8.200c1.800 1.200 3.700.8 4.900-1.200L9.200 5.800l4.800 5.400c1.700 1.300 6.600 1.200 7.200 5.100zM10.300 10.400l1.900-1.600M12.700 12.600l1.900-1.500',
    'M2 16.300h20v1.500a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2z',
  );
  static const track = LookIconData(
    'M9 4.8h6a7.2 7.2 0 0 1 7.2 7.2v0a7.2 7.2 0 0 1 -7.2 7.2h-6a7.2 7.2 0 0 1 -7.2 -7.2v0a7.2 7.2 0 0 1 7.2 -7.2z',
    'M9 9.6h6a2.4 2.4 0 0 1 2.4 2.4v0a2.4 2.4 0 0 1 -2.4 2.4h-6a2.4 2.4 0 0 1 -2.4 -2.4v0a2.4 2.4 0 0 1 2.4 -2.4z',
  );
  static const stopwatch = LookIconData(
    'M4.4 14a7.6 7.6 0 1 0 15.2 0a7.6 7.6 0 1 0 -15.2 0zM9.300 2.500h5.400M12 2.500v3.900M18.300 6.200l1.500 1.500',
    'M12 14V9.300A4.700 4.700 0 0 1 16.700 14z',
  );
  static const hill = LookIconData(
    'M1.800 19.800L9 5.500l7.300 14.300z',
    'M13.200 11.500l1.800-2.300 7.200 10.600h-4.800z',
  );
  static const route = LookIconData(
    'M7 19h8.700a3.600 3.600 0 0 0 0-7.200H9.300a3.500 3.500 0 0 1 0-7H14M2.5 19a2.1 2.1 0 1 0 4.2 0a2.1 2.1 0 1 0 -4.2 0z',
    'M15.2 4.9a3 3 0 1 0 6 0a3 3 0 1 0 -6 0z',
  );
  static const finish = LookIconData(
    'M4 2.500v19M4 4h16.500v10H4',
    'M5 5h5v4h-5zM12.2 9h7.3v4h-7.3z',
  );
  static const bike = LookIconData(
    'M1.7 15.8a3.9 3.9 0 1 0 7.8 0a3.9 3.9 0 1 0 -7.8 0zM14.5 15.8a3.9 3.9 0 1 0 7.8 0a3.9 3.9 0 1 0 -7.8 0zM5.600 15.800l3.600-7h6l3.200 7M9.200 8.800l3 7 3-7-.9-3.300h2.900M7.500 8.500h3.300',
    'M4.1 15.8a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0 -3 0zM16.9 15.8a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0 -3 0z',
  );
  static const swim = LookIconData(
    'M1.800 15.500c1.700-1.500 3.400-1.500 5.100 0s3.400 1.500 5.100 0 3.400-1.500 5.100 0 3.400 1.500 5.100 0M1.800 20c1.700-1.500 3.400-1.500 5.100 0s3.400 1.500 5.100 0 3.400-1.500 5.100 0 3.400 1.500 5.100 0M5 12l5.500-3.500L8 5.500l4.500-2',
    'M14.5 9a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0z',
  );
  static const cricket = LookIconData(
    'M13.637 8.805L14.863 9.833A2 2 0 0 1 15.109 12.651L9.003 19.928A2 2 0 0 1 6.185 20.175L4.959 19.146A2 2 0 0 1 4.713 16.329L10.819 9.051A2 2 0 0 1 13.637 8.805zM14.25 9.319L18.749 3.957',
    'M16 18.3a2.6 2.6 0 1 0 5.2 0a2.6 2.6 0 1 0 -5.2 0z',
  );
  static const badminton = LookIconData(
    'M7.699 13.261L11.559 0.948M12.286 16.473L22.536 8.634M9.992 14.867L17.277 4.464M11.559 0.948C14.017 1.449 14.877 3.882 17.277 4.464C18.645 6.52 21.225 6.496 22.536 8.634M9.617 7.035L17.481 12.541',
    'M6.757 13.212L12.655 17.341L11.737 18.652A3.6 3.6 0 0 1 5.839 14.522z',
  );
  static const steps = LookIconData(
    'M6.500 4c2 0 3.200 2 3.200 4.600 0 1.900-.6 3-.7 4.400H4.700C4.500 11 3.300 9.800 3.300 7.500 3.300 5.500 4.700 4 6.500 4zM17.500 8c1.800 0 3.200 1.500 3.200 3.500 0 2.300-1.200 3.500-1.400 5.500H15c-.1-1.400-.7-2.500-.7-4.400C14.300 10 15.500 8 17.500 8z',
    'M6.2 14.9h1.3a1.6 1.6 0 0 1 1.6 1.6v0.2a1.6 1.6 0 0 1 -1.6 1.6h-1.3a1.6 1.6 0 0 1 -1.6 -1.6v-0.2a1.6 1.6 0 0 1 1.6 -1.6zM16.5 18.9h1.3a1.6 1.6 0 0 1 1.6 1.6v0.2a1.6 1.6 0 0 1 -1.6 1.6h-1.3a1.6 1.6 0 0 1 -1.6 -1.6v-0.2a1.6 1.6 0 0 1 1.6 -1.6z',
  );
  static const yogaMat = LookIconData(
    'M6.800 20.300H22v-7.800H11.300M2.1 15.6a4.7 4.7 0 1 0 9.4 0a4.7 4.7 0 1 0 -9.4 0z',
    'M5.1 15.6a1.7 1.7 0 1 0 3.4 0a1.7 1.7 0 1 0 -3.4 0z',
  );
  static const chest = LookIconData(
    'M9.200 2.800v2.400C9.200 6.600 4 6.300 3.300 10L2.800 14.500M14.800 2.800v2.400c0 1.400 5.200 1.100 5.900 4.800l.5 4.500M7 11.500l.7 4-.9 5.700M17 11.500l-.7 4 .9 5.700',
    'M9.2 8.2h0.7a1.5 1.5 0 0 1 1.5 1.5v1a1.5 1.5 0 0 1 -1.5 1.5h-0.7a1.5 1.5 0 0 1 -1.5 -1.5v-1a1.5 1.5 0 0 1 1.5 -1.5zM14.1 8.2h0.7a1.5 1.5 0 0 1 1.5 1.5v1a1.5 1.5 0 0 1 -1.5 1.5h-0.7a1.5 1.5 0 0 1 -1.5 -1.5v-1a1.5 1.5 0 0 1 1.5 -1.5z',
  );
  static const shoulder = LookIconData(
    'M9.200 2.800v2.400C9.200 6.600 4 6.300 3.300 10L2.800 14.500M14.800 2.800v2.400c0 1.400 5.200 1.100 5.900 4.800l.5 4.500M7 11.500l.7 4-.9 5.700M17 11.500l-.7 4 .9 5.700',
    'M3.4 9.3a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0zM15.6 9.3a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0z',
  );
  static const back = LookIconData(
    'M9.200 2.800v2.400C9.200 6.600 4 6.300 3.300 10L2.800 14.500M14.800 2.800v2.400c0 1.400 5.200 1.100 5.900 4.800l.5 4.500M7 11.500l.7 4-.9 5.700M17 11.500l-.7 4 .9 5.700',
    'M7.600 8.300c1.500.8 7.300.8 8.800 0l-1 5.400-2.400 3.600h-2l-2.400-3.600z',
  );
  static const core = LookIconData(
    'M9.200 2.800v2.400C9.200 6.600 4 6.300 3.300 10L2.800 14.500M14.800 2.800v2.400c0 1.400 5.200 1.100 5.900 4.800l.5 4.500M7 11.500l.7 4-.9 5.700M17 11.500l-.7 4 .9 5.700',
    'M11 12.3h2a1.6 1.6 0 0 1 1.6 1.6v4.5a1.6 1.6 0 0 1 -1.6 1.6h-2a1.6 1.6 0 0 1 -1.6 -1.6v-4.5a1.6 1.6 0 0 1 1.6 -1.6z',
  );
  static const arm = LookIconData(
    'M7.2 2.3h2.4a1.9 1.9 0 0 1 1.9 1.9v1.1a1.9 1.9 0 0 1 -1.9 1.9h-2.4a1.9 1.9 0 0 1 -1.9 -1.9v-1.1a1.9 1.9 0 0 1 1.9 -1.9zM6 7.200L3.500 16.500c-.6 2.500.9 4.200 3.300 4.200H22M11 7.200l-.7 5.600c1.600-3.500 7.200-3.900 8.700-.2.500 1 1.500 1.600 3 1.600',
    'M11.5 14.9a3.2 2.3 0 1 0 6.4 0a3.2 2.3 0 1 0 -6.4 0z',
  );
  static const leg = LookIconData(
    'M7.200 2.500c-1.500 4.700.2 7 .7 9.800.4 2.700-1.300 5-1 9H17c0-1.700-1.800-2.500-4-2.900.2-2.700 2.200-4.200 2.200-7 0-2.300 1.300-5 .8-8.900',
    'M9.1 6.9a2.2 3.7 0 1 0 4.4 0a2.2 3.7 0 1 0 -4.4 0z',
  );
  static const heart = LookIconData(
    'M12 20.500C5.500 16 2.500 12.700 2.500 8.800 2.500 5.800 4.700 3.500 7.500 3.500c1.900 0 3.500 1 4.500 2.700 1-1.700 2.600-2.700 4.500-2.700 2.800 0 5 2.300 5 5.300 0 3.900-3 7.200-9.500 11.700z',
    'M12 16c-3-2.300-4.700-4-4.700-5.900 0-1.500 1-2.500 2.300-2.500 1 0 1.900.6 2.400 1.500.5-.9 1.400-1.500 2.400-1.500 1.300 0 2.300 1 2.300 2.500 0 1.900-1.700 3.600-4.700 5.900z',
  );
  static const bed = LookIconData(
    'M2.500 5v15M2.500 16.500h19V20M21.500 16.500v-2.700a3.500 3.500 0 0 0-3.500-3.500h-6.500v6.200',
    'M6.1 10.8h1.8a1.6 1.6 0 0 1 1.6 1.6v0.5a1.6 1.6 0 0 1 -1.6 1.6h-1.8a1.6 1.6 0 0 1 -1.6 -1.6v-0.5a1.6 1.6 0 0 1 1.6 -1.6z',
  );
  static const bottle = LookIconData(
    'M9.300 2.500h5.400v3.300H9.300zM8.800 5.800C7.400 7.300 6.500 8.500 6.500 10.500v9a2 2 0 0 0 2 2h7a2 2 0 0 0 2-2v-9c0-2-.9-3.200-2.300-4.700z',
    'M9.6 13h4.8a1 1 0 0 1 1 1v4.4a1 1 0 0 1 -1 1h-4.8a1 1 0 0 1 -1 -1v-4.4a1 1 0 0 1 1 -1z',
  );
  static const moon = LookIconData(
    'M20 14.300A8.700 8.700 0 1 1 9.700 4a7 7 0 0 0 10.300 10.300z',
    'M14.8 6a2.2 2.2 0 1 0 4.4 0a2.2 2.2 0 1 0 -4.4 0z',
  );
  static const thali = LookIconData(
    'M2.5 12a9.5 9.5 0 1 0 19 0a9.5 9.5 0 1 0 -19 0zM5.3 10.6a2 2 0 1 0 4 0a2 2 0 1 0 -4 0zM10.8 7a2 2 0 1 0 4 0a2 2 0 1 0 -4 0z',
    'M8.700 18.300a5.400 5.400 0 0 1 9.700-4.600z',
  );
  static const bowl = LookIconData(
    'M2.500 11.500h19c0 5-3.500 8.500-9.500 8.500s-9.500-3.500-9.500-8.500z',
    'M5.500 9.500c1-3.200 3.500-5 6.500-5s5.500 1.800 6.500 5z',
  );
  static const banana = LookIconData(
    'M4 4l2.600-1.300C6.800 9 11.500 12.800 20 13.200l1.300 2.600C13 22.500 2 16 4 4z',
    'M6.300 10.200c2 5 7 7.300 11.400 6-5-.2-9-2.300-11.400-6z',
  );
  static const routine = LookIconData(
    'M10 5.500h11M10 12h11M10 18.500h11M2.800 12l1.500 1.500 2.600-3M2.800 18.500l1.500 1.500 2.600-3',
    'M2.7 5.5a2 2 0 1 0 4 0a2 2 0 1 0 -4 0z',
  );
  static const calendar = LookIconData(
    'M6 4.5h12a3 3 0 0 1 3 3v10.5a3 3 0 0 1 -3 3h-12a3 3 0 0 1 -3 -3v-10.5a3 3 0 0 1 3 -3zM3 9.800h18M7.500 2.500v4M16.500 2.500v4',
    'M13.6 13h2.8a1 1 0 0 1 1 1v2.5a1 1 0 0 1 -1 1h-2.8a1 1 0 0 1 -1 -1v-2.5a1 1 0 0 1 1 -1z',
  );
  static const plan = LookIconData(
    'M2.7 12a9.3 9.3 0 1 0 18.6 0a9.3 9.3 0 1 0 -18.6 0z',
    'M16.800 7.200l-2.800 6.800-6.800 2.800 2.800-6.800z',
  );
  static const history = LookIconData(
    'M4 7.500A9.300 9.300 0 1 1 2.700 12M3.500 3.500v4.500H8M12 7v5l3.500 2',
    'M10.2 12a1.8 1.8 0 1 0 3.6 0a1.8 1.8 0 1 0 -3.6 0z',
  );
  static const tools = LookIconData(
    'M7 2.5h10a3 3 0 0 1 3 3v13a3 3 0 0 1 -3 3h-10a3 3 0 0 1 -3 -3v-13a3 3 0 0 1 3 -3zM8.200 13h.1M12 13h.1M15.800 13h.1M8.200 17.300h.1M12 17.300h3.800',
    'M8.3 5.8h7.4a1 1 0 0 1 1 1v1.7a1 1 0 0 1 -1 1h-7.4a1 1 0 0 1 -1 -1v-1.7a1 1 0 0 1 1 -1z',
  );
  static const journal = LookIconData(
    'M6 2.500h11a2.500 2.500 0 0 1 2.500 2.500v14a2.500 2.500 0 0 1-2.500 2.500H6zM6 2.500v19M3.500 7.500H6M3.500 12H6M3.500 16.500H6',
    'M10.5 6.5h4.5a1 1 0 0 1 1 1v1.5a1 1 0 0 1 -1 1h-4.5a1 1 0 0 1 -1 -1v-1.5a1 1 0 0 1 1 -1z',
  );
  static const friends = LookIconData(
    'M5 8.2a3.5 3.5 0 1 0 7 0a3.5 3.5 0 1 0 -7 0zM2 20c.3-4 2.800-6.300 6.500-6.300s6.200 2.300 6.500 6.300M17 14c3 .4 4.800 2.500 5 6',
    'M13.9 8.8a2.9 2.9 0 1 0 5.8 0a2.9 2.9 0 1 0 -5.8 0z',
  );
  static const target = LookIconData(
    'M2.7 12a9.3 9.3 0 1 0 18.6 0a9.3 9.3 0 1 0 -18.6 0zM6.8 12a5.2 5.2 0 1 0 10.4 0a5.2 5.2 0 1 0 -10.4 0z',
    'M10 12a2 2 0 1 0 4 0a2 2 0 1 0 -4 0z',
  );
  static const camera = LookIconData(
    'M8.500 5l1.300-2h4.400l1.300 2H19a2.500 2.500 0 0 1 2.500 2.500v10.500a2.500 2.500 0 0 1-2.500 2.500H5a2.500 2.500 0 0 1-2.500-2.500V7.500A2.500 2.500 0 0 1 5 5zM7.7 12.7a4.3 4.3 0 1 0 8.6 0a4.3 4.3 0 1 0 -8.6 0z',
    'M10.2 12.7a1.8 1.8 0 1 0 3.6 0a1.8 1.8 0 1 0 -3.6 0z',
  );
  static const weight = LookIconData(
    'M6.8 3.5h10.4a4 4 0 0 1 4 4v9a4 4 0 0 1 -4 4h-10.4a4 4 0 0 1 -4 -4v-9a4 4 0 0 1 4 -4zM7 11.500a5.300 5.300 0 0 1 10 0z',
    'M11 11.500l2.600-3.500.9.700-1.700 2.800z',
  );
  static const mood = LookIconData(
    'M2.7 12a9.3 9.3 0 1 0 18.6 0a9.3 9.3 0 1 0 -18.6 0zM8 14.300c1.800 2.900 6.200 2.900 8 0',
    'M7.2 9.5a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0 -3 0zM13.8 9.5a1.5 1.5 0 1 0 3 0a1.5 1.5 0 1 0 -3 0z',
  );
  static const cycle = LookIconData(
    'M12 2.700a9.300 9.300 0 1 1-8 4.600',
    'M4.2 4.7a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0z',
  );
  static const leaf = LookIconData(
    'M4.500 19.500C3 10 8 3.500 20.500 3.500c.5 11-5 17.500-13.500 15.300M3 21.500c2.500-5.500 5.500-8.800 10-11.500',
    'M14.5 7.7a1.8 1.8 0 1 0 3.6 0a1.8 1.8 0 1 0 -3.6 0z',
  );
  static const recovery = LookIconData(
    'M9 13.500V5.500a3 3 0 0 1 6 0v8a5 5 0 1 1-6 0zM18.500 5h3M18.500 9h3',
    'M9.5 17.3a2.5 2.5 0 1 0 5 0a2.5 2.5 0 1 0 -5 0z',
  );
  static const swap = LookIconData(
    'M4 8.500h15M15.500 4.500l4 4-4 4M20 15.800H5',
    '',
  );
  static const ski = LookIconData(
    'M4 21.300h16M12 21.300V3M8.500 3h7M7 13l-2.500 5M17 13l2.500 5M9.8 8.2a2.2 2.2 0 1 0 4.4 0a2.2 2.2 0 1 0 -4.4 0z',
    'M6.9 9.5h0.2a1.2 1.2 0 0 1 1.2 1.2v2.6a1.2 1.2 0 0 1 -1.2 1.2h-0.2a1.2 1.2 0 0 1 -1.2 -1.2v-2.6a1.2 1.2 0 0 1 1.2 -1.2zM16.9 9.5h0.2a1.2 1.2 0 0 1 1.2 1.2v2.6a1.2 1.2 0 0 1 -1.2 1.2h-0.2a1.2 1.2 0 0 1 -1.2 -1.2v-2.6a1.2 1.2 0 0 1 1.2 -1.2z',
  );
  static const sled = LookIconData(
    'M2 20.500h16.500c1.800 0 3-1 3.300-2.700M6 20.300v-4.500M15 20.300v-4.500M4.500 3v12.500M8.500 3v5',
    'M4.3 9.5h12.4a1.3 1.3 0 0 1 1.3 1.3v3.4a1.3 1.3 0 0 1 -1.3 1.3h-12.4a1.3 1.3 0 0 1 -1.3 -1.3v-3.4a1.3 1.3 0 0 1 1.3 -1.3z',
  );
  static const rower = LookIconData(
    'M1.800 18.500h20M4 18.300V13M19.500 18.300l-2.500-5M6 10.800l5.500 3.700 5-3.500M11.500 14.500l-3 3.700M1.7 10.7a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0z',
    'M10 7.2a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0z',
  );
  static const carry = LookIconData(
    'M12 7.500v6.500l-2.700 7M12 14l2.700 7M7 9.200l5-1.300 5 1.300M7 9.200v3.300M17 9.200v3.300',
    'M9.7 4a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0zM5.8 12.5h2.4a1.3 1.3 0 0 1 1.3 1.3v2.9a1.3 1.3 0 0 1 -1.3 1.3h-2.4a1.3 1.3 0 0 1 -1.3 -1.3v-2.9a1.3 1.3 0 0 1 1.3 -1.3zM15.8 12.5h2.4a1.3 1.3 0 0 1 1.3 1.3v2.9a1.3 1.3 0 0 1 -1.3 1.3h-2.4a1.3 1.3 0 0 1 -1.3 -1.3v-2.9a1.3 1.3 0 0 1 1.3 -1.3z',
  );
  static const lunge = LookIconData(
    'M11.500 9.500l.5 5 5 .7v6M12 14.500l-5 2.700-3.500 4M17 21.200h2.500',
    'M10.3 3.8a2.2 2.2 0 1 0 4.4 0a2.2 2.2 0 1 0 -4.4 0zM7.3 6.3h9.4a1.8 1.8 0 0 1 1.8 1.8v0a1.8 1.8 0 0 1 -1.8 1.8h-9.4a1.8 1.8 0 0 1 -1.8 -1.8v-0a1.8 1.8 0 0 1 1.8 -1.8z',
  );
  static const wallball = LookIconData(
    'M20.800 2.500v19M8 11.500v5l-2.500 5M8 16.500l3.500 5M8 11.500l5-4.500M4.8 7.3a2.2 2.2 0 1 0 4.4 0a2.2 2.2 0 1 0 -4.4 0z',
    'M13 5a2.7 2.7 0 1 0 5.4 0a2.7 2.7 0 1 0 -5.4 0z',
  );
  static const jump = LookIconData(
    'M3 21.300h18M4.500 16.500c2-6 7-8.500 12-6.500M13.500 7.500l3.500 2.500-3 3',
    'M3.7 8a2.3 2.3 0 1 0 4.6 0a2.3 2.3 0 1 0 -4.6 0zM17.8 15.3h1.7a1.5 1.5 0 0 1 1.5 1.5v0.2a1.5 1.5 0 0 1 -1.5 1.5h-1.7a1.5 1.5 0 0 1 -1.5 -1.5v-0.2a1.5 1.5 0 0 1 1.5 -1.5z',
  );

  static const all = {
    'home': home,
    'progress': progress,
    'liftAndRun': liftAndRun,
    'medal': medal,
    'streak': streak,
    'barbell': barbell,
    'dumbbell': dumbbell,
    'kettlebell': kettlebell,
    'plate': plate,
    'loadedBar': loadedBar,
    'bench': bench,
    'pullUp': pullUp,
    'skipping': skipping,
    'run': run,
    'shoe': shoe,
    'track': track,
    'stopwatch': stopwatch,
    'hill': hill,
    'route': route,
    'finish': finish,
    'bike': bike,
    'swim': swim,
    'cricket': cricket,
    'badminton': badminton,
    'steps': steps,
    'yogaMat': yogaMat,
    'chest': chest,
    'shoulder': shoulder,
    'back': back,
    'core': core,
    'arm': arm,
    'leg': leg,
    'heart': heart,
    'bed': bed,
    'bottle': bottle,
    'moon': moon,
    'thali': thali,
    'bowl': bowl,
    'banana': banana,
    'routine': routine,
    'calendar': calendar,
    'plan': plan,
    'history': history,
    'tools': tools,
    'journal': journal,
    'friends': friends,
    'target': target,
    'camera': camera,
    'weight': weight,
    'mood': mood,
    'cycle': cycle,
    'leaf': leaf,
    'recovery': recovery,
    'swap': swap,
    'ski': ski,
    'sled': sled,
    'rower': rower,
    'carry': carry,
    'lunge': lunge,
    'wallball': wallball,
    'jump': jump,
  };
}
