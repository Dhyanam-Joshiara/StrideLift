import 'interval_plan.dart';

class RunLap {
  const RunLap(this.kind, this.rep, this.sec, this.meters);

  final RunStepKind kind;
  final int rep;
  final double sec;
  final double meters;

  double? get secPerKm => meters < 20 || sec <= 0 ? null : sec / meters * 1000;

  List<num> toJson() => [kind.index, rep, sec.round(), meters.round()];

  static RunLap? fromJson(Object? raw) {
    if (raw is! List || raw.length < 4 || raw.take(4).any((x) => x is! num)) return null;
    final [kind, rep, sec, meters] = raw.take(4).cast<num>().toList();
    if (kind < 0 || kind >= RunStepKind.values.length) return null;
    return RunLap(RunStepKind.values[kind.toInt()], rep.toInt(), sec.toDouble(), meters.toDouble());
  }
}

class RunDetails {
  const RunDetails(
      {this.laps = const [], this.walks = false, this.shoe, this.left = const {}, this.kept = const {}, this.stations = const []});

  final List<RunLap> laps;
  final bool walks;
  final String? shoe;
  final Set<int> left;
  final Set<int> kept;
  final List<StationTarget> stations;

  bool get isEmpty => laps.isEmpty && shoe == null && left.isEmpty && kept.isEmpty;

  RunLap? get workAverage {
    final work = [for (final l in laps) if (l.kind == RunStepKind.work) l];
    if (work.isEmpty) return null;
    return RunLap(RunStepKind.work, work.length, work.fold(0.0, (a, l) => a + l.sec) / work.length,
        work.fold(0.0, (a, l) => a + l.meters) / work.length);
  }

  RunDetails withShoe(String? id) => RunDetails(laps: laps, walks: walks, shoe: id, left: left, kept: kept, stations: stations);

  RunDetails withEffort(int meters, {required bool keep}) => RunDetails(
      laps: laps,
      walks: walks,
      shoe: shoe,
      stations: stations,
      left: keep ? ({...left}..remove(meters)) : {...left, meters},
      kept: keep ? {...kept, meters} : ({...kept}..remove(meters)));

  Map<String, dynamic> toJson() => {
        if (laps.isNotEmpty) 'l': [for (final l in laps) l.toJson()],
        if (walks) 'w': true,
        if (shoe != null) 's': shoe,
        if (left.isNotEmpty) 'x': left.toList(),
        if (kept.isNotEmpty) 'k': kept.toList(),
        if (stations.isNotEmpty) 'st': [for (final s in stations) s.toJson()],
      };

  static RunDetails? fromJson(Object? raw) {
    if (raw is! Map) return null;
    Set<int> ints(Object? v) => v is List ? {for (final x in v) if (x is num) x.toInt()} : const {};
    final out = RunDetails(
      laps: raw['l'] is List ? [for (final l in raw['l'] as List) ?RunLap.fromJson(l)] : const [],
      walks: raw['w'] == true,
      shoe: raw['s'] is String ? raw['s'] as String : null,
      left: ints(raw['x']),
      kept: ints(raw['k']),
      stations: raw['st'] is List ? [for (final s in raw['st'] as List) ?StationTarget.fromJson(s)] : const [],
    );
    return out.isEmpty ? null : out;
  }
}

class GoalRace {
  const GoalRace(this.id,
      {required this.name, required this.date, required this.km, this.goalSec, this.hidden = false, this.kind = ''});

  final String id;
  final String name;
  final DateTime date;
  final double km;
  final int? goalSec;
  final bool hidden;
  final String kind;

  GoalRace hide() => GoalRace(id, name: name, date: date, km: km, goalSec: goalSec, hidden: true, kind: kind);

  Map<String, dynamic> toJson() => {
        'id': id,
        if (name.isNotEmpty) 'n': name,
        'd': _dateText(date),
        'km': km,
        if (goalSec != null) 't': goalSec,
        if (hidden) 'h': true,
        if (kind.isNotEmpty) 'k': kind,
      };

  static GoalRace? fromJson(Object? raw) {
    if (raw is! Map || raw['id'] is! String || raw['km'] is! num) return null;
    final date = DateTime.tryParse('${raw['d']}');
    final km = (raw['km'] as num).toDouble();
    if (date == null || !km.isFinite || km <= 0) return null;
    return GoalRace(raw['id'] as String,
        name: raw['n'] is String ? raw['n'] as String : '',
        date: DateTime(date.year, date.month, date.day),
        km: km,
        goalSec: raw['t'] is num ? (raw['t'] as num).toInt() : null,
        hidden: raw['h'] == true,
        kind: raw['k'] is String ? raw['k'] as String : '');
  }
}

class Shoe {
  const Shoe(this.id, {required this.name, required this.uses, this.main = false, this.remindKm, this.retired = false});

  final String id;
  final String name;
  final Set<String> uses;
  final bool main;
  final int? remindKm;
  final bool retired;

  Shoe copyWith({String? name, Set<String>? uses, bool? main, int? Function()? remindKm, bool? retired}) => Shoe(id,
      name: name ?? this.name,
      uses: uses ?? this.uses,
      main: main ?? this.main,
      remindKm: remindKm == null ? this.remindKm : remindKm(),
      retired: retired ?? this.retired);

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        'u': uses.toList(),
        if (main) 'm': true,
        if (remindKm != null) 'r': remindKm,
        if (retired) 'x': true,
      };

  static Shoe? fromJson(Object? raw) {
    if (raw is! Map || raw['id'] is! String || raw['n'] is! String) return null;
    return Shoe(raw['id'] as String,
        name: raw['n'] as String,
        uses: raw['u'] is List ? {for (final x in raw['u'] as List) if (x is String) x} : const {},
        main: raw['m'] == true,
        remindKm: raw['r'] is num ? (raw['r'] as num).toInt() : null,
        retired: raw['x'] == true);
  }
}

String _dateText(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
