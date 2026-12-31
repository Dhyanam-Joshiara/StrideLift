import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../social_config.dart';
import '../../state/fit_state.dart';
import '../local_store.dart';
import 'social_auth.dart';
import 'social_db.dart';
import 'social_error.dart';
import 'post_photo.dart';
import 'social_models.dart';
import 'social_post.dart';
import 'social_stats.dart';

export 'social_error.dart';
export 'post_photo.dart' show PostPhoto, PhotoShelf, shrinkPhoto;
export 'social_models.dart';
export 'social_post.dart';

part 'social_chat.dart';
part 'social_feed.dart';
part 'social_groups.dart';
part 'social_people.dart';

const kSocialShares = ['workouts', 'minutes', 'km', 'streak', 'medals'];

class Social extends _SocialCore with _People, _Groups, _Chats, _Feed {
  Social._() : super(project: kSocialProject, apiKey: kSocialApiKey, webClient: kSocialWebClient, chat: kSocialChat);

  @visibleForTesting
  Social.test({
    super.project = 'demo-stridelift',
    super.apiKey = 'key',
    super.webClient = 'client',
    super.client,
    super.hosts,
    super.keys,
    super.source,
    super.clock,
    super.today,
    super.gap,
    super.chat,
  }) : super(testing: true);

  static Social instance = Social._();
}

abstract class _SocialCore extends ChangeNotifier {
  _SocialCore({
    required this.project,
    required this.apiKey,
    required this.webClient,
    http.Client? client,
    this.hosts = const SocialHosts(),
    SocialKeys? keys,
    this.source = const FitSource(),
    this.testing = false,
    this.chat = true,
    DateTime Function()? clock,
    DateTime Function()? today,
    this.gap = const Duration(milliseconds: 1200),
  })  : _keys = keys ?? GoogleSocialKeys(),
        _client = client,
        _clock = clock ?? DateTime.now,
        _today = today ?? todayDate;

  final String project;
  final String apiKey;
  final String webClient;
  final SocialHosts hosts;
  final SocialSource source;
  final bool testing;
  final bool chat;
  final Duration gap;
  final SocialKeys _keys;
  final DateTime Function() _clock;
  final DateTime Function() _today;
  http.Client? _client;

  late final http.Client _http = _client ??= http.Client();
  late final SocialAuth _auth =
      SocialAuth(apiKey: apiKey, http_: _http, hosts: hosts, onChange: _save, clock: _clock);
  late final SocialDb _db = SocialDb(project: project, auth: _auth, http_: _http, hosts: hosts);

  static const _note = 'social';
  static const _cacheNote = 'socialCache';
  static const _recheck = Duration(minutes: 5);
  static const _cardAge = Duration(seconds: 60);
  static const _uploadGap = Duration(minutes: 5);

  bool joined = false;
  bool leaving = false;
  String name = '';
  int color = 0;
  String code = '';
  Set<String> shared = {...kSocialShares};
  SocialMetric board = SocialMetric.workouts;
  List<Friend> friends = [];
  List<SocialGroup> groups = [];
  List<Blocked> blocked = [];
  SocialError? problem;
  bool loading = false;
  bool removedElsewhere = false;
  bool backupHidden = false;

  List<String> _groupIds = [];
  final Map<String, ({int n, DateTime? at})> _seen = {};
  final Map<String, String> _sentCards = {};
  final Set<String> _running = {};
  bool _seenBaseline = false;
  bool _loaded = false;
  DateTime? _checkedAt;
  DateTime? _uploadedAt;
  DateTime? _quietUntil;
  Timer? _uploadTimer;

  bool get configured => project.isNotEmpty && apiKey.isNotEmpty && webClient.isNotEmpty;

  bool get available => configured && (testing || (!kIsWeb && defaultTargetPlatform == TargetPlatform.android));

  String get uid => _auth.uid;

  bool get active => joined && !leaving && _auth.signedIn;

  bool get offered => available && (fit.lacks('age') || fit.profile.age >= kSocialAge);

  Future<String> googleEmail() async => active ? _auth.email() : '';

  bool get needsSignIn => joined && !_auth.signedIn;

  bool busy(String key) => _running.contains(key);

  void init() {
    if (!available) return;
    load();
    fit.addListener(_onFit);
    if (!joined) return;
    Timer(const Duration(seconds: 6), () => unawaited(check()));
  }

  void onBack() {
    if (available && active) unawaited(check());
  }

