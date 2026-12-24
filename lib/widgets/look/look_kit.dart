import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../ui_kit.dart' show Pressable;

const kTabular = [FontFeature.tabularFigures()];

bool lookNarrow(BuildContext context) => MediaQuery.sizeOf(context).width < 360;

bool lookBig(BuildContext context) => MediaQuery.textScalerOf(context).scale(10) >= 13;

double lookSide(BuildContext context) => lookNarrow(context) ? 16 : 20;

bool lookStill(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

class DisplayScale extends StatelessWidget {
  const DisplayScale({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.withClampedTextScaling(maxScaleFactor: lookNarrow(context) ? 1.1 : 1.25, child: child);
}

class FitTitle extends StatelessWidget {
  const FitTitle(this.text, {super.key, required this.style, this.lines = 2, this.least = 0.7, this.align = TextAlign.start});

  final String text;
  final TextStyle style;
  final int lines;
  final double least;
  final TextAlign align;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style.merge(style);
    final scaler = MediaQuery.textScalerOf(context);
    final side = Directionality.of(context);
    return LayoutBuilder(builder: (context, box) {
      var share = 1.0;
      final words = text.split(RegExp(r'\s+'));
      bool fits(double k) {
        final p = TextPainter(
            text: TextSpan(text: text, style: base.copyWith(fontSize: style.fontSize! * k)),
            textDirection: side,
            textScaler: scaler,
            maxLines: lines)
          ..layout(maxWidth: box.maxWidth);
        final tall = p.didExceedMaxLines;
        p.dispose();
        if (tall) return false;
        final one = TextPainter(textDirection: side, textScaler: scaler);
        final wide = words.any((w) {
          one.text = TextSpan(text: w, style: base.copyWith(fontSize: style.fontSize! * k));
          one.layout();
          return one.width > box.maxWidth;
        });
        one.dispose();
        return !wide;
      }

      if (box.maxWidth.isFinite) {
        while (share > least && !fits(share)) {
          share = math.max(least, share - 0.05);
        }
      }
      return Text(text, textAlign: align, style: style.copyWith(fontSize: style.fontSize! * share));
    });
  }
}

class GoButton extends StatelessWidget {
  const GoButton({super.key, required this.label, required this.onTap, this.icon, this.height = 56, this.color, this.onColor, this.said});

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final double height;
  final Color? color;
  final Color? onColor;
  final String? said;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final off = onTap == null;
    final fg = onColor ?? gc.onGo;
    return Semantics(
      button: true,
      enabled: !off,
      label: said ?? label,
      excludeSemantics: true,
      onTap: onTap,
      child: Opacity(
        opacity: off ? 0.45 : 1,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: Container(
            constraints: BoxConstraints(minHeight: height),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(color: color ?? gc.go, borderRadius: BorderRadius.circular(height / 2)),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              if (icon != null) ...[Icon(icon, size: 18, color: fg), const SizedBox(width: 9)],
              Flexible(
                child: Text(label,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(18, weight: FontWeight.w700, color: fg, height: 1.15)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
