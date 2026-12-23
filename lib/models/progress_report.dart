enum ProgressKind { weekly, monthly, milestone }

class ReportWorkout {
  const ReportWorkout(this.day,
      {this.seconds = 0, this.muscles = const {}, this.lifts = const {}, this.runKm = 0, this.runSec = 0, this.timedKm = 0});

  final DateTime day;
  final int seconds;
  final Map<String, int> muscles;
  final Map<String, double> lifts;
  final double runKm;
  final int runSec;
  final double timedKm;
}

class ReportLog {
  const ReportLog({
    this.workouts = const [],
    this.weights = const [],
    this.sleep = const {},
    this.food = const {},
    this.other = const {},
    this.medals = const [],
  });

  final List<ReportWorkout> workouts;
  final List<(DateTime, double)> weights;
  final Map<DateTime, double> sleep;
  final Set<DateTime> food;
  final Set<DateTime> other;
  final List<(DateTime, String)> medals;

  Set<DateTime> get days => {
        for (final w in workouts) w.day,
        for (final w in weights) w.$1,
        ...sleep.keys,
        ...food,
        ...other,
      };
}

class ProgressPeriod {
  const ProgressPeriod(this.kind, this.from, this.to, {this.months = 0});

  final ProgressKind kind;
  final DateTime from;
  final DateTime to;
  final int months;

  DateTime get due => to;
  DateTime get last => addDays(to, -1);

  String get id => switch (kind) {
        ProgressKind.weekly => 'w:${dayId(from)}',
        ProgressKind.monthly => 'm:${dayId(from).substring(0, 7)}',
        ProgressKind.milestone => 's:$months',
      };

  int get rank => switch (kind) {
        ProgressKind.weekly => 0,
        ProgressKind.monthly => 1,
        ProgressKind.milestone => 1 + months,
      };
}

enum NextStep { keepGoing, twoWorkouts, addMuscle, tryWorkout }

class ProgressReport {
  const ProgressReport({
    required this.period,
    required this.workouts,
    required this.seconds,
    required this.activeDays,
    required this.foodDays,
    required this.muscles,
    required this.runs,
    required this.runKm,
    required this.weights,
    required this.medals,
    required this.weeksInARow,
    required this.buckets,
    required this.bucketStarts,
    required this.lifts,
    this.workoutsBefore,
    this.secondsBefore,
    this.best,
    this.pace,
    this.sleep,
    this.sleepHabit,
    this.next,
    this.nextMuscle,
    this.quieter = false,
  });

  final ProgressPeriod period;
  final int workouts;
  final int seconds;
  final int activeDays;
  final int foodDays;
  final List<(String, int)> muscles;
  final int runs;
  final double runKm;
  final List<(DateTime, double)> weights;
  final List<String> medals;
  final int weeksInARow;
  final List<int> buckets;
  final List<DateTime> bucketStarts;
  final List<({String id, double then, double now})> lifts;
  final int? workoutsBefore;
  final int? secondsBefore;
  final ({String id, double then, double now})? best;
  final ({double then, double now})? pace;
  final double? sleep;
  final ({int rested, int short})? sleepHabit;
  final NextStep? next;
  final String? nextMuscle;
  final bool quieter;
}

const kWindowDays = 28;
const kMilestoneFreshDays = 31;
const kBigMuscles = ['chest', 'back', 'quads', 'shoulders', 'abdomen'];

DateTime addDays(DateTime d, int n) => DateTime(d.year, d.month, d.day + n);

int calendarDays(DateTime a, DateTime b) =>
    DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

DateTime addMonths(DateTime d, int n) {
  final last = DateTime(d.year, d.month + n + 1, 0).day;
  return DateTime(d.year, d.month + n, d.day < last ? d.day : last);
}

