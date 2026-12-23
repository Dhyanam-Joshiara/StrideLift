import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../brand.dart';
import '../state/fit_state.dart';
import 'local_store.dart';
import 'run_tracker.dart';

enum UpdateStage { idle, checking, current, available, downloading, ready, failed }

enum UpdateProblem { offline, damaged, noFile, busy, blocked }

const kUpdateFile = 'update.json';

class AppUpdate {
  const AppUpdate({required this.version, required this.notes, required this.url, required this.bytes, required this.sha256});

  final String version;
  final String notes;
  final Uri url;
  final int bytes;
  final String sha256;

  static AppUpdate? parse(Object? raw, {required String abi, required String repo}) {
    if (raw is! Map || raw['draft'] == true || raw['prerelease'] == true) return null;
    final version = '${raw['tag_name'] ?? ''}'.replaceFirst(RegExp('^v'), '');
    if (!RegExp(r'^\d+\.\d+\.\d+$').hasMatch(version)) return null;
    for (final a in raw['assets'] is List ? raw['assets'] as List : const []) {
      if (a is! Map || !'${a['name']}'.endsWith('$abi.apk')) continue;
      final url = '${a['browser_download_url']}';
      final digest = RegExp(r'^sha256:([0-9a-f]{64})$').firstMatch('${a['digest']}')?.group(1);
      final bytes = a['size'];
      if (!url.startsWith('$repo/releases/download/') || digest == null || bytes is! int || bytes <= 0) return null;
      return AppUpdate(version: version, notes: _plain('${raw['body'] ?? ''}'), url: Uri.parse(url), bytes: bytes, sha256: digest);
    }
    return null;
  }

  static String _plain(String text) => text
      .replaceAll('\r', '')
      .split('\n')
      .map((l) => l.replaceFirst(RegExp(r'^#+\s*'), '').replaceFirst(RegExp(r'^[-*]\s+'), '• ').replaceAll('**', ''))
      .join('\n')
      .trim();
}

bool isNewer(String candidate, String installed) {
  List<int> parts(String v) => [for (final p in v.split('.')) int.tryParse(p) ?? 0];
  final a = parts(candidate), b = parts(installed);
  for (var i = 0; i < 3; i++) {
    final x = i < a.length ? a[i] : 0, y = i < b.length ? b[i] : 0;
    if (x != y) return x > y;
  }
  return false;
}

class AppUpdater extends ChangeNotifier {
  AppUpdater({http.Client? client, Future<Directory> Function()? folder, this.repo = kRepoUrl, this.installed = kAppVersion})
      : _http = client ?? http.Client(),
        _folder = folder ?? _cache;

  static AppUpdater instance = AppUpdater();

  static const _channel = MethodChannel('gymmane/update');
  static const _note = 'appUpdate';
  static const every = Duration(minutes: 10);
  static const remind = Duration(hours: 12);
  static const _retries = [Duration(seconds: 20), Duration(minutes: 2)];
  static const _stall = Duration(seconds: 40);

  DateTime Function() clock = DateTime.now;

  final http.Client _http;
  final Future<Directory> Function() _folder;
  final String repo;
  final String installed;

  bool supported = false;
  bool automatic = true;
  UpdateStage stage = UpdateStage.idle;
  UpdateProblem? problem;
  AppUpdate? update;
  double progress = 0;
  String _abi = '';
  String _skipped = '';
  String _found = '';
  String _offered = '';
  DateTime? _offeredAt;
  int _tries = 0;
  Timer? _retry;
  DateTime? _checkedAt;
  File? _file;
  bool _waitingForPermission = false;
  bool _cancelled = false;

  static Future<Directory> _cache() async => Directory('${(await getTemporaryDirectory()).path}/updates');

  bool get offer => update != null && update!.version != _skipped && stage != UpdateStage.checking;

  bool get popDue =>
      supported &&
      automatic &&
      offer &&
      (stage == UpdateStage.available || stage == UpdateStage.ready) &&
      (update!.version != _offered ||
          _offeredAt == null ||
          clock().difference(_offeredAt!).abs() >= remind);

  bool get working => stage == UpdateStage.checking || stage == UpdateStage.downloading;

