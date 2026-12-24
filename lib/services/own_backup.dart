import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart' show getCrc32;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../brand.dart';
import '../models/backup_rules.dart';
import '../state/fit_state.dart';
import 'alarm_store.dart';
import 'auto_backup.dart';
import 'backup_zip.dart';
import 'local_store.dart';
import 'media_store.dart';
import 'own_backup_pack.dart';
import 'run_tracker.dart';

enum RestoreOutcome { done, damaged, foreign, newer, busy, failed, full }

class BackupCopy {
  const BackupCopy(this.name, this.at, {this.path, this.size = 0, this.photos = false});

  final String name;
  final DateTime at;
  final String? path;
  final int size;
  final bool photos;

  bool get kept => path != null;
}

class OwnBackup extends ChangeNotifier {
  OwnBackup({this.testing = false, DateTime Function()? now, Future<String> Function()? home, Future<String> Function()? temp})
      : _now = now ?? DateTime.now,
        _home = home ?? (() async => (await getApplicationSupportDirectory()).path),
        _temp = temp ?? (() async => (await getTemporaryDirectory()).path);

  static OwnBackup instance = OwnBackup();

  static const channel = MethodChannel('gymmane/ownbackup');
  static const _note = 'ownBackup';
  static const _androidDir = 'android_backup';
  static const _keptDir = 'own_backup';
  static const _slot = 'data.zip';
  static const _foundPrefix = 'found-';
  static const _beforePrefix = 'before-';
  static const _noOwnFolderCheck = 29;

  final bool testing;
  final DateTime Function() _now;
  final Future<String> Function() _home;
  final Future<String> Function() _temp;

  bool on = true;
  bool withPhotos = true;
  DateTime? lastAt;
  DateTime? _okAt;
  DateTime? _since;
  DateTime? photosAt;
  int photosLeft = 0;
  int _photosKey = 0;
  int _crc = 0;
  bool failed = false;
  bool _owns = false;
  bool _passed = false;
  bool _asked = false;
  bool _staleSeen = false;
  bool _granted = true;
  bool running = false;
  bool restoring = false;
  int missing = 0;
  BackupInfo? found;
  String? _foundPath;
  int _seenSessions = 0;
  bool _afterWorkout = false;
  bool _listening = false;
  Timer? _soon;
  Timer? _start;

  bool get supported => testing || (!kIsWeb && Platform.isAndroid);

  bool get needsOk => supported && on && !_granted;

  bool get _sessionOpen => fit.session != null && !fit.session!.complete && !fit.session!.manual;

  bool get training =>
      (_sessionOpen && !fit.sessionPaused) || fit.recoveryLive != null || RunTracker.instance.active;

  bool get stale =>
      supported &&
      on &&
      fit.hasRecords &&
      backupStale(now: _now(), last: _okAt, since: _since ?? _now(), failed: failed);

  bool get askDue => needsOk && !_asked && fit.onboarded && fit.sessions.isNotEmpty && !training;

  bool get staleDue => stale && !_staleSeen && !training;

  Future<void> init() async {
    load();
    if (!supported) return;
    if (_since == null) {
      _since = _now();
      _save();
    }
    if (!fit.onboarded) {
      try {
        await look().timeout(const Duration(seconds: 4));
      } catch (_) {}
    }
    _seenSessions = fit.sessions.length;
    if (!_listening) fit.addListener(_onFit);
    _listening = true;
    unawaited(refreshAccess());
    _start?.cancel();
    _start = Timer(const Duration(seconds: 9), onLeave);
  }

