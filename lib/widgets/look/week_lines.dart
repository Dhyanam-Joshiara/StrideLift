import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_icon.dart';
import 'look_kit.dart';

enum DayStop { none, planned, missed, done }

@immutable
class WeekLine {
  const WeekLine(this.id, {this.look, this.glyph, this.gym = false, this.more = false});

  final String id;
  final LookIconData? look;
  final IconData? glyph;
  final bool gym;
  final bool more;

  @override
  bool operator ==(Object other) =>
      other is WeekLine && other.id == id && other.look == look && other.glyph == glyph && other.gym == gym && other.more == more;

  @override
  int get hashCode => Object.hash(id, look, glyph, gym, more);
}

@immutable
class WeekStop {
  const WeekStop(this.stop, {this.look, this.glyph});

  static const none = WeekStop(DayStop.none);

  final DayStop stop;
  final LookIconData? look;
  final IconData? glyph;

  bool get counts => stop == DayStop.planned || stop == DayStop.done;

  @override
  bool operator ==(Object other) => other is WeekStop && other.stop == stop && other.look == look && other.glyph == glyph;

  @override
  int get hashCode => Object.hash(stop, look, glyph);
}

@immutable
class WeekLineDay {
  const WeekLineDay(this.letter, {required this.said, this.stops = const []});

  final String letter;
  final String said;
  final List<WeekStop> stops;

  WeekStop at(int line) => line < stops.length ? stops[line] : WeekStop.none;

  bool get joined => stops.where((s) => s.counts).length > 1;

  @override
  bool operator ==(Object other) =>
      other is WeekLineDay && other.letter == letter && other.said == said && listEquals(other.stops, stops);

  @override
  int get hashCode => Object.hash(letter, said, Object.hashAll(stops));
}

class WeekLines extends StatelessWidget {
  const WeekLines({
    super.key,
    required this.title,
    required this.lines,
    required this.days,
    this.summary = '',
    this.today,
    this.todayWord,
    this.reached,
    this.empty = false,
    this.onDay,
    this.onDayHold,
    this.onTitle,
    this.titleHint,
    this.foot,
  });

  final String title;
  final String summary;
  final List<WeekLine> lines;
  final List<WeekLineDay> days;
  final int? today;
  final String? todayWord;
  final int? reached;
  final bool empty;
  final ValueChanged<int>? onDay;
  final ValueChanged<int>? onDayHold;
  final VoidCallback? onTitle;
  final String? titleHint;
  final Widget? foot;

  static const _letters = 30.0;
  static const _edge = 26.0;
  static const _keyed = 46.0;

