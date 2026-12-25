import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/activity_guide.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/ui_kit.dart';
import '../widgets/weight_check.dart';
import 'places_screen.dart';

class ToolDetailScreen extends StatelessWidget {
  const ToolDetailScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final id = fit.activeToolId;
    final meta = _meta(id);
    final asks = fit.toolAsks(id);
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (embedded)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: Text(meta.$1, style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
          )
        else
          ScreenHeader(title: meta.$1, onBack: fit.closeTool, titleSize: 21),
        SizedBox(height: embedded ? 14 : 20),
        Container(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(children: [
            Text(t.result.toUpperCase(),
                style: AppTheme.f(10.5,
                    weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.6)),
            const SizedBox(height: 8),
            Text(asks.isEmpty ? meta.$2 : '?',
                textAlign: TextAlign.center,
                style: AppTheme.f(40, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 8),
            Text(asks.isEmpty ? meta.$3 : t.toolNeedsFacts, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary), textAlign: TextAlign.center),
          ]),
        ),
        const SizedBox(height: 18),
        ..._grouped([
          for (final w in _inputs(context, gc, id)) w is ToolRow ? _asked(context, gc, id!, asks, w) : w,
        ]),
      ],
    );
    if (embedded) return body;
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: body,
      ),
    );
  }

  ToolRow _asked(BuildContext context, GymColors gc, String id, List<String> asks, ToolRow row) {
    final fact = row.label == t.sexLabel
        ? 'sex'
        : row.label == t.ageLabel
            ? 'age'
            : row.label == t.heightLabel
                ? 'height'
                : row.label == t.weightLabel || row.label == t.bodyweight
                    ? 'weight'
                    : null;
    if (fact == null || !asks.contains(fact)) return row;
    if (fact == 'sex') {
      void pick(String v) {
        switch (id) {
          case 'cal':
            fit.setCalSex(v);
          case 'bf':
            fit.setBfSex(v);
          case 'ffmi':
            fit.setFfmiSex(v);
          default:
            fit.setDotsSex(v);
        }
        fit.giveTool(id, fact);
      }

      return ToolRow(
        label: row.label,
        control: SegToggle([
          SegOption(t.male, false, () => pick('male')),
          SegOption(t.female, false, () => pick('female')),
        ]),
      );
    }
    return ToolRow(
      label: row.label,
      control: Semantics(
        button: true,
        label: '${row.label}, ${t.notSetYet}',
        excludeSemantics: true,
        child: Pressable(
          onTap: () => _askFact(context, id, fact, row.label),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 88),
            child: Center(
              widthFactor: 1,
              child: Text(t.notSetYet, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
            ),
          ),
        ),
      ),
    );
  }

  void _weightOr(BuildContext context, double v, void Function(double kg) apply) {
    final kg = fit.fromDisplayWeight(v);
    bodyWeightOk(kg) ? apply(kg) : refuseBodyWeight(context);
  }

  Future<void> _askFact(BuildContext context, String id, String fact, String title) async {
    final v = await askNumber(context, title: title, initial: '', decimal: fact != 'age');
    if (v == null || v <= 0) return;
    final kg = fit.fromDisplayWeight(v);
    if (fact == 'weight' && !bodyWeightOk(kg)) {
      if (context.mounted) await refuseBodyWeight(context);
      return;
    }
    switch ('$id.$fact') {
      case 'bmi.height':
        fit.bumpBmiHeight(fit.fromDisplayCm(v) - fit.bmiHeight);
      case 'bmi.weight':
        fit.bumpBmiWeight(kg - fit.bmiWeight);
      case 'cal.age':
        fit.bumpCalAge(v.round() - fit.calAge);
      case 'cal.height':
        fit.bumpCalHeight(fit.fromDisplayCm(v) - fit.calHeight);
      case 'cal.weight':
        fit.bumpCalWeight(kg - fit.calWeight);
      case 'bf.height':
        fit.bumpBfHeight(fit.fromDisplayCm(v) - fit.bfHeight);
      case 'dots.weight' || 'wilks.weight':
        fit.bumpDotsBody(kg - fit.dotsBody);
      case 'ffmi.height':
        fit.bumpFfmiHeight(fit.fromDisplayCm(v) - fit.ffmiHeight);
      case 'ffmi.weight':
        fit.bumpFfmiWeight(kg - fit.ffmiWeight);
      case 'protein.weight':
        fit.bumpProtWeight(kg - fit.protWeight);
      case 'water.weight':
        fit.bumpWaterWeight(kg - fit.waterWeight);
    }
    fit.giveTool(id, fact);
  }

  List<Widget> _grouped(List<Widget> items) {
    final out = <Widget>[];
    final run = <ToolRow>[];
    void add(Widget w) {
      if (out.isNotEmpty) out.add(const SizedBox(height: 10));
      out.add(w);
    }

    void flush() {
      if (run.isEmpty) return;
      add(ToolGroup([...run]));
      run.clear();
    }

    for (final w in items) {
      if (w is SizedBox) continue;
      if (w is ToolRow) {
        run.add(w);
        continue;
      }
      flush();
      add(w);
    }
    flush();
    return out;
  }

  (String, String, String) _meta(String? id) {
    switch (id) {
      case 'rm':
        return (t.toolTitle('rm'), ltr('${fit.weightValue(fit.rmResult)} ${fit.units}'), t.toolResultHint('rm'));
      case 'bmi':
        return (t.toolTitle('bmi'), fmt(fit.bmiVal), fit.foodRules.minor ? '' : t.bmiCategory(fit.bmiCat));
      case 'cal':
        return (t.toolTitle('cal'), fit.showEnergy ? '${fit.tdee} kcal' : '', t.toolResultHint('cal'));
      case 'bf':
        return (t.toolTitle('bf'), '${fmt(fit.bfVal)}%', t.toolResultHint('bf'));
      case 'plate':
        return (t.toolTitle('plate'), ltr('${fit.weightValue(fit.plateTarget)} ${fit.units}'), t.toolResultHint('plate'));
      case 'warmup':
        return (t.toolTitle('warmup'), ltr('${fit.weightValue(fit.warmupTarget)} ${fit.units}'), t.toolResultHint('warmup'));
      case 'rpe':
        return (t.toolTitle('rpe'), ltr('${fit.weightValue(fit.rpeResult)} ${fit.units}'),
            t.rpeResultHint(fit.rpeTargetReps, fmt(fit.rpeTargetRpe)));
      case 'dots':
        return (t.toolTitle('dots'), fmt(fit.dotsScore), t.dotsLevelName(fit.dotsLevel));
      case 'wilks':
        return (t.toolTitle('wilks'), fmt(fit.wilksScore), t.dotsLevelName(fit.wilksLevel));
      case 'ffmi':
        return (t.toolTitle('ffmi'), fmt(fit.ffmiScore), fit.foodRules.minor ? '' : t.ffmiLevelName(fit.ffmiLevel));
      case 'protein':
        return (t.toolTitle('protein'), ltr('${fit.protGrams} g'), t.toolResultHint('protein'));
      case 'water':
        return (t.toolTitle('water'), ltr('${fmt(fit.waterLiters)} L'), t.toolResultHint('water'));
      default:
        return ('', '', '');
    }
  }

  List<Widget> _inputs(BuildContext context, GymColors gc, String? id) {
    switch (id) {
      case 'rm':
        return [
          ToolRow(label: t.weightLifted, control: StepperControl(value: ltr('${fit.weightValue(fit.rmWeight)} ${fit.units}'), onDec: () => fit.bumpRmWeight(-fit.fromDisplayWeight(fit.weightStep)), onInc: () => fit.bumpRmWeight(fit.fromDisplayWeight(fit.weightStep)), onEdit: () => _editNumber(context, title: t.weightLifted, current: fit.toDisplayWeight(fit.rmWeight), decimal: true, apply: (v) => fit.bumpRmWeight(fit.fromDisplayWeight(v) - fit.rmWeight)))),
          const SizedBox(height: 10),
          ToolRow(label: t.repsPerformed, control: StepperControl(value: '${fit.rmReps}', minWidth: 40, onDec: () => fit.bumpRmReps(-1), onInc: () => fit.bumpRmReps(1), onEdit: () => _editNumber(context, title: t.repsPerformed, current: fit.rmReps.toDouble(), decimal: false, apply: (v) => fit.bumpRmReps(v.round() - fit.rmReps)))),
          const SizedBox(height: 10),
          ToolRow(label: t.rmPercent, control: StepperControl(value: '${fit.rmPct}%', minWidth: 52, onDec: () => fit.bumpRmPct(-1), onInc: () => fit.bumpRmPct(1), onEdit: () => _editNumber(context, title: t.rmPercent, current: fit.rmPct.toDouble(), decimal: false, apply: (v) => fit.bumpRmPct(v.round() - fit.rmPct)))),
          const SizedBox(height: 10),
          _rmPctCard(context, gc),
        ];
      case 'bmi':
        return [
          ToolRow(label: t.heightLabel, control: StepperControl(value: fit.heightLabel(fit.bmiHeight), onDec: () => fit.bumpBmiHeight(-fit.heightStep), onInc: () => fit.bumpBmiHeight(fit.heightStep), onEdit: () => _editNumber(context, title: t.heightLabel, current: fit.toDisplayCm(fit.bmiHeight), decimal: true, apply: (v) => fit.bumpBmiHeight(fit.fromDisplayCm(v) - fit.bmiHeight)))),
          const SizedBox(height: 10),
          ToolRow(label: t.weightLabel, control: StepperControl(value: ltr('${fit.weightValue(fit.bmiWeight)} ${fit.units}'), onDec: () => fit.bumpBmiWeight(-fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onInc: () => fit.bumpBmiWeight(fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onEdit: () => _editNumber(context, title: t.weightLabel, current: fit.toDisplayWeight(fit.bmiWeight), decimal: true, apply: (v) => _weightOr(context, v, (kg) => fit.bumpBmiWeight(kg - fit.bmiWeight))))),
          if (fit.foodRules.minor) ...[const SizedBox(height: 10), _note(gc, t.bmiGrowing)],
        ];
      case 'cal':
        return [
          ToolRow(
            label: t.sexLabel,
            control: SegToggle([
              SegOption(t.male, fit.calSex == 'male', () => fit.setCalSex('male')),
              SegOption(t.female, fit.calSex == 'female', () => fit.setCalSex('female')),
            ]),
          ),
          const SizedBox(height: 10),
          ToolRow(label: t.ageLabel, control: StepperControl(value: '${fit.calAge}', minWidth: 40, onDec: () => fit.bumpCalAge(-1), onInc: () => fit.bumpCalAge(1), onEdit: () => _editNumber(context, title: t.ageLabel, current: fit.calAge.toDouble(), decimal: false, apply: (v) => fit.bumpCalAge(v.round() - fit.calAge)))),
          const SizedBox(height: 10),
          ToolRow(label: t.heightLabel, control: StepperControl(value: fit.heightLabel(fit.calHeight), onDec: () => fit.bumpCalHeight(-fit.heightStep), onInc: () => fit.bumpCalHeight(fit.heightStep), onEdit: () => _editNumber(context, title: t.heightLabel, current: fit.toDisplayCm(fit.calHeight), decimal: true, apply: (v) => fit.bumpCalHeight(fit.fromDisplayCm(v) - fit.calHeight)))),
          const SizedBox(height: 10),
          ToolRow(label: t.weightLabel, control: StepperControl(value: ltr('${fit.weightValue(fit.calWeight)} ${fit.units}'), onDec: () => fit.bumpCalWeight(-fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onInc: () => fit.bumpCalWeight(fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onEdit: () => _editNumber(context, title: t.weightLabel, current: fit.toDisplayWeight(fit.calWeight), decimal: true, apply: (v) => _weightOr(context, v, (kg) => fit.bumpCalWeight(kg - fit.calWeight))))),
          const SizedBox(height: 10),
          _activityCard(gc),
          const SizedBox(height: 10),
          if (fit.toolAsks(id).isEmpty) _macros(gc),
        ];
      case 'bf':
        final male = fit.bfSex == 'male';
        final girth = male ? t.bfAbdomen : t.bfWaistNarrow;
        return [
          ToolRow(
            label: t.sexLabel,
            control: SegToggle([
              SegOption(t.male, male, () => fit.setBfSex('male')),
              SegOption(t.female, !male, () => fit.setBfSex('female')),
            ]),
          ),
          const SizedBox(height: 10),
          ToolRow(label: t.heightLabel, control: StepperControl(value: fit.heightLabel(fit.bfHeight), onDec: () => fit.bumpBfHeight(-fit.heightStep), onInc: () => fit.bumpBfHeight(fit.heightStep), onEdit: () => _editNumber(context, title: t.heightLabel, current: fit.toDisplayCm(fit.bfHeight), decimal: true, apply: (v) => fit.bumpBfHeight(fit.fromDisplayCm(v) - fit.bfHeight)))),
          const SizedBox(height: 10),
          ToolRow(label: t.bfNeckBelow, control: StepperControl(value: fit.cmLabel(fit.bfNeck), onDec: () => fit.bumpBfNeck(-fit.girthStep), onInc: () => fit.bumpBfNeck(fit.girthStep), onEdit: () => _editNumber(context, title: t.bfNeckBelow, current: fit.toDisplayCm(fit.bfNeck), decimal: true, apply: (v) => fit.bumpBfNeck(fit.fromDisplayCm(v) - fit.bfNeck)))),
          const SizedBox(height: 10),
          ToolRow(label: girth, control: StepperControl(value: fit.cmLabel(fit.bfWaist), onDec: () => fit.bumpBfWaist(-fit.girthStep), onInc: () => fit.bumpBfWaist(fit.girthStep), onEdit: () => _editNumber(context, title: girth, current: fit.toDisplayCm(fit.bfWaist), decimal: true, apply: (v) => fit.bumpBfWaist(fit.fromDisplayCm(v) - fit.bfWaist)))),
          if (!male) ...[
            const SizedBox(height: 10),
            ToolRow(label: t.bfHipWide, control: StepperControl(value: fit.cmLabel(fit.bfHip), onDec: () => fit.bumpBfHip(-fit.girthStep), onInc: () => fit.bumpBfHip(fit.girthStep), onEdit: () => _editNumber(context, title: t.bfHipWide, current: fit.toDisplayCm(fit.bfHip), decimal: true, apply: (v) => fit.bumpBfHip(fit.fromDisplayCm(v) - fit.bfHip)))),
          ],
        ];
      case 'plate':
        return [
          ToolRow(label: t.targetWeight, control: StepperControl(value: ltr('${fit.weightValue(fit.plateTarget)} ${fit.units}'), onDec: () => fit.bumpPlateTarget(-fit.fromDisplayWeight(fit.weightStep)), onInc: () => fit.bumpPlateTarget(fit.fromDisplayWeight(fit.weightStep)), onEdit: () => _editNumber(context, title: t.targetWeight, current: fit.toDisplayWeight(fit.plateTarget), decimal: true, apply: (v) => fit.bumpPlateTarget(fit.fromDisplayWeight(v) - fit.plateTarget)))),
          const SizedBox(height: 10),
          _barWeightCard(context, gc),
          const SizedBox(height: 10),
          _perSideCard(context, gc),
        ];
      case 'warmup':
        return [
          ToolRow(label: t.workingWeight, control: StepperControl(value: ltr('${fit.weightValue(fit.warmupTarget)} ${fit.units}'), onDec: () => fit.bumpWarmupTarget(-fit.fromDisplayWeight(fit.weightStep)), onInc: () => fit.bumpWarmupTarget(fit.fromDisplayWeight(fit.weightStep)), onEdit: () => _editNumber(context, title: t.workingWeight, current: fit.toDisplayWeight(fit.warmupTarget), decimal: true, apply: (v) => fit.bumpWarmupTarget(fit.fromDisplayWeight(v) - fit.warmupTarget)))),
          const SizedBox(height: 10),
          _warmupCard(context, gc),
        ];
      case 'rpe':
        final step = fit.fromDisplayWeight(fit.weightStep);
        return [
          _sectionLabel(gc, t.rpeYourSet),
          ToolRow(label: t.weightLifted, control: StepperControl(value: ltr('${fit.weightValue(fit.rpeWeight)} ${fit.units}'), onDec: () => fit.bumpRpeWeight(-step), onInc: () => fit.bumpRpeWeight(step), onEdit: () => _editNumber(context, title: t.weightLifted, current: fit.toDisplayWeight(fit.rpeWeight), decimal: true, apply: (v) => fit.bumpRpeWeight(fit.fromDisplayWeight(v) - fit.rpeWeight)))),
          ToolRow(label: t.repsPerformed, control: StepperControl(value: '${fit.rpeReps}', minWidth: 40, onDec: () => fit.bumpRpeReps(-1), onInc: () => fit.bumpRpeReps(1))),
          ToolRow(label: t.rpeEffortLabel, control: StepperControl(value: fmt(fit.rpeRpe), minWidth: 40, onDec: () => fit.bumpRpe(-0.5), onInc: () => fit.bumpRpe(0.5))),
          _sectionLabel(gc, t.rpeGoal),
          ToolRow(label: t.repsCol, control: StepperControl(value: '${fit.rpeTargetReps}', minWidth: 40, onDec: () => fit.bumpRpeTargetReps(-1), onInc: () => fit.bumpRpeTargetReps(1))),
          ToolRow(label: t.rpeEffortLabel, control: StepperControl(value: fmt(fit.rpeTargetRpe), minWidth: 40, onDec: () => fit.bumpRpeTarget(-0.5), onInc: () => fit.bumpRpeTarget(0.5))),
          _note(gc, '${t.rpeOneRmLine(fit.weightLabel(fit.rpeOneRm))}\n${t.rpeExplain}'),
        ];
      case 'dots':
      case 'wilks':
        final step = fit.fromDisplayWeight(fit.weightStep);
        Widget lift(String label, double kg, void Function(double) bump) => ToolRow(
              label: label,
              control: StepperControl(
                value: ltr('${fit.weightValue(kg)} ${fit.units}'),
                onDec: () => bump(-step),
                onInc: () => bump(step),
                onEdit: () => _editNumber(context, title: label, current: fit.toDisplayWeight(kg), decimal: true, apply: (v) => bump(fit.fromDisplayWeight(v) - kg)),
              ),
            );
        return [
          ToolRow(
            label: t.sexLabel,
            control: SegToggle([
              SegOption(t.male, fit.dotsSex == 'male', () => fit.setDotsSex('male')),
              SegOption(t.female, fit.dotsSex == 'female', () => fit.setDotsSex('female')),
            ]),
          ),
          lift(t.bodyweight, fit.dotsBody, fit.bumpDotsBody),
          _sectionLabel(gc, t.dotsBestLifts),
          lift(t.dotsSquat, fit.dotsSquat, fit.bumpDotsSquat),
          lift(t.dotsBench, fit.dotsBench, fit.bumpDotsBench),
          lift(t.dotsDeadlift, fit.dotsDeadlift, fit.bumpDotsDeadlift),
          _note(gc, '${t.dotsTotalLine(fit.weightLabel(fit.dotsTotal))}\n${id == 'wilks' ? t.wilksExplain : t.dotsExplain}'),
        ];
      case 'ffmi':
        return [
          ToolRow(
            label: t.sexLabel,
            control: SegToggle([
              SegOption(t.male, fit.ffmiSex == 'male', () => fit.setFfmiSex('male')),
              SegOption(t.female, fit.ffmiSex == 'female', () => fit.setFfmiSex('female')),
            ]),
          ),
          ToolRow(label: t.heightLabel, control: StepperControl(value: fit.heightLabel(fit.ffmiHeight), onDec: () => fit.bumpFfmiHeight(-fit.heightStep), onInc: () => fit.bumpFfmiHeight(fit.heightStep), onEdit: () => _editNumber(context, title: t.heightLabel, current: fit.toDisplayCm(fit.ffmiHeight), decimal: true, apply: (v) => fit.bumpFfmiHeight(fit.fromDisplayCm(v) - fit.ffmiHeight)))),
          ToolRow(label: t.weightLabel, control: StepperControl(value: ltr('${fit.weightValue(fit.ffmiWeight)} ${fit.units}'), onDec: () => fit.bumpFfmiWeight(-fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onInc: () => fit.bumpFfmiWeight(fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onEdit: () => _editNumber(context, title: t.weightLabel, current: fit.toDisplayWeight(fit.ffmiWeight), decimal: true, apply: (v) => _weightOr(context, v, (kg) => fit.bumpFfmiWeight(kg - fit.ffmiWeight))))),
          ToolRow(label: t.ffmiBodyFat, control: StepperControl(value: '${fmt(fit.ffmiBf)}%', minWidth: 52, onDec: () => fit.bumpFfmiBf(-0.5), onInc: () => fit.bumpFfmiBf(0.5), onEdit: () => _editNumber(context, title: t.ffmiBodyFat, current: fit.ffmiBf, decimal: true, apply: (v) => fit.bumpFfmiBf(v - fit.ffmiBf)))),
          _note(gc, '${t.ffmiLeanLine(fit.weightLabel(fit.ffmiLean))}\n${t.ffmiExplain}'),
        ];
      case 'protein':
        return [
          if (!fit.foodRules.minor) ToolRow(
            label: t.proteinGoalLabel,
            control: SegToggle([
              SegOption(t.paceLose, fit.protGoal == 'lose', () => fit.setProtGoal('lose')),
              SegOption(t.paceHold, fit.protGoal == 'hold', () => fit.setProtGoal('hold')),
              SegOption(t.paceGain, fit.protGoal == 'gain', () => fit.setProtGoal('gain')),
            ]),
          ),
          ToolRow(label: t.weightLabel, control: StepperControl(value: ltr('${fit.weightValue(fit.protWeight)} ${fit.units}'), onDec: () => fit.bumpProtWeight(-fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onInc: () => fit.bumpProtWeight(fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onEdit: () => _editNumber(context, title: t.weightLabel, current: fit.toDisplayWeight(fit.protWeight), decimal: true, apply: (v) => _weightOr(context, v, (kg) => fit.bumpProtWeight(kg - fit.protWeight))))),
          _note(gc, t.protToolWhy(decimalText(fit.protPerKg.toStringAsFixed(1)))),
        ];
      case 'water':
        return [
          ToolRow(label: t.weightLabel, control: StepperControl(value: ltr('${fit.weightValue(fit.waterWeight)} ${fit.units}'), onDec: () => fit.bumpWaterWeight(-fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onInc: () => fit.bumpWaterWeight(fit.fromDisplayWeight(fit.isLb ? 1 : 0.5)), onEdit: () => _editNumber(context, title: t.weightLabel, current: fit.toDisplayWeight(fit.waterWeight), decimal: true, apply: (v) => _weightOr(context, v, (kg) => fit.bumpWaterWeight(kg - fit.waterWeight))))),
          ToolRow(label: t.waterTrainingLabel, control: StepperControl(value: ltr('${fit.waterMinutes} min'), minWidth: 64, onDec: () => fit.bumpWaterMinutes(-15), onInc: () => fit.bumpWaterMinutes(15), onEdit: () => _editNumber(context, title: t.waterTrainingLabel, current: fit.waterMinutes.toDouble(), decimal: false, apply: (v) => fit.bumpWaterMinutes(v.round() - fit.waterMinutes)))),
          _note(gc, t.waterExplain),
        ];
      default:
        return const [];
    }
  }

  Widget _sectionLabel(GymColors gc, String label) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
        child: Text(label.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  Widget _note(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 0),
        child: Text(text, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.5)),
      );

  Future<void> _editNumber(
    BuildContext context, {
    required String title,
    required double current,
    required bool decimal,
    required void Function(double) apply,
  }) async {
    final parsed = await askNumber(context, title: title, initial: fmt(current), decimal: decimal);
    if (parsed != null) apply(parsed);
  }

  Widget _activityCard(GymColors gc) {
    Widget pill(String label, double v) {
      final active = fit.calActivity == v;
      return Pill(
        label: label,
        bg: active ? gc.ember : gc.bgRaised2,
        fg: active ? gc.onEmber : gc.textSecondary,
        onTap: () => fit.setCalActivity(v),
        hPad: 12,
        vPad: 7,
        fontSize: 12,
      );
    }

    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.activityLevel, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 10),
          Wrap(spacing: 6, runSpacing: 6, children: [
            pill(t.activityName('Sedentary'), 1.2),
            pill(t.activityName('Light'), 1.375),
            pill(t.activityName('Moderate'), 1.55),
            pill(t.activityName('Active'), 1.725),
          ]),
          ActivityGuide(value: fit.calActivity, onPick: fit.setCalActivity),
        ],
      ),
    );
  }

  Widget _macros(GymColors gc) {
    final macros = fit.calMacros;
    Widget card(String label, String value) => Expanded(
          child: SoftCard(
            radius: 16,
            borderColor: Colors.transparent,
            padding: const EdgeInsets.all(12),
            child: Column(children: [
              Text(label, style: AppTheme.f(10, weight: FontWeight.w600, color: gc.textSecondary)),
              const SizedBox(height: 4),
              Text(value, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
            ]),
          ),
        );
    return Row(children: [
      card(t.macroProtein, '${macros.protein} g'),
      const SizedBox(width: 10),
      card(t.macroCarbs, '${macros.carbs} g'),
      const SizedBox(width: 10),
      card(t.macroFat, '${macros.fat} g'),
    ]);
  }

  Widget _barWeightCard(BuildContext context, GymColors gc) {
    final current = fit.plateBarDisplay;
    final bars = fit.barOptions;
    final own = !bars.contains(current);
    Widget opt(String label, bool active, VoidCallback onTap, {bool edit = false}) {
      final style = AppTheme.f(13, weight: FontWeight.w600, color: active ? gc.onEmber : gc.textSecondary);
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(8),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: active ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(10)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: style)),
              if (edit) ...[
                const SizedBox(width: 4),
                Icon(PhosphorIconsBold.pencilSimple, size: 11, color: style.color),
              ],
            ]),
          ),
        ),
      );
    }

    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.barWeight, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 10),
          Row(children: [
            for (final v in bars) ...[
              opt('${fmt(v)} ${fit.units}', current == v, () => fit.setPlateBar(v)),
              const SizedBox(width: 8),
            ],
            opt(own ? ltr('${fmt(current)} ${fit.units}') : t.custom, own,
                () => _editNumber(context, title: t.barWeight, current: current, decimal: true, apply: fit.setPlateBar),
                edit: own),
          ]),
        ],
      ),
    );
  }

  Widget _plateSource(BuildContext context, GymColors gc) {
    final place = fit.activePlace;
    final own = place != null && place.plates.isNotEmpty;
    return Pressable(
      scale: 0.98,
      onTap: () => place == null ? fit.goPlaces() : showPlatesSheet(context, place),
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(children: [
          Icon(PhosphorIconsRegular.circlesThree, size: 16, color: gc.textTertiary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(own ? t.platesFrom(place.name) : t.platesStandard,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
          ),
          Text(own ? t.editEntry : t.platesSetYours, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.accent)),
          const SizedBox(width: 4),
          Icon(PhosphorIconsRegular.caretRight, size: 13, color: gc.accent),
        ]),
      ),
    );
  }

  Widget _perSideCard(BuildContext context, GymColors gc) {
    final rows = fit.plateBreakdown;
    final target = fit.toDisplayWeight(fit.plateTarget);
    final loadable = fit.closestTotal(target, fit.plateBarDisplay);
    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(t.perSide, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 10),
          if (rows.isEmpty)
            Text(t.justTheBar, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary))
          else
            for (final p in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${fmt(p.weight)} ${fit.units}', style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                    Text(t.perSideCount(p.count), style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                  ],
                ),
              ),
          if ((loadable - target).abs() > 0.01 && target > fit.plateBarDisplay)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(t.plateAchievable('${fmt(loadable)} ${fit.units}'),
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.brass)),
            ),
          _plateSource(context, gc),
        ],
      ),
    );
  }

  Widget _rmPctCard(BuildContext context, GymColors gc) {
    final weight = fit.rmAtPct;
    final bar = fit.defaultBar;
    final plates = weight > bar ? fit.platesPerSide(weight, bar) : const <({double weight, int count})>[];
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: weight > bar ? () => showPlateSheet(context, weight) : null,
      child: SoftCard(
        radius: 16,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.rmAtPercent('${fit.rmPct}%'),
                      style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                  if (plates.isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Text(plates.map((p) => p.count == 1 ? fmt(p.weight) : '${fmt(p.weight)}×${p.count}').join(' · '),
                        style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text('${fmt(weight)} ${fit.units}', style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
          ],
        ),
      ),
    );
  }

  Widget _warmupCard(BuildContext context, GymColors gc) {
    final sets = fit.warmupSets;
    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
      child: Column(
        children: [
          for (int i = 0; i < sets.length; i++)
            Pressable(
              scale: 0.98,
              onTap: () => _editRampStep(context, i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  border: i < sets.length - 1 ? Border(bottom: BorderSide(color: gc.border.withValues(alpha: 0.6))) : null,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Row(children: [
                        Flexible(
                          child: Text('${sets[i].pct} · ${t.repCount(sets[i].reps)}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                        ),
                        const SizedBox(width: 6),
                        Icon(PhosphorIconsRegular.pencilSimple, size: 12, color: gc.textTertiary),
                      ]),
                    ),
                    const SizedBox(width: 10),
                    Text('${fmt(sets[i].weight)} ${fit.units}', style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                  ],
                ),
              ),
            ),
          if (fit.warmupRamp.length < 6 && fit.warmupRamp.last.$1 < 95)
            Pressable(
              scale: 0.98,
              onTap: fit.addRampStep,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(children: [
                  Icon(PhosphorIconsBold.plus, size: 12, color: gc.accent),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(t.rampAdd,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent)),
                  ),
                ]),
              ),
            ),
          const SizedBox(height: 6),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(PhosphorIconsRegular.flame, size: 15, color: gc.textTertiary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(t.rampUsed,
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary, height: 1.3)),
            ),
          ]),
        ],
      ),
    );
  }

  void _editRampStep(BuildContext context, int i) {
    showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AnimatedBuilder(
        animation: fit,
        builder: (sheet, _) {
          if (i >= fit.warmupRamp.length) return const SizedBox.shrink();
          final step = fit.warmupRamp[i];
          return AppSheet(children: [
            SheetTitle(t.rampStep(i + 1)),
            const SizedBox(height: 16),
            ToolRow(
                label: t.rampPct,
                control: StepperControl(
                    value: '${step.$1} %',
                    onDec: () => fit.setRampStep(i, pct: step.$1 - 5),
                    onInc: () => fit.setRampStep(i, pct: step.$1 + 5))),
            const SizedBox(height: 10),
            ToolRow(
                label: t.rampReps,
                control: StepperControl(
                    value: '${step.$2}',
                    onDec: () => fit.setRampStep(i, reps: step.$2 - 1),
                    onInc: () => fit.setRampStep(i, reps: step.$2 + 1))),
            if (fit.warmupRamp.length > 1) ...[
              const SizedBox(height: 16),
              GhostButton(
                label: t.rampRemove,
                icon: PhosphorIconsRegular.trash,
                onTap: () {
                  Navigator.of(sheet).pop();
                  fit.removeRampStep(i);
                },
              ),
            ],
            if (fit.customRamp) ...[
              const SizedBox(height: 10),
              GhostButton(
                label: t.rampReset,
                icon: PhosphorIconsRegular.arrowCounterClockwise,
                onTap: () {
                  Navigator.of(sheet).pop();
                  fit.resetRamp();
                },
              ),
            ],
          ]);
        },
      ),
    );
  }
}

