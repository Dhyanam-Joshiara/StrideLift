part of 'fit_state.dart';

mixin EnergyPlanState on NutritionState, MeasuresState {
  static const _safetyNote = 'planSafety';

  FoodPlan? energyPlan;
  bool planCardHidden = false;
  bool Function()? planBack;
  bool Function()? friendsBack;
  PlanSafety? _safety;
  bool _safetyRead = false;

  void goPlan() => pushRoute('plan');

  PlanSafety? get planSafety {
    if (_safetyRead) return _safety;
    _safetyRead = true;
    final raw = Store.instance.note(_safetyNote);
    if (raw == null || raw.isEmpty) return _safety = null;
    try {
      return _safety = PlanSafety.fromJson(jsonDecode(raw));
    } catch (_) {
      return _safety = null;
    }
  }

  static const _planHides = {Tracker.calories, Tracker.weight, Tracker.week};

  @override
  bool get eatingCare =>
      planSafety?.has(HealthFact.eating) ?? ((energyPlan?.habits ?? false) && hiddenByPlan.contains(Tracker.calories));

  @override
  bool get expecting => super.expecting || (planSafety?.has(HealthFact.pregnant) ?? false);

  @override
  bool get fastNeedsDoctor => super.fastNeedsDoctor || (planSafety?.has(HealthFact.diabetes) ?? false);

  @override
  bool get trainsForMuscle {
    final plan = energyPlan;
    if (plan != null) return plan.goal == PlanGoal.muscle || plan.goal == PlanGoal.recomp;
    if (foodRules.minor) return false;
    return _monthSessions.where((s) => s.exercises.any((e) => countsForMuscles(e.id))).length >= 8;
  }

  @override
  PlanGoal get foodAim {
    if (foodRules.minor) return PlanGoal.healthy;
    if (energyPlan case final plan?) return plan.goal == PlanGoal.lose && !mayCutCalories ? PlanGoal.healthy : plan.goal;
    final gap = weightGoalKg <= 0 ? 0.0 : weightGoalKg - _nutritionWeight;
    if (gap < -0.5 && mayCutCalories) return PlanGoal.lose;
    if (trainsForMuscle) return PlanGoal.muscle;
    return gap > 0.5 ? PlanGoal.gain : PlanGoal.healthy;
  }

  @override
  EnergyInput bodyFor(PlanGoal goal) => planInput(goal: goal, safety: planSafety ?? const PlanSafety({}));

  bool? _wasExpecting;

  @override
  void keepLimits() {
    if (_loading) return;
    final rules = foodRules;
    final since = expecting && _wasExpecting == false;
    _wasExpecting = expecting;
    final running = fastStart != null;
    if (since) _restFast();
    if (running && (since || !rules.mayFast)) _syncFast();
    final notes = <String>{};
    final aim = weightGoalKg > 0 ? _round3(rules.safeWeight(weightGoalKg)) : 0.0;
    var changed = aim != weightGoalKg;
    if (changed) notes.add('weight');
    weightGoalKg = aim;
    if (!rules.mayAimWeight && weightAim.isNotEmpty) {
      weightAim = '';
      changed = true;
    }
    final body = planInput();
    final safe = rules.lowestKcal(body);
    NutritionGoals up(NutritionGoals g) => rules.minor ? _withMacros(g, bodyFor(PlanGoal.healthy).macrosFor(safe), safe) : _raised(g, safe);
    if (nutritionGoalsSet && !rules.mayTypeCalories) {
      keepGoalHistory(() {
        nutritionGoalsSet = false;
        restGoals = null;
      });
      notes.add('kcal');
      changed = true;
    } else if (nutritionGoalsSet) {
      if (rules.minor && energyPlan != null && !energyPlan!.habits) {
        final low = rules.kcalTooLow(nutritionGoals.kcal, body);
        final said = planSafety;
        useEnergyPlan(planInput(goal: PlanGoal.healthy));
        if (said == null) _clearPlanSafety();
        if (low) notes.add('kcal');
        changed = true;
      }
      final rest = restGoals;
      final low = rules.kcalTooLow(nutritionGoals.kcal, body);
      final restLow = rest != null && rules.kcalTooLow(rest.kcal, body);
      if (low || restLow) {
        keepGoalHistory(() {
          if (low) nutritionGoals = up(nutritionGoals);
          if (restLow) restGoals = up(rest);
        });
        notes.add('kcal');
        changed = true;
      }
    }
    final least = EnergyInput.leastKcal(male: rules.male ?? false);
    bool wasLow(int kcal) => kcal > 0 && (rules.minor ? rules.kcalTooLow(kcal, body) : kcal < least);
    for (final (i, r) in goalHistory.indexed) {
      final rest = r.rest;
      final low = wasLow(r.goals.kcal);
      final restLow = rest != null && wasLow(rest.kcal);
      if (!low && !restLow) continue;
      goalHistory[i] = GoalRecord(r.from, low ? up(r.goals) : r.goals, restLow ? up(rest) : rest);
      changed = true;
    }
    if (!changed) return;
    if (!rules.eating) limitNotes.addAll(notes);
    _persist();
  }

  static NutritionGoals _withMacros(NutritionGoals g, PlanMacros m, int kcal) =>
      g.copyWith(kcal: kcal, protein: m.protein, carbs: m.carbs, fat: m.fat);

  static NutritionGoals _raised(NutritionGoals g, int kcal) {
    final eaten = g.protein * 4 + g.carbs * 4 + g.fat * 9;
    final by = eaten <= 0 || eaten >= kcal * 0.9 ? 1.0 : kcal / eaten;
    return g.copyWith(
      kcal: kcal,
      protein: (g.protein * by).round(),
      carbs: (g.carbs * by).round(),
      fat: (g.fat * by).round(),
    );
  }

  void setPlanSafety(PlanSafety safety) {
    _safety = safety;
    _safetyRead = true;
    Store.instance.setNote(_safetyNote, jsonEncode(safety.toJson()));
    _syncFast();
    notifyListeners();
  }

  void _clearPlanSafety() {
    _safety = null;
    _safetyRead = true;
    if ((Store.instance.note(_safetyNote) ?? '').isNotEmpty) Store.instance.setNote(_safetyNote, '');
  }

  void forgetPlanSafety() {
    _clearPlanSafety();
    notifyListeners();
  }

  PlanDraft? planDraft;

  void keepPlanDraft(PlanDraft? draft) {
    planDraft = draft;
    _persist();
  }

  Map<String, dynamic>? energyPlanJson() => energyPlan == null && !planCardHidden && planDraft == null
      ? null
      : {
          if (planCardHidden) 'hidden': true,
          'plan': ?energyPlan?.toJson(),
          'draft': ?planDraft?.toJson(),
        };

  void loadEnergyPlan(Object? raw) {
    energyPlan = raw is Map ? FoodPlan.fromJson(raw['plan']) : null;
    planCardHidden = raw is Map && raw['hidden'] == true;
    planDraft = raw is Map ? PlanDraft.fromJson(raw['draft']) : null;
  }

  bool get weightKnown => !lacks('weight');

  void saveFirstWeight([double? kg]) {
    final v = kg ?? profile.weightKg;
    if (lacks('weight') || bodyweight.isNotEmpty || v <= 0) return;
    addBodyweight(v);
  }

  void confirmBody(double kg) {
    bodyKnown = true;
    if (bodyweight.isEmpty) return saveFirstWeight(kg);
    _planSaved();
  }

  void _planSaved() {
    _persist();
    notifyListeners();
  }

  void hidePlanCard() {
    planCardHidden = true;
    _planSaved();
  }

  double? get knownBodyFat {
    final m = latestMeasure('bodyfat');
    if (m == null || DateTime.now().difference(m.date).inDays > 180) return null;
    return m.value >= 3 && m.value <= 60 ? m.value : null;
  }

  List<LoggedSession> get _monthSessions {
    final since = shiftDays(todayDate(), -28);
    return [for (final s in sessions) if (!s.date.isBefore(since)) s];
  }

  bool get trainingFromLog => _monthSessions.length >= 4;

  int get usualTraining {
    final recent = _monthSessions;
    if (recent.length < 4) return profile.weeklyGoal.clamp(0, 7);
    final first = recent.map((s) => s.date).reduce((a, b) => a.isBefore(b) ? a : b);
    final weeks = (DateTime.now().difference(first).inDays / 7).clamp(1.0, 4.0);
    return (recent.length / weeks).round().clamp(1, 14);
  }

  double? get usualSessionKcal => _remember('usualSessionKcal', () {
        final recent = _monthSessions;
        if (recent.length < 4) return null;
        final days = {for (final s in recent) s.dayKey};
        final total = days.fold(0, (sum, d) => sum + burnedOn(d));
        return total <= 0 ? null : (total / recent.length).clamp(60, 900).toDouble();
      }, (_nutritionWeight, todayDate()));

  LiftYears get usualYears {
    if (sessions.isEmpty) return LiftYears.fresh;
    final first = sessions.map((s) => s.date).reduce((a, b) => a.isBefore(b) ? a : b);
    final days = DateTime.now().difference(first).inDays;
    return days > 365 * 3 ? LiftYears.long : days > 180 ? LiftYears.some : LiftYears.fresh;
  }

  @override
  EnergyInput planInput({
    PlanGoal? goal,
    double? weightKg,
    double? bodyFat,
    bool useKnownFat = true,
    DayMove? move,
    int? sessions,
    LiftYears? years,
    double? targetKg,
    EatStyle? style,
    PlanSafety? safety,
    double? knownMaintenance,
  }) =>
      EnergyInput(
        sex: profile.sex,
        age: profile.age,
        heightCm: profile.heightCm,
        weightKg: weightKg ?? _nutritionWeight,
        bodyFat: bodyFat ?? (useKnownFat ? knownBodyFat : null),
        move: move ?? energyPlan?.move ?? DayMove.sitting,
        sessions: sessions ?? (trainingFromLog ? null : energyPlan?.sessions) ?? usualTraining,
        sessionKcal: usualSessionKcal,
        years: years ?? energyPlan?.years ?? usualYears,
        goal: goal ?? energyPlan?.goal ?? PlanGoal.healthy,
        targetKg: targetKg,
        style: style ?? energyPlan?.style ?? EatStyle.anything,
        safety: safety ?? planSafety ?? const PlanSafety.unsaid(),
        expecting: safety == null ? expecting : toldOnCyclePage,
        knownMaintenance: knownMaintenance,
      );

  EnergyInput _toolBody(PlanGoal goal, double kg, {double? cm, int? age, String? sex}) => EnergyInput(
        sex: sex ?? profile.sex,
        age: age ?? profile.age,
        heightCm: cm ?? (lacks('height') ? 100 * math.sqrt(kg / 25) : profile.heightCm),
        weightKg: kg,
        goal: goal,
        sessions: planInput().sessions,
        safety: planSafety ?? const PlanSafety({}),
        expecting: toldOnCyclePage,
      );

  @override
  PlanMacros get calMacros =>
      _toolBody(foodAim, calWeight, cm: calHeight, age: calAge, sex: calSex).macrosFor(math.max(tdee, 1));

  static String _proteinKey(PlanGoal goal) => switch (goal) {
        PlanGoal.lose => 'lose',
        PlanGoal.gain || PlanGoal.muscle => 'gain',
        _ => 'hold',
      };

  @override
  String get protGoal => protPick ?? _proteinKey(foodAim);

  EnergyInput get _proteinBody {
    final own = foodAim;
    final goal = foodRules.minor || _proteinKey(own) == protGoal
        ? own
        : switch (protGoal) {
            'lose' => PlanGoal.lose,
            'gain' => PlanGoal.gain,
            _ => PlanGoal.healthy,
          };
    return _toolBody(goal, protWeight);
  }

  @override
  double get protPerKg => _proteinBody.proteinPerKg;

  @override
  int get protGrams => _proteinBody.proteinGrams;

  static double _activityFor(double ratio) =>
      const [1.2, 1.375, 1.55, 1.725].reduce((a, b) => (a - ratio).abs() <= (b - ratio).abs() ? a : b);

  static String _aimOf(PlanGoal goal) => switch (goal) {
        PlanGoal.lose => 'lose',
        PlanGoal.gain || PlanGoal.muscle => 'gain',
        _ => 'hold',
      };

  void _planShows({required bool hide, required bool oldCare}) {
    if (hide) {
      hiddenByPlan.addAll(_planHides.intersection(trackers));
      trackers.removeAll(_planHides);
      return;
    }
    if (hiddenByPlan.isEmpty && oldCare && _planHides.intersection(trackers).isEmpty) hiddenByPlan.addAll(_planHides);
    trackers.addAll(hiddenByPlan);
    hiddenByPlan.clear();
  }

  void useEnergyPlan(EnergyInput input, {PlanOption? option, bool hideNumbers = false}) {
    final oldCare = eatingCare;
    limitNotes.remove('kcal');
    keepGoalHistory(() {
      bodyKnown = true;
      final now = DateTime.now();
      final last = latestBodyweight;
      if (last == null || (last.kg - input.weightKg).abs() >= 0.05) addBodyweight(input.weightKg);
      final fat = input.bodyFat;
      if (fat != null && fat != knownBodyFat) addMeasure('bodyfat', fat);
      setPlanSafety(input.safety);
      profile.activity = _activityFor(input.maintenance / input.resting);
      _seedCalculatorsFromProfile();
      addBurned = false;
      restGoals = null;
      final habits = input.habitsOnly || option == null;
      final keep = (math.max(input.maintenance, input.floor) / 10).ceil() * 10;
      final kcal = habits ? math.max(keep, nutritionGoalsSet ? nutritionGoals.kcal : 0) : option.kcal;
      final macros = habits ? input.macrosFor(kcal) : option.macros;
      energyPlan = FoodPlan(
        goal: input.safeGoal,
        style: input.style,
        move: input.move,
        years: input.years,
        sessions: input.sessions,
        pace: habits ? PlanPace.gentle : option.pace,
        maintenance: input.maintenance,
        kcal: kcal,
        protein: macros.protein,
        carbs: macros.carbs,
        fat: macros.fat,
        fiber: macros.fiber,
        water: input.waterMl ?? 0,
        weeklyKg: habits ? 0 : option.weeklyKg,
        startKg: input.weightKg,
        from: now,
        changed: now,
        habits: habits,
        targetKg: habits ? null : input.safeTarget,
      );
      weightGoalKg = habits ? 0 : _round3(input.safeTarget ?? 0);
      weightAim = habits ? '' : _aimOf(input.safeGoal);
      _planShows(hide: hideNumbers, oldCare: oldCare);
      nutritionGoals = _planGoals(energyPlan!);
      nutritionGoalsSet = true;
    });
    _planSaved();
  }

  NutritionGoals _planGoals(FoodPlan p) => activeGoalsBase.copyWith(
        kcal: p.kcal,
        protein: p.protein,
        carbs: p.carbs,
        fat: p.fat,
        fiber: p.fiber,
        waterMl: p.water > 0 ? p.water : null,
      );

  NutritionGoals get activeGoalsBase => nutritionGoalsSet ? nutritionGoals : super.suggestedGoals;

  @override
  bool get mayCutCalories => super.mayCutCalories && !expecting && (planSafety == null || planInput().mayCut);

  @override
  NutritionGoals get suggestedGoals => switch (energyPlan) {
        final plan? when !expecting || plan.weeklyKg >= 0 => _planGoals(plan),
        _ => super.suggestedGoals,
      };

  @override
  (double, double)? get paceBand {
    final plan = energyPlan;
    final base = super.paceBand;
    if (plan == null || plan.habits || base == null || plan.weeklyKg == 0) return base;
    if (effectiveWeightAim == 'hold' || effectiveWeightAim != _aimOf(plan.goal)) return base;
    final pct = plan.weeklyPct;
    final room = math.max(0.1, pct.abs() * 0.4);
    return (pct - room, pct + room);
  }

  bool get planEdited {
    final p = energyPlan;
    if (p == null || p.habits) return false;
    final g = activeGoals;
    return g.kcal != p.kcal || g.protein != p.protein || g.carbs != p.carbs || g.fat != p.fat;
  }

  void usePlanGoals() => setNutritionGoals(suggestedGoals);

  void deleteEnergyPlan() {
    energyPlan = null;
    planDraft = null;
    planCardHidden = true;
    _planSaved();
  }

  ({int kcal, int days})? loggedKcalSince(DateTime from) {
    final today = todayDate();
    final least = activeGoals.kcal / 2;
    final totals = <double>[];
    for (var d = dayOf(from); d.isBefore(today); d = shiftDays(d, 1)) {
      final total = totalOn(d);
      if ((total.kcal >= least || (fastOn(d) != null && total.kcal > 0)) && total.knows('k')) totals.add(total.kcal);
    }
    return totals.isEmpty ? null : (kcal: (totals.reduce((a, b) => a + b) / totals.length).round(), days: totals.length);
  }

  PlanReview? get planReview {
    final plan = energyPlan;
    if (plan == null) return null;
    final now = DateTime.now();
    final month = now.subtract(const Duration(days: 28));
    final from = plan.changed.isAfter(month) ? plan.changed : month;
    final kcal = activeGoals.kcal;
    final food = plan.habits ? null : loggedKcalSince(from);
    return PlanReview.of(
      plan: kcal == plan.kcal
          ? plan
          : plan.copyWith(weeklyKg: (kcal - plan.maintenance) * 7 / EnergyInput.kcalPerKg),
      now: planInput(targetKg: plan.targetKg, knownMaintenance: plan.maintenance),
      kcal: kcal,
      today: now,
      actualWeekly: plan.habits ? null : weightPaceSince(from, points: 4, days: 10)?.kgPerWeek,
      loggedKcal: food?.kcal,
      loggedDays: food?.days ?? 0,
      fastDays: [for (var d = dayOf(from); d.isBefore(todayDate()); d = shiftDays(d, 1)) if (fastOn(d) != null) d].length,
    );
  }

  void acceptPlanReview() {
    final plan = energyPlan;
    final review = planReview;
    if (plan == null || review == null || !review.proposes) return;
    final g = activeGoals;
    final step = review.kcal - g.kcal;
    final carbs = math.max(0, g.carbs + (step / 4).round());
    final now = DateTime.now();
    final stop = review.kind == PlanCheck.tooLow;
    energyPlan = plan.copyWith(
      maintenance: stop ? review.kcal.toDouble() : plan.maintenance + step,
      kcal: review.kcal,
      carbs: carbs,
      weeklyKg: stop ? 0 : review.expected,
      changed: now,
    );
    if (stop) {
      weightAim = 'hold';
      weightGoalKg = 0;
    }
    final split = restGoals != null;
    keepGoalHistory(() {
      nutritionGoals = g.copyWith(kcal: review.kcal, carbs: carbs);
      nutritionGoalsSet = true;
    });
    split ? splitRestGoals(true) : _planSaved();
  }

  void declinePlanReview() {
    energyPlan = energyPlan?.copyWith(checked: DateTime.now());
    _planSaved();
  }
}
