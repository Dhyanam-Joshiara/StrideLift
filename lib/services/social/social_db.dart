import 'dart:convert';

import 'package:http/http.dart' as http;

import 'social_auth.dart';
import 'social_error.dart';

Map<String, Object?> encodeValue(Object? v) => switch (v) {
      null => {'nullValue': null},
      bool b => {'booleanValue': b},
      int n => {'integerValue': '$n'},
      double d => {'doubleValue': d},
      String s => {'stringValue': s},
      DateTime t => {'timestampValue': t.toUtc().toIso8601String()},
      List l => {
          'arrayValue': {'values': [for (final x in l) encodeValue(x)]}
        },
      Map m => {
          'mapValue': {'fields': encodeFields(m)}
        },
      _ => throw ArgumentError('cannot store ${v.runtimeType}'),
    };

Map<String, Object?> encodeFields(Map m) => {for (final e in m.entries) '${e.key}': encodeValue(e.value)};

Object? decodeValue(Object? raw) {
  if (raw is! Map || raw.isEmpty) return null;
  final v = raw.values.first;
  return switch (raw.keys.first) {
    'booleanValue' => v == true,
    'integerValue' => int.tryParse('$v') ?? 0,
    'doubleValue' => v is num ? v.toDouble() : 0.0,
    'stringValue' => '$v',
    'timestampValue' => DateTime.tryParse('$v')?.toUtc(),
    'arrayValue' => [for (final x in ((v as Map?)?['values'] as List?) ?? const []) decodeValue(x)],
    'mapValue' => decodeFields((v as Map?)?['fields']),
    _ => null,
  };
}

Map<String, Object?> decodeFields(Object? raw) =>
    {if (raw is Map) for (final e in raw.entries) '${e.key}': decodeValue(e.value)};

class SocialDoc {
  const SocialDoc(this.path, this.data);

  final String path;
  final Map<String, Object?> data;

  String get id => path.split('/').last;

  static SocialDoc parse(Map raw) =>
      SocialDoc('${raw['name']}'.split('/documents/').last, decodeFields(raw['fields']));
}

class SocialWrite {
  const SocialWrite.create(this.path, this.data, {this.stamps = const []})
      : mask = null,
        adds = const {},
        joins = const {},
        drops = const {},
        exists = false,
        gone = false;

  const SocialWrite.patch(this.path, this.data,
      {this.stamps = const [], this.adds = const {}, List<String> clear = const [], this.joins = const {}, this.drops = const {}})
      : mask = clear,
        exists = true,
        gone = false;

  const SocialWrite.delete(this.path)
      : data = const {},
        mask = null,
        stamps = const [],
        adds = const {},
        joins = const {},
        drops = const {},
        exists = null,
        gone = true;

  final String path;
  final Map<String, Object?> data;
  final List<String>? mask;
  final List<String> stamps;
  final Map<String, int> adds;
  final Map<String, Object> joins;
  final Map<String, Object> drops;
  final bool? exists;
  final bool gone;

  Map<String, Object?> toJson(String root) {
    final name = '$root/$path';
    if (gone) return {'delete': name};
    return {
      'update': {'name': name, 'fields': encodeFields(data)},
      if (mask != null)
        'updateMask': {
          'fieldPaths': [...data.keys, ...mask!]
        },
      if (stamps.isNotEmpty || adds.isNotEmpty || joins.isNotEmpty || drops.isNotEmpty)
        'updateTransforms': [
          for (final f in stamps) {'fieldPath': f, 'setToServerValue': 'REQUEST_TIME'},
          for (final e in adds.entries) {'fieldPath': e.key, 'increment': encodeValue(e.value)},
          for (final e in joins.entries)
            {
              'fieldPath': e.key,
              'appendMissingElements': {'values': [encodeValue(e.value)]}
            },
          for (final e in drops.entries)
            {
              'fieldPath': e.key,
              'removeAllFromArray': {'values': [encodeValue(e.value)]}
            },
        ],
      if (exists != null) 'currentDocument': {'exists': exists},
    };
  }
}

typedef SocialWhere = (String field, String op, Object value);

class SocialDb {
  SocialDb({required this.project, required this.auth, required this.http_, this.hosts = const SocialHosts()});

  final String project;
  final SocialAuth auth;
  final http.Client http_;
  final SocialHosts hosts;

  String get _root => 'projects/$project/databases/(default)/documents';

  Future<SocialDoc?> get(String path) async {
    final r = await _send('GET', '$_root/$path');
    if (r.statusCode == 404) {
      final fault = _fault(r);
      if (fault.problem == SocialProblem.setup) throw fault;
      return null;
    }
    if (r.statusCode != 200) throw _fault(r);
    return SocialDoc.parse(jsonDecode(utf8.decode(r.bodyBytes)) as Map);
  }

  Future<List<SocialDoc>> query(String collection,
      {List<SocialWhere> where = const [], String? order, bool down = false, required int limit}) async {
    final cut = collection.lastIndexOf('/');
    final parent = cut < 0 ? _root : '$_root/${collection.substring(0, cut)}';
    final filters = [
      for (final w in where)
        {
          'fieldFilter': {
            'field': {'fieldPath': w.$1},
            'op': w.$2,
            'value': encodeValue(w.$3),
          }
        }
    ];
    final r = await _send('POST', '$parent:runQuery', {
      'structuredQuery': {
        'from': [
          {'collectionId': collection.substring(cut + 1)}
        ],
        if (filters.length == 1) 'where': filters.first,
        if (filters.length > 1) 'where': {'compositeFilter': {'op': 'AND', 'filters': filters}},
        if (order != null)
          'orderBy': [
            {
              'field': {'fieldPath': order},
              'direction': down ? 'DESCENDING' : 'ASCENDING',
            }
          ],
        'limit': limit,
      }
    });
    if (r.statusCode != 200) throw _fault(r);
    return [
      for (final row in jsonDecode(utf8.decode(r.bodyBytes)) as List)
        if (row is Map && row['document'] is Map) SocialDoc.parse(row['document'] as Map),
    ];
  }

  Future<void> commit(List<SocialWrite> writes) async {
    if (writes.isEmpty) return;
    final r = await _send('POST', '$_root:commit', {
      'writes': [for (final w in writes) w.toJson(_root)]
    });
    if (r.statusCode != 200) throw _fault(r);
  }

  Future<http.Response> _send(String method, String path, [Object? body]) async {
    Future<http.Response> once(String token) => socialSend(() async {
          final request = http.Request(method, Uri.parse('${hosts.store}/$path'))
            ..headers['Authorization'] = 'Bearer $token';
          if (body != null) {
            request.headers['Content-Type'] = 'application/json';
            request.body = jsonEncode(body);
          }
          return http.Response.fromStream(await http_.send(request));
        });
    final r = await once(await auth.token());
    return r.statusCode == 401 ? once(await auth.token(renew: true)) : r;
  }

  SocialError _fault(http.Response r) {
    final (status, text) = socialFault(r);
    final what = '$status $text';
    if (text.contains('SERVICE_DISABLED') || text.contains('has not been used in project') || text.contains('does not exist for project')) {
      return SocialError(SocialProblem.setup, what);
    }
    return SocialError(
        switch (r.statusCode) {
          401 => SocialProblem.signedOut,
          403 => SocialProblem.denied,
          404 => SocialProblem.missing,
          409 => SocialProblem.clash,
          429 => SocialProblem.busy,
          >= 500 => SocialProblem.offline,
          _ => status == 'FAILED_PRECONDITION' ? SocialProblem.clash : SocialProblem.failed,
        },
        what);
  }
}
