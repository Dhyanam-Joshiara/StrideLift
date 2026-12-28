import 'dart:math' as math;

enum PlanGoal { lose, muscle, gain, recomp, healthy }

enum DayMove {
  sitting(1.3),
  light(1.45),
  feet(1.6),
  heavy(1.8);

  const DayMove(this.factor);

  final double factor;
}

enum LiftYears { fresh, some, long }

enum EatStyle { anything, vegetarian, eggs, vegan, jain }

enum PlanPace { gentle, steady, faster }

enum HealthFact { pregnant, eating, diabetes, kidney, heart, pressure }

enum PlanNote {
  minor,
  pregnant,
  eating,
  underweight,
  unsaid,
  diabetes,
  kidney,
  heart,
  pressure,
  older,
  lowRoom,
  atFloor,
  targetRaised,
  needsTraining,
  longRoad,
  recompSlow,
}

T? _byName<T extends Enum>(List<T> values, Object? name) => values.where((v) => v.name == name).firstOrNull;

/// Answers of a My plan round that is not finished yet. Health answers are never kept here.
class PlanDraft {
  const PlanDraft({
    required this.step,
    required this.at,
    this.goal,
    this.move,
    this.train = 0,
    this.years = LiftYears.fresh,
    this.style,
    this.target,
  });

  static const keepDays = 7;

  final String step;
  final DateTime at;
  final PlanGoal? goal;
  final DayMove? move;
  final int train;
  final LiftYears years;
  final EatStyle? style;
  final double? target;

  Map<String, dynamic> toJson() => {
        'step': step,
        'at': at.toIso8601String(),
        'goal': ?goal?.name,
        'move': ?move?.name,
        'train': train,
        'years': years.name,
        'style': ?style?.name,
        'target': ?target,
      };

  static PlanDraft? fromJson(Object? raw) {
    if (raw is! Map || raw['step'] is! String) return null;
    final at = DateTime.tryParse('${raw['at']}');
    if (at == null || DateTime.now().difference(at).inDays >= keepDays) return null;
    return PlanDraft(
      step: raw['step'] as String,
      at: at,
      goal: _byName(PlanGoal.values, raw['goal']),
      move: _byName(DayMove.values, raw['move']),
      train: raw['train'] is int ? (raw['train'] as int).clamp(0, 14) : 0,
      years: _byName(LiftYears.values, raw['years']) ?? LiftYears.fresh,
      style: _byName(EatStyle.values, raw['style']),
      target: raw['target'] is num ? (raw['target'] as num).toDouble() : null,
    );
  }
}

class PlanSafety {
  const PlanSafety(this.facts) : said = true;

  const PlanSafety.unsaid()
      : facts = const {},
        said = false;

  final bool said;
  final Set<HealthFact> facts;

  bool has(HealthFact f) => facts.contains(f);

  Map<String, dynamic> toJson() {
    final known = facts.where((f) => f != HealthFact.pressure);
    return {
      'said': said,
      'facts': [for (final f in known.isEmpty ? facts : known) f.name],
      if (known.isNotEmpty && has(HealthFact.pressure)) 'more': [HealthFact.pressure.name],
    };
  }

  static PlanSafety? fromJson(Object? raw) {
    if (raw is! Map || raw['said'] is! bool) return null;
    if (raw['said'] == false) return const PlanSafety.unsaid();
    final list = raw['facts'];
    if (list is! List) return null;
    final more = raw['more'];
    final facts = [for (final v in [...list, if (more is List) ...more]) _byName(HealthFact.values, v)];
    return facts.contains(null) ? const PlanSafety.unsaid() : PlanSafety(facts.nonNulls.toSet());
  }
}

class PlanMacros {
  const PlanMacros({required this.protein, required this.carbs, required this.fat, required this.fiber});

  final int protein;
  final int carbs;
  final int fat;
  final int fiber;
}

class PlanOption {
  const PlanOption({
    required this.pace,
    required this.kcal,
    required this.weeklyKg,
    required this.weeklyPct,
    required this.macros,
    this.weeks,
  });

  final PlanPace pace;
  final int kcal;
  final double weeklyKg;
  final double weeklyPct;
  final PlanMacros macros;
  final (int, int)? weeks;
}

