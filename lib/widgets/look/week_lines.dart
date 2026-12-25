import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import 'look_icon.dart';
import 'look_kit.dart';

enum DayStop { none, planned, missed, done }

@immutable
class WeekLineDay {
  const WeekLineDay(this.letter, {required this.said, this.lift = DayStop.none, this.run = DayStop.none, this.runLook});

  final String letter;
  final String said;
  final DayStop lift;
  final DayStop run;
  final LookIconData? runLook;

  static bool _counts(DayStop s) => s == DayStop.planned || s == DayStop.done;

  bool get both => _counts(lift) && _counts(run);

  @override
  bool operator ==(Object other) =>
      other is WeekLineDay &&
      other.letter == letter &&
      other.said == said &&
      other.lift == lift &&
      other.run == run &&
      other.runLook == runLook;

  @override
  int get hashCode => Object.hash(letter, said, lift, run, runLook);
}

class WeekLines extends StatelessWidget {
  const WeekLines({
    super.key,
    required this.title,
    required this.days,
    this.summary = '',
    this.today,
    this.todayWord,
    this.reached,
    this.showLift = true,
    this.showRun = true,
    this.empty = false,
    this.onDay,
    this.onDayHold,
    this.onTitle,
    this.titleHint,
    this.foot,
  });

  final String title;
  final String summary;
  final List<WeekLineDay> days;
  final int? today;
  final String? todayWord;
  final int? reached;
  final bool showLift;
  final bool showRun;
  final bool empty;
  final ValueChanged<int>? onDay;
  final ValueChanged<int>? onDayHold;
  final VoidCallback? onTitle;
  final String? titleHint;
  final Widget? foot;

  static const _letters = 30.0;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final two = showLift && showRun;
    final grown = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.25).scale(13) / 13;
    final letters = _letters * grown;
    final height = letters + (two ? 80 : 40);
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
                    lift: showLift ? letters + 18 : null,
                    run: showRun ? letters + (two ? 60 : 18) : null,
                    empty: empty,
                    rtl: Directionality.of(context) == TextDirection.rtl,
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26 - _WeekPainter.half),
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
    required this.days,
    required this.today,
    required this.reached,
    required this.lift,
    required this.run,
    required this.empty,
    required this.rtl,
  });

  static const half = 18.0;

  final GymColors gc;
  final List<WeekLineDay> days;
  final int? today;
  final int reached;
  final double? lift;
  final double? run;
  final bool empty;
  final bool rtl;

  @override
  void paint(Canvas canvas, Size size) {
    if (rtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }
    final step = (size.width - 52) / (days.length - 1);
    double x(int i) => 26 + step * i;
    final from = x(0) - 14, to = x(days.length - 1) + 14;
    void bar(double a, double b, double y, double thick, Color c) =>
        canvas.drawRRect(RRect.fromLTRBR(a - thick / 2, y - thick / 2, b + thick / 2, y + thick / 2, Radius.circular(thick / 2)), Paint()..color = c);
    void line(double y, Color full, Color open, Color? edge) {
      if (empty) {
        for (var at = from; at <= to + 1; at += (to - from) / 24) {
          canvas.drawCircle(Offset(at, y), 4, Paint()..color = gc.border);
        }
        return;
      }
      if (edge != null) bar(from, to, y, 12, edge);
      bar(from, to, y, 8, open);
      if (reached >= 0) bar(from, reached >= days.length - 1 && today == null ? to : x(reached), y, 8, full);
    }

    if (lift case final y?) line(y, gc.liftLine, gc.liftOpen, null);
    if (run case final y?) line(y, gc.runLine, gc.runOpen, gc.runEdge);
    if (empty) return;
    for (var i = 0; i < days.length; i++) {
      final day = days[i];
      if (day.both && lift != null && run != null) {
        canvas.drawLine(
            Offset(x(i), lift!),
            Offset(x(i), run!),
            Paint()
              ..color = gc.text
              ..strokeWidth = 5);
      }
      if (lift case final y?) _stop(canvas, Offset(x(i), y), day.lift, i, LookIcons.barbell);
      if (run case final y?) _stop(canvas, Offset(x(i), y), day.run, i, day.runLook ?? LookIcons.shoe);
    }
  }

  void _stop(Canvas canvas, Offset c, DayStop stop, int i, LookIconData icon) {
    if (stop == DayStop.none) return;
    if (stop == DayStop.missed) {
      canvas.drawCircle(c, 9, Paint()..color = gc.textSecondary);
      canvas.drawCircle(c, 6.5, Paint()..color = gc.bgRaised);
      return;
    }
    canvas.save();
    canvas.translate(c.dx, c.dy);
    if (rtl) canvas.scale(-1, 1);
    if (stop == DayStop.done) {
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
      final ink = now ? kInk : gc.text;
      canvas.drawCircle(Offset.zero, r, Paint()..color = gc.text);
      canvas.drawCircle(Offset.zero, r - edge, Paint()..color = now ? kBib : gc.bgRaised);
      paintLookIcon(canvas, icon, Rect.fromCenter(center: Offset.zero, width: art, height: art), color: ink, accent: ink);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_WeekPainter old) =>
      old.gc != gc ||
      old.today != today ||
      old.reached != reached ||
      old.lift != lift ||
      old.run != run ||
      old.empty != empty ||
      old.rtl != rtl ||
      !_same(old.days);

  bool _same(List<WeekLineDay> other) {
    if (other.length != days.length) return false;
    for (var i = 0; i < days.length; i++) {
      if (other[i] != days[i]) return false;
    }
    return true;
  }
}