  static double _gap(int lines) => lines > 2 ? 40 : 42;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final grown = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.25).scale(13) / 13;
    final letters = _letters * grown;
    final height = letters + 40 * math.max(1, lines.length);
    final lead = lines.length > 1 ? _keyed : _edge;
    final wide = grown < 1.2 && !lookNarrow(context);
    final head = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            Flexible(
              child: Semantics(
                  header: true, child: Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
            ),
            if (onTitle != null) ...[
              const SizedBox(width: 6),
              Icon(PhosphorIconsBold.caretDown, size: 13, color: gc.textSecondary),
            ],
          ]),
          if (summary.isNotEmpty)
            Text(summary, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
        ],
      ),
    );
    final card = Container(
      padding: EdgeInsets.only(top: 13, bottom: foot == null ? 4 : 12),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        onTitle == null
            ? head
            : Semantics(
                button: true,
                hint: titleHint,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onTitle,
                  child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 31), child: head),
                ),
              ),
        SizedBox(
          height: height,
          child: Stack(children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _WeekPainter(
                    gc: gc,
                    days: days,
                    today: today,
                    reached: reached ?? today ?? -1,
                    lines: lines,
                    first: letters + 18,
                    gap: _gap(lines.length),
                    lead: lead,
                    empty: empty,
                    rtl: Directionality.of(context) == TextDirection.rtl,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsetsDirectional.only(start: lead - _WeekPainter.half, end: _edge - _WeekPainter.half),
                child: LayoutBuilder(builder: (context, box) {
                  final step = (box.maxWidth - 2 * _WeekPainter.half) / (days.length - 1);
                  return Stack(clipBehavior: Clip.none, children: [
                    for (var i = 0; i < days.length; i++)
                      PositionedDirectional(
                        start: _WeekPainter.half + step * i - step / 2,
                        width: step,
                        top: 0,
                        bottom: 0,
                        child: _day(gc, i, i == today && wide ? todayWord : null),
                      ),
                  ]);
                }),
              ),
            ),
          ]),
        ),
        if (foot case final below?) Padding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 0), child: below),
      ]),
    );
    return onTitle == null
        ? card
        : GestureDetector(excludeFromSemantics: true, behavior: HitTestBehavior.opaque, onTap: onTitle, child: card);
  }

  Widget _day(GymColors gc, int i, String? word) {
    final now = i == today;
    final tap = onDay, hold = onDayHold;
    return Semantics(
      button: tap != null,
      label: days[i].said,
      excludeSemantics: true,
      onTap: tap == null ? null : () => tap(i),
      onLongPress: hold == null ? null : () => hold(i),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: tap == null ? null : () => tap(i),
        onLongPress: hold == null ? null : () => hold(i),
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.25,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(word ?? days[i].letter,
                    maxLines: 1,
                    style: AppTheme.f(13,
                        weight: now ? FontWeight.w700 : FontWeight.w600, color: now ? gc.text : gc.textSecondary)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WeekPainter extends CustomPainter {
  const _WeekPainter({
    required this.gc,
    required this.lines,
    required this.days,
    required this.today,
    required this.reached,
    required this.first,
    required this.gap,
    required this.lead,
    required this.empty,
    required this.rtl,
  });

  static const half = 18.0;

  final GymColors gc;
  final List<WeekLine> lines;
  final List<WeekLineDay> days;
  final int? today;
  final int reached;
  final double first;
  final double gap;
  final double lead;
  final bool empty;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final step = (size.width - lead - WeekLines._edge) / (days.length - 1);
    double x(int i) => lead + step * i;
    double y(int line) => first + gap * line;
    final from = x(0) - 14, to = x(days.length - 1) + 14;
    void bar(double a, double b, double y, double thick, Color c) =>
        canvas.drawRRect(RRect.fromLTRBR(a - thick / 2, y - thick / 2, b + thick / 2, y + thick / 2, Radius.circular(thick / 2)), Paint()..color = c);
    for (final (n, line) in lines.indexed) {
      if (empty) {
        for (var at = from; at <= to + 1; at += (to - from) / 24) {
          canvas.drawCircle(Offset(at, y(n)), 4, Paint()..color = gc.border);
        }
      } else {
        final edge = line.gym ? null : gc.runEdge;
        if (edge != null) bar(from, to, y(n), 12, edge);
        bar(from, to, y(n), 8, line.gym ? gc.liftOpen : gc.runOpen);
        if (reached >= 0) {
          bar(from, reached >= days.length - 1 && today == null ? to : x(reached), y(n), 8, line.gym ? gc.liftLine : gc.runLine);
        }
      }
      if (lines.length > 1) _key(canvas, Offset(17, y(n)), line);
    }
    if (empty) return;
    for (var i = 0; i < days.length; i++) {
      final at = [for (var n = 0; n < lines.length; n++) if (days[i].at(n).counts) n];
      if (at.length > 1) {
        canvas.drawLine(
            Offset(x(i), y(at.first)),
            Offset(x(i), y(at.last)),
            Paint()
              ..color = gc.text
              ..strokeWidth = 5);
      }
      for (var n = 0; n < lines.length; n++) {
        final stop = days[i].at(n);
        _stop(canvas, Offset(x(i), y(n)), stop, i, stop.look ?? lines[n].look, stop.glyph ?? lines[n].glyph);
      }
    }
  }

  void _key(Canvas canvas, Offset c, WeekLine line) {
    canvas.save();
    canvas.translate(c.dx, c.dy);
    if (rtl) canvas.scale(-1, 1);
    if (line.more) {
      for (final dx in const [-6.0, 0.0, 6.0]) {
        canvas.drawCircle(Offset(dx, 0), 2.2, Paint()..color = gc.textSecondary);
      }
    } else {
      _art(canvas, line.look, line.glyph, 18, gc.textSecondary);
    }
    canvas.restore();
  }

  void _art(Canvas canvas, LookIconData? look, IconData? glyph, double size, Color ink) {
    if (look != null) {
      paintLookIcon(canvas, look, Rect.fromCenter(center: Offset.zero, width: size, height: size), color: ink, accent: ink);
    } else if (glyph != null) {
      final mark = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(glyph.codePoint),
          style: TextStyle(fontFamily: glyph.fontFamily, package: glyph.fontPackage, fontSize: size, height: 1, color: ink),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      mark.paint(canvas, Offset(-mark.width / 2, -mark.height / 2));
      mark.dispose();
    }
  }

  void _stop(Canvas canvas, Offset c, WeekStop stop, int i, LookIconData? look, IconData? glyph) {
    if (stop.stop == DayStop.none) return;
    if (stop.stop == DayStop.missed) {
      canvas.drawCircle(c, 9, Paint()..color = gc.textSecondary);
      canvas.drawCircle(c, 6.5, Paint()..color = gc.bgRaised);
      return;
    }
    canvas.save();
    canvas.translate(c.dx, c.dy);
    if (rtl) canvas.scale(-1, 1);
    if (stop.stop == DayStop.done) {
      canvas.drawCircle(Offset.zero, 12, Paint()..color = gc.text);
      canvas.drawPath(
          Path()
            ..moveTo(-5, 0.4)
            ..lineTo(-1.5, 3.9)
            ..lineTo(5, -3.5),
          Paint()
            ..color = gc.bgRaised
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.3
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round);
    } else {
      final now = i == today;
      final r = now ? 18.0 : 14.0, edge = now ? 4.0 : 3.0, art = now ? 20.0 : 16.0;
      canvas.drawCircle(Offset.zero, r, Paint()..color = gc.text);
      canvas.drawCircle(Offset.zero, r - edge, Paint()..color = now ? kBib : gc.bgRaised);
      _art(canvas, look, glyph, art, now ? kInk : gc.text);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_WeekPainter old) =>
      old.gc != gc ||
      old.today != today ||
      old.reached != reached ||
      old.first != first ||
      old.lead != lead ||
      old.empty != empty ||
      old.rtl != rtl ||
      !listEquals(old.lines, lines) ||
      !listEquals(old.days, days);
}
