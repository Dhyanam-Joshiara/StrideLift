import 'dart:math' as math;

import 'interval_plan.dart';
import 'race_data.dart';
import 'run_plan.dart';

enum RaceWork { swim, ride, run, strength, stations }

enum RaceFeel { easy, steady, hard }

enum RaceTag { plain, skill, long, blocks, afterRide, dress, practice, race }

class RacePart {
  const RacePart(this.work, this.minutes, {this.feel = RaceFeel.easy, this.tag = RaceTag.plain, this.run, this.mix});

  final RaceWork work;
  final int minutes;
  final RaceFeel feel;
  final RaceTag tag;
  final PlannedRun? run;
  final StationMix? mix;

  int get runMinutes => work == RaceWork.run ? minutes : mix?.runMinutes ?? 0;
}

class StationMix {
  const StationMix(this.rounds, {this.warm = 480, this.cool = 300});

  final List<StationRound> rounds;
  final int warm;
  final int cool;

  static const _secPerKm = 390;

  int get meters => rounds.fold(0, (a, r) => a + r.meters);
  int get runMinutes => ((warm + cool + meters * _secPerKm / 1000) / 60).round();
  int get minutes =>
      ((warm + cool + meters * _secPerKm / 1000 + rounds.fold(0.0, (a, r) => a + r.sec)) / 60).round();

  IntervalPlan guide({required bool indoor}) => IntervalPlan.guided([
        if (warm > 0) RunStep(RunStepKind.warmup, sec: warm),
        for (final (i, r) in rounds.indexed) ...[
          if (r.meters > 0) RunStep(RunStepKind.work, meters: r.meters, rep: i + 1),
          RunStep(RunStepKind.station, rep: i + 1),
        ],
        if (cool > 0) RunStep(RunStepKind.cooldown, sec: cool),
      ], stations: [for (final r in rounds) r.target], indoor: indoor);
}

class StationRound {
  const StationRound(this.meters, this.station, this.target, this.sec, {this.swapped = false});

  final int meters;
  final Station station;
  final StationTarget target;
  final double sec;
  final bool swapped;
}

enum RaceDayKind { swim, swimStrength, swimRun, ride, run, runStrength, longRun, brick, strength, runSkill, mix, rehearsal, easier, race }

class RaceSession {
  const RaceSession(this.kind, this.parts, {this.hard = false, this.big = false, this.strengthSet = 0});

  final RaceDayKind kind;
  final List<RacePart> parts;
  final bool hard;
  final bool big;
  final int strengthSet;

  bool get heavy => hard || big;
  bool get isRace => kind == RaceDayKind.race;
  int get minutes => parts.fold(0, (a, p) => a + p.minutes);
  int minutesOf(RaceWork w) => parts.fold(0, (a, p) => a + (p.work == w ? p.minutes : 0));
  int get runMinutes => parts.fold(0, (a, p) => a + p.runMinutes);
  PlannedRun? get run => parts.where((p) => p.work == RaceWork.run).firstOrNull?.run;
  StationMix? get mix => parts.where((p) => p.mix != null).firstOrNull?.mix;

  RaceSession? get easier {
    if (isRace || kind == RaceDayKind.easier) return null;
    final sport = parts.where((p) => p.work != RaceWork.strength).toList();
    if (sport.isEmpty) return rest;
    final main = sport.reduce((a, b) => b.minutes > a.minutes ? b : a);
    final minutes = math.min(60, math.max(20, fiveMinutes(main.minutes * .5)));
    if (main.work == RaceWork.stations || main.work == RaceWork.run) return easyDay(RaceWork.run, math.min(35, minutes));
    return easyDay(main.work, minutes);
  }

  static const rest = RaceSession(RaceDayKind.easier, []);

  static RaceSession easyDay(RaceWork work, int minutes) => RaceSession(RaceDayKind.easier, [
        RacePart(work, minutes, run: work == RaceWork.run ? RunPlan.flat(RunKind.easy, minutes) : null),
      ]);
}

int fiveMinutes(num m) => (m / 5).round() * 5;

typedef DatedSession = ({DateTime day, RaceSession session});

