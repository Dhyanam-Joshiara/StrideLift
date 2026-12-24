import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../models/energy_plan.dart' show HealthFact;
import '../models/nutrition.dart' show Tracker;
import '../models/progress_report.dart';
import '../state/fit_state.dart';
import 'local_store.dart';

const _runIds = {'outdoor-run', 'running'};

class ProgressReports extends ChangeNotifier {
  static ProgressReports instance = ProgressReports();

  static const _note = 'progressReports';

  bool active = false;
  DateTime? since;
  final Set<String> seen = {};
  final Set<ProgressKind> off = {};
  String? _key;
  List<ProgressPeriod> _periods = const [];

  void init() {
    active = true;
    _load();
    if (since == null) {
      since = todayDate();
      _save();
    }
  }

  void _load() {
    try {
      final j = jsonDecode(Store.instance.note(_note) ?? '{}') as Map<String, dynamic>;
      since = DateTime.tryParse(j['since'] as String? ?? '');
      seen
        ..clear()
        ..addAll(((j['seen'] as List?) ?? const []).whereType<String>());
      off
        ..clear()
        ..addAll([
          for (final k in ProgressKind.values)
            if (((j['off'] as List?) ?? const []).contains(k.name)) k,
        ]);
    } catch (_) {}
  }

  void _save() => Store.instance.setNote(
      _note,
      jsonEncode({
        if (since != null) 'since': dayId(since!),
        if (seen.isNotEmpty) 'seen': seen.toList(),
        if (off.isNotEmpty) 'off': [for (final k in off) k.name],
      }));

  void reset() {
    since = active ? todayDate() : null;
    seen.clear();
    off.clear();
    _key = null;
    Store.instance.setNote(_note, '');
    if (active) _save();
    notifyListeners();
  }

  bool shows(ProgressKind kind) => !off.contains(kind);

  void setShown(ProgressKind kind, bool on) {
    on ? off.remove(kind) : off.add(kind);
    _save();
    notifyListeners();
  }

  Map<String, dynamic> backupJson() => {
        'reportsOff': [for (final k in off) k.name]
      };

  void restore(Object? list) {
    if (list is! List) return;
    off
      ..clear()
      ..addAll([
        for (final k in ProgressKind.values)
          if (list.contains(k.name)) k,
      ]);
    _save();
    notifyListeners();
  }

  static bool get mayShowWeight =>
      fit.trackerOn(Tracker.weight) && !(fit.planSafety?.has(HealthFact.eating) ?? false);

  static bool get mayShowFood => fit.nutritionBeta && !(fit.planSafety?.has(HealthFact.eating) ?? false);

  static ReportLog collect() {
    final workouts = <ReportWorkout>[];
    for (final s in fit.sessions) {
      final muscles = <String, int>{};
      final lifts = <String, double>{};
      var km = 0.0, timedKm = 0.0;
      var sec = 0;
      for (final e in s.exercises) {
        if (_runIds.contains(e.id)) {
          for (final x in e.sets) {
            final far = x.km ?? 0;
            km += far;
            if (far > 0 && (x.sec ?? 0) > 0) {
              timedKm += far;
              sec += x.sec!;
            }
          }
          continue;
        }
        final sets = e.workingSets.length;
        if (sets > 0 && e.primary.isNotEmpty) muscles[e.primary] = (muscles[e.primary] ?? 0) + sets;
        final best = e.bestOneRm;
        if (best > (lifts[e.id] ?? 0)) lifts[e.id] = best;
      }
      workouts.add(ReportWorkout(s.dayKey,
          seconds: s.durationSec,
          muscles: muscles,
          lifts: lifts,
          runKm: km,
          runSec: sec,
          timedKm: timedKm,
          light: s.deload));
    }
    final sleepDays = {for (final e in fit.sleepLog) e.day};
    return ReportLog(
      workouts: workouts,
      weights: mayShowWeight ? [for (final w in fit.bodyweight) (dayOf(w.date), w.kg)] : const [],
      sleep: {
        for (final d in sleepDays) d: ?fit.sleepHoursOn(d),
      },
      food: mayShowFood ? {for (final e in fit.foodLog) dayOf(e.at)} : const {},
      other: {for (final m in fit.moods) m.day},
      checkins: fit.checkinDays,
      excused: fit.excusedDays,
      passCap: fit.restPassCapOn,
      medals: fit.gamification
          ? [
              for (final id in AwardId.values)
                if (fit.awardWonAt(id) case final at?) (dayOf(at), id.name),
            ]
          : const [],
    );
  }

  List<ProgressPeriod> periods() {
    final key = [
      todayDate(),
      fit.weekStartDay,
      fit.sessions.length,
      fit.sessions.lastOrNull?.date,
      fit.foodLog.length,
      fit.bodyweight.length,
      fit.sleepLog.length,
      fit.moods.length,
      mayShowWeight,
      mayShowFood,
    ].join('|');
    if (key != _key) {
      _key = key;
      _periods = reportPeriods(collect(), todayDate(), weekStartDay: fit.weekStartDay);
    }
    return _periods;
  }

  ({ProgressPeriod? show, List<ProgressPeriod> covered}) get _due => dueReport(periods(), todayDate(),
      weekStartDay: fit.weekStartDay, seen: seen, off: off, since: since);

  ProgressPeriod? get due => active && off.length < ProgressKind.values.length ? _due.show : null;

  ProgressPeriod? take() {
    final found = _due;
    if (found.show == null) return null;
    seen.addAll([for (final p in found.covered) p.id]);
    _save();
    notifyListeners();
    return found.show;
  }

  ProgressReport build(ProgressPeriod p) => buildReport(collect(), p, weekStartDay: fit.weekStartDay);
}
