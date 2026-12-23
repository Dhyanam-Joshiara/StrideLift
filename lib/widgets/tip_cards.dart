import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/tips.dart';
import '../l10n/l10n.dart';
import '../services/guide.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

class TipRow extends StatelessWidget {
  const TipRow(this.tip, {super.key, this.onTap});

  final Tip tip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final row = SoftCard(
      radius: 14,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.all(14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(tip.icon, size: 20, color: gc.accent),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tip.title(), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 3),
            Text(tip.body(), style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          ]),
        ),
        if (onTap != null) ...[
          const SizedBox(width: 8),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ],
      ]),
    );
    if (onTap == null) return row;
    return Semantics(button: true, child: Pressable(scale: 0.98, onTap: onTap!, child: row));
  }
}

Future<void> showNewsSheet(BuildContext context, List<Tip> tips) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(t.tipsNewTitle, subtitle: t.tipsNewSub),
        const SizedBox(height: 16),
        for (final tip in tips) ...[
          TipRow(tip,
              onTap: tip.route == null
                  ? null
                  : () {
                      Navigator.of(sheet).pop();
                      openTip(tip);
                    }),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 8),
        PrimaryButton(label: t.tipsGotIt, onTap: () => Navigator.of(sheet).pop()),
      ]),
    );

class PageHint extends StatelessWidget {
  const PageHint({super.key, required this.route, required this.child});

  final String route;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final guide = Guide.instance;
    if (!guide.active || !kTips.any((x) => x.kind == TipKind.page && x.route == route)) return child;
    return ListenableBuilder(
      listenable: Listenable.merge([guide, RunTracker.instance]),
      child: child,
      builder: (context, child) {
        final busy = (fit.session != null && !fit.session!.complete) ||
            fit.recoveryLive != null ||
            RunTracker.instance.active ||
            guide.closeTour != null;
        final tip = busy ? null : guide.shownHint(route);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (tip == null)
            const SizedBox.shrink()
          else
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
                child: _Hint(tip),
              ),
            ),
          Expanded(
              child: Semantics(
                  container: true,
                  explicitChildNodes: true,
                  child: ClipRect(
                      clipBehavior: tip == null ? Clip.none : Clip.hardEdge,
                      child: MediaQuery.removePadding(context: context, removeTop: tip != null, child: child!)))),
        ]);
      },
    );
  }
}

class _Hint extends StatelessWidget {
  const _Hint(this.tip);

  final Tip tip;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: SoftCard(
        radius: 14,
        borderColor: gc.accent.withValues(alpha: 0.45),
        padding: const EdgeInsets.fromLTRB(2, 4, 2, 10),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 12, top: 8),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tip.title(), style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 2),
                Text(tip.body(),
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
          ),
          Semantics(
            container: true,
            button: true,
            label: t.tipsClose,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Guide.instance.closeHint(tip),
              child: SizedBox.square(
                dimension: 44,
                child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