class RacePlan {
  const RacePlan({
    required this.kind,
    required this.weeks,
    required this.days,
    required this.from,
    this.size = RaceSize.gentle,
    this.first = 0,
    this.race,
    this.stationClass = StationClass.women,
    this.doubles = false,
    this.young = false,
    this.missing = const {},
    this.moves = const [],
    this.eases = const {},
    this.skipped = 0,
    this.pastDays = const [],
  });

  final RaceKind kind;
  final int weeks;
  final List<int> days;
  final DateTime from;
  final RaceSize size;
  final int first;
  final DateTime? race;
  final StationClass stationClass;
  final bool doubles;
  final bool young;
  final Set<Station> missing;
  final List<(DateTime, DateTime)> moves;
  final Map<DateTime, bool> eases;
  final int skipped;
  final List<PastDays> pastDays;

  static List<RaceSlot> slotsFor(RaceKind kind, int days) => (kind.tri ? kTriSlots : kStationSlots)[days]!;
  static List<int> usualDays(RaceKind kind, int days) => (kind.tri ? kTriDays : kStationDays)[days]!;

  List<RaceSlot> get slots => slotsFor(kind, days.length);
  RacePeaks get peaks => kRacePeaks[(kind, size)]!;
  DateTime get monday => runMonday(from);

  int get building => weeks - kind.taper.length;

  int get _tail => math.min(kind.taper.length, weeks - first - skipped - 1);

  List<int> get order => orderOf(first, weeks, skipped, skipped == 0 ? 0 : _tail);

  int get shownWeeks => skipped == 0 ? weeks : order.length;
  int shownWeek(int index) => skipped == 0 ? index + 1 : order.indexOf(index) + 1;

  bool restWeek(int i) => i < building && i > 1 && (building - 1 - i) % 4 == 3;

  int get _steps => [for (var i = 0; i < building; i++) if (!restWeek(i)) i].length - 1;

  double get startFactor => math.max(kind.floor, math.pow(1.075, -_steps).toDouble());

  double factor(int i) {
    if (i >= building) return kind.taper[math.min(i - building, kind.taper.length - 1)] * _reached;
    final grow = math.pow(1 / startFactor, 1 / math.max(1, _steps));
    final done = [for (var k = 0; k < i; k++) if (!restWeek(k)) k].length;
    if (restWeek(i)) return startFactor * math.pow(grow, done - 1) * .7;
    return startFactor * math.pow(grow, done).toDouble();
  }

  double get _reached => skipped == 0 ? 1 : [for (final i in order) if (i < building) factor(i)].fold(0, math.max);

  int _mostRun(int i) {
    if (i >= building) return 300;
    final grown = [for (var k = 0; k <= i; k++) if (!restWeek(k)) k].length;
    final can = kind.baseFor(weeks).runKm * kSlowMinPerKm * math.pow(kRunGrowth, math.max(1, grown));
    return restWeek(i) ? math.max(20, can * .8 ~/ 5 * 5) : math.max(25, can ~/ 5 * 5);
  }

  double _progress(int i) => ((factor(i) - kind.floor) / (1 - kind.floor)).clamp(0.0, 1.0);

  int _min(int peak, double f, int least) => math.max(least, fiveMinutes(peak * f));

