enum FuelKind { meal, snack, run }

class FuelStop {
  const FuelStop(this.kind, this.minute, {this.meal = '', this.done = false});

  final FuelKind kind;
  final int minute;
  final String meal;
  final bool done;

  @override
  bool operator ==(Object other) =>
      other is FuelStop && other.kind == kind && other.minute == minute && other.meal == meal && other.done == done;

  @override
  int get hashCode => Object.hash(kind, minute, meal, done);

  @override
  String toString() => '${kind.name} $meal $minute${done ? ' done' : ''}';
}

class FuelDay {
  const FuelDay(this.stops, this.next);

  final List<FuelStop> stops;
  final int next;

  FuelStop? get coming => next < 0 ? null : stops[next];
}

const kFuelMost = 5;
const kSnackBefore = 90;
const kSnackLatest = 60;
const kSnackEmpty = 150;
const kSnackEarliest = 7 * 60;
const kFuelLate = 60;

int? middleMinute(List<int> minutes, {int least = 3, int? near}) {
  if (minutes.length < least) return null;
  final sorted = [...minutes]..sort();
  final middle = sorted[(sorted.length - 1) ~/ 2];
  if (near != null && sorted.where((m) => (m - middle).abs() <= near).length * 2 <= sorted.length) return null;
  return (middle / 15).round() * 15;
}

FuelDay fuelDay({
  required int run,
  required int now,
  required List<({String meal, int minute})> logged,
  required List<({String meal, int minute})> usual,
  bool snack = true,
}) {
  final had = {for (final m in logged) m.meal};
  final meals = [
    for (final m in logged) FuelStop(FuelKind.meal, m.minute, meal: m.meal, done: true),
    for (final m in usual)
      if (!had.contains(m.meal)) FuelStop(FuelKind.meal, m.minute, meal: m.meal),
  ]..sort((a, b) => a.minute.compareTo(b.minute));
  final before = [for (final m in meals) if (m.minute < run) m];
  final after = [for (final m in meals) if (m.minute >= run) m];
  final at = run - kSnackBefore;
  final light = snack &&
      at >= kSnackEarliest &&
      now <= run - kSnackLatest &&
      !before.any((m) => m.minute >= run - kSnackEmpty && (m.done || m.minute >= now - kFuelLate));
  final then = after.where((m) => !m.done).firstOrNull ?? after.firstOrNull;
  final room = kFuelMost - 1 - (light ? 1 : 0) - (then == null ? 0 : 1);
  final early = [
    ...before.skip(before.length > room ? before.length - room : 0),
    if (light) FuelStop(FuelKind.snack, at),
  ]..sort((a, b) => a.minute.compareTo(b.minute));
  final stops = [...early, FuelStop(FuelKind.run, run), ?then];
  final next = stops.indexWhere((s) => !s.done && (s.kind == FuelKind.run || s.minute >= now - kFuelLate));
  return FuelDay(stops, next);
}
