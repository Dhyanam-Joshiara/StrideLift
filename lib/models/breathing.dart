import '../catalog/movements.dart';
import 'exercise.dart';

enum BreathGroup { training, calm, mind }

enum BreathMove { inhale, sip, hold, exhale, rest, inLeft, outRight, inRight, outLeft, hum }

extension BreathMoveSide on BreathMove {
  bool get opens => const {BreathMove.inhale, BreathMove.sip, BreathMove.inLeft, BreathMove.inRight}.contains(this);
  bool get closes => const {BreathMove.exhale, BreathMove.hum, BreathMove.outLeft, BreathMove.outRight}.contains(this);
}

typedef BreathStep = (BreathMove, int);

class Breath {
  const Breath(this.id, this.group, this.steps, {this.lengths = const [2, 5, 10], this.usual = 5, this.strong = false, this.drum = false});

  final String id;
  final BreathGroup group;
  final List<BreathStep> steps;
  final List<int> lengths;
  final int usual;
  final bool strong;
  final bool drum;

  bool get free => steps.isEmpty && !rounds;

  bool get rounds => id == 'retention';

  int get cycle => steps.fold(0, (n, s) => n + s.$2);

  double get perMinute => cycle == 0 ? 0 : 60 / cycle;

  String get numbers => [for (final s in steps) s.$2].join('-');
}

const kSettleSec = 120;
const kRoundBreaths = 30;
const kRoundBreathMs = 3200;
const kRoundRecoverSec = 15;
const kRounds = 3;
const kDrumPerMinute = 210;

const kBreaths = <Breath>[
  Breath('focus', BreathGroup.training, [(BreathMove.inhale, 4), (BreathMove.hold, 2), (BreathMove.exhale, 4)], lengths: [1, 2, 3], usual: 1),
  Breath('between', BreathGroup.training, [(BreathMove.inhale, 3), (BreathMove.exhale, 5)], lengths: [1, 2], usual: 1),
  Breath('after', BreathGroup.training, [(BreathMove.inhale, 4), (BreathMove.exhale, 6)], lengths: [3, 5], usual: 3),
  Breath('sigh', BreathGroup.calm, [(BreathMove.inhale, 3), (BreathMove.sip, 1), (BreathMove.exhale, 7)], lengths: [1, 3, 5], usual: 5),
  Breath('even', BreathGroup.calm, [(BreathMove.inhale, 5), (BreathMove.exhale, 5)]),
  Breath('box', BreathGroup.calm,
      [(BreathMove.inhale, 4), (BreathMove.hold, 4), (BreathMove.exhale, 4), (BreathMove.rest, 4)]),
  Breath('relax', BreathGroup.calm, [(BreathMove.inhale, 4), (BreathMove.hold, 7), (BreathMove.exhale, 8)], lengths: [1, 2, 5], usual: 2),
  Breath('watch', BreathGroup.mind, [], lengths: [3, 5, 10, 20]),
  Breath('nostril', BreathGroup.mind,
      [(BreathMove.inLeft, 4), (BreathMove.outRight, 6), (BreathMove.inRight, 4), (BreathMove.outLeft, 6)], lengths: [3, 5, 10]),
  Breath('bee', BreathGroup.mind, [(BreathMove.inhale, 4), (BreathMove.hum, 8)], lengths: [2, 3, 5], usual: 3),
  Breath('ocean', BreathGroup.mind, [(BreathMove.inhale, 5), (BreathMove.exhale, 7)], lengths: [3, 5, 10]),
  Breath('retention', BreathGroup.mind, [], lengths: [], usual: 0, strong: true),
  Breath('drum', BreathGroup.mind, [(BreathMove.inhale, 2), (BreathMove.exhale, 2)], lengths: [3, 5, 8], usual: 3, strong: true, drum: true),
];

const _settle = [(BreathMove.inhale, 4), (BreathMove.exhale, 6)];

Breath? breathById(String? id) => kBreaths.where((b) => b.id == id).firstOrNull;

typedef BreathNow = ({BreathMove move, double part, int left, bool settling, bool done});