  RaceSession sessionFor(RaceSlot slot, int index, {double scale = 1, bool light = false}) {
    final i = index.clamp(0, weeks - 1);
    final f = factor(i) * scale;
    final p = peaks;
    final easy = light || restWeek(i) || i >= building;
    final lifts = !(kind.tri && restWeek(i)) && (i < weeks - 2 || (kind == RaceKind.sprint || kind == RaceKind.stations) && i < weeks - 1);
    final set = i % 2;
    final most = _mostRun(i);
    final longRun = math.min(most, _min(p.longRun, f, 25)), easyRun = math.min(math.max(20, fiveMinutes(most * .8)), _min(p.easyRun, f, 20));

    RacePart swim(bool long) => RacePart(RaceWork.swim, _min(long ? p.swimLong : p.swimSkill, f, 20),
        tag: long ? RaceTag.long : RaceTag.skill);
    RacePart strength() => RacePart(RaceWork.strength, math.max(20, fiveMinutes(p.strength * (easy ? .7 : 1))),
        feel: kind.tri || easy ? RaceFeel.steady : RaceFeel.hard);
    RacePart run(int minutes, {RaceTag tag = RaceTag.plain}) => RacePart(RaceWork.run, minutes,
        tag: tag, run: RunPlan.flat(tag == RaceTag.long ? RunKind.long : RunKind.easy, minutes));

    switch (slot) {
      case RaceSlot.swimSkill || RaceSlot.swimLong:
        return RaceSession(RaceDayKind.swim, [swim(slot == RaceSlot.swimLong)]);
      case RaceSlot.swimStrength:
        final part = swim(days.length < 5);
        return RaceSession(lifts ? RaceDayKind.swimStrength : RaceDayKind.swim, [part, if (lifts) strength()],
            strengthSet: set);
      case RaceSlot.swimRun:
        return RaceSession(RaceDayKind.swimRun, [swim(true), run(easyRun)]);
      case RaceSlot.ride:
        final minutes = _min(p.ride, f, 25);
        final blocks = !easy && i >= 2;
        return RaceSession(
            RaceDayKind.ride,
            [
              RacePart(RaceWork.ride, minutes,
                  feel: blocks ? RaceFeel.steady : RaceFeel.easy, tag: blocks ? RaceTag.blocks : RaceTag.plain)
            ],
            hard: blocks);
      case RaceSlot.easyRun:
        return RaceSession(RaceDayKind.run, [run(easyRun)]);
      case RaceSlot.runStrength:
        return RaceSession(lifts ? RaceDayKind.runStrength : RaceDayKind.run,
            [run(easyRun), if (lifts) strength()],
            strengthSet: set);
      case RaceSlot.longRun:
        return RaceSession(RaceDayKind.longRun, [run(longRun, tag: RaceTag.long)], big: !light);
      case RaceSlot.run:
        if (easy || i < 1 || i.isEven) {
          return RaceSession(easy ? RaceDayKind.run : RaceDayKind.longRun, [run(longRun, tag: easy ? RaceTag.plain : RaceTag.long)],
              big: !easy);
        }
        final fast = _fastRun(i, f, longRun);
        return RaceSession(RaceDayKind.run,
            [RacePart(RaceWork.run, fast.minutes, feel: RaceFeel.hard, tag: RaceTag.blocks, run: fast)],
            hard: true);
      case RaceSlot.brick:
        final last = i == building - 1;
        final ride = p.longRide * f;
        final tag = last ? RaceTag.dress : RaceTag.long;
        final after = math.max(10, fiveMinutes(p.brickRun * f));
        return RaceSession(
            RaceDayKind.brick,
            [
              RacePart(RaceWork.ride, math.max(25, fiveMinutes(ride)), tag: tag),
              run(after, tag: RaceTag.afterRide),
            ],
            big: !light);
      case RaceSlot.gym:
        if (!lifts) return RaceSession(RaceDayKind.run, [run(20)]);
        return RaceSession(RaceDayKind.strength, [strength()], hard: !easy, strengthSet: set);
      case RaceSlot.skill:
        return RaceSession(RaceDayKind.runSkill, [
          run(easyRun),
          RacePart(RaceWork.stations, 15, tag: RaceTag.skill, mix: _skillMix(i)),
        ]);
      case RaceSlot.mix:
        final mix = mixFor(i, light: easy);
        final all = i == building - 1;
        return RaceSession(all ? RaceDayKind.rehearsal : RaceDayKind.mix, [
          RacePart(RaceWork.stations, mix.minutes,
              feel: easy ? RaceFeel.steady : RaceFeel.hard, tag: all ? RaceTag.dress : RaceTag.practice, mix: mix),
        ], big: !easy);
    }
  }

