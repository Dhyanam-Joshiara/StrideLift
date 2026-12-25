import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/cycle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'cycle_parts.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

void _sheet(BuildContext context, List<Widget> Function(BuildContext sheet) children) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) => AppSheet(close: true, children: children(sheet)),
      ),
    );

void startCyclePeriod(BuildContext context, DateTime day) {
  HapticFeedback.mediumImpact();
  final undo = fit.cycleUndo();
  final before = fit.cycle.startedBy(cycleShift(day, -1));
  final done = fit.changeCycle((c) => c.start(day, today: fit.cycleToday));
  if (done == CycleStarted.same || done == CycleStarted.future) return;
  final close = done == CycleStarted.added && before != null && cycleDays(before.start, day) < kShortestCycle;
  showNotchToast(
    context,
    switch (done) {
      CycleStarted.joined => t.cycJoined,
      CycleStarted.moved => t.cycMoved(t.shortDate(day)),
      _ => fit.cycle.life.predicts ? t.cycStarted : t.cycBleedStarted,
    },
    subtitle: close ? t.cycClose : null,
    icon: PhosphorIconsFill.drop,
    accent: cyclePhaseColor(context.gc, CyclePhase.period),
    action: t.undo,
    onTap: undo,
  );
}

void endCyclePeriod(BuildContext context, DateTime day) {
  HapticFeedback.mediumImpact();
  final undo = fit.cycleUndo();
  if (!fit.changeCycle((c) => c.end(day, today: fit.cycleToday))) return;
  showNotchToast(
    context,
    fit.cycle.life.predicts ? t.cycEnded : t.cycBleedEnded,
    subtitle: t.shortDate(day),
    icon: PhosphorIconsFill.check,
    accent: context.gc.sage,
    action: t.undo,
    onTap: undo,
  );
}

void _cycleGone(BuildContext context, String text, VoidCallback undo) => showNotchToast(context, text,
    icon: PhosphorIconsFill.trash, accent: context.gc.textSecondary, action: t.undo, onTap: undo);

Future<DateTime?> pickCycleDay(BuildContext context, {DateTime? from}) async {
  final today = fit.cycleToday;
  DateTime local(DateTime d) => DateTime(d.year, d.month, d.day);
  final day = await showDatePicker(
    context: context,
    initialDate: local(from ?? today),
    firstDate: DateTime(today.year - 3),
    lastDate: local(today),
  );
  return day == null ? null : cycleDate(day);
}

void showCycleDaySheet(BuildContext context, DateTime day) => _sheet(context, (sheet) {
      final log = fit.cycle;
      final p = log.startedBy(day);
      final starts = p?.start == day;
      final ends = p?.end == day;
      final predicts = log.life.predicts;
      final phase = log.phaseOn(day, today: fit.cycleToday);
      return [
        SheetTitle(
          t.longDate(day),
          subtitle: phase == null
              ? null
              : phase == CyclePhase.period
                  ? (predicts ? t.cycPeriod : t.cycBleedDay(cycleDays(p!.start, day) + 1))
                  : '${cyclePhaseName(phase)}, ${t.cycEstimated}',
        ),
        const SizedBox(height: 16),
        OptionGroup([
          OptionItem(predicts ? t.cycStarted : t.cycBleedStarted, icon: PhosphorIconsRegular.drop, selected: starts, onTap: () {
            if (starts) {
              HapticFeedback.selectionClick();
              final undo = fit.cycleUndo();
              fit.changeCycle((c) => c.remove(p!));
              _cycleGone(sheet, t.cycPeriodRemoved, undo);
            } else {
              startCyclePeriod(sheet, day);
            }
          }),
          if (log.canEnd(day))
            OptionItem(predicts ? t.cycEnded : t.cycBleedEnded, icon: PhosphorIconsRegular.checkCircle, selected: ends, onTap: () {
              if (ends) {
                HapticFeedback.selectionClick();
                final undo = fit.cycleUndo();
                fit.changeCycle((c) => c.reopen(day));
                _cycleGone(sheet, t.cycEndRemoved, undo);
              } else {
                endCyclePeriod(sheet, day);
              }
            }),
        ]),
        const SizedBox(height: 20),
        CycleDayFields(day: day),
        if (log.days.containsKey(day)) ...[
          const SizedBox(height: 6),
          Center(
            child: LinkButton(t.cycClearDay,
                color: sheet.gc.danger, onTap: () {
              final undo = fit.cycleUndo();
              fit.changeCycle((c) => c.setDay(day, const CycleDay()));
              _cycleGone(sheet, t.cycDayCleared, undo);
            }),
          ),
        ],
      ];
    });

