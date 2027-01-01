import '../catalog/movements.dart';
import 'exercise.dart';

enum PartGroup {
  chest(['chest']),
  shoulders(['shoulders']),
  back(['back', 'trapezius', 'lowerback']),
  biceps(['biceps', 'forearm']),
  triceps(['triceps']),
  legs(['quads', 'hamstrings', 'glutes', 'calves']),
  core(['abdomen', 'obliques']);

  const PartGroup(this.muscles);

  final List<String> muscles;

  List<MusclePart> get parts => [for (final p in MusclePart.values) if (p.group == this) p];
}

enum MusclePart {
  chestMiddle(PartGroup.chest, 'chest', true),
  chestUpper(PartGroup.chest, 'chest', true),
  chestLower(PartGroup.chest, 'chest', false),
  shoulderFront(PartGroup.shoulders, 'shoulders', true),
  shoulderSide(PartGroup.shoulders, 'shoulders', true),
  shoulderBack(PartGroup.shoulders, 'shoulders', true),
  backSides(PartGroup.back, 'back', true),
  backMiddle(PartGroup.back, 'back', true),
  backLower(PartGroup.back, 'lowerback', true),
  backTop(PartGroup.back, 'trapezius', false),
  bicepsFront(PartGroup.biceps, 'biceps', true),
  bicepsSide(PartGroup.biceps, 'biceps', false),
  forearm(PartGroup.biceps, 'forearm', false),
  tricepsOuter(PartGroup.triceps, 'triceps', true),
  tricepsLong(PartGroup.triceps, 'triceps', true),
  thighFront(PartGroup.legs, 'quads', true),
  thighBack(PartGroup.legs, 'hamstrings', true),
  glutes(PartGroup.legs, 'glutes', true),
  calf(PartGroup.legs, 'calves', true),
  thighInner(PartGroup.legs, 'quads', false),
  hipSide(PartGroup.legs, 'glutes', false),
  calfDeep(PartGroup.legs, 'calves', false),
  absFront(PartGroup.core, 'abdomen', true),
  absSide(PartGroup.core, 'obliques', true);

  const MusclePart(this.group, this.muscle, this.needed);

  final PartGroup group;
  final String muscle;
  final bool needed;

  static MusclePart? byName(Object? name) => values.where((p) => p.name == name).firstOrNull;
}

typedef PartShares = Map<MusclePart, double>;

const double kMainShare = 1;
const double kHelpShare = 0.5;

const double kPartDone = 1.5;
const double kPartWeek = 2;
const int kPartDays = 7;
const int kPartRepeats = 3;
const int kPartPair = 2;

