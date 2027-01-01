import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../models/next_set_advice.dart' show AdviceKind;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media.dart';
import 'exercise_preview.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'ui_kit.dart';
import 'weight_hint.dart';

String partName(MusclePart part) => t.partName(part.name);

String _upper(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

String partTitle(MusclePart part) => _upper(partName(part));

String joinParts(List<MusclePart> parts) {
  final names = [for (final p in parts) partName(p)];
  if (names.length < 2) return names.join();
  final words = [for (final n in names) n.split(' ')];
  var tail = 0;
  while (words.every((w) => w.length > tail + 1 && w[w.length - 1 - tail] == words.first[words.first.length - 1 - tail])) {
    tail++;
  }
  final heads = [
    for (final (i, w) in words.indexed) (i == words.length - 1 ? w : w.take(w.length - tail)).join(' '),
  ];
  return t.partAnd(heads.take(heads.length - 1).join(', '), heads.last);
}

String partLine(PartOffer offer, {bool plan = false}) {
  final gap = offer.gap;
  if (offer.repeat case final r?) {
    final missing = partName(r.missing);
    final many = r.missing == MusclePart.glutes ? 2 : 1;
    final first = plan ? t.partRepeatPlan('n${r.count}', partName(r.part)) : t.partRepeat('n${r.count}', partName(r.part));
    final last = offer.last;
    final rest = last != null
        ? t.partHadLast(many, missing, t.weekdayInline(last.weekday))
        : switch (r.need) {
            PartNeed.none => plan ? t.partPlanNone(many, missing) : t.partHadNone(missing),
            PartNeed.little => t.partHadLittle(missing),
            PartNeed.helped => t.partHadHelp(missing),
          };
    return '$first $rest';
  }
  final done = gap.done.take(2).toList();
  return t.partHintAdd(done.length == 1 && done.first != MusclePart.glutes ? 1 : 2, _upper(joinParts(done)), partName(gap.missing));
}

void _never(BuildContext context) {
  fit.setPartHints(false);
  showNotchToast(context, t.partOffToast, icon: PhosphorIconsRegular.bellSlash, accent: context.gc.accent);
}

typedef PartAsk = ({
  PartOffer? Function() offer,
  Exercise? Function(PartOffer) from,
  void Function(PartOffer, Exercise, bool add) take,
  void Function(PartOffer) refuse,
  bool plan,
});

final PartAsk _inSession = (
  offer: () => fit.partOffer,
  from: (o) => fit.exerciseById(fit.session?.exercises.elementAtOrNull(o.swapAt ?? 9999)?.id ?? ''),
  take: (o, e, add) => fit.takePart(o, e, add: add),
  refuse: fit.refuseParts,
  plan: false,
);

final PartAsk _whenAdding = (
  offer: () => fit.partOfferWhenAdding,
  from: (_) => null,
  take: (o, e, add) => fit.takePart(o, e, add: add),
  refuse: fit.refuseParts,
  plan: false,
);

final PartAsk _inPicks = (
  offer: () => fit.partOfferForPicks,
  from: (o) => fit.exerciseById(fit.sessionPicks.elementAtOrNull(o.swapAt ?? 9999) ?? ''),
  take: (o, e, add) => fit.takePartInPicks(o, e, add: add),
  refuse: fit.refuseParts,
  plan: false,
);

PartAsk _inRoutine(String id) => (
      offer: () => switch (fit.routineById(id)) { final r? => fit.partOfferForRoutine(r), null => null },
      from: (o) => fit.routineExercises(fit.routineById(id)!).elementAtOrNull(o.swapAt ?? 9999),
      take: (o, e, add) => fit.takePartInRoutine(fit.routineById(id)!, o, e, add: add),
      refuse: (o) => fit.refusePartInRoutine(fit.routineById(id)!, o),
      plan: true,
    );

class PartPlanLine extends StatelessWidget {
  const PartPlanLine({super.key, this.routineId, this.color, this.padding = EdgeInsets.zero});

  final String? routineId;
  final Color? color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final ask = routineId == null ? _inPicks : _inRoutine(routineId!);
          final offer = ask.offer();
          if (offer == null) return const SizedBox.shrink();
          return Padding(padding: padding, child: _slim(context, ask, offer, color));
        },
      );
}

Widget _slim(BuildContext context, PartAsk ask, PartOffer offer, Color? color, [int lines = 6]) => SlimRow(
      icon: PhosphorIconsRegular.target,
      look: muscleLook(offer.gap.missing.muscle),
      text: partLine(offer, plan: ask.plan),
      lines: lines,
      color: color,
      onTap: () => _showPartSheet(context, ask, offer),
    );