class EnergyInput {
  const EnergyInput({
    required this.sex,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.goal,
    this.bodyFat,
    this.move = DayMove.sitting,
    this.sessions = 0,
    this.sessionKcal,
    this.years = LiftYears.fresh,
    this.targetKg,
    this.style = EatStyle.anything,
    this.safety = const PlanSafety.unsaid(),
    bool expecting = false,
    this.knownMaintenance,
  }) : _expecting = expecting;

  final String sex;
  final int age;
  final double heightCm;
  final double weightKg;
  final double? bodyFat;
  final DayMove move;
  final int sessions;
  final double? sessionKcal;
  final LiftYears years;
  final PlanGoal goal;
  final double? targetKg;
  final EatStyle style;
  final PlanSafety safety;
  final bool _expecting;
  final double? knownMaintenance;

  static const kcalPerKg = 7700.0;
  static const lowBmi = 18.5;
  static const adultAge = 18;
  static const olderAge = 65;
  static const maxCut = 0.25;
  static const maxCutKcal = 1000.0;
  static const maxExtra = 0.2;
  static const maxExtraKcal = 500.0;
  static const defaultSessionMinutes = 50;
  static const maxWeeks = 156;

  bool get male => sex == 'male';

  double get _metres => heightCm / 100;

  double get bmi => weightKg / (_metres * _metres);

  static double lowestTarget(double heightCm) => (lowBmi * heightCm * heightCm / 10000 * 2 - 1e-9).ceil() / 2;

  bool get usesBodyFat => bodyFat != null && bodyFat! >= 3 && bodyFat! <= 60;

  double get resting => usesBodyFat
      ? 370 + 21.6 * weightKg * (1 - bodyFat! / 100)
      : restingFor(weightKg);

  double restingFor(double kg) => 10 * kg + 6.25 * heightCm - 5 * age + (male ? 5 : -161);

  double get kcalPerSession => sessionKcal ?? 4 * weightKg * defaultSessionMinutes / 60;

  double get trainingPerDay => sessions.clamp(0, 14) * kcalPerSession / 7;

  double get maintenance => knownMaintenance ?? resting * move.factor + trainingPerDay;

  static int leastKcal({required bool male}) => male ? 1500 : 1200;

  double get floor => math.max(leastKcal(male: male).toDouble(), resting * 0.9);

  bool get expecting => _expecting || safety.has(HealthFact.pregnant);

  bool get habitsOnly => age < adultAge || expecting || safety.has(HealthFact.eating);

  bool get mayCut =>
      age >= adultAge && bmi >= lowBmi && safety.said && !expecting && !safety.has(HealthFact.eating);

  static const gentleFacts = {HealthFact.diabetes, HealthFact.kidney, HealthFact.heart, HealthFact.pressure};

  bool get _medical => gentleFacts.any(safety.has);

  bool get _nearLow => weightKg - lowestTarget(heightCm) < 0.5;

  PlanGoal get safeGoal => switch (goal) {
        PlanGoal.lose when !mayCut || _nearLow => PlanGoal.healthy,
        PlanGoal.recomp when !mayCut => PlanGoal.healthy,
        _ => goal,
      };

  double? get safeTarget {
    final wish = targetKg;
    if (wish == null || !wish.isFinite || wish <= 0) return null;
    return switch (safeGoal) {
      PlanGoal.lose => math.max(wish, lowestTarget(heightCm)) < weightKg ? math.max(wish, lowestTarget(heightCm)) : null,
      PlanGoal.gain || PlanGoal.muscle => wish > weightKg ? wish : null,
      _ => null,
    };
  }

  double get proteinWeight {
    final at25 = 25 * _metres * _metres;
    return weightKg <= at25 ? weightKg : at25 + 0.25 * (weightKg - at25);
  }

  double get proteinPerKg {
    if (safety.has(HealthFact.kidney)) return 0.8;
    return switch (safeGoal) {
      PlanGoal.recomp => 2.0,
      PlanGoal.muscle => 1.8,
      PlanGoal.gain => 1.6,
      PlanGoal.lose => sessions >= 2 ? 1.8 : 1.6,
      PlanGoal.healthy => sessions >= 3 ? 1.4 : 1.2,
    };
  }