const _target = <String, MusclePart>{
  'muscle:pectoralis-major': MusclePart.chestMiddle,
  'muscle:pectoralis-major-clavicular': MusclePart.chestUpper,
  'muscle:pectoralis-major-sternocostal': MusclePart.chestMiddle,
  'muscle:pectoralis-major-abdominal': MusclePart.chestLower,
  'muscle:deltoid-anterior': MusclePart.shoulderFront,
  'muscle:deltoid-lateral': MusclePart.shoulderSide,
  'muscle:deltoid-posterior': MusclePart.shoulderBack,
  'muscle:trapezius-upper': MusclePart.backTop,
  'muscle:trapezius-middle': MusclePart.backMiddle,
  'muscle:trapezius-lower': MusclePart.backMiddle,
  'group:rhomboids': MusclePart.backMiddle,
  'muscle:rhomboid-major': MusclePart.backMiddle,
  'muscle:rhomboid-minor': MusclePart.backMiddle,
  'muscle:latissimus-dorsi': MusclePart.backSides,
  'muscle:teres-major': MusclePart.backSides,
  'group:erector-spinae': MusclePart.backLower,
  'muscle:iliocostalis': MusclePart.backLower,
  'muscle:longissimus': MusclePart.backLower,
  'muscle:spinalis': MusclePart.backLower,
  'muscle:lumbar-multifidus': MusclePart.backLower,
  'muscle:quadratus-lumborum': MusclePart.backLower,
  'muscle:biceps-brachii': MusclePart.bicepsFront,
  'muscle:biceps-brachii-long': MusclePart.bicepsFront,
  'muscle:biceps-brachii-short': MusclePart.bicepsFront,
  'muscle:brachialis': MusclePart.bicepsSide,
  'muscle:brachioradialis': MusclePart.forearm,
  'group:wrist-flexors': MusclePart.forearm,
  'group:wrist-extensors': MusclePart.forearm,
  'group:extrinsic-finger-flexors': MusclePart.forearm,
  'muscle:triceps-brachii': MusclePart.tricepsOuter,
  'muscle:triceps-brachii-lateral': MusclePart.tricepsOuter,
  'muscle:triceps-brachii-medial': MusclePart.tricepsOuter,
  'muscle:triceps-brachii-long': MusclePart.tricepsLong,
  'muscle:rectus-abdominis': MusclePart.absFront,
  'group:hip-flexors': MusclePart.absFront,
  'group:abdominal-obliques': MusclePart.absSide,
  'muscle:external-oblique': MusclePart.absSide,
  'muscle:internal-oblique': MusclePart.absSide,
  'group:quadriceps': MusclePart.thighFront,
  'group:vasti': MusclePart.thighFront,
  'muscle:rectus-femoris': MusclePart.thighFront,
  'muscle:vastus-lateralis': MusclePart.thighFront,
  'muscle:vastus-medialis': MusclePart.thighFront,
  'muscle:vastus-intermedius': MusclePart.thighFront,
  'group:hip-extending-hamstrings': MusclePart.thighBack,
  'group:knee-flexing-hamstrings': MusclePart.thighBack,
  'group:hamstrings': MusclePart.thighBack,
  'muscle:biceps-femoris-long': MusclePart.thighBack,
  'muscle:biceps-femoris-short': MusclePart.thighBack,
  'muscle:semitendinosus': MusclePart.thighBack,
  'muscle:semimembranosus': MusclePart.thighBack,
  'group:hip-adductors': MusclePart.thighInner,
  'muscle:adductor-magnus': MusclePart.thighInner,
  'muscle:adductor-longus': MusclePart.thighInner,
  'muscle:adductor-brevis': MusclePart.thighInner,
  'muscle:gracilis': MusclePart.thighInner,
  'muscle:gluteus-maximus': MusclePart.glutes,
  'muscle:gluteus-medius': MusclePart.hipSide,
  'muscle:gluteus-minimus': MusclePart.hipSide,
  'group:gluteal-abductors': MusclePart.hipSide,
  'group:triceps-surae': MusclePart.calf,
  'muscle:gastrocnemius': MusclePart.calf,
  'muscle:gastrocnemius-lateral': MusclePart.calf,
  'muscle:gastrocnemius-medial': MusclePart.calf,
  'muscle:soleus': MusclePart.calfDeep,
};

MusclePart? partOfTarget(String id) => _target[id];

const _usual = <String, MusclePart>{
  'chest': MusclePart.chestMiddle,
  'shoulders': MusclePart.shoulderFront,
  'back': MusclePart.backSides,
  'trapezius': MusclePart.backTop,
  'lowerback': MusclePart.backLower,
  'biceps': MusclePart.bicepsFront,
  'forearm': MusclePart.forearm,
  'triceps': MusclePart.tricepsOuter,
  'quads': MusclePart.thighFront,
  'hamstrings': MusclePart.thighBack,
  'glutes': MusclePart.glutes,
  'calves': MusclePart.calf,
  'abdomen': MusclePart.absFront,
  'obliques': MusclePart.absSide,
};

const _press = {MusclePart.shoulderFront: 0.5, MusclePart.tricepsOuter: 0.5};

