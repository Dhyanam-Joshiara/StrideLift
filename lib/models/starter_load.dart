/// The first weight for a lift the person has never logged.
///
/// `_dumbbell`, `_machine` and `_cable` hold the lightest and the highest start in kilos for a movement
/// (ids from `catalog/movements.dart`). Dumbbell weights are for one hand.
/// Women, people who never trained and people who did not tell us start at the light end.
/// Each step of experience and being a man move the start a third of the way up.
/// Barbells start with the empty bar, bands and bodyweight moves with nothing added,
/// and machines that help you up start with a lot of help.
/// The answer is rounded down to the person's own weight step and is never below one step.
double starterLoad({
  required String movement,
  required bool compound,
  required String equipment,
  required bool male,
  required int level,
  required double step,
  required double bar,
  double perKg = 1,
  bool helps = false,
}) {
  final rise = ((male ? 1 : 0) + level.clamp(0, 2)) / 3;
  double shown((double, double) kg) => (kg.$1 + (kg.$2 - kg.$1) * rise) * perKg;
  double down(double v) => v <= step ? step : ((v + 1e-6) / step).floor() * step;

  if (helps) return ((40 - 15 * rise) * perKg / step).ceil() * step;
  switch (equipment) {
    case 'Barbell':
      return bar;
    case 'Dumbbell' || 'Kettlebell':
      return down(shown(_dumbbell[movement] ?? (compound ? (5, 7.5) : (3, 5))));
    case 'Machine':
      return down(shown(_machine[movement] ?? (compound ? (10, 15) : (5, 10))));
    case 'Cable':
      return down(shown(_cable[movement] ?? (compound ? (10, 15) : (5, 10))));
    case 'Weighted':
      return down(shown(const (2, 5)));
    default:
      return 0;
  }
}

const _dumbbell = <String, (double, double)>{
  'lateral-raise': (2, 4),
  'rear-delt': (2, 4),
  'front-raise': (2, 4),
  'triceps-kickback': (2, 4),
  'wrist-curl': (2, 4),
  'wrist-extension': (2, 4),
  'leg-curl': (2, 4),
  'chest-fly': (3, 5),
  'curl': (4, 6),
  'hammer-curl': (4, 6),
  'reverse-curl': (3, 5),
  'strict-curl': (3, 5),
  'triceps-extension': (3, 5),
  'overhead-triceps': (4, 6),
  'overhead-press': (5, 7.5),
  'upright-row': (4, 6),
  'row': (5, 10),
  'squat': (6, 10),
  'lunge': (4, 7.5),
  'hip-hinge': (6, 10),
  'deadlift': (8, 12.5),
  'hip-thrust': (6, 12.5),
  'swing': (6, 12.5),
  'shrug': (6, 12.5),
  'side-bend': (5, 7.5),
  'calf-raise': (5, 10),
  'seated-calf-raise': (5, 10),
};

const _machine = <String, (double, double)>{
  'lateral-raise': (5, 5),
  'rear-delt': (5, 5),
  'leg-press': (20, 40),
  'calf-raise': (10, 20),
};

const _cable = <String, (double, double)>{
  'lateral-raise': (2.5, 5),
  'rear-delt': (2.5, 5),
  'chest-fly': (2.5, 5),
  'triceps-kickback': (2.5, 5),
  'hip-abduction': (2.5, 5),
  'hip-adduction': (2.5, 5),
};
