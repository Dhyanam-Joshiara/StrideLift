import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../theme/app_colors.dart';

class MoreBelow extends StatefulWidget {
  const MoreBelow({super.key, required this.child});

  final Widget child;

  @override
  State<MoreBelow> createState() => _MoreBelowState();
}

class _MoreBelowState extends State<MoreBelow> {
  bool _more = false;

  bool _read(ScrollMetrics m, int depth) {
    if (depth != 0 || m.axis != Axis.vertical) return false;
    final more = m.extentAfter > 12;
    if (more != _more && mounted) setState(() => _more = more);
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (n) => _read(n.metrics, n.depth),
      child: NotificationListener<ScrollUpdateNotification>(
        onNotification: (n) => _read(n.metrics, n.depth),
        child: Stack(children: [
          Positioned.fill(child: widget.child),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: AnimatedOpacity(
                duration: MediaQuery.disableAnimationsOf(context) ? Duration.zero : const Duration(milliseconds: 200),
                opacity: _more ? 1 : 0,
                child: ExcludeSemantics(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [gc.bg.withValues(alpha: 0), gc.bg.withValues(alpha: 0.94)],
                      ),
                    ),
                    child: SizedBox(
                      height: 36,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Icon(PhosphorIconsBold.caretDown, size: 16, color: gc.textSecondary),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
