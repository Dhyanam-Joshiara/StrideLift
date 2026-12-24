enum BeatUnit { reps, seconds, weight }

typedef BeatSet = ({int reps, double kg, int sec, int sign});

class BeatLast {
  const BeatLast(this.unit, {required this.by, this.kg = 0, this.sets = 1});

  final BeatUnit unit;
  final int by;
  final double kg;
  final int sets;

  int get sign => by.sign;
}

BeatLast? beatLast(List<BeatSet> now, List<BeatSet> then) {
  final n = now.length < then.length ? now.length : then.length;
  if (n == 0) return null;
  var reps = 0, sec = 0, votes = 0;
  var kg = 0.0;
  var moved = false;
  var timed = true;
  for (var i = 0; i < n; i++) {
    final a = now[i], b = then[i];
    if ((a.reps > 0) != (b.reps > 0)) return null;
    if (a.reps > 0) timed = false;
    reps += a.reps - b.reps;
    sec += a.sec - b.sec;
    votes += a.sign;
    final d = a.kg - b.kg;
    if (d.abs() >= 0.25) moved = true;
    kg += d;
  }
  if (moved) return BeatLast(BeatUnit.weight, by: votes.sign, kg: kg / n, sets: n);
  return timed ? BeatLast(BeatUnit.seconds, by: sec, sets: n) : BeatLast(BeatUnit.reps, by: reps, sets: n);
}

class BeatTotal {
  const BeatTotal({required this.ahead, required this.level, required this.behind, this.reps});

  final int ahead;
  final int level;
  final int behind;
  final int? reps;

  int get count => ahead + level + behind;

  static BeatTotal? of(List<BeatLast> all) {
    if (all.isEmpty) return null;
    int many(bool Function(BeatLast) f) => all.where(f).length;
    return BeatTotal(
      ahead: many((b) => b.sign > 0),
      level: many((b) => b.sign == 0),
      behind: many((b) => b.sign < 0),
      reps: all.every((b) => b.unit == BeatUnit.reps) ? all.fold<int>(0, (n, b) => n + b.by) : null,
    );
  }

  int get sign => reps?.sign ?? (ahead - behind).sign;
}