const _byId = <String, PartShares>{
  'cable-internal-rotation': {},
  'scapular-push-up': {},
  'yuris-shoulder-band-warmup': {},
  '7xeukSt': {MusclePart.backMiddle: 1},
  'uTBt1HV': {MusclePart.backMiddle: 1},
  'VLYXo8S': {MusclePart.shoulderSide: 1},
  'kettlebell-halo': {MusclePart.shoulderFront: 0.5, MusclePart.shoulderSide: 0.5},
  'xHKN2s8': {MusclePart.shoulderFront: 0.5, MusclePart.shoulderSide: 0.5, MusclePart.backTop: 0.5},
  'iPm26QU': {MusclePart.thighFront: 1, MusclePart.glutes: 0.5},
  'VO2qeJg': {MusclePart.thighInner: 1, MusclePart.absSide: 0.5},
  'SGY8Zui': {MusclePart.shoulderFront: 1, MusclePart.shoulderSide: 0.5, MusclePart.tricepsOuter: 0.5, MusclePart.thighFront: 0.5},
  'kettlebell-clean-and-press': {MusclePart.shoulderFront: 1, MusclePart.shoulderSide: 0.5, MusclePart.tricepsOuter: 0.5, MusclePart.glutes: 0.5, MusclePart.thighBack: 0.5},
  'bird-dog': {MusclePart.absFront: 0.5, MusclePart.backLower: 0.5, MusclePart.glutes: 0.5},
  'BbfB8Gb': {},
  'mExgrF9': {MusclePart.backMiddle: 1, MusclePart.backSides: 0.5, MusclePart.shoulderBack: 0.5, MusclePart.bicepsFront: 0.5},
  'bodyweight-tricep-extension': {MusclePart.tricepsLong: 1, MusclePart.tricepsOuter: 0.5},
  'seal-jack': {MusclePart.chestMiddle: 0.5},
  'mweqJin': {MusclePart.thighFront: 0.5, MusclePart.calf: 0.5},
  'plank-shoulder-tap': {MusclePart.absFront: 1, MusclePart.absSide: 0.5},
  'bicycle-crunch': {MusclePart.absFront: 1, MusclePart.absSide: 0.5},
  'cross-body-crunch': {MusclePart.absSide: 1, MusclePart.absFront: 0.5},
  'cable-high-to-low-fly': {MusclePart.chestLower: 1, MusclePart.chestMiddle: 0.5},
  'cable-low-to-high-fly': {MusclePart.chestUpper: 1, MusclePart.chestMiddle: 0.5},
  'cable-high-to-low-press': {MusclePart.chestLower: 1, MusclePart.chestMiddle: 0.5, ..._press},
  'cable-low-to-high-press': {MusclePart.chestUpper: 1, MusclePart.chestMiddle: 0.5, ..._press},
  'cable-y-raise': {MusclePart.shoulderSide: 1, MusclePart.shoulderBack: 0.5, MusclePart.backMiddle: 0.5},
  'cable-external-rotation': {},
};

const _byMove = <String, PartShares>{
  'incline-press': {MusclePart.chestUpper: 1, MusclePart.chestMiddle: 0.5, ..._press},
  'flat-press': {MusclePart.chestMiddle: 1, MusclePart.chestLower: 0.5, ..._press},
  'decline-press': {MusclePart.chestLower: 1, MusclePart.chestMiddle: 0.5, ..._press},
  'push-up': {MusclePart.chestMiddle: 1, MusclePart.chestLower: 0.5, ..._press},
  'chest-fly': {MusclePart.chestMiddle: 1},
  'overhead-press': {MusclePart.shoulderFront: 1, MusclePart.shoulderSide: 0.5, MusclePart.tricepsOuter: 0.5},
  'lateral-raise': {MusclePart.shoulderSide: 1},
  'front-raise': {MusclePart.shoulderFront: 1},
  'upright-row': {MusclePart.shoulderSide: 1, MusclePart.backTop: 0.5},
  'shrug': {MusclePart.backTop: 1},
  'vertical-pull': {MusclePart.backSides: 1, MusclePart.backMiddle: 0.5, MusclePart.bicepsFront: 0.5},
  'row': {MusclePart.backMiddle: 1, MusclePart.backSides: 0.5, MusclePart.shoulderBack: 0.5, MusclePart.bicepsFront: 0.5},
  'curl': {MusclePart.bicepsFront: 1, MusclePart.bicepsSide: 0.5},
  'strict-curl': {MusclePart.bicepsFront: 1, MusclePart.bicepsSide: 0.5},
  'hammer-curl': {MusclePart.bicepsSide: 1, MusclePart.bicepsFront: 0.5, MusclePart.forearm: 0.5},
  'reverse-curl': {MusclePart.bicepsSide: 1, MusclePart.forearm: 0.5, MusclePart.bicepsFront: 0.5},
  'wrist-curl': {MusclePart.forearm: 1},
  'wrist-extension': {MusclePart.forearm: 1},
  'hang': {MusclePart.forearm: 1},
  'overhead-triceps': {MusclePart.tricepsLong: 1, MusclePart.tricepsOuter: 0.5},
  'triceps-extension': {MusclePart.tricepsOuter: 1, MusclePart.tricepsLong: 0.5},
  'pushdown': {MusclePart.tricepsOuter: 1},
  'triceps-kickback': {MusclePart.tricepsOuter: 1},
  'close-grip-press': {MusclePart.tricepsOuter: 1, MusclePart.chestMiddle: 0.5, MusclePart.shoulderFront: 0.5},
  'squat': {MusclePart.thighFront: 1, MusclePart.glutes: 0.5, MusclePart.thighInner: 0.5},
  'leg-press': {MusclePart.thighFront: 1, MusclePart.glutes: 0.5},
  'lunge': {MusclePart.thighFront: 1, MusclePart.glutes: 0.5},
  'leg-extension': {MusclePart.thighFront: 1},
  'leg-curl': {MusclePart.thighBack: 1},
  'hip-hinge': {MusclePart.thighBack: 1, MusclePart.glutes: 0.5, MusclePart.backLower: 0.5},
  'deadlift': {MusclePart.glutes: 1, MusclePart.backLower: 0.5, MusclePart.thighBack: 0.5, MusclePart.thighFront: 0.5, MusclePart.backTop: 0.5},
  'hip-thrust': {MusclePart.glutes: 1, MusclePart.thighBack: 0.5},
  'glute-kickback': {MusclePart.glutes: 1},
  'swing': {MusclePart.glutes: 1, MusclePart.thighBack: 0.5, MusclePart.backLower: 0.5},
  'hip-abduction': {MusclePart.hipSide: 1},
  'hip-adduction': {MusclePart.thighInner: 1},
  'calf-raise': {MusclePart.calf: 1, MusclePart.calfDeep: 0.5},
  'seated-calf-raise': {MusclePart.calfDeep: 1},
  'back-extension': {MusclePart.backLower: 1, MusclePart.glutes: 0.5, MusclePart.thighBack: 0.5},
  'crunch': {MusclePart.absFront: 1},
  'leg-raise': {MusclePart.absFront: 1},
  'rollout': {MusclePart.absFront: 1},
  'plank': {MusclePart.absFront: 1},
  'side-plank': {MusclePart.absSide: 1},
  'side-bend': {MusclePart.absSide: 1},
  'twist': {MusclePart.absSide: 1, MusclePart.absFront: 0.5},
  'anti-rotation': {MusclePart.absSide: 1, MusclePart.absFront: 0.5},
};

