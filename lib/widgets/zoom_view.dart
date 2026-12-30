import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/body_art.dart' show kBodyBack, kBodyFront;
import '../l10n/l10n.dart';
import '../models/body_areas.dart' show areaWork;
import '../models/exercise.dart';
import '../models/muscle_parts.dart' show PartShares, kMainShare;
import '../services/media_store.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'exercise_media.dart';
import 'exercise_preview.dart';
import 'line_art.dart' show kLineArt;
import 'muscle_explorer.dart' show areaTitle;
import 'muscle_target_card.dart';
import 'ui_kit.dart';

typedef ZoomPage = ({String label, Widget Function(BuildContext context, Size box) build});

Future<void> showZoom(BuildContext context,
    {required String title, required List<ZoomPage> pages, int start = 0, Widget? footer}) {
  HapticFeedback.selectionClick();
  return Navigator.of(context, rootNavigator: true).push(PageRouteBuilder<void>(
    fullscreenDialog: true,
    transitionDuration: const Duration(milliseconds: 220),
    reverseTransitionDuration: const Duration(milliseconds: 160),
    pageBuilder: (_, _, _) => ZoomView(title: title, pages: pages, start: start, footer: footer),
    transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
  ));
}

void openExercisePicture(BuildContext context, Exercise ex) {
  if (MediaStore.isVideo(fit.mediaFor(ex.id))) {
    showExercisePreview(context, ex);
    return;
  }
  showZoom(context, title: exerciseName(ex), pages: [
    (
      label: '',
      build: (_, box) => SizedBox(
          width: box.width, child: ExerciseMedia(ex: ex, height: box.height, radius: 16, live: true, bordered: false)),
    ),
  ], footer: _drawingLegend(ex));
}

List<String> drawnHelpers(String primary, List<String> secondary, PartShares shares) {
  final main = {for (final e in shares.entries) if (e.value >= kMainShare) e.key.muscle};
  return {
    for (final e in shares.entries) if (e.value < kMainShare) e.key.muscle,
    ...secondary,
  }.where((m) => m != primary && !main.contains(m)).toList();
}

Widget? _drawingLegend(Exercise ex) {
  if (fit.mediaFor(ex.id).isNotEmpty || !kLineArt.contains(ex.art)) return null;
  final shares = fit.shownShares(ex);
  return TargetLegend(primary: ex.primary, helpers: drawnHelpers(ex.primary, ex.secondary, shares), parts: [
    for (final e in areaWork(shares, fit.detailedTargetsOf(ex.id)).entries)
      if (e.value < kMainShare && e.key.muscle == ex.primary) areaTitle(e.key),
  ]);
}

void openTargetBody(BuildContext context, {required String primary, required List<String> helpers}) {
  Widget side(BuildContext context, Size box, bool front) {
    final view = front ? kBodyFront : kBodyBack;
    final width = (box.height * view.width / view.height).clamp(0.0, box.width);
    return CustomPaint(
      size: Size(width, width * view.height / view.width),
      painter: BodyPainter(
        gc: context.gc,
        token: 'zoom $front $primary ${helpers.join(' ')}',
        crop: view,
        color: targetColors(context, primary, helpers),
      ),
    );
  }

  showZoom(
    context,
    title: muscleGroupLabel(primary),
    start: kMuscles.any((m) => m.id == primary && m.view == 'back') ? 1 : 0,
    pages: [
      (label: t.zoomFront, build: (c, box) => side(c, box, true)),
      (label: t.zoomBack, build: (c, box) => side(c, box, false)),
    ],
    footer: TargetLegend(primary: primary, helpers: helpers),
  );
}

class ZoomView extends StatefulWidget {
  const ZoomView({super.key, required this.title, required this.pages, this.start = 0, this.footer});

  final String title;
  final List<ZoomPage> pages;
  final int start;
  final Widget? footer;

  @override
  State<ZoomView> createState() => _ZoomViewState();
}

class _ZoomViewState extends State<ZoomView> {
  late int _page = widget.start;

  void _show(int page) => setState(() => _page = page);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(children: [
            Row(children: [
              Expanded(
                child: Text(widget.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, height: 1.15)),
              ),
              const SizedBox(width: 12),
              RoundAction(
                label: MaterialLocalizations.of(context).closeButtonLabel,
                size: 44,
                onTap: () => Navigator.of(context).pop(),
                child: Icon(PhosphorIconsBold.x, size: 17, color: gc.text),
              ),
            ]),
            if (widget.pages.length > 1) ...[
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: SegToggle([
                  for (final (i, p) in widget.pages.indexed) SegOption(p.label, i == _page, () => _show(i)),
                ], fontSize: 14, vPad: 11),
              ),
            ],
            const SizedBox(height: 14),
            Expanded(
              child: Semantics(
                image: true,
                label: [widget.title, widget.pages[_page].label].where((s) => s.isNotEmpty).join(', '),
                child: ZoomPane(key: ValueKey(_page), build: widget.pages[_page].build),
              ),
            ),
            const SizedBox(height: 12),
            if (widget.footer != null) ...[widget.footer!, const SizedBox(height: 12)],
            Text(t.zoomHint,
                textAlign: TextAlign.center,
                style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
          ]),
        ),
      ),
    );
  }
}

class ZoomPane extends StatefulWidget {
  const ZoomPane({super.key, required this.build, this.start});

  final Widget Function(BuildContext context, Size box) build;
  final Rect? Function(Size box)? start;

  @override
  State<ZoomPane> createState() => _ZoomPaneState();
}

class _ZoomPaneState extends State<ZoomPane> with SingleTickerProviderStateMixin {
  final _view = TransformationController();
  late final AnimationController _anim;
  Animation<Matrix4>? _move;
  Offset _at = Offset.zero;
  bool _placed = false;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(vsync: this, duration: const Duration(milliseconds: 220))..addListener(_step);
  }

  void _place(Size box) {
    if (_placed) return;
    _placed = true;
    final near = widget.start?.call(box);
    if (near == null) return;
    final scale = math.min(box.width / near.width, box.height / near.height).clamp(1.0, 2.6);
    final dx = (box.width / 2 - near.center.dx * scale).clamp(box.width * (1 - scale), 0.0);
    final dy = (box.height / 2 - near.center.dy * scale).clamp(box.height * (1 - scale), 0.0);
    _view.value = Matrix4.identity()
      ..translateByDouble(dx, dy, 0, 1)
      ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  void dispose() {
    _anim.dispose();
    _view.dispose();
    super.dispose();
  }

  void _step() {
    final m = _move;
    if (m != null) _view.value = m.value;
  }

  void _toggle() {
    const scale = 2.5;
    final near = _view.value.getMaxScaleOnAxis() > 1.05;
    final to = near
        ? Matrix4.identity()
        : (Matrix4.identity()
          ..translateByDouble(-_at.dx * (scale - 1), -_at.dy * (scale - 1), 0, 1)
          ..scaleByDouble(scale, scale, 1, 1));
    _move = Matrix4Tween(begin: _view.value, end: to).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic));
    _anim.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: LayoutBuilder(
          builder: (context, box) {
            _place(box.biggest);
            return GestureDetector(
              onDoubleTapDown: (d) => _at = d.localPosition,
              onDoubleTap: _toggle,
              child: InteractiveViewer(
                transformationController: _view,
                minScale: 1,
                maxScale: 6,
                child: SizedBox(
                  width: box.maxWidth,
                  height: box.maxHeight,
                  child: Center(child: widget.build(context, box.biggest)),
                ),
              ),
            );
          },
        ),
      );
}
