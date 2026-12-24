import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

class EveningRow extends StatelessWidget {
  const EveningRow({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 4, 4).resolve(Directionality.of(context)),
      child: Row(children: [
        Expanded(
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: fit.goEvening,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(children: [
                  Icon(PhosphorIconsRegular.moonStars, size: 20, color: gc.accent),
                  const SizedBox(width: 14),
                  Expanded(child: Text(t.evRow, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.3))),
                ]),
              ),
            ),
          ),
        ),
        Semantics(
          container: true,
          button: true,
          label: t.evNotToday,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: fit.closeEvening,
            child: SizedBox.square(dimension: 44, child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary)),
          ),
        ),
      ]),
    );
  }
}
