import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/energy_plan.dart';
import '../models/sanity.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/weight_check.dart';
import '../widgets/body_rulers.dart';
import '../widgets/plan_parts.dart';
import '../widgets/ruler_picker.dart';
import '../widgets/ui_kit.dart';

enum _Fact { sex, age, height, weight }

enum PlanStep { goal, you, move, train, years, target, style, health, result }

class PlanSteps extends StatefulWidget {
  const PlanSteps({super.key, required this.onDone, required this.onLeave});

  final VoidCallback onDone;
  final VoidCallback onLeave;

  @override
  State<PlanSteps> createState() => _PlanStepsState();
}

class _PlanStepsState extends State<PlanSteps> {
  final _scroll = ScrollController();
  PlanStep _step = PlanStep.goal;
  static bool get _growing => fit.foodRules.minor;

  static PlanGoal? _allowed(PlanGoal? g) => _growing && (g == PlanGoal.lose || g == PlanGoal.recomp) ? null : g;

  PlanGoal? _goal = _allowed(fit.energyPlan?.goal);
  DayMove? _move = fit.energyPlan?.move;
  late int _train = fit.planInput().sessions;
  late LiftYears _years = fit.planInput().years;
  EatStyle? _style = fit.energyPlan?.style;
  late double _kg = fit.nutritionWeightKg;
  late double? _fat = fit.knownBodyFat;
  double? _target = fit.weightGoalKg > 0 ? fit.weightGoalKg : null;
  late final Set<HealthFact> _facts = {...?fit.planSafety?.facts};
  late bool? _said = fit.planSafety?.said;
  PlanPace? _pace;
  int? _kcal;
  int? _protein;
  int? _fatGrams;
  bool? _hide;
  final Set<_Fact> _open = {for (final f in _Fact.values) if (fit.lacks(f.name)) f};
  bool _asking = !fit.bodyKnown;

  void _given(_Fact fact) {
    if (!mounted) return;
    _open.remove(fact);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    fit.planBack = _back;
    _resume();
  }

  @override
  void dispose() {
    if (fit.planBack == _back) fit.planBack = null;
    _scroll.dispose();
    super.dispose();
  }

  bool get _asksTarget {
    if (_goal == PlanGoal.recomp || _goal == PlanGoal.healthy) return false;
    return fit.profile.age >= EnergyInput.adultAge;
  }

  List<PlanStep> get _steps => [
        PlanStep.goal,
        PlanStep.you,
        PlanStep.move,
        PlanStep.train,
        if (_goal == PlanGoal.muscle || _goal == PlanGoal.recomp) PlanStep.years,
        if (_asksTarget) PlanStep.target,
        PlanStep.style,
        PlanStep.health,
        PlanStep.result,
      ];

  double get _lowest => EnergyInput.lowestTarget(fit.profile.heightCm);

  bool get _noRoom => _goal == PlanGoal.lose && _kg - _lowest < 0.5;

  double? get _fitTarget {
    final v = _target;
    if (v == null || !_asksTarget) return null;
    if (_goal == PlanGoal.lose) return v < _kg - 0.01 && v >= _lowest - 0.01 ? v : null;
    return v > _kg + 0.01 ? v : null;
  }

  EnergyInput get _input => fit.planInput(
        goal: _goal ?? PlanGoal.healthy,
        weightKg: _kg,
        bodyFat: _fat,
        useKnownFat: false,
        move: _move ?? DayMove.sitting,
        sessions: _train,
        years: _years,
        targetKg: _fitTarget,
        style: _style ?? EatStyle.anything,
        safety: _said ?? false
            ? PlanSafety({..._facts}..removeWhere((f) => f == HealthFact.pregnant && fit.profile.sex == 'male'))
            : const PlanSafety.unsaid(),
      );

  bool _back() {
    final i = _steps.indexOf(_step);
    if (i <= 0) {
      if (fit.energyPlan == null) return false;
      fit.keepPlanDraft(null);
      widget.onLeave();
      return true;
    }
    _show(_steps[i - 1]);
    return true;
  }

