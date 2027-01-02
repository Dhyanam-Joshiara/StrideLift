import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/muscle_colors.dart';
import '../widgets/run_plan_parts.dart' show ChoicePill;
import '../widgets/share_cards.dart';
import '../widgets/ui_kit.dart';

import '../services/file_share.dart';
import '../services/share_apps.dart';
import '../services/social/post_photo.dart';
import 'social/social_feed.dart' show showPostSheet;
import '../catalog/awards.dart';
import '../widgets/medal.dart';
import '../widgets/share_app_row.dart';

Future<void> showShareSheet(BuildContext context, {ShareKind initial = ShareKind.streak, AwardId? medal}) =>
    showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ShareSheet(initial: initial, medal: medal),
    );

class _ShareSheet extends StatefulWidget {
  const _ShareSheet({required this.initial, this.medal});

  final ShareKind initial;
  final AwardId? medal;

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  final _cards = {for (final k in ShareKind.values) k: GlobalKey()};
  late ShareKind _kind = widget.initial;
  bool _busy = false;

  List<ShareKind> get _available => [
        ShareKind.streak,
        ShareKind.body,
        if (fit.comparePair != null) ShareKind.compare,
      ];

  String _label(ShareKind k) => switch (k) {
        ShareKind.streak => t.shareStreak,
        ShareKind.body => t.shareBody,
        ShareKind.compare => t.shareCompare,
      };

  Future<void> _toFeed() => _share(null, true);

  Future<void> _share([ShareApp? app, bool feed = false]) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final boundary = _cards[_kind]!.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null) return;

      if (!mounted) return;
      final name = 'stridelift-${widget.medal == null ? _kind.name : 'medal'}.png';
      if (feed) {
        final photo = await shrinkPhoto(data.buffer.asUint8List());
        if (photo == null) throw StateError('shrink');
        if (mounted) await showPostSheet(context, photo: photo);
      } else if (app == null) {
        await shareFile(name, data.buffer.asUint8List(), mime: 'image/png', subject: 'StrideLift');
      } else {
        final flat = await onShareBackdrop(data.buffer.asUint8List());
        await shareToApp(app, await shareTempFile(name, flat));
      }
    } catch (_) {
      if (mounted) {
        showNotchToast(context, t.shareFailed, icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final kinds = _available;
    final kind = kinds.contains(_kind) ? _kind : kinds.first;

    return Container(
      constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.9),
      decoration: sheetDecoration(gc),
      clipBehavior: Clip.antiAlias,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SheetHandle(margin: EdgeInsets.symmetric(vertical: 14)),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(t.sharePick,
                        style: AppTheme.f(20, weight: FontWeight.w800, color: gc.text)),
                  ),
                ],
              ),
            ),
            if (widget.medal == null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: MediaQuery.sizeOf(context).width < 360 || MediaQuery.textScalerOf(context).scale(10) >= 13 || kinds.length > 2
                    ? Wrap(spacing: 8, runSpacing: 8, children: [
                        for (final k in kinds) ChoicePill(_label(k), on: k == kind, onTap: () => setState(() => _kind = k)),
                      ])
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: SegToggle(
                          [for (final k in kinds) SegOption(_label(k), k == kind, () => setState(() => _kind = k))],
                          fontSize: 12.5,
                        ),
                      ),
              ),
            ),
            if (widget.medal == null && kind == ShareKind.body)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
                child: Semantics(
                  button: true,
                  toggled: fit.shareByMuscle,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() => fit.setShareByMuscle(!fit.shareByMuscle)),
                    child: SizedBox(
                      height: 44,
                      child: Row(children: [
                        SizedBox(width: 18, height: 18, child: MuscleSwatch(dark: gc.bg.computeLuminance() < 0.5)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(t.stickerByMuscleHint,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text, height: 1.2)),
                        ),
                        const SizedBox(width: 10),
                        TinySwitch(on: fit.shareByMuscle),
                      ]),
                    ),
                  ),
                ),
              ),
            Flexible(
              child: SheetScroll(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: Center(
                  child: FittedBox(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 340),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(a), child: child),
                      ),
                      child: RepaintBoundary(
                        key: _cards[kind],
                        child: widget.medal == null
                            ? MediaQuery.withNoTextScaling(child: ShareCard(kind: kind, gc: gc))
                            : MedalShareCard(id: widget.medal!, gc: gc),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 6),
              child: Text(t.shareHint,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary, height: 1.4)),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              child: ShareAppRow(
                onFeed: _toFeed,
                onSend: _share,
                onMore: _share,
                alone: PrimaryButton(label: sentenceCase(t.share), height: 52, onTap: _share),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MedalShareCard extends StatelessWidget {
  const MedalShareCard({super.key, required this.id, required this.gc});

  final AwardId id;
  final GymColors gc;

  @override
  Widget build(BuildContext context) {
    final at = fit.awardWonAt(id);
    return MediaQuery.withNoTextScaling(
      child: Container(
        width: kShareCardSize.width,
        height: kShareCardSize.height,
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(18)),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Medal(id: id, size: 190),
          const SizedBox(height: 22),
          Text(awardName(id), textAlign: TextAlign.center, style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text)),
          const SizedBox(height: 10),
          Text(awardLine(id),
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
          if (at != null) ...[
            const SizedBox(height: 14),
            Text(t.awardWonOn(t.shortDateYear(at)),
                style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
          ],
          const SizedBox(height: 22),
          Text('StrideLift', style: AppTheme.f(13, weight: FontWeight.w800, color: gc.textSecondary)),
        ]),
      ),
    );
  }
}
