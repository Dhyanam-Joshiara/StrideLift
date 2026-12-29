class MobilityMove {
  const MobilityMove(this.id, this.seconds, {this.sides = false});

  final String id;
  final int seconds;
  final bool sides;
}

const kMobilityMoves = 5;
const _warmSec = 40;
const _holdSec = 30;

const _upper = {'chest', 'back', 'shoulders', 'biceps', 'triceps', 'forearm', 'trapezius'};

const kWarmUps = <String, List<String>>{
  'chest': ['scapular-push-up', 'inchworm', 'band-pull-apart'],
  'shoulders': ['scapular-push-up', 'yuris-shoulder-band-warmup', 'inchworm'],
  'back': ['cat-cow-stretch', 'scapular-push-up', 'bird-dog'],
  'trapezius': ['scapular-push-up', 'cat-cow-stretch'],
  'biceps': ['wrist-prep', 'band-pull-apart'],
  'triceps': ['inchworm', 'wrist-prep'],
  'forearm': ['wrist-prep'],
  'quads': ['6YUfHPL', 'leg-swings-stretch', 'QChZi3x'],
  'hamstrings': ['leg-swings-stretch', 'inchworm', 'BbfB8Gb'],
  'glutes': ['glute-bridge', 'hip-airplane', 'fire-hydrant'],
  'calves': ['high-knees', 'BbfB8Gb'],
  'abdomen': ['dead-bug', 'cat-cow-stretch'],
  'obliques': ['worlds-greatest-stretch', 'bird-dog'],
  'lowerback': ['cat-cow-stretch', 'bird-dog', 'glute-bridge'],
};

const kCoolDowns = <String, List<String>>{
  'chest': ['doorway-chest-stretch'],
  'shoulders': ['cross-body-shoulder-stretch', 'doorway-chest-stretch'],
  'back': ['childs-pose', 'cat-cow-stretch'],
  'trapezius': ['cross-body-shoulder-stretch', 'childs-pose'],
  'biceps': ['doorway-chest-stretch', 'wrist-prep'],
  'triceps': ['cross-body-shoulder-stretch', 'childs-pose'],
  'forearm': ['wrist-prep'],
  'quads': ['standing-quad-stretch', 'kneeling-hip-flexor-stretch'],
  'hamstrings': ['hamstring-stretch', 'seated-forward-fold-stretch'],
  'glutes': ['butterfly-stretch', 'kneeling-hip-flexor-stretch'],
  'calves': ['wall-calf-stretch'],
  'abdomen': ['cat-cow-stretch', 'childs-pose'],
  'obliques': ['childs-pose', 'cat-cow-stretch'],
  'lowerback': ['childs-pose', 'cat-cow-stretch'],
};

const _sided = {
  'cross-body-shoulder-stretch', 'standing-quad-stretch', 'kneeling-hip-flexor-stretch', 'wall-calf-stretch', //
  'hamstring-stretch', 'leg-swings-stretch', 'hip-airplane', 'fire-hydrant', 'worlds-greatest-stretch',
};

const _armSports = {
  'swim', 'badminton', 'tennis', 'padel', 'table-tennis', 'volleyball', 'basketball', 'handball', //
  'cricket', 'kabaddi', 'aerobics',
};

const _wholeBodySports = {'yoga', 'surya-namaskar', 'pilates'};

List<String> sportMuscles(String sport) => _wholeBodySports.contains(sport)
    ? const ['back', 'hamstrings', 'shoulders', 'glutes']
    : [
        if (_armSports.contains(sport)) 'shoulders',
        'calves',
        'quads',
        'hamstrings',
        'glutes',
      ];

List<MobilityMove> mobilityFor(
  Iterable<String> muscles, {
  Iterable<String> sports = const [],
  required bool warm,
  bool Function(String id)? allowed,
}) {
  final table = warm ? kWarmUps : kCoolDowns;
  final wanted = <String>{...muscles, for (final s in sports) ...sportMuscles(s)}.where(table.containsKey).toList();
  if (wanted.isEmpty) wanted.addAll(const ['quads', 'back', 'shoulders', 'hamstrings']);
  final ok = allowed ?? (_) => true;
  final picked = <String>{
    if (warm)
      for (final id in [wanted.every(_upper.contains) ? 'jumping-jack' : 'high-knees'])
        if (ok(id)) id,
  };
  for (var round = 0; round < 3; round++) {
    for (final m in wanted) {
      final list = table[m]!;
      if (picked.length < kMobilityMoves && round < list.length && ok(list[round])) picked.add(list[round]);
    }
  }
  return [
    for (final id in picked)
      MobilityMove(id, _sided.contains(id) ? _holdSec * 2 : (warm ? _warmSec : _holdSec), sides: _sided.contains(id)),
  ];
}

class FlowPartDone {
  const FlowPartDone(this.moves, this.seconds);

  final int moves;
  final int seconds;

  int get minutes => seconds <= 60 ? 1 : (seconds / 60).ceil();

  List<int> toJson() => [moves, seconds];

  static FlowPartDone? fromJson(Object? j) => j is List && j.length == 2 && j[0] is num && j[1] is num
      ? FlowPartDone((j[0] as num).toInt().clamp(0, 99), (j[1] as num).toInt().clamp(0, 24 * 3600))
      : null;
}

class MobilityRun {
  MobilityRun(this.warm, this.moves, {this.at = 0, int? left, this.spent = 0}) : left = left ?? moves.first.seconds;

  final bool warm;
  final List<MobilityMove> moves;
  int at;
  int left;
  int spent;

  MobilityMove get move => moves[at];

  bool get secondSide => move.sides && left <= move.seconds ~/ 2;

  bool get last => at == moves.length - 1;

  Map<String, dynamic> toJson() => {
        'w': warm,
        'm': [for (final m in moves) [m.id, m.seconds, if (m.sides) true]],
        'i': at,
        'l': left,
        's': spent,
      };

  static MobilityRun? fromJson(Object? j) {
    if (j is! Map || j['m'] is! List) return null;
    final moves = [
      for (final m in j['m'] as List)
        if (m is List && m.length >= 2 && m[0] is String && m[1] is num)
          MobilityMove(m[0] as String, (m[1] as num).toInt().clamp(1, 600), sides: m.length > 2 && m[2] == true),
    ];
    if (moves.isEmpty) return null;
    final at = ((j['i'] as num?)?.toInt() ?? 0).clamp(0, moves.length - 1);
    return MobilityRun(j['w'] == true, moves,
        at: at,
        left: ((j['l'] as num?)?.toInt() ?? moves[at].seconds).clamp(1, moves[at].seconds),
        spent: (j['s'] as num?)?.toInt() ?? 0);
  }
}
