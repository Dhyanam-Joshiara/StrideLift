import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../ui_kit.dart' show Pressable;
import 'look_icon.dart';
import 'look_kit.dart';

class BibLink {
  const BibLink(this.label, this.onTap, {this.look, this.said});

  final String label;
  final VoidCallback onTap;
  final LookIconData? look;
  final String? said;
}

class BibCard extends StatelessWidget {
  const BibCard({
    super.key,
    this.number,
    this.kicker = '',
    required this.title,
    this.detail = '',
    required this.action,
    required this.onAction,
    this.actionIcon = PhosphorIconsFill.play,
    this.links = const [],
    this.done = false,
    this.quiet = false,
    this.onTap,
  });

  final int? number;
  final String kicker;
  final String title;
  final String detail;
  final String action;
  final VoidCallback? onAction;
  final IconData? actionIcon;
  final List<BibLink> links;
  final bool done;
  final bool quiet;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final narrow = lookNarrow(context);
    final short = narrow && lookBig(context);
    final digits = number?.toString();
    final size = switch (digits?.length ?? 0) {
      <= 2 => narrow ? 62.0 : 84.0,
      3 => narrow ? 46.0 : 62.0,
      _ => narrow ? 34.0 : 46.0,
    };
    Widget hole(AlignmentGeometry at) => Positioned.fill(
          child: IgnorePointer(
            child: Align(
              alignment: at,
              child: Padding(
                padding: const EdgeInsets.all(9),
                child: Container(width: 11, height: 11, decoration: const BoxDecoration(color: kInk, shape: BoxShape.circle)),
              ),
            ),
          ),
        );
    final words = Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (kicker.isNotEmpty && !short)
        Row(children: [
          if (done) ...[const Icon(PhosphorIconsBold.checkCircle, size: 17, color: kInk), const SizedBox(width: 5)],
          Expanded(child: Text(kicker, style: AppTheme.f(14, weight: FontWeight.w700, color: kBibSoft, height: 1.2))),
        ]),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Semantics(
          header: true,
          child: FitTitle(title,
              style: AppTheme.f(narrow ? 18 : 21, weight: FontWeight.w700, color: kInk, height: 1.15)),
        ),
      ),
      if (detail.isNotEmpty && !short)
        Text(detail, style: AppTheme.f(14, weight: FontWeight.w600, color: kBibSoft, height: 1.25)),
    ]);
    final stacked = (digits?.length ?? 0) > 3 && (narrow || lookBig(context));
    final figure = digits == null
        ? null
        : ExcludeSemantics(
          excluding: kicker.isNotEmpty,
          child: DisplayScale(
            child: Text(digits,
                maxLines: 1,
                style: AppTheme.d(size, weight: FontWeight.w800, color: kInk, letterSpacing: -0.04 * size, height: 0.92)
                    .copyWith(fontFeatures: kTabular)),
          ),
        );
    final head = stacked
        ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [figure!, const SizedBox(height: 6), words])
        : Row(children: [
            if (figure != null) ...[figure, SizedBox(width: narrow ? 12 : 14)],
            Expanded(child: words),
          ]);
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Container(
        decoration: BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(12)),
        child: Stack(children: [
          for (final at in const [
            AlignmentDirectional.topStart,
            AlignmentDirectional.topEnd,
            AlignmentDirectional.bottomStart,
            AlignmentDirectional.bottomEnd,
          ])
            hole(at),
          Padding(
            padding: EdgeInsets.fromLTRB(24, 14, 24, links.isEmpty ? 18 : 3),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              onTap == null ? head : GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: head),
              const SizedBox(height: 9),
              GoButton(
                label: action,
                onTap: onAction,
                icon: quiet || done ? null : actionIcon,
                height: 52,
                color: quiet ? kBibDeep : kInk,
                onColor: quiet ? kInk : Colors.white,
              ),
              if (links.isNotEmpty) ...[
                const SizedBox(height: 5),
                Wrap(
                  alignment: links.length == 1 ? WrapAlignment.center : WrapAlignment.spaceBetween,
                  spacing: 6,
                  children: [for (final link in links) _link(link)],
                ),
              ],
            ]),
          ),
        ]),
      ),
    );
  }

  Widget _link(BibLink link) => Semantics(
        button: true,
        label: link.said ?? link.label,
        excludeSemantics: true,
        onTap: link.onTap,
        child: Pressable(
          onTap: link.onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              if (link.look case final look?) ...[
                LookIcon(look, size: 20, color: kInk, accent: kInk),
                const SizedBox(width: 6),
              ],
              Flexible(child: Text(link.label, style: AppTheme.f(15, weight: FontWeight.w700, color: kInk))),
            ]),
          ),
        ),
      );
}
