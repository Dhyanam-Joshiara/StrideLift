enum BarKind { none, straight, curl, trap, landmine, smith }

const kNoBar = <String>{'7M66AVi'};

const kLandmineLifts = <String>{
  'landmine-press', 'landmine-squat', 'landmine-romanian-deadlift', 'landmine-rotation', 'meadows-row', //
};

const kTrapLifts = <String>{'trap-bar-deadlift'};

const kSmithLifts = <String>{
  'trqKQv2', 'nFUwqG6', '903mzG8', 'CqhoytW', 'wWFspEi', 'smith-machine-bulgarian-split-squat', //
  'smith-machine-reverse-lunge', 'WcHl7ru', '1bQkKZK', 'UfePqpx', 'NNoHCEA', 'ZuPXtCK', 'ywaNfuh', 'OUQ0ZyW',
  'smith-upright-row', 'smith-incline-bench-press',
};

final _smith = RegExp(r'\bsmith\b');
final _oneEnd = RegExp(r'\b(landmine|t[- ]?bar)\b');
final _trap = RegExp(r'\b(trap|hex) ?bar\b');
final _curl = RegExp(r'\bez\b');

BarKind barKindOf(String id, {required String equipment, String name = ''}) {
  if (kNoBar.contains(id)) return BarKind.none;
  if (kLandmineLifts.contains(id)) return BarKind.landmine;
  if (kTrapLifts.contains(id)) return BarKind.trap;
  if (kSmithLifts.contains(id)) return BarKind.smith;
  final said = name.toLowerCase();
  final bars = equipment == 'Barbell';
  if ((bars || equipment == 'Machine') && _smith.hasMatch(said)) return BarKind.smith;
  if (!bars) return BarKind.none;
  if (_oneEnd.hasMatch(said)) return BarKind.landmine;
  if (_trap.hasMatch(said)) return BarKind.trap;
  if (_curl.hasMatch(said)) return BarKind.curl;
  return BarKind.straight;
}

enum UsualBar {
  olympic(20, 45),
  womens(15, 35),
  short(10, 15),
  curl(8, 20),
  trap(25, 55);

  const UsualBar(this.kg, this.lb);

  final double kg;
  final double lb;

  double shown(bool lb) => lb ? this.lb : kg;
}

const kLandmineShare = 0.5;

const kBarSlack = 0.25;

typedef BarSplit = ({double each, double loadable, List<({double weight, int count})> plates});

typedef OldBarSet = ({DateTime day, double kg});

DateTime? barSwitchDay(List<OldBarSet> tops, double bar) {
  final low = tops.lastIndexWhere((s) => s.kg > 0 && s.kg < bar - kBarSlack);
  if (low < 0 || low == tops.length - 1) return null;
  final next = tops[low + 1].kg;
  return next - tops[low].kg > bar / 2 ? tops[low].day : null;
}
