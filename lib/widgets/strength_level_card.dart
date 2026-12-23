import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

String strengthLevelName(int level) => switch (level) {
      0 => t.dotsLevel0,
      1 => t.strengthNovice,
      2 => t.dotsLevel1,
      _ => t.dotsLevel2,
    };

class StrengthLevelCard extends StatelessWidget {
  const StrengthLevelCard(this.exerciseId, {super.key});

  final String exerciseId;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final s = fit.strengthLevelOf(exerciseId);
    if (s == null) return const SizedBox.shrink();
    final next = s.nextKg;
    return Semantics(
      container: true,
      child: SoftCard(
        radius: 14,
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(t.strengthTitle.toUpperCase(),
              style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
          const SizedBox(height: 6),
          Text(strengthLevelName(s.level), style: AppTheme.f(20, weight: FontWeight.w800, color: gc.text)),
          const SizedBox(height: 12),
          ExcludeSemantics(
            child: Row(children: [
              for (var i = 0; i < 4; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: LinearProgressIndicator(
                      minHeight: 6,
                      value: i < s.level ? 1 : (i == s.level ? s.toNext : 0),
                      color: gc.accent,
                      backgroundColor: gc.bgRaised2,
                    ),
                  ),
                ),
              ],
            ]),
          ),
          const SizedBox(height: 12),
          Text(
              next == null
                  ? t.strengthTop
                  : t.strengthNext(strengthLevelName(s.level + 1), fit.weightLabel(next)),
              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text, height: 1.35)),
          const SizedBox(height: 4),
          Text(t.strengthRough, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
        ]),
      ),
    );
  }
}
