enum YogaBreath { inhale, exhale, hold, slow }

class YogaStep {
  const YogaStep(this.pose, this.seconds, {this.breath = YogaBreath.slow, this.side = 0, this.cue});

  final String pose;
  final int seconds;
  final YogaBreath breath;
  final int side;
  final String? cue;
}

class YogaFlow {
  const YogaFlow(this.id, this.steps, {this.rounds = const [1], this.usual = 1, this.sport = 'yoga'});

  final String id;
  final List<YogaStep> steps;
  final List<int> rounds;
  final int usual;
  final String sport;

  int secondsFor(int rounds) => steps.fold(0, (n, s) => n + s.seconds) * rounds + (_restAfter ? kRestSec : 0);

  bool get _restAfter => sport == 'surya-namaskar';

  List<YogaStep> play(int rounds) => [
        for (var i = 0; i < rounds; i++) ...steps,
        if (_restAfter) const YogaStep('corpse-pose', kRestSec),
      ];

  Set<String> get poses => {for (final s in play(1)) s.pose};
}

const kRestSec = 60;
const kYogaLeastSec = 60;
const kSunStepSec = 5;

const kYogaPoses = <String, String>{
  'prayer-pose': 'prayer-pose',
  'raised-arms-pose': 'raised-arms-pose',
  'standing-forward-fold': 'standing-forward-fold',
  'low-lunge-pose': 'low-lunge-pose',
  'high-plank': 'I4hDWkc',
  'eight-limb-pose': 'eight-limb-pose',
  'cobra-pose': 'cobra-pose',
  'downward-dog': 'downward-dog',
  'warrior-two': 'warrior-two',
  'triangle-pose': 'triangle-pose',
  'tree-pose': 'tree-pose',
  'chair-pose': 'chair-pose',
  'corpse-pose': 'corpse-pose',
  'cat-cow-stretch': 'cat-cow-stretch',
  'childs-pose': 'childs-pose',
  'butterfly-stretch': 'butterfly-stretch',
  'seated-forward-fold-stretch': 'seated-forward-fold-stretch',
  'glute-bridge': 'glute-bridge',
};

const kHeldPoses = {
  'prayer-pose',
  'raised-arms-pose',
  'standing-forward-fold',
  'low-lunge-pose',
  'eight-limb-pose',
  'cobra-pose',
  'downward-dog',
  'warrior-two',
  'triangle-pose',
  'tree-pose',
  'chair-pose',
  'corpse-pose',
};

const kYogaFlips = {'warrior-two', 'triangle-pose', 'tree-pose'};
const kYogaOnBelly = {'eight-limb-pose', 'cobra-pose'};
const kYogaOnBack = {'corpse-pose', 'glute-bridge'};

const _s = kSunStepSec;

List<YogaStep> _sun(bool right) => [
      const YogaStep('prayer-pose', _s, breath: YogaBreath.exhale),
      const YogaStep('raised-arms-pose', _s, breath: YogaBreath.inhale),
      const YogaStep('standing-forward-fold', _s, breath: YogaBreath.exhale),
      YogaStep('low-lunge-pose', _s, breath: YogaBreath.inhale, cue: right ? 'rightBack' : 'leftBack'),
      const YogaStep('high-plank', _s, breath: YogaBreath.hold),
      const YogaStep('eight-limb-pose', _s, breath: YogaBreath.exhale),
      const YogaStep('cobra-pose', _s, breath: YogaBreath.inhale),
      const YogaStep('downward-dog', _s, breath: YogaBreath.exhale),
      YogaStep('low-lunge-pose', _s, breath: YogaBreath.inhale, cue: right ? 'rightFront' : 'leftFront'),
      const YogaStep('standing-forward-fold', _s, breath: YogaBreath.exhale),
      const YogaStep('raised-arms-pose', _s, breath: YogaBreath.inhale),
      const YogaStep('prayer-pose', _s, breath: YogaBreath.exhale),
    ];

List<YogaStep> _both(String pose, int seconds) =>
    [YogaStep(pose, seconds, side: 1), YogaStep(pose, seconds, side: 2)];

