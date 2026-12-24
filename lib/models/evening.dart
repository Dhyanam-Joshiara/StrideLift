enum GoodKind { record, back, week, run, workout, steps, protein, water, slept, meals, free, minute }

class GoodThing {
  const GoodThing(this.kind, {this.n = 0, this.value = 0});

  final GoodKind kind;
  final int n;
  final double value;
}

class EveningFacts {
  const EveningFacts({
    this.records = 0,
    this.daysAway = 0,
    this.weekGoal = 0,
    this.weekReachedToday = false,
    this.runKm = 0,
    this.sets = 0,
    this.minutes = 0,
    this.steps = 0,
    this.stepsGoal = 0,
    this.proteinReached = false,
    this.waterReached = false,
    this.sleptWell,
    this.meals = 0,
    this.freeDay = false,
  });

  final int records;
  final int daysAway;
  final int weekGoal;
  final bool weekReachedToday;
  final double runKm;
  final int sets;
  final int minutes;
  final int steps;
  final int stepsGoal;
  final bool proteinReached;
  final bool waterReached;
  final double? sleptWell;
  final int meals;
  final bool freeDay;
}

const kAwayDays = 10;

GoodThing goodThing(EveningFacts f) {
  final trained = f.sets > 0 || f.runKm > 0 || f.minutes > 0;
  if (f.records > 0) return GoodThing(GoodKind.record, n: f.records);
  if (trained && f.daysAway >= kAwayDays) return GoodThing(GoodKind.back, n: f.daysAway);
  if (f.weekReachedToday && f.weekGoal > 0) return GoodThing(GoodKind.week, n: f.weekGoal);
  if (f.runKm > 0) return GoodThing(GoodKind.run, value: f.runKm);
  if (f.sets > 0) return GoodThing(GoodKind.workout, n: f.sets);
  if (f.minutes > 0) return GoodThing(GoodKind.workout, value: f.minutes.toDouble());
  if (f.stepsGoal > 0 && f.steps >= f.stepsGoal) return GoodThing(GoodKind.steps, n: f.steps);
  if (f.proteinReached) return const GoodThing(GoodKind.protein);
  if (f.waterReached) return const GoodThing(GoodKind.water);
  if (f.sleptWell case final h?) return GoodThing(GoodKind.slept, value: h);
  if (f.meals >= 2) return GoodThing(GoodKind.meals, n: f.meals);
  if (f.freeDay) return const GoodThing(GoodKind.free);
  return const GoodThing(GoodKind.minute);
}