void _showPartSheet(BuildContext context, PartAsk ask, PartOffer offer) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(t.partSheetTitle, subtitle: partLine(offer, plan: ask.plan)),
        const SizedBox(height: 18),
        _PartBody(ask: ask, offer: offer, onDone: () => Navigator.pop(sheet)),
      ]),
    );

class PartHint extends StatelessWidget {
  const PartHint({super.key, this.adding = false, this.slim = false, this.lines = 6, this.flat = false, this.padding = EdgeInsets.zero, this.onTaken, this.beside = false});

  final bool adding;
  final bool beside;
  final int lines;
  final bool slim;
  final bool flat;
  final EdgeInsets padding;
  final VoidCallback? onTaken;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final ask = adding ? _whenAdding : _inSession;
          final offer = !adding && !beside && _weightSpeaks ? null : ask.offer();
          final box = offer == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: padding,
                  child: slim
                      ? _slim(context, ask, offer, flat ? context.gc.bgRaised2 : null, lines)
                      : _card(context, ask, offer),
                );
          if (MediaQuery.disableAnimationsOf(context)) return box;
          return AnimatedSize(
              duration: const Duration(milliseconds: 220), curve: Curves.easeOutCubic, alignment: Alignment.topCenter, child: box);
        },
      );

  static bool get offers => !_weightSpeaks && fit.partOffer != null;

  static bool get early {
    if (!_weightSpeaks) return false;
    final s = fit.session!;
    if (fit.hintFor(s.currentIndex.clamp(0, s.exercises.length - 1))?.kind == AdviceKind.pain) return false;
    final offer = fit.partOffer;
    return offer?.repeat != null && offer!.swapAt != null;
  }

  static bool get _weightSpeaks {
    final s = fit.session;
    if (s == null || s.exercises.isEmpty) return false;
    return WeightHintCard.shows(s.currentIndex.clamp(0, s.exercises.length - 1));
  }

  Widget _card(BuildContext context, PartAsk ask, PartOffer offer) => SoftCard(
        radius: 14,
        color: adding || flat ? context.gc.bgRaised2 : null,
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _Line(icon: PhosphorIconsRegular.target, text: partLine(offer, plan: ask.plan)),
          SizedBox(height: ask.from(offer) == null ? 10 : 2),
          _PartBody(ask: ask, offer: offer, brief: !adding, onDone: onTaken),
        ]),
      );
}

class _PartBody extends StatelessWidget {
  const _PartBody({required this.ask, required this.offer, this.brief = false, this.onDone});

  final PartAsk ask;
  final PartOffer offer;
  final bool brief;
  final VoidCallback? onDone;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final from = ask.from(offer);
    void take(Exercise e, {bool add = false}) {
      HapticFeedback.mediumImpact();
      ask.take(offer, e, add);
      onDone?.call();
    }

    final links = [
      if (from != null && !brief) LinkButton(t.partAddInstead, onTap: () => take(offer.picks.first, add: true), size: 12.5),
      LinkButton(t.partNotNow, onTap: () {
        ask.refuse(offer);
        if (!brief) onDone?.call();
      }, size: 12.5),
      if (brief)
        LinkButton(t.partSee, onTap: () => _showPartSheet(context, ask, offer), size: 12.5)
      else
        LinkButton(t.partNever, onTap: () {
          _never(context);
          onDone?.call();
        }, size: 12.5, color: gc.textSecondary),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (from != null)
        Padding(
          padding: EdgeInsets.only(left: brief ? 28 : 0, bottom: 10),
          child: Text(t.partSwapFrom(exerciseName(from)),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
        ),
      for (final e in brief ? offer.picks.take(1) : offer.picks)
        _PartPick(
          ex: e,
          brief: brief,
          detail: from != null || ask.plan ? t.equipment(e.equipment) : t.partSetsMin(offer.sets, offer.minutes),
          action: from != null ? t.partSwap : t.partAdd,
          onTap: () => take(e),
        ),
      Wrap(alignment: WrapAlignment.spaceBetween, children: links),
    ]);
  }
}

class _Refuse extends StatelessWidget {
  const _Refuse({required this.onNever, required this.onNo});

  final VoidCallback onNever;
  final VoidCallback onNo;

