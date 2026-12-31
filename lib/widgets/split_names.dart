import 'package:flutter/foundation.dart';

import '../l10n/l10n.dart';
import '../models/split.dart';
import '../state/fit_state.dart';

String muscleSetName(String id) => switch (id) {
      'push' => t.setPush,
      'pull' => t.setPull,
      'legs' => t.setLegs,
      'upper' => t.setUpper,
      'lower' => t.setLower,
      'full' => t.setFull,
      'arms' => t.setArms,
      _ => t.setCore,
    };

String splitName(String id) => switch (id) {
      'two' => t.splitTwo,
      'ppl6' => t.splitPpl6,
      'ppl3' => t.splitPpl3,
      'ul' => t.splitUl,
      'one' => t.splitOne,
      'full' => t.splitFull,
      'mix' => t.splitMix,
      'custom' => t.splitCustom,
      _ => t.splitAuto,
    };

String sportName(String id) => id == kStationSport ? t.rcMixName : t.catalogName(id, fit.exerciseById(id)?.name ?? id);

String musclesTitle(List<String> muscles) {
  for (final e in kMuscleSets.entries) {
    if (setEquals(e.value.toSet(), muscles.toSet())) return muscleSetName(e.key);
  }
  for (final e in kMuscleSets.entries) {
    final extra = muscles.where((m) => !e.value.contains(m)).toList();
    if (extra.length <= 2 && e.value.every(muscles.contains)) return [muscleSetName(e.key), ...extra.map(t.muscle)].join(' + ');
  }
  final groups = muscleGroupsOf(muscles.toSet());
  if (groups.length == 2 && {for (final g in groups) ...kMuscleSets[g]!}.length == muscles.toSet().length) {
    return [for (final id in kMuscleSets.keys) if (groups.contains(id)) muscleSetName(id)].join(' + ');
  }
  final names = muscles.map(t.muscle).toList();
  return names.length <= 2 ? names.join(' + ') : t.splitMore(names.take(2).join(', '), names.length - 2);
}

String splitDayTitle(SplitDay d) => d.isRest
    ? t.restDayShort
    : [
        if (d.muscles.isNotEmpty) musclesTitle(d.muscles),
        ...d.sports.map(sportName),
      ].join(', ');

String didTitle(SplitDay done) {
  final m = done.muscles;
  final set = m.length < 3
      ? null
      : kMuscleSets.entries.where((e) => m.every(e.value.contains)).map((e) => muscleSetName(e.key)).firstOrNull;
  return [
    if (m.isNotEmpty) set ?? musclesTitle(m),
    ...done.sports.map(sportName),
  ].join(' + ');
}
