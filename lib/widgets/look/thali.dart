import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_icon.dart';
import 'look_kit.dart';

enum ThaliKind { bread, bowl, piece, beside }

class ThaliFood {
  const ThaliFood({required this.id, required this.name, this.image, this.art, this.kind = ThaliKind.piece});

  final Object id;
  final String name;
  final Widget? art;
  final ImageProvider? image;
  final ThaliKind kind;
}

class ThaliSpot {
  const ThaliSpot(this.x, this.y, this.size);

  final double x;
  final double y;
  final double size;
}

const kThaliAdd = ThaliSpot(77, -8, 54);

const kThaliSpots = <int, List<ThaliSpot>>{
  1: [ThaliSpot(-26, 0, 140)],
  2: [ThaliSpot(-14, 46, 112), ThaliSpot(-30, -58, 92)],
  3: [ThaliSpot(-4, 44, 108), ThaliSpot(-56, -46, 84), ThaliSpot(32, -64, 76)],
  4: [ThaliSpot(28, 56, 84), ThaliSpot(-58, -36, 78), ThaliSpot(14, -66, 74), ThaliSpot(-52, 48, 72)],
  5: [ThaliSpot(35, 61, 68), ThaliSpot(-35, 61, 68), ThaliSpot(-70, 0, 68), ThaliSpot(-35, -61, 68), ThaliSpot(35, -61, 68)],
  6: [
    ThaliSpot(35, 61, 68),
    ThaliSpot(-35, 61, 68),
    ThaliSpot(-70, 0, 68),
    ThaliSpot(-35, -61, 68),
    ThaliSpot(35, -61, 68),
    ThaliSpot(0, 0, 68),
  ],
};

class Thali extends StatelessWidget {
  const Thali({
    super.key,
    required this.foods,
    this.pale = false,
    this.onFood,
    this.onAdd,
    this.addSaid = '',
    this.moreSaid,
    this.onMore,
    this.size = 244,
  });

  static const most = 6;

  final List<ThaliFood> foods;
  final bool pale;
  final ValueChanged<ThaliFood>? onFood;
  final VoidCallback? onAdd;
  final String addSaid;
  final String Function(int more)? moreSaid;
  final VoidCallback? onMore;
  final double size;

