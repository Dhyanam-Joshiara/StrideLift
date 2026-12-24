import 'dart:math' as math;

enum SideGap { less, same, more, unclear }

const kSideDays = 8;
const kSideSure = 2.0;

class SideCompare {
  const SideCompare({required this.gap, required this.withAvg, required this.withoutAvg, required this.withDays, required this.withoutDays});

  final SideGap gap;
  final double withAvg;
  final double withoutAvg;
  final int withDays;
  final int withoutDays;

  double get difference => withAvg - withoutAvg;

  bool get clear => gap == SideGap.less || gap == SideGap.more;
}

double _mean(List<double> v) => v.reduce((a, b) => a + b) / v.length;

double _spread(List<double> v, double mean) =>
    v.fold(0.0, (a, x) => a + (x - mean) * (x - mean)) / math.max(1, v.length - 1);

SideCompare? compareSides(List<double> on, List<double> off,
    {required double smallest, int fewest = kSideDays, double sure = kSideSure}) {
  if (on.length < fewest || off.length < fewest) return null;
  final a = _mean(on);
  final b = _mean(off);
  final gap = a - b;
  final unsure = sure * math.sqrt(_spread(on, a) / on.length + _spread(off, b) / off.length);
  final SideGap answer;
  if (gap.abs() >= smallest && gap.abs() >= unsure) {
    answer = gap < 0 ? SideGap.less : SideGap.more;
  } else if (gap.abs() < smallest) {
    answer = SideGap.same;
  } else {
    answer = SideGap.unclear;
  }
  return SideCompare(gap: answer, withAvg: a, withoutAvg: b, withDays: on.length, withoutDays: off.length);
}
