import '../models/exercise.dart';

typedef Movement = ({String id, bool compound});

const _rules = <(String, String, bool)>[
  (r'reverse wrist curl', 'wrist-extension', false),
  (r'wrist', 'wrist-curl', false),
  (r'nordic|leg curl|hamstring curl', 'leg-curl', false),
  (r'hip thrust|glute bridge|frog pump|hip extension', 'hip-thrust', true),
  (r'seated.*calf raise', 'seated-calf-raise', false),
  (r'calf raise', 'calf-raise', false),
  (r'leg extension', 'leg-extension', false),
  (r'pull through|swing', 'swing', true),
  (r'romanian|good morning|single-leg deadlift', 'hip-hinge', true),
  (r'deadlift|rack pull', 'deadlift', true),
  (r'back extension|hyperextension|superman', 'back-extension', false),
  (r'leg press', 'leg-press', true),
  (r'sissy', 'leg-extension', false),
  (r'split squat|lunge|step-up|step up|pistol|one leg squat|single-leg box squat|shrimp|skater squat|cossack', 'lunge', true),
  (r'squat thrust', 'burpee', false),
  (r'squat', 'squat', true),
  (r'abduction|clamshell|fire hydrant|lateral walk|monster walk', 'hip-abduction', false),
  (r'adduction', 'hip-adduction', false),
  (r'donkey kick|glute kickback|banded kickback', 'glute-kickback', false),
  (r'shrug', 'shrug', false),
  (r'face pull|rear delt|rear lateral|reverse fly|pull-apart|snow angel|y-raise|\bt raise', 'rear-delt', false),
  (r'upright row|high pull(?!-up)', 'upright-row', true),
  (r'lateral raise|side raise', 'lateral-raise', false),
  (r'pullover|straight-arm', 'pullover', false),
  (r'front raise', 'front-raise', false),
  (r'close-grip bench|close grip press|close-grip push|jm press|tate press', 'close-grip-press', true),
  (r'pushdown', 'pushdown', false),
  (r'tricep.*kickback', 'triceps-kickback', false),
  (r'(overhead|standing|seated|back of the head|single arm dumbbell).*tricep', 'overhead-triceps', false),
  (r'tricep.*extension|skull|concentration extension', 'triceps-extension', false),
  (r'(?<!hip )\bdip\b|\bdips\b', 'dip', true),
  (r'pike push|handstand push|overhead press|shoulder press|military|arnold|landmine press|push press|clean and press',
      'overhead-press', true),
  (r'push-up|push up|pushup', 'push-up', true),
  (r'\bfly\b|crossover|pec deck', 'chest-fly', false),
  (r'incline.*(bench press|chest press|hammer press)', 'incline-press', true),
  (r'decline.*(press)', 'decline-press', true),
  (r'bench press|chest press|floor press', 'flat-press', true),
  (r'pulldown|pull-up|pull up|chin-up|muscle-up', 'vertical-pull', true),
  (r'\brow\b|inverted row', 'row', true),
  (r'hammer', 'hammer-curl', false),
  (r'reverse curl|zottman', 'reverse-curl', false),
  (r'preacher|concentration|incline.*curl|bayesian', 'strict-curl', false),
  (r'curl', 'curl', false),
  (r'side plank|human flag', 'side-plank', false),
  (r'plank|hollow', 'plank', false),
  (r'pallof', 'anti-rotation', false),
  (r'twist|woodchop|rotation|windmill', 'twist', false),
  (r'side bend|heel touch', 'side-bend', false),
  (r'leg raise|knee raise|l-sit|flutter', 'leg-raise', false),
  (r'roll', 'rollout', false),
  (r'crunch|sit-up|v-up|tuck$', 'crunch', false),
  (r'front lever|back lever|planche', 'lever-hold', false),
  (r'\bhang\b', 'hang', false),
];

final _compiled = [for (final (pattern, id, compound) in _rules) (RegExp(pattern), id, compound)];
final _cache = <String, Movement>{};

Movement movementOf(Exercise e) => _cache['${e.id}|${e.name}'] ??= _read(e);

Movement _read(Exercise e) {
  final name = e.name.toLowerCase();
  for (final (pattern, id, compound) in _compiled) {
    if (pattern.hasMatch(name)) return (id: id, compound: compound);
  }
  return (id: e.id, compound: e.secondary.length > 1);
}

const kBigMuscles = {'chest', 'back', 'shoulders', 'quads', 'hamstrings', 'glutes'};

const kStrengthLifts = <String, String>{
  'EIeI8Vf': 'bench',
  'JsKq9so': 'bench',
  'qXTaZnJ': 'squat',
  'W9pFVv1': 'squat',
  's7HX1BY': 'squat',
  'ila4NZS': 'deadlift',
  'KgI0tqW': 'deadlift',
  'kTbSH9h': 'press',
  'Kyd9Rz5': 'press',
  'eZyBC3j': 'row',
  'r0z6xzQ': 'row',
};

const kStrengthSteps = <String, Map<String, List<double>>>{
  'male': {
    'bench': [0.7, 1.05, 1.45],
    'squat': [0.95, 1.4, 1.9],
    'deadlift': [1.15, 1.65, 2.2],
    'press': [0.4, 0.65, 0.9],
    'row': [0.55, 0.85, 1.15],
  },
  'female': {
    'bench': [0.4, 0.65, 0.95],
    'squat': [0.65, 1.0, 1.45],
    'deadlift': [0.8, 1.2, 1.7],
    'press': [0.25, 0.42, 0.62],
    'row': [0.35, 0.55, 0.8],
  },
};

double strengthAgeFactor(int age) => age <= 40 ? 1 : (1 - (age - 40) * 0.01).clamp(0.6, 1.0);

List<double> strengthCuts(String lift, String sex, int age) =>
    [for (final c in kStrengthSteps[sex == 'female' ? 'female' : 'male']![lift]!) c * strengthAgeFactor(age)];