  @override
  Widget build(BuildContext context) {
    final still = lookStill(context);
    final side = [for (final f in foods) if (f.kind == ThaliKind.beside) f].take(2).toList();
    final rest = [for (final f in foods) if (!side.contains(f)) f];
    final plate = rest.take(most).toList();
    final bread = plate.indexWhere((f) => f.kind == ThaliKind.bread);
    if (bread > 0) plate.insert(0, plate.removeAt(bread));
    final more = rest.length - plate.length;
    final spots = kThaliSpots[plate.length] ?? const <ThaliSpot>[];
    return LayoutBuilder(builder: (context, box) {
      final need = side.isEmpty ? size : size + 108;
      final width = box.maxWidth.isFinite ? box.maxWidth : need;
      final k = math.min(1.0, width / need) * size / 244;
      final middle = Offset(width / 2, 122 * k);
      Widget at(ThaliSpot s, Widget child, {Key? key, double grow = 1}) {
        final d = s.size * k * grow;
        return AnimatedPositioned(
          key: key,
          duration: Duration(milliseconds: still ? 0 : 180),
          curve: Curves.easeOutCubic,
          left: middle.dx + s.x * k - d / 2,
          top: middle.dy + s.y * k - d / 2,
          width: d,
          height: d,
          child: child,
        );
      }

      return SizedBox(
        width: width,
        height: 244 * k + 10,
        child: Stack(clipBehavior: Clip.none, children: [
          Positioned(
            left: middle.dx - 122 * k,
            top: 0,
            width: 244 * k,
            height: 244 * k,
            child: const RepaintBoundary(child: _Plate()),
          ),
          for (var i = 0; i < plate.length; i++)
            at(spots[i], _food(plate[i], i, still),
                key: ValueKey(plate[i].id),
                grow: switch (plate[i].kind) { ThaliKind.bread => 1, ThaliKind.bowl => 1, _ => 0.94 }),
          for (var i = 0; i < side.length; i++)
            at(ThaliSpot(i == 0 ? 148 : -148, 78, 62), _food(side[i], plate.length + i, still), key: ValueKey(side[i].id)),
          if (onAdd != null)
            at(plate.isEmpty ? const ThaliSpot(0, 0, 220) : kThaliAdd, _add(plate.isEmpty), key: const ValueKey('add')),
          if (more > 0)
            Positioned(
              left: middle.dx + 80 * k,
              top: 0,
              child: Semantics(
                button: onMore != null,
                label: moreSaid?.call(more) ?? '+$more',
                excludeSemantics: true,
                onTap: onMore,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onMore,
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
                    alignment: Alignment.center,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
                    child: DisplayScale(child: Text('+$more', style: AppTheme.f(16, weight: FontWeight.w700, color: kInk))),
                  ),
                ),
              ),
            ),
        ]),
      );
    });
  }

  Widget _food(ThaliFood food, int i, bool still) {
    final tap = onFood;
    const move = 180, wait = 40;
    final whole = move + wait * i;
    final picture = food.image;
    return Semantics(
      button: tap != null,
      label: food.name,
      excludeSemantics: true,
      onTap: tap == null ? null : () => tap(food),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap == null ? null : () => tap(food),
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: pale ? 0 : 1),
          duration: Duration(milliseconds: still ? 0 : whole),
          curve: Interval(wait * i / whole, 1, curve: Curves.easeOutCubic),
          builder: (context, v, child) => Transform.scale(
            scale: 1 - 0.05 * (1 - v),
            child: CustomPaint(
              foregroundPainter: v < 1 ? _DashPainter(const Color(0xFF5A6A84).withValues(alpha: 1 - v), 2.5, 3) : null,
              child: Opacity(opacity: 0.42 + 0.58 * v, child: child),
            ),
          ),
          child: food.art != null
              ? FittedBox(child: food.art)
              : picture == null
              ? _Plain(food.name)
              : Image(image: picture, fit: BoxFit.contain, errorBuilder: (_, _, _) => _Plain(food.name)),
        ),
      ),
    );
  }

  Widget _add(bool empty) => Semantics(
        button: true,
        label: addSaid,
        excludeSemantics: true,
        onTap: onAdd,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onAdd,
          child: empty
              ? Center(
                  child: FractionallySizedBox(
                    widthFactor: 84 / 220,
                    heightFactor: 84 / 220,
                    child: CustomPaint(
                      painter: const _DashPainter(Color(0xFF4A5870), 3, 1.5),
                      child: const Center(child: LookIcon(LookIcons.bowl, size: 34, color: kInk, accent: kBibDeep)),
                    ),
                  ),
                )
              : CustomPaint(
                  painter: const _DashPainter(Color(0xFF4A5870), 3, 1.5),
                  child: const Center(child: Icon(PhosphorIconsBold.plus, size: 24, color: kInk)),
                ),
        ),
      );
}

class _Plain extends StatelessWidget {
  const _Plain(this.name);

  final String name;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
        builder: (context, box) => DecoratedBox(
          decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFAEB9C8), width: 3)),
          child: Center(
              child: LookIcon(LookIcons.bowl, size: box.maxWidth * 0.5, color: kInk, accent: kBibDeep)),
        ),
      );
}

class _Plate extends StatelessWidget {
  const _Plate();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: Color(0xFFC3CDDA),
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: Color(0x47000000), blurRadius: 18, offset: Offset(0, 8))],
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFFE8EDF4),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFAEB9C8), width: 2),
          ),
        ),
      );
}

class _DashPainter extends CustomPainter {
  const _DashPainter(this.color, this.width, this.inset);

  final Color color;
  final double width;
  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide / 2 - inset;
    final n = (2 * math.pi * r / 10).round();
    final box = Rect.fromCircle(center: size.center(Offset.zero), radius: r);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width;
    for (var i = 0; i < n; i++) {
      canvas.drawArc(box, 2 * math.pi * i / n, 2 * math.pi / n * 0.6, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color || old.width != width || old.inset != inset;
}
