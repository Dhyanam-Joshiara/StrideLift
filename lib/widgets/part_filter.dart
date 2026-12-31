import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import 'part_hints.dart' show partName;
import 'ui_kit.dart';

String partTitle(MusclePart part) {
  final name = partName(part);
  return name.isEmpty ? name : name[0].toUpperCase() + name.substring(1);
}

class PartFilter extends StatelessWidget {
  const PartFilter({super.key, required this.parts, required this.picked, required this.onPick, this.lead = const []});

  final List<MusclePart> parts;
  final MusclePart? picked;
  final ValueChanged<MusclePart> onPick;
  final List<Widget> lead;

  static Widget chip(BuildContext context, String label, bool on, VoidCallback onTap, {IconData? icon}) {
    final gc = context.gc;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Semantics(
        selected: on,
        child: Pill(
          label: label,
          icon: icon,
          bg: on ? gc.ember : gc.bgRaised2,
          fg: on ? gc.onEmber : gc.textSecondary,
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          hPad: 14,
          vPad: 7,
          fontSize: 12.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(children: [
          ...lead,
          for (final p in parts) chip(context, partTitle(p), picked == p, () => onPick(p)),
        ]),
      );
}

class AreaFilter extends StatelessWidget {
  const AreaFilter({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _chips(context));

  Widget _chips(BuildContext context) {
    final zone = fit.exZoneFilter, muscle = fit.exMuscleFilter;
    final open = zone != null || muscle != null;
    return PartFilter(
      key: ValueKey('area-$zone-$muscle'),
      lead: [
        if (open)
          PartFilter.chip(context, zone != null ? t.muscleGroupName(zone) : muscleLabel(muscle!), fit.exPartFilter == null,
              () => fit.exPartFilter == null ? fit.setZoneFilter(null) : fit.setPartFilter(null),
              icon: fit.exPartFilter == null ? PhosphorIconsBold.x : null)
        else
          for (final z in kBodyZones.keys)
            PartFilter.chip(context, t.muscleGroupName(z), false, () => fit.setZoneFilter(z)),
      ],
      parts: fit.partsToFilter,
      picked: fit.exPartFilter,
      onPick: (p) => fit.setPartFilter(fit.exPartFilter == p ? null : p),
    );
  }
}
