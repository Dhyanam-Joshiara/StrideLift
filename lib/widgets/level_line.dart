import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/levels.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart' show showAppSheet;
import 'ui_kit.dart';

String levelName(int level) => t.lvName('l$level');

class LevelRing extends StatelessWidget {
  const LevelRing({super.key, required this.view, this.size = 44});

  final LevelView view;
  final double size;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _RingPainter(view.share, gc.text.withValues(alpha: 0.09), gc.accent, size * 0.085),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(size * 0.2),
            child: FittedBox(
              child: Text('${view.level}',
                  textScaler: TextScaler.noScaling,
                  style: AppTheme.f(size * 0.38, weight: FontWeight.w800, color: gc.text, height: 1)),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter(this.share, this.back, this.front, this.width);

  final double share;
  final Color back;
  final Color front;
  final double width;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(width / 2);
    final pen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, pen..color = back);
    if (share > 0) canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * share, false, pen..color = front);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.share != share || old.back != back || old.front != front || old.width != width;
}

String _left(LevelView v) => v.top ? t.lvTop : t.lvLeft(v.left, v.level + 1);

class LevelBar extends StatelessWidget {
  const LevelBar({super.key, required this.share, this.height = 10, this.track = const Color(0x40FFFFFF)});

  final double share;
  final double height;
  final Color track;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(height),
          child: LinearProgressIndicator(
              value: share.clamp(0.0, 1.0), minHeight: height, backgroundColor: track, color: kBib, borderRadius: BorderRadius.circular(height)),
        ),
      );
}

String levelLeft(LevelView v) => _left(v);

class LevelLine extends StatelessWidget {
  const LevelLine({super.key});

  @override
  Widget build(BuildContext context) {
    final v = fit.level;
    return MergeSemantics(
      child: Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () => showLevelSheet(context),
          child: Container(
            padding: const EdgeInsets.fromLTRB(14, 11, 14, 12),
            decoration: BoxDecoration(color: kTrackDeep, borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(
                  child: Text(t.lvUp(v.level, levelName(v.level)),
                      style: AppTheme.f(17, weight: FontWeight.w700, color: Colors.white, height: 1.25)),
                ),
                const SizedBox(width: 8),
                const Icon(PhosphorIconsBold.caretRight, size: 14, color: Colors.white),
              ]),
              const SizedBox(height: 9),
              LevelBar(share: v.share),
              const SizedBox(height: 9),
              Text(fit.oldLevel != null ? t.lvNew(v.level) : v.top ? _left(v) : '${_left(v)}. ${t.hmLevelWhy}',
                  style: AppTheme.f(14, weight: FontWeight.w500, color: kTrackSoft, height: 1.35)),
            ]),
          ),
        ),
      ),
    );
  }
}

Future<void> showLevelSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const LevelSheet(),
    ).then((_) => fit.oldLevelSeen());

class LevelSheet extends StatelessWidget {
  const LevelSheet({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final v = fit.level;
          return AppSheet(children: [
            Center(child: LevelRing(view: v, size: 92)),
            const SizedBox(height: 14),
            SheetTitle(levelName(v.level),
                subtitle: [_left(v), if (!v.top) t.lvNext(levelName(v.level + 1))].join('\n')),
            if (fit.oldLevel != null) ...[
              const SizedBox(height: 12),
              Text(t.lvNew(v.level),
                  textAlign: TextAlign.center,
                  style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.4)),
            ],
            const SizedBox(height: 20),
            Text(t.lvHow, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)),
            const SizedBox(height: 4),
            _row(gc, PhosphorIconsRegular.barbell, t.lvActive, t.lvActiveHint, kPointsActiveDay),
            _row(gc, PhosphorIconsRegular.couch, t.lvRest, t.lvRestHint, kPointsRestDay),
            _row(gc, PhosphorIconsRegular.flagBanner, t.lvMission, t.lvMissionHint, kPointsMission),
            _row(gc, PhosphorIconsRegular.calendarCheck, t.lvGoal, t.lvGoalHint, kPointsWeekGoal),
            const SizedBox(height: 12),
            Text(t.lvNever, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
            const SizedBox(height: 10),
            Text(t.lvDiff, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
          ]);
        },
      );

  Widget _row(GymColors gc, IconData icon, String title, String hint, int points) => MergeSemantics(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(children: [
            Icon(icon, size: 20, color: gc.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                Text(hint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ]),
            ),
            const SizedBox(width: 12),
            Text('+$points',
                style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)
                    .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
          ]),
        ),
      );
}
