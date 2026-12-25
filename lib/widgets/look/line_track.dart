import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_icon.dart';
import 'look_kit.dart';

enum StopState { done, now, open }

enum LineKind { lift, run }

@immutable
class LineStop {
  const LineStop({
    required this.id,
    required this.title,
    this.state = StopState.open,
    this.line = LineKind.run,
    this.into,
    this.lead = '',
    this.look,
    this.anchor,
    this.time = '',
    this.tag = '',
    this.icon,
    this.bar,
    this.best = false,
    this.said,
    this.past = false,
    this.body,
    this.onTap,
  });

  final String id;
  final bool past;
  final String title;
  final StopState state;
  final LineKind line;
  final LineKind? into;
  final String lead;
  final LookIconData? look;
  final double? anchor;
  final String time;
  final String tag;
  final LookIconData? icon;
  final double? bar;
  final bool best;
  final String? said;
  final Widget? body;
  final VoidCallback? onTap;

  @override
  bool operator ==(Object other) =>
      other is LineStop &&
      other.id == id &&
      other.title == title &&
      other.state == state &&
      other.line == line &&
      other.into == into &&
      other.lead == lead &&
      other.look == look &&
      other.anchor == anchor &&
      other.time == time &&
      other.tag == tag &&
      other.icon == icon &&
      other.bar == bar &&
      other.best == best &&
      other.said == said &&
      other.body == body &&
      other.onTap == onTap;

  @override
  int get hashCode => Object.hash(id, title, state, line, into, lead, look, anchor, time, tag, icon, bar, best, said, body);
}

enum NowMark { here, paused, lost }

@immutable
class LineNow {
  const LineNow({this.at = 0.5, this.time = '', this.below = '', this.good = false, this.mark = NowMark.here, this.ghost});

  final double at;
  final String time;
  final String below;
  final bool good;
  final NowMark mark;
  final double? ghost;

  @override
  bool operator ==(Object other) =>
      other is LineNow &&
      other.at == at &&
      other.time == time &&
      other.below == below &&
      other.good == good &&
      other.mark == mark &&
      other.ghost == ghost;

  @override
  int get hashCode => Object.hash(at, time, below, good, mark, ghost);
}

@immutable
class LineGhost {
  const LineGhost(this.letter) : star = false;
  const LineGhost.best() : letter = '', star = true;

  final String letter;
  final bool star;

  @override
  bool operator ==(Object other) => other is LineGhost && other.letter == letter && other.star == star;

  @override
  int get hashCode => Object.hash(letter, star);
}

const _still = AlwaysStoppedAnimation<LineNow>(LineNow());

class LineTrack extends StatefulWidget {
  const LineTrack({
    super.key,
    required this.stops,
    this.now,
    this.ghost,
    this.openEnd = false,
    this.rowHeight = 40,
    this.nowHeight = 112,
    this.leadWidth = 0,
    this.highlight = false,
    this.surface,
    this.label,
    this.nowKey,
  });

  final List<LineStop> stops;
  final ValueListenable<LineNow>? now;
  final LineGhost? ghost;
  final bool openEnd;
  final double rowHeight;
  final double nowHeight;
  final double leadWidth;
  final bool highlight;
  final Color? surface;
  final String? label;
  final Key? nowKey;

  @override
  State<LineTrack> createState() => _LineTrackState();
}

class _LineTrackState extends State<LineTrack> {
  Widget? _rows;

  @override
  void didUpdateWidget(LineTrack old) {
    super.didUpdateWidget(old);
    final w = widget;
    if (!listEquals(old.stops, w.stops) ||
        old.now != w.now ||
        old.ghost != w.ghost ||
        old.openEnd != w.openEnd ||
        old.rowHeight != w.rowHeight ||
        old.nowHeight != w.nowHeight ||
        old.leadWidth != w.leadWidth ||
        old.highlight != w.highlight ||
        old.surface != w.surface ||
        old.nowKey != w.nowKey) {
      _rows = null;
    }
  }

