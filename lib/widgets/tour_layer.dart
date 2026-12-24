import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../catalog/tips.dart';
import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'tour_target.dart';
import 'ui_kit.dart';

class TourLayer extends StatefulWidget {
  const TourLayer({super.key, required this.steps, required this.onDone, this.onSkipAll});

  final List<Tip> steps;
  final VoidCallback onDone;
  final VoidCallback? onSkipAll;

  @override
  State<TourLayer> createState() => _TourLayerState();
}

class _TourLayerState extends State<TourLayer> with WidgetsBindingObserver {
  bool _moving = false;
  bool _over = false;
  bool _seeking = false;
  int _at = 0;
  int _skipped = 0;
  Rect? _hole;
  ScrollPosition? _page;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    for (final s in widget.steps) {
      final target = TourTarget.find(s.id);
      if (target == null) continue;
      _page = Scrollable.maybeOf(target)?.position;
      if (_page != null) break;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_show(0)));
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() => _remeasure();

  @override
  void didUpdateWidget(TourLayer old) {
    super.didUpdateWidget(old);
    _remeasure();
  }

  Future<void> _frame() async {
    WidgetsBinding.instance.scheduleFrame();
    await WidgetsBinding.instance.endOfFrame;
  }

  Future<BuildContext?> _find(String id) async {
    var target = TourTarget.find(id);
    final page = _page;
    if (target != null || page == null || !page.hasPixels) return target;
    setState(() => _seeking = true);
    var at = page.minScrollExtent;
    while (mounted) {
      page.jumpTo(at);
      await _frame();
      target = TourTarget.find(id);
      if (target != null || at >= page.maxScrollExtent) break;
      at = math.min(at + page.viewportDimension * 0.6, page.maxScrollExtent);
    }
    return target;
  }

  bool _inView(BuildContext target) {
    final box = target.findRenderObject();
    final here = context.findRenderObject();
    if (box is! RenderBox || here is! RenderBox || !box.hasSize || !here.hasSize) return false;
    final top = here.globalToLocal(box.localToGlobal(Offset.zero)).dy;
    final bottom = here.globalToLocal(box.localToGlobal(box.size.bottomRight(Offset.zero))).dy;
    final pad = MediaQuery.viewPaddingOf(context);
    return top >= pad.top && bottom <= here.size.height - pad.bottom - 96;
  }

  Future<void> _show(int i) async {
    if (_moving || _over || !mounted) return;
    _moving = true;
    for (var next = i; next < widget.steps.length; next++) {
      final target = await _find(widget.steps[next].id);
      if (!mounted) return;
      if (target == null || !target.mounted) {
        _skipped++;
        continue;
      }
      final still = MediaQuery.disableAnimationsOf(context);
      if (!_inView(target)) {
        await Scrollable.ensureVisible(target,
            alignment: 0.22, duration: still ? Duration.zero : const Duration(milliseconds: 260));
      }
      if (!mounted) return;
      await _frame();
      if (!mounted) return;
      final rect = _measure(widget.steps[next].id);
      if (rect == null) {
        _skipped++;
        continue;
      }
      _moving = false;
      setState(() {
        _at = next;
        _hole = rect;
        _seeking = false;
      });
      return;
    }
    _moving = false;
    _end(widget.onDone);
  }

  Rect? _measure(String id) {
    final box = TourTarget.find(id)?.findRenderObject();
    final here = context.findRenderObject();
    if (box is! RenderBox || here is! RenderBox || !box.attached || !box.hasSize || !here.hasSize) return null;
    final rect = Rect.fromPoints(here.globalToLocal(box.localToGlobal(Offset.zero)),
        here.globalToLocal(box.localToGlobal(box.size.bottomRight(Offset.zero))));
    final seen = rect.intersect(Offset.zero & here.size);
    return seen.width > 8 && seen.height > 8 ? seen : null;
  }

  void _remeasure() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _moving || _over || _hole == null) return;
      final rect = _measure(widget.steps[_at].id);
      if (rect != null && rect != _hole) setState(() => _hole = rect);
    });
  }

  void _end(VoidCallback then) {
    if (_over) return;
    _over = true;
    final page = _page;
    if (page != null && page.hasPixels) page.jumpTo(page.minScrollExtent);
    then();
  }

  @override
  Widget build(BuildContext context) {
    final hole = _hole;
    if (hole == null) return const SizedBox.expand();
    if (_seeking) {
      return const AbsorbPointer(child: ColoredBox(color: Color(0xC2000000), child: SizedBox.expand()));
    }
    final gc = context.gc;
    final tip = widget.steps[_at];
    final last = _at == widget.steps.length - 1;
    final around = hole.inflate(6);
    final total = widget.steps.length - _skipped;
    final number = math.max(1, _at + 1 - _skipped);
    final skipAll = widget.onSkipAll;
    return BlockSemantics(
      child: Semantics(
        scopesRoute: true,
        namesRoute: true,
        explicitChildNodes: true,
        label: t.tipsTitle,
        child: Stack(children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: () {},
              child: CustomPaint(painter: _Spotlight(around, gc.accent)),
            ),
          ),
          Positioned.fill(
            child: CustomSingleChildLayout(
              delegate: _Beside(around, MediaQuery.viewPaddingOf(context)),
              child: Material(
                type: MaterialType.transparency,
                child: Container(
                  decoration: BoxDecoration(
                    color: gc.bgRaised,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: gc.border),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
                      Flexible(
                        child: SingleChildScrollView(
                          child: Semantics(
                            liveRegion: true,
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(tip.title(), style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                              const SizedBox(height: 5),
                              Text(tip.body(),
                                  style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                            ]),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(children: [
                        Expanded(
                          child: Text(t.tipsStep(number, total),
                              style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textTertiary)),
                        ),
                        if (!last) _button(t.tipsSkip, gc.textSecondary, null, () => _end(widget.onDone)),
                        const SizedBox(width: 6),
                        _button(last ? t.tipsGotIt : t.tipsNext, gc.onEmber, gc.ember,
                            () => last ? _end(widget.onDone) : unawaited(_show(_at + 1))),
                      ]),
                      if (skipAll != null && number == 1)
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Semantics(
                            container: true,
                            button: true,
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () => _end(skipAll),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(minHeight: 44),
                                child: Center(
                                  widthFactor: 1,
                                  heightFactor: 1,
                                  child: Text(t.tipsSkipAll,
                                      style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)
                                          .copyWith(decoration: TextDecoration.underline)),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _button(String label, Color fg, Color? bg, VoidCallback onTap) => Semantics(
        container: true,
        button: true,
        child: Pressable(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 64),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(100)),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(label, style: AppTheme.f(14, weight: FontWeight.w800, color: fg)),
            ),
          ),
        ),
      );
}

class _Beside extends SingleChildLayoutDelegate {
  const _Beside(this.hole, this.safe);

  final Rect hole;
  final EdgeInsets safe;

  static const _gap = 10.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) {
    final size = constraints.biggest;
    final full = math.max(0.0, size.height - safe.vertical - 2 * _gap);
    final room = math.max(hole.top - safe.top, size.height - safe.bottom - hole.bottom) - 2 * _gap;
    final width = math.min(size.width - 32, 420.0);
    return BoxConstraints(
        minWidth: width, maxWidth: width, maxHeight: room.clamp(math.min(220.0, full), full).toDouble());
  }

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final x = (hole.center.dx - childSize.width / 2).clamp(16.0, math.max(16.0, size.width - 16 - childSize.width));
    final top = safe.top + _gap;
    final bottom = size.height - safe.bottom - _gap - childSize.height;
    final below = hole.bottom + _gap;
    final above = hole.top - _gap - childSize.height;
    final y = below <= bottom
        ? below
        : above >= top
            ? above
            : (hole.center.dy < size.height / 2 ? bottom : top);
    return Offset(x.toDouble(), y);
  }

  @override
  bool shouldRelayout(_Beside old) => old.hole != hole || old.safe != safe;
}

class _Spotlight extends CustomPainter {
  const _Spotlight(this.hole, this.ring);

  final Rect hole;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final shape = RRect.fromRectAndRadius(hole, const Radius.circular(18));
    canvas.drawPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect(Offset.zero & size)
          ..addRRect(shape),
        Paint()..color = const Color(0xC2000000));
    canvas.drawRRect(
        shape,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = ring);
  }

  @override
  bool shouldRepaint(_Spotlight old) => old.hole != hole || old.ring != ring;
}
