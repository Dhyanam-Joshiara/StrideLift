import 'dart:math' as math;

enum LifeKind {
  alcohol,
  cigarettes,
  weed,
  masturbation;

  bool get hasAim => this != masturbation;
  double get step => this == alcohol ? 0.5 : 1;
  double get cap => this == cigarettes ? 100 : 40;

  static LifeKind? byName(Object? name) => values.where((k) => k.name == name).firstOrNull;
}

const kLifeAge = 18;
const kLifeSideDays = 8;
const kLifeBackDays = 180;
const kSleepGapMin = 20.0;
const kMoodGap = 0.4;
const kManyDrinks = 6.0;

class LifeNote {
  const LifeNote.no()
      : yes = false,
        amount = null;
  const LifeNote.yes([this.amount]) : yes = true;

  final bool yes;
  final double? amount;

  Object toJson() => !yes ? 0 : (amount == null ? true : (amount! % 1 == 0 ? amount!.toInt() : amount!));

  static LifeNote? fromJson(Object? v, double cap) {
    if (v == true) return const LifeNote.yes();
    if (v is! num || !v.isFinite || v < 0) return null;
    return v == 0 ? const LifeNote.no() : LifeNote.yes(math.min(v.toDouble(), cap));
  }

  @override
  bool operator ==(Object other) => other is LifeNote && other.yes == yes && other.amount == amount;

  @override
  int get hashCode => Object.hash(yes, amount);
}

enum LifeAimKind { most, free }

class LifeAim {
  const LifeAim(this.kind, this.target);

  final LifeAimKind kind;
  final int target;

  List<Object> toJson() => [kind.name, target];

  static LifeAim? fromJson(Object? v) {
    if (v is! List || v.length != 2 || v[1] is! num) return null;
    final kind = LifeAimKind.values.where((k) => k.name == v[0]).firstOrNull;
    return kind == null ? null : LifeAim(kind, (v[1] as num).toInt().clamp(1, kind == LifeAimKind.free ? 7 : 200));
  }
}

class LifeWeek {
  const LifeWeek({required this.total, required this.atLeast, required this.free, required this.open});

  final double total;
  final bool atLeast;
  final int free;
  final int open;
}

LifeWeek lifeWeek(Iterable<LifeNote?> days) {
  var total = 0.0;
  var atLeast = false;
  var free = 0;
  var open = 0;
  for (final n in days) {
    if (n == null) {
      open++;
    } else if (!n.yes) {
      free++;
    } else {
      total += n.amount ?? 1;
      if (n.amount == null) atLeast = true;
    }
  }
  return LifeWeek(total: total, atLeast: atLeast, free: free, open: open);
}

enum LifeGap { less, same, more, unclear }

class LifeCompare {
  const LifeCompare({required this.gap, required this.withAvg, required this.withoutAvg, required this.withDays, required this.withoutDays});

  final LifeGap gap;
  final double withAvg;
  final double withoutAvg;
  final int withDays;
  final int withoutDays;

  double get difference => withAvg - withoutAvg;
}

double _mean(List<double> v) => v.reduce((a, b) => a + b) / v.length;

double _spread(List<double> v, double mean) =>
    v.fold(0.0, (a, x) => a + (x - mean) * (x - mean)) / math.max(1, v.length - 1);

LifeCompare? compareLife(List<double> on, List<double> off, {required double smallest}) {
  if (on.length < kLifeSideDays || off.length < kLifeSideDays) return null;
  final a = _mean(on);
  final b = _mean(off);
  final gap = a - b;
  final unsure = 2 * math.sqrt(_spread(on, a) / on.length + _spread(off, b) / off.length);
  final LifeGap answer;
  if (gap.abs() >= smallest && gap.abs() >= unsure) {
    answer = gap < 0 ? LifeGap.less : LifeGap.more;
  } else if (gap.abs() < smallest) {
    answer = LifeGap.same;
  } else {
    answer = LifeGap.unclear;
  }
  return LifeCompare(gap: answer, withAvg: a, withoutAvg: b, withDays: on.length, withoutDays: off.length);
}

bool oftenMuch(List<LifeNote?> newestFirst) {
  final two = newestFirst.take(14).where((n) => (n?.amount ?? 0) >= kManyDrinks).length;
  final week = newestFirst.take(7).where((n) => n?.yes ?? false).length;
  return two >= 3 || week >= 6;
}
