import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../ui_kit.dart' show Pressable;
import 'look_icon.dart';
import 'look_kit.dart';

class ClockButton {
  const ClockButton(this.text, this.said, this.onTap);

  final String text;
  final String said;
  final VoidCallback? onTap;
}

class BigClock extends StatelessWidget {
  const BigClock({
    super.key,
    required this.label,
    required this.time,
    this.share,
    this.said,
    this.buttons = const [],
    this.aside,
    this.onTap,
    this.tone = GroundTone.tartan,
    this.running = true,
  });

  final String label;
  final String time;
  final double? share;
  final String? said;
  final List<ClockButton> buttons;
  final Widget? aside;
  final VoidCallback? onTap;
  final GroundTone tone;
  final bool running;

  @override
  Widget build(BuildContext context) {
    final at = share;
    final still = lookStill(context);
    final clock = Semantics(
      button: onTap != null,
      label: said ?? '$label, $time',
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: AppTheme.f(15, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: DisplayScale(
              child: Text(time,
                  maxLines: 1,
                  style: AppTheme.d(at == null ? 62 : 78,
                          weight: FontWeight.w800, color: tone.text, letterSpacing: -2.2, height: 0.95)
                      .copyWith(fontFeatures: kTabular)),
            ),
          ),
        ]),
      ),
    );
    return RepaintBoundary(
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.end, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          if (aside == null || buttons.isNotEmpty) Expanded(child: clock) else Flexible(child: clock),
          if (buttons.isNotEmpty) ...[
            const SizedBox(width: 8),
            SizedBox(
              width: 110,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                if (buttons.length > 1) ...[
                  Row(children: [
                    Expanded(child: _button(buttons[0])),
                    const SizedBox(width: 6),
                    Expanded(child: _button(buttons[1])),
                  ]),
                  if (buttons.length > 2) const SizedBox(height: 6),
                ],
                for (final b in buttons.skip(buttons.length > 1 ? 2 : 0)) _button(b),
              ]),
            ),
          ] else if (aside case final side?) ...[
            const SizedBox(width: 8),
            Flexible(child: side),
          ],
        ]),
        if (at != null)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: ExcludeSemantics(
              child: SizedBox(
                height: 28,
                child: LayoutBuilder(
                  builder: (context, box) => TweenAnimationBuilder<double>(
                    tween: Tween(end: at.clamp(0.0, 1.0)),
                    duration: Duration(milliseconds: still || !running ? 0 : 1000),
                    builder: (context, v, _) {
                      final x = (box.maxWidth - 28) * v;
                      return Stack(alignment: AlignmentDirectional.centerStart, children: [
                        Container(
                            height: 10,
                            decoration: BoxDecoration(color: tone.deep, borderRadius: BorderRadius.circular(5))),
                        Container(
                          width: x + 14,
                          height: 10,
                          decoration: BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(5)),
                        ),
                        PositionedDirectional(
                          start: x,
                          child: Container(
                            width: 28,
                            height: 28,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: const LookIcon(LookIcons.run, size: 20, color: kInk, accent: kInk),
                          ),
                        ),
                      ]);
                    },
                  ),
                ),
              ),
            ),
          ),
      ]),
    );
  }

  Widget _button(ClockButton b) => Semantics(
        button: true,
        label: b.said,
        excludeSemantics: true,
        onTap: b.onTap,
        child: Pressable(
          onTap: b.onTap,
          child: Container(
            height: 44,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(color: tone.deep, borderRadius: BorderRadius.circular(12)),
            child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(b.text, maxLines: 1, style: AppTheme.f(15, weight: FontWeight.w700, color: tone.text))),
          ),
        ),
      );
}