  int get proteinGrams => (proteinWeight * proteinPerKg / 5).round() * 5;

  int? get waterMl => safety.has(HealthFact.kidney) || safety.has(HealthFact.heart)
      ? null
      : ((proteinWeight * 35 / 250).round() * 250).clamp(1500, 3500);

  (int, int) proteinRange(int kcal) {
    final high = math.min(proteinWeight * (safety.has(HealthFact.kidney) ? 0.8 : 2.2), kcal * 0.35 / 4).floor();
    return (math.min((proteinWeight * 0.8).floor(), high), high);
  }

  (int, int) fatRange(int kcal) => ((kcal * 0.2 / 9).ceil(), (kcal * 0.35 / 9).floor());

  PlanMacros macrosFor(int kcal, {int? protein, int? fat}) {
    final (pLow, pHigh) = proteinRange(kcal);
    final (fLow, fHigh) = fatRange(kcal);
    final p = (protein ?? proteinGrams).clamp(pLow, pHigh);
    final f = (fat ?? (proteinWeight * 0.8).round()).clamp(fLow, fHigh);
    return PlanMacros(
      protein: p,
      fat: f,
      carbs: math.max(0, ((kcal - p * 4 - f * 9) / 4).round()),
      fiber: (kcal * 14 / 1000).round().clamp(20, 45),
    );
  }

  (int, int) get kcalRange {
    final keep = _up(math.max(maintenance, floor));
    final low = switch (safeGoal) {
      _ when !mayCut => keep,
      PlanGoal.lose || PlanGoal.recomp => _up(math.max(floor, maintenance * (1 - maxCut))),
      _ => _up(math.max(floor, maintenance * 0.95)),
    };
    final high = switch (safeGoal) {
      PlanGoal.gain || PlanGoal.muscle => _down(maintenance + math.min(maintenance * maxExtra, maxExtraKcal)),
      _ => keep,
    };
    return (math.min(low, keep), math.max(high, keep));
  }

  static int _up(double v) => (v / 10 - 1e-9).ceil() * 10;

  static int _down(double v) => (v / 10 + 1e-9).floor() * 10;

  List<(PlanPace, double)> get _paces {
    final fresh = safeGoal == PlanGoal.gain || years == LiftYears.fresh;
    return switch (safeGoal) {
      PlanGoal.lose => [
          (PlanPace.gentle, 0.25),
          if (bmi >= 20 && !_medical) (PlanPace.steady, 0.5),
          if (bmi >= 20 && !_medical && age < olderAge) (PlanPace.faster, bmi >= 30 ? 1.0 : 0.75),
        ],
      PlanGoal.gain || PlanGoal.muscle => [
          (PlanPace.gentle, fresh ? 0.2 : years == LiftYears.some ? 0.15 : 0.1),
          if (safety.said && !_medical) (PlanPace.steady, fresh ? 0.35 : years == LiftYears.some ? 0.25 : 0.15),
          if (safety.said && !_medical && age < olderAge)
            (PlanPace.faster, fresh ? 0.5 : years == LiftYears.some ? 0.35 : 0.25),
        ],
      PlanGoal.recomp => [
          (PlanPace.gentle, 0),
          if (!_medical) (PlanPace.steady, 0.05),
          if (!_medical && age < olderAge) (PlanPace.faster, 0.1),
        ],
      PlanGoal.healthy => [(PlanPace.gentle, 0)],
    };
  }

  int _kcalAt(double speed) {
    final perDay = speed / 100 * weightKg * kcalPerKg / 7;
    final raw = switch (safeGoal) {
      PlanGoal.lose => maintenance - math.min(perDay, math.min(maintenance * maxCut, maxCutKcal)),
      PlanGoal.gain || PlanGoal.muscle => maintenance + math.min(perDay, math.min(maintenance * maxExtra, maxExtraKcal)),
      PlanGoal.recomp => maintenance * (1 - speed),
      PlanGoal.healthy => maintenance,
    };
    final (low, high) = kcalRange;
    return ((raw / 10).round() * 10).clamp(low, high);
  }

  double weeklyAt(int kcal) {
    final gap = kcal - maintenance;
    return gap.abs() < 30 ? 0 : gap * 7 / kcalPerKg;
  }

