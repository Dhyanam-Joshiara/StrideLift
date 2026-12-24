import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../ui_kit.dart' show Pressable;

class SignCard extends StatelessWidget {
  const SignCard({super.key, required this.child, this.onTap, this.said, this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 12)});

  final Widget child;
  final VoidCallback? onTap;
  final String? said;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final sign = Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(10)),
      child: Container(
        padding: padding,
        constraints: const BoxConstraints(minHeight: 44),
        decoration: BoxDecoration(
          border: Border.all(color: kInk, width: 3),
          borderRadius: BorderRadius.circular(6),
        ),
        child: DefaultTextStyle.merge(style: const TextStyle(color: kInk), child: child),
      ),
    );
    final tap = onTap;
    if (tap == null) return Semantics(container: true, label: said, excludeSemantics: said != null, child: sign);
    return Semantics(
      container: true,
      button: true,
      label: said,
      excludeSemantics: said != null,
      onTap: tap,
      child: Pressable(onTap: tap, scale: 0.98, child: sign),
    );
  }
}
