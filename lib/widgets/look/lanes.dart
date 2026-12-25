import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_kit.dart';

enum LaneState { done, now, open }

@immutable
class Lane {
  const Lane({
    required this.id,
    required this.number,
    this.text = '',
    this.detail = '',
    this.state = LaneState.open,
    this.body,
    this.said,
    this.onTap,
    this.onNumber,
    this.tail,
    this.color,
    this.numberSaid,
  });

  final Object id;
  final String number;
  final String text;
  final String detail;
  final LaneState state;
  final Widget? body;
  final String? said;
  final VoidCallback? onTap;
  final VoidCallback? onNumber;
  final Widget? tail;
  final Color? color;
  final String? numberSaid;
}

class Lanes extends StatefulWidget {
  const Lanes({super.key, required this.lanes, this.folded, this.wrap, this.side});

  final List<Lane> lanes;
  final String Function(int done)? folded;
  final Widget Function(Lane lane, Widget row)? wrap;
  final double? side;

  @override
  State<Lanes> createState() => _LanesState();
}

class _LanesState extends State<Lanes> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final fold = widget.folded;
    final first = widget.lanes.takeWhile((l) => l.state == LaneState.done).length;
    final folds = fold != null && !_open && first > 1 && lookNarrow(context) && lookBig(context);
    final shown = [
      if (folds) Lane(id: 'folded', number: '$first', text: fold(first), state: LaneState.done, onTap: () => setState(() => _open = true)),
      ...widget.lanes.skip(folds ? first : 0),
    ];
    final wrap = widget.wrap;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final lane in shown)
          KeyedSubtree(key: ValueKey(lane.id), child: wrap == null || lane.id == 'folded' ? _row(lane) : wrap(lane, _row(lane))),
        if (shown.isNotEmpty) ColoredBox(color: context.gc.textSecondary, child: const SizedBox(height: 2)),
      ],
    );
  }

  Widget _row(Lane lane) => LaneRow(lane, side: widget.side, tight: widget.lanes.length > 5);
}

class LaneRow extends StatelessWidget {
  const LaneRow(this.lane, {super.key, this.side, this.tight = false});

  final Lane lane;
  final double? side;
  final bool tight;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final done = lane.state == LaneState.done;
    final now = lane.state == LaneState.now;
    final still = lookStill(context);
    final edge = side ?? lookSide(context);
    final color = done ? Colors.white : (now ? gc.text : gc.textSecondary);
    final numbers = SizedBox(
      width: lookNarrow(context) ? 40 : 48,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        heightFactor: 1,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: DisplayScale(
            child: Text(
              lane.number,
              maxLines: 1,
              style: AppTheme.d(34, weight: FontWeight.w800, color: lane.color ?? color).copyWith(fontFeatures: kTabular),
            ),
          ),
        ),
      ),
    );
    final row = Container(
      constraints: BoxConstraints(minHeight: done ? (tight ? 44 : 54) : (now ? 54 : 50)),
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: now ? 0 : 4),
      child: Row(
        children: [
          if (lane.onNumber case final act?)
            Semantics(
              button: true,
              label: lane.numberSaid ?? lane.number,
              excludeSemantics: true,
              onTap: act,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: act,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 60),
                  child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    numbers,
                    Icon(PhosphorIconsBold.dotsThree, size: 22, color: gc.textSecondary),
                  ]),
                ),
              ),
            )
          else
            ExcludeSemantics(child: numbers),
          Expanded(
            child:
                lane.body ??
                ExcludeSemantics(
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      lane.text,
                      style: AppTheme.f(17, weight: done || now ? FontWeight.w700 : FontWeight.w600, color: color, height: 1.25),
                    ),
                    if (lane.detail.isNotEmpty)
                      Text(
                        lane.detail,
                        style: AppTheme.f(14, weight: FontWeight.w600, color: done ? kTartanSoft : gc.textSecondary, height: 1.25),
                      ),
                  ],
                ),
                ),
          ),
          if (lane.tail case final tail?)
            tail
          else if (done) ...[const SizedBox(width: 8), const Icon(PhosphorIconsBold.check, size: 22, color: kBib)],
        ],
      ),
    );
    final said =
        lane.said ??
        [
          lane.number,
          lane.text,
          lane.detail,
          done
              ? t.lookDone
              : now
              ? t.lookNow
              : t.lookOpen,
        ].where((w) => w.isNotEmpty).join(', ');
    return Semantics(
      container: true,
      explicitChildNodes: lane.body != null || lane.tail != null,
      label: said,
      button: lane.onTap == null ? null : true,
      onTap: lane.onTap,
      excludeSemantics: lane.body == null && lane.tail == null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: lane.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: now ? gc.bgRaised : gc.bg,
            border: Border(top: BorderSide(color: gc.textSecondary, width: 2)),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(end: done ? 1 : 0),
                  duration: Duration(milliseconds: still ? 0 : 220),
                  curve: Curves.easeOut,
                  builder: (context, v, _) => FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: v,
                    child: const ColoredBox(color: kTartanDeep),
                  ),
                ),
              ),
              row,
            ],
          ),
        ),
      ),
    );
  }
}