  void load() {
    final raw = Store.instance.note(_note);
    if (raw == null || raw.isEmpty) return;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      DateTime? at(String k) => j[k] is num ? DateTime.fromMillisecondsSinceEpoch((j[k] as num).toInt()) : null;
      on = j['on'] as bool? ?? true;
      withPhotos = j['photos'] as bool? ?? true;
      lastAt = at('at');
      _okAt = at('ok');
      _since = at('since');
      photosAt = at('photosAt');
      photosLeft = (j['photosLeft'] as num?)?.toInt() ?? 0;
      _photosKey = (j['photosKey'] as num?)?.toInt() ?? 0;
      _crc = (j['crc'] as num?)?.toInt() ?? 0;
      failed = j['failed'] == true;
      _owns = j['owns'] == true;
      _passed = j['passed'] == true;
      _asked = j['asked'] == true;
      _staleSeen = j['staleSeen'] == true;
    } catch (_) {}
  }

  void _save() {
    int? ms(DateTime? d) => d?.millisecondsSinceEpoch;
    Store.instance.setNote(
        _note,
        jsonEncode({
          'on': on,
          'photos': withPhotos,
          'at': ?ms(lastAt),
          'ok': ?ms(_okAt),
          'since': ?ms(_since),
          'photosAt': ?ms(photosAt),
          if (photosLeft > 0) 'photosLeft': photosLeft,
          'photosKey': _photosKey,
          'crc': _crc,
          if (failed) 'failed': true,
          if (_owns) 'owns': true,
          if (_passed) 'passed': true,
          if (_asked) 'asked': true,
          if (_staleSeen) 'staleSeen': true,
        }));
    notifyListeners();
  }

  Future<void> refreshAccess() async {
    if (!supported) return;
    try {
      final s = await channel.invokeMapMethod<String, dynamic>('state');
      final ok = s == null || (s['sdk'] as num? ?? _noOwnFolderCheck) >= _noOwnFolderCheck || s['granted'] == true;
      if (ok == _granted) return;
      _granted = ok;
      notifyListeners();
    } catch (_) {}
  }

  Future<bool> askAccess() async {
    _asked = true;
    _save();
    try {
      _granted = await channel.invokeMethod<bool>('ask') ?? false;
    } catch (_) {}
    notifyListeners();
    if (_granted) unawaited(run(force: true));
    return _granted;
  }

  void declineAsk() {
    _asked = true;
    _save();
  }

  void closeStale() {
    _staleSeen = true;
    _save();
  }

  Future<void> setOn(bool value) async {
    on = value;
    if (value) {
      _crc = 0;
      _save();
      await run();
      return;
    }
    _soon?.cancel();
    failed = false;
    _staleSeen = false;
    _save();
    try {
      final android = await _folder(_androidDir), kept = await _folder(_keptDir);
      for (final f in _found(android)) {
        await f.rename('${kept.path}/${_base(f)}');
      }
      final slot = File('${android.path}/$_slot');
      if (await slot.exists()) _owns ? await slot.delete() : await slot.rename('${kept.path}/${_foundName()}');
    } catch (e) {
      debugPrint('Own backup clean up failed: $e');
    }
  }

  void setPhotos(bool value) {
    withPhotos = value;
    _photosKey = 0;
    photosAt = null;
    photosLeft = 0;
    _save();
  }

  void _onFit() {
    final count = fit.sessions.length;
    final grew = count > _seenSessions;
    _seenSessions = count;
    if (!grew || !on || restoring) return;
    _afterWorkout = true;
    _soon?.cancel();
    _soon = Timer(const Duration(seconds: 4), onLeave);
  }

  void onLeave() {
    if (!supported || !on || training) return;
    if (_afterWorkout || backupDue(now: _now(), last: _okAt)) unawaited(run());
  }

  Future<bool> run({bool force = false}) async {
    if (!supported || running || restoring || training || !fit.onboarded || !fit.hasRecords) return false;
    if (!on && !force) return false;
    running = true;
    notifyListeners();
    var ok = false;
    try {
      ok = await _run(force);
    } catch (e) {
      debugPrint('Own backup failed: $e');
    }
    running = false;
    failed = !ok;
    if (ok) {
      _afterWorkout = false;
      _okAt = _now();
      _staleSeen = false;
    }
    _save();
    return ok;
  }

  Future<bool> _run(bool force) async {
    for (var i = 0; i < 100 && (AutoBackup.instance.running || AutoBackup.instance.pulling); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    await refreshAccess();
    fit.persistNow();
    final text = Store.instance.savedText;
    if (text == null || text.isEmpty) return false;
    final now = _now();
    final pieces = _pieces();
    final total = pieces.fold(0, (a, p) => a + p.size);
    final small = total <= kSmallMediaBytes;
    final names = [for (final p in pieces) if (p.exists) p.file]..sort();
    final key = getCrc32(utf8.encode(names.join('|')));
    final photos = withPhotos && !small && key != _photosKey && (force || photosDue(now: now, last: photosAt));
    final work = Directory('${await _temp()}/own-backup');
    if (await work.exists()) await work.delete(recursive: true);
    await work.create(recursive: true);
    try {
      final alarm = _alarm();
      final gone = !AutoBackup.instance.holds(_crc) && (await _files()).isEmpty;
      final job = PackJob(
        text: text,
        folder: work.path,
        app: kAppVersion,
        at: now.millisecondsSinceEpoch,
        lastCrc: force || failed || gone ? 0 : _crc,
        pieces: pieces,
        whole: withPhotos && small && total > 0,
        photos: photos,
        alarm: alarm,
      );
      final packed = await _pack(job);
      if (packed.unchanged) return true;
      if (on) await _keepForAndroid(File(packed.data!));
      if (AutoBackup.instance.holds(packed.crc)) {
        lastAt = AutoBackup.instance.lastAt;
      } else {
        if (!await _put(packed.whole ?? packed.data!, backupName(now))) return false;
        lastAt = now;
      }
      _crc = packed.crc;
      if (packed.photos case final path? when await _put(path, backupName(now, photos: true))) {
        photosAt = now;
        photosLeft = packed.left;
        _photosKey = key;
      }
      await _prune(now);
      return true;
    } finally {
      try {
        await work.delete(recursive: true);
      } catch (_) {}
    }
  }

  List<PackPiece> _pieces() => [
        for (final p in backupMedia())
          if (MediaStore.pathFor(p.file) case final path?) PackPiece(p.group, p.key, p.file, p.path, path, _size(path)),
      ];

  int _size(String path) {
    try {
      final s = File(path).statSync();
      return s.type == FileSystemEntityType.file ? s.size : 0;
    } catch (_) {
      return 0;
    }
  }

  (String, String)? _alarm() {
    final name = fit.alarmSound;
    final path = AlarmStore.pathFor(name);
    return name == null || path == null || _size(path) > 1024 * 1024 ? null : (name, path);
  }

  Future<bool> _put(String path, String name) async =>
      _granted && (await channel.invokeMethod<bool>('write', {'path': path, 'name': name}) ?? false);

  Future<List<BackupFile>> _files() async {
    if (!_granted) return const [];
    try {
      final raw = await channel.invokeListMethod<Map>('list') ?? const [];
      return parseBackups([for (final f in raw) ('${f['name']}', (f['size'] as num?)?.toInt() ?? 0)]);
    } catch (_) {
      return const [];
    }
  }

  Future<void> _prune(DateTime now) async {
    for (final name in backupsToDrop(await _files(), now: now, since: _since ?? now)) {
      try {
        await channel.invokeMethod<bool>('delete', {'name': name});
      } catch (_) {}
    }
  }

  Future<Directory> _folder(String name) async {
    final dir = Directory('${await _home()}/$name');
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  static String _base(FileSystemEntity f) => f.uri.pathSegments.last;

  static List<File> _found(Directory dir) => [
        for (final f in dir.listSync())
          if (f is File && (_base(f).startsWith(_foundPrefix) || _base(f).startsWith(_beforePrefix))) f,
      ];

  String _foundName() => '$_foundPrefix${_now().millisecondsSinceEpoch}.zip';

  Future<void> _keepForAndroid(File data) async {
    try {
      if (await data.length() > kAndroidCopyBytes) return;
      await _setAside();
      final draft = '${(await _folder(_keptDir)).path}/next.zip';
      await data.copy(draft);
      await File(draft).rename('${(await _folder(_androidDir)).path}/$_slot');
      _owns = true;
    } catch (e) {
      debugPrint('Copy for Android failed: $e');
    }
  }

  Future<void> _setAside() async {
    if (_owns) return;
    final dir = await _folder(_androidDir);
    final slot = File('${dir.path}/$_slot');
    if (await slot.exists()) await slot.rename('${dir.path}/${_foundName()}');
  }

  Future<void> look() async {
    if (_passed || _owns) return;
    final dir = await _folder(_androidDir);
    final slot = File('${dir.path}/$_slot');
    for (final f in [if (await slot.exists()) slot, ..._found(dir)]) {
      final path = f.path;
      final info = await inspect(path);
      if (!info.ok) continue;
      found = info;
      _foundPath = path;
      notifyListeners();
      return;
    }
  }

  Future<BackupInfo> inspect(String path) => _inspect(path);

  static Future<BackupInfo> _inspect(String path) => compute(readBackupInfo, path);

  static Future<Packed> _pack(PackJob job) => compute(packBackup, job);

  Future<void> startNew() async {
    try {
      await _setAside();
    } catch (_) {}
    _passed = true;
    found = null;
    _foundPath = null;
    _save();
  }

  Future<RestoreOutcome> bringBackFound() async {
    final path = _foundPath;
    if (path == null) return RestoreOutcome.failed;
    final outcome = await restore(path);
    if (outcome == RestoreOutcome.done) {
      _owns = path.endsWith('/$_slot');
      _passed = true;
      found = null;
      _foundPath = null;
      _save();
    }
    return outcome;
  }

  Future<List<BackupCopy>> copies() async {
    final out = [for (final f in await _files()) BackupCopy(f.name, f.at, size: f.size, photos: f.photos)];
    try {
      final android = await _folder(_androidDir);
      final slot = File('${android.path}/$_slot');
      final kept = [
        if (!_owns && slot.existsSync()) slot,
        ..._found(android),
        ..._found(await _folder(_keptDir)),
      ];
      for (final f in kept) {
        final info = await inspect(f.path);
        if (info.ok) out.add(BackupCopy(_base(f), info.at ?? f.lastModifiedSync(), path: f.path, size: f.lengthSync()));
      }
    } catch (_) {}
    return out;
  }

  Future<String?> fetch(BackupCopy copy) async {
    if (copy.path != null) return copy.path;
    try {
      final target = '${await _temp()}/chosen-backup';
      return await channel.invokeMethod<bool>('read', {'name': copy.name, 'path': target}) == true ? target : null;
    } catch (_) {
      return null;
    }
  }

  Future<String?> pick() async {
    try {
      return await channel.invokeMethod<String>('pick');
    } catch (_) {
      return '';
    }
  }

  Future<RestoreOutcome> restore(String path) async {
    if (restoring || running || training || _sessionOpen) return RestoreOutcome.busy;
    final info = await inspect(path);
    if (!info.ok) return RestoreOutcome.values.byName(info.health.name);
    File? before;
    if (fit.hasRecords) {
      final saved = on && await run(force: true);
      if (!saved) {
        before = await _keepBefore();
        if (before == null) return RestoreOutcome.failed;
      }
    }
    restoring = true;
    notifyListeners();
    var ok = false;
    MediaStore.full = false;
    try {
      final head = await File(path).openRead(0, 5).expand((b) => b).toList();
      ok = looksLikeZip(Uint8List.fromList(head))
          ? await restoreBackupArchive(openBackup(path), keepOld: true)
          : fit.importJson(await File(path).readAsString());
    } catch (e) {
      debugPrint('Restore failed: $e');
      if (MediaStore.isFull(e)) MediaStore.full = true;
    }
    if (ok) {
      if (!fit.onboarded) fit.completeOnboarding();
      fit.persistNow();
      AutoBackup.instance.forgetHistory();
      _since = _now();
      _crc = 0;
      _photosKey = 0;
      _okAt = null;
      _afterWorkout = false;
      _seenSessions = fit.sessions.length;
      countMissing();
    } else if (before != null && await before.exists()) {
      await before.delete();
    }
    restoring = false;
    _save();
    return ok
        ? RestoreOutcome.done
        : MediaStore.full
            ? RestoreOutcome.full
            : RestoreOutcome.failed;
  }

  Future<File?> _keepBefore() async {
    try {
      fit.persistNow();
      final text = Store.instance.savedText;
      if (text == null) return null;
      final now = _now();
      final dir = await _folder(_keptDir);
      final folder = dir.path;
      for (final f in _found(dir)) {
        if (_base(f).startsWith(_beforePrefix)) await f.delete();
      }
      final job = PackJob(text: text, folder: folder, app: kAppVersion, at: now.millisecondsSinceEpoch, pieces: _pieces());
      final packed = await _pack(job);
      return await File(packed.data!).rename('$folder/$_beforePrefix${now.millisecondsSinceEpoch}.zip');
    } catch (e) {
      debugPrint('Copy before restoring failed: $e');
      return null;
    }
  }

  void countMissing() {
    missing = _pieces().where((p) => !p.exists).length;
    notifyListeners();
  }

  Future<int> addPhotos(String path) async {
    var added = 0;
    try {
      if (!(await inspect(path)).ok) return 0;
      final archive = openBackup(path);
      final data = jsonDecode(utf8.decode(archive.findFile(kBackupJsonEntry)!.readBytes()!)) as Map<String, dynamic>;
      for (final p in _pieces()) {
        if (p.exists) continue;
        final from = (data[p.group] as Map?)?[p.key];
        final bytes = from is String ? archive.findFile(from)?.readBytes() : null;
        if (bytes != null && await MediaStore.saveNamed(p.file, bytes) != null) added++;
      }
    } catch (e) {
      debugPrint('Adding photos failed: $e');
    }
    countMissing();
    if (added > 0) fit.refreshWidgets();
    return added;
  }

  Future<void> forget() async {
    _soon?.cancel();
    for (var i = 0; i < 50 && running; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    lastAt = null;
    _okAt = null;
    photosAt = null;
    photosLeft = 0;
    _photosKey = 0;
    _crc = 0;
    failed = false;
    _owns = false;
    _staleSeen = false;
    _since = _now();
    _seenSessions = 0;
    missing = 0;
    _save();
    try {
      for (final name in [_androidDir, _keptDir]) {
        final dir = await _folder(name);
        for (final f in dir.listSync()) {
          await f.delete();
        }
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    _soon?.cancel();
    _start?.cancel();
    if (_listening) fit.removeListener(_onFit);
    super.dispose();
  }
}
