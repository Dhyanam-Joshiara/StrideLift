import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../models/interval_plan.dart';
import '../models/route_track.dart';

class SavedRun {
  const SavedRun(this.activity, this.start, this.samples, this.activeMs,
      {this.plan, this.stepIndex = 0, this.stepSec = 0, this.stepMeters = 0, this.stepEnds = const []});

  final IntervalPlan? plan;
  final int stepIndex;
  final double stepSec;
  final double stepMeters;
  final List<({int step, double sec, double meters})> stepEnds;

  final String activity;
  final DateTime start;
  final List<RouteSample> samples;
  final int activeMs;
}

abstract class RunJournal {
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan});
  Future<void> step(int index, double fromSec, double fromMeters);
  Future<void> sample(RouteSample s);
  Future<void> mark({required bool paused, required DateTime at});
  Future<void> auto({required DateTime at, DateTime? stoppedAt});
  Future<SavedRun?> read();
  Future<void> clear();
}

abstract interface class StationJournal {
  Future<void> station(int index, StationTarget target);
}

class FileRunJournal implements RunJournal, StationJournal {
  FileRunJournal({Future<Directory> Function()? dir}) : _dir = dir ?? getApplicationDocumentsDirectory;

  final Future<Directory> Function() _dir;
  Future<void> _queue = Future.value();

  Future<File> _file() async => File('${(await _dir()).path}/live_run.jsonl');

  Future<void> _then(Future<void> Function(File f) work) => _queue = _queue.then((_) async {
        if (kIsWeb) return;
        try {
          await work(await _file());
        } catch (e) {
          debugPrint('Run journal failed: $e');
        }
      });

  Future<void> _line(List<Object?> row) =>
      _then((f) => f.writeAsString('${jsonEncode(row)}\n', mode: FileMode.append, flush: true));

  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) => _then((f) => f.writeAsString(
      '${jsonEncode(['a', activity, start.millisecondsSinceEpoch, if (plan != null) plan.toJson()])}\n', flush: true));

  @override
  Future<void> step(int index, double fromSec, double fromMeters) => _line(['i', index, fromSec, fromMeters]);

  @override
  Future<void> station(int index, StationTarget target) => _line(['t', index, target.toJson()]);

  @override
  Future<void> sample(RouteSample s) => _line(['s', s.lat, s.lon, s.time!.millisecondsSinceEpoch, s.ele, s.seg]);

  @override
  Future<void> mark({required bool paused, required DateTime at}) => _line([paused ? 'p' : 'r', at.millisecondsSinceEpoch]);

  @override
  Future<void> auto({required DateTime at, DateTime? stoppedAt}) => _line(stoppedAt == null
      ? ['g', at.millisecondsSinceEpoch]
      : ['q', at.millisecondsSinceEpoch, stoppedAt.millisecondsSinceEpoch]);

  @override
  Future<void> clear() => _then((f) async {
        if (await f.exists()) await f.delete();
      });

  @override
  Future<SavedRun?> read() async {
    SavedRun? out;
    await _then((f) async {
      if (await f.exists()) out = parse(await f.readAsLines());
    });
    return out;
  }

  static SavedRun? parse(List<String> lines) {
    String? activity;
    DateTime? start;
    final samples = <RouteSample>[];
    var activeMs = 0;
    int? since;
    int? last;
    IntervalPlan? plan;
    var stations = <StationTarget>[];
    var step = (0, 0.0, 0.0);
    final ends = <({int step, double sec, double meters})>[];
    for (final line in lines) {
      try {
        final row = jsonDecode(line) as List;
        switch (row[0]) {
          case 'a':
            activity = row[1] as String;
            since = last = (row[2] as num).toInt();
            start = DateTime.fromMillisecondsSinceEpoch(since);
            if (row.length > 3) plan = IntervalPlan.fromJson(row[3]);
            stations = [...?plan?.stations];
          case 'i':
            step = ((row[1] as num).toInt(), (row[2] as num).toDouble(), (row[3] as num).toDouble());
            ends.removeWhere((e) => e.step >= step.$1);
            if (step.$1 > 0) ends.add((step: step.$1, sec: step.$2, meters: step.$3));
            if (since != null) last = math.max(last ?? 0, since + (step.$2 * 1000).round() - activeMs);
          case 't':
            final at = (row[1] as num).toInt();
            final target = StationTarget.fromJson(row[2]);
            if (target != null && at >= 0 && at < stations.length) stations[at] = target;
          case 's':
            last = (row[3] as num).toInt();
            samples.add(RouteSample((row[1] as num).toDouble(), (row[2] as num).toDouble(),
                time: DateTime.fromMillisecondsSinceEpoch(last),
                ele: (row[4] as num?)?.toDouble(),
                seg: (row[5] as num).toInt()));
          case 'p':
            final at = (row[1] as num).toInt();
            if (since != null && at > since) activeMs += at - since;
            since = null;
          case 'q':
            final at = (row[1] as num).toInt();
            final stopped = (row[2] as num).toInt();
            if (since != null && at > since) activeMs += at - since;
            since = null;
            while (samples.length > 1 && samples.last.time!.millisecondsSinceEpoch > stopped) {
              samples.removeLast();
            }
          case 'r' || 'g':
            since = last = (row[1] as num).toInt();
        }
      } catch (_) {
        continue;
      }
    }
    if (activity == null || start == null) return null;
    if (since != null && last != null && last > since) activeMs += last - since;
    return SavedRun(activity, start, samples, activeMs,
        plan: plan == null || stations.isEmpty
            ? plan
            : IntervalPlan.guided(plan.parts, walks: plan.walks, stations: stations, indoor: plan.indoor),
        stepIndex: step.$1, stepSec: step.$2, stepMeters: step.$3, stepEnds: ends);
  }
}