class LaneStepper extends StatelessWidget {
  const LaneStepper({
    super.key,
    required this.value,
    required this.unit,
    required this.less,
    required this.more,
    required this.onLess,
    required this.onMore,
    this.onType,
  });

  final String value;
  final String unit;
  final String less;
  final String more;
  final VoidCallback? onLess;
  final VoidCallback? onMore;
  final VoidCallback? onType;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget press(IconData icon, String label, VoidCallback? act) => Semantics(
      button: true,
      enabled: act != null,
      label: label,
      excludeSemantics: true,
      onTap: act,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: act,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
          child: Icon(icon, size: 20, color: act == null ? gc.textTertiary : gc.text),
        ),
      ),
    );
    final number = Text(
      value,
      maxLines: 1,
      style: AppTheme.d(26, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: kTabular),
    );
    final word = Text(
      unit,
      maxLines: 1,
      style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary),
    );
    return LayoutBuilder(
      builder: (context, box) {
        final flat = box.maxWidth > 190;
        return Row(
          children: [
            press(PhosphorIconsBold.minus, less, onLess),
            const SizedBox(width: 2),
            Expanded(
              child: Semantics(
                button: onType != null,
                label: '$value $unit',
                excludeSemantics: true,
                onTap: onType,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onType,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 48),
                    child: Center(
                      child: flat
                            ? FittedBox(fit: BoxFit.scaleDown, child: Row(
                                children: [
                                  DisplayScale(child: number),
                                  const SizedBox(width: 6),
                                  word,
                                ],
                              ))
                            : Column(mainAxisSize: MainAxisSize.min, children: [
                                FittedBox(fit: BoxFit.scaleDown, child: number),
                                FittedBox(fit: BoxFit.scaleDown, child: word),
                              ]),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 2),
            press(PhosphorIconsBold.plus, more, onMore),
          ],
        );
      },
    );
  }
}

class LaneSteppers extends StatelessWidget {
  const LaneSteppers(this.first, this.second, {super.key});

  final LaneStepper first;
  final LaneStepper second;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final room = (box.maxWidth - 12) / 2 - 100;
      final base = DefaultTextStyle.of(context).style.merge(AppTheme.d(26, weight: FontWeight.w800));
      final widest = [first.value, second.value].fold(0.0, (most, value) {
        final p = TextPainter(
          text: TextSpan(text: value, style: base),
          textDirection: TextDirection.ltr,
        )..layout();
        final wide = p.width;
        p.dispose();
        return wide > most ? wide : most;
      });
      final beside = !lookBig(context) && widest * 0.7 <= room;
      return beside
          ? Row(
              children: [
                Expanded(child: first),
                const SizedBox(width: 12),
                Expanded(child: second),
              ],
            )
          : Column(mainAxisSize: MainAxisSize.min, children: [first, const SizedBox(height: 6), second]);
    },
  );
}
