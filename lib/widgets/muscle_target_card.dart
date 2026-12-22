import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'ui_kit.dart';

String muscleGroupLabel(String muscle) => switch (muscleGroup(muscle)) {
      'Back' => t.muscle('back'),
      'Legs' => t.setLegs,
      'Arms' => t.setArms,
      'Core' => t.setCore,
      _ => t.muscle(muscle),
    };

class MuscleTargetCard extends StatelessWidget {
  const MuscleTargetCard({super.key, required this.primary, required this.secondary, this.onEdit});

  final String primary;
  final List<String> secondary;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final main = gc.ember;
    final idle = idleMuscle(gc);
    final helper = Theme.of(context).brightness == Brightness.dark ? gc.accent : Color.lerp(idle, main, 0.45)!;
    final helpers = [for (final m in secondary) if (m != primary) m];
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(14, 16, 8, 16),
      child: LayoutBuilder(
        builder: (context, box) {
          final width = (box.maxWidth * 0.44).clamp(110.0, 190.0);
          return Row(children: [
            ExcludeSemantics(
              child: RepaintBoundary(
                child: CustomPaint(
                  size: Size(width, width * kBodyAspect),
                  painter: BodyPainter(
                    gc: gc,
                    token: 'target $primary ${helpers.join(' ')}',
                    color: (id) => id == primary
                        ? main
                        : helpers.contains(id)
                            ? helper
                            : idle,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(t.targetGroup, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
                const SizedBox(height: 2),
                Text(muscleGroupLabel(primary), style: AppTheme.f(21, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 12),
                _row(gc, main, t.targetMain, muscleLabel(primary)),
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
                            child: _row(gc, helper, t.targetHelpers,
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
          ]);
        },
      ),
    );
  }

  Widget _row(GymColors gc, Color color, String label, String value) => Row(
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
}
