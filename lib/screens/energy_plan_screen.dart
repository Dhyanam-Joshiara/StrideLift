import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/energy_plan.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/nutrition_art.dart';
import '../widgets/plan_parts.dart';
import '../widgets/ui_kit.dart';
import 'energy_plan_steps.dart';
import 'progress_screen.dart' show showBodyweightSheet;

class EnergyPlanScreen extends StatefulWidget {
  const EnergyPlanScreen({super.key});

  @override
  State<EnergyPlanScreen> createState() => _EnergyPlanScreenState();
}

class _EnergyPlanScreenState extends State<EnergyPlanScreen> {
  bool _asking = fit.energyPlan == null;

  void _done() {
    setState(() => _asking = false);
    showNotchToast(context, t.epUsed, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final plan = fit.energyPlan;
          return _asking || plan == null
              ? PlanSteps(onDone: _done, onLeave: () => setState(() => _asking = false))
              : _Summary(plan: plan, onChange: () => setState(() => _asking = true));
        },
      );
}

class _Summary extends StatelessWidget {
  const _Summary({required this.plan, required this.onChange});

  final FoodPlan plan;
  final VoidCallback onChange;

  Future<void> _forget(BuildContext context) async {
    final yes = await askConfirm(context,
        title: t.epForget, body: t.epForgetBody, confirmLabel: t.delete, cancelLabel: t.cancel, danger: true);
    if (!yes) return;
    fit.forgetPlanSafety();
    if (context.mounted) {
      showNotchToast(context, t.epForgot, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
    }
  }

  Future<void> _delete(BuildContext context) async {
    final yes = await askConfirm(context,
        title: t.epDelete, body: t.epDeleteBody, confirmLabel: t.delete, cancelLabel: t.cancel, danger: true);
    if (!yes) return;
    fit.popRoute();
    fit.deleteEnergyPlan();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const gap = SizedBox(height: 12);
    final input = fit.planInput(targetKg: plan.targetKg);
    final notes = [for (final n in input.notes) if (_lasting.contains(n)) planNoteText(n, input)];
    return SafeArea(
      bottom: false,
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
          child: ScreenHeader(title: t.epTitle, subtitle: planGoalName(plan.goal), onBack: fit.popRoute),
        ),
        Expanded(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (plan.habits) ...[
            if (notes.isNotEmpty) ...[PlanNotes(notes), gap],
            const PlanHabits(),
          ] else ...[
            if (fit.expecting) ...[PlanNotes(notes), gap],
            _today(context, gc),
            gap,
            if (fit.showEnergy) ...[_check(context, gc), gap, _why(gc), gap],
            if (fit.showWeight && !fit.expecting) _trend(context, gc),
            if (notes.isNotEmpty && !fit.expecting) ...[gap, PlanNotes(notes)],
            if (!input.safety.has(HealthFact.kidney)) ...[
              gap,
              PlanFoods(style: plan.style, goal: fit.activeGoals.protein, kcal: fit.activeGoals.kcal),
            ],
          ],
          const SizedBox(height: 20),
          OptionGroup([
            OptionItem(t.epChange, icon: PhosphorIconsRegular.pencilSimple, onTap: onChange),
            if (fit.planSafety != null)
              OptionItem(t.epForget,
                  icon: PhosphorIconsRegular.eraser, detail: t.epForgetHint, onTap: () => _forget(context)),
            OptionItem(t.epDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () => _delete(context)),
          ]),
          if (!plan.habits) ...[
            const SizedBox(height: 16),
            Text(t.epEstimate, textAlign: TextAlign.center, style: planBody(gc, size: 12)),
          ],
        ]),
      )),
      ]),
    );
  }

  static const _lasting = {
    PlanNote.minor,
    PlanNote.pregnant,
    PlanNote.eating,
    PlanNote.underweight,
    PlanNote.unsaid,
    PlanNote.diabetes,
    PlanNote.kidney,
    PlanNote.heart,
    PlanNote.pressure,
    PlanNote.recompSlow,
  };

  Widget _today(BuildContext context, GymColors gc) {
    final g = fit.goalsFor(todayDate());
    Widget part(String label, String value, Color color) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
          Row(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 7, height: 7, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Text(sentenceCase(label), style: planBody(gc, size: 12)),
          ]),
        ]);
    return PlanCard(children: [
      Text(t.epToday, style: planBody(gc)),
      if (fit.showEnergy) ...[
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(planEnergy(fit.kcalBudgetOn(todayDate())),
              style: AppTheme.f(34, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.8, height: 1.15)),
        ),
      ],
      const SizedBox(height: 14),
      Wrap(spacing: 22, runSpacing: 12, children: [
        part(t.macroProtein, '${g.protein} g', gc.protein),
        part(t.macroCarbs, '${g.carbs} g', gc.carbs),
        part(t.macroFat, '${g.fat} g', gc.fat),
        part(t.fiberLabel, '${g.fiber} g', gc.sage),
        part(t.waterLabel, fit.waterLabel(g.waterMl), gc.water),
      ]),
      if (fit.planEdited && fit.showEnergy && !fit.expecting) ...[
        const SizedBox(height: 14),
        Text(t.epEditedNote(planEnergy(plan.kcal)), style: planBody(gc, size: 12.5)),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: LinkButton(t.epUsePlanNumbers, onTap: fit.usePlanGoals),
        ),
      ],
      if (fit.addBurned && fit.showEnergy) ...[
        const SizedBox(height: 14),
        Text(t.epBurnedOn, style: planBody(gc, size: 12.5)),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: LinkButton(t.epBurnedFix, onTap: () => fit.setAddBurned(false)),
        ),
      ],
    ]);
  }

  Widget _why(GymColors gc) {
    final diff = fit.activeGoals.kcal - (plan.maintenance / 10).round() * 10;
    return PlanCard(title: t.epWhyTitle, children: [
      Text(
          [
            t.epUses(planEnergy((plan.maintenance / 10).round() * 10)),
            diff.abs() < 30
                ? t.epWhyKcalSame
                : diff < 0
                    ? t.epWhyKcalLess(planEnergy(-diff))
                    : t.epWhyKcalMore(planEnergy(diff)),
          ].join(' '),
          style: planBody(gc)),
      const SizedBox(height: 8),
      Text(t.epTrainingIn, style: planBody(gc, size: 12.5)),
    ]);
  }

  Widget _trend(BuildContext context, GymColors gc) {
    final since = dayOf(plan.from);
    final entries = [for (final b in fit.bodyweight) if (!dayOf(b.date).isBefore(since)) b]
      ..sort((a, b) => a.date.compareTo(b.date));
    return PlanCard(title: t.epTrendTitle, children: [
      if (entries.length < 2)
        Text(t.epTrendEmpty, style: planBody(gc))
      else ...[
        const SizedBox(height: 4),
        PlanTrend(plan: plan, entries: entries),
      ],
      const SizedBox(height: 14),
      GhostButton(label: t.epWeighIn, icon: PhosphorIconsBold.plus, onTap: () => showBodyweightSheet(context)),
    ]);
  }

  Widget _check(BuildContext context, GymColors gc) {
    final r = fit.planReview!;
    final text = switch (r.kind) {
      PlanCheck.habits => t.epCheckHabits,
      PlanCheck.early => t.epCheckEarly(r.daysLeft),
      PlanCheck.needWeights => t.epCheckNeed,
      PlanCheck.onTrack => t.epCheckOn,
      PlanCheck.less => t.epCheckLess(planEnergy(r.kcal)),
      PlanCheck.more => t.epCheckMore(planEnergy(r.kcal)),
      PlanCheck.logGap => t.epCheckGap(planEnergy(r.logged ?? 0), planEnergy(fit.activeGoals.kcal)),
      PlanCheck.atFloor => t.epCheckFloor,
      PlanCheck.fasting => t.epCheckFast,
      PlanCheck.tooLow => t.epCheckLow(planEnergy(r.kcal)),
      PlanCheck.reached => t.epCheckReached,
    };
    final actual = r.actual;
    final changes = r.kind == PlanCheck.less || r.kind == PlanCheck.more;
    return PlanCard(title: t.epCheckTitle, children: [
      Text(text, style: planBody(gc, color: gc.text)),
      if (actual != null && r.kind != PlanCheck.tooLow && r.kind != PlanCheck.early) ...[
        const SizedBox(height: 8),
        Text(t.epCheckPace(planSignedKg(r.expected), planSignedKg(actual)), style: planBody(gc, size: 12.5)),
      ],
      if (changes && r.logged == null) ...[
        const SizedBox(height: 8),
        Text(t.epCheckNoLogs, style: planBody(gc, size: 12.5)),
      ],
      if (r.proposes) ...[
        const SizedBox(height: 14),
        PrimaryButton(
            label: t.epAccept,
            onTap: () {
              HapticFeedback.lightImpact();
              fit.acceptPlanReview();
              showNotchToast(context, t.epAccepted, icon: PhosphorIconsFill.checkCircle, accent: gc.sage);
            }),
        if (changes) Center(child: LinkButton(t.epNotNow, onTap: fit.declinePlanReview)),
      ],
      if (r.kind == PlanCheck.reached) ...[
        const SizedBox(height: 14),
        PrimaryButton(label: t.epNextPlan, onTap: onChange),
      ],
    ]);
  }
}