  PlanOption optionAt(PlanPace pace, int kcal, {int? protein, int? fat}) {
    final weekly = weeklyAt(kcal);
    return PlanOption(
      pace: pace,
      kcal: kcal,
      weeklyKg: weekly,
      weeklyPct: weekly / weightKg * 100,
      macros: macrosFor(kcal, protein: protein, fat: fat),
      weeks: weeksTo(safeTarget, kcal),
    );
  }

  List<PlanOption> get options {
    if (habitsOnly) return const [];
    final out = <PlanOption>[];
    for (final (pace, speed) in _paces) {
      final kcal = _kcalAt(speed);
      if (out.isNotEmpty && (kcal - out.last.kcal).abs() < 40) continue;
      out.add(optionAt(pace, kcal));
    }
    return out;
  }

  PlanPace get recommended {
    final have = [for (final o in options) o.pace];
    final wish = switch (safeGoal) {
      PlanGoal.lose when bmi < 23 => PlanPace.gentle,
      PlanGoal.muscle when sessions < 2 => PlanPace.gentle,
      _ => PlanPace.steady,
    };
    return have.contains(wish) ? wish : PlanPace.gentle;
  }

  (int, int)? weeksTo(double? target, int kcal) {
    if (target == null) return null;
    final gap = kcal - maintenance;
    if (gap.abs() < 30 || gap.sign != (target - weightKg).sign) return null;
    return (_walk(target, kcal, 1), _walk(target, kcal, 0.7));
  }

  int _walk(double target, int kcal, double held) {
    final slope = 10 * move.factor + trainingPerDay / weightKg;
    final first = (kcal - maintenance) * held;
    var kg = weightKg;
    var weeks = 0;
    while ((target - kg) * first.sign > 1e-6 && weeks < maxWeeks) {
      final now = (kcal - maintenance - slope * (kg - weightKg)) * held;
      final daily = first < 0 ? math.min(now, first / 2) : math.max(now, first / 2);
      kg += daily * 7 / kcalPerKg;
      weeks++;
    }
    return weeks;
  }

  List<PlanNote> get notes {
    final all = options;
    return [
      if (age < adultAge) PlanNote.minor,
      if (expecting) PlanNote.pregnant,
      if (safety.has(HealthFact.eating)) PlanNote.eating,
      if (bmi < lowBmi) PlanNote.underweight,
      if (!safety.said && age >= adultAge) PlanNote.unsaid,
      if (safety.has(HealthFact.diabetes)) PlanNote.diabetes,
      if (safety.has(HealthFact.kidney)) PlanNote.kidney,
      if (safety.has(HealthFact.heart)) PlanNote.heart,
      if (safety.has(HealthFact.pressure)) PlanNote.pressure,
      if (age >= olderAge && !habitsOnly) PlanNote.older,
      if (!habitsOnly) ...[
        if (goal == PlanGoal.lose && mayCut && _nearLow) PlanNote.lowRoom,
        if (safeGoal == PlanGoal.lose && all.last.kcal <= _up(floor)) PlanNote.atFloor,
        if (safeGoal == PlanGoal.lose && targetKg != null && targetKg! < lowestTarget(heightCm)) PlanNote.targetRaised,
        if ((safeGoal == PlanGoal.muscle || safeGoal == PlanGoal.recomp) && sessions < 2) PlanNote.needsTraining,
        if (safeGoal == PlanGoal.recomp) PlanNote.recompSlow,
        if (all.any((o) => (o.weeks?.$1 ?? 0) > 52)) PlanNote.longRoad,
      ],
    ];
  }
}

class FoodPlan {
  const FoodPlan({
    required this.goal,
    required this.style,
    required this.move,
    required this.years,
    required this.sessions,
    required this.pace,
    required this.maintenance,
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    required this.water,
    required this.weeklyKg,
    required this.startKg,
    required this.from,
    required this.changed,
    this.habits = false,
    this.targetKg,
    this.checked,
  });

  final PlanGoal goal;
  final EatStyle style;
  final DayMove move;
  final LiftYears years;
  final int sessions;
  final PlanPace pace;
  final double maintenance;
  final int kcal;
  final int protein;
  final int carbs;
  final int fat;
  final int fiber;
  final int water;
  final double weeklyKg;
  final double startKg;
  final DateTime from;
  final DateTime changed;
  final bool habits;
  final double? targetKg;
  final DateTime? checked;

