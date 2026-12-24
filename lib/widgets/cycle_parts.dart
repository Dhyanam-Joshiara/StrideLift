import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/cycle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

String cyclePhaseName(CyclePhase p) => switch (p) {
      CyclePhase.period => t.cycPeriod,
      CyclePhase.follicular => t.cycFollicular,
      CyclePhase.ovulation => t.cycOvulation,
      CyclePhase.luteal => t.cycLuteal,
    };

IconData cyclePhaseIcon(CyclePhase p) => switch (p) {
      CyclePhase.period => PhosphorIconsFill.drop,
      CyclePhase.follicular => PhosphorIconsFill.plant,
      CyclePhase.ovulation => PhosphorIconsFill.sun,
      CyclePhase.luteal => PhosphorIconsFill.moon,
    };

Color cyclePhaseColor(GymColors gc, CyclePhase p) => switch (p) {
      CyclePhase.period => gc.danger,
      CyclePhase.follicular => gc.sage,
      CyclePhase.ovulation => gc.brass,
      CyclePhase.luteal => gc.accent,
    };

String cycleFlowName(CycleFlow f) => switch (f) {
      CycleFlow.spotting => t.cycSpotting,
      CycleFlow.light => t.cycLight,
      CycleFlow.medium => t.cycMedium,
      CycleFlow.heavy => t.cycHeavy,
    };

String cycleSignName(CycleSign s) => switch (s) {
      CycleSign.cramps => t.cycCramps,
      CycleSign.headache => t.cycHeadache,
      CycleSign.bloating => t.cycBloating,
      CycleSign.breasts => t.cycBreasts,
      CycleSign.backPain => t.cycBackPain,
      CycleSign.tired => t.cycTired,
      CycleSign.lowMood => t.cycLowMood,
      CycleSign.irritable => t.cycIrritable,
      CycleSign.cravings => t.cycCravings,
      CycleSign.acne => t.cycAcne,
      CycleSign.poorSleep => t.cycPoorSleep,
      CycleSign.goodEnergy => t.cycGoodEnergy,
    };

String cycleLifeName(CycleLife l) => switch (l) {
      CycleLife.natural => t.cycLifeNatural,
      CycleLife.irregular => t.cycLifeIrregular,
      CycleLife.copper => t.cycLifeCopper,
      CycleLife.hormonal => t.cycLifeHormonal,
      CycleLife.pregnant => t.cycLifePregnant,
      CycleLife.menopause => t.cycLifeMenopause,
    };

String cycleLifeHint(CycleLife l) => switch (l) {
      CycleLife.natural => t.cycLifeNaturalHint,
      CycleLife.irregular => t.cycLifeIrregularHint,
      CycleLife.copper => t.cycLifeCopperHint,
      CycleLife.hormonal => t.cycLifeHormonalHint,
      CycleLife.pregnant => t.cycLifePregnantHint,
      CycleLife.menopause => t.cycLifeMenopauseHint,
    };

String cycleRangeText(DateTime from, DateTime to) {
  String day(DateTime d) => t.shortDate(d).replaceAll(' ', '\u00A0');
  if (from == to) return day(from);
  final a = day(from), b = day(to);
  if (from.year != to.year || from.month != to.month) return t.cycRange(a, b);
  final short = a.startsWith(RegExp(r'\d')) ? t.cycRange('${from.day}', b) : t.cycRange(a, '${to.day}');
  return short.replaceAll(' ', '\u00A0');
}

String? cycleSilenceText(CycleSilence? why) => switch (why) {
      null => null,
      CycleSilence.life => switch (fit.cycle.life) {
          CycleLife.pregnant => t.cycWhyPregnant,
          CycleLife.menopause => t.cycWhyMenopause,
          _ => t.cycWhyHormonal,
        },
      CycleSilence.noStart => t.cycNoStart,
      CycleSilence.few => fit.cycle.life == CycleLife.irregular ? t.cycFewIrregular : t.cycFew,
      CycleSilence.uneven => t.cycUneven,
      CycleSilence.old => t.cycOld(t.shortDate(fit.cycle.startedBy(fit.cycleToday)!.start)),
    };

