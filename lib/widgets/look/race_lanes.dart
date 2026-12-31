import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../ui_kit.dart' show Pressable;
import 'look_kit.dart';

@immutable
class Racer {
  const Racer({
    required this.id,
    required this.name,
    required this.detail,
    required this.color,
    this.share = 0,
    this.me = false,
    this.open = false,
    this.said,
    this.mark,
  });

  final String id;
  final String name;
  final String detail;
  final Color color;
  final double share;
  final bool me;
  final bool open;
  final String? said;
  final String? mark;
}

class RaceLanes extends StatelessWidget {
  const RaceLanes({super.key, required this.racers, required this.tone, this.onTap});

  static const _runner = 36.0;

  final List<Racer> racers;
  final GroundTone tone;
  final ValueChanged<Racer>? onTap;

  @override
  Widget build(BuildContext context) {
    final line = BorderSide(color: tone.text.withValues(alpha: 0.28), width: 1.5);
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.45,
      child: DecoratedBox(
        decoration: BoxDecoration(border: BorderDirectional(top: line, start: BorderSide(color: tone.text, width: 3))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final r in racers)
            DecoratedBox(
              decoration: BoxDecoration(border: Border(bottom: line)),
              child: _lane(context, r),
            ),
        ]),
      ),
    );
  }

  Widget _lane(BuildContext context, Racer r) {
    final lane = _Lane(r, tone);
    final tap = onTap;
    return Semantics(
      container: true,
      button: tap != null,
      label: r.said ?? '${r.name}, ${r.detail}',
      excludeSemantics: true,
      onTap: tap == null ? null : () => tap(r),
      child: tap == null ? lane : Pressable(scale: 0.98, onTap: () => tap(r), child: lane),
    );
  }
}

class _Lane extends StatelessWidget {
  const _Lane(this.racer, this.tone);

  final Racer racer;
  final GroundTone tone;

  @override
  Widget build(BuildContext context) {
    final still = lookStill(context);
    final height = 40 + MediaQuery.textScalerOf(context).scale(12);
    return LayoutBuilder(
      builder: (context, box) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: racer.share.clamp(0.0, 1.0)),
        duration: Duration(milliseconds: still ? 0 : 900),
        curve: Curves.easeOutCubic,
        builder: (context, v, _) {
          const runner = RaceLanes._runner;
          final room = box.maxWidth - runner - 10;
          final x = 5 + room * v;
          final left = racer.share > 0.5;
          final onLane = left && racer.me;
          final wide = left ? x - 12 : box.maxWidth - x - runner - 12;
          return SizedBox(
            height: height,
            child: Stack(children: [
              PositionedDirectional(
                start: 0,
                top: (height - runner - 4) / 2,
                width: x + runner + 2,
                height: runner + 4,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: racer.open ? null : (racer.me ? kBib : tone.text.withValues(alpha: 0.15)),
                    borderRadius: const BorderRadiusDirectional.horizontal(end: Radius.circular(30)),
                  ),
                ),
              ),
              PositionedDirectional(start: x, top: (height - runner) / 2, child: _figure()),
              PositionedDirectional(
                start: left ? 8 : x + runner + 8,
                top: 0,
                bottom: 0,
                width: wide < 0 ? 0 : wide,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: left ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                  children: [
                    Text(racer.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(15, weight: racer.me ? FontWeight.w800 : FontWeight.w700, color: onLane ? kInk : tone.text, height: 1.15)),
                    if (racer.detail.isNotEmpty)
                      Text(racer.detail,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: onLane ? kInk : tone.soft, height: 1.2)),
                  ],
                ),
              ),
            ]),
          );
        },
      ),
    );
  }

  Widget _figure() => Container(
        width: RaceLanes._runner,
        height: RaceLanes._runner,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: racer.open ? Colors.transparent : racer.color,
          shape: BoxShape.circle,
          border: Border.all(
              color: tone.text.withValues(alpha: racer.open ? 0.6 : 1), width: racer.me ? 2.5 : 2),
        ),
        child: Text(racer.mark ?? (racer.open ? '+' : (racer.name.isEmpty ? '?' : racer.name.characters.first.toUpperCase())),
            textScaler: TextScaler.noScaling,
            style: AppTheme.f(16, weight: FontWeight.w800, color: Colors.white, height: 1.1)),
      );
}
