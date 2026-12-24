import 'dart:math' as math;

import 'muscle_parts.dart';

enum MissionArea { train, light, mind, food }

enum MissionTier { easy, normal, stretch }

enum MissionCare { none, steady, tired, off }

enum MissionKind {
  part(MissionArea.train),
  run(MissionArea.train),
  rep(MissionArea.train),
  fresh(MissionArea.train),
  back(MissionArea.train),
  walk(MissionArea.light),
  mobility(MissionArea.light),
  rest(MissionArea.light),
  sleep(MissionArea.mind),
  sleepLog(MissionArea.mind),
  mood(MissionArea.mind),
  sore(MissionArea.mind),
  note(MissionArea.mind),
  protein(MissionArea.food),
  breakfast(MissionArea.food),
  meals(MissionArea.food),
  water(MissionArea.food);

  const MissionKind(this.area);

  final MissionArea area;

  bool get moves => area == MissionArea.train || this == walk || this == mobility;
}

const kMissionsPerWeek = 3;
const kMissionWeeksKept = 26;
const kPartQuietWeeks = 4;
const kDoneFatigue = [60.0, 30.0, 12.0, 4.0, 0.0, 0.0];
const kMissedFatigue = [100.0, 70.0, 45.0, 25.0, 12.0, 6.0];

class Mission {
  const Mission(this.kind, this.target, this.tier, {this.part, this.done, this.swapped = false, this.dropped});

  final MissionKind kind;
  final int target;
  final MissionTier tier;
  final MusclePart? part;
  final DateTime? done;
  final bool swapped;
  final MissionKind? dropped;

  String get signature => '${kind.name}${part?.name ?? ''}$target';

  Mission tick(DateTime day) => Mission(kind, target, tier, part: part, done: day, swapped: swapped, dropped: dropped);

  Mission inPlaceOf(Mission old, {required bool byHand}) =>
      Mission(kind, target, tier, part: part, swapped: byHand || old.swapped, dropped: byHand ? old.kind : old.dropped);

  Map<String, dynamic> toJson(int slot) => {
        'id': '$slot',
        'k': kind.name,
        'n': target,
        't': tier.name,
        'p': ?part?.name,
        'at': ?done?.toIso8601String().substring(0, 10),
        if (swapped) 's': true,
        'x': ?dropped?.name,
      };

  static Mission? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final kind = MissionKind.values.asNameMap()[raw['k']];
    final n = raw['n'];
    final part = MusclePart.byName(raw['p']);
    if (kind == null || n is! num || n < 1 || (kind == MissionKind.part && part == null)) return null;
    return Mission(
      kind,
      n.toInt().clamp(1, 14),
      MissionTier.values.asNameMap()[raw['t']] ?? MissionTier.normal,
      part: part,
      done: DateTime.tryParse('${raw['at']}'),
      swapped: raw['s'] == true,
      dropped: MissionKind.values.asNameMap()[raw['x']],
    );
  }
}

class MissionWeek {
  const MissionWeek(this.start, this.end, this.items, {this.eased = false});

  final DateTime start;
  final DateTime end;
  final List<Mission> items;
  final bool eased;

  bool holds(DateTime day) => !day.isBefore(start) && day.isBefore(end);

  int get doneCount => items.where((m) => m.done != null).length;

  bool get allDone => doneCount == items.length;

  Set<MissionKind> get shown => {for (final m in items) ...[m.kind, ?m.dropped]};

  String get signature => ([for (final m in items) m.signature]..sort()).join('|');

  MissionWeek withItems(List<Mission> next, {bool? eased}) => MissionWeek(start, end, next, eased: eased ?? this.eased);

  Map<String, dynamic> toJson() => {
        'end': end.toIso8601String().substring(0, 10),
        'm': [for (final (i, m) in items.indexed) m.toJson(i)],
        if (eased) 'e': true,
      };