  PlannedRun _fastRun(int i, double f, int minutes) {
    final room = math.max(8, minutes - 15) * 60;
    final (push, rest) = i % 4 == 1 || room < 780 ? (60, 90) : (180, 120);
    final most = push == 60 ? 10 : 6;
    final n = ((room + rest) ~/ (push + rest)).clamp(3, most);
    final spare = math.max(0, fiveMinutes(minutes * .95) * 60 - 900 - n * push - (n - 1) * rest);
    return PlannedRun(RunKind.quality, RunPlan.reps(n, push, rest, warm: 600 + spare ~/ 2, cool: 300 + spare ~/ 2));
  }

  StationRound _round(Station s, int meters, double dose, double load) {
    final swap = missing.contains(s);
    final share = dose * (doubles ? .6 : 1);
    int near(int v, int step) => math.max(step, (v * share / step).round() * step);
    final target = swap
        ? StationTarget(s.swap,
            reps: s.swapReps == 0 ? 0 : near(s.swapReps, 5), sec: s.swapSec == 0 ? 0 : near(s.swapSec, 30))
        : StationTarget(s.id,
            meters: s.meters == 0
                ? 0
                : math.min(
                    s.meters,
                    near(s.meters, switch (s) {
                      Station.ski || Station.row => 100,
                      Station.sledPush || Station.sledPull => 25,
                      Station.carry => 50,
                      _ => 10,
                    })),
            reps: s.reps == 0 ? 0 : near(s.reps, 5),
            kg: s.kg(stationClass) == 0 ? 0 : _weight(s, young ? math.min(load, .6) : load));
    return StationRound(meters, s, target, s.sec * share + 20, swapped: swap);
  }

  double _weight(Station s, double load) {
    final kg = s.kg(young ? StationClass.women : stationClass);
    if (load >= .99 || s == Station.wallBall) return kg;
    double down(List<double> have) => have.lastWhere((x) => x <= kg * load + .01, orElse: () => have.first);
    return switch (s) {
      Station.carry => down(const [8, 10, 12, 16, 20, 24, 28, 32]),
      Station.lunge => down(const [5, 10, 15, 20, 25, 30]),
      _ => (kg * load / 5).floor() * 5.0,
    };
  }

  StationMix mixFor(int i, {bool light = false}) {
    final again = size == RaceSize.normal;
    final p = _progress(i);
    final load = p >= .7 ? 1.0 : (again ? .8 : .6) + (again ? .2 : .4) * p / .7;
    if (i == building - 1 && !light) {
      return StationMix([for (final s in Station.values) _round(s, again ? 800 : 500, .5, 1)]);
    }
    final rounds = light ? 3 : math.min(days.length < 4 ? 5 : 6, (again ? 4 : 3) + (p * 2.4).round());
    final meters = light ? 600 : (((again ? 750 : 600) + 400 * p) / 100).round() * 100;
    final dose = light ? .4 : (again ? .5 : .35) + (again ? .5 : .4) * p;
    final at = (i * 3) % Station.values.length;
    final picked = {for (var k = 0; k < rounds; k++) (at + k * (rounds > 4 ? 1 : 2) + (rounds > 4 ? 0 : k ~/ 4)) % 8}.toList()
      ..sort();
    return StationMix([
      for (final k in picked) _round(Station.values[k], math.min(1000, meters), dose, light ? math.min(load, .8) : load),
    ]);
  }

  StationMix _skillMix(int i) {
    final at = (i * 3 + 1) % Station.values.length;
    return StationMix([
      for (var k = 0; k < 3; k++) _round(Station.values[(at + k * 3) % 8], 0, .25, .5),
    ], warm: 0, cool: 0);
  }

  static StationMix raceMix(StationClass c, {bool doubles = false, bool young = false, Set<Station> missing = const {}}) {
    final plan = RacePlan(
        kind: RaceKind.stations, weeks: 8, days: const [1, 3, 5], from: DateTime(2026), stationClass: c, young: young, missing: missing);
    return StationMix([for (final s in Station.values) plan._round(s, 1000, 1, 1)], warm: 0, cool: 0);
  }