  @override
  Widget build(BuildContext context) => Wrap(
        alignment: WrapAlignment.spaceBetween,
        children: [
          LinkButton(t.partNotNow, onTap: onNo, size: 12.5),
          LinkButton(t.partNever, onTap: onNever, size: 12.5, color: context.gc.textSecondary),
        ],
      );
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, size: 18, color: gc.accent)),
      const SizedBox(width: 10),
      Expanded(child: Text(text, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text, height: 1.35))),
    ]);
  }
}

class _PartPick extends StatelessWidget {
  const _PartPick({required this.ex, required this.detail, required this.action, required this.onTap, this.brief = false});

  final Exercise ex;
  final bool brief;
  final String detail;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final name = exerciseName(ex);
    void how() => showExercisePreview(context, ex, details: true);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        ExcludeSemantics(
          child: GestureDetector(
            onTap: how,
            child: SizedBox(width: 48, child: ExerciseMedia(ex: ex, height: 48, radius: 12)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text, height: 1.2)),
            const SizedBox(height: 2),
            Text(detail, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
            if (!brief) Semantics(
              button: true,
              label: t.a11yHowTo(name),
              excludeSemantics: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: how,
                child: Padding(
                  padding: const EdgeInsets.only(top: 3, bottom: 9, right: 12),
                  child: Text(t.partHow, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent)),
                ),
              ),
            ),
          ]),
        ),
        const SizedBox(width: 10),
        Semantics(
          button: true,
          label: '$action, $name',
          excludeSemantics: true,
          child: Pressable(
            scale: 0.95,
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 44, minWidth: 64, maxWidth: 110),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(action,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.2)),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

void showBroughtSheet(BuildContext context) {
  final part = fit.broughtPart;
  final e = part == null ? null : fit.exerciseById(part.id);
  if (part == null || e == null) return;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => AppSheet(children: [
      SheetTitle(t.broughtTitle, subtitle: t.partBrought(exerciseName(e), partName(part.part))),
      const SizedBox(height: 18),
      PrimaryButton(
          label: t.partKeep,
          onTap: () {
            Navigator.pop(sheet);
            fit.keepBrought();
          }),
      Center(
        child: LinkButton(t.partRemove, color: context.gc.textSecondary, onTap: () {
          Navigator.pop(sheet);
          fit.removeBrought();
        }),
      ),
    ]),
  );
}

class PartNextCard extends StatelessWidget {
  const PartNextCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final saved = fit.savedNextPart;
          final offer = saved == null ? fit.partNextTime : null;
          if (saved == null && offer == null) return const SizedBox.shrink();
          final gc = context.gc;
          final e = saved == null ? offer!.picks.first : fit.exerciseById(saved.id);
          if (e == null) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SoftCard(
              radius: 20,
              borderColor: Colors.transparent,
              padding: const EdgeInsets.fromLTRB(14, 13, 12, 4),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.partNextTitle,
                    style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 8),
                if (saved != null) ...[
                  _Line(
                      icon: PhosphorIconsRegular.checkCircle,
                      text: t.partNextSaved(exerciseName(e), t.muscle(saved.part.muscle).toLowerCase())),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: LinkButton(t.partUndo, onTap: () => fit.dropNextPart(saved.id), size: 12.5),
                  ),
                ] else ...[
                  _Line(icon: PhosphorIconsRegular.target, text: offer!.repeat == null ? t.partNextBody(partName(offer.gap.missing)) : partLine(offer)),
                  const SizedBox(height: 10),
                  _PartPick(
                    ex: e,
                    detail: t.equipment(e.equipment),
                    action: t.partNextAdd,
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      fit.savePartForNext(offer, e);
                    },
                  ),
                  _Refuse(onNever: () => _never(context), onNo: () => fit.refuseParts(offer)),
                ],
              ]),
            ),
          );
        },
      );
}

class PartWeekRows extends StatelessWidget {
  const PartWeekRows(this.muscle, {super.key, this.week});

  final String muscle;
  final bool? week;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final rows = fit.partsOfMuscle(muscle, week: week);
    if (rows.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text((switch (week) { null => t.partWeek, true => t.partThisWeek, false => t.partLast30 }).toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
        const SizedBox(height: 4),
        for (final (:part, :sets) in rows)
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(partTitle(part), style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text)),
                    Text(t.partReal(part.name), style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
                  ]),
                ),
                const SizedBox(width: 12),
                Text(decimalText(fmt((sets * 2).round() / 2)),
                    style: AppTheme.f(15, weight: FontWeight.w800, color: sets > 0 ? gc.text : gc.textTertiary)
                        .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
              ]),
            ),
          ),
      ]),
    );
  }
}
