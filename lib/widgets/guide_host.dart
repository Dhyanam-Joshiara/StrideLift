import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../catalog/tips.dart';
import '../l10n/l10n.dart';
import '../services/app_updater.dart';
import '../services/guide.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'tip_cards.dart';
import 'tour_target.dart';
import 'ui_kit.dart';
import 'update_sheet.dart';

class GuideHost extends StatefulWidget {
  const GuideHost({super.key});

  static const settle = Duration(milliseconds: 1200);
  static const retry = Duration(milliseconds: 1500);
  static Duration away = const Duration(minutes: 1);

  @override
  State<GuideHost> createState() => _GuideHostState();
}

class _GuideHostState extends State<GuideHost> with WidgetsBindingObserver {
  final _guide = Guide.instance;
  final _updater = AppUpdater.instance;
  Timer? _wait;
  DateTime? _left;
  bool _armed = true;
  bool _popArmed = true;
  bool _moving = false;
  List<Tip> _steps = const [];
  int _at = 0;
  Rect? _hole;
  ScrollPosition? _page;

  bool get _touring => _steps.isNotEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    fit.addListener(_changed);
    _guide.addListener(_changed);
    _updater.addListener(_changed);
    RunTracker.instance.addListener(_changed);
    _changed();
  }

  @override
  void dispose() {
    _wait?.cancel();
    if (_touring) _guide.closeTour = null;
    WidgetsBinding.instance.removeObserver(this);
    fit.removeListener(_changed);
    _guide.removeListener(_changed);
    _updater.removeListener(_changed);
    RunTracker.instance.removeListener(_changed);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) _left ??= DateTime.now();
    if (state != AppLifecycleState.resumed) return;
    final left = _left;
    _left = null;
    if (left != null && DateTime.now().difference(left) >= GuideHost.away) _armed = _popArmed = true;
    _changed();
  }

  @override
  void didChangeMetrics() {
    if (_touring) _remeasure();
  }

  bool get _pending =>
      (_guide.active && (_guide.tourDue || (_armed && _guide.newsDue))) || _popDue;

  bool get _popDue => _popArmed && _updater.popDue;

  bool get _busy =>
      !fit.onboarded ||
      (fit.session != null && !fit.session!.complete) ||
      fit.recoveryLive != null ||
      RunTracker.instance.active ||
      !(fit.route == 'home' || (_popDue && !_touring && fit.showNav));

  bool get _blocked {
    final life = WidgetsBinding.instance.lifecycleState;
    return _busy ||
        (life != null && life != AppLifecycleState.resumed) ||
        (fit.partyDue && !_guide.tourDue) ||
        glassOpen.value > 0 ||
        sheetRecede.value > 0.01 ||
        !(ModalRoute.of(context)?.isCurrent ?? true) ||
        View.of(context).viewInsets.bottom > 0;
  }

  void _changed() {
    _guide.sync();
    if (_touring) {
      if (_busy) {
        _end(done: false);
      } else {
        _remeasure();
      }
      return;
    }
    if (_wait == null && _pending) _wait = Timer(GuideHost.settle, _try);
  }

  void _try() {
    _wait = null;
    if (!mounted || _touring || !_pending) return;
    if (_blocked) {
      _wait = Timer(GuideHost.retry, _try);
      return;
    }
    final home = fit.route == 'home';
    if (home && _guide.active && _guide.tourDue) {
      _popArmed = false;
      _startTour();
    } else if (_popDue) {
      _popArmed = _armed = false;
      showUpdateSheet(context, updater: _updater);
    } else if (home && _armed && _guide.newsDue) {
      final news = _guide.news;
      _armed = false;
      _guide.markNews();
      unawaited(showNewsSheet(context, news).then((_) => _changed()));
    }
  }

  void _startTour() {
    final steps = [
      for (final tip in kTips)
        if (tip.kind == TipKind.tour && TourTarget.find(tip.id) != null) tip,
    ];
    _armed = false;
    if (steps.isEmpty) {
      _wait = Timer(GuideHost.retry, _try);
      return;
    }
    _steps = steps;
    _page = Scrollable.maybeOf(TourTarget.find(steps.first.id)!)?.position;
    _guide.closeTour = () => _end(done: true);
    unawaited(_show(0));
  }

  Future<void> _show(int i) async {
    if (_moving) return;
    _moving = true;
    for (var next = i; next < _steps.length; next++) {
      final target = TourTarget.find(_steps[next].id);
      if (target == null || !target.mounted) continue;
      final still = MediaQuery.disableAnimationsOf(context);
      await Scrollable.ensureVisible(target,
          alignment: 0.22, duration: still ? Duration.zero : const Duration(milliseconds: 260));
      if (!mounted) return;
      WidgetsBinding.instance.scheduleFrame();
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted || !_touring) {
        _moving = false;
        return;
      }
      final rect = _measure(_steps[next].id);
      if (rect == null) continue;
      _moving = false;
      setState(() {
        _at = next;
        _hole = rect;
      });
      return;
    }
    _moving = false;
    _end(done: true);
  }

  Rect? _measure(String id) {
    final box = TourTarget.find(id)?.findRenderObject();
    final here = context.findRenderObject();
    if (box is! RenderBox || here is! RenderBox || !box.attached || !box.hasSize || !here.hasSize) return null;
    final rect = MatrixUtils.transformRect(box.getTransformTo(here), Offset.zero & box.size);
    final seen = rect.intersect(Offset.zero & here.size);
    return seen.width > 8 && seen.height > 8 ? seen : null;
  }

  void _remeasure() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_touring || _moving) return;
      final rect = _measure(_steps[_at].id);
      if (rect != null && rect != _hole) setState(() => _hole = rect);
    });
  }

  void _end({required bool done}) {
    if (!_touring) return;
    final page = _page;
    _page = null;
    _guide.closeTour = null;
    setState(() {
      _steps = const [];
      _at = 0;
      _hole = null;
      _moving = false;
    });
    if (done) {
      if (page != null && page.hasPixels) page.jumpTo(page.minScrollExtent);
      _guide.finishTour();
    } else {
      _changed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hole = _hole;
    if (!_touring || hole == null) return const SizedBox.shrink();
    final gc = context.gc;
    final tip = _steps[_at];
    final last = _at == _steps.length - 1;
    final around = hole.inflate(6);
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
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
                      Semantics(
                        liveRegion: true,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(tip.title(), style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                          const SizedBox(height: 5),
                          Text(tip.body(),
                              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                        ]),
                      ),
                      const SizedBox(height: 10),
                      Row(children: [
                        Expanded(
                          child: Text(t.tipsStep(_at + 1, _steps.length),
                              style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textTertiary)),
                        ),
                        if (!last) _button(t.tipsSkip, gc.textSecondary, null, () => _end(done: true)),
                        const SizedBox(width: 6),
                        _button(last ? t.tipsGotIt : t.tipsNext, gc.onEmber, gc.ember,
                            () => last ? _end(done: true) : unawaited(_show(_at + 1))),
                      ]),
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