  RaceSession get raceSession => RaceSession(RaceDayKind.race, [
        if (kind.tri) ...[
          const RacePart(RaceWork.swim, 0, tag: RaceTag.race),
          const RacePart(RaceWork.ride, 0, tag: RaceTag.race),
          const RacePart(RaceWork.run, 0, tag: RaceTag.race),
        ] else
          RacePart(RaceWork.stations, 0, tag: RaceTag.race, mix: raceMix(stationClass, doubles: doubles, young: young, missing: missing)),
      ]);

  List<RaceSession> plainWeek(int i) => [for (final s in slots) sessionFor(s, i)];

  int weekMinutes(int i) => plainWeek(i).fold(0, (a, s) => a + s.minutes);

  ({double first, double peak, double usual}) get hours {
    final all = [for (final i in order) if (i < weeks - 1) weekMinutes(i) / 60];
    if (all.isEmpty) return (first: 0, peak: 0, usual: 0);
    return (first: all.first, peak: all.reduce(math.max), usual: all.reduce((a, b) => a + b) / all.length);
  }

  int longestIn(int i) => plainWeek(i).fold(0, (m, s) => math.max(m, s.minutesOf(RaceWork.run)));

  static int _safeFirst(RacePlan plan, int first, ({int run, int ride}) longest) {
    final base = plan.kind.baseFor(plan.weeks);
    final run = math.max(longest.run * kRunGrowth, base.runKm * kSlowMinPerKm);
    final ride = math.max(longest.ride * kRunGrowth, base.rideKm * 3);
    if (first == plan.weeks - 1) return first;
    var at = 0, topRun = 0, topRide = 0;
    for (var i = 0; i <= first; i++) {
      for (final s in plan.plainWeek(i)) {
        topRun = math.max(topRun, s.minutesOf(RaceWork.run));
        topRide = math.max(topRide, s.minutesOf(RaceWork.ride));
      }
      if (i > 0 && (topRun > run || topRide > ride)) return at;
      if (!plan.restWeek(i)) at = i;
    }
    return first;
  }

  static ({PlanStart start, DateTime from, int first, int skipped, int weeks, DateTime? better}) fitTo(
      RaceKind kind, int weeks, DateTime today,
      {DateTime? race, List<int>? days, RaceSize size = RaceSize.gentle, ({int run, int ride})? longest}) {
    final monday = runMonday(today);
    if (race == null) {
      final all = days ?? usualDays(kind, kind.usualDays);
      final left = all.where((d) => d >= today.weekday).length;
      return (
        start: PlanStart.now,
        from: left * 2 >= all.length ? today : addDays(monday, 7),
        first: 0,
        skipped: 0,
        weeks: weeks,
        better: null
      );
    }
    final have = daysApart(monday, runMonday(race)) ~/ 7 + 1;
    final use = kind.weekChoices.lastWhere((w) => w <= have, orElse: () => kind.weekChoices.first);
    final need = have >= weeks ? weeks : use;
    if (have > need) {
      return (start: PlanStart.later, from: addDays(monday, 7 * (have - need)), first: 0, skipped: 0, weeks: need, better: null);
    }
    final late = (need - have).clamp(0, need - 1);
    final first = longest == null
        ? late
        : _safeFirst(
            RacePlan(kind: kind, weeks: need, days: days ?? usualDays(kind, kind.usualDays), from: today, size: size),
            late,
            longest);
    return (
      start: have == need
          ? PlanStart.now
          : have >= kind.atLeast
              ? PlanStart.late
              : PlanStart.tooShort,
      from: today,
      first: first,
      skipped: late - first,
      weeks: need,
      better: have >= kind.atLeast ? null : addDays(race, 7 * (need - have)),
    );
  }

  int? weekOn(DateTime monday, bool Function(DateTime day) sick) {
    final at = daysApart(this.monday, monday) ~/ 7;
    if (at < 0) return null;
    var place = at;
    if (race == null) {
      for (var w = 0; w < at; w++) {
        if (_sickDays(addDays(this.monday, 7 * w), sick) >= 3) place--;
      }
    }
    return order.elementAtOrNull(place);
  }

  static int _sickDays(DateTime monday, bool Function(DateTime day) sick) =>
      [for (var d = 0; d < 7; d++) if (sick(addDays(monday, d))) d].length;