String dayId(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime weekStartOf(DateTime d, int weekStartDay) => addDays(d, -((d.weekday - weekStartDay + 7) % 7));

int milestoneMonths(int i) => i < 4 ? (i + 1) * 3 : (i - 2) * 12;

DateTime? startOfLogging(ReportLog log, DateTime today) {
  DateTime? first;
  for (final d in log.days) {
    if (d.isAfter(today)) continue;
    if (first == null || d.isBefore(first)) first = d;
  }
  return first;
}

bool _inside(DateTime d, DateTime from, DateTime to) => !d.isBefore(from) && d.isBefore(to);

bool _enough(ProgressPeriod p, int workouts, Set<DateTime> days) => switch (p.kind) {
      ProgressKind.weekly => workouts >= 1 || days.length >= 3,
      ProgressKind.monthly => workouts >= 3 || days.length >= 8,
      ProgressKind.milestone =>
        (workouts >= 8 || days.length >= 24) && days.any((d) => !d.isBefore(addDays(p.to, -30))),
    };

List<ProgressPeriod> reportPeriods(ReportLog log, DateTime today, {int weekStartDay = DateTime.monday}) {
  final start = startOfLogging(log, today);
  if (start == null) return const [];
  final all = <ProgressPeriod>[];
  for (var w = weekStartOf(start, weekStartDay); !addDays(w, 7).isAfter(today); w = addDays(w, 7)) {
    all.add(ProgressPeriod(ProgressKind.weekly, w, addDays(w, 7)));
  }
  for (var m = DateTime(start.year, start.month); !DateTime(m.year, m.month + 1).isAfter(today); m = DateTime(m.year, m.month + 1)) {
    all.add(ProgressPeriod(ProgressKind.monthly, m, DateTime(m.year, m.month + 1)));
  }
  for (var i = 0; !addMonths(start, milestoneMonths(i)).isAfter(today); i++) {
    final n = milestoneMonths(i);
    all.add(ProgressPeriod(ProgressKind.milestone, start, addMonths(start, n), months: n));
  }
  final days = log.days.toList()..sort();
  final trained = [for (final w in log.workouts) w.day]..sort();
  int firstAt(List<DateTime> list, DateTime d) {
    var lo = 0, hi = list.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      list[mid].isBefore(d) ? lo = mid + 1 : hi = mid;
    }
    return lo;
  }

  final out = [
    for (final p in all)
      if (_enough(p, firstAt(trained, p.to) - firstAt(trained, p.from),
          days.sublist(firstAt(days, p.from), firstAt(days, p.to)).toSet()))
        p,
  ]..sort((a, b) {
      final byDue = b.due.compareTo(a.due);
      return byDue != 0 ? byDue : b.rank.compareTo(a.rank);
    });
  return out;
}

bool isFresh(ProgressPeriod p, DateTime today, int weekStartDay) => switch (p.kind) {
      ProgressKind.weekly => p.due == weekStartOf(today, weekStartDay),
      ProgressKind.monthly => p.due == DateTime(today.year, today.month),
      ProgressKind.milestone => calendarDays(p.due, today) <= kMilestoneFreshDays,
    };

({ProgressPeriod? show, List<ProgressPeriod> covered}) dueReport(
  List<ProgressPeriod> periods,
  DateTime today, {
  int weekStartDay = DateTime.monday,
  Set<String> seen = const {},
  Set<ProgressKind> off = const {},
  DateTime? since,
}) {
  final fresh = [
    for (final p in periods)
      if (!off.contains(p.kind) &&
          !seen.contains(p.id) &&
          !p.due.isAfter(today) &&
          (since == null || !p.due.isBefore(since)) &&
          isFresh(p, today, weekStartDay))
        p,
  ];
  if (fresh.isEmpty) return (show: null, covered: const []);
  return (show: fresh.reduce((a, b) => b.rank > a.rank ? b : a), covered: fresh);
}

