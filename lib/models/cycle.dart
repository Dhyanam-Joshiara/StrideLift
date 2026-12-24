import 'dart:math' as math;

enum CycleLife {
  natural,
  irregular,
  copper,
  hormonal,
  pregnant,
  menopause;

  bool get predicts => this == natural || this == irregular || this == copper;
}

enum CycleFlow { spotting, light, medium, heavy }

enum CyclePhase { period, follicular, ovulation, luteal }

enum CycleSign {
  cramps,
  headache,
  bloating,
  breasts,
  backPain,
  tired,
  lowMood,
  irritable,
  cravings,
  acne,
  poorSleep,
  goodEnergy;

  bool get pain => this == cramps || this == headache || this == backPain;
}

const kSignStrongPain = 'strongPain';
const kSignSoaking = 'soaking';

const kUsualBleed = 5;
const kLongestBleed = 14;
const kSameBleed = 8;
const kAskEndDays = 21;
const kShortestCycle = 15;
const kLongestCycle = 60;
const kWidestRange = 14;
const kCyclesUsed = 6;
const kPmsDays = 7;
const kPatternCycles = 3;
const kWrongLifeDays = 7;
const kNoPeriodDays = 90;
const kNoteRestDays = 60;

int cycleDays(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

DateTime cycleDate(DateTime d) => DateTime.utc(d.year, d.month, d.day);

DateTime cycleShift(DateTime d, int n) => DateTime.utc(d.year, d.month, d.day + n);

String cycleDayText(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime? cycleDayFrom(Object? raw) {
  final m = raw is String ? RegExp(r'^(\d{4})-(\d{2})-(\d{2})').firstMatch(raw) : null;
  if (m == null) return null;
  final d = DateTime.utc(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
  return cycleDayText(d) == m[0] ? d : null;
}

class CyclePeriod {
  const CyclePeriod(this.start, {this.end, this.still, this.past = false});

  final DateTime start;
  final DateTime? end;
  final DateTime? still;
  final bool past;

  Map<String, dynamic> toJson() => {
        'd': cycleDayText(start),
        if (end != null) 'e': cycleDayText(end!),
        if (still != null) 'o': cycleDayText(still!),
        if (past) 'q': true,
      };

  static CyclePeriod? fromJson(Object? j) {
    if (j is! Map) return null;
    final start = cycleDayFrom(j['d']);
    if (start == null) return null;
    DateTime? after(Object? raw) {
      final d = cycleDayFrom(raw);
      return d == null || d.isBefore(start) ? null : d;
    }

    return CyclePeriod(start, end: after(j['e']), still: after(j['o']), past: j['q'] == true);
  }
}

class CycleDay {
  const CycleDay({this.flow, this.signs = const {}, this.note = ''});

  final CycleFlow? flow;
  final Set<String> signs;
  final String note;

  bool get isEmpty => flow == null && signs.isEmpty && note.isEmpty;

  bool has(CycleSign s) => signs.contains(s.name);

  Map<String, dynamic> toJson() => {
        if (flow != null) 'f': flow!.index,
        if (signs.isNotEmpty) 's': [...signs],
        if (note.isNotEmpty) 'n': note,
      };

  static CycleDay fromJson(Map j) {
    final f = j['f'];
    return CycleDay(
      flow: f is int && f >= 0 && f < CycleFlow.values.length ? CycleFlow.values[f] : null,
      signs: {for (final s in j['s'] is List ? j['s'] as List : const []) if (s is String) s},
      note: j['n'] is String ? j['n'] as String : '',
    );
  }
}

class CycleSpan {
  const CycleSpan(this.start, this.length, this.bleed);

  final DateTime start;
  final int length;
  final int bleed;

  DateTime day(int offset) => cycleShift(start, offset);
}

enum CycleStarted { added, moved, joined, same, future }

enum CycleSilence { life, noStart, few, uneven, old }

class CycleGuess {
  const CycleGuess(this.start, this.low, this.usual, this.high, this.cycles, this.bleed);

  final DateTime start;
  final int low;
  final int usual;
  final int high;
  final int cycles;
  final int bleed;

  DateTime get early => cycleShift(start, low);
  DateTime get likely => cycleShift(start, usual);
  DateTime get late => cycleShift(start, high);

  int get _ovulationFrom => math.max(bleed, low - 15);
  int get _ovulationTo => math.min(usual - 1, high - 13);

  (DateTime, DateTime)? get ovulation =>
      _ovulationTo < _ovulationFrom ? null : (cycleShift(start, _ovulationFrom), cycleShift(start, _ovulationTo));

  CyclePhase phaseAt(int offset) => offset < bleed
      ? CyclePhase.period
      : offset < _ovulationFrom
          ? CyclePhase.follicular
          : offset <= _ovulationTo
              ? CyclePhase.ovulation
              : CyclePhase.luteal;

  List<(CyclePhase, int, int)> get parts {
    final out = <(CyclePhase, int, int)>[];
    for (var o = 0; o < usual; o++) {
      final phase = phaseAt(o);
      if (out.isNotEmpty && out.last.$1 == phase) {
        out.last = (phase, out.last.$2, o + 1);
      } else {
        out.add((phase, o, o + 1));
      }
    }
    return out;
  }
}

enum CycleAlert {
  pregnantBleeding,
  afterMenopause,
  strongPain,
  veryHeavy,
  longBleeding,
  noPeriod,
  between,
  shortCycles,
  longCycles,
}

class CycleLog {
  final List<CyclePeriod> periods = [];
  final Map<DateTime, CycleDay> days = {};
  final List<(DateTime, CycleLife)> lives = [];
  int? length;
  int? bleed;

  bool get isEmpty => periods.isEmpty && days.isEmpty && lives.isEmpty && length == null && bleed == null;

  void clear() {
    periods.clear();
    days.clear();
    lives.clear();
    length = null;
    bleed = null;
  }

  Map<String, dynamic> toJson() => {
        'len': ?length,
        'per': ?bleed,
        if (lives.isNotEmpty) 'life': [for (final (d, k) in lives) {'d': cycleDayText(d), 'v': k.name}],
        if (periods.isNotEmpty) 'periods': [for (final p in periods) p.toJson()],
        if (days.isNotEmpty)
          'days': [
            for (final d in days.keys.toList()..sort()) {'d': cycleDayText(d), ...days[d]!.toJson()},
          ],
      };

  void load(Object? raw) {
    clear();
    if (raw is! Map) return;
    List<Object?> list(String k) => raw[k] is List ? raw[k] as List : const [];
    final len = raw['len'], per = raw['per'];
    if (len is num && len.isFinite) length = len.toInt().clamp(kShortestCycle, kLongestCycle);
    if (per is num && per.isFinite) bleed = per.toInt().clamp(1, kLongestBleed);
    final names = CycleLife.values.asNameMap();
    for (final e in list('life')) {
      final d = e is Map ? cycleDayFrom(e['d']) : null;
      final k = e is Map ? names['${e['v']}'] : null;
      if (d != null && k != null) lives.add((d, k));
    }
    lives.sort((a, b) => a.$1.compareTo(b.$1));
    final seen = <DateTime>{};
    for (final e in list('periods')) {
      final p = CyclePeriod.fromJson(e);
      if (p != null && seen.add(p.start)) periods.add(p);
    }
    periods.sort((a, b) => a.start.compareTo(b.start));
    for (final e in list('days')) {
      final d = e is Map ? cycleDayFrom(e['d']) : null;
      if (d == null) continue;
      final day = CycleDay.fromJson(e as Map);
      if (!day.isEmpty) days[d] = day;
    }
  }

  CycleLife get life => lives.isEmpty ? CycleLife.natural : lives.last.$2;

  CycleLife lifeOn(DateTime day) {
    if (lives.isEmpty) return CycleLife.natural;
    var out = lives.first.$2;
    for (final (d, k) in lives) {
      if (!d.isAfter(day)) out = k;
    }
    return out;
  }

  void setLife(CycleLife to, DateTime today) {
    if (lives.isNotEmpty && life == to) return;
    lives.removeWhere((e) => !e.$1.isBefore(today));
    if (lives.isEmpty || life != to) lives.add((today, to));
  }

  DateTime? get countsFrom {
    DateTime? out;
    for (var i = 0; i < lives.length; i++) {
      if (lives[i].$2.predicts || i + 1 >= lives.length) continue;
      var j = i + 1;
      while (j < lives.length && !lives[j].$2.predicts) {
        j++;
      }
      if (j < lives.length && cycleDays(lives[i].$1, lives[j].$1) > kWrongLifeDays) out = lives[j].$1;
    }
    return out;
  }

  CyclePeriod? startedBy(DateTime day) {
    CyclePeriod? out;
    for (final p in periods) {
      if (p.start.isAfter(day)) break;
      out = p;
    }
    return out;
  }

  DateTime? _next(CyclePeriod p) {
    final i = periods.indexWhere((x) => x.start == p.start);
    return i < 0 || i + 1 >= periods.length ? null : periods[i + 1].start;
  }

  int get usualBleed {
    final known = [
      for (final p in periods)
        if (p.end != null && cycleDays(p.start, p.end!) < kLongestBleed) cycleDays(p.start, p.end!) + 1,
    ];
    if (known.isEmpty) return bleed ?? kUsualBleed;
    return _median(known.length > kCyclesUsed ? known.sublist(known.length - kCyclesUsed) : known);
  }

  static int _median(List<int> list) {
    final s = [...list]..sort();
    final m = s.length ~/ 2;
    return s.length.isOdd ? s[m] : ((s[m - 1] + s[m]) / 2).round();
  }

  DateTime loggedEnd(CyclePeriod p) {
    if (p.end != null) return p.end!;
    var last = p.still ?? p.start;
    final next = _next(p);
    for (var gap = 0, d = cycleShift(last, 1); gap < 2 && cycleDays(p.start, d) < 60; d = cycleShift(d, 1)) {
      if (next != null && !d.isBefore(next)) break;
      if ((days[d]?.flow ?? CycleFlow.spotting) == CycleFlow.spotting) {
        gap++;
      } else {
        last = d;
        gap = 0;
      }
    }
    return last;
  }

  DateTime assumedEnd(CyclePeriod p) {
    if (p.end != null) return p.end!;
    final logged = loggedEnd(p);
    final usual = cycleShift(p.start, usualBleed - 1);
    var end = logged.isAfter(usual) ? logged : usual;
    final next = _next(p);
    if (next != null && !end.isBefore(next)) end = cycleShift(next, -1);
    return end;
  }

  CyclePeriod? periodOn(DateTime day) {
    final p = startedBy(day);
    return p == null || assumedEnd(p).isBefore(day) ? null : p;
  }

  bool loggedBleeding(DateTime day) {
    final p = periodOn(day);
    if (p != null && !loggedEnd(p).isBefore(day)) return true;
    return days[day]?.flow != null;
  }

  CyclePeriod? openOn(DateTime today) {
    final p = startedBy(today);
    if (p == null || p.end != null || cycleDays(p.start, today) > kAskEndDays) return null;
    return p.past && assumedEnd(p).isBefore(today) ? null : p;
  }

  bool endAskDue(DateTime today) {
    final p = openOn(today);
    if (p == null || cycleDays(p.start, today) < usualBleed + 1) return false;
    return cycleDays(loggedEnd(p), today) >= 2;
  }

  CycleStarted start(DateTime day, {required DateTime today, bool past = false}) {
    if (day.isAfter(today)) return CycleStarted.future;
    final before = startedBy(day);
    if (before != null && before.start == day) return CycleStarted.same;
    if (before != null && (cycleDays(before.start, day) < kSameBleed || (before.end != null && !before.end!.isBefore(day)))) {
      if (before.end != null && before.end!.isBefore(day)) _put(CyclePeriod(before.start, still: day));
      if (before.end == null) _put(CyclePeriod(before.start, still: day));
      return CycleStarted.joined;
    }
    final after = periods.where((p) => p.start.isAfter(day)).firstOrNull;
    if (after != null && cycleDays(day, after.start) < kSameBleed) {
      periods.remove(after);
      _put(CyclePeriod(day, end: after.end, still: after.still));
      return CycleStarted.moved;
    }
    _put(CyclePeriod(day, past: past));
    return CycleStarted.added;
  }

  void _put(CyclePeriod p) {
    periods
      ..removeWhere((x) => x.start == p.start)
      ..add(p)
      ..sort((a, b) => a.start.compareTo(b.start));
  }

  bool canEnd(DateTime day) {
    final p = startedBy(day);
    return p != null && cycleDays(p.start, day) < 45 && (p.end == null || cycleDays(p.end!, day).abs() < kLongestBleed);
  }

  bool end(DateTime day, {required DateTime today}) {
    if (day.isAfter(today) || !canEnd(day)) return false;
    _put(CyclePeriod(startedBy(day)!.start, end: day));
    return true;
  }

  void reopen(DateTime day) {
    final p = startedBy(day);
    if (p != null) _put(CyclePeriod(p.start));
  }

  void stillGoing(DateTime today) {
    final p = openOn(today);
    if (p != null) _put(CyclePeriod(p.start, still: today));
  }

  void remove(CyclePeriod p) => periods.removeWhere((x) => x.start == p.start);

  void setDay(DateTime day, CycleDay to) {
    if (to.isEmpty) {
      days.remove(day);
    } else {
      days[day] = to;
    }
  }

  bool _counts(DateTime start) {
    final from = countsFrom;
    return lifeOn(start).predicts && (from == null || !start.isBefore(from));
  }

  List<CycleSpan> get spans => [
        for (var i = 0; i + 1 < periods.length; i++)
          if (cycleDays(periods[i].start, periods[i + 1].start) case final n
              when n >= kShortestCycle && n <= kLongestCycle && _counts(periods[i].start) && _counts(periods[i + 1].start))
            CycleSpan(periods[i].start, n, cycleDays(periods[i].start, assumedEnd(periods[i])) + 1),
      ];

  (CycleGuess?, CycleSilence?) guess(DateTime today) {
    if (!life.predicts) return (null, CycleSilence.life);
    final last = startedBy(today);
    if (last == null || !_counts(last.start)) return (null, CycleSilence.noStart);
    final all = [for (final s in spans) if (s.start.isBefore(last.start)) s.length];
    final known = all.length > kCyclesUsed ? all.sublist(all.length - kCyclesUsed) : all;
    final int usual, low, high;
    if (known.length >= 3) {
      usual = _median(known);
      low = math.min(known.reduce(math.min), usual - 1);
      high = math.max(known.reduce(math.max), usual + 1);
    } else if (life == CycleLife.irregular) {
      return (null, CycleSilence.few);
    } else {
      final some = [...known, ?length];
      if (some.isEmpty) return (null, CycleSilence.few);
      usual = _median(some);
      final room = known.isEmpty ? 4 : 3;
      low = some.reduce(math.min) - room;
      high = some.reduce(math.max) + room;
    }
    if (high - low > kWidestRange) return (null, CycleSilence.uneven);
    if (cycleDays(last.start, today) > high + 30) return (null, CycleSilence.old);
    return (CycleGuess(last.start, low, usual, high, known.length, cycleDays(last.start, assumedEnd(last)) + 1), null);
  }

  static CyclePhase phaseAt(int offset, {required int length, required int bleed}) {
    if (offset < bleed) return CyclePhase.period;
    if (offset < length - 16) return CyclePhase.follicular;
    if (offset <= length - 12) return CyclePhase.ovulation;
    return CyclePhase.luteal;
  }

  CyclePhase? phaseOn(DateTime day, {required DateTime today}) {
    final p = startedBy(day);
    if (p == null) return null;
    if (!assumedEnd(p).isBefore(day)) return CyclePhase.period;
    if (!_counts(p.start) || !lifeOn(day).predicts) return null;
    final offset = cycleDays(p.start, day);
    final bleedDays = cycleDays(p.start, assumedEnd(p)) + 1;
    final next = _next(p);
    if (next != null) {
      final n = cycleDays(p.start, next);
      return n < kShortestCycle || n > kLongestCycle || !_counts(next) ? null : phaseAt(offset, length: n, bleed: bleedDays);
    }
    final g = guess(today).$1;
    if (g == null || g.start != p.start || day.isAfter(g.late)) return null;
    return g.phaseAt(offset);
  }

  bool pmsOn(DateTime day, {required DateTime today}) {
    if (phaseOn(day, today: today) != CyclePhase.luteal) return false;
    final p = startedBy(day)!;
    final n = _next(p) ?? guess(today).$1?.likely;
    return n != null && cycleDays(day, n) <= kPmsDays;
  }

  bool expectedOn(DateTime day, {required DateTime today}) {
    final g = guess(today).$1;
    if (g == null || !day.isAfter(today)) return false;
    final from = g.likely.isAfter(today) ? g.likely : cycleShift(today, 1);
    if (today.isAfter(g.late)) return false;
    return !day.isBefore(from) && cycleDays(from, day) < usualBleed;
  }

  int lateBy(DateTime today) {
    final g = guess(today).$1;
    return g == null ? 0 : math.max(0, cycleDays(g.late, today));
  }

  bool _outside(DateTime d) {
    if (periodOn(d) != null) return false;
    final before = startedBy(d);
    if (before != null && cycleDays(assumedEnd(before), d) <= 2) return false;
    final after = periods.where((p) => p.start.isAfter(d)).firstOrNull;
    return after == null || cycleDays(d, after.start) > 2;
  }

  List<CycleAlert> alerts({required DateTime today, int? age}) {
    final out = <CycleAlert>[];
    int ago(DateTime d) => cycleDays(d, today);
    bool within(DateTime d, int n) => !d.isAfter(today) && ago(d) < n;
    final past = [for (final p in periods) if (!p.start.isAfter(today)) p];
    final bleeds = {
      for (final p in past) ...[p.start, loggedEnd(p)],
      for (final e in days.entries) if (e.value.flow != null && !e.key.isAfter(today)) e.key,
    }.toList()
      ..sort();
    final now = life;

    if (now == CycleLife.pregnant && bleeds.any((d) => within(d, 14) && lifeOn(d) == CycleLife.pregnant)) {
      out.add(CycleAlert.pregnantBleeding);
    }
    if (now == CycleLife.menopause || (now.predicts && (age ?? 0) >= 45)) {
      for (var i = 1; i < bleeds.length; i++) {
        if (within(bleeds[i], 60) && cycleDays(bleeds[i - 1], bleeds[i]) >= 365) {
          out.add(CycleAlert.afterMenopause);
          break;
        }
      }
    }
    Iterable<MapEntry<DateTime, CycleDay>> recent(int n) => days.entries.where((e) => within(e.key, n));
    if (recent(35).any((e) => e.value.signs.contains(kSignStrongPain))) out.add(CycleAlert.strongPain);
    int heavyDays(CyclePeriod p) =>
        days.entries.where((e) => e.value.flow == CycleFlow.heavy && identical(periodOn(e.key), p)).length;
    final lastTwo = [for (final p in past.reversed.take(2)) if (within(p.start, 100)) p];
    if (recent(35).any((e) => e.value.signs.contains(kSignSoaking)) ||
        (lastTwo.length == 2 && lastTwo.every((p) => heavyDays(p) >= 3))) {
      out.add(CycleAlert.veryHeavy);
    }
    if (now.predicts || now == CycleLife.menopause) {
      final long = [
        for (final p in past)
          if (within(p.start, 200)) (p, cycleDays(p.start, loggedEnd(p).isAfter(today) ? today : loggedEnd(p)) + 1),
      ];
      if (long.any((e) => within(e.$1.start, 60) && e.$2 > 8) || long.where((e) => e.$2 > 7).length >= 2) {
        out.add(CycleAlert.longBleeding);
      }
    }
    if (now.predicts) {
      final last = past.lastOrNull?.start;
      final from = countsFrom;
      if (last != null && ago(from != null && from.isAfter(last) ? from : last) >= kNoPeriodDays) {
        out.add(CycleAlert.noPeriod);
      }
      final odd = [for (final e in recent(60)) if (e.value.flow != null && lifeOn(e.key).predicts && ago(e.key) >= 2 && _outside(e.key)) e.value.flow!];
      if (odd.any((f) => f != CycleFlow.spotting) || odd.length >= 2) out.add(CycleAlert.between);
      final all = [
        for (var i = 0; i + 1 < past.length; i++)
          if (cycleDays(past[i].start, past[i + 1].start) case final n when n <= 120 && _counts(past[i].start) && _counts(past[i + 1].start)) n,
      ];
      final last6 = all.length > kCyclesUsed ? all.sublist(all.length - kCyclesUsed) : all;
      bool often(bool Function(int n) odd) {
        final n = last6.where(odd).length;
        return last6.length >= 3 && n >= 2 && n * 2 >= last6.length;
      }

      if (often((n) => n < 21)) out.add(CycleAlert.shortCycles);
      if (often((n) => n > longCycleLimit(age))) out.add(CycleAlert.longCycles);
    }
    return out;
  }
}

int longCycleLimit(int? age) => age != null && age < 20 ? 45 : 35;

enum CycleMetric { energy, sleep, mood, workouts }

class CyclePattern {
  const CyclePattern(this.metric, {this.high, this.low, this.highValue = 0, this.lowValue = 0});

  final CycleMetric metric;
  final CyclePhase? high;
  final CyclePhase? low;
  final double highValue;
  final double lowValue;

  bool get same => high == null;
}

class CycleSignPattern {
  const CycleSignPattern(this.sign, this.phase, this.times);

  final CycleSign sign;
  final CyclePhase? phase;
  final int times;
}

class CyclePatterns {
  const CyclePatterns(this.cycles, this.metrics, this.signs);

  final int cycles;
  final List<CyclePattern> metrics;
  final List<CycleSignPattern> signs;

  bool get isEmpty => metrics.isEmpty && signs.isEmpty;

  static const _apart = {CycleMetric.energy: 0.5, CycleMetric.sleep: 0.5, CycleMetric.mood: 0.5, CycleMetric.workouts: 1.0};

  static CyclePatterns? of(CycleLog log, Map<CycleMetric, num? Function(DateTime day)> read) {
    final all = log.spans;
    if (all.length < kPatternCycles) return null;
    final spans = all.length > 12 ? all.sublist(all.length - 12) : all;
    final phaseDays = <CyclePhase, List<(int, DateTime)>>{};
    for (final (i, s) in spans.indexed) {
      for (var o = 0; o < s.length; o++) {
        phaseDays
            .putIfAbsent(CycleLog.phaseAt(o, length: s.length, bleed: s.bleed), () => [])
            .add((i, s.day(o)));
      }
    }
    final metrics = <CyclePattern>[];
    for (final MapEntry(key: metric, value: get) in read.entries) {
      final means = <CyclePhase, double>{};
      var total = 0.0;
      for (final MapEntry(key: phase, value: list) in phaseDays.entries) {
        if (metric == CycleMetric.workouts) {
          final sum = list.fold<num>(0, (a, d) => a + (get(d.$2) ?? 0));
          total += sum;
          if (list.length >= 10) means[phase] = sum / list.length * 7;
          continue;
        }
        final values = [for (final d in list) ?get(d.$2)];
        if (values.length >= 5) means[phase] = values.fold<num>(0, (a, v) => a + v) / values.length;
      }
      if (means.length < 2 || (metric == CycleMetric.workouts && total < 6)) continue;
      final order = means.keys.toList()..sort((a, b) => means[a]!.compareTo(means[b]!));
      final low = order.first, high = order.last;
      metrics.add(means[high]! - means[low]! < _apart[metric]!
          ? CyclePattern(metric)
          : CyclePattern(metric, high: high, low: low, highValue: means[high]!, lowValue: means[low]!));
    }
    final signs = <CycleSignPattern>[];
    for (final sign in CycleSign.values) {
      final cyclesWith = <int>{};
      final rate = <CyclePhase, double>{};
      var times = 0;
      for (final MapEntry(key: phase, value: list) in phaseDays.entries) {
        var n = 0;
        for (final (i, d) in list) {
          if (log.days[d]?.has(sign) ?? false) {
            n++;
            cyclesWith.add(i);
          }
        }
        times += n;
        rate[phase] = n / list.length;
      }
      if (times < 4 || cyclesWith.length < 2) continue;
      final top = rate.keys.reduce((a, b) => rate[b]! > rate[a]! ? b : a);
      final others = phaseDays.entries.where((e) => e.key != top);
      final otherDays = others.fold(0, (a, e) => a + e.value.length);
      final otherTimes = others.fold(0, (a, e) => a + e.value.where((d) => log.days[d.$2]?.has(sign) ?? false).length);
      final clear = otherDays > 0 && rate[top]! >= 2 * otherTimes / otherDays;
      signs.add(CycleSignPattern(sign, clear ? top : null, times));
    }
    signs.sort((a, b) => b.times.compareTo(a.times));
    return CyclePatterns(spans.length, metrics, signs);
  }
}

bool cycleWaterWeight(CycleLog log, List<(DateTime, double)> weights, {required DateTime today}) {
  if (!log.life.predicts || weights.isEmpty) return false;
  final list = [...weights]..sort((a, b) => a.$1.compareTo(b.$1));
  final (at, kg) = list.last;
  if (at.isAfter(today) || cycleDays(at, today) > 3) return false;
  final p = log.periodOn(at);
  if (!log.pmsOn(at, today: today) && !(p != null && cycleDays(p.start, at) < 3)) return false;
  final before = [for (final (d, v) in list) if (cycleDays(d, at) case final n when n >= 4 && n <= 21) v];
  if (before.length < 2) return false;
  final up = kg - before.reduce((a, b) => a + b) / before.length;
  return up >= 0.4 && up <= 3;
}