PartShares partShares(Exercise e, {List<String> targets = const [], bool own = false}) {
  if (own) return _fromTargets(targets);
  final fixed = _byId[e.id];
  if (fixed != null) return fixed;
  final name = e.name.toLowerCase();
  final move = movementOf(e).id;
  switch (move) {
    case 'push-up' when e.primary == 'triceps':
      return _byMove['close-grip-press']!;
    case 'push-up' when name.contains('decline'):
      return const {MusclePart.chestUpper: 1, MusclePart.chestMiddle: 0.5, ..._press};
    case 'push-up' when name.contains('pseudo') || name.contains('hindu'):
      return const {MusclePart.chestMiddle: 1, MusclePart.shoulderFront: 1, MusclePart.tricepsOuter: 0.5};
    case 'chest-fly' when name.contains('incline'):
      return const {MusclePart.chestUpper: 1, MusclePart.chestMiddle: 0.5};
    case 'chest-fly' when name.contains('decline'):
      return const {MusclePart.chestLower: 1, MusclePart.chestMiddle: 0.5};
    case 'overhead-press' when name.contains('landmine'):
      return const {MusclePart.shoulderFront: 1, MusclePart.chestUpper: 0.5, MusclePart.tricepsOuter: 0.5};
    case 'dip' when e.primary == 'triceps':
      return const {MusclePart.tricepsOuter: 1, MusclePart.chestLower: 0.5, MusclePart.shoulderFront: 0.5};
    case 'dip':
      return _byMove['decline-press']!;
    case 'pullover' when e.primary == 'back':
      return const {MusclePart.backSides: 1};
    case 'pullover':
      return const {MusclePart.chestMiddle: 1, MusclePart.backSides: 0.5};
    case 'rear-delt':
      final back = e.primary == 'back';
      return {
        if (back) MusclePart.backMiddle: 1,
        MusclePart.shoulderBack: name.contains('y-raise') ? 0.5 : 1,
        if (!back) MusclePart.backMiddle: 0.5,
      };
    case 'triceps-extension' when targets.contains('muscle:triceps-brachii-long'):
      return _byMove['overhead-triceps']!;
    case 'row' when targets.contains('muscle:latissimus-dorsi') && !targets.contains('group:rhomboids'):
      return const {MusclePart.backSides: 1, MusclePart.backMiddle: 0.5, MusclePart.shoulderBack: 0.5, MusclePart.bicepsFront: 0.5};
    case 'row' when e.secondary.contains('lowerback'):
      return {..._byMove['row']!, MusclePart.backLower: 0.5};
    case 'vertical-pull' when e.primary == 'biceps':
      return const {MusclePart.bicepsFront: 1, MusclePart.backSides: 1, MusclePart.backMiddle: 0.5};
    case 'vertical-pull' when name.contains('muscle-up'):
      return const {MusclePart.backSides: 1, MusclePart.tricepsOuter: 0.5, MusclePart.chestLower: 0.5, MusclePart.bicepsFront: 0.5};
    case 'lunge' when e.primary == 'glutes':
      return const {MusclePart.glutes: 1, MusclePart.thighFront: 0.5, MusclePart.hipSide: 0.5};
    case 'lunge' when name.contains('lateral') || name.contains('cossack'):
      return const {MusclePart.thighFront: 1, MusclePart.thighInner: 0.5, MusclePart.glutes: 0.5};
    case 'back-extension' when e.primary == 'glutes':
      return const {MusclePart.glutes: 1, MusclePart.thighBack: 0.5, MusclePart.backLower: 0.5};
  }
  final table = _byMove[move];
  if (table != null && table.keys.any((p) => p.group.muscles.contains(e.primary))) return table;
  return _fallback(e, targets);
}