  void load() {
    if (_loaded) return;
    _loaded = true;
    try {
      final j = jsonDecode(Store.instance.note(_note) ?? '{}') as Map;
      _auth
        ..uid = '${j['uid'] ?? ''}'
        ..refresh = '${j['key'] ?? ''}';
      joined = j['on'] == true;
      leaving = j['leaving'] == true;
      backupHidden = j['noBackup'] == true;
      name = '${j['name'] ?? ''}';
      color = (j['color'] as num?)?.toInt() ?? 0;
      code = '${j['code'] ?? ''}';
      _groupIds = [for (final g in (j['groups'] as List?) ?? const []) '$g'];
      shared = {for (final s in (j['shared'] as List?) ?? kSocialShares) '$s'};
      _seenText = '${j['feedSeen'] ?? ''}';
      board = SocialMetric.values.where((m) => m.name == j['board']).firstOrNull ?? SocialMetric.workouts;
      _sentCards.addAll({for (final e in ((j['cards'] as Map?) ?? const {}).entries) '${e.key}': '${e.value}'});
      for (final e in ((j['seen'] as Map?) ?? const {}).entries) {
        final v = e.value as Map;
        _seen['${e.key}'] = (n: (v['n'] as num?)?.toInt() ?? 0, at: DateTime.tryParse('${v['at']}'));
      }
    } catch (e) {
      debugPrint('Friends: saved state skipped, $e');
    }
    if (!joined) return;
    try {
      final j = jsonDecode(Store.instance.note(_cacheNote) ?? '{}') as Map;
      friends = [for (final f in (j['friends'] as List?) ?? const []) Friend.fromJson(f as Map)];
      groups = [for (final g in (j['groups'] as List?) ?? const []) SocialGroup.fromJson(g as Map)];
      _loadFeed(j['feed'] as List? ?? const []);
      blocked = [
        for (final b in (j['blocked'] as List?) ?? const []) (uid: '${(b as Map)['uid']}', name: '${b['name']}')
      ];
    } catch (e) {
      debugPrint('Friends: saved lists skipped, $e');
    }
  }

  void _save() {
    Store.instance.setNote(
        _note,
        jsonEncode({
          'uid': _auth.uid,
          'key': _auth.refresh,
          'on': joined,
          'leaving': leaving,
          if (backupHidden) 'noBackup': true,
          'name': name,
          'color': color,
          'code': code,
          'groups': _groupIds,
          'shared': [...shared],
          'board': board.name,
          'cards': _sentCards,
          'feedSeen': ?_seenText,
          'seen': {
            for (final e in _seen.entries) e.key: {'n': e.value.n, 'at': ?e.value.at?.toIso8601String()}
          },
        }));
  }

  String? get _seenText;

  set _seenText(String? text);

  List<Object?> _feedJson();

  void _loadFeed(List list);

  void _saveLists() {
    Store.instance.setNote(
        _cacheNote,
        jsonEncode({
          'friends': [for (final f in friends) f.toJson()],
          'groups': [for (final g in groups) g.toJson()],
          'feed': _feedJson(),
          'blocked': [
            for (final b in blocked) {'uid': b.uid, 'name': b.name}
          ],
        }));
  }

  void _changed() {
    _save();
    _saveLists();
    notifyListeners();
  }

  Future<SocialError?> act(String key, Future<void> Function() work) async {
    if (!_running.add(key)) return const SocialError(SocialProblem.again);
    final who = joined ? uid : '';
    notifyListeners();
    try {
      await work();
      problem = null;
      return null;
    } on SocialError catch (e) {
      _heed(e);
      return e;
    } catch (e, s) {
      debugPrint('Friends: $e\n$s');
      return SocialError(SocialProblem.failed, '$e');
    } finally {
      _running.remove(key);
      if (who.isNotEmpty && uid.isEmpty) _clear();
      notifyListeners();
    }
  }

  void _heed(SocialError e) {
    debugPrint('Friends: $e');
    if (e.problem == SocialProblem.busy) _quietUntil = _clock().add(const Duration(minutes: 15));
    if (e.problem == SocialProblem.signedOut) {
      if (e.detail.contains('USER_NOT_FOUND') && joined) {
        removedElsewhere = !leaving;
        forget();
        return;
      }
      _auth.refresh = '';
      _save();
    }
    if (const [SocialProblem.offline, SocialProblem.busy, SocialProblem.setup, SocialProblem.signedOut]
        .contains(e.problem)) {
      problem = e;
    }
  }

  bool get _resting => _quietUntil != null && _clock().isBefore(_quietUntil!);

  Future<void> _ignore(Set<SocialProblem> which, Future<void> Function() work) async {
    try {
      await work();
    } on SocialError catch (e) {
      if (!which.contains(e.problem)) rethrow;
    }
  }

