import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'look/look_icon.dart';
import 'ui_kit.dart';

class AutoPauseRow extends StatelessWidget {
  const AutoPauseRow({super.key, required this.activity, required this.title, this.detail, this.icon, this.look});

  final RunActivity activity;
  final String title;
  final String? detail;
  final IconData? icon;
  final LookIconData? look;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final on = fit.autoPauses(activity.name);
    return Semantics(
      toggled: on,
      label: detail == null ? title : '$title. $detail',
      excludeSemantics: true,
      onTap: () => fit.setAutoPause(activity.name, !on),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          fit.setAutoPause(activity.name, !on);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(children: [
              if (look != null) ...[LookIcon(look!, size: 28), const SizedBox(width: 12)],
              if (icon != null) ...[Icon(icon, size: 22, color: gc.accent), const SizedBox(width: 14)],
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: AppTheme.f(look == null ? 15 : 16, weight: FontWeight.w700, color: gc.text)),
                  if (detail != null) ...[
                    const SizedBox(height: 2),
                    Text(detail!, style: AppTheme.f(look == null ? 12.5 : 14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                  ],
                ]),
              ),
              const SizedBox(width: 12),
              TinySwitch(on: on),
            ]),
          ),
        ),
      ),
    );
  }
}

Future<void> showAutoPauseSheet(BuildContext context, String Function(RunActivity a) name) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) => AppSheet(children: [
          SheetTitle(t.apTitle),
          const SizedBox(height: 8),
          Text(t.apHint,
              textAlign: TextAlign.center,
              style: AppTheme.f(13.5, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.4)),
          const SizedBox(height: 12),
          for (final a in RunActivity.values) AutoPauseRow(activity: a, title: name(a)),
        ]),
      ),
    );
