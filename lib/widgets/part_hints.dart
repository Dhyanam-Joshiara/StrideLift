import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media.dart';
import 'exercise_preview.dart';
import 'liquid_notch.dart';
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

String partLine(PartOffer offer) {
  final gap = offer.gap;
  final at = offer.swapAt;
  if (at != null) {
    final same = gap.repeated.map(fit.exerciseById).nonNulls.map((e) => mainPart(fit.sharesOf(e))).nonNulls.first;
    return t.partHintSwap(gap.repeated.length, partName(same), partName(gap.missing));
  }
  final done = gap.done.take(2).toList();
  return t.partHintAdd(done.length == 1 && done.first != MusclePart.glutes ? 1 : 2, _upper(joinParts(done)), partName(gap.missing));
}

void _never(BuildContext context) {
  fit.setPartHints(false);
  showNotchToast(context, t.partOffToast, icon: PhosphorIconsRegular.bellSlash, accent: context.gc.accent);
}

class PartHint extends StatelessWidget {
  const PartHint({super.key, this.adding = false, this.onTaken});

  final bool adding;
  final VoidCallback? onTaken;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final offer = adding ? fit.partOfferWhenAdding : (_weightSpeaks ? null : fit.partOffer);
          return AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: offer == null
                ? const SizedBox(width: double.infinity)
                : Padding(padding: EdgeInsets.only(bottom: adding ? 14 : 12), child: _card(context, offer)),
          );
        },
      );

  bool get _weightSpeaks {
    final s = fit.session;
    if (s == null || s.exercises.isEmpty) return false;
    return WeightHintCard.shows(s.currentIndex.clamp(0, s.exercises.length - 1));
  }

  Widget _card(BuildContext context, PartOffer offer) {
    final gc = context.gc;
    final swap = offer.swapAt != null;
    final from = swap ? fit.session?.exercises.elementAtOrNull(offer.swapAt!) : null;
    return SoftCard(
      radius: 14,
      color: adding ? gc.bgRaised2 : null,
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _Line(icon: swap ? PhosphorIconsRegular.arrowsLeftRight : PhosphorIconsRegular.target, text: partLine(offer)),
        if (from != null)
          Padding(
            padding: const EdgeInsets.only(left: 28, top: 2),
            child: Text(t.partSwapFrom(t.catalogName(from.id, from.name)),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ),
        const SizedBox(height: 10),
        for (final e in offer.picks)
          _PartPick(
            ex: e,
            detail: swap ? t.equipment(e.equipment) : t.partSetsMin(offer.sets, offer.minutes),
            action: swap ? t.partSwap : t.partAdd,
            onTap: () {
              HapticFeedback.mediumImpact();
              fit.takePart(offer, e);
              onTaken?.call();
            },
          ),
        _Refuse(onNever: () => _never(context)),
      ]),
    );
  }
}

class _Refuse extends StatelessWidget {
  const _Refuse({required this.onNever});

  final VoidCallback onNever;

  @override
  Widget build(BuildContext context) => Wrap(
        alignment: WrapAlignment.spaceBetween,
        children: [
          LinkButton(t.partNotNow, onTap: fit.refuseParts, size: 12.5),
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
  const _PartPick({required this.ex, required this.detail, required this.action, required this.onTap});

  final Exercise ex;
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
            Semantics(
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
              decoration: BoxDecoration(color: gc.ember, borderRadius: BorderRadius.circular(12)),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: Text(action,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(13, weight: FontWeight.w800, color: gc.onEmber, height: 1.2)),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

class BroughtPartNote extends StatelessWidget {
  const BroughtPartNote(this.part, {super.key});

  final NextPart part;

  @override
  Widget build(BuildContext context) {
    final e = fit.exerciseById(part.id);
    if (e == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: SoftCard(
        radius: 14,
        padding: const EdgeInsets.fromLTRB(16, 14, 12, 2),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _Line(icon: PhosphorIconsRegular.clockClockwise, text: t.partBrought(exerciseName(e), partName(part.part))),
          Wrap(alignment: WrapAlignment.spaceBetween, children: [
            LinkButton(t.partKeep, onTap: fit.keepBrought, size: 12.5),
            LinkButton(t.partRemove, onTap: fit.removeBrought, size: 12.5, color: context.gc.textSecondary),
          ]),
        ]),
      ),
    );
  }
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
            padding: const EdgeInsets.only(top: 10),
            child: SoftCard(
              radius: 16,
              padding: const EdgeInsets.fromLTRB(16, 16, 12, 4),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.partNextTitle.toUpperCase(),
                    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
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
                  _Line(icon: PhosphorIconsRegular.target, text: t.partNextBody(partName(offer!.gap.missing))),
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
                  _Refuse(onNever: () => _never(context)),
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