  static const _gone = {SocialProblem.denied, SocialProblem.missing, SocialProblem.clash};

  Future<void> _deleteAll(String collection, {List<SocialWhere> where = const []}) async {
    for (var round = 0; round < 400; round++) {
      final docs = await _db.query(collection, where: where, limit: 50);
      if (docs.isEmpty) return;
      for (var i = 0; i < docs.length; i += 10) {
        await _db.commit([for (final d in docs.skip(i).take(10)) SocialWrite.delete(d.path)]);
      }
    }
  }

  Future<T> _named<T>(String step, Future<T> Function() work) async {
    try {
      return await work();
    } on SocialError catch (e) {
      throw SocialError(e.problem, '$step: ${e.detail}');
    }
  }

  Future<void> _enter(String wanted, int tone, Set<String> share) async {
    final google = await _keys.googleToken();
    if (google == null) throw const SocialError(SocialProblem.canceled);
    await _named('account', () => _auth.signIn(google, expect: joined && _auth.uid.isNotEmpty ? _auth.uid : null));
    final mine = await _named('profile', () => _db.get('private/$uid'));
    if (mine != null) {
      code = '${mine.data['code']}';
      _groupIds = [for (final g in (mine.data['groups'] as List?) ?? const []) '$g'];
      final card = await _db.get('users/$uid');
      if (card != null) {
        final c = SocialCard.read(card.data);
        name = c.name;
        color = c.color;
        if (!joined) {
          final before = {for (final s in kSocialShares) if (card.data[s] != null) s};
          shared = before.intersection(share);
          final label = tidyName(wanted);
          final other = label.isNotEmpty && (label != name || tone != color);
          if (other) {
            name = label;
            color = tone;
          }
          if (other || shared.length < before.length) {
            final now = {'name': name, 'color': color, ...weekStats(source, _today(), shared)};
            await _named(
                'profile',
                () => _db.commit([
                      SocialWrite.patch('users/$uid', now,
                          stamps: const ['updated'], clear: [for (final k in kSocialShares) if (!now.containsKey(k)) k]),
                      if (other) SocialWrite.patch('codes/$code', {'name': name, 'color': color}),
                    ]));
          }
        }
      }
      _seenBaseline = !joined;
    } else {
      final label = tidyName(wanted);
      if (label.isEmpty) throw const SocialError(SocialProblem.failed, 'no name');
      shared = {...share};
      name = label;
      color = tone;
      _groupIds = [];
      for (var left = 3;; left--) {
        code = newCode();
        try {
          await _db.commit([
            SocialWrite.create('private/$uid',
                {'code': code, 'groups': const [], 'age13': true, 'rules': kSocialRules}, stamps: const ['made']),
            SocialWrite.create('users/$uid', {'name': name, 'color': color, ...weekStats(source, _today(), shared)},
                stamps: const ['updated']),
            SocialWrite.create('codes/$code', {'uid': uid, 'name': name, 'color': color}),
          ]);
          break;
        } on SocialError catch (e) {
          if (left <= 1 || !_gone.contains(e.problem)) throw SocialError(e.problem, 'join: ${e.detail}');
        }
      }
    }
    joined = true;
    leaving = false;
    removedElsewhere = false;
    problem = null;
    _changed();
    unawaited(refresh(force: true));
  }

  Future<SocialError?> join({required String as, required int color, required Set<String> share}) =>
      act('join', () => _enter(as, color, share));

  Future<SocialError?> signInAgain() => act('join', () => _enter(name, color, shared));

  Future<void> check() async {
    final last = _checkedAt;
    if (!active || _resting) return;
    if (last != null) {
      final age = _clock().difference(last);
      if (!age.isNegative && age < _recheck) return;
    }
    await refresh();
  }

  Future<void> refresh({bool force = false});

  void _onFit() {
    if (!active || _uploadTimer != null) return;
    _uploadTimer = Timer(const Duration(seconds: 20), _uploadLater);
  }

  void _uploadLater() {
    _uploadTimer = null;
    unawaited(upload());
  }

  Map<String, Object?> _cardFor(SocialGroup? g) {
    final today = _today();
    final c = g?.challenge;
    return {
      'name': name,
      'color': color,
      ...weekStats(source, today, shared),
      if (c != null && !c.waiting(today) && shared.contains(c.metric.name)) ...{
        'chal': c.id,
        'score': challengeScore(source, c),
      },
    };
  }

