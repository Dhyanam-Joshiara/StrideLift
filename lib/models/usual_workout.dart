import 'dart:math' as math;

const kUsualWeeks = 6;
const kUsualWorkoutDays = 3;
const kUsualShare = 0.6;

typedef UsualDay = List<({String id, String primary, int sets})>;

typedef UsualWorkout = ({Map<String, int> sets, int days});

bool usualMatch(UsualDay day, Set<String> muscles) {
  var all = 0, mine = 0;
  final hit = <String>{};
  for (final e in day) {
    all += e.sets;
    if (!muscles.contains(e.primary)) continue;
    mine += e.sets;
    if (e.sets > 0) hit.add(e.primary);
  }
  final need = math.max(1, (math.min(muscles.length, 3) * 2 / 3).ceil());
  return all > 0 && mine >= all * kUsualShare && hit.length >= need;
}

UsualWorkout? usualWorkout(Iterable<UsualDay> newestFirst, {required Set<String> muscles, required bool Function(String id) usable}) {
  if (muscles.isEmpty) return null;
  final days = <Map<String, int>>[];
  for (final day in newestFirst) {
    if (days.length >= kUsualWorkoutDays) break;
    if (!usualMatch(day, muscles)) continue;
    final mine = <String, int>{};
    for (final e in day) {
      if (e.sets > 0 && muscles.contains(e.primary) && usable(e.id)) mine[e.id] = (mine[e.id] ?? 0) + e.sets;
    }
    if (mine.isNotEmpty) days.add(mine);
  }
  if (days.isEmpty) return null;
  final ids = {for (final d in days) ...d.keys};
  var keep = [for (final id in ids) if (days.where((d) => d.containsKey(id)).length >= 2) id];
  var used = days.length;
  if (keep.length * 2 < days.first.length) {
    keep = days.first.keys.toList();
    used = 1;
  }
  final from = days.take(used).toList();

  double place(String id) {
    var sum = 0.0;
    var n = 0;
    for (final d in from) {
      final at = d.keys.toList().indexOf(id);
      if (at < 0) continue;
      sum += at / math.max(1, d.length - 1);
      n++;
    }
    return sum / n;
  }

  int setsOf(String id) {
    final had = [for (final d in from) ?d[id]];
    if (had.length < 3) return had.first;
    return (had..sort())[had.length ~/ 2];
  }

  final latest = ids.toList();
  keep.sort((a, b) {
    final by = place(a).compareTo(place(b));
    return by != 0 ? by : latest.indexOf(a).compareTo(latest.indexOf(b));
  });
  return (sets: {for (final id in keep) id: setsOf(id)}, days: used);
}