  void _resume() {
    final d = fit.planDraft;
    if (d == null || d.goal == null) return;
    _goal = _allowed(d.goal);
    if (_goal == null) return;
    _move = d.move ?? _move;
    _train = d.train;
    _years = d.years;
    _style = d.style ?? _style;
    _target = d.target ?? _target;
    for (final step in _steps) {
      _step = step;
      if (step.name == d.step || step == PlanStep.health || !_ready) return;
    }
  }

  void _show(PlanStep step) {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() => _step = step);
    fit.keepPlanDraft(PlanDraft(
      step: step.name,
      at: DateTime.now(),
      goal: _goal,
      move: _move,
      train: _train,
      years: _years,
      style: _style,
      target: _target,
    ));
  }

  bool get _ready => switch (_step) {
        PlanStep.goal => _goal != null,
        PlanStep.you => _open.isEmpty,
        PlanStep.move => _move != null,
        PlanStep.style => _style != null,
        PlanStep.health => _said != null,
        _ => true,
      };

  void _next() {
    if (!_ready) return;
    HapticFeedback.selectionClick();
    if (_step == PlanStep.result) return _use();
    if (_step == PlanStep.you) {
      _asking = false;
      fit.confirmBody(_kg);
    }
    final next = _steps[_steps.indexOf(_step) + 1];
    if (next == PlanStep.result) _resetNumbers();
    _show(next);
  }

  void _resetNumbers() {
    _pace = null;
    _kcal = null;
    _protein = null;
    _fatGrams = null;
  }

  void _use() {
    final input = _input;
    fit.planDraft = null;
    fit.useEnergyPlan(input,
        option: input.habitsOnly ? null : _chosen(input),
        hideNumbers: input.habitsOnly && (_hide ?? input.safety.has(HealthFact.eating)));
    widget.onDone();
  }

  PlanOption _chosen(EnergyInput input) {
    final options = input.options;
    final want = _pace ?? input.recommended;
    final base = options.where((o) => o.pace == want).firstOrNull ?? options.first;
    if (_kcal == null && _protein == null && _fatGrams == null) return base;
    return input.optionAt(base.pace, _kcal ?? base.kcal, protein: _protein, fat: _fatGrams);
  }

  void _pick(VoidCallback set) {
    HapticFeedback.selectionClick();
    setState(set);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final steps = _steps;
    final at = steps.indexOf(_step);
    final still = MediaQuery.disableAnimationsOf(context);
    final (title, why) = _head();
    return SafeArea(
      bottom: false,
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(children: [
            ScreenHeader(
              title: t.epTitle,
              subtitle: _step == PlanStep.result ? null : t.epStep(at + 1, steps.length - 1),
              onBack: () => _back() ? null : fit.popRoute(),
            ),
            const SizedBox(height: 14),
            ExcludeSemantics(
              child: Row(children: [
                for (var i = 0; i < steps.length - 1; i++)
                  Expanded(
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: still ? 0 : 280),
                      curve: Curves.easeOutCubic,
                      height: 3,
                      margin: EdgeInsetsDirectional.only(end: i == steps.length - 2 ? 0 : 6),
                      decoration: BoxDecoration(
                          color: i <= at ? gc.accent : gc.bgRaised2, borderRadius: BorderRadius.circular(3)),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 8),
          ]),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: _scroll,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: AnimatedSwitcher(
              duration: Duration(milliseconds: still ? 0 : 220),
              layoutBuilder: (now, _) => now ?? const SizedBox.shrink(),
              child: Column(
                key: ValueKey(_step),
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    header: true,
                    child: Text(title, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.15)),
                  ),
                  if (why.isNotEmpty) ...[const SizedBox(height: 8), Text(why, style: planBody(gc))],
                  const SizedBox(height: 20),
                  ..._page(gc),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
          child: Semantics(
            button: true,
            enabled: _ready,
            child: PrimaryButton(
              label: !_ready
                  ? (_step == PlanStep.you ? t.epFillIn : t.epPickOne)
                  : switch (_step) {
                      PlanStep.result => t.epUse,
                      PlanStep.health => t.epSeePlan,
                      _ => t.epNext,
                    },
              bg: _ready ? null : gc.bgRaised2,
              fg: _ready ? null : gc.textSecondary,
              onTap: _ready ? _next : null,
            ),
          ),
        ),
      ]),
    );
  }

  (String, String) _head() => switch (_step) {
        PlanStep.goal => (t.epGoalQ, t.epGoalWhy),
        PlanStep.you => (_asking ? t.epYouNew : t.epYouQ, t.epYouWhy),
        PlanStep.move => (t.epMoveQ, t.epMoveWhy),
        PlanStep.train => (t.epTrainQ, fit.trainingFromLog ? t.epTrainLog : t.epTrainWhy),
        PlanStep.years => (t.epYearsQ, t.epYearsWhy),
        PlanStep.target => (t.epTargetQ, t.epTargetWhy),
        PlanStep.style => (t.epStyleQ, t.epStyleWhy),
        PlanStep.health => (t.epHealthQ, t.epHealthWhy),
        PlanStep.result => (t.epResultQ, ''),
      };

  List<Widget> _page(GymColors gc) => switch (_step) {
        PlanStep.goal => [
            _choices([
              for (final (g, icon, hint) in [
                if (!_growing) (PlanGoal.lose, PhosphorIconsRegular.trendDown, t.epGoalLoseHint),
                (PlanGoal.muscle, PhosphorIconsRegular.barbell, t.epGoalMuscleHint),
                (PlanGoal.gain, PhosphorIconsRegular.trendUp, t.epGoalGainHint),
                if (!_growing) (PlanGoal.recomp, PhosphorIconsRegular.arrowsClockwise, t.epGoalRecompHint),
                (PlanGoal.healthy, PhosphorIconsRegular.heart, t.epGoalHealthyHint),
              ])
                OptionItem(planGoalName(g),
                    icon: icon, detail: hint, selected: _goal == g, onTap: () => _pick(() => _goal = g)),
            ]),
          ],
        PlanStep.you => _you(gc),
        PlanStep.move => [
            _choices([
              for (final (m, icon, name, hint) in [
                (DayMove.sitting, PhosphorIconsRegular.desktop, t.epMoveSitting, t.epMoveSittingHint),
                (DayMove.light, PhosphorIconsRegular.personSimpleWalk, t.epMoveLight, t.epMoveLightHint),
                (DayMove.feet, PhosphorIconsRegular.storefront, t.epMoveFeet, t.epMoveFeetHint),
                (DayMove.heavy, PhosphorIconsRegular.hammer, t.epMoveHeavy, t.epMoveHeavyHint),
              ])
                OptionItem(name, icon: icon, detail: hint, selected: _move == m, onTap: () => _pick(() => _move = m)),
            ]),
          ],
        PlanStep.train => _training(gc),
        PlanStep.years => [
            _choices([
              for (final (y, name) in [
                (LiftYears.fresh, t.epYearsFresh),
                (LiftYears.some, t.epYearsSome),
                (LiftYears.long, t.epYearsLong),
              ])
                OptionItem(name, selected: _years == y, onTap: () => _pick(() => _years = y)),
            ]),
          ],
        PlanStep.target => _targetPage(gc),
        PlanStep.style => [
            _choices([
              for (final s in EatStyle.values)
                OptionItem(eatStyleName(s), selected: _style == s, onTap: () => _pick(() => _style = s)),
            ]),
          ],
        PlanStep.health => _health(gc),
        PlanStep.result => _result(gc),
      };

  Widget _choices(List<OptionItem> items) => OptionGroup(items);

  Widget _line(GymColors gc, String label, String value, VoidCallback onTap) => Semantics(
        button: true,
        label: label,
        value: value,
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(children: [
                Expanded(child: Text(label, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text))),
                const SizedBox(width: 12),
                Text(value, style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(width: 8),
                Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
              ]),
            ),
          ),
        ),
      );

  Widget _lines(GymColors gc, List<Widget> rows) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
        child: Column(children: [
          for (final (i, r) in rows.indexed) ...[
            if (i > 0)
              Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: gc.border.withValues(alpha: 0.6)),
            r,
          ],
        ]),
      );

  Future<double?> _askKg(String title, double kg, {double? low}) async {
    final step = fit.isLb ? 1.0 : 0.5;
    double grid(double v, {bool up = false}) => (up ? (v / step - 1e-6).ceil() : (v / step).round()) * step;
    final v = await askRuler(context,
        title: title,
        value: grid(fit.toDisplayWeight(kg)),
        min: low == null ? (fit.isLb ? 55 : kMinBodyKg) : grid(fit.toDisplayWeight(low), up: true),
        max: fit.isLb ? 772 : kMaxBodyKg,
        step: step,
        unit: fit.units,
        hint: low == null ? null : t.epTargetLow(fit.weightLabel(low)));
    if (v == null) return null;
    final picked = fit.fromDisplayWeight(v);
    return low == null && mounted ? checkedWeight(context, picked) : picked;
  }

  List<Widget> _you(GymColors gc) {
    final p = fit.profile;
    final sexGiven = !_open.contains(_Fact.sex);
    void sex(String v) {
      fit.updateProfile(sex: v);
      _given(_Fact.sex);
    }

    String shown(_Fact fact, String value) => _open.contains(fact) ? t.addTitle : value;

    return [
      _lines(gc, [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(children: [
              Expanded(
                  child:
                      Text(sentenceCase(t.sexLabel), style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text))),
              const SizedBox(width: 12),
              Flexible(
                flex: 3,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: SegToggle([
                    SegOption(t.male, sexGiven && p.sex == 'male', () => sex('male')),
                    SegOption(t.female, sexGiven && p.sex == 'female', () => sex('female')),
                  ]),
                ),
              ),
            ]),
          ),
        ),
        _line(gc, sentenceCase(t.ageLabel), shown(_Fact.age, '${p.age}'), () async {
          if (await editAge(context)) _given(_Fact.age);
        }),
        _line(gc, sentenceCase(t.heightLabel), shown(_Fact.height, fit.heightLabel(p.heightCm)), () async {
          if (await editHeight(context)) _given(_Fact.height);
        }),
        _line(gc, sentenceCase(t.weightLabel), shown(_Fact.weight, fit.weightLabel(_kg)), () async {
          final v = await _askKg(t.weightLabel, _kg);
          if (v == null || !mounted) return;
          _kg = v;
          _given(_Fact.weight);
        }),
        _line(gc, t.epBodyFat, _fat == null ? t.epBodyFatNone : '${fmt(_fat!)} %', () async {
          final v = await askRuler(context,
              title: t.epBodyFat,
              value: _fat ?? 25,
              min: 3,
              max: 60,
              step: 0.5,
              unit: '%',
              hint: t.epBodyFatHint,
              clearLabel: t.epBodyFatClear);
          if (v != null && mounted) setState(() => _fat = v == rulerCleared ? null : v);
        }),
      ]),
    ];
  }

  List<Widget> _training(GymColors gc) => [
        Center(
          child: Semantics(
            liveRegion: true,
            child: Text(t.epTrainTimes(_train),
                textAlign: TextAlign.center, style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text)),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 10, children: [
          for (var n = 0; n <= 7; n++)
            Semantics(
              button: true,
              selected: n == _train,
              label: t.epTrainTimes(n),
              excludeSemantics: true,
              child: Pressable(
                scale: 0.94,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _train = n);
                },
                child: Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: n == _train ? gc.ember : gc.bgRaised2, shape: BoxShape.circle),
                  child: Text('$n',
                      style: AppTheme.f(18, weight: FontWeight.w800, color: n == _train ? gc.onEmber : gc.text)),
                ),
              ),
            ),
        ]),
      ];

  List<Widget> _targetPage(GymColors gc) {
    if (_noRoom) return [PlanNotes([t.epTargetNoRoom])];
    final target = _fitTarget;
    final lose = _goal == PlanGoal.lose;
    Future<void> ask() async {
      final from = target ?? (lose ? (_kg * 0.95 < _lowest ? _lowest : _kg * 0.95) : _kg * 1.05);
      final v = await _askKg(t.epTargetPick, from, low: lose ? _lowest : null);
      if (v != null && mounted) setState(() => _target = v);
    }

    return [
      _choices([
        OptionItem(t.epTargetNone, selected: target == null, onTap: () => setState(() => _target = null)),
        OptionItem(target == null ? t.epTargetPick : fit.weightLabel(target),
            icon: PhosphorIconsRegular.target, selected: target != null, onTap: ask),
      ]),
      if (lose) ...[
        const SizedBox(height: 12),
        Text(t.epTargetLow(fit.weightLabel(_lowest)), style: planBody(gc, size: 12.5)),
      ],
    ];
  }

  List<Widget> _health(GymColors gc) {
    void toggle(HealthFact f) => setState(() {
          HapticFeedback.selectionClick();
          _said = true;
          if (!_facts.remove(f)) _facts.add(f);
          if (_facts.isEmpty) _said = null;
        });
    void only(bool said) => setState(() {
          HapticFeedback.selectionClick();
          _facts.clear();
          _said = said;
        });
    return [
      _choices([
        for (final (f, name) in [
          if (fit.profile.sex == 'female') (HealthFact.pregnant, t.epFactPregnant),
          (HealthFact.eating, t.epFactEating),
          (HealthFact.diabetes, t.epFactDiabetes),
          (HealthFact.kidney, t.epFactKidney),
          (HealthFact.heart, t.epFactHeart),
          (HealthFact.pressure, t.epFactPressure),
        ])
          OptionItem(name, selected: _facts.contains(f), onTap: () => toggle(f)),
      ]),
      const SizedBox(height: 14),
      _choices([
        OptionItem(t.epFactNone, selected: _said == true && _facts.isEmpty, onTap: () => only(true)),
        OptionItem(t.epFactUnsaid, selected: _said == false, onTap: () => only(false)),
      ]),
    ];
  }

  List<Widget> _result(GymColors gc) {
    final input = _input;
    final notes = [for (final n in input.notes) planNoteText(n, input)];
    if (input.habitsOnly) {
      final hide = _hide ?? input.safety.has(HealthFact.eating);
      return [
        PlanNotes(notes),
        const SizedBox(height: 12),
        const PlanHabits(),
        const SizedBox(height: 12),
        Semantics(
          toggled: hide,
          child: Pressable(
            scale: 0.98,
            onTap: () => setState(() => _hide = !hide),
            child: PlanCard(children: [
              Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.epHideNumbers, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                    const SizedBox(height: 3),
                    Text(t.epHideNumbersHint, style: planBody(gc, size: 12.5)),
                  ]),
                ),
                const SizedBox(width: 12),
                TinySwitch(on: hide),
              ]),
            ]),
          ),
        ),
      ];
    }
    final options = input.options;
    final best = input.recommended;
    final chosen = _chosen(input);
    final rest = input.resting;
    return [
      Text(t.epUses(planEnergy((input.maintenance / 10).round() * 10)),
          style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.35)),
      const SizedBox(height: 6),
      Text(
          [
            t.epUsesHow(planEnergy(rest.round()), planEnergy((rest * (input.move.factor - 1)).round()),
                planEnergy(input.trainingPerDay.round())),
            if (input.usesBodyFat) t.epUsesFat,
          ].join(' '),
          style: planBody(gc, size: 12.5)),
      const SizedBox(height: 18),
      if (notes.isNotEmpty) ...[PlanNotes(notes), const SizedBox(height: 14)],
      for (final o in options)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _optionTile(gc, input, o, o.pace == chosen.pace, options.length > 1 && o.pace == best),
        ),
      const SizedBox(height: 2),
      Text(_whyBest(input, best), style: planBody(gc)),
      const SizedBox(height: 20),
      _numbers(gc, input, chosen),
      const SizedBox(height: 14),
      if (fit.addBurned || fit.restGoals != null) ...[
        PlanNotes([if (fit.addBurned) t.epBurnedOff, if (fit.restGoals != null) t.epRestOff]),
        const SizedBox(height: 14),
      ],
      Text(t.epEstimate, style: planBody(gc, size: 12.5)),
    ];
  }

  String _whyBest(EnergyInput input, PlanPace best) => switch (input.safeGoal) {
        PlanGoal.healthy => t.epWhyBestHold,
        PlanGoal.recomp => best == PlanPace.gentle ? t.epWhyBestHold : t.epWhyBestRecomp,
        PlanGoal.lose => best == PlanPace.gentle ? t.epWhyBestGentle : t.epWhyBestLose,
        _ => best == PlanPace.gentle ? t.epWhyBestGentle : t.epWhyBestGain,
      };

  Widget _optionTile(GymColors gc, EnergyInput input, PlanOption o, bool on, bool best) {
    final hold = input.safeGoal == PlanGoal.healthy;
    final reach = planReach(input.safeTarget, o.weeks);
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        scale: 0.98,
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() {
            _resetNumbers();
            _pace = o.pace;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? gc.ember : gc.border, width: 1.6),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(spacing: 10, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
              Text(hold ? t.epHold : planPaceName(o.pace),
                  style: AppTheme.f(16, weight: FontWeight.w800, color: on ? gc.ember : gc.text)),
              if (best)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                  decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(8)),
                  child: Text(t.epBest, style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.accent)),
                ),
            ]),
            const SizedBox(height: 6),
            Text(t.epPerDay(planEnergy(o.kcal)), style: AppTheme.f(20, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 4),
            Text(planWeekly(o.weeklyKg), style: planBody(gc)),
            if (reach != null) Text(reach, style: planBody(gc)),
          ]),
        ),
      ),
    );
  }

  Widget _numbers(GymColors gc, EnergyInput input, PlanOption o) {
    final m = o.macros;
    final (kLow, kHigh) = input.kcalRange;
    final (pLow, pHigh) = input.proteinRange(o.kcal);
    final (fLow, fHigh) = input.fatRange(o.kcal);
    final diff = o.kcal - (input.maintenance / 10).round() * 10;
    final perKg = decimalText((m.protein / input.proteinWeight).toStringAsFixed(1));
    void kcal(int by) => setState(() => _kcal = (o.kcal + by).clamp(kLow, kHigh));
    void protein(int by) => setState(() => _protein = (m.protein + by).clamp(pLow, pHigh));
    void fat(int by) => setState(() => _fatGrams = (m.fat + by).clamp(fLow, fHigh));
    Widget stepper(String value, void Function(int) move, int step) => FittedBox(
          fit: BoxFit.scaleDown,
          child: StepperControl(
              value: value, minWidth: 84, btnSize: 44, gap: 4, onDec: () => move(-step), onInc: () => move(step)),
        );
    Widget fixed(String value) => Text(value, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text));
    final water = input.waterMl;
    final rows = [
      (
        sentenceCase(t.kcalLabel),
        stepper(planEnergy(o.kcal), kcal, 50),
        diff.abs() < 30
            ? t.epWhyKcalSame
            : diff < 0
                ? t.epWhyKcalLess(planEnergy(-diff))
                : t.epWhyKcalMore(planEnergy(diff)),
      ),
      (
        sentenceCase(t.macroProtein),
        stepper('${m.protein} g', protein, 5),
        input.safety.has(HealthFact.kidney)
            ? t.epWhyProteinKidney
            : input.proteinWeight < input.weightKg - 1
                ? t.epWhyProteinRef(perKg, fit.weightLabel(input.proteinWeight))
                : t.epWhyProtein(perKg),
      ),
      (sentenceCase(t.macroFat), stepper('${m.fat} g', fat, 5), t.epWhyFat),
      (sentenceCase(t.macroCarbs), fixed('${m.carbs} g'), t.epWhyCarbs),
      (t.fiberLabel, fixed('${m.fiber} g'), t.epWhyFiber),
      (sentenceCase(t.waterLabel), fixed(water == null ? '' : fit.waterLabel(water)), water == null ? t.epWaterAsk : t.epWhyWater),
    ];
    return PlanCard(title: t.epAdjust, children: [
      Text(t.epAdjustHint, style: planBody(gc)),
      for (final (label, control, why) in rows) ...[
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 6,
          children: [Text(label, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)), control],
        ),
        const SizedBox(height: 3),
        Text(why, style: planBody(gc, size: 12.5)),
      ],
    ]);
  }
}