  Future<void> upload({bool force = false}) async {
    if (!active || (_resting && !force)) return;
    final now = _clock();
    final last = _uploadedAt;
    if (!force && last != null) {
      final wait = _uploadGap - now.difference(last);
      if (wait > Duration.zero && wait <= _uploadGap) {
        _uploadTimer ??= Timer(wait, _uploadLater);
        return;
      }
    }
    final who = uid;
    if (!_running.add('upload')) {
      if (force) _uploadTimer ??= Timer(const Duration(seconds: 5), _uploadLater);
      return;
    }
    try {
      const all = ['week', ...kSocialShares];
      Future<void> put(String path, Map<String, Object?> card, List<String> keys) async {
        final text = jsonEncode(card);
        if (_sentCards[path] == text) return;
        await _db.commit([
          SocialWrite.patch(path, card,
              stamps: const ['updated'], clear: [for (final k in keys) if (!card.containsKey(k)) k])
        ]);
        if (uid != who) return;
        _sentCards[path] = text;
        _uploadedAt = _clock();
        _save();
      }

      await put('users/$uid', _cardFor(null), all);
      for (final g in [...groups]) {
        if (g.state != 'on') continue;
        await _ignore(_gone, () => put('groups/${g.id}/members/$uid', _cardFor(g), const [...all, 'chal', 'score']));
      }
    } on SocialError catch (e) {
      _heed(e);
    } catch (e) {
      debugPrint('Friends: upload failed, $e');
    } finally {
      _running.remove('upload');
    }
  }

  Future<SocialError?> setCard({required String as, required int tone}) => act('card', () async {
        final label = tidyName(as);
        if (label.isEmpty) throw const SocialError(SocialProblem.failed, 'no name');
        await _db.commit([
          SocialWrite.patch('users/$uid', {'name': label, 'color': tone}, stamps: const ['updated']),
          SocialWrite.patch('codes/$code', {'name': label, 'color': tone}),
        ]);
        name = label;
        color = tone;
        _sentCards.clear();
        _changed();
        await upload(force: true);
      });

  Future<SocialError?> setShared(String key, bool on) => act('share', () async {
        final before = {...shared};
        on ? shared.add(key) : shared.remove(key);
        notifyListeners();
        try {
          while (_running.contains('upload')) {
            await Future<void>.delayed(const Duration(milliseconds: 50));
          }
          final card = _cardFor(null);
          await _db.commit([
            SocialWrite.patch('users/$uid', card,
                stamps: const ['updated'], clear: [for (final k in kSocialShares) if (!card.containsKey(k)) k])
          ]);
          for (final id in [..._groupIds]) {
            final g = groups.where((g) => g.id == id).firstOrNull;
            if (g != null && g.state != 'on') continue;
            final mine = _cardFor(g);
            await _ignore(
                _gone,
                () => _db.commit([
                      SocialWrite.patch('groups/$id/members/$uid', mine, stamps: const ['updated'], clear: [
                        for (final k in const [...kSocialShares, 'chal', 'score']) if (!mine.containsKey(k)) k
                      ])
                    ]));
          }
        } catch (_) {
          shared = before;
          _sentCards.clear();
          rethrow;
        }
        _save();
      });

  void hideBackup() {
    backupHidden = true;
    _save();
    notifyListeners();
  }

  void setBoard(SocialMetric m) {
    board = m;
    _save();
    notifyListeners();
  }

  Future<SocialError?> replaceCode() => act('code', () async {
        final next = newCode();
        await _db.commit([
          SocialWrite.patch('private/$uid', {'code': next}),
          SocialWrite.create('codes/$next', {'uid': uid, 'name': name, 'color': color}),
          SocialWrite.delete('codes/$code'),
        ]);
        code = next;
        _changed();
      });

  void _forgetChats();

  void _forgetFeed();

  int get newPosts;

  void forget() {
    if (!joined && _auth.uid.isEmpty) return;
    _clear();
  }

  void _clear() {
    _uploadTimer?.cancel();
    _uploadTimer = null;
    _forgetChats();
    _forgetFeed();
    _auth.forget();
    joined = false;
    leaving = false;
    backupHidden = false;
    name = '';
    color = 0;
    code = '';
    shared = {...kSocialShares};
    board = SocialMetric.workouts;
    friends = [];
    groups = [];
    blocked = [];
    problem = null;
    _groupIds = [];
    _seen.clear();
    _sentCards.clear();
    _seenBaseline = false;
    _checkedAt = null;
    _uploadedAt = null;
    _quietUntil = null;
    _changed();
  }

  Future<void> signOut() async {
    forget();
    await _keys.leave();
  }
}
