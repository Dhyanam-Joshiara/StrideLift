import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

enum DriveProblem { signedOut, offline, full, blocked, failed }

class DriveError implements Exception {
  const DriveError(this.problem, [this.detail = '']);

  final DriveProblem problem;
  final String detail;

  @override
  String toString() => 'DriveError(${problem.name}) $detail';
}

class DriveFile {
  const DriveFile({required this.id, required this.name, required this.at, required this.bytes});

  final String id;
  final String name;
  final DateTime at;
  final int bytes;

  static DriveFile? parse(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final name = raw['name'];
    final at = DateTime.tryParse('${raw['createdTime'] ?? ''}');
    if (id is! String || name is! String || at == null) return null;
    return DriveFile(id: id, name: name, at: at.toLocal(), bytes: int.tryParse('${raw['size'] ?? ''}') ?? 0);
  }
}

class DriveClient {
  DriveClient({required this.token, required this.dropToken, http.Client? client}) : _http = client ?? http.Client();

  static const scope = 'https://www.googleapis.com/auth/drive.appdata';
  static const _api = 'www.googleapis.com';
  static const _quick = Duration(seconds: 30);
  static const _slow = Duration(minutes: 5);
  static const _zip = 'application/zip';

  final Future<String?> Function() token;
  final Future<void> Function(String token) dropToken;
  final http.Client _http;

  Future<String> account() async {
    final r = await _send('GET', Uri.https(_api, '/drive/v3/about', {'fields': 'user(emailAddress)'}));
    final user = _json(r)['user'];
    return user is Map ? '${user['emailAddress'] ?? ''}' : '';
  }

  Future<List<DriveFile>> list() async {
    final files = <DriveFile>[];
    String? page;
    do {
      final r = await _send(
          'GET',
          Uri.https(_api, '/drive/v3/files', {
            'spaces': 'appDataFolder',
            'pageSize': '100',
            'fields': 'nextPageToken,files(id,name,createdTime,size)',
            'pageToken': ?page,
          }));
      final body = _json(r);
      for (final f in (body['files'] as List?) ?? const []) {
        final file = DriveFile.parse(f);
        if (file != null) files.add(file);
      }
      page = body['nextPageToken'] as String?;
    } while (page != null);
    return files..sort((a, b) => b.at.compareTo(a.at));
  }

  Future<void> upload(String name, Uint8List bytes) async {
    final start = await _send(
      'POST',
      Uri.https(_api, '/upload/drive/v3/files', {'uploadType': 'resumable', 'fields': 'id'}),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'X-Upload-Content-Type': _zip,
        'X-Upload-Content-Length': '${bytes.length}',
      },
      body: utf8.encode(jsonEncode({
        'name': name,
        'parents': ['appDataFolder'],
      })),
    );
    final target = Uri.tryParse(start.headers['location'] ?? '');
    if (target == null || target.scheme != 'https') throw const DriveError(DriveProblem.failed, 'no upload address');
    final done = await _send('PUT', target, headers: {'Content-Type': _zip}, body: bytes, limit: _slow);
    if (_json(done)['id'] is! String) throw const DriveError(DriveProblem.failed, 'upload not confirmed');
  }

  Future<Uint8List> download(String id) async =>
      (await _send('GET', Uri.https(_api, '/drive/v3/files/$id', {'alt': 'media'}), limit: _slow)).bodyBytes;

  Future<void> delete(String id) => _send('DELETE', Uri.https(_api, '/drive/v3/files/$id'));

  Future<http.Response> _send(
    String method,
    Uri url, {
    Map<String, String> headers = const {},
    Uint8List? body,
    Duration limit = _quick,
  }) async {
    for (var attempt = 0;; attempt++) {
      final key = await token();
      if (key == null) throw const DriveError(DriveProblem.signedOut);
      final http.Response r;
      try {
        final request = http.Request(method, url)
          ..headers.addAll(headers)
          ..headers['Authorization'] = 'Bearer $key';
        if (body != null) request.bodyBytes = body;
        r = await _http.send(request).then(http.Response.fromStream).timeout(limit);
      } on DriveError {
        rethrow;
      } catch (e) {
        throw DriveError(DriveProblem.offline, '$e');
      }
      if (r.statusCode >= 200 && r.statusCode < 300) return r;
      if (r.statusCode == 401) {
        await dropToken(key);
        if (attempt == 0) continue;
        throw const DriveError(DriveProblem.signedOut);
      }
      throw _problem(r);
    }
  }

  static DriveError _problem(http.Response r) {
    final reason = RegExp(r'"reason":\s*"([^"]+)"').firstMatch(r.body)?.group(1) ?? '';
    final detail = '${r.statusCode} $reason'.trim();
    if (reason == 'storageQuotaExceeded') return DriveError(DriveProblem.full, detail);
    if (r.statusCode == 403 && !reason.contains('ateLimit')) return DriveError(DriveProblem.blocked, detail);
    return DriveError(DriveProblem.failed, detail);
  }

  static Map<String, dynamic> _json(http.Response r) {
    try {
      final body = jsonDecode(utf8.decode(r.bodyBytes));
      if (body is Map<String, dynamic>) return body;
    } catch (_) {}
    throw DriveError(DriveProblem.failed, 'unreadable answer (${r.statusCode})');
  }
}