class CycleChip extends StatelessWidget {
  const CycleChip(this.label, {super.key, required this.on, required this.onTap, this.icon, this.color});

  final String label;
  final bool on;
  final VoidCallback onTap;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final tint = color ?? gc.accent;
    final lead = on ? PhosphorIconsBold.check : icon;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
          decoration: BoxDecoration(
            color: on ? tint.withValues(alpha: 0.16) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: on ? tint : Colors.transparent, width: 1.4),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (lead != null) ...[
              Icon(lead, size: 14, color: on ? tint : gc.textSecondary),
              const SizedBox(width: 7),
            ],
            Flexible(
              child: Text(label,
                  style: AppTheme.f(13.5, weight: FontWeight.w700, color: on ? gc.text : gc.textSecondary, height: 1.25)),
            ),
          ]),
        ),
      ),
    );
  }
}

class CycleRing extends StatelessWidget {
  const CycleRing({super.key, this.size = 208, this.thick = 18, this.child});

  final double size;
  final double thick;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = fit.cycleToday;
    final log = fit.cycle;
    final p = log.startedBy(today);
    final (guess, _) = log.guess(today);
    final parts = <(CyclePhase, int, int)>[];
    if (p != null && guess != null) {
      final bleed = cycleDays(p.start, log.assumedEnd(p)) + 1;
      for (var o = 0; o < guess.usual; o++) {
        final phase = CycleLog.phaseAt(o, length: guess.usual, bleed: bleed);
        if (parts.isNotEmpty && parts.last.$1 == phase) {
          parts.last = (phase, parts.last.$2, o + 1);
        } else {
          parts.add((phase, o, o + 1));
        }
      }
    }
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(
          parts: parts,
          total: guess?.usual ?? 1,
          at: p == null ? 0 : cycleDays(p.start, today),
          thick: thick,
          track: gc.bgRaised2,
          card: gc.bgRaised,
          mark: gc.text,
          colors: {for (final x in CyclePhase.values) x: cyclePhaseColor(gc, x)},
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.parts,
    required this.total,
    required this.at,
    required this.thick,
    required this.track,
    required this.card,
    required this.mark,
    required this.colors,
  });

  final List<(CyclePhase, int, int)> parts;
  final int total;
  final int at;
  final double thick;
  final Color track;
  final Color card;
  final Color mark;
  final Map<CyclePhase, Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - thick) / 2 - 3;
    final rect = Rect.fromCircle(center: center, radius: radius);
    Paint line(Color c) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = thick
      ..color = c;
    if (parts.isEmpty) {
      canvas.drawCircle(center, radius, line(track));
      return;
    }
    double angle(double day) => -math.pi / 2 + 2 * math.pi * day / total;
    final gap = thick > 10 ? 0.028 : 0.07;
    final done = math.min(at + 1, total).toDouble();
    void arc(double from, double to, Color c) {
      final a = angle(from) + gap / 2, b = angle(to) - gap / 2;
      if (b > a) canvas.drawArc(rect, a, b - a, false, line(c));
    }

    for (final (phase, from, to) in parts) {
      final c = colors[phase]!;
      arc(from.toDouble(), to.toDouble(), Color.alphaBlend(c.withValues(alpha: 0.34), card));
      if (done > from) arc(from.toDouble(), math.min(done, to.toDouble()), c);
      if (thick > 10 && 2 * math.pi * radius * (to - from) / total > 26) {
        final icon = cyclePhaseIcon(phase);
        var mid = (from + to) / 2;
        final now = math.min(at, total - 1) + 0.5;
        final near = 2.2 * total * thick / (2 * math.pi * radius) / 2;
        if ((mid - now).abs() < near) mid = now - from > to - now ? now - near : now + near;
        if (mid < from + 0.4 || mid > to - 0.4) continue;
        final spot = center + Offset(math.cos(angle(mid)), math.sin(angle(mid))) * radius;
        final passed = mid < done;
        final text = TextPainter(
          text: TextSpan(
            text: String.fromCharCode(icon.codePoint),
            style: TextStyle(
              fontFamily: icon.fontFamily,
              package: icon.fontPackage,
              fontSize: thick * 0.68,
              height: 1,
              leadingDistribution: TextLeadingDistribution.even,
              color: passed ? card : c,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        text.paint(canvas, spot - Offset(text.width / 2, text.height / 2));
      }
    }
    final now = angle(math.min(at, total - 1) + 0.5);
    final spot = center + Offset(math.cos(now), math.sin(now)) * radius;
    canvas
      ..drawCircle(spot, thick / 2 + 3, Paint()..color = card)
      ..drawCircle(spot, thick / 2 + (thick > 10 ? 0.5 : 0), Paint()..color = mark);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.at != at || old.total != total || old.track != track || old.mark != mark || old.parts.toString() != parts.toString();
}

String cycleHeadline() {
  final today = fit.cycleToday;
  final log = fit.cycle;
  final p = log.startedBy(today);
  if (!log.life.predicts) {
    final now = log.periodOn(today);
    return now == null ? t.cycNoBleed : t.cycBleedDay(cycleDays(now.start, today) + 1);
  }
  if (p == null) return t.cycTitle;
  final day = t.cycDay(cycleDays(p.start, today) + 1);
  final phase = log.phaseOn(today, today: today);
  if (phase == null) return day;
  final name = cyclePhaseName(phase);
  return phase == CyclePhase.period ? '$day · $name' : '$day · $name, ${t.cycEstimated}';
}

class CycleHomeCard extends StatelessWidget {
  const CycleHomeCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final quiet = fit.cycleQuiet;
    final today = fit.cycleToday;
    final guess = fit.cycle.guess(today).$1;
    final phase = quiet ? null : fit.cycle.phaseOn(today, today: today);
    final sub = quiet
        ? null
        : guess == null
            ? t.cycHomeHint
            : fit.cycle.lateBy(today) > 0
                ? t.cycLate(cycleRangeText(guess.early, guess.late))
                : '${t.cycNext}: ${t.cycExpected(cycleRangeText(guess.early, guess.late))}';
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: fit.goCycle,
        child: SoftCard(
          borderColor: Colors.transparent,
          padding: const EdgeInsets.fromLTRB(16, 13, 14, 13),
          child: Row(children: [
            if (quiet || guess == null)
              Icon(PhosphorIconsRegular.circleDashed, size: 26, color: gc.accent)
            else
              ExcludeSemantics(
                child: CycleRing(
                  size: 42,
                  thick: 5,
                  child: phase == null
                      ? null
                      : Icon(cyclePhaseIcon(phase), size: 15, color: cyclePhaseColor(gc, phase)),
                ),
              ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(quiet ? t.cycTitle : cycleHeadline(),
                    style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                if (sub != null) ...[
                  const SizedBox(height: 2),
                  Text(sub, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ],
              ]),
            ),
            const SizedBox(width: 8),
            Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

class CycleDayFields extends StatelessWidget {
  const CycleDayFields({super.key, required this.day, this.askStart = false});

  final DateTime day;
  final bool askStart;

  void _save(CycleDay d) => fit.changeCycle((c) => c.setDay(day, d));

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = fit.cycle.days[day] ?? const CycleDay();
    final red = cyclePhaseColor(gc, CyclePhase.period);
    final label = AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary);
    void sign(String id) {
      final next = {...now.signs};
      if (!next.remove(id)) next.add(id);
      if (!CycleSign.values.any((s) => s.pain && next.contains(s.name))) next.remove(kSignStrongPain);
      _save(CycleDay(flow: now.flow, signs: next, note: now.note));
    }

    final pain = CycleSign.values.any((s) => s.pain && now.has(s));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.cycFlow, style: label),
      const SizedBox(height: 8),
      LayoutBuilder(builder: (context, box) {
        final four = (box.maxWidth - 24) / 4 >= MediaQuery.textScalerOf(context).scale(54);
        return Wrap(spacing: 8, runSpacing: 8, children: [
          for (final f in CycleFlow.values)
            SizedBox(
              width: (four ? (box.maxWidth - 24) / 4 : (box.maxWidth - 8) / 2) - 0.01,
              child: _flow(gc, red, f, now.flow == f, () {
                final flow = now.flow == f ? null : f;
                _save(CycleDay(
                    flow: flow,
                    signs: flow == CycleFlow.heavy ? now.signs : ({...now.signs}..remove(kSignSoaking)),
                    note: now.note));
              }),
            ),
        ]);
      }),
      if (now.flow == CycleFlow.heavy) ...[
        const SizedBox(height: 8),
        CycleChip(t.cycSoaking, on: now.signs.contains(kSignSoaking), color: red, onTap: () => sign(kSignSoaking)),
      ],
      if (askStart && now.flow != null && now.flow != CycleFlow.spotting && fit.cycle.life.predicts && fit.cycle.periodOn(day) == null) ...[
        const SizedBox(height: 8),
        Text(t.cycFlowAsk, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ],
      const SizedBox(height: 18),
      Text(t.cycSigns, style: label),
      const SizedBox(height: 8),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final s in CycleSign.values) CycleChip(cycleSignName(s), on: now.has(s), onTap: () => sign(s.name)),
        if (pain) CycleChip(t.cycStrongPain, on: now.signs.contains(kSignStrongPain), onTap: () => sign(kSignStrongPain)),
      ]),
      const SizedBox(height: 14),
      _CycleNote(key: ValueKey(day), day: day),
    ]);
  }
}