  bool _open(DateTime d) => !d.isBefore(from) && (race == null || d.isBefore(addDays(race!, -1)));

  RacePlan withDays(List<int> days, DateTime monday, bool Function(DateTime day) sick, bool Function(DateTime was, DateTime now) keep) =>
      copyWith(
          days: days,
          pastDays: this.monday.isBefore(monday) ? addPastDays(pastDays, monday, this.days) : pastDays,
          moves: movesForNewDays(
              was: this.days, now: days, monday: monday, moves: moves, free: (d) => !sick(d) && _open(d), keep: keep));

  List<DatedSession> weekSessions(DateTime monday, bool Function(DateTime day) sick) {
    final index = weekOn(monday, sick);
    if (index == null) return const [];
    final eased = _sickDays(addDays(monday, -7), sick) >= 3 && !monday.isBefore(from);
    final race = this.race;
    final out = <DateTime, RaceSession>{};
    final moved = <RaceSession>[], gone = <DateTime>[];
    for (final (n, weekday) in daysIn(monday, days, pastDays).indexed) {
      final day = addDays(monday, weekday - 1);
      if (!_open(day)) continue;
      final slot = slots[n];
      final left = race == null ? 99 : daysApart(day, race);
      final short = left < 4 || slot.big && left < 7;
      var session = sessionFor(slot, index, scale: eased ? .8 : short ? .6 : 1, light: eased || short);
      if (short) session = _short(session);
      if (sick(day)) {
        gone.add(day);
        moved.add(session);
      } else {
        out[day] = session;
      }
    }
    for (final (n, day) in gone.indexed) {
      final easy = moved[n].easier;
      if (easy == null || easy.minutes == 0) continue;
      for (var next = addDays(day, 1); next.isBefore(addDays(monday, 7)); next = addDays(next, 1)) {
        if (sick(next) || out.containsKey(next) || !_open(next)) continue;
        out[next] = easy;
        break;
      }
    }
    applyMoves(out, moves, monday, (d) => !sick(d) && _open(d));
    for (final MapEntry(key: day, value: rest) in eases.entries) {
      final session = out[day];
      if (session == null) continue;
      rest ? out.remove(day) : out[day] = session.easier ?? session;
    }
    if (race != null && runMonday(race) == monday) out[race] = raceSession;
    final order = out.keys.toList()..sort();
    return [for (final d in order) (day: d, session: out[d]!)];
  }

  RaceSession _short(RaceSession s) => RaceSession.easyDay(
      switch (s.kind) {
        RaceDayKind.swim || RaceDayKind.swimStrength || RaceDayKind.swimRun => RaceWork.swim,
        RaceDayKind.ride || RaceDayKind.brick => RaceWork.ride,
        _ => RaceWork.run,
      },
      math.min(30, math.max(20, fiveMinutes(s.minutes * .6))));

  DateTime lastWeek(bool Function(DateTime day) sick) {
    var monday = this.monday;
    for (var i = 0; i < 80 && weekOn(addDays(monday, 7), sick) != null; i++) {
      monday = addDays(monday, 7);
    }
    return monday;
  }

  List<(int, int)> get closeBigDays => clashesIn(kind, days);

  static List<(int, int)> clashesIn(RaceKind kind, List<int> days) {
    final slots = slotsFor(kind, days.length);
    final heavy = {for (final (i, d) in days.indexed) if (slots[i].heavy) d};
    return [for (var d = 1; d <= 7; d++) if (heavy.contains(d) && heavy.contains(d % 7 + 1)) (d, d % 7 + 1)];
  }

  RacePlan copyWith(
          {List<int>? days,
          DateTime? from,
          int? first,
          int? weeks,
          DateTime? Function()? race,
          Set<Station>? missing,
          bool? young,
          StationClass? stationClass,
          List<(DateTime, DateTime)>? moves,
          Map<DateTime, bool>? eases,
          int? skipped,
          List<PastDays>? pastDays}) =>
      RacePlan(
        kind: kind,
        weeks: weeks ?? this.weeks,
        days: days ?? this.days,
        from: from ?? this.from,
        size: size,
        first: first ?? this.first,
        race: race == null ? this.race : race(),
        stationClass: stationClass ?? this.stationClass,
        doubles: doubles,
        young: young ?? this.young,
        missing: missing ?? this.missing,
        moves: moves ?? this.moves,
        eases: eases ?? this.eases,
        skipped: skipped ?? this.skipped,
        pastDays: pastDays ?? this.pastDays,
      );