PartShares _fromTargets(List<String> targets) => {
      for (final id in targets)
        ?_target[id]: kMainShare,
    };

PartShares _fallback(Exercise e, List<String> targets) {
  final out = <MusclePart, double>{};
  for (final MapEntry(key: part, :value) in _fromTargets(targets).entries) {
    out[part] = part.group.muscles.contains(e.primary) ? value : kHelpShare;
  }
  if (!out.values.any((v) => v >= kMainShare)) {
    final part = _usual[e.primary];
    if (part != null) out[part] = kMainShare;
  }
  final pulls = const {'back', 'biceps', 'trapezius'}.contains(e.primary);
  for (final m in e.secondary) {
    final part = m == 'shoulders' && pulls ? MusclePart.shoulderBack : _usual[m];
    if (part != null) out.putIfAbsent(part, () => kHelpShare);
  }
  return out;
}

MusclePart? mainPart(PartShares shares) => mainParts(shares).firstOrNull;

typedef PartWork = ({String id, String primary, PartShares shares, int sets});

Map<MusclePart, double> partSets(Iterable<PartWork> work) {
  final out = <MusclePart, double>{};
  for (final w in work) {
    for (final e in w.shares.entries) {
      out[e.key] = (out[e.key] ?? 0) + e.value * w.sets;
    }
  }
  return out;
}

class PartGap {
  const PartGap({required this.group, required this.done, required this.missing, required this.repeated});

  final PartGroup group;
  final List<MusclePart> done;
  final MusclePart missing;
  final List<String> repeated;
}

bool partShort(MusclePart part, Map<MusclePart, double> now, Map<MusclePart, double> week) =>
    (now[part] ?? 0) < kPartDone && (now[part] ?? 0) + (week[part] ?? 0) < kPartWeek;

PartGap? partGap(List<PartWork> work, {Map<MusclePart, double> week = const {}, bool Function(MusclePart part)? otherDay}) {
  final counted = [for (final w in work) if (w.sets > 0 && w.shares.isNotEmpty) w];
  final now = partSets(counted);
  PartGap? best;
  var size = 0;
  final trained = {for (final w in counted) for (final g in PartGroup.values) if (g.muscles.contains(w.primary)) g};
  for (final g in trained) {
    final mine = [for (final w in counted) if (g.muscles.contains(w.primary)) w];
    if (mine.length < 2) continue;
    final missing = [for (final p in g.parts) if (p.needed && partShort(p, now, week) && !(otherDay?.call(p) ?? false)) p]
      ..sort((a, b) => ((now[a] ?? 0) + (week[a] ?? 0)).compareTo((now[b] ?? 0) + (week[b] ?? 0)));
    final done = [for (final p in g.parts) if ((now[p] ?? 0) >= kPartDone) p];
    if (missing.isEmpty || done.isEmpty) continue;
    final sets = mine.fold(0, (sum, w) => sum + w.sets);
    if (sets <= size) continue;
    size = sets;
    final hits = <MusclePart, List<String>>{};
    for (final w in mine) {
      final part = mainPart(w.shares);
      if (part != null && part.group == g) (hits[part] ??= []).add(w.id);
    }
    final most = hits.values.fold(const <String>[], (a, b) => b.length > a.length ? b : a);
    best = PartGap(
      group: g,
      done: done.where((p) => p.needed).isEmpty ? done : [for (final p in done) if (p.needed) p],
      missing: missing.first,
      repeated: most.length >= kPartRepeats ? most : const [],
    );
  }
  return best;
}

