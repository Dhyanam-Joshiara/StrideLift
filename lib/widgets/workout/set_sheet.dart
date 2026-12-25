import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../glass.dart';
import '../liquid_notch.dart';
import '../ruler_picker.dart';
import '../set_kind.dart';
import '../timer_panel.dart' show clockLabel;
import '../ui_kit.dart';
import '../workout_notes.dart';
import 'set_words.dart';

String lighterWord(String id, bool again) => fit.isAssisted(id)
    ? (again ? t.moreHelpAgain : t.moreHelpPart)
    : (again ? t.wentLighterAgain : t.wentLighter);

void duplicateSet(BuildContext context, int exIdx, int j) {
  final copy = fit.duplicateSet(exIdx, j);
  if (copy == null) return;
  HapticFeedback.lightImpact();
  showNotchToast(
    context,
    t.setDuplicated,
    icon: PhosphorIconsFill.copy,
    accent: context.gc.sage,
    action: t.undo,
    onTap: () => fit.removeSetObject(exIdx, copy),
    duration: const Duration(milliseconds: 3200),
  );
}

void deleteSet(BuildContext context, int exIdx, int j) {
  final gone = fit.removeSet(exIdx, j);
  if (gone == null) return;
  HapticFeedback.mediumImpact();
  showNotchToast(
    context,
    t.setDeleted,
    icon: PhosphorIconsFill.trash,
    accent: context.gc.danger,
    action: t.undo,
    onTap: () => fit.insertSet(exIdx, j, gone),
    duration: const Duration(milliseconds: 3200),
  );
}

Widget _setRestRow(BuildContext context, GymColors gc, int exIdx, int j, int? own, VoidCallback changed) {
  final normal = fit.normalRestAfter(exIdx, j);
  final value = own == null ? null : (own == 0 ? t.noRestTimer : clockLabel(own));
  Future<void> pick() async {
    final start = own ?? (normal > 0 ? normal : 90);
    final v = await askRuler(context,
        title: t.restAfterThisSet,
        value: ((start / 5).round() * 5).clamp(5, 900).toDouble(),
        min: 5,
        max: 900,
        step: 5,
        majorEvery: 6,
        format: (v) => clockLabel(v.round()),
        tickLabel: (v) => clockLabel(v.round()),
        clearLabel: t.noRestTimer);
    if (v == null) return;
    fit.setSetRest(exIdx, j, v.isNaN ? 0 : v.round());
    changed();
  }

  return Container(
    padding: const EdgeInsets.fromLTRB(14, 6, 6, 6),
    decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
    child: Row(children: [
      Icon(PhosphorIconsRegular.timer, size: 17, color: own == null ? gc.textSecondary : gc.accent),
      const SizedBox(width: 10),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t.restAfterThisSet, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
          const SizedBox(height: 1),
          Text(
              own == null
                  ? t.restUsual(normal > 0 ? clockLabel(normal) : t.noRestTimer)
                  : t.restJustToday,
              style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
        ]),
      ),
      if (own != null)
        IconButton(
          tooltip: t.restUseUsual,
          visualDensity: VisualDensity.compact,
          onPressed: () {
            HapticFeedback.selectionClick();
            fit.setSetRest(exIdx, j, null);
            changed();
          },
          icon: Icon(PhosphorIconsBold.arrowCounterClockwise, size: 14, color: gc.textSecondary),
        ),
      Pressable(
        scale: 0.94,
        onTap: pick,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: own == null ? gc.bgRaised : gc.accentSoft,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(value ?? t.restChange,
              style: AppTheme.f(12.5, weight: FontWeight.w700, color: own == null ? gc.text : gc.accent)),
        ),
      ),
    ]),
  );
}

Future<void> showSetSheet(BuildContext context, int exIdx, int j) async {
  final gc = context.gc;
  final set = fit.session?.exercises.elementAtOrNull(exIdx)?.sets.elementAtOrNull(j);
  if (set == null) return;
  final current = set.kind;
  final title = setName(fit.session!.exercises[exIdx], j);
  await showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) {
        final live = fit.session?.exercises[exIdx].sets[j];
        final kindNow = live?.kind ?? current;
        return Container(
          padding: sheetPad(sheet),
          decoration: sheetDecoration(gc),
          child: SheetScroll(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SheetHandle(),
                const SizedBox(height: 16),
                SheetTitle(title,
                    subtitle: switch (fit.session?.exercises[exIdx]) { final e? => t.catalogName(e.id, e.name), _ => null }),
                const SizedBox(height: 14),
                OptionGroup([
                  if (live != null && fit.canGoLighter(fit.session!.exercises[exIdx].id, live))
                    OptionItem(lighterWord(fit.session!.exercises[exIdx].id, live.parts.isNotEmpty),
                        icon: PhosphorIconsRegular.arrowBendDownRight, detail: t.wentLighterInfo, onTap: () {
                      Navigator.of(sheet).pop();
                      fit.goLighter(exIdx, j);
                      LanePick.instance.open(live);
                    }),
                  if (live != null && fit.previousFor(exIdx, j) != null)
                    OptionItem(t.usePrevious, icon: PhosphorIconsRegular.clockCounterClockwise, onTap: () {
                      Navigator.of(sheet).pop();
                      HapticFeedback.selectionClick();
                      fit.copyPreviousSet(exIdx, j);
                    }),
                  OptionItem(t.deleteSet, icon: PhosphorIconsRegular.trash, danger: true, onTap: () {
                    Navigator.of(sheet).pop();
                    deleteSet(context, exIdx, j);
                  }),
                  OptionItem(t.setCopy, icon: PhosphorIconsRegular.copy, onTap: () {
                    Navigator.of(sheet).pop();
                    duplicateSet(context, exIdx, j);
                  }),
                ]),
                const SizedBox(height: 14),
                SetKindOptions(
                  current: kindNow,
                  onPick: (kind) => setSheet(() => fit.setSetKind(exIdx, j, kind)),
                ),
                const SizedBox(height: 14),
                _setRestRow(sheet, gc, exIdx, j, live?.rest, () => setSheet(() {})),
                const SizedBox(height: 18),
                SetNoteField(
                  initial: live?.note ?? '',
                  last: fit.previousFor(exIdx, j)?.note,
                  onChanged: (v) => fit.setSetNote(exIdx, j, v),
                ),
                const SizedBox(height: 18),
                PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
              ],
            ),
          ),
        );
      },
    ),
  );
}
Future<void> editEffort(BuildContext context, int exIdx, int j) async {
  final rpe = fit.session?.exercises.elementAtOrNull(exIdx)?.sets.elementAtOrNull(j)?.rpe;
  final rir = fit.usesRir;
  final v = await askRuler(context,
      title: rir ? 'RIR' : 'RPE',
      value: rir ? 10 - (rpe ?? 8) : rpe ?? 8,
      min: rir ? 0 : 1,
      max: rir ? 9 : 10,
      step: 0.5,
      majorEvery: 2,
      format: (v) => fmt(v),
      hint: rir ? t.rirHint : t.rpeHint,
      clearLabel: rpe == null ? null : t.none);
  if (v == null) return;
  fit.setSessionRpe(exIdx, j, v.isNaN ? null : (rir ? 10 - v : v));
}
