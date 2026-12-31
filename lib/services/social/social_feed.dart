part of 'social.dart';

mixin _Feed on _SocialCore, _People {
  static const _page = 10;
  static const _held = 60;
  static const _again = Duration(seconds: 45);
  static const _claps = Duration(minutes: 10);

  PhotoShelf shelf = PhotoShelf();
  List<Post> _posts = [];
  DateTime? _feedSeen;
  DateTime? _ownAt;
  DateTime? _friendsAt;
  DateTime? _sweptAt;
  final Map<String, DateTime> _readFor = {};
  final Map<String, Uint8List> _photos = {};
  final Map<String, Future<Uint8List?>> _asking = {};

  @override
  String? get _seenText => _feedSeen?.toIso8601String();

  @override
  set _seenText(String? text) => _feedSeen = DateTime.tryParse(text ?? '');

  @override
  List<Object?> _feedJson() => [for (final p in _posts.take(30)) p.toJson()];

  @override
  void _loadFeed(List list) => _posts = [for (final p in list) if (p is Map) ?Post.fromJson(p)];

  List<Post> get feed {
    final on = {uid, for (final f in accepted) f.uid};
    final from = _clock().toUtc().subtract(const Duration(days: kPostDays));
    return [for (final p in _posts) if (on.contains(p.by) && p.at.isAfter(from)) p];
  }

  @override
  int get newPosts {
    final seen = _feedSeen;
    return feed.where((p) => p.by != uid && (seen == null || p.at.isAfter(seen))).length;
  }

  Post? get newestPost => feed.where((p) => p.by != uid).firstOrNull;

  bool get postsLeft {
    final day = _clock().toUtc().subtract(const Duration(days: 1));
    return _posts.where((p) => p.by == uid && p.at.isAfter(day)).length < kPostsPerDay;
  }

  void seenFeed() {
    final last = newestPost?.at;
    if (last == null || (_feedSeen != null && !last.isAfter(_feedSeen!))) return;
    _feedSeen = last;
    _save();
    notifyListeners();
  }

  void _take(String by, List<SocialDoc> docs, {required bool whole}) {
    final fresh = [for (final d in docs) ?Post.read(d.id, by, d.data)];
    final ids = {for (final p in fresh) p.id};
    final oldest = fresh.isEmpty ? null : fresh.last.at;
    _posts.removeWhere((p) =>
        p.by == by && (ids.contains(p.id) || whole && (docs.length < _page || oldest == null || !p.at.isBefore(oldest))));
    _posts = [..._posts, ...fresh]..sort((a, b) => b.at.compareTo(a.at));
    if (_posts.length > _held) _posts = _posts.sublist(0, _held);
  }

  Future<void> _readPosts(String by) => _ignore(_SocialCore._gone, () async {
        final from = _clock().toUtc().subtract(const Duration(days: kPostDays));
        final docs = await _db.query('users/$by/posts',
            where: [('at', 'GREATER_THAN_OR_EQUAL', from)], order: 'at', down: true, limit: _page);
        _take(by, docs, whole: true);
      });

  @override
  Future<void> _readFeed(bool force) async {
    final who = uid;
    final now = _clock();
    final late = _friendsAt == null || now.difference(_friendsAt!).abs() > _claps;
    if (force || late) _friendsAt = now;
    final due = <String>[];
    for (final f in accepted) {
      final posted = f.card.posted;
      if (posted == null) {
        _posts.removeWhere((p) => p.by == f.uid);
        continue;
      }
      if (force || late || _readFor[f.uid] != posted) due.add(f.uid);
    }
    if (force || _ownAt == null || now.difference(_ownAt!).abs() > _again) {
      due.add(who);
      _ownAt = now;
    }
    for (var i = 0; i < due.length; i += 6) {
      await Future.wait([for (final u in due.skip(i).take(6)) _readPosts(u)]);
      if (uid != who) return;
    }
    for (final f in accepted) {
      if (f.card.posted case final at? when due.contains(f.uid)) _readFor[f.uid] = at;
    }
    unawaited(shelf.keepOnly({for (final p in feed) if (p.photo) p.id}));
    if (_sweptAt == null || now.difference(_sweptAt!).abs() > const Duration(hours: 20)) {
      _sweptAt = now;
      unawaited(_sweepPosts(who));
    }
  }

  Future<void> _sweepPosts(String who) async {
    try {
      final before = _clock().toUtc().subtract(const Duration(days: kPostDays));
      final old = await _db.query('users/$who/posts', where: [('at', 'LESS_THAN', before)], order: 'at', limit: _page);
      for (final d in old) {
        await _db.commit(_dropPost(who, d.id, d.data['photo'] == true));
      }
    } catch (e) {
      debugPrint('Friends: old posts stay for now, $e');
    }
  }

  List<SocialWrite> _dropPost(String by, String id, bool photo) => [
        if (photo) SocialWrite.delete('users/$by/posts/$id/photo/p'),
        SocialWrite.delete('users/$by/posts/$id'),
      ];

  @override
  Future<void> _deletePosts(String who) async {
    for (var round = 0; round < 100; round++) {
      final docs = await _db.query('users/$who/posts', order: 'at', limit: 20);
      if (docs.isEmpty) return;
      for (final d in docs) {
        await _db.commit(_dropPost(who, d.id, d.data['photo'] == true));
      }
    }
  }

  Future<SocialError?> post(PostDraft draft, {String text = '', PostPhoto? photo, String? id}) => act('post', () async {
        if (!active) throw const SocialError(SocialProblem.signedOut);
        if (!postsLeft) throw const SocialError(SocialProblem.tooMany);
        var p = draft.toPost(id ?? newId(), uid, _clock().toUtc(),
            text: text, photo: photo != null, ratio: photo?.ratio.clamp(0.4, 2.5).toDouble() ?? 1);
        final there = id == null ? null : await _db.get(p.path);
        if (there != null) {
          p = Post.read(p.id, uid, there.data) ?? p;
        } else {
          final me = (await _db.get('users/$uid'))?.data ?? const {};
          final day = math.max(_clock().toUtc().millisecondsSinceEpoch ~/ Duration.millisecondsPerDay, _int(me['pd']));
          final n = _int(me['pd']) == day ? _int(me['pn']) + 1 : 1;
          if (n > kPostsPerDay) throw const SocialError(SocialProblem.tooMany);
          await _db.commit([
            SocialWrite.create(p.path, {...p.facts, 'claps': const []}, stamps: const ['at']),
            if (photo != null) SocialWrite.create('${p.path}/photo/p', {'b': base64Encode(photo.bytes)}),
            SocialWrite.patch('users/$uid', {'post': p.id, 'pd': day, 'pn': n}, stamps: const ['updated', 'posted']),
          ]);
        }
        if (photo != null && p.photo) {
          _photos[p.id] = photo.bytes;
          unawaited(shelf.keep(p.id, photo.bytes));
        }
        _posts = [p, ..._posts.where((x) => x.id != p.id)];
        _changed();
      });

  @override
  Future<void> _takeBackClaps() async {
    final from = _clock().toUtc().subtract(const Duration(days: kPostDays));
    for (final f in accepted) {
      await _ignore(_SocialCore._gone, () async {
        final docs = await _db.query('users/${f.uid}/posts',
            where: [('at', 'GREATER_THAN_OR_EQUAL', from)], order: 'at', down: true, limit: 20);
        for (final d in docs) {
          if (d.data['claps'] case final List l when l.contains(uid)) {
            await _db.commit([SocialWrite.patch(d.path, const {}, drops: {'claps': uid})]);
          }
        }
      });
    }
  }

  Future<SocialError?> clap(Post p) async {
    if (p.by == uid || !active) return null;
    final on = !p.claps.contains(uid);
    void set(bool v) => v ? p.claps.add(uid) : p.claps.remove(uid);
    final e = await act('clap/${p.id}', () async {
      set(on);
      notifyListeners();
      try {
        await _db.commit([
          SocialWrite.patch(p.path, const {}, joins: on ? {'claps': uid} : const {}, drops: on ? const {} : {'claps': uid}),
        ]);
      } catch (_) {
        set(!on);
        rethrow;
      }
      _saveLists();
    });
    return e;
  }

  Future<SocialError?> deletePost(Post p) => act('post/${p.id}', () async {
        await _db.commit([
          ..._dropPost(p.by, p.id, p.photo),
          SocialWrite.patch('users/${p.by}', const {}, stamps: const ['updated', 'posted']),
        ]);
        _posts.removeWhere((x) => x.id == p.id);
        _photos.remove(p.id);
        _changed();
      });

  Uint8List? photoNow(Post p) => _photos[p.id];

  Future<Uint8List?> photoOf(Post p) {
    final have = _photos[p.id];
    if (have != null) return Future.value(have);
    return _asking[p.id] ??= _fetchPhoto(p).whenComplete(() {
      _asking.remove(p.id);
    });
  }

  Future<Uint8List?> _fetchPhoto(Post p) async {
    var bytes = await shelf.read(p.id);
    if (bytes == null) {
      if (!active) return null;
      try {
        final d = await _db.get('${p.path}/photo/p');
        final text = d?.data['b'];
        if (text is! String) return null;
        bytes = base64Decode(text);
        if (!safePhoto(bytes)) return null;
        unawaited(shelf.keep(p.id, bytes));
      } catch (e) {
        debugPrint('Friends: photo not loaded, $e');
        return null;
      }
    }
    if (_photos.length >= 12) _photos.remove(_photos.keys.first);
    return _photos[p.id] = bytes;
  }

  @override
  void _forgetFeed() {
    _posts = [];
    _photos.clear();
    _feedSeen = null;
    _ownAt = null;
    _friendsAt = null;
    _sweptAt = null;
    _readFor.clear();
    unawaited(shelf.keepOnly(const {}));
  }
}

int _int(Object? v) => v is int ? v : 0;