Widget _flow(GymColors gc, Color red, CycleFlow f, bool on, VoidCallback onTap) => Semantics(
      button: true,
      selected: on,
      label: cycleFlowName(f),
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            color: on ? red.withValues(alpha: 0.16) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: on ? red : Colors.transparent, width: 1.4),
          ),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            SizedBox(
              height: 26,
              child: Center(
                child: Icon(on ? PhosphorIconsFill.drop : PhosphorIconsRegular.drop,
                    size: 11.0 + 4.5 * f.index, color: on ? red : gc.textSecondary),
              ),
            ),
            const SizedBox(height: 3),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(cycleFlowName(f),
                    maxLines: 1, style: AppTheme.f(13, weight: FontWeight.w700, color: on ? gc.text : gc.textSecondary)),
              ),
            ),
          ]),
        ),
      ),
    );

class _CycleNote extends StatefulWidget {
  const _CycleNote({super.key, required this.day});

  final DateTime day;

  @override
  State<_CycleNote> createState() => _CycleNoteState();
}

class _CycleNoteState extends State<_CycleNote> {
  String get _saved => fit.cycle.days[widget.day]?.note ?? '';
  late final _text = TextEditingController(text: _saved);

  @override
  void didUpdateWidget(_CycleNote old) {
    super.didUpdateWidget(old);
    if (_text.text.trim() != _saved) _text.text = _saved;
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return TextField(
      controller: _text,
      maxLength: 280,
      minLines: 1,
      maxLines: 4,
      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
      decoration: InputDecoration(
        hintText: t.wellNoteHint,
        hintStyle: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary),
        filled: true,
        fillColor: gc.bgRaised2,
        counterText: '',
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      ),
      onChanged: (v) {
        final now = fit.cycle.days[widget.day] ?? const CycleDay();
        fit.changeCycle((c) => c.setDay(widget.day, CycleDay(flow: now.flow, signs: now.signs, note: v.trim())));
      },
    );
  }
}