  static MissionWeek? fromJson(Object? key, Object? raw) {
    final start = DateTime.tryParse('$key');
    if (start == null || raw is! Map) return null;
    final end = DateTime.tryParse('${raw['end']}');
    final items = [for (final m in raw['m'] is List ? raw['m'] as List : const []) ?Mission.fromJson(m)];
    if (end == null || !end.isAfter(start) || items.isEmpty) return null;
    return MissionWeek(start, end, items.take(kMissionsPerWeek).toList(), eased: raw['e'] == true);
  }
}

typedef MissingPart = ({MusclePart part, int? days});

class MissionFacts {
  const MissionFacts({
    this.daysLeft = 7,
    this.trainLeft = 0,
    this.weeksKnown = 1,
    this.care = MissionCare.none,
    this.easing = false,
    this.lifts = false,
    this.liftSessions = 0,
    this.activePerWeek = 0,
    this.gapDays,
    this.parts = const [],
    this.runsLast = 0,
    this.runRoomKm = 0,
    this.runsPlanned,
    this.newExercise = false,
    this.repeats = false,
    this.walks = 0,
    this.mobility = 0,
    this.nights = 0,
    this.goodNights = 0,
    this.moods = 0,
    this.notes = 0,
    this.asksSore = false,
    this.foodDays = 0,
    this.breakfastOk = false,
    this.breakfasts = 0,
    this.fullDays = 0,
    this.proteinOk = false,
    this.proteinDays = 0,
    this.proteinShare = 0,
    this.waterOk = false,
    this.waterDays = 0,
    this.waterGoalDays = 0,
    this.blocked = const {},
    this.soFar = const {},
  });

  final int daysLeft;
  final int trainLeft;
  final int weeksKnown;
  final MissionCare care;
  final bool easing;
  final bool lifts;
  final int liftSessions;
  final double activePerWeek;
  final int? gapDays;
  final List<MissingPart> parts;
  final int runsLast;
  final double runRoomKm;
  final int? runsPlanned;
  final bool newExercise;
  final bool repeats;
  final int walks;
  final int mobility;
  final int nights;
  final int goodNights;
  final int moods;
  final int notes;
  final bool asksSore;
  final int foodDays;
  final bool breakfastOk;
  final int breakfasts;
  final int fullDays;
  final bool proteinOk;
  final int proteinDays;
  final double proteinShare;
  final bool waterOk;
  final int waterDays;
  final int waterGoalDays;
  final Set<MissionKind> blocked;
  final Map<MissionKind, int> soFar;

  int get freeLeft => math.max(0, daysLeft - trainLeft);

  int get spareDays => daysLeft > 2 ? daysLeft - 1 : daysLeft;

  double perWeek(int count) => math.min(7.0, count / math.max(1, weeksKnown));
}

class MissionPick {
  const MissionPick(this.mission, this.score);

  final Mission mission;
  final double score;
}

const _pairsApart = {
  (MissionKind.sleep, MissionKind.sleepLog),
  (MissionKind.breakfast, MissionKind.meals),
  (MissionKind.rest, MissionKind.run),
  (MissionKind.back, MissionKind.rest),
};

bool _apart(MissionKind a, MissionKind b) => _pairsApart.contains((a, b)) || _pairsApart.contains((b, a));

bool missionAllowed(MissionKind kind, MissionFacts f, {int target = 1, MissionTier tier = MissionTier.normal}) => switch (f.care) {
      MissionCare.none => !(f.easing && tier == MissionTier.stretch && kind.moves),
      MissionCare.steady =>
        !const {MissionKind.run, MissionKind.rep, MissionKind.walk, MissionKind.back}.contains(kind) &&
            !(kind.moves && tier == MissionTier.stretch),
      MissionCare.tired => !kind.moves || (kind == MissionKind.mobility && target == 1),
      MissionCare.off => !kind.moves,
    };