  double get weeklyPct => startKg > 0 ? weeklyKg / startKg * 100 : 0;

  DateTime get quietSince => checked != null && checked!.isAfter(changed) ? checked! : changed;

  double expectedOn(DateTime day) {
    final kg = startKg + weeklyKg * math.max(0, day.difference(from).inHours / 24) / 7;
    final end = targetKg;
    if (end == null || weeklyKg == 0) return kg;
    return weeklyKg < 0 ? math.max(kg, end) : math.min(kg, end);
  }

  FoodPlan copyWith({double? maintenance, int? kcal, int? carbs, double? weeklyKg, DateTime? changed, DateTime? checked}) =>
      FoodPlan(
        goal: goal,
        style: style,
        move: move,
        years: years,
        sessions: sessions,
        pace: pace,
        maintenance: maintenance ?? this.maintenance,
        kcal: kcal ?? this.kcal,
        protein: protein,
        carbs: carbs ?? this.carbs,
        fat: fat,
        fiber: fiber,
        water: water,
        weeklyKg: weeklyKg ?? this.weeklyKg,
        startKg: startKg,
        from: from,
        changed: changed ?? this.changed,
        habits: habits,
        targetKg: targetKg,
        checked: checked ?? this.checked,
      );

  Map<String, dynamic> toJson() => {
        'goal': goal.name,
        'style': style.name,
        'move': move.name,
        'years': years.name,
        'n': sessions,
        'pace': pace.name,
        'keep': maintenance.round(),
        'k': kcal,
        'p': protein,
        'c': carbs,
        'f': fat,
        'fi': fiber,
        if (water > 0) 'w': water,
        'week': weeklyKg,
        'start': startKg,
        'from': from.toIso8601String(),
        'changed': changed.toIso8601String(),
        if (habits) 'habits': true,
        if (targetKg != null) 'to': targetKg,
        if (checked != null) 'checked': checked!.toIso8601String(),
      };

  static FoodPlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    double? number(String key) {
      final v = raw[key];
      return v is num && v.isFinite ? v.toDouble() : null;
    }

    DateTime? date(String key) => raw[key] is String ? DateTime.tryParse(raw[key] as String) : null;
    final goal = _byName(PlanGoal.values, raw['goal']);
    final keep = number('keep'), kcal = number('k'), start = number('start');
    final from = date('from');
    if (goal == null || keep == null || kcal == null || start == null || from == null) return null;
    if (keep <= 0 || kcal <= 0 || start <= 0) return null;
    int whole(String key) => math.max(0, number(key)?.round() ?? 0);
    return FoodPlan(
      goal: goal,
      style: _byName(EatStyle.values, raw['style']) ?? EatStyle.anything,
      move: _byName(DayMove.values, raw['move']) ?? DayMove.sitting,
      years: _byName(LiftYears.values, raw['years']) ?? LiftYears.fresh,
      sessions: whole('n').clamp(0, 14),
      pace: _byName(PlanPace.values, raw['pace']) ?? PlanPace.gentle,
      maintenance: keep,
      kcal: kcal.round(),
      protein: whole('p'),
      carbs: whole('c'),
      fat: whole('f'),
      fiber: whole('fi'),
      water: whole('w'),
      weeklyKg: number('week') ?? 0,
      startKg: start,
      from: from,
      changed: date('changed') ?? from,
      habits: raw['habits'] == true,
      targetKg: number('to'),
      checked: date('checked'),
    );
  }
}

enum PlanCheck { habits, early, needWeights, onTrack, less, more, logGap, atFloor, tooLow, reached, fasting }

class PlanReview {
  const PlanReview(this.kind, {this.kcal = 0, this.expected = 0, this.actual, this.logged, this.daysLeft = 0});

  final PlanCheck kind;
  final int kcal;
  final double expected;
  final double? actual;
  final int? logged;
  final int daysLeft;

  bool get proposes => kcal > 0;

  static const quietDays = 14;
  static const smallStep = 100;
  static const bigStep = 150;
  static const enoughLogs = 7;

