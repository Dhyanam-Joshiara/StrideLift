import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/recap_screen.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'ui_kit.dart';

int? yearPillYear() {
  final season = festiveSeasonOf(seasonNow());
  if (season == null || !fit.festiveOn) return null;
  return fit.yearRecap(season).workouts > 0 ? season : null;
}

class YearPill extends StatelessWidget {
  const YearPill({super.key, required this.year, this.tone});

  final int year;
  final GroundTone? tone;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ink = tone?.text ?? gc.text;
    return Semantics(
      button: true,
      label: t.yearCardTitle('$year'),
      excludeSemantics: true,
      child: Pressable(
        onTap: () => openRecap(context, year: year),
        scale: 0.94,
        child: Stack(clipBehavior: Clip.none, children: [
          Container(
            constraints: BoxConstraints(minHeight: tone == null ? 0 : 44),
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            decoration: BoxDecoration(color: tone?.deep ?? gc.bgRaised, borderRadius: BorderRadius.circular(100)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(PhosphorIconsRegular.snowflake, size: 15, color: ink),
                const SizedBox(width: 6),
                Text('$year', style: AppTheme.f(14, weight: FontWeight.w800, color: ink)),
              ],
            ),
          ),
          PositionedDirectional(
            end: -7,
            top: -18,
            child: IgnorePointer(
              child: Transform.rotate(
                angle: 0.58,
                child: Image.asset('assets/seasonal/santa_hat.webp', width: 32, height: 32, filterQuality: FilterQuality.medium),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
