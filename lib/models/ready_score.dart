import 'dart:math' as math;

import 'next_set_advice.dart';

enum ReadyPart { sleep, mood, muscles, load }

const kReadyWeights = {ReadyPart.sleep: 35, ReadyPart.mood: 20, ReadyPart.muscles: 25, ReadyPart.load: 20};

const kReadyNeeds = 60;

enum ReadyLevel { rest, easy, steady, go }

const kReadyBands = {
  ReadyLevel.rest: (low: 5, high: 34),
  ReadyLevel.easy: (low: 35, high: 54),
  ReadyLevel.steady: (low: 55, high: 74),
  ReadyLevel.go: (low: 75, high: 100),
};

enum ReadyWork { workout, open, run, sport, rest }

enum ReadyTip { train, same, goEasyOn, careful, comeBack, lightWeek, lighter, swap, runShort, runEasy, freeDay, walk, sick, fasting }

enum ReadyWhy {
  sick,
  careful,
  pain,
  fact,
  sore,
  soreSaid,
  runLimit,
  runJump,
  goodSleep,
  slept,
  sleptBroken,
  goodMood,
  okayMood,
  rested,
  nearlyRested,
  calmLoad,
  fullLoad,
  fasting,
  habits,
}

class ReadyReason {
  const ReadyReason(this.why, {this.fact, this.hours = 0, this.muscles = const [], this.id = ''});

  final ReadyWhy why;
  final AdviceFact? fact;
  final double hours;
  final List<String> muscles;
  final String id;
}

class ReadyInput {
  const ReadyInput({
    this.day = const Readiness(),
    this.muscles = const {},
    this.saidSore = const {},
    this.recovered,
    this.lastNight,
    this.quality,
    this.calm = true,
    this.mood,
    this.feltTired = false,
    this.hardRow = 0,
    this.sickToday = false,
    this.careful = false,
    this.painAt,
    this.breakDays,
    this.runOver = false,
    this.runJump = false,
    this.work = ReadyWork.open,
    this.lightWeek = false,
    this.fasting = false,
    this.habitsOff = 0,
  });

  final Readiness day;
  final Map<String, Readiness> muscles;
  final Set<String> saidSore;
  final double? recovered;
  final double? lastNight;
  final int? quality;
  final bool calm;
  final int? mood;
  final bool feltTired;
  final int hardRow;
  final bool sickToday;
  final bool careful;
  final String? painAt;
  final int? breakDays;
  final bool runOver;
  final bool runJump;
  final ReadyWork work;
  final bool lightWeek;
  final bool fasting;
  final int habitsOff;
}

class ReadyScore {
  const ReadyScore({required this.level, required this.tip, required this.parts, required this.reasons, this.number, this.easyOn = const [], this.painAt = '', this.habitsOff = 0});

  final int? number;
  final int habitsOff;
  final ReadyLevel level;
  final ReadyTip tip;
  final Map<ReadyPart, int> parts;
  final List<ReadyReason> reasons;
  final List<String> easyOn;
  final String painAt;

  List<ReadyPart> get missing => [for (final p in ReadyPart.values) if (!parts.containsKey(p)) p];

  bool get rough => missing.isNotEmpty;

  bool get held => number != null && raw != number;

  int get raw => math.max(0, (readyAverage(parts) ?? 0) - habitsOff);
}

int sleepPart({required double hours, required double usual, int? quality}) {
  final short = math.max(0.0, usual - hours);
  var time = (100 - 25 * short).clamp(0.0, 100.0);
  if (hours < kVeryShortSleep) time = math.min(time, 40);
  if (quality == null) return time.round();
  return (time * 0.6 + const [10, 35, 70, 90, 100][quality.clamp(1, 5) - 1] * 0.4).round();
}

int moodPart(int mood, {bool tired = false}) => math.max(5, const [15, 40, 75, 90, 100][mood.clamp(1, 5) - 1] - (tired ? 15 : 0));

int loadPart({int hardRow = 0, bool hardWeek = false, bool runOver = false, bool runJump = false}) => math.max(
    10,
    100 -
        switch (hardRow) { >= kHardRowDays => 60, 5 => 30, 4 => 15, _ => 0 } -
        (hardWeek ? 35 : 0) -
        (runOver ? 20 : 0) -
        (runJump ? 15 : 0));

int? readyAverage(Map<ReadyPart, int> parts) {
  final known = parts.keys.fold(0, (n, p) => n + kReadyWeights[p]!);
  if (known < kReadyNeeds) return null;
  return (parts.entries.fold(0.0, (n, e) => n + e.value * kReadyWeights[e.key]!) / known).round();
}

int _points(Readiness r) => r.tiring.fold(0, (n, x) => n + x.points);

int _middle(List<int> v) => ([...v]..sort())[v.length ~/ 2];