  static PlanReview of({
    required FoodPlan plan,
    required EnergyInput now,
    required int kcal,
    required DateTime today,
    double? actualWeekly,
    int? loggedKcal,
    int loggedDays = 0,
    int fastDays = 0,
  }) {
    final expected = plan.weeklyKg;
    if (plan.habits) return const PlanReview(PlanCheck.habits);
    final keep = (math.max(now.resting * now.move.factor + now.trainingPerDay, now.floor) / 10).ceil() * 10;
    if (!now.mayCut && kcal < keep - 50) {
      return PlanReview(PlanCheck.tooLow, kcal: keep, expected: expected, actual: actualWeekly);
    }
    if (now.habitsOnly) return const PlanReview(PlanCheck.habits);
    final target = plan.targetKg;
    if (target != null &&
        ((plan.goal == PlanGoal.lose && now.weightKg <= target) ||
            (plan.goal != PlanGoal.lose && plan.weeklyKg > 0 && now.weightKg >= target))) {
      return PlanReview(PlanCheck.reached, expected: expected, actual: actualWeekly);
    }
    final quiet = today.difference(plan.quietSince).inHours ~/ 24;
    if (quiet < quietDays) {
      return PlanReview(PlanCheck.early, expected: expected, actual: actualWeekly, daysLeft: quietDays - quiet);
    }
    if (actualWeekly == null) return PlanReview(PlanCheck.needWeights, expected: expected);
    final off = (actualWeekly - expected) * EnergyInput.kcalPerKg / 7;
    if (off.abs() < smallStep) return PlanReview(PlanCheck.onTrack, expected: expected, actual: actualWeekly);
    final logs = loggedKcal != null && loggedDays >= enoughLogs ? loggedKcal : null;
    if (logs != null && (logs - kcal).abs() > math.max(150, kcal * 0.1) && (logs - kcal).sign == off.sign) {
      return PlanReview(PlanCheck.logGap, expected: expected, actual: actualWeekly, logged: logs);
    }
    final step = off.abs() >= smallStep * 2 ? bigStep : smallStep;
    if (off < 0) {
      return PlanReview(PlanCheck.more, kcal: kcal + step, expected: expected, actual: actualWeekly, logged: logs);
    }
    if (fastDays > 0) return PlanReview(PlanCheck.fasting, expected: expected, actual: actualWeekly, logged: logs);
    final (low, _) = now.kcalRange;
    if (kcal - step < low) {
      return PlanReview(PlanCheck.atFloor, expected: expected, actual: actualWeekly, logged: logs);
    }
    return PlanReview(PlanCheck.less, kcal: kcal - step, expected: expected, actual: actualWeekly, logged: logs);
  }
}

const _any = {EatStyle.anything};
const _egg = {EatStyle.anything, EatStyle.eggs};
const _dairy = {EatStyle.anything, EatStyle.vegetarian, EatStyle.eggs, EatStyle.jain};
const _dairyRoots = {EatStyle.anything, EatStyle.vegetarian, EatStyle.eggs};
const _plant = {EatStyle.vegetarian, EatStyle.eggs, EatStyle.vegan, EatStyle.jain};
const _plantRoots = {EatStyle.vegetarian, EatStyle.eggs, EatStyle.vegan};

const kProteinIdeas = <(String, double, Set<EatStyle>)>[
  ('chicken-breast', 150, _any),
  ('fish-curry', 150, _any),
  ('egg', 100, _egg),
  ('egg-bhurji', 120, {EatStyle.eggs}),
  ('paneer', 100, _dairy),
  ('greek-yogurt', 200, _dairy),
  ('soya-chunks', 150, _plantRoots),
  ('tofu', 150, {EatStyle.vegan, EatStyle.jain, EatStyle.vegetarian}),
  ('dal-tadka', 300, {EatStyle.anything}),
  ('rajma', 300, {EatStyle.vegan, EatStyle.vegetarian}),
  ('plain-dal', 300, {EatStyle.jain}),
  ('roasted-chana', 60, _plant),
  ('moong-chilla', 160, {EatStyle.vegan}),
  ('whole-milk', 250, _dairyRoots),
  ('dahi', 200, {EatStyle.jain}),
  ('soy-milk', 250, {EatStyle.vegan}),
];