bool missionReachable(Mission m, MissionFacts f) {
  final open = m.target - (f.soFar[m.kind] ?? 0);
  if (open <= 0) return false;
  final spare = f.spareDays;
  return switch (m.kind) {
    MissionKind.part || MissionKind.rep || MissionKind.fresh => f.trainLeft >= 1,
    MissionKind.back => f.daysLeft >= 2 || (f.daysLeft == 1 && f.trainLeft >= 1),
    MissionKind.run => open <= spare && (f.runsPlanned != null || m.tier != MissionTier.stretch || f.freeLeft >= 2),
    MissionKind.walk => open <= f.freeLeft && open <= spare,
    MissionKind.rest => open <= f.freeLeft && f.daysLeft > open,
    MissionKind.sore => f.trainLeft >= 1 && f.daysLeft >= 3 && open <= f.daysLeft - 2,
    _ => open <= spare,
  };
}

int _jitter(DateTime week, Mission m) {
  var h = (week.year * 372 + week.month * 31 + week.day) * 2654435761 + m.kind.index * 40503 + m.tier.index * 9973 + (m.part?.index ?? 0) * 7919;
  h &= 0x7fffffff;
  h = ((h ^ (h >> 15)) * 48271) & 0x7fffffff;
  h ^= h >> 13;
  return h % 24;
}

