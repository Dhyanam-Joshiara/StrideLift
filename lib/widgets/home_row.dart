import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'look/look_icon.dart';
import 'ui_kit.dart' show Pressable;

class HomeRow extends StatelessWidget {
  const HomeRow({super.key, required this.look, required this.title, required this.onTap, this.detail, this.said, this.end});

  final LookIconData look;
  final String title;
  final String? detail;
  final String? said;
  final Widget? end;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: said,
      excludeSemantics: said != null,
      onTap: said == null ? null : onTap,
      child: Pressable(
        scale: 0.98,
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: math.max(58, MediaQuery.textScalerOf(context).scale(40) + 20)),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            LookIcon(look, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                  if (detail case final d? when d.isNotEmpty)
                    Text(d, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            end ?? Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
          ]),
        ),
      ),
    );
  }
}