final kYogaFlows = <YogaFlow>[
  YogaFlow('sun', [..._sun(true), ..._sun(false)], rounds: const [1, 3, 6], usual: 3, sport: 'surya-namaskar'),
  YogaFlow('morning', [
    const YogaStep('cat-cow-stretch', 40),
    const YogaStep('childs-pose', 30),
    const YogaStep('downward-dog', 30),
    ..._both('low-lunge-pose', 30),
    const YogaStep('cobra-pose', 20),
    const YogaStep('downward-dog', 20),
    const YogaStep('standing-forward-fold', 30),
    const YogaStep('chair-pose', 20),
    const YogaStep('raised-arms-pose', 20),
    const YogaStep('prayer-pose', 30),
  ]),
  YogaFlow('strong', [
    const YogaStep('cat-cow-stretch', 30),
    const YogaStep('downward-dog', 30),
    const YogaStep('high-plank', 20),
    const YogaStep('cobra-pose', 20),
    const YogaStep('chair-pose', 30),
    ..._both('warrior-two', 40),
    ..._both('triangle-pose', 30),
    const YogaStep('chair-pose', 30),
    const YogaStep('glute-bridge', 30),
    const YogaStep('childs-pose', 30),
    const YogaStep('corpse-pose', 60),
  ]),
  YogaFlow('lifting', [
    const YogaStep('childs-pose', 45),
    const YogaStep('cat-cow-stretch', 40),
    const YogaStep('downward-dog', 30),
    ..._both('low-lunge-pose', 40),
    ..._both('triangle-pose', 30),
    const YogaStep('butterfly-stretch', 45),
    const YogaStep('seated-forward-fold-stretch', 45),
    const YogaStep('corpse-pose', 90),
  ]),
  YogaFlow('run', [
    const YogaStep('standing-forward-fold', 30),
    const YogaStep('downward-dog', 40),
    ..._both('low-lunge-pose', 45),
    ..._both('triangle-pose', 30),
    const YogaStep('butterfly-stretch', 45),
    const YogaStep('seated-forward-fold-stretch', 45),
    const YogaStep('corpse-pose', 60),
  ]),
  YogaFlow('balance', [
    const YogaStep('prayer-pose', 20),
    ..._both('tree-pose', 30),
    const YogaStep('chair-pose', 25),
    ..._both('warrior-two', 30),
    ..._both('tree-pose', 40),
    const YogaStep('raised-arms-pose', 20),
    const YogaStep('prayer-pose', 30),
  ]),
  YogaFlow('sleep', [
    const YogaStep('cat-cow-stretch', 45),
    const YogaStep('childs-pose', 75),
    const YogaStep('butterfly-stretch', 60),
    const YogaStep('seated-forward-fold-stretch', 60),
    const YogaStep('corpse-pose', 180),
  ]),
];

YogaFlow? yogaById(String? id) => kYogaFlows.where((f) => f.id == id).firstOrNull;

const kYogaInSec = 4;
const kYogaOutSec = 6;

YogaBreath yogaBreathAt(YogaStep step, int msInto) => step.breath != YogaBreath.slow
    ? step.breath
    : (msInto ~/ 1000) % (kYogaInSec + kYogaOutSec) < kYogaInSec
        ? YogaBreath.inhale
        : YogaBreath.exhale;

const kYogaEnterMs = 1800;
const _begin = 0.11, _reached = 0.55;

double yogaMoment(String pose, int msInto) {
  if (pose == 'high-plank') return _reached;
  if (pose == 'cat-cow-stretch' && msInto != kYogaEnterMs) {
    const all = (kYogaInSec + kYogaOutSec) * 1000, inhale = kYogaInSec * 1000;
    final ms = msInto % all;
    return ms < inhale ? ms / inhale * 0.5 : 0.5 + (ms - inhale) / (all - inhale) * 0.5;
  }
  return msInto >= kYogaEnterMs ? _reached : _begin + (_reached - _begin) * msInto / kYogaEnterMs;
}