  Future<void> init() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android || repo.isEmpty) return;
    try {
      final info = await _channel.invokeMapMethod<String, dynamic>('info');
      _abi = info?['abi'] as String? ?? '';
      supported = _abi.isNotEmpty && info?['store'] != true;
    } catch (_) {
      return;
    }
    if (!supported) return;
    _load();
    notifyListeners();
    Timer(const Duration(seconds: 3), () => unawaited(checkIfDue()));
  }

  void _load() {
    try {
      final j = jsonDecode(Store.instance.note(_note) ?? '{}') as Map<String, dynamic>;
      automatic = j['auto'] as bool? ?? true;
      _skipped = j['skip'] as String? ?? '';
      _found = j['found'] as String? ?? '';
      _offered = j['pop'] as String? ?? '';
      final shown = (j['popAt'] as num?)?.toInt();
      _offeredAt = shown == null ? null : DateTime.fromMillisecondsSinceEpoch(shown);
      final at = (j['at'] as num?)?.toInt();
      _checkedAt = at == null ? null : DateTime.fromMillisecondsSinceEpoch(at);
    } catch (_) {}
  }

  void _save() => Store.instance.setNote(
      _note,
      jsonEncode({
        'auto': automatic,
        if (_skipped.isNotEmpty) 'skip': _skipped,
        if (_found.isNotEmpty) 'found': _found,
        if (_offered.isNotEmpty) 'pop': _offered,
        if (_offeredAt != null) 'popAt': _offeredAt!.millisecondsSinceEpoch,
        if (_checkedAt != null) 'at': _checkedAt!.millisecondsSinceEpoch,
      }));

  void setAutomatic(bool on) {
    automatic = on;
    _save();
    notifyListeners();
  }

  void skip() {
    _skipped = update?.version ?? '';
    _save();
    notifyListeners();
  }

  void markOffered() {
    final version = update?.version;
    if (version == null) return;
    _offered = version;
    _offeredAt = clock();
    _save();
  }

  Future<void> checkIfDue() async {
    final last = _checkedAt;
    if (!supported || !automatic || working || stage == UpdateStage.ready) return;
    final known = update == null && _found != _skipped && isNewer(_found, installed);
    if (!known && last != null && clock().difference(last).abs() < every) return;
    await check(quiet: true);
    if (_checkFailed && _tries < _retries.length) {
      _retry?.cancel();
      _retry = Timer(_retries[_tries++], () => unawaited(checkIfDue()));
    } else if (!_checkFailed) {
      _tries = 0;
    }
  }

  bool _checkFailed = false;

  Future<Object?> _latest() async {
    const limit = Duration(seconds: 20);
    try {
      final r = await _http.get(Uri.parse('$repo/releases/latest/download/$kUpdateFile')).timeout(limit);
      if (r.statusCode == 200) {
        final raw = jsonDecode(utf8.decode(r.bodyBytes));
        if (AppUpdate.parse(raw, abi: _abi, repo: repo) != null) return raw;
      }
    } catch (e) {
      debugPrint('Update file not read: $e');
    }
    final r = await _http.get(Uri.https('api.github.com', '/repos${Uri.parse(repo).path}/releases/latest'),
        headers: const {'Accept': 'application/vnd.github+json'}).timeout(limit);
    if (r.statusCode != 200 && r.statusCode != 404) throw HttpException('${r.statusCode}');
    return r.statusCode == 404 ? null : jsonDecode(utf8.decode(r.bodyBytes));
  }

  Future<void> check({bool quiet = false}) async {
    if (!supported || working) return;
    final before = stage;
    _set(UpdateStage.checking);
    try {
      final raw = await _latest();
      _checkFailed = false;
      _checkedAt = clock();
      final found = AppUpdate.parse(raw, abi: _abi, repo: repo);
      if (raw is Map && found == null && raw['assets'] is List && (raw['assets'] as List).isEmpty) _checkedAt = null;
      _found = found != null && isNewer(found.version, installed) ? found.version : '';
      if (found == null || !isNewer(found.version, installed)) {
        update = null;
        await _clean();
        _set(UpdateStage.current);
      } else {
        update = found;
        if (!quiet) {
          _skipped = '';
          _offered = found.version;
          _offeredAt = clock();
        }
        _file = await _kept(found);
        _set(_file == null ? UpdateStage.available : UpdateStage.ready);
      }
      _save();
    } catch (e) {
      debugPrint('Update check failed: $e');
      _checkFailed = true;
      quiet ? _set(before) : _fail(UpdateProblem.offline);
    }
  }

  Future<void> start() async {
    final u = update;
    if (u == null || working) return;
    _cancelled = false;
    progress = 0;
    _set(UpdateStage.downloading);
    try {
      final dir = await _folder();
      final file = _apk(dir, u);
      if (!(await file.exists() && await _hash(file) == u.sha256)) {
        await _clean();
        await dir.create(recursive: true);
        final ok = await _download(u, File('${file.path}.part'));
        if (_cancelled) {
          await _clean();
          return _set(UpdateStage.available);
        }
        if (!ok) {
          await _clean();
          return _fail(UpdateProblem.damaged);
        }
        await File('${file.path}.part').rename(file.path);
      }
      _file = file;
      _set(UpdateStage.ready);
    } on FileSystemException catch (e) {
      debugPrint('Update not saved: $e');
      return _fail(UpdateProblem.noFile);
    } catch (e) {
      debugPrint('Update download failed: $e');
      return _fail(UpdateProblem.offline);
    }
    await install();
  }

  File _apk(Directory dir, AppUpdate u) => File('${dir.path}/StrideLift-${u.version}.apk');

  Future<File?> _kept(AppUpdate u) async {
    try {
      final file = _apk(await _folder(), u);
      return await file.exists() && await _hash(file) == u.sha256 ? file : null;
    } catch (_) {
      return null;
    }
  }

  Future<bool> _download(AppUpdate u, File part) async {
    final r = await _http.send(http.Request('GET', u.url)).timeout(_stall);
    if (r.statusCode != 200) throw HttpException('${r.statusCode}');
    final out = part.openWrite();
    Digest? digest;
    final hash = sha256.startChunkedConversion(ChunkedConversionSink.withCallback((d) => digest = d.single));
    var got = 0;
    var shown = 0;
    try {
      await for (final chunk in r.stream.timeout(_stall)) {
        if (_cancelled) return false;
        got += chunk.length;
        if (got > u.bytes) return false;
        out.add(chunk);
        hash.add(chunk);
        final percent = got * 100 ~/ u.bytes;
        if (percent != shown) {
          shown = percent;
          progress = got / u.bytes;
          await out.flush();
          notifyListeners();
        }
      }
    } finally {
      hash.close();
      await out.close();
    }
    return got == u.bytes && digest.toString() == u.sha256;
  }

  Future<String> _hash(File f) async => (await sha256.bind(f.openRead()).first).toString();

  void cancel() {
    if (stage == UpdateStage.downloading) _cancelled = true;
  }

  bool get _training => fit.isWorkoutRunning || fit.recoveryLive != null || RunTracker.instance.active;

  Future<void> install() async {
    final file = _file;
    if (stage != UpdateStage.ready || file == null) return;
    if (_training) {
      problem = UpdateProblem.busy;
      return notifyListeners();
    }
    problem = null;
    try {
      if (await _channel.invokeMethod<bool>('allowed') != true) {
        _waitingForPermission = true;
        problem = UpdateProblem.blocked;
        notifyListeners();
        await _channel.invokeMethod<bool>('allow');
        return;
      }
      fit.persistNow();
      if (await _channel.invokeMethod<bool>('install', {'path': file.path}) != true) problem = UpdateProblem.noFile;
    } catch (_) {
      problem = UpdateProblem.noFile;
    }
    notifyListeners();
  }

  Future<void> onBack() async {
    if (_waitingForPermission) {
      _waitingForPermission = false;
      if (await _channel.invokeMethod<bool>('allowed').catchError((_) => false) == true) return install();
    }
    await checkIfDue();
  }

  Future<void> _clean() async {
    _file = null;
    try {
      final dir = await _folder();
      if (await dir.exists()) await dir.delete(recursive: true);
    } catch (_) {}
  }

  void _fail(UpdateProblem p) {
    problem = p;
    stage = UpdateStage.failed;
    notifyListeners();
  }

  void _set(UpdateStage s) {
    stage = s;
    problem = null;
    notifyListeners();
  }
}