  Map<String, dynamic> toJson() => {
        'k': kind.name,
        'w': weeks,
        'd': days,
        's': dayText(from),
        if (size == RaceSize.normal) 'n': true,
        if (first > 0) 'f': first,
        if (race != null) 'r': dayText(race!),
        if (kind == RaceKind.stations) 'c': stationClass.name,
        if (doubles) 'two': true,
        if (young) 'y': true,
        if (missing.isNotEmpty) 'no': [for (final s in missing) s.name],
        if (moves.isNotEmpty) 'm': movesJson(moves),
        if (eases.isNotEmpty) 'e': easesJson(eases),
        if (skipped > 0) 'x': skipped,
        if (pastDays.isNotEmpty) 'h': pastDaysJson(pastDays),
      };

  static RacePlan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final kind = RaceKind.values.asNameMap()[raw['k']];
    final from = DateTime.tryParse('${raw['s']}');
    final weeks = raw['w'];
    if (kind == null || from == null || !kind.weekChoices.contains(weeks)) return null;
    final days = raw['d'] is List
        ? {for (final d in raw['d'] as List) if (d is num && d >= 1 && d <= 7) d.toInt()}.toList()
        : const <int>[];
    if (!kind.dayChoices.contains(days.length)) return null;
    final race = DateTime.tryParse('${raw['r']}');
    final first = raw['f'] is num ? (raw['f'] as num).toInt().clamp(0, (weeks as int) - 1) : 0;
    return RacePlan(
      kind: kind,
      weeks: weeks as int,
      days: days,
      from: DateTime(from.year, from.month, from.day),
      size: raw['n'] == true ? RaceSize.normal : RaceSize.gentle,
      first: first,
      skipped: raw['x'] is num ? (raw['x'] as num).toInt().clamp(0, weeks - 1 - first) : 0,
      pastDays: readPastDays(raw['h'], days.length),
      race: race == null ? null : DateTime(race.year, race.month, race.day),
      stationClass: StationClass.values.asNameMap()[raw['c']] ?? StationClass.women,
      doubles: raw['two'] == true,
      young: raw['y'] == true,
      missing: {for (final s in raw['no'] is List ? raw['no'] as List : const []) ?Station.values.asNameMap()[s]},
      moves: readMoves(raw['m']),
      eases: readEases(raw['e']),
    );
  }
}

typedef DoneWork = ({DateTime day, RaceWork work, int minutes});

List<List<T?>> matchWork<T>(List<DatedSession> planned, List<({DoneWork work, T log})> done) {
  final out = [for (final p in planned) List<T?>.filled(p.session.parts.length, null)];
  final left = [...done]..sort((a, b) => b.work.minutes.compareTo(a.work.minutes));
  for (final (i, p) in planned.indexed) {
    for (final (k, part) in p.session.parts.indexed) {
      final at = left.indexWhere((d) => d.work.day == p.day && d.work.work == part.work);
      if (at >= 0) out[i][k] = left.removeAt(at).log;
    }
  }
  bool plans(DateTime day, RaceWork work) =>
      planned.any((p) => p.day == day && p.session.parts.any((x) => x.work == work));
  left
    ..removeWhere((d) => plans(d.work.day, d.work.work))
    ..sort((a, b) => a.work.day.compareTo(b.work.day));
  for (final d in left) {
    search:
    for (final (i, p) in planned.indexed) {
      if (p.session.isRace || daysApart(p.day, d.work.day).abs() != 1) continue;
      for (final (k, part) in p.session.parts.indexed) {
        if (out[i][k] == null && part.work == d.work.work && d.work.minutes >= part.minutes * .8) {
          out[i][k] = d.log;
          break search;
        }
      }
    }
  }
  return out;
}
