import 'dart:math' as math;

import 'two_sides.dart';

export 'two_sides.dart';

enum LifeKind {
  alcohol,
  cigarettes,
  weed,
  masturbation;

  bool get hasAim => this != masturbation;
  double get step => this == alcohol ? 0.5 : 1;
  double get cap => this == cigarettes ? 100 : 40;

  double get many => switch (this) { alcohol => 3, cigarettes => 5, _ => 2 };
  double get most => switch (this) { alcohol => kManyDrinks, cigarettes => 15, _ => 4 };

  static LifeKind? byName(Object? name) => values.where((k) => k.name == name).firstOrNull;
}

const kLifeAge = 18;
const kLifeSideDays = kSideDays;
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

double lifeHeat(LifeKind kind, LifeNote note) {
  final n = note.amount ?? 1;
  if (!note.yes || n <= 1) return 0;
  if (n <= kind.many) return 0.5 * (n - 1) / (kind.many - 1);
  return math.min(1, 0.5 + 0.5 * (n - kind.many) / (kind.most - kind.many));
}

typedef LifeLoad = ({int off, int points});

const kNoLifeLoad = (off: 0, points: 0);
const kLifeOffMost = 25;

LifeLoad lifeDayLoad(LifeKind kind, LifeNote? note, {required bool today, bool ownWorse = false}) {
  if (note == null || !note.yes) return kNoLifeLoad;
  final n = note.amount ?? 1;
  return switch (kind) {
    LifeKind.alcohol => n >= kind.most
        ? (off: 20, points: 2)
        : n >= kind.many
        ? (off: 10, points: 1)
        : (off: 5, points: 0),
    LifeKind.cigarettes => (off: n >= kind.most ? 10 : n >= kind.many ? 5 : 3, points: 0),
    LifeKind.weed => today ? (off: 10, points: 1) : (off: 5, points: 0),
    LifeKind.masturbation => (off: ownWorse && !today ? 5 : 0, points: 0),
  };
}

LifeLoad lifeSum(Iterable<LifeLoad> parts) => (
      off: math.min(kLifeOffMost, parts.fold(0, (n, p) => n + p.off)),
      points: math.min(2, parts.fold(0, (n, p) => n + p.points)),
    );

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

typedef LifeGap = SideGap;

typedef LifeCompare = SideCompare;

LifeCompare? compareLife(List<double> on, List<double> off, {required double smallest}) =>
    compareSides(on, off, smallest: smallest, fewest: kLifeSideDays);

bool oftenMuch(List<LifeNote?> newestFirst) {
  final two = newestFirst.take(14).where((n) => (n?.amount ?? 0) >= kManyDrinks).length;
  final week = newestFirst.take(7).where((n) => n?.yes ?? false).length;
  return two >= 3 || week >= 6;
}