Set<MusclePart> mainParts(PartShares shares) => {for (final e in shares.entries) if (e.value >= kMainShare) e.key};

Set<MusclePart> shortParts(Map<MusclePart, double> now, Map<MusclePart, double> week) =>
    {for (final p in MusclePart.values) if (p.needed && partShort(p, now, week)) p};

T? pickForParts<T>(List<T> queue, PartShares Function(T) shares, {required Set<MusclePart> short, required String muscle}) {
  final wanted = {for (final p in short) if (p.muscle == muscle) p};
  for (final e in queue) {
    if (mainParts(shares(e)).any(wanted.contains)) return e;
  }
  return queue.firstOrNull;
}


enum PartNeed { none, little, helped }

class PartRepeat {
  const PartRepeat({required this.part, required this.count, required this.ids, required this.missing, required this.need});

  final MusclePart part;
  final int count;
  final List<String> ids;
  final MusclePart missing;
  final PartNeed need;
}

Map<MusclePart, List<String>> mainHits(Iterable<PartWork> work) {
  final out = <MusclePart, List<String>>{};
  for (final w in work) {
    if (w.sets <= 0) continue;
    final part = mainPart(w.shares);
    if (part == null) continue;
    final ids = out[part] ??= [];
    if (!ids.contains(w.id)) ids.add(w.id);
  }
  return out;
}

const _worthNaming = {MusclePart.bicepsSide, MusclePart.hipSide, MusclePart.calfDeep};

List<PartRepeat> partRepeats(
  List<PartWork> today, {
  Map<MusclePart, double> week = const {},
  Set<MusclePart> mainLately = const {},
  bool Function(MusclePart part)? elsewhere,
  bool Function(MusclePart part)? otherDay,
  bool pairs = false,
}) {
  final hits = mainHits(today);
  final now = partSets(today);
  final mains = {for (final w in today) if (w.sets > 0) ...mainParts(w.shares)};
  final often = [for (final e in hits.entries) if (e.value.length >= (pairs ? kPartPair : kPartRepeats)) e]
    ..sort((a, b) => b.value.length.compareTo(a.value.length));
  final out = <PartRepeat>[];
  for (final MapEntry(key: part, value: ids) in often) {
    final found = <({MusclePart part, PartNeed need, int rank})>[];
    final two = ids.length < kPartRepeats;
    for (final p in part.group.parts) {
      if (p == part || (otherDay?.call(p) ?? false)) continue;
      final own = p.muscle == part.muscle;
      final sets = now[p] ?? 0;
      if (!p.needed && !(two && p == MusclePart.chestLower)) {
        if (two || !own || !_worthNaming.contains(p) || mains.contains(p) || mainLately.contains(p)) continue;
        found.add((part: p, need: sets > 0 ? PartNeed.helped : PartNeed.none, rank: 3));
        continue;
      }
      if (two) {
        if (own && sets == 0 && !mainLately.contains(p)) found.add((part: p, need: PartNeed.none, rank: p.needed ? 0 : 1));
      } else if (sets < kPartDone) {
        if (!own && (sets + (week[p] ?? 0) >= kPartWeek || (elsewhere?.call(p) ?? false))) continue;
        found.add((part: p, need: sets > 0 ? PartNeed.little : PartNeed.none, rank: own ? 0 : 2));
      } else if (own && !mains.contains(p) && !mainLately.contains(p)) {
        found.add((part: p, need: PartNeed.helped, rank: 1));
      }
    }
    found.sort((a, b) {
      if (a.rank != b.rank) return a.rank.compareTo(b.rank);
      final by = ((now[a.part] ?? 0) + (week[a.part] ?? 0)).compareTo((now[b.part] ?? 0) + (week[b.part] ?? 0));
      return by != 0 ? by : a.part.index.compareTo(b.part.index);
    });
    for (final f in found) {
      out.add(PartRepeat(part: part, count: ids.length, ids: ids, missing: f.part, need: f.need));
    }
  }
  return out;
}
