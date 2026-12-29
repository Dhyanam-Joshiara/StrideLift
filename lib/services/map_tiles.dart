import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../brand.dart';
import '../models/map_math.dart';
import '../state/fit_state.dart';

const kOsmTileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';
const kOsmCopyrightUrl = 'https://www.openstreetmap.org/copyright';

bool validTileUrl(String url) {
  final uri = Uri.tryParse(url);
  return uri != null && uri.scheme == 'https' && uri.host.isNotEmpty && const ['{z}', '{x}', '{y}'].every(url.contains);
}

class MapTiles extends ChangeNotifier {
  MapTiles({http.Client? client, Future<Directory?> Function()? folder, DateTime Function()? now})
      : _client = client,
        _folder = folder ?? _cacheFolder,
        _now = now ?? DateTime.now;

  static MapTiles instance = MapTiles();

  static const keep = Duration(days: 7);
  static const userAgent = '$kAppName/$kAppVersion (+$kRepoUrl)';
  static const parallel = 2;

  int diskLimit = 50 * 1024 * 1024;
  int memoryLimit = 96;

  http.Client? _client;
  final Future<Directory?> Function() _folder;
  final DateTime Function() _now;

  final _images = <TileId, ui.Image>{};
  final _wanted = <Object, List<TileId>>{};
  final _queue = Queue<TileId>();
  final _busy = <TileId>{};
  final _failed = <TileId, (DateTime, int)>{};
  DateTime? _pausedUntil;
  String _from = '';
  int _writes = 0;

  static Future<Directory?> _cacheFolder() async {
    if (kIsWeb) return null;
    try {
      return Directory('${(await getApplicationCacheDirectory()).path}/map_tiles');
    } catch (_) {
      return null;
    }
  }

  String get template => validTileUrl(fit.mapServer) ? fit.mapServer : kOsmTileUrl;

  ui.Image? image(TileId id) => _from == template ? _images[id] : null;

  void want(Object owner, List<TileId> ids) {
    if (fit.mapOn != true) return release(owner);
    if (_from != template) {
      _drop();
      _from = template;
    }
    _wanted[owner] = ids;
    for (final id in ids) {
      final seen = _images.remove(id);
      if (seen != null) {
        _images[id] = seen;
      } else if (!_busy.contains(id) && !_queue.contains(id) && !_waits(id)) {
        _queue.add(id);
      }
    }
    _trimQueue();
    scheduleMicrotask(_pump);
  }

  void release(Object owner) {
    _wanted.remove(owner);
    _trimQueue();
  }

  void _trimQueue() {
    final all = {for (final ids in _wanted.values) ...ids};
    _queue.removeWhere((id) => !all.contains(id));
  }

  bool get _paused => _pausedUntil != null && _now().isBefore(_pausedUntil!);

  bool _waits(TileId id) {
    final f = _failed[id];
    return f != null && _now().isBefore(f.$1.add(Duration(seconds: math.min(600, 30 << math.min(f.$2 - 1, 5)))));
  }

  void _pump() {
    while (_busy.length < parallel && _queue.isNotEmpty) {
      final id = _queue.removeFirst();
      _busy.add(id);
      unawaited(_load(id, _from).whenComplete(() {
        _busy.remove(id);
        _pump();
      }));
    }
  }

  File? _file(Directory? dir, String from, TileId id) =>
      dir == null ? null : File('${dir.path}/${_hash(from)}_${id.z}_${id.x}_${id.y}.png');

  static String _hash(String text) {
    var h = 0x811c9dc5;
    for (final c in text.codeUnits) {
      h = ((h ^ c) * 0x01000193) & 0xffffffff;
    }
    return h.toRadixString(16);
  }

  Future<void> _load(TileId id, String from) async {
    File? file;
    try {
      file = _file(await _folder(), from, id);
      final saved = file != null && await file.exists();
      if (saved && _now().difference(await file.lastModified()) < keep) return await _show(id, from, await file.readAsBytes());
      if (fit.mapOn != true) return;
      final bytes = _paused ? null : await _fetch(id, from, file);
      if (bytes != null) return await _show(id, from, bytes);
      if (saved) return await _show(id, from, await file.readAsBytes());
      if (!_failed.containsKey(id)) _fail(id);
    } catch (_) {
      _fail(id);
      try {
        await file?.delete();
      } catch (_) {}
    }
  }

  Future<Uint8List?> _fetch(TileId id, String from, File? file) async {
    final url = from.replaceAll('{z}', '${id.z}').replaceAll('{x}', '${id.x}').replaceAll('{y}', '${id.y}');
    try {
      final res = await (_client ??= http.Client())
          .get(Uri.parse(url), headers: kIsWeb ? null : const {'User-Agent': userAgent})
          .timeout(const Duration(seconds: 12));
      if (res.statusCode == 403 || res.statusCode == 418 || res.statusCode == 429) {
        _pausedUntil = _now().add(const Duration(minutes: 10));
        _queue.clear();
      }
      if (res.statusCode != 200 || res.bodyBytes.isEmpty) {
        _fail(id);
        return null;
      }
      _failed.remove(id);
      if (file != null) await _save(file, res.bodyBytes, res.headers['cache-control']);
      return res.bodyBytes;
    } catch (_) {
      _fail(id);
      return null;
    }
  }

  void _fail(TileId id) => _failed[id] = (_now(), (_failed[id]?.$2 ?? 0) + 1);

  Future<void> _save(File file, Uint8List bytes, String? cacheControl) async {
    try {
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes);
      final age = int.tryParse(RegExp(r'max-age=(\d+)').firstMatch(cacheControl ?? '')?[1] ?? '') ?? 0;
      final extra = Duration(seconds: age) - keep;
      await file.setLastModified(_now().add(extra.isNegative ? Duration.zero : extra));
      if (_writes++ % 40 == 0) await prune(file.parent);
    } catch (_) {}
  }

  Future<void> prune([Directory? folder]) async {
    final dir = folder ?? await _folder();
    if (dir == null || !await dir.exists()) return;
    final all = <(File, FileStat)>[
      await for (final f in dir.list())
        if (f is File) (f, await f.stat()),
    ];
    var size = all.fold(0, (s, e) => s + e.$2.size);
    if (size <= diskLimit) return;
    all.sort((a, b) => a.$2.modified.compareTo(b.$2.modified));
    for (final (file, stat) in all) {
      if (size <= diskLimit * 0.8) break;
      await file.delete();
      size -= stat.size;
    }
  }

  Future<void> _show(TileId id, String from, Uint8List bytes) async {
    final codec = await ui.instantiateImageCodec(bytes);
    final image = (await codec.getNextFrame()).image;
    codec.dispose();
    if (from != _from) return image.dispose();
    _images.remove(id)?.dispose();
    _images[id] = image;
    if (_images.length > memoryLimit) {
      final used = {for (final ids in _wanted.values) ...ids};
      for (final old in [..._images.keys]) {
        if (_images.length <= memoryLimit) break;
        if (old != id && !used.contains(old)) _images.remove(old)?.dispose();
      }
    }
    notifyListeners();
  }

  void _drop() {
    for (final image in _images.values) {
      image.dispose();
    }
    _images.clear();
    _queue.clear();
    _failed.clear();
    _pausedUntil = null;
  }

  Future<void> clear() async {
    _wanted.clear();
    _drop();
    notifyListeners();
    try {
      final dir = await _folder();
      if (dir != null && await dir.exists()) await dir.delete(recursive: true);
    } catch (_) {}
  }
}
