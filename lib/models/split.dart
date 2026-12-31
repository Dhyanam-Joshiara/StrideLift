import 'dart:math' as math;

import 'exercise.dart';

class SplitDay {
  const SplitDay({this.muscles = const [], this.sports = const []});

  final List<String> muscles;
  final List<String> sports;

  static const rest = SplitDay();
  static final _known = {for (final m in kMuscles) m.id};

  bool get isRest => muscles.isEmpty && sports.isEmpty;

  bool sameWork(SplitDay other) {
    if (this == other) return true;
    if (muscles.isEmpty || other.muscles.isEmpty) {
      return muscles.isEmpty && other.muscles.isEmpty && sports.any(other.sports.contains);
    }
    final both = muscles.where(other.muscles.contains).length;
    return both * 2 >= math.min(6, math.max(muscles.length, other.muscles.length));
  }

  Map<String, dynamic> toJson() => {
        if (muscles.isNotEmpty) 'm': muscles,
        if (sports.isNotEmpty) 's': sports,
      };

  static SplitDay fromJson(Object? raw) {
    if (raw is! Map) return rest;
    List<String> read(String k) => raw[k] is List ? {for (final x in raw[k] as List) if (x is String) x}.toList() : const [];
    return SplitDay(muscles: read('m').where(_known.contains).toList(), sports: read('s'));
  }

  @override
  bool operator ==(Object other) =>
      other is SplitDay &&
      muscles.length == other.muscles.length &&
      sports.length == other.sports.length &&
      muscles.toSet().containsAll(other.muscles) &&
      sports.toSet().containsAll(other.sports);

  @override
  int get hashCode => Object.hash(Object.hashAllUnordered(muscles), Object.hashAllUnordered(sports));
}

const kMuscleSets = <String, List<String>>{
  'push': ['chest', 'shoulders', 'triceps'],
  'pull': ['back', 'trapezius', 'biceps'],
  'legs': ['quads', 'hamstrings', 'glutes', 'calves'],
  'upper': ['chest', 'back', 'shoulders', 'biceps', 'triceps'],
  'lower': ['quads', 'hamstrings', 'glutes', 'calves', 'abdomen'],
  'full': ['chest', 'back', 'shoulders', 'quads', 'hamstrings', 'glutes', 'abdomen'],
  'arms': ['biceps', 'triceps', 'forearm'],
  'core': ['abdomen', 'obliques', 'lowerback'],
};

Set<String> muscleGroupsOf(Set<String> muscles) {
  final found = <String>{};
  final covered = <String>{};
  final sets = kMuscleSets.entries.toList()..sort((a, b) => b.value.length.compareTo(a.value.length));
  for (final e in sets) {
    if (!muscles.containsAll(e.value) || covered.containsAll(e.value)) continue;
    found.add(e.key);
    covered.addAll(e.value);
  }
  return found;
}

const _push = SplitDay(muscles: ['chest', 'shoulders', 'triceps']);
const _pull = SplitDay(muscles: ['back', 'trapezius', 'biceps']);
const _legs = SplitDay(muscles: ['quads', 'hamstrings', 'glutes', 'calves']);
const _upper = SplitDay(muscles: ['chest', 'back', 'shoulders', 'biceps', 'triceps']);
const _lower = SplitDay(muscles: ['quads', 'hamstrings', 'glutes', 'calves', 'abdomen']);
const _full = SplitDay(muscles: ['chest', 'back', 'shoulders', 'quads', 'hamstrings', 'glutes', 'abdomen']);

const kSplitPresets = <String, Map<int, SplitDay>>{
  'two': {
    1: SplitDay(muscles: ['chest', 'triceps']),
    2: SplitDay(muscles: ['back', 'biceps']),
    3: SplitDay(muscles: ['quads', 'calves']),
    4: SplitDay(muscles: ['shoulders', 'trapezius']),
    5: SplitDay(muscles: ['hamstrings', 'glutes']),
    6: SplitDay(muscles: ['abdomen', 'obliques']),
  },
  'ppl6': {1: _push, 2: _pull, 3: _legs, 4: _push, 5: _pull, 6: _legs},
  'ppl3': {1: _push, 3: _pull, 5: _legs},
  'ul': {1: _upper, 2: _lower, 4: _upper, 5: _lower},
  'one': {
    1: SplitDay(muscles: ['chest']),
    2: SplitDay(muscles: ['back']),
    3: SplitDay(muscles: ['quads', 'hamstrings', 'glutes', 'calves']),
    4: SplitDay(muscles: ['shoulders']),
    5: SplitDay(muscles: ['biceps', 'triceps', 'forearm']),
  },
  'full': {1: _full, 3: _full, 5: _full},
  'mix': {
    1: _push,
    2: SplitDay(sports: ['outdoor-run']),
    3: _pull,
    4: SplitDay(sports: ['badminton']),
    5: _legs,
    6: SplitDay(sports: ['outdoor-run']),
  },
};
