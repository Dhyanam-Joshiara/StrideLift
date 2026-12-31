import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../app/desktop.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../ui_kit.dart' show Pressable, sentenceCase;
import 'look_icon.dart';
import 'look_kit.dart';

class Ground extends StatefulWidget {
  const Ground({
    super.key,
    required this.tone,
    required this.top,
    required this.sheet,
    this.bridge,
    this.lift = 68,
    this.pinned,
    this.scrolls = true,
    this.controller,
    this.bar,
    this.sheetPadding,
    this.inset = true,
    this.cover,
    this.onRefresh,
  });

  final GroundTone tone;
  final Widget top;
  final Widget sheet;
  final Widget? bridge;
  final double lift;
  final String? pinned;
  final bool scrolls;
  final ScrollController? controller;
  final Widget? bar;
  final EdgeInsetsGeometry? sheetPadding;
  final bool inset;
  final Widget? cover;
  final Future<void> Function()? onRefresh;

  @override
  State<Ground> createState() => _GroundState();
}

class GroundBackdrop extends InheritedWidget {
  const GroundBackdrop({super.key, required this.own, required super.child});

  final bool own;

  static bool of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<GroundBackdrop>()?.own ?? false;

  @override
  bool updateShouldNotify(GroundBackdrop old) => old.own != own;
}

class _GroundHome extends InheritedWidget {
  const _GroundHome({required this.ground, required super.child});

  final _GroundState ground;

  static _GroundState? of(BuildContext context) =>
      context.getInheritedWidgetOfExactType<_GroundHome>()?.ground;

  @override
  bool updateShouldNotify(_GroundHome old) => old.ground != ground;
}

class _Corners extends CustomPainter {
  const _Corners(this.color, this.from);

  final Color color;
  final double from;

  @override
  void paint(Canvas canvas, Size size) => canvas.drawPath(
      Path.combine(
        PathOperation.difference,
        Path()..addRect(Offset.zero & size),
        Path()
          ..addRRect(RRect.fromRectAndCorners(Rect.fromLTWH(0, from, size.width, 80),
              topLeft: const Radius.circular(28), topRight: const Radius.circular(28))),
      ),
      Paint()..color = color);

  @override
  bool shouldRepaint(_Corners old) => old.color != color || old.from != from;
}

class _GroundState extends State<Ground> {
  static const _round = BorderRadius.vertical(top: Radius.circular(28));

  final _head = GlobalKey();
  final _past = ValueNotifier(false);
  VoidCallback? _back;
  String _backLabel = '';

  @override
  void dispose() {
    _past.dispose();
    super.dispose();
  }

