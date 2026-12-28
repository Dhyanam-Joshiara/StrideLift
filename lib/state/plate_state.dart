part of 'fit_state.dart';

class FuelRun {
  const FuelRun({this.race, this.run});

  final GoalRace? race;
  final PlannedRun? run;
}

class PlateIdea {
  const PlateIdea(this.foods, {this.plan, this.times = 0});

  final List<FoodEntry> foods;
  final MealPlan? plan;
  final int times;
}

mixin PlateState on SplitState, StatsState, RunState, NutritionState, EnergyPlanState, RoutinesState {
  DateTime? _plateDay;
  final Set<String> _plateOff = {};
  int? _runAt;
  bool _snackOff = false;

  SplitDay workPlannedOn(DateTime day);

  bool plateWaiting(Meal meal);

  bool get plateNumbers => showEnergy && !eatingCare;

  bool get fastingNow => fasting && nutritionBeta && trackerOn(Tracker.fasting) && nutritionOnToday;

  List<FoodEntry> mealFoods(DateTime day, Meal meal) => [for (final e in entriesOn(day)) if (e.meal == meal) e];

  bool _plateFree(Meal meal) =>
      !fastingNow &&
      !plateWaiting(meal) &&
      !fastQuiet(nutritionDay) &&
      !_plateClosed(nutritionDay, meal) &&
      !entriesOn(nutritionDay).any((e) => e.meal == meal) &&
      memoOn(nutritionDay, meal) == null;

  PlateIdea? plateIdea(Meal meal) {
    if (!_plateFree(meal)) return null;
    final plan = trackerOn(Tracker.plans) ? planOn(nutritionDay) : null;
    final planned = plan?.itemsOf(meal) ?? const <FoodEntry>[];
    if (plan != null && planned.isNotEmpty) return PlateIdea(planned, plan: plan);
    final usual = usualFor(meal);
    return usual == null ? null : PlateIdea(usual.foods, times: usual.times);
  }

  List<FoodEntry> logIdea(PlateIdea idea, Meal meal) => _logCopies(idea.foods, meal);

  UsualMeal? usualFor(Meal meal) {
    final day = nutritionDay;
    if (day.isAfter(todayDate()) || eatingCare || !_plateFree(meal)) return null;
    final before = [for (var i = 1; i <= kUsualDays; i++) mealFoods(shiftDays(day, -i), meal)];
    final usual = usualMeal(before);
    return usual == null ? null : UsualMeal(asSaved(usual.foods, before), times: usual.times, daysAgo: usual.daysAgo);
  }

  List<FoodEntry> asSaved(List<FoodEntry> foods, List<List<FoodEntry>> before) {
    bool same(FoodEntry a, FoodEntry b) => PlateBlock.sameFoods(a.parts, b.parts, 1);
    return [
      for (final e in foods)
        if (recipes.where((r) => r.id == e.foodId && r.items.isNotEmpty).firstOrNull case final r?)
          if (dishEntry(r, servings: e.servings, meal: e.meal) case final saved
              when !same(saved, e) && before.expand((d) => d).where((o) => o.foodId == e.foodId && same(o, e)).length < 2)
            saved
          else
            e
        else
          e,
    ];
  }

  String _plateId(DateTime day, Meal meal) => '${NutritionState._dk(day)}|${meal.id}';

  bool _plateClosed(DateTime day, Meal meal) => _plateOff.contains(_plateId(day, meal));

  void closeUsual(Meal meal, {bool on = false}) {
    final id = _plateId(nutritionDay, meal);
    on ? _plateOff.remove(id) : _plateOff.add(id);
    _persist();
    notifyListeners();
  }

  void _plateRoll() {
    final today = todayDate();
    if (_plateDay == today) return;
    _plateDay = today;
    _runAt = null;
    _snackOff = false;
    final from = NutritionState._dk(shiftDays(today, -kUsualDays));
    _plateOff.removeWhere((id) => id.compareTo(from) < 0);
  }

  FuelRun? get fuelRun {
    final today = todayDate();
    final race = raceOn(today);
    if (race != null && raceResult(race) == null) return FuelRun(race: race);
    if (race != null || runDoneToday || dayOffOn(today) != null) return null;
    final run = runToday;
    if (run != null) return FuelRun(run: run);
    return workPlannedOn(today).sports.any(kRunIds.contains) ? const FuelRun() : null;
  }

  int _minuteIn(DateTime at) => (at.day == dayOf(at).day ? 0 : 24 * 60) + at.hour * 60 + at.minute;

  int? get usualRunMinute => _remember('usualRunMinute', () {
        final from = shiftDays(todayDate(), -56);
        return middleMinute([for (final s in runSessions) if (!s.dayKey.isBefore(from)) _minuteIn(s.day)], near: 90);
      }, todayDate());

  int? get fuelRunMinute {
    _plateRoll();
    return _runAt ?? usualRunMinute;
  }

  void setFuelRunMinute(int minute) {
    _plateRoll();
    _runAt = minute.clamp(0, 24 * 60 - 1);
    _persist();
    notifyListeners();
  }

  bool _noStamp(DateTime at) => at.hour == 12 && at.minute == 0 && at.second == 0;

  int? usualMealMinute(Meal meal) {
    final today = todayDate();
    return middleMinute([
      for (var i = 1; i <= 14; i++)
        if (mealFoods(shiftDays(today, -i), meal).where((e) => !_noStamp(e.at)).firstOrNull case final e?) _minuteIn(e.at),
    ]);
  }

  FuelDay? fuelToday(DateTime now) {
    if (!nutritionOnToday || fastingNow || fastQuiet(nutritionDay) || fuelRun == null) return null;
    final run = fuelRunMinute;
    if (run == null) return null;
    _plateRoll();
    final today = todayDate();
    final day = fuelDay(
      run: run,
      now: _minuteIn(now),
      logged: [
        for (final m in {for (final e in entriesOn(today)) e.meal})
          (meal: m.id, minute: _minuteIn(mealFoods(today, m).first.at)),
      ],
      usual: [
        for (final s in mealSlots)
          if (usualMealMinute(s.meal) case final minute?) (meal: s.meal.id, minute: minute),
      ],
      snack: !_snackOff && (planSafety?.facts.isEmpty ?? true) && !expecting && !eatingCare,
    );
    return day.stops.length < 2 ? null : day;
  }

  void closeSnack({bool on = false}) {
    _plateRoll();
    _snackOff = !on;
    _persist();
    notifyListeners();
  }

  Map<String, dynamic>? plateJson() {
    _plateRoll();
    final out = {
      if (_plateOff.isNotEmpty) 'off': [..._plateOff],
      'run': ?_runAt,
      if (_snackOff) 'snack': false,
    };
    return out.isEmpty ? null : {'day': NutritionState._dk(_plateDay!), ...out};
  }

  void loadPlate(Object? raw) {
    final j = raw is Map ? raw : const {};
    _plateDay = DateTime.tryParse('${j['day']}');
    _plateOff
      ..clear()
      ..addAll([if (j['off'] is List) for (final x in j['off'] as List) if (x is String) x]);
    _runAt = j['run'] is num ? (j['run'] as num).toInt().clamp(0, 24 * 60 - 1) : null;
    _snackOff = j['snack'] == false;
    _plateRoll();
  }
}
