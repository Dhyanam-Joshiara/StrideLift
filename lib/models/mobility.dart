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