List<MissionPick> missionChoices(MissionFacts f, {required DateTime week, List<MissionWeek> before = const []}) {
  final out = <MissionPick>[];
  final late = [...before]..sort((a, b) => b.start.compareTo(a.start));

  int weeksAgo(MissionWeek w) => (week.difference(w.start).inHours / 168).round();

  double fatigue(MissionKind kind) {
    var cost = 0.0;
    for (final w in late) {
      final ago = weeksAgo(w);
      if (ago < 1 || ago > kDoneFatigue.length) continue;
      for (final m in w.items) {
        if (m.kind == kind) cost += (m.done == null ? kMissedFatigue : kDoneFatigue)[ago - 1];
        if (m.dropped == kind) cost += 40;
      }
    }
    return cost;
  }

  bool shownLately(MusclePart part) =>
      late.any((w) => weeksAgo(w) >= 1 && weeksAgo(w) <= kPartQuietWeeks && w.items.any((m) => m.part == part));

  void add(MissionKind kind, MissionTier tier, int target, double need, {MusclePart? part}) {
    final m = Mission(kind, target, tier, part: part);
    if (target < 1 || f.blocked.contains(kind)) return;
    if (!missionAllowed(kind, f, target: target, tier: tier) || !missionReachable(m, f)) return;
    out.add(MissionPick(m, need + _jitter(week, m) - fatigue(kind)));
  }

  void days(MissionKind kind, double usual, double need, {int floor = 2, int cap = 5}) {
    final now = usual.floor();
    final more = (now + 1).clamp(floor, cap), most = math.min(math.max(more + 1, now + 2), cap + 1);
    if (now >= floor) add(kind, MissionTier.easy, math.min(now, math.min(cap, f.spareDays + (f.soFar[kind] ?? 0))), need - 12);
    if (more > now) add(kind, MissionTier.normal, more, need);
    if (most > now) add(kind, MissionTier.stretch, most, need);
  }

  void often(MissionKind kind, double usual) {
    if (usual >= 2) return days(kind, usual, 40);
    add(kind, MissionTier.easy, 2, 42);
    add(kind, MissionTier.normal, 4, 38);
    if (usual >= 1) add(kind, MissionTier.stretch, 5, 38);
  }

  final away = (f.gapDays ?? 0) >= 14;
  if (away) add(MissionKind.back, MissionTier.easy, 1, 160);
  if (f.lifts && f.liftSessions >= 3 && !away) {
    for (final p in f.parts.where((p) => !shownLately(p.part)).take(2)) {
      final need = 62 + math.min(p.days ?? 28, 28) / 2;
      add(MissionKind.part, MissionTier.normal, 2, need, part: p.part);
      add(MissionKind.part, MissionTier.stretch, 4, need - 4, part: p.part);
    }
    if (f.newExercise) {
      add(MissionKind.fresh, MissionTier.normal, 1, 48);
      add(MissionKind.fresh, MissionTier.stretch, 2, 44);
    }
    if (f.repeats) add(MissionKind.rep, MissionTier.stretch, 1, 60);
  }
  if (f.runsPlanned case final n? when n > 0) {
    add(MissionKind.run, MissionTier.normal, n, 60);
  } else if (f.runsLast >= 1 && f.runsPlanned == null) {
    if (f.runsLast >= 2) add(MissionKind.run, MissionTier.normal, math.min(f.runsLast, 6), 46);
    if (f.runsLast <= 4 && f.runRoomKm >= 1.5) add(MissionKind.run, MissionTier.stretch, f.runsLast + 1, 68);
  }
  final walked = f.perWeek(f.walks);
  add(MissionKind.walk, MissionTier.easy, 1, 52 - math.min(20, walked * 8));
  if (walked >= 0.5) add(MissionKind.walk, MissionTier.normal, 2, 50);
  if (walked >= 1) add(MissionKind.walk, MissionTier.stretch, 3, 46);
  final stretched = f.perWeek(f.mobility);
  add(MissionKind.mobility, MissionTier.easy, 1, f.mobility == 0 ? 56 : 46);
  add(MissionKind.mobility, MissionTier.normal, 2, f.mobility == 0 ? 34 : 48);
  if (stretched >= 0.25) add(MissionKind.mobility, MissionTier.stretch, 3, 48);
  if (f.care == MissionCare.off || f.care == MissionCare.tired) {
    add(MissionKind.rest, MissionTier.easy, 2, 90);
  } else if (f.activePerWeek >= 5.5) {
    add(MissionKind.rest, MissionTier.easy, 1, 66);
  }

  final good = f.perWeek(f.goodNights);
  if (f.nights >= 4 && f.goodNights >= 2 && good < 6.5) days(MissionKind.sleep, good, 48 + (7 - good) * 4);
  if (f.perWeek(f.nights) < 3) often(MissionKind.sleepLog, f.perWeek(f.nights));
  often(MissionKind.mood, f.perWeek(f.moods));
  if (f.asksSore && !away) add(MissionKind.sore, MissionTier.easy, 1, 52);
  add(MissionKind.note, MissionTier.easy, 1, f.notes == 0 ? 36 : 30);

  if (f.foodDays >= 2) {
    final morning = f.perWeek(f.breakfasts);
    if (f.breakfastOk && morning < 5.5) days(MissionKind.breakfast, morning, 46 + (6 - morning) * 3, cap: 4);
    final full = f.perWeek(f.fullDays);
    if (f.breakfastOk && full < 4) {
      add(MissionKind.meals, MissionTier.normal, full.floor() + 1, 50);
      add(MissionKind.meals, MissionTier.stretch, full.floor() + 2, 50);
    }
    final fed = f.perWeek(f.proteinDays);
    if (f.proteinOk && fed < 6 && (f.proteinDays >= 1 || f.proteinShare >= 0.7)) days(MissionKind.protein, fed, 58, cap: 4);
    if (f.proteinOk && f.proteinDays == 0 && f.proteinShare >= 0.5 && f.proteinShare < 0.7) {
      add(MissionKind.protein, MissionTier.normal, 1, 52);
    }
  }
  if (f.waterOk && f.waterDays >= 3) {
    final drunk = f.perWeek(f.waterGoalDays);
    if (drunk < 6) days(MissionKind.water, drunk, 44, cap: 4);
  }
  return out;
}

double _areaCost(MissionArea area, MissionFacts f) => switch (area) {
      MissionArea.train => f.activePerWeek >= 3 ? 24 : 55,
      MissionArea.food => 40,
      _ => 46,
    };

List<MissionTier> missionTiers(MissionCare care) => switch (care) {
      MissionCare.tired || MissionCare.off => const [MissionTier.easy, MissionTier.easy, MissionTier.normal],
      _ => MissionTier.values,
    };

