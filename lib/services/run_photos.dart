import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../models/workout.dart';
import '../state/fit_state.dart';
import 'host.dart';
import 'local_store.dart';
import 'media_store.dart';
import 'run_tracker.dart';

class RunShot {
  const RunShot({required this.file, required this.run, required this.at, required this.sec, required this.meters});

  final String file;
  final int run;
  final int at;
  final int sec;
  final double meters;

  RunShot withFile(String file) => RunShot(file: file, run: run, at: at, sec: sec, meters: meters);

  Map<String, dynamic> toJson() => {'f': file, 'r': run, 'a': at, 's': sec, 'm': meters};

  static RunShot? fromJson(Object? j) => j is! Map
      ? null
      : RunShot(
          file: j['f'] as String? ?? '',
          run: (j['r'] as num?)?.toInt() ?? 0,
          at: (j['a'] as num?)?.toInt() ?? 0,
          sec: (j['s'] as num?)?.toInt() ?? 0,
          meters: (j['m'] as num?)?.toDouble() ?? 0,
        );
}

Future<String?> _takePhoto() async =>
    (await ImagePicker().pickImage(source: ImageSource.camera, maxWidth: 1440, maxHeight: 1920, imageQuality: 88))?.path;

Future<List<String>> _lostPhotos() async {
  if (!onAndroid) return const [];
  final lost = await ImagePicker().retrieveLostData();
  return [for (final f in lost.files ?? const <XFile>[]) f.path];
}

class RunPhotos extends ChangeNotifier {
  RunPhotos({Future<String?> Function()? camera, Future<List<String>> Function()? lost, bool? supported})
      : _camera = camera ?? _takePhoto,
        _lost = lost ?? _lostPhotos,
        supported = supported ?? onMobile;

  static RunPhotos instance = RunPhotos();

  static const _key = 'run_photos';

  final Future<String?> Function() _camera;
  final Future<List<String>> Function() _lost;
  final bool supported;

  final List<RunShot> _shots = [];
  RunShot? _pending;
  bool _loaded = false;
  bool _busy = false;
  Future<void>? _restoring;

  bool get busy => _busy;

  List<RunShot> get shots {
    _load();
    return List.unmodifiable(_shots);
  }

  List<RunShot> of(DateTime? started) =>
      started == null ? const [] : [for (final s in shots) if (s.run == started.millisecondsSinceEpoch) s];

  void _load() {
    if (_loaded) return;
    _loaded = true;
    try {
      final j = jsonDecode(Store.instance.note(_key) ?? '{}') as Map;
      for (final raw in (j['shots'] as List?) ?? const []) {
        final shot = RunShot.fromJson(raw);
        if (shot != null && shot.file.isNotEmpty) _shots.add(shot);
      }
      _pending = RunShot.fromJson(j['pending']);
    } catch (_) {}
  }

  void _save() {
    Store.instance.setNote(
        _key, jsonEncode({'shots': [for (final s in _shots) s.toJson()], if (_pending != null) 'pending': _pending!.toJson()}));
    notifyListeners();
  }

  Future<bool> _keep(String path, RunShot at) async {
    final file = await MediaStore.importFor('moment', path);
    if (file == null) return false;
    _shots.add(at.withFile(file));
    return true;
  }

  Future<bool> take(RunTracker tracker) async {
    final started = tracker.startedAt;
    if (_busy || !tracker.active || started == null) return true;
    _load();
    _busy = true;
    final shot = RunShot(
        file: '',
        run: started.millisecondsSinceEpoch,
        at: DateTime.now().millisecondsSinceEpoch,
        sec: tracker.activeSec,
        meters: tracker.meters);
    _pending = shot;
    _save();
    var ok = true;
    try {
      final path = await _camera();
      if (path != null && _pending == shot) ok = await _keep(path, shot);
    } catch (_) {
      ok = false;
    }
    _busy = false;
    _pending = null;
    _save();
    return ok;
  }

  Future<void> restore(RunTracker tracker) => _restoring ??= _restore(tracker).whenComplete(() => _restoring = null);

  Future<void> _restore(RunTracker tracker) async {
    _load();
    if (_busy) return;
    final shot = _pending;
    if (shot != null) {
      try {
        for (final path in await _lost()) {
          await _keep(path, shot);
        }
      } catch (_) {}
      if (_pending != shot) return;
      _pending = null;
      _save();
    }
    final live = tracker.active ? tracker.startedAt?.millisecondsSinceEpoch : null;
    final orphans = [for (final s in _shots) if (s.run != live) s];
    if (orphans.isEmpty) return;
    _toProfile(orphans);
  }

  void attach(DateTime started, LoggedSession session, String Function(double meters) note) {
    final mine = of(started);
    if (mine.isEmpty) return;
    fit.addRunMoments([for (final s in mine) Moment(session.date, s.file, note: note(s.meters), run: true)]);
    _drop(mine);
  }

  void discard(DateTime? started, {required bool keep, String Function(double meters)? note}) {
    final mine = of(started);
    if (mine.isEmpty) return;
    if (keep) return _toProfile(mine, note: note);
    for (final s in mine) {
      MediaStore.delete(s.file);
    }
    _drop(mine);
  }

  void _toProfile(List<RunShot> list, {String Function(double meters)? note}) {
    fit.addRunMoments([
      for (final s in list)
        Moment(DateTime.fromMillisecondsSinceEpoch(s.at), s.file, note: note?.call(s.meters) ?? '', run: true),
    ]);
    _drop(list);
  }

  void _drop(List<RunShot> list) {
    final gone = {for (final s in list) s.file};
    _shots.removeWhere((s) => gone.contains(s.file));
    _save();
  }

  void clear() {
    _loaded = true;
    _shots.clear();
    _pending = null;
    _save();
  }
}