  Widget _build() {
    final stops = widget.stops;
    final last = stops.length - 1;
    final here = stops.indexWhere((s) => s.state == StopState.now);
    return RepaintBoundary(
      child: _LineColumn(
        top: here,
        children: [
          for (var i = 0; i <= last; i++)
            KeyedSubtree(
              key: ValueKey(stops[i].id),
              child: _LineRow(
                key: i == here ? widget.nowKey : null,
                stop: stops[i],
                above: i == 0 ? null : stops[i].into ?? stops[i - 1].line,
                leadWidth: widget.leadWidth,
                highlight: widget.highlight && i == here,
                aboveDone: i > 0 && stops[i - 1].state == StopState.done && stops[i].state != StopState.open,
                below: i == last && !widget.openEnd ? null : stops[i].line,
                belowDone: i < last && stops[i].state == StopState.done && stops[i + 1].state != StopState.open,
                fades: i == last && widget.openEnd,
                now: i == here ? widget.now ?? _still : null,
                ghost: widget.ghost,
                minHeight: i == here && stops[i].body == null ? widget.nowHeight : widget.rowHeight,
                surface: widget.surface,
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows ??= _build();
    final said = widget.label;
    return said == null ? rows : Semantics(container: true, explicitChildNodes: true, label: said, child: rows);
  }
}

class LineTrackView extends StatefulWidget {
  const LineTrackView({
    super.key,
    required this.stops,
    required this.now,
    this.ghost,
    this.openEnd = false,
    this.keep = 3,
    this.folded,
    this.label,
    this.padding = EdgeInsets.zero,
    this.back = const Duration(seconds: 6),
  });

  final List<LineStop> stops;
  final ValueListenable<LineNow> now;
  final LineGhost? ghost;
  final bool openEnd;
  final int keep;
  final LineStop Function(List<LineStop> older)? folded;
  final String? label;
  final EdgeInsets padding;
  final Duration back;

  @override
  State<LineTrackView> createState() => _LineTrackViewState();
}

class _LineTrackViewState extends State<LineTrackView> {
  final _scroll = ScrollController();
  final _here = GlobalKey();
  Timer? _timer;
  bool _wide = false;
  bool _touched = false;

  @override
  void initState() {
    super.initState();
    _follow();
  }

  @override
  void didUpdateWidget(LineTrackView old) {
    super.didUpdateWidget(old);
    if (!_touched && !listEquals(old.stops, widget.stops)) _follow();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scroll.dispose();
    super.dispose();
  }

  void _follow() => WidgetsBinding.instance.addPostFrameCallback((_) {
    final spot = _here.currentContext?.findRenderObject();
    if (!mounted || spot == null || !_scroll.hasClients) return;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _scroll.position.ensureVisible(
      spot,
      alignment: 0.45,
      duration: Duration(milliseconds: still ? 0 : 400),
      curve: Curves.easeOutCubic,
    );
  });

  void _touch() {
    _timer?.cancel();
    _touched = true;
    _timer = Timer(widget.back, () {
      if (!mounted) return;
      setState(() {
        _touched = false;
        _wide = false;
      });
      _follow();
    });
  }

  void _open() {
    if (!_wide) setState(() => _wide = true);
    _touch();
  }

  List<LineStop> get _shown {
    final fold = widget.folded;
    final here = widget.stops.indexWhere((s) => s.state == StopState.now);
    final older = here - widget.keep;
    if (_wide || fold == null || older < 2) return widget.stops;
    final one = fold(widget.stops.sublist(0, older));
    return [
      LineStop(
        id: one.id,
        title: one.title,
        state: one.state,
        line: one.line,
        time: one.time,
        tag: one.tag,
        icon: one.icon,
        said: one.said,
        onTap: _open,
      ),
      ...widget.stops.skip(older),
    ];
  }

  bool _moved(ScrollNotification n) {
    if (n is ScrollStartNotification && n.dragDetails != null || n is ScrollUpdateNotification && n.dragDetails != null) {
      _touch();
    }
    final up = n is OverscrollNotification && n.overscroll < 0 && n.dragDetails != null;
    if (up || n is ScrollUpdateNotification && n.dragDetails != null && n.metrics.pixels < 0) _open();
    return false;
  }

  @override
  Widget build(BuildContext context) => NotificationListener<ScrollNotification>(
    onNotification: _moved,
    child: SingleChildScrollView(
      controller: _scroll,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: widget.padding,
      child: LineTrack(stops: _shown, now: widget.now, ghost: widget.ghost, openEnd: widget.openEnd, label: widget.label, nowKey: _here),
    ),
  );
}

class _LineRow extends StatelessWidget {
  const _LineRow({
    super.key,
    required this.stop,
    required this.above,
    required this.aboveDone,
    required this.below,
    required this.belowDone,
    required this.fades,
    required this.now,
    required this.ghost,
    required this.minHeight,
    required this.surface,
    required this.leadWidth,
    required this.highlight,
  });

  final double leadWidth;
  final bool highlight;
  final LineStop stop;
  final LineKind? above;
  final bool aboveDone;
  final LineKind? below;
  final bool belowDone;
  final bool fades;
  final ValueListenable<LineNow>? now;
  final LineGhost? ghost;
  final double minHeight;
  final Color? surface;

  bool get _done => stop.state == StopState.done;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final live = now;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final center = leadWidth > 0 ? leadWidth + 22 : (ghost == null ? 18.0 : 44.0);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    _RailPainter rail(double fill, LineNow? at) => _RailPainter(
      gc: gc,
      surface: surface ?? gc.bg,
      center: center,
      rtl: rtl,
      above: above,
      aboveDone: aboveDone,
      below: below,
      belowDone: belowDone,
      fades: fades,
      fill: fill,
      icon: stop.icon,
      now: at,
      ghost: ghost,
      anchor: stop.anchor,
      deep: stop.body != null,
      direction: Directionality.of(context),
    );
    final gap = center + 30;
    if (live != null) {
      final body = stop.body;
      Widget line(double at, double ghostAt, LineNow value) => CustomPaint(
        painter: rail(0, LineNow(at: at, mark: value.mark, ghost: ghost == null ? null : ghostAt)),
      );
      return RepaintBoundary(
        child: body != null
            ? ColoredBox(
                color: highlight ? gc.bgRaised : Colors.transparent,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ValueListenableBuilder<LineNow>(
                        valueListenable: live,
                        builder: (_, value, _) => line(0.5, value.ghost ?? 0, value),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.only(start: gap),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: minHeight),
                        child: body,
                      ),
                    ),
                    if (stop.lead.isNotEmpty) _lead(gc.text),
                  ],
                ),
              )
            : _NowRow(
                title: stop.title,
                said: stop.said ?? stop.title,
                live: live,
                still: still,
                gap: gap,
                minHeight: minHeight,
                line: line,
              ),
      );
    }
    final open = stop.state == StopState.open;
    final color = open ? gc.textSecondary : gc.text;
    final row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: stop.onTap == null ? minHeight : math.max(44, minHeight)),
      child: Stack(
        children: [
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: _done ? 1 : 0),
              duration: Duration(milliseconds: still ? 0 : 250),
              curve: Curves.easeOut,
              builder: (context, fill, _) => CustomPaint(painter: rail(fill, null)),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(start: gap),
            child: Align(
              heightFactor: 1,
              alignment: AlignmentDirectional.centerStart,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight),
                child: stop.body ?? _text(context, gc, color, open),
              ),
            ),
          ),
          if (stop.lead.isNotEmpty) _lead(color),
        ],
      ),
    );
    final said = stop.said ?? [stop.lead, stop.title, stop.tag, stop.time].where((w) => w.isNotEmpty).join(', ');
    return Semantics(
      container: true,
      label: stop.past ? said : '$said, ${open ? t.lookOpen : t.lookDone}',
      button: stop.onTap == null ? null : true,
      onTap: stop.onTap,
      excludeSemantics: stop.body == null,
      child: stop.onTap == null ? row : GestureDetector(behavior: HitTestBehavior.opaque, onTap: stop.onTap, child: row),
    );
  }

  Widget _lead(Color color) => PositionedDirectional(
    start: 0,
    top: 0,
    bottom: 0,
    width: leadWidth,
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          stop.lead,
          maxLines: 1,
          style: AppTheme.f(16, weight: FontWeight.w700, color: color).copyWith(fontFeatures: kTabular),
        ),
      ),
    ),
  );

  Widget _text(BuildContext context, GymColors gc, Color color, bool open) {
    final bar = stop.bar;
    final title = Text(
      stop.title,
      style: AppTheme.f(17, weight: open ? FontWeight.w600 : FontWeight.w700, color: color, height: 1.2),
    );
    final time = stop.time.isEmpty
        ? null
        : Text(
            stop.time,
            textAlign: TextAlign.end,
            style: AppTheme.f(
              open || stop.time.length > 8 ? 15 : (bar == null ? 19 : 18),
              weight: open ? FontWeight.w600 : FontWeight.w700,
              color: color,
              height: 1.2,
            ).copyWith(fontFeatures: kTabular),
          );
    if (bar != null) {
      final most = lookNarrow(context) ? 84.0 : 104.0;
      Widget held(Widget child, double least) => ConstrainedBox(
            constraints: BoxConstraints(minWidth: least, maxWidth: most),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: least > 0 ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
              child: child,
            ),
          );
      return Row(
        children: [
          held(title, 50),
          const SizedBox(width: 8),
          Expanded(
            child: FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: bar.clamp(0.04, 1.0),
              child: Container(
                height: 12,
                decoration: BoxDecoration(
                  color: stop.best ? kBib : gc.liftLine,
                  borderRadius: BorderRadius.circular(6),
                  border: stop.best && gc.bright ? Border.all(color: kInk, width: 1.5) : null,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(width: 22, child: stop.best ? const LookIcon(LookIcons.medal, size: 22) : null),
          const SizedBox(width: 8),
          if (time != null) held(time, 0),
        ],
      );
    }
    final under = time != null && lookBig(context) && stop.time.length > (lookNarrow(context) ? 6 : 8);
    final name = Wrap(
      spacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        title,
        if (stop.tag.isNotEmpty)
          Text(
            stop.tag,
            style: AppTheme.f(13,
                weight: open ? FontWeight.w600 : FontWeight.w700, color: open ? gc.textSecondary : gc.sage, height: 1.2),
          ),
      ],
    );
    final words = under
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              name,
              Text(
                stop.time,
                style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.2),
              ),
            ],
          )
        : name;
    final art = stop.look;
    final named = art == null
        ? words
        : Row(
            children: [
              LookIcon(art, size: 24, color: color, accent: open ? color : null),
              const SizedBox(width: 10),
              Expanded(child: words),
            ],
          );
    final beside = under ? null : time;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (open && beside != null) Flexible(child: named) else Expanded(child: named),
          if (beside != null) ...[
            const SizedBox(width: 10),
            if (open)
              Flexible(child: beside)
            else
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: lookNarrow(context) ? 110 : 160),
                child: FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerEnd, child: beside),
              ),
          ],
        ],
      ),
    );
  }
}