BreathNow breathAt(Breath b, Duration at, int minutes) {
  final main = minutes * 60000;
  final end = main + (b.strong ? kSettleSec * 1000 : 0);
  final ms = at.inMilliseconds;
  if (ms >= end) return (move: BreathMove.rest, part: 1, left: 0, settling: b.strong, done: true);
  final settling = ms >= main;
  final steps = settling ? _settle : b.steps;
  if (steps.isEmpty) return (move: BreathMove.rest, part: 0, left: 0, settling: settling, done: false);
  final cycle = steps.fold(0, (n, s) => n + s.$2) * 1000;
  var into = (settling ? ms - main : ms) % cycle;
  for (final (move, sec) in steps) {
    final len = sec * 1000;
    if (into < len) return (move: move, part: into / len, left: sec - into ~/ 1000, settling: settling, done: false);
    into -= len;
  }
  return (move: steps.first.$1, part: 0, left: steps.first.$2, settling: settling, done: false);
}

double breathSize(BreathMove move, double part, {bool sipNext = false}) {
  const low = 0.5, most = 1.0, full = 0.9;
  double ease(double v) => v < 0.5 ? 2 * v * v : 1 - (2 - 2 * v) * (2 - 2 * v) / 2;
  final p = ease(part.clamp(0.0, 1.0));
  final top = sipNext ? full : most;
  return switch (move) {
    BreathMove.inhale || BreathMove.inLeft || BreathMove.inRight => low + (top - low) * p,
    BreathMove.sip => full + (most - full) * p,
    BreathMove.hold => most,
    BreathMove.exhale || BreathMove.hum || BreathMove.outLeft || BreathMove.outRight => most - (most - low) * p,
    BreathMove.rest => low,
  };
}

enum BreathCue { push, pull, lift, squat, hinge, curlUp, rollOut, swing, hold, cardio, stretch, steady }

const _cues = <String, BreathCue>{
  'flat-press': BreathCue.push, 'incline-press': BreathCue.push, 'decline-press': BreathCue.push, 'push-up': BreathCue.push, //
  'overhead-press': BreathCue.push, 'dip': BreathCue.push, 'close-grip-press': BreathCue.push, 'pushdown': BreathCue.push,
  'overhead-triceps': BreathCue.push, 'triceps-extension': BreathCue.push, 'triceps-kickback': BreathCue.push,
  'vertical-pull': BreathCue.pull, 'row': BreathCue.pull, 'pullover': BreathCue.pull, 'rear-delt': BreathCue.pull,
  'squat': BreathCue.squat, 'lunge': BreathCue.squat, 'leg-press': BreathCue.squat,
  'deadlift': BreathCue.hinge, 'hip-hinge': BreathCue.hinge, 'swing': BreathCue.swing,
  'crunch': BreathCue.curlUp, 'leg-raise': BreathCue.curlUp, 'twist': BreathCue.curlUp, 'side-bend': BreathCue.curlUp,
  'rollout': BreathCue.rollOut,
  'plank': BreathCue.hold, 'side-plank': BreathCue.hold, 'hang': BreathCue.hold, 'lever-hold': BreathCue.hold, 'anti-rotation': BreathCue.hold,
  'hip-thrust': BreathCue.lift, 'calf-raise': BreathCue.lift, 'seated-calf-raise': BreathCue.lift, 'leg-extension': BreathCue.lift,
  'leg-curl': BreathCue.lift, 'back-extension': BreathCue.lift, 'hip-abduction': BreathCue.lift, 'hip-adduction': BreathCue.lift,
  'glute-kickback': BreathCue.lift, 'shrug': BreathCue.lift, 'upright-row': BreathCue.lift, 'lateral-raise': BreathCue.lift,
  'front-raise': BreathCue.lift, 'chest-fly': BreathCue.lift, 'hammer-curl': BreathCue.lift, 'reverse-curl': BreathCue.lift,
  'strict-curl': BreathCue.lift, 'curl': BreathCue.lift, 'wrist-curl': BreathCue.lift, 'wrist-extension': BreathCue.lift,
};

final _breathWords = RegExp(r'\b(exhal|inhal|breath)', caseSensitive: false);

BreathCue? breathCue(Exercise e, {required String kind, required bool timed, Iterable<String> steps = const []}) {
  if (steps.any(_breathWords.hasMatch)) return null;
  if (kind == 'stretch') return BreathCue.stretch;
  if (kind == 'cardio') return BreathCue.cardio;
  if (timed) return BreathCue.hold;
  return _cues[movementOf(e).id] ?? BreathCue.steady;
}
