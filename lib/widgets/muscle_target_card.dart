import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/body_areas.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'muscle_explorer.dart';
import 'part_hints.dart' show joinParts;
import 'ui_kit.dart';
import 'zoom_view.dart';

String muscleGroupLabel(String muscle) => switch (muscleGroup(muscle)) {
      'Back' => t.muscle('back'),
      'Legs' => t.setLegs,
      'Arms' => t.setArms,
      'Core' => t.setCore,
      _ => t.muscle(muscle),
    };

String upperFirst(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

Color helperColor(BuildContext context) {
  final gc = context.gc;
  return Theme.of(context).brightness == Brightness.dark ? gc.accent : kTrack;
}

Color mainWorkColor(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? kBib : const Color(0xFFF2B400);

Color Function(String) targetColors(BuildContext context, String primary, List<String> helpers, [AreaWork work = const {}]) {
  final gc = context.gc;
  final idle = idleMuscle(gc);
  final helper = helperColor(context);
  final split = {for (final a in work.keys) a.muscle};
  return (id) {
    final color = id == primary
        ? mainWorkColor(context)
        : helpers.contains(id)
            ? helper
            : idle;
    return split.contains(id) ? Color.lerp(idle, color, 0.12)! : color;
  };
}

Map<BodyArea, Color> targetAreas(BuildContext context, AreaWork work) => {
      for (final e in work.entries) e.key: e.value >= kMainShare ? mainWorkColor(context) : helperColor(context),
    };

class TargetLegend extends StatelessWidget {
  const TargetLegend({super.key, required this.primary, required this.helpers, this.parts = const []});

  final String primary;
  final List<String> helpers;
  final List<String> parts;

  @override
  Widget build(BuildContext context) => Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: _targetRow(context.gc, mainWorkColor(context), t.targetMain, muscleLabel(primary))),
        const SizedBox(width: 14),
        Expanded(
            flex: 2,
            child: _targetRow(context.gc, helperColor(context), t.targetHelpers,
                parts.isEmpty && helpers.isEmpty ? t.none : [...parts, ...helpers.map(muscleLabel)].join(', '))),
      ]);
}

Widget _targetRow(GymColors gc, Color color, String label, String value) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(top: 4),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
            const SizedBox(height: 1),
            Text(value, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          ]),
        ),
      ],
    );

class MuscleTargetCard extends StatelessWidget {
  const MuscleTargetCard(
      {super.key, required this.primary, required this.secondary, this.shares = const {}, this.targets = const [], this.onEdit});

  final String primary;
  final List<String> secondary;
  final PartShares shares;
  final List<String> targets;
  final VoidCallback? onEdit;

  static Widget _grow(bool grow, Widget child) => grow ? Expanded(child: child) : child;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final main = mainWorkColor(context);
    final helper = helperColor(context);
    final helpers = [for (final m in secondary) if (m != primary) m];
    final work = areaWork(shares, targets);
    final best = [for (final e in shares.entries) if (e.value >= kMainShare) e.key];
    void open() => work.isEmpty
        ? openTargetBody(context, primary: primary, helpers: helpers)
        : openMuscleExplorer(context, primary: primary, helpers: helpers, shares: shares, targets: targets);
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(14, 16, 8, 16),
      child: LayoutBuilder(
        builder: (context, box) {
          final width = (box.maxWidth * 0.5).clamp(120.0, 220.0);
          final stacked = MediaQuery.textScalerOf(context).scale(10) > 13 && box.maxWidth < 420;
          final parts = [
            Semantics(
              button: true,
              label: t.zoomBody,
              excludeSemantics: true,
              child: Pressable(
                scale: 0.97,
                onTap: open,
                child: GestureDetector(
                  onLongPress: open,
                  child: Stack(children: [
                    RepaintBoundary(
                      child: CustomPaint(
                        size: Size(width, width * kBodyAspect),
                        painter: BodyPainter(
                          gc: gc,
                          token: 'target $primary ${helpers.join(' ')}',
                          color: targetColors(context, primary, helpers, work),
                          areas: targetAreas(context, work),
                        ),
                      ),
                    ),
                    PositionedDirectional(
                      end: 0,
                      bottom: 0,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(8)),
                        child: Icon(PhosphorIconsBold.arrowsOutSimple, size: 14, color: gc.text),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
            const SizedBox(width: 14, height: 14),
            _grow(!stacked,
              Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(t.targetGroup, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
                const SizedBox(height: 2),
                Text(muscleGroupLabel(primary), style: AppTheme.f(21, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 12),
                _targetRow(gc, main, t.targetMain, best.isEmpty ? muscleLabel(primary) : upperFirst(joinParts(best))),
                const SizedBox(height: 2),
                Semantics(
                  button: onEdit != null,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onEdit,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 44),
                      child: Row(children: [
                        Expanded(
                            child: _targetRow(gc, helper, t.targetHelpers,
                                helpers.isEmpty ? t.none : helpers.map(muscleLabel).join(', '))),
                        if (onEdit != null)
                          SizedBox(
                              width: 32,
                              child: Icon(PhosphorIconsRegular.pencilSimple, size: 16, color: gc.textSecondary)),
                      ]),
                    ),
                  ),
                ),
              ]),
            ),
          ];
          return stacked
              ? Column(mainAxisSize: MainAxisSize.min, children: parts)
              : Row(children: parts);
        },
      ),
    );
  }
}