class _NowRow extends StatefulWidget {
  const _NowRow({
    required this.title,
    required this.said,
    required this.live,
    required this.still,
    required this.gap,
    required this.minHeight,
    required this.line,
  });

  final String title;
  final String said;
  final ValueListenable<LineNow> live;
  final bool still;
  final double gap;
  final double minHeight;
  final Widget Function(double at, double ghost, LineNow value) line;

  @override
  State<_NowRow> createState() => _NowRowState();
}

class _NowRowState extends State<_NowRow> {
  String _time = '';
  String _below = '';
  Widget? _room;

  @override
  void didUpdateWidget(_NowRow old) {
    super.didUpdateWidget(old);
    if (old.title != widget.title || old.gap != widget.gap || old.minHeight != widget.minHeight) _room = null;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _room = null;
  }

  Widget _roomFor(GymColors gc, LineNow value) {
    if (value.time.length > _time.length || value.below.length > _below.length) {
      _time = value.time.length > _time.length ? value.time : _time;
      _below = value.below.length > _below.length ? value.below : _below;
      _room = null;
    }
    return _room ??= Visibility(
      visible: false,
      maintainState: true,
      maintainAnimation: true,
      maintainSize: true,
      child: Container(
        constraints: BoxConstraints(minHeight: widget.minHeight),
        padding: EdgeInsetsDirectional.only(start: widget.gap, bottom: 12),
        alignment: AlignmentDirectional.topStart,
        child: _text(gc, _time, _below, room: true),
      ),
    );
  }