List<Mission> pickMissions(MissionFacts f, {required DateTime week, List<MissionWeek> before = const []}) {
  final all = missionChoices(f, week: week, before: before);
  final used = {for (final w in before) if (w.start != week) w.signature};
  final want = missionTiers(f.care);
  (double, List<Mission>)? best;
  (double, List<Mission>)? repeated;
  for (var a = 0; a < all.length; a++) {
    for (var b = a + 1; b < all.length; b++) {
      if (!_fit(all[a].mission, all[b].mission, f)) continue;
      for (var c = b + 1; c < all.length; c++) {
        if (!_fit(all[a].mission, all[c].mission, f) || !_fit(all[b].mission, all[c].mission, f)) continue;
        final trio = [all[a], all[b], all[c]]..sort((x, y) => x.mission.tier.index.compareTo(y.mission.tier.index));
        var score = 0.0;
        for (var i = 0; i < 3; i++) {
          score += trio[i].score - 38 * (trio[i].mission.tier.index - want[i].index).abs();
        }
        for (final (x, y) in [(0, 1), (0, 2), (1, 2)]) {
          final area = trio[x].mission.kind.area;
          if (area == trio[y].mission.kind.area) score -= _areaCost(area, f);
        }
        final items = [for (final p in trio) p.mission];
        final sign = ([for (final m in items) m.signature]..sort()).join('|');
        if (used.contains(sign)) {
          if (repeated == null || score > repeated.$1) repeated = (score, items);
        } else if (best == null || score > best.$1) {
          best = (score, items);
        }
      }
    }
  }
  final found = best ?? repeated;
  if (found != null) return found.$2;
  final left = [...all]..sort((x, y) => y.score.compareTo(x.score));
  final out = <Mission>[];
  for (final p in left) {
    if (out.length < kMissionsPerWeek && out.every((m) => _fit(m, p.mission, f))) out.add(p.mission);
  }
  return out;
}

bool _fit(Mission a, Mission b, MissionFacts f) {
  if (a.kind == b.kind || _apart(a.kind, b.kind)) return false;
  int free(Mission m) => switch (m.kind) {
        MissionKind.walk => m.target - (f.soFar[m.kind] ?? 0),
        MissionKind.run when m.tier == MissionTier.stretch => 1,
        _ => 0,
      };
  final need = free(a) + free(b);
  return need == 0 || need <= f.freeLeft;
}

Mission? swapMission(MissionFacts f, MissionWeek now, int slot, {List<MissionWeek> before = const []}) {
  final old = now.items[slot];
  final others = [for (final (i, m) in now.items.indexed) if (i != slot) m];
  final used = {for (final w in before) if (w.start != now.start) w.signature};
  MissionPick? best;
  double worth(MissionPick p) =>
      p.score -
      38 * (p.mission.tier.index - old.tier.index).abs() -
      others.where((m) => m.kind.area == p.mission.kind.area).length * _areaCost(p.mission.kind.area, f);
  for (final p in missionChoices(f, week: now.start, before: before)) {
    if (now.shown.contains(p.mission.kind) || !others.every((m) => _fit(m, p.mission, f))) continue;
    final sign = ([p.mission.signature, for (final m in others) m.signature]..sort()).join('|');
    if (used.contains(sign)) continue;
    if (best == null || worth(p) > worth(best)) best = p;
  }
  return best?.mission;
}

List<Mission> easeMissions(MissionFacts f, MissionWeek now, {List<MissionWeek> before = const []}) {
  var week = now;
  for (var i = 0; i < now.items.length; i++) {
    final m = week.items[i];
    if (m.done != null || missionAllowed(m.kind, f, target: m.target, tier: m.tier)) continue;
    final next = swapMission(f, week, i, before: before);
    final items = [...week.items];
    if (next == null) continue;
    items[i] = next.inPlaceOf(m, byHand: false);
    week = week.withItems(items);
  }
  return week.items;
}
