import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/cycle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'look/look_icon.dart';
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
  const CycleChip(this.label, {super.key, required this.on, required this.onTap, this.icon});

  final String label;
  final bool on;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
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
            color: on ? gc.text : gc.bgRaised2,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (lead != null) ...[
              Icon(lead, size: 15, color: on ? gc.bg : gc.textSecondary),
              const SizedBox(width: 7),
            ],
            Flexible(
              child: Text(label,
                  style: AppTheme.f(15, weight: FontWeight.w600, color: on ? gc.bg : gc.text, height: 1.2)),
            ),
          ]),
        ),
      ),
    );
  }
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
          radius: 20,
          borderColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: MediaQuery.textScalerOf(context).scale(38) + 4),
            child: Row(children: [
              const LookIcon(LookIcons.cycle, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(quiet ? t.cycTitle : cycleHeadline(),
                        style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
                    if (sub != null) ...[
                      const SizedBox(height: 2),
                      Text(sub, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 15, color: gc.textSecondary),
            ]),
          ),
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
        CycleChip(t.cycSoaking, on: now.signs.contains(kSignSoaking), onTap: () => sign(kSignSoaking)),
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
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: on ? red : Colors.transparent, width: 1.6),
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