ProgressReport buildReport(ReportLog log, ProgressPeriod p, {int weekStartDay = DateTime.monday}) {
  final from = p.from, to = p.to;
  List<ReportWorkout> between(DateTime a, DateTime b) =>
      [for (final w in log.workouts) if (_inside(w.day, a, b)) w]..sort((x, y) => x.day.compareTo(y.day));
  final list = between(from, to);
  final milestone = p.kind == ProgressKind.milestone;
  final start = startOfLogging(log, addDays(to, -1)) ?? from;

  int seconds(List<ReportWorkout> l) => l.fold(0, (a, w) => a + w.seconds);

  Map<String, double> bestLifts(List<ReportWorkout> l) {
    final out = <String, double>{};
    for (final w in l) {
      for (final e in w.lifts.entries) {
        if (e.value > (out[e.key] ?? 0)) out[e.key] = e.value;
      }
    }
    return out;
  }

  List<({String id, double then, double now})> gains(List<ReportWorkout> a, List<ReportWorkout> b) {
    final then = bestLifts(a), now = bestLifts(b);
    final out = [
      for (final e in now.entries)
        if (then[e.key] case final old? when e.value > old + 0.05) (id: e.key, then: old, now: e.value),
    ]..sort((x, y) => (y.now / y.then).compareTo(x.now / x.then));
    return out;
  }

  int? workoutsBefore, secondsBefore;
  var lifts = const <({String id, double then, double now})>[];
  ({String id, double then, double now})? best;
  ({double then, double now})? pace;
  var quieter = false;

  if (p.kind == ProgressKind.monthly) {
    final prevFrom = DateTime(from.year, from.month - 1);
    if (!start.isAfter(prevFrom)) {
      final before = between(prevFrom, from);
      workoutsBefore = before.length;
      secondsBefore = seconds(before);
      quieter = list.length < before.length;
      best = gains(before, list).firstOrNull;
    }
  }
  if (milestone) {
    final early = between(from, addDays(from, kWindowDays));
    final late = between(addDays(to, -kWindowDays), to);
    lifts = gains(early, late).take(3).toList();
    double? paceOf(List<ReportWorkout> l) {
      final km = l.fold(0.0, (a, w) => a + w.timedKm);
      return km <= 0 ? null : l.fold(0, (a, w) => a + w.runSec) / km;
    }

    final a = paceOf(early), b = paceOf(late);
    if (a != null && b != null) pace = (then: a, now: b);
    quieter = early.isNotEmpty && late.length < early.length;
  }

  final muscles = <String, int>{};
  for (final w in list) {
    w.muscles.forEach((k, v) => muscles[k] = (muscles[k] ?? 0) + v);
  }
  final sorted = [for (final e in muscles.entries) if (e.value > 0) (e.key, e.value)]
    ..sort((a, b) => b.$2.compareTo(a.$2));

  final weights = [for (final w in log.weights) if (_inside(w.$1, from, to)) w]..sort((a, b) => a.$1.compareTo(b.$1));
  final nights = [for (final e in log.sleep.entries) if (_inside(e.key, from, to)) e.value];
  final food = log.food.where((d) => _inside(d, from, to)).length;

  final bucketStarts = <DateTime>[];
  if (milestone) {
    final monthly = p.months > 3;
    for (var b = monthly ? DateTime(from.year, from.month) : weekStartOf(from, weekStartDay);
        b.isBefore(to);
        b = monthly ? DateTime(b.year, b.month + 1) : addDays(b, 7)) {
      bucketStarts.add(b);
    }
  } else if (p.kind == ProgressKind.monthly) {
    for (var b = weekStartOf(from, weekStartDay); b.isBefore(to); b = addDays(b, 7)) {
      bucketStarts.add(b);
    }
  }
  final buckets = [
    for (var i = 0; i < bucketStarts.length; i++)
      list
          .where((w) =>
              !w.day.isBefore(bucketStarts[i]) &&
              (i + 1 == bucketStarts.length || w.day.isBefore(bucketStarts[i + 1])))
          .length,
  ];

  final trainedWeeks = {for (final w in log.workouts) if (w.day.isBefore(to)) weekStartOf(w.day, weekStartDay)};
  var week = weekStartOf(addDays(to, -1), weekStartDay);
  if (!trainedWeeks.contains(week)) week = addDays(week, -7);
  var inRow = 0;
  while (trainedWeeks.contains(week)) {
    inRow++;
    week = addDays(week, -7);
  }

  ({int rested, int short})? habit;
  if (milestone) {
    final trained = {for (final w in list) w.day};
    var rested = 0, restedTrained = 0, short = 0, shortTrained = 0;
    for (final e in log.sleep.entries) {
      if (!_inside(e.key, from, to)) continue;
      final did = trained.contains(e.key);
      if (e.value >= 7) {
        rested++;
        if (did) restedTrained++;
      } else {
        short++;
        if (did) shortTrained++;
      }
    }
    if (rested >= 10 && short >= 10) {
      final a = (restedTrained * 100 / rested).round(), b = (shortTrained * 100 / short).round();
      if (a - b >= 20) habit = (rested: a, short: b);
    }
  }

  NextStep? next;
  String? nextMuscle;
  if (milestone) {
    if (list.isEmpty) {
      next = NextStep.tryWorkout;
    } else if (list.length * 7 < calendarDays(from, to) * 2) {
      next = NextStep.twoWorkouts;
    } else {
      final total = sorted.fold(0, (a, m) => a + m.$2);
      nextMuscle = total == 0 ? null : kBigMuscles.where((m) => (muscles[m] ?? 0) * 20 < total).firstOrNull;
      next = nextMuscle == null ? NextStep.keepGoing : NextStep.addMuscle;
    }
  }

  return ProgressReport(
    period: p,
    workouts: list.length,
    seconds: seconds(list),
    activeDays: {for (final w in list) w.day}.length,
    foodDays: food,
    muscles: sorted,
    runs: list.where((w) => w.runKm > 0 || w.runSec > 0).length,
    runKm: list.fold(0.0, (a, w) => a + w.runKm),
    weights: weights,
    medals: [for (final m in log.medals) if (_inside(m.$1, from, to)) m.$2],
    weeksInARow: inRow,
    buckets: buckets,
    bucketStarts: bucketStarts,
    lifts: lifts,
    workoutsBefore: workoutsBefore,
    secondsBefore: secondsBefore,
    best: best,
    pace: pace,
    sleep: nights.length < 5 ? null : nights.reduce((a, b) => a + b) / nights.length,
    sleepHabit: habit,
    next: next,
    nextMuscle: nextMuscle,
    quieter: quieter,
  );
}

const kStoryPages = 5;
const kPageFill = 0.45;

List<List<int>> packPages(List<double> heights, double room, {double gap = 12}) {
  final n = heights.length;
  if (n == 0) return const [];
  var best = <List<int>>[];
  var least = double.infinity;
  for (var cuts = 0; cuts < 1 << (n - 1); cuts++) {
    final pages = <List<int>>[
      [0]
    ];
    for (var i = 1; i < n; i++) {
      cuts & (1 << (i - 1)) == 0 ? pages.last.add(i) : pages.add([i]);
    }
    if (pages.length > kStoryPages) continue;
    var cost = 0.0;
    for (final page in pages) {
      final tall = page.fold(0.0, (a, i) => a + heights[i]) + gap * (page.length - 1);
      final over = tall - room;
      if (over > 0) cost += 1000 + over * 10;
      if (pages.length > 1 && tall < room * kPageFill) cost += 1e7 + (room * kPageFill - tall);
      if (over < 0) cost += over * over / room / 10;
    }
    if (pages.length > 1 && pages.last.length == 1) cost += 1e7;
    if (cost < least) {
      least = cost;
      best = pages;
    }
  }
  return best;
}