void showCyclePhasesSheet(BuildContext context) => _sheet(context, (sheet) {
      final gc = sheet.gc;
      Widget part(Widget icon, String title, String body) => Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 24, child: icon),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
                  const SizedBox(height: 3),
                  Text(body, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                ]),
              ),
            ]),
          );
      return [
        SheetTitle(t.cycPhases),
        const SizedBox(height: 18),
        for (final p in CyclePhase.values)
          part(
            Icon(cyclePhaseIcon(p), size: 20, color: cyclePhaseColor(gc, p)),
            cyclePhaseName(p),
            switch (p) {
              CyclePhase.period => t.cycPeriodLong,
              CyclePhase.follicular => t.cycFollicularLong,
              CyclePhase.ovulation => t.cycOvulationLong,
              CyclePhase.luteal => t.cycLutealLong,
            },
          ),
        part(Icon(PhosphorIconsFill.cloudMoon, size: 20, color: cyclePhaseColor(gc, CyclePhase.luteal)), t.cycPmsTitle, t.cycPmsLine),
        part(Icon(PhosphorIconsFill.barbell, size: 20, color: gc.textSecondary), t.cycTrainTitle, t.cycTrainLong),
        Text(t.cycNotPlan, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text, height: 1.4)),
      ];
    });

class CycleLifePick extends StatelessWidget {
  const CycleLifePick({super.key, required this.value, required this.onPick});

  final CycleLife? value;
  final ValueChanged<CycleLife> onPick;

  @override
  Widget build(BuildContext context) => OptionGroup([
        for (final l in CycleLife.values)
          OptionItem(cycleLifeName(l), detail: cycleLifeHint(l), selected: value == l, onTap: () {
            HapticFeedback.selectionClick();
            onPick(l);
          }),
      ]);
}

class CycleLengthRow extends StatelessWidget {
  const CycleLengthRow({
    super.key,
    required this.label,
    required this.value,
    required this.start,
    required this.low,
    required this.high,
    required this.onChanged,
  });

  final String label;
  final int? value;
  final int start;
  final int low;
  final int high;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    void step(int by) => onChanged(value == null ? start : (value! + by).clamp(low, high));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(label, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
      const SizedBox(height: 8),
      Wrap(spacing: 12, runSpacing: 8, alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, children: [
        FittedBox(
          fit: BoxFit.scaleDown,
          child: StepperControl(
            name: label,
            value: t.cycDays(value ?? start),
            onDec: () => step(-1),
            onInc: () => step(1),
            btnSize: 44,
            btnRadius: 12,
            minWidth: 72,
            gap: 8,
          ),
        ),
        CycleChip(t.cycDontKnow, on: value == null, onTap: () => onChanged(value == null ? start : null)),
      ]),
    ]);
  }
}

void showCycleSettings(BuildContext context) => _sheet(context, (sheet) {
      final gc = sheet.gc;
      Widget toggle(String label, String hint, bool on, VoidCallback onTap) => Semantics(
            button: true,
            toggled: on,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                onTap();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(label, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                      const SizedBox(height: 2),
                      Text(hint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                    ]),
                  ),
                  const SizedBox(width: 12),
                  TinySwitch(on: on),
                ]),
              ),
            ),
          );
      final log = fit.cycle;
      return [
        SheetTitle(t.cycSettings),
        const SizedBox(height: 16),
        toggle(t.cycSetDetails, t.cycSetDetailsHint, !fit.cycleQuiet, () => fit.setCycleQuiet(!fit.cycleQuiet)),
        if (log.life.predicts)
          toggle(t.cycSetRemind, t.cycSetRemindHint, fit.cycleRemind, () => fit.setCycleRemind(!fit.cycleRemind)),
        const SizedBox(height: 14),
        Text(t.cycSetupLife, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 8),
        CycleLifePick(value: log.life, onPick: fit.setCycleLife),
        if (log.life.predicts) ...[
          const SizedBox(height: 18),
          CycleLengthRow(
            label: t.cycUsualCycle,
            value: log.length,
            start: 28,
            low: kShortestCycle,
            high: kLongestCycle,
            onChanged: (v) => fit.setCycleUsual(length: v, bleed: log.bleed),
          ),
          const SizedBox(height: 16),
          CycleLengthRow(
            label: t.cycUsualPeriod,
            value: log.bleed,
            start: kUsualBleed,
            low: 1,
            high: kLongestBleed,
            onChanged: (v) => fit.setCycleUsual(length: log.length, bleed: v),
          ),
        ],
        const SizedBox(height: 20),
        OptionGroup([
          OptionItem(t.cycSwitchOff, icon: PhosphorIconsRegular.eyeSlash, onTap: () {
            Navigator.of(sheet).pop();
            fit.switchCycleOff();
          }),
          OptionItem(t.cycDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
            final sure = await askConfirm(sheet, title: t.cycDeleteAsk, body: t.cycDeleteBody, confirmLabel: t.delete, danger: true);
            if (!sure) return;
            fit.deleteCycle();
            if (sheet.mounted) Navigator.of(sheet).pop();
          }),
        ]),
        const SizedBox(height: 14),
        Text(t.cycPrivacy, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ];
    });
