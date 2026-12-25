import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'look/look_kit.dart';

class FuelMark {
  const FuelMark({required this.art, required this.time, required this.word, required this.said, this.done = false, this.onTap});

  final Widget Function(double size) art;
  final String time;
  final String word;
  final String said;
  final bool done;
  final VoidCallback? onTap;
}

class FuelLine extends StatelessWidget {
  const FuelLine({super.key, required this.marks, required this.next, this.tone = GroundTone.leaf});

  final List<FuelMark> marks;
  final int next;
  final GroundTone tone;

  @override
  Widget build(BuildContext context) => lookBig(context) ? _tall(context) : _wide(context);

  Widget _dot(int i) {
    final mark = marks[i];
    final here = i == next;
    final size = here ? 30.0 : (mark.done ? 24.0 : 22.0);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: here ? kBib : (mark.done ? Colors.white : tone.color),
        shape: BoxShape.circle,
        border: here
            ? Border.all(color: Colors.white, width: 4)
            : mark.done
                ? null
                : Border.all(color: tone.soft, width: 4),
      ),
      child: mark.done ? Icon(PhosphorIconsBold.check, size: 13, color: tone.color) : null,
    );
  }

  Widget _tap(FuelMark mark, Widget child) => Semantics(
        button: mark.onTap != null,
        label: mark.said,
        excludeSemantics: true,
        onTap: mark.onTap,
        child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: mark.onTap, child: child),
      );

  Text _time(FuelMark m, {TextAlign? align}) =>
      Text(m.time, textAlign: align, style: AppTheme.f(15, weight: FontWeight.w700, color: tone.text));

  Text _word(FuelMark m, bool here, {TextAlign? align}) => Text(m.word,
      textAlign: align,
      style: AppTheme.f(13, weight: here ? FontWeight.w700 : FontWeight.w600, color: here ? tone.text : tone.soft, height: 1.2));

  Widget _wide(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final each = box.maxWidth / marks.length;
        final art = (each - 8).clamp(40.0, 60.0);
        final reach = next < 0 ? marks.length - 1 : next;
        return Stack(children: [
          Positioned(
            left: each / 2,
            right: each / 2,
            top: 66 + 10,
            height: 10,
            child: DecoratedBox(decoration: BoxDecoration(color: tone.deep, borderRadius: BorderRadius.circular(5))),
          ),
          PositionedDirectional(
            start: each / 2,
            top: 66 + 10,
            width: each * reach,
            height: 10,
            child: DecoratedBox(decoration: BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(5))),
          ),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (i, m) in marks.indexed)
              Expanded(
                child: _tap(
                  m,
                  Column(children: [
                    SizedBox(height: 62, child: Center(child: m.art(art))),
                    const SizedBox(height: 4),
                    SizedBox(height: 30, child: Center(child: _dot(i))),
                    const SizedBox(height: 6),
                    FittedBox(fit: BoxFit.scaleDown, child: _time(m, align: TextAlign.center)),
                    const SizedBox(height: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: _word(m, i == next, align: TextAlign.center),
                    ),
                  ]),
                ),
              ),
          ]),
        ]);
      });

  Widget _tall(BuildContext context) => Column(children: [
        for (final (i, m) in marks.indexed)
          _tap(
            m,
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(children: [
                SizedBox(width: 30, child: Center(child: _dot(i))),
                const SizedBox(width: 10),
                SizedBox(width: 40, child: Center(child: m.art(38))),
                const SizedBox(width: 10),
                Expanded(
                  child: Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                    _time(m),
                    _word(m, i == next),
                  ]),
                ),
              ]),
            ),
          ),
      ]);
}