  bool _moved(ScrollNotification n) {
    if (n.depth == 0 && n.metrics.axis == Axis.vertical) {
      final head = _head.currentContext?.size?.height ?? 0;
      final gone = head - MediaQuery.paddingOf(context).top - 44;
      _past.value = n.metrics.pixels > (_back == null ? gone : math.min(gone, 40));
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final tone = widget.tone;
    final side = lookSide(context);
    final still = lookStill(context);
    final duration = Duration(milliseconds: still ? 0 : 220);
    final safe = widget.inset ? MediaQuery.paddingOf(context).top : 0.0;
    final cover = widget.cover;
    final own = GroundBackdrop.of(context) && cover == null;
    final page = own ? Colors.transparent : gc.bg;
    final plain = AnimatedContainer(
      key: _head,
      duration: duration,
      color: cover == null ? tone.color : Colors.transparent,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(side, safe + 12, side, 16),
      child: _GroundHome(
        ground: this,
        child: DefaultTextStyle.merge(style: TextStyle(color: tone.text), child: widget.top),
      ),
    );
    final head = cover == null
        ? plain
        : Stack(clipBehavior: Clip.none, children: [Positioned(left: 0, right: 0, top: 0, bottom: -28, child: cover), plain]);
    final bridge = widget.bridge;
    final padding = widget.sheetPadding ?? EdgeInsets.fromLTRB(side, bridge == null ? 18 : 12, side, 24);
    final sheet = bridge == null
        ? Stack(clipBehavior: Clip.none, fit: widget.scrolls ? StackFit.loose : StackFit.expand, children: [
            if (cover == null)
              Positioned(
                left: 0,
                right: 0,
                top: -1,
                height: 30,
                child: own
                    ? CustomPaint(painter: _Corners(tone.color, 1))
                    : AnimatedContainer(duration: duration, color: tone.color),
              ),
            Container(
              width: double.infinity,
              padding: padding,
              decoration: BoxDecoration(color: page, borderRadius: _round),
              child: widget.sheet,
            ),
          ])
        : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Stack(clipBehavior: Clip.none, children: [
              Positioned(
                left: 0,
                right: 0,
                top: -1,
                height: widget.lift + 30,
                child: own
                    ? CustomPaint(painter: _Corners(tone.color, widget.lift + 1))
                    : AnimatedContainer(duration: duration, color: tone.color),
              ),
              Positioned.fill(
                top: widget.lift,
                child: DecoratedBox(decoration: BoxDecoration(color: page, borderRadius: _round)),
              ),
              Padding(padding: EdgeInsets.symmetric(horizontal: side), child: bridge),
            ]),
            Padding(padding: padding, child: widget.sheet),
          ]);
    final wide = DesktopScope.of(context) && widget.scrolls && bridge == null;
    final pinned = widget.pinned;
    final refresh = widget.onRefresh;
    Widget pulled(Widget child) => refresh == null ? child : RefreshIndicator(onRefresh: refresh, child: child);
    final body = widget.scrolls
        ? Stack(children: [
            pulled(NotificationListener<ScrollNotification>(
              onNotification: _moved,
              child: SingleChildScrollView(
                controller: widget.controller,
                physics: widget.onRefresh == null ? null : const AlwaysScrollableScrollPhysics(),
                child: wide
                    ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(32, 30, 32, 0),
                          child: ClipRRect(borderRadius: BorderRadius.circular(28), child: head),
                        ),
                        Padding(
                            padding: widget.sheetPadding ?? const EdgeInsets.fromLTRB(32, 22, 32, 48), child: widget.sheet),
                      ])
                    : bridge == null && !own
                        ? ColoredBox(color: tone.color, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [head, sheet]))
                        : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [head, sheet]),
              ),
            )),
            if (pinned != null)
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: ValueListenableBuilder<bool>(
                  valueListenable: _past,
                  builder: (context, past, _) {
                    final back = _back;
                    return IgnorePointer(
                      ignoring: !past || back == null,
                      child: ExcludeSemantics(
                        excluding: !past,
                        child: AnimatedOpacity(
                          opacity: past ? 1 : 0,
                          duration: Duration(milliseconds: still ? 0 : 160),
                          child: Container(
                            color: tone.color,
                            padding: EdgeInsets.fromLTRB(side, safe + (back == null ? 11 : 6), side, back == null ? 11 : 6),
                            child: Row(children: [
                              if (back != null)
                                GroundButton(
                                    tone: tone, label: _backLabel, icon: PhosphorIconsBold.caretLeft, onTap: () => _back?.call()),
                              Expanded(
                                child: ExcludeSemantics(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8),
                                    child: Text(pinned,
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTheme.f(17, weight: FontWeight.w700, color: tone.text, height: 1.25)),
                                  ),
                                ),
                              ),
                              if (back != null) const SizedBox(width: 44),
                            ]),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ])
        : ColoredBox(
            color: own ? Colors.transparent : tone.color,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [head, Expanded(child: sheet)]));
    final bar = widget.bar;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: tone.color.computeLuminance() > 0.3 ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: page,
        child: bar == null
            ? body
            : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [Expanded(child: body), GroundBar(child: bar)]),
      ),
    );
  }
}

class GroundBar extends StatelessWidget {
  const GroundBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final side = lookSide(context);
    return Container(
      padding: EdgeInsets.fromLTRB(side, 10, side, 12 + MediaQuery.paddingOf(context).bottom),
      decoration: BoxDecoration(color: gc.barBg, border: Border(top: BorderSide(color: gc.border))),
      child: child,
    );
  }
}

class GroundButton extends StatelessWidget {
  const GroundButton({super.key, required this.tone, required this.label, required this.onTap, this.icon, this.look, this.text});

  final GroundTone tone;
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final LookIconData? look;
  final String? text;

  @override
  Widget build(BuildContext context) {
    final word = text;
    if (icon == PhosphorIconsBold.caretLeft) {
      final ground = _GroundHome.of(context);
      ground?._back = onTap;
      ground?._backLabel = label;
    }
    final sign = look != null
        ? LookIcon(look!, size: 21, color: tone.text, accent: tone.text == kInk ? kInk : kBib)
        : icon != null
            ? Icon(icon, size: 21, color: tone.text)
            : null;
    return Semantics(
      button: true,
      label: sentenceCase(label),
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          padding: EdgeInsets.symmetric(horizontal: word == null ? 0 : 14, vertical: word == null ? 0 : 6),
          decoration: BoxDecoration(color: tone.deep, borderRadius: BorderRadius.circular(22)),
          child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
            ?sign,
            if (sign != null && word != null) const SizedBox(width: 7),
            if (word != null)
              Flexible(
                child: Text(word,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(15, weight: FontWeight.w700, color: tone.text)),
              ),
          ]),
        ),
      ),
    );
  }
}