ReadyScore readyScore(ReadyInput x) {
  final day = _points(x.day);
  final own = {for (final m in x.muscles.entries) m.key: math.max(0, _points(m.value) - day)};
  final sore = [for (final m in own.entries) if (m.value > 0) m.key];
  final training = x.work == ReadyWork.workout || x.work == ReadyWork.open || x.work == ReadyWork.run;
  final most = training && own.isNotEmpty && sore.length * 2 >= own.length;
  final muscles = most ? math.max(1, _middle(own.values.toList())) : 0;
  final hurt = x.painAt != null || x.day.injured;
  final back = (x.breakDays ?? 0) >= kBreakDays;
  final run = x.work == ReadyWork.run;

  final ReadyLevel level;
  if (x.sickToday || day >= 3 || x.hardRow >= kHardRowDays) {
    level = ReadyLevel.rest;
  } else if (day + muscles >= 2) {
    level = ReadyLevel.easy;
  } else if (day + muscles == 1 || (training && sore.isNotEmpty) || hurt || x.careful || x.day.sick || (back && !run && training)) {
    level = ReadyLevel.steady;
  } else {
    level = ReadyLevel.go;
  }

  ReadyTip tip;
  if (x.sickToday) {
    tip = ReadyTip.sick;
  } else if (level == ReadyLevel.rest) {
    tip = ReadyTip.walk;
  } else if (x.work == ReadyWork.rest) {
    tip = ReadyTip.freeDay;
  } else if (level == ReadyLevel.easy) {
    tip = run
        ? ReadyTip.runEasy
        : day == 0
        ? ReadyTip.swap
        : x.lightWeek
        ? ReadyTip.lightWeek
        : ReadyTip.lighter;
  } else if (hurt) {
    tip = ReadyTip.careful;
  } else if (run) {
    tip = x.runJump || x.runOver
        ? ReadyTip.runShort
        : level == ReadyLevel.steady
        ? ReadyTip.runEasy
        : ReadyTip.train;
  } else if (x.lightWeek) {
    tip = ReadyTip.lightWeek;
  } else if (back && training) {
    tip = ReadyTip.comeBack;
  } else if (level == ReadyLevel.steady) {
    tip = day == 0 && sore.isNotEmpty ? ReadyTip.goEasyOn : ReadyTip.same;
  } else {
    tip = ReadyTip.train;
  }
  if (x.fasting && tip == ReadyTip.train) tip = ReadyTip.fasting;

  final parts = {
    if (x.lastNight case final h?) ReadyPart.sleep: sleepPart(hours: h, usual: x.day.sleepNeed, quality: x.quality),
    if (x.mood case final m?) ReadyPart.mood: moodPart(m, tired: x.feltTired),
    if (x.recovered case final r?) ...{
      ReadyPart.muscles: (r * 100).round().clamp(0, 100),
      ReadyPart.load: loadPart(hardRow: x.hardRow, hardWeek: x.day.hardWeek, runOver: x.runOver, runJump: x.runJump),
    },
  };
  final band = kReadyBands[level]!;
  return ReadyScore(
    number: switch (readyAverage(parts)) { final n? => (n - x.habitsOff).clamp(band.low, band.high), null => null },
    habitsOff: x.habitsOff,
    level: level,
    tip: tip,
    parts: parts,
    reasons: [
      if (tip == ReadyTip.fasting) const ReadyReason(ReadyWhy.fasting),
      ..._reasons(x, sore, back && training),
    ].take(3).toList(),
    easyOn: sore,
    painAt: x.painAt ?? '',
  );
}

List<ReadyReason> _reasons(ReadyInput x, List<String> sore, bool back) {
  final day = x.day;
  final facts = [for (final p in day.tiring) p.fact];
  bool has(Set<AdviceFactKind> kinds) => facts.any((f) => kinds.contains(f.kind));
  final badSleep = has(const {AdviceFactKind.sleptLess, AdviceFactKind.badNight});
  final low = has(const {AdviceFactKind.lowMood, AdviceFactKind.lowEnergy, AdviceFactKind.feltTired});
  final hard = has(const {AdviceFactKind.hardRow, AdviceFactKind.hardWeek});
  final said = [for (final m in sore) if (x.saidSore.contains(m)) m];
  final guessed = [for (final m in sore) if (!x.saidSore.contains(m)) m];
  final r = x.recovered;
  final hours = x.lastNight;
  return [
    if (x.sickToday) const ReadyReason(ReadyWhy.sick),
    if (day.injured) const ReadyReason(ReadyWhy.fact, fact: (kind: AdviceFactKind.offInjury, a: 0, b: 0)),
    if (x.careful) const ReadyReason(ReadyWhy.careful),
    if (x.painAt case final id?) ReadyReason(ReadyWhy.pain, id: id),
    if (day.sick && !x.sickToday) const ReadyReason(ReadyWhy.fact, fact: (kind: AdviceFactKind.offSick, a: 0, b: 0)),
    for (final f in facts) ReadyReason(ReadyWhy.fact, fact: f),
    if (x.habitsOff > 0 && !has(const {AdviceFactKind.habits})) const ReadyReason(ReadyWhy.habits),
    if (said.isNotEmpty) ReadyReason(ReadyWhy.soreSaid, muscles: said),
    if (guessed.isNotEmpty) ReadyReason(ReadyWhy.sore, muscles: guessed),
    if (x.runOver) const ReadyReason(ReadyWhy.runLimit) else if (x.runJump) const ReadyReason(ReadyWhy.runJump),
    if (back) ReadyReason(ReadyWhy.fact, fact: (kind: AdviceFactKind.breakLong, a: x.breakDays!.toDouble(), b: 0)),
    if (hours != null && !badSleep)
      ReadyReason(
          !x.calm
              ? ReadyWhy.sleptBroken
              : (x.quality ?? 0) >= 3 && hours >= math.min(7, day.sleepNeed)
              ? ReadyWhy.goodSleep
              : ReadyWhy.slept,
          hours: hours),
    if (x.mood case final m? when !low) ReadyReason(m >= 4 ? ReadyWhy.goodMood : ReadyWhy.okayMood),
    if (r != null && sore.isEmpty) ReadyReason(r >= 0.8 ? ReadyWhy.rested : ReadyWhy.nearlyRested),
    if (r != null && !hard && !x.runOver && !x.runJump && !back) ReadyReason(x.hardRow >= 4 ? ReadyWhy.fullLoad : ReadyWhy.calmLoad),
  ].take(3).toList();
}
