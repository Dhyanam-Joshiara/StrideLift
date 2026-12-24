import 'muscle_parts.dart';

enum BodyArea {
  chestUpper(MusclePart.chestUpper, ['muscle:pectoralis-major-clavicular']),
  chestMiddle(MusclePart.chestMiddle, ['muscle:pectoralis-major-sternocostal']),
  chestLower(MusclePart.chestLower, ['muscle:pectoralis-major-abdominal']),
  shoulderFront(MusclePart.shoulderFront, ['muscle:deltoid-anterior']),
  shoulderSide(MusclePart.shoulderSide, ['muscle:deltoid-lateral']),
  shoulderBack(MusclePart.shoulderBack, ['muscle:deltoid-posterior'], back: true),
  backTop(MusclePart.backTop, ['muscle:trapezius-upper'], back: true),
  backMiddle(MusclePart.backMiddle, ['muscle:trapezius-middle', 'muscle:trapezius-lower', 'group:rhomboids'], back: true),
  backSides(MusclePart.backSides, ['muscle:latissimus-dorsi', 'muscle:teres-major'], back: true),
  backLower(MusclePart.backLower, ['group:erector-spinae'], back: true),
  bicepsFront(MusclePart.bicepsFront, ['muscle:biceps-brachii']),
  bicepsSide(MusclePart.bicepsSide, ['muscle:brachialis']),
  forearm(MusclePart.forearm, ['muscle:brachioradialis', 'group:wrist-flexors', 'group:wrist-extensors']),
  tricepsLong(MusclePart.tricepsLong, ['muscle:triceps-brachii-long'], back: true),
  tricepsOuter(MusclePart.tricepsOuter, ['muscle:triceps-brachii-lateral'], back: true),
  tricepsInner(MusclePart.tricepsOuter, ['muscle:triceps-brachii-medial'], back: true),
  thighMid(MusclePart.thighFront, ['muscle:rectus-femoris']),
  thighOut(MusclePart.thighFront, ['muscle:vastus-lateralis', 'group:vasti']),
  thighIn(MusclePart.thighFront, ['muscle:vastus-medialis', 'group:vasti']),
  thighInner(MusclePart.thighInner, ['group:hip-adductors']),
  backThighOut(MusclePart.thighBack, ['muscle:biceps-femoris-long', 'muscle:biceps-femoris-short'], back: true),
  backThighIn(MusclePart.thighBack, ['muscle:semitendinosus', 'muscle:semimembranosus'], back: true),
  glutes(MusclePart.glutes, ['muscle:gluteus-maximus'], back: true),
  hipSide(MusclePart.hipSide, ['muscle:gluteus-medius'], back: true),
  calfOut(MusclePart.calf, ['muscle:gastrocnemius-lateral'], back: true),
  calfIn(MusclePart.calf, ['muscle:gastrocnemius-medial'], back: true),
  calfDeep(MusclePart.calfDeep, ['muscle:soleus'], back: true),
  absFront(MusclePart.absFront, ['muscle:rectus-abdominis']),
  absSide(MusclePart.absSide, ['group:abdominal-obliques']);

  const BodyArea(this.part, this.names, {this.back = false});

  final MusclePart part;
  final List<String> names;
  final bool back;

  String get muscle => part.muscle;

  List<String> get real => [for (final n in names) if (n != 'group:vasti') n];
}

typedef AreaWork = Map<BodyArea, double>;

const kUnderneath = {
  'muscle:pectoralis-minor',
  'muscle:levator-scapulae',
  'muscle:supraspinatus',
  'muscle:infraspinatus',
  'muscle:teres-minor',
  'muscle:subscapularis',
  'muscle:transversus-abdominis',
  'muscle:lumbar-multifidus',
  'muscle:quadratus-lumborum',
  'muscle:vastus-intermedius',
  'muscle:gluteus-minimus',
  'group:hip-flexors',
  'group:iliopsoas',
  'muscle:iliacus',
  'muscle:psoas-major',
  'group:deep-hip-rotators',
  'muscle:piriformis',
  'muscle:tibialis-posterior',
};

const _scopes = [
  ['trapezius', 'back', 'lowerback'],
  ['abdomen', 'obliques'],
];

List<String> scopeOf(String muscle) =>
    _scopes.where((s) => s.contains(muscle)).firstOrNull ?? [muscle];

List<BodyArea> areasOfMuscle(String muscle) => [for (final a in BodyArea.values) if (a.muscle == muscle) a];

List<BodyArea> areasOfPart(MusclePart part) => [for (final a in BodyArea.values) if (a.part == part) a];

List<BodyArea> areasInScope(String muscle) {
  final scope = scopeOf(muscle);
  return [for (final a in BodyArea.values) if (scope.contains(a.muscle)) a];
}

AreaWork areaWork(PartShares shares, List<String> targets) {
  final out = <BodyArea, double>{};
  for (final MapEntry(key: part, value: share) in shares.entries) {
    final all = areasOfPart(part);
    final named = [for (final a in all) if (a.names.any(targets.contains)) a];
    final fine = {for (final a in all) ...a.names};
    final whole = targets.any((id) => partOfTarget(id) == part && !fine.contains(id) && !kUnderneath.contains(id));
    for (final a in named.isEmpty || whole ? all : named) {
      out[a] = share;
    }
  }
  return out;
}

BodyArea? mainArea(AreaWork work, String primary) {
  BodyArea? best;
  for (final a in BodyArea.values) {
    final share = work[a] ?? 0;
    if (share <= 0) continue;
    final better = best == null || share > work[best]! || (share == work[best]! && a.muscle == primary && best.muscle != primary);
    if (better) best = a;
  }
  return best;
}

List<String> underneath(List<String> targets) => [for (final id in targets) if (kUnderneath.contains(id)) id];