void showPlateSheet(BuildContext context, double displayTarget, {double? startBar}) {
  final gc = context.gc;
  final target = fit.shownTarget(displayTarget);
  var bar = startBar ?? fit.defaultBar;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) {
        final loadable = fit.closestTotal(target, bar);
        final rows = fit.platesPerSide(loadable, bar);
        return Container(
          padding: sheetPad(sheet),
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.88),
          decoration: sheetDecoration(gc),
          child: SheetScroll(
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 16),
              SheetTitle(t.toolTitle('plate')),
              const SizedBox(height: 4),
              Text('${fmt(target)} ${fit.units}',
                  textAlign: TextAlign.center,
                  style: AppTheme.f(30, weight: FontWeight.w700, color: gc.ember)),
              const SizedBox(height: 18),
              Text(t.barWeight,
                  style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
              const SizedBox(height: 8),
              _barRow(sheet, [
                for (final option in fit.barOptions)
                  _sheetBarChip(gc, ltr('${fmt(option)} ${fit.units}'), bar == option, () => setSheet(() => bar = option)),
                _sheetBarChip(
                    gc,
                    fit.barOptions.contains(bar) ? t.custom : ltr('${fmt(bar)} ${fit.units}'),
                    !fit.barOptions.contains(bar), () async {
                  final v = await askNumber(sheet, title: t.barWeight, initial: fmt(bar), decimal: true);
                  if (v != null && v >= 0) setSheet(() => bar = v);
                }),
              ]),
              const SizedBox(height: 18),
              Text(t.perSide,
                  style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.5)),
              const SizedBox(height: 10),
              if (rows.isEmpty)
                Text(t.justTheBar, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary))
              else
                for (final p in rows)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${fmt(p.weight)} ${fit.units}',
                            style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text)),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(t.perSideCount(p.count),
                              textAlign: TextAlign.end, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                        ),
                      ],
                    ),
                  ),
              if ((loadable - target).abs() > 0.01 && target > bar) ...[
                const SizedBox(height: 2),
                Text(t.plateAchievable('${fmt(loadable)} ${fit.units}'),
                    style: AppTheme.f(12, weight: FontWeight.w500, color: gc.brass)),
              ],
              const SizedBox(height: 18),
              PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
            ],
          )),
        );
      },
    ),
  );
}

Widget _barRow(BuildContext context, List<Widget> chips) {
  final each = MediaQuery.textScalerOf(context).scale(10) >= 13 ? 2 : chips.length;
  return Column(children: [
    for (var i = 0; i < chips.length; i += each) ...[
      if (i > 0) const SizedBox(height: 8),
      Row(children: [
        for (final (k, chip) in chips.skip(i).take(each).indexed) ...[if (k > 0) const SizedBox(width: 8), chip],
      ]),
    ],
  ]);
}

Widget _sheetBarChip(GymColors gc, String label, bool active, VoidCallback onTap) => Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? gc.ember : gc.bgRaised2,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(13, weight: FontWeight.w600, color: active ? gc.onEmber : gc.textSecondary)),
        ),
      ),
    );