  Widget _word(String text, TextStyle style, bool room) => room
      ? Builder(
          builder: (context) => RichText(
            text: TextSpan(text: text, style: DefaultTextStyle.of(context).style.merge(style)),
            textScaler: MediaQuery.textScalerOf(context),
          ),
        )
      : Text(text, style: style);

  Widget _text(GymColors gc, String time, String below, {bool good = false, bool room = false}) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      Row(
        children: [
          Expanded(
            child: _word(widget.title, AppTheme.f(19, weight: FontWeight.w700, color: gc.text, height: 1.2), room),
          ),
          if (time.isNotEmpty) ...[
            const SizedBox(width: 8),
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.25,
              child: _word(time, AppTheme.d(26, weight: FontWeight.w800, color: gc.text, height: 1).copyWith(fontFeatures: kTabular), room),
            ),
          ],
        ],
      ),
      if (below.isNotEmpty)
        _word(
          below,
          AppTheme.f(15, weight: FontWeight.w600, color: good ? gc.sage : gc.textSecondary, height: 1.25).copyWith(fontFeatures: kTabular),
          room,
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ValueListenableBuilder<LineNow>(
      valueListenable: widget.live,
      builder: (context, value, _) => Semantics(
        container: true,
        label: [t.lookNow, widget.said, value.time, value.below].where((w) => w.isNotEmpty).join(', '),
        excludeSemantics: true,
        child: Stack(
          children: [
            _roomFor(gc, value),
            Positioned.fill(
              child: _Glide(
                to: value,
                still: widget.still,
                builder: (at, ghost) => Stack(
                  fit: StackFit.expand,
                  children: [
                    widget.line(at, ghost, value),
                    Padding(
                      padding: EdgeInsetsDirectional.only(start: widget.gap),
                      child: OverflowBox(
                        minHeight: 0,
                        maxHeight: double.infinity,
                        alignment: AlignmentDirectional(-1, (at * 2 - 1).clamp(-1.0, 1.0)),
                        child: _text(gc, value.time, value.below, good: value.good),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Glide extends StatefulWidget {
  const _Glide({required this.to, required this.still, required this.builder});

  final LineNow to;
  final bool still;
  final Widget Function(double at, double ghost) builder;

  @override
  State<_Glide> createState() => _GlideState();
}

class _GlideState extends State<_Glide> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 400), value: 1);
  late final _curve = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  late double _atFrom = widget.to.at, _ghostFrom = widget.to.ghost ?? 0;

  double get _at => _atFrom + (widget.to.at - _atFrom) * _curve.value;
  double get _ghost => _ghostFrom + ((widget.to.ghost ?? 0) - _ghostFrom) * _curve.value;

  @override
  void didUpdateWidget(_Glide old) {
    super.didUpdateWidget(old);
    final to = widget.to;
    if (to.at == old.to.at && to.ghost == old.to.ghost) return;
    final at = _atFrom + (old.to.at - _atFrom) * _curve.value;
    final ghost = _ghostFrom + ((old.to.ghost ?? 0) - _ghostFrom) * _curve.value;
    final jump = widget.still || (to.at - at).abs() > 0.5;
    _atFrom = jump ? to.at : at;
    _ghostFrom = jump ? to.ghost ?? 0 : ghost;
    jump ? _c.value = 1 : _c.forward(from: 0);
  }

  @override
  void dispose() {
    _curve.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _curve, builder: (_, _) => widget.builder(_at, _ghost));
}

class _RailPainter extends CustomPainter {
  const _RailPainter({
    required this.gc,
    required this.surface,
    required this.center,
    required this.rtl,
    required this.above,
    required this.aboveDone,
    required this.below,
    required this.belowDone,
    required this.fades,
    required this.fill,
    required this.icon,
    required this.now,
    required this.ghost,
    required this.anchor,
    required this.deep,
    required this.direction,
  });

  final GymColors gc;
  final Color surface;
  final double center;
  final bool rtl;
  final LineKind? above;
  final bool aboveDone;
  final LineKind? below;
  final bool belowDone;
  final bool fades;
  final double fill;
  final LookIconData? icon;
  final LineNow? now;
  final LineGhost? ghost;
  final double? anchor;
  final bool deep;
  final TextDirection direction;

  static const _inset = 12.0;

  double _y(double at, double h) => _inset + at * (h - 2 * _inset);

  @override
  void paint(Canvas canvas, Size size) {
    final x = rtl ? size.width - center : center;
    final h = size.height;
    final live = now;
    final y = anchor != null && (live == null || deep)
        ? anchor!.clamp(0.0, h)
        : live == null || deep
        ? h / 2
        : _y(live.at.clamp(0.0, 1.0), h);
    if (ghost != null) _lane(canvas, rtl ? size.width - 12 : 12, h);
    void rail(double from, double to, LineKind kind, bool full) {
      if (to <= from) return;
      final color = switch ((kind, full)) {
        (LineKind.lift, true) => gc.liftLine,
        (LineKind.run, true) => gc.runLine,
        (LineKind.lift, false) || (LineKind.run, false) => gc.bgRaised2,
      };
      if (full && kind == LineKind.run && gc.runEdge != null) {
        canvas.drawRect(Rect.fromLTRB(x - 7, from, x + 7, to), Paint()..color = gc.runEdge!);
      }
      final paint = Paint()..color = color;
      final box = Rect.fromLTRB(x - 5, from, x + 5, to);
      if (fades && from >= y) {
        paint.shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color, color.withValues(alpha: 0)],
        ).createShader(box);
      }
      canvas.drawRect(box, paint);
    }

    if (above != null) rail(-0.5, y, above!, live != null || aboveDone);
    if (below != null) rail(y, h + 0.5, below!, live == null && belowDone);
    live == null ? _stop(canvas, Offset(x, y)) : _here(canvas, Offset(x, y), live.mark);
    final other = live?.ghost;
    if (other != null && live != null) _other(canvas, rtl ? size.width - 12 : 12, h, live.at + other.clamp(-1.0, 1.0));
  }

  void _lane(Canvas canvas, double x, double h) {
    final from = above == null ? h / 2 : 0.0;
    final to = below == null ? h / 2 : h;
    final n = math.max(1, ((to - from) / 9).round());
    final step = (to - from) / n;
    final paint = Paint()..color = gc.textSecondary;
    for (var i = 0; i < n; i++) {
      canvas.drawRect(Rect.fromLTWH(x - 1, from + step * i, 2, 4), paint);
    }
  }

  void _stop(Canvas canvas, Offset c) {
    final art = icon;
    if (art != null) {
      _ring(canvas, c, 17, 3, gc.text);
      paintLookIcon(
        canvas,
        art,
        Rect.fromCenter(center: c, width: 19, height: 19),
        color: gc.text,
        accent: gc.iconSolid,
      );
      return;
    }
    _ring(canvas, c, 11, 4, gc.textSecondary);
    if (fill <= 0) return;
    canvas.drawCircle(c, 11 * fill, Paint()..color = gc.text);
    canvas.drawPath(
      Path()
        ..moveTo(c.dx - 4.5, c.dy + 0.4)
        ..lineTo(c.dx - 1.4, c.dy + 3.5)
        ..lineTo(c.dx + 4.6, c.dy - 3.2),
      Paint()
        ..color = surface.withValues(alpha: fill)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void _ring(Canvas canvas, Offset c, double r, double edge, Color color, [Color? inside]) {
    canvas.drawCircle(c, r, Paint()..color = color);
    canvas.drawCircle(c, r - edge, Paint()..color = inside ?? surface);
  }

  void _here(Canvas canvas, Offset c, NowMark mark) {
    final lost = mark == NowMark.lost;
    _ring(canvas, c, 19, 4, gc.text, lost ? surface : kBib);
    if (lost) _ring(canvas, c, 9, 4, gc.textSecondary);
    if (mark == NowMark.paused) {
      final ink = Paint()..color = kInk;
      for (final dx in [-6.5, 2.0]) {
        canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(c.dx + dx, c.dy - 6.5, 4.5, 13), const Radius.circular(1.5)), ink);
      }
    }
  }

  void _other(Canvas canvas, double x, double h, double at) {
    final y = at < 0
        ? _inset + at * (_inset + 60)
        : at > 1
        ? h - _inset + (at - 1) * (_inset + 60)
        : _y(at, h);
    final c = Offset(x, y);
    _ring(canvas, c, 11, 2.5, gc.textSecondary);
    if (ghost!.star) {
      paintLookIcon(
        canvas,
        LookIcons.medal,
        Rect.fromCenter(center: c, width: 14, height: 14),
        color: gc.text,
        accent: gc.text,
      );
      return;
    }
    final word = TextPainter(
      text: TextSpan(
        text: ghost!.letter,
        style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text, height: 1),
      ),
      textDirection: direction,
    )..layout();
    word.paint(canvas, c - Offset(word.width / 2, word.height / 2));
    word.dispose();
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.gc != gc ||
      old.surface != surface ||
      old.center != center ||
      old.rtl != rtl ||
      old.above != above ||
      old.aboveDone != aboveDone ||
      old.below != below ||
      old.belowDone != belowDone ||
      old.fades != fades ||
      old.fill != fill ||
      old.icon != icon ||
      old.now != now ||
      old.ghost != ghost ||
      old.anchor != anchor ||
      old.deep != deep;
}

class _LineColumn extends Column {
  const _LineColumn({required this.top, super.children})
    : super(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min);

  final int top;

  @override
  RenderFlex createRenderObject(BuildContext context) => _RenderLine(top, textDirection: getEffectiveTextDirection(context));

  @override
  void updateRenderObject(BuildContext context, covariant _RenderLine renderObject) {
    super.updateRenderObject(context, renderObject);
    renderObject.top = top;
  }
}

class _RenderLine extends RenderFlex {
  _RenderLine(this._top, {super.textDirection})
    : super(direction: Axis.vertical, crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min);

  int _top;

  set top(int value) {
    if (value == _top) return;
    _top = value;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    RenderBox? child = firstChild, last;
    for (var i = 0; child != null; i++) {
      final at = (child.parentData! as FlexParentData).offset + offset;
      i == _top ? last = child : context.paintChild(child, at);
      child = childAfter(child);
    }
    if (last != null) context.paintChild(last, (last.parentData! as FlexParentData).offset + offset);
  }
}
