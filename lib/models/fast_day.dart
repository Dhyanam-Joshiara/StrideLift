import 'tithi.dart';

enum FastKind {
  meal('meal'),
  fruits('fruit'),
  vratMeal('vrat');

  const FastKind(this.id);

  final String id;

  bool get vrat => this != FastKind.meal;

  static FastKind? of(Object? id) => values.where((k) => k.id == id).firstOrNull;
}

enum FastWhy { chosen, weekly, ekadashi, span }

class FastPlan {
  const FastPlan(this.kind, this.why, {this.ask = false, this.fixed});

  final FastKind kind;
  final FastWhy why;
  final bool ask;
  final FastKind? fixed;

  FastKind? get settled => ask ? fixed : kind;
}

class FastSpan {
  const FastSpan(this.id, this.from, this.to, this.kind);

  final String id;
  final DateTime from;
  final DateTime to;
  final FastKind kind;

  bool holds(DateTime day) => !day.isBefore(from) && !day.isAfter(to);

  Map<String, dynamic> toJson() => {'id': id, 'from': fastKey(from), 'to': fastKey(to), 'kind': kind.id};

  static FastSpan? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final from = fastDate(raw['from']), to = fastDate(raw['to']), kind = FastKind.of(raw['kind']);
    if (from == null || to == null || kind == null || to.isBefore(from)) return null;
    return FastSpan('${raw['id']}', from, to, kind);
  }
}

String fastKey(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime? fastDate(Object? raw) {
  final d = raw is String ? DateTime.tryParse(raw) : null;
  return d == null ? null : DateTime(d.year, d.month, d.day);
}

DateTime _by(DateTime d, int days) => DateTime(d.year, d.month, d.day + days);

typedef EkadashiDate = ({DateTime worked, DateTime day});

class FastDays {
  static const longestSpan = 31;
  static const mostDays = 1500;

  final Map<String, FastKind?> days = {};
  final Map<String, FastKind> kept = {};
  DateTime? till;
  final Map<int, FastKind> weekly = {};
  final Map<String, int> moved = {};
  final List<FastSpan> spans = [];
  final Set<String> fineFoods = {};
  bool ekadashi = false;
  FastKind? ekadashiKind;
  FastKind? ekadashiLast;
  bool later = false;
  bool indiaDates = false;
  bool remind = false;
  bool told = false;

  bool get repeats => ekadashi || weekly.isNotEmpty || spans.isNotEmpty;

  bool answered(DateTime day) => days.containsKey(fastKey(day));

  FastKind? chosen(DateTime day) => days[fastKey(day)];

  SkyPlace placeOr(SkyPlace here) => indiaDates ? SkyPlace.india : here;

  List<EkadashiDate> ekadashis(DateTime from, DateTime to, SkyPlace here) {
    final place = placeOr(here);
    return [
      for (var y = from.year - 1; y <= to.year + 1; y++)
        for (final worked in ekadashisIn(y, place: place, later: later))
          if (_by(worked, moved[fastKey(worked)] ?? 0) case final day when !day.isBefore(from) && !day.isAfter(to))
            (worked: worked, day: day),
    ];
  }

  bool isEkadashi(DateTime day, SkyPlace here) => ekadashis(day, day, here).isNotEmpty;

  FastPlan? planned(DateTime day, SkyPlace here) {
    final span = spans.where((s) => s.holds(day)).firstOrNull;
    final fixed = span?.kind ?? weekly[day.weekday];
    if (ekadashi && isEkadashi(day, here)) {
      return ekadashiKind == null
          ? FastPlan(fixed ?? ekadashiLast ?? FastKind.fruits, FastWhy.ekadashi, ask: true, fixed: fixed)
          : FastPlan(ekadashiKind!, FastWhy.ekadashi);
    }
    return fixed == null ? null : FastPlan(fixed, span == null ? FastWhy.weekly : FastWhy.span);
  }

  FastKind? itself(DateTime day, SkyPlace here) {
    final done = till;
    return done != null && day.isAfter(done) ? planned(day, here)?.settled : kept[fastKey(day)];
  }

  bool settle(DateTime today, SkyPlace here, {required bool Function(DateTime day) counts}) {
    if (!repeats) return false;
    final yesterday = _by(today, -1);
    final done = till;
    if (done == yesterday) return false;
    till = yesterday;
    if (done == null || done.isAfter(yesterday)) return true;
    for (var d = _by(done, 1); !d.isAfter(yesterday); d = _by(d, 1)) {
      final kind = counts(d) ? planned(d, here)?.settled : null;
      if (kind != null) kept[fastKey(d)] = kind;
    }
    return true;
  }

  void move(DateTime worked, int by) {
    final key = fastKey(worked);
    final to = ((moved[key] ?? 0) + by).clamp(-1, 1);
    to == 0 ? moved.remove(key) : moved[key] = to;
  }

  Map<String, dynamic> toJson() => {
        if (days.isNotEmpty) 'days': {for (final e in days.entries) e.key: e.value?.id ?? 'no'},
        if (kept.isNotEmpty) 'kept': {for (final e in kept.entries) e.key: e.value.id},
        if (till != null) 'till': fastKey(till!),
        if (weekly.isNotEmpty) 'week': {for (final e in weekly.entries) '${e.key}': e.value.id},
        if (ekadashi) 'eka': true,
        'ekaKind': ?ekadashiKind?.id,
        'ekaLast': ?ekadashiLast?.id,
        if (later) 'later': true,
        if (indiaDates) 'india': true,
        if (moved.isNotEmpty) 'moved': {...moved},
        if (spans.isNotEmpty) 'spans': [for (final s in spans) s.toJson()],
        if (remind) 'remind': true,
        if (told) 'told': true,
        if (fineFoods.isNotEmpty) 'okFoods': {for (final id in fineFoods) id: true},
      };

  void load(Object? raw) {
    final j = raw is Map ? raw : const {};
    Map map(String k) => j[k] is Map ? j[k] as Map : const {};
    days
      ..clear()
      ..addAll({
        for (final e in map('days').entries)
          if (fastDate(e.key) case final d? when e.value == 'no' || FastKind.of(e.value) != null) fastKey(d): FastKind.of(e.value),
      });
    kept
      ..clear()
      ..addAll({
        for (final e in map('kept').entries)
          if (fastDate(e.key) case final d?) fastKey(d): ?FastKind.of(e.value),
      });
    till = fastDate(j['till']);
    for (final m in [days, kept]) {
      if (m.length <= mostDays) continue;
      final old = m.keys.toList()..sort();
      old.take(m.length - mostDays).forEach(m.remove);
    }
    weekly
      ..clear()
      ..addAll({
        for (var w = 1; w <= 7; w++) w: ?FastKind.of(map('week')['$w']),
      });
    ekadashi = j['eka'] == true;
    ekadashiKind = FastKind.of(j['ekaKind']);
    ekadashiLast = FastKind.of(j['ekaLast']);
    later = j['later'] == true;
    indiaDates = j['india'] == true;
    moved
      ..clear()
      ..addAll({
        for (final e in map('moved').entries)
          if (fastDate(e.key) case final d? when e.value == 1 || e.value == -1) fastKey(d): e.value == 1 ? 1 : -1,
      });
    spans
      ..clear()
      ..addAll([for (final s in j['spans'] is List ? j['spans'] as List : const []) ?FastSpan.fromJson(s)])
      ..sort((a, b) => a.from.compareTo(b.from));
    remind = j['remind'] == true;
    told = j['told'] == true;
    fineFoods
      ..clear()
      ..addAll([for (final e in map('okFoods').entries) if (e.value == true) '${e.key}']);
  }
}
