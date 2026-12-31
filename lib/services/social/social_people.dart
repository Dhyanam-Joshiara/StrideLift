part of 'social.dart';

mixin _People on _SocialCore {
  List<Friend> get accepted => friends.where((f) => f.on).toList();

  List<Friend> get incoming => friends.where((f) => f.state == 'asked' && !f.asked).toList();

  List<Friend> get outgoing => friends.where((f) => f.state == 'asked' && f.asked).toList();

  Friend? friend(String uid) => friends.where((f) => f.uid == uid).firstOrNull;

  bool isBlocked(String uid) => blocked.any((b) => b.uid == uid);

  Future<void> _readGroups();

  Future<void> _readFeed(bool force);

  Future<void> _deletePosts(String who);

  Future<void> _takeBackClaps();

  List<String> _applyLinks(List<SocialDoc> docs) {
    final old = {for (final f in friends) f.uid: f};
    final next = <Friend>[];
    for (final d in docs) {
      final f = Friend.read(uid, d.id, d.data);
      if (f == null || f.state == 'off') continue;
      final was = old[f.uid];
      if (was != null && (f.on || f.asked) && was.name.isNotEmpty) {
        f.card = was.card;
        f.cardAt = was.cardAt;
      }
      next.add(f);
      final seen = _seen[f.link];
      final at = f.theirsAt;
      if (_seenBaseline || (seen?.at != null && at != null && !at.isAfter(seen!.at!))) {
        _seen[f.link] = (n: f.theirs, at: at);
      }
    }
    next.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    friends = next;
    if (docs.length >= 100) return const [];
    final there = {for (final d in docs) d.id};
    final ended = [for (final f in old.values) if (f.on && !next.any((n) => n.link == f.link)) f.link];
    ended.forEach(_forgetRoom);
    return [for (final id in ended) if (!there.contains(id)) id];
  }

  Future<void> _sweepChat(String id) => _ignore(_SocialCore._gone, () => _deleteAll('links/$id/messages'));

  Future<void>? _refreshing;

  @override
  Future<void> refresh({bool force = false}) =>
      _refreshing ??= _refresh(force).whenComplete(() => _refreshing = null);

  Future<void> _refresh(bool force) async {
    if (!active || (_resting && !force)) return;
    final who = uid;
    loading = true;
    notifyListeners();
    try {
      final mine = await _db.get('private/$who');
      if (uid != who) return;
      if (mine == null) {
        removedElsewhere = true;
        loading = false;
        forget();
        return;
      }
      code = '${mine.data['code']}';
      _groupIds = [for (final g in (mine.data['groups'] as List?) ?? const []) '$g'];
      if (_seenBaseline) await _readBlocked();
      final docs = await _db.query('links', where: [('users', 'ARRAY_CONTAINS', who)], limit: 100);
      if (uid != who) return;
      final vanished = _applyLinks(docs);
      _checkedAt = _clock();
      notifyListeners();
      await _readCards(force);
      await _readGroups();
      if (uid != who) return;
      await _readFeed(force);
      if (uid != who) return;
      _seenBaseline = false;
      problem = null;
      _changed();
      for (final d in docs) {
        if (d.data['state'] == 'off') await _ignore(_SocialCore._gone, () => _cleanLink(d.id));
      }
      for (final id in vanished) {
        await _sweepChat(id);
      }
      await upload();
    } on SocialError catch (e) {
      _heed(e);
    } catch (e, s) {
      debugPrint('Friends: refresh failed, $e\n$s');
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> _readCards(bool force) async {
    final now = _clock();
    final due = accepted.where((f) {
      final at = f.cardAt;
      return force || at == null || now.difference(at).abs() > _SocialCore._cardAge;
    }).toList();
    for (var i = 0; i < due.length; i += 6) {
      await Future.wait([for (final f in due.skip(i).take(6)) _readCard(f)]);
    }
  }

  Future<void> _readCard(Friend f) => _ignore(_SocialCore._gone, () async {
        final d = await _db.get('users/${f.uid}');
        if (d == null) return;
        f.card = SocialCard.read(d.data);
        f.cardAt = _clock();
      });

  Future<void> _readBlocked() async {
    final docs = await _db.query('blocks', where: [('by', 'EQUAL', uid)], limit: 100);
    blocked = [for (final d in docs) (uid: '${d.data['who']}', name: tidyName('${d.data['name']}'))];
  }

  Future<SocialError?> ask(String text) => act('ask', () async {
        final wanted = readCode(text);
        if (wanted == null) throw const SocialError(SocialProblem.badCode);
        if (wanted == code) throw const SocialError(SocialProblem.ownCode);
        final found = await _db.get('codes/$wanted');
        if (found == null) throw const SocialError(SocialProblem.badCode);
        final who = '${found.data['uid']}';
        if (who == uid) throw const SocialError(SocialProblem.ownCode);
        final known = friend(who);
        if (known != null && known.state == 'asked' && !known.asked) return _accept(known);
        if (known != null) throw const SocialError(SocialProblem.already);
        if (friends.length >= kFriendsMost) throw const SocialError(SocialProblem.tooMany);
        final id = pairId(uid, who);
        try {
          await _db.commit([
            SocialWrite.create('links/$id', {
              'users': id.split('_'),
              'by': uid,
              'state': 'asked',
              'code': wanted,
              'fromName': name,
              'fromColor': color,
              'n0': 0,
              'n1': 0,
            }, stamps: const ['made'])
          ]);
        } on SocialError catch (e) {
          if (!_SocialCore._gone.contains(e.problem)) rethrow;
          await _refresh(true);
          final now = friend(who);
          if (now != null && now.state == 'asked' && !now.asked) return _accept(now);
          if (now == null) throw const SocialError(SocialProblem.denied);
        }
        friends = [
          ...friends.where((f) => f.uid != who),
          Friend(uid: who, link: id, state: 'asked', asked: true, card: SocialCard.read(found.data)),
        ];
        _changed();
      });

  Future<void> _accept(Friend f) async {
    if (accepted.length >= kFriendsMost) throw const SocialError(SocialProblem.tooMany);
    await _db.commit([
      SocialWrite.patch('links/${f.link}', const {'state': 'on'}, stamps: const ['since'])
    ]);
    final now = Friend(uid: f.uid, link: f.link, state: 'on', asked: f.asked, card: f.card);
    friends = [for (final x in friends) x.uid == f.uid ? now : x];
    _changed();
    try {
      await _readCard(now);
    } on SocialError catch (e) {
      _heed(e);
    }
    _changed();
  }

  void _drop(Friend f) {
    friends = friends.where((x) => x.uid != f.uid).toList();
    _seen.remove(f.link);
    _changed();
  }

  Future<SocialError?> accept(Friend f) => act('friend/${f.uid}', () => _settle(f, () => _accept(f)));

  Future<SocialError?> decline(Friend f) => act('friend/${f.uid}', () async {
        await _settle(f, () => _db.commit([SocialWrite.delete('links/${f.link}')]));
        _drop(f);
      });

  Future<void> _settle(Friend f, Future<void> Function() work) async {
    try {
      await work();
    } on SocialError catch (e) {
      if (_SocialCore._gone.contains(e.problem)) await _refresh(true);
      rethrow;
    }
  }

  Future<void> _end(Friend f) => _db.commit([
        SocialWrite.patch('links/${f.link}', const {'state': 'off'})
      ]);

  Future<void> _cleanLink(String id) async {
    await _deleteAll('links/$id/messages');
    await _db.commit([SocialWrite.delete('links/$id')]);
  }

  void _forgetRoom(String id);

  Future<SocialError?> remove(Friend f) => act('friend/${f.uid}', () async {
        await _ignore(_SocialCore._gone, () => _end(f));
        _forgetRoom(f.link);
        _drop(f);
        await _ignore(_SocialCore._gone, () => _cleanLink(f.link));
      });

  Future<SocialError?> block(String who, String label) => act('friend/$who', () async {
        final f = friend(who);
        final tag = tidyName(label).isEmpty ? '?' : tidyName(label);
        final link = pairId(uid, who);
        var there = isBlocked(who);
        for (var left = 3;; left--) {
          try {
            await _db.commit([
              if (friend(who)?.on ?? false)
                SocialWrite.patch('links/$link', const {'state': 'off'})
              else
                SocialWrite.delete('links/$link'),
              if (!there)
                SocialWrite.create('blocks/${uid}_$who', {'by': uid, 'who': who, 'name': tag}, stamps: const ['at']),
            ]);
            break;
          } on SocialError catch (e) {
            if (left <= 1 || !_SocialCore._gone.contains(e.problem)) rethrow;
            await _refresh(true);
            await _ignore(_SocialCore._gone, () async => there = await _db.get('blocks/${uid}_$who') != null);
          }
        }
        blocked = [...blocked.where((b) => b.uid != who), (uid: who, name: tag)];
        if (f != null) {
          _forgetRoom(f.link);
          _drop(f);
          if (f.on) await _ignore(_SocialCore._gone, () => _cleanLink(f.link));
        }
        _changed();
      });

  Future<SocialError?> unblock(String who) => act('friend/$who', () async {
        await _ignore(_SocialCore._gone, () => _db.commit([SocialWrite.delete('blocks/${uid}_$who')]));
        blocked = blocked.where((b) => b.uid != who).toList();
        _changed();
      });

  static String _postIn(String place) {
    final id = RegExp(r'^users/[A-Za-z0-9]{1,128}/posts/([A-Za-z0-9]{20})$').firstMatch(place)?[1];
    return id == null ? '' : '_$id';
  }

  Future<SocialError?> report({required String who, required String reason, String place = '', String text = ''}) =>
      act('report/$who', () => _ignore(const {SocialProblem.clash}, () => _db.commit([
            SocialWrite.create('reports/${uid}_${who}_$reason${_postIn(place)}', {
              'by': uid,
              'who': who,
              'reason': reason,
              'place': clipText(place, 200),
              'text': clipText(text, kTextMost),
            }, stamps: const ['at'])
          ])));

  Future<void> _leaveGroup(String id);

  Future<SocialError?> deleteAccount() => act('delete', () async {
        if (leaving && _auth.signedIn) await _auth.token(renew: true);
        if (!_auth.signedIn || !_auth.fresh) {
          final google = await _keys.googleToken();
          if (google == null) throw const SocialError(SocialProblem.canceled);
          await _auth.signIn(google, expect: uid.isEmpty ? null : uid);
        }
        leaving = true;
        _uploadTimer?.cancel();
        _uploadTimer = null;
        _save();
        notifyListeners();
        final mine = await _db.get('private/$uid');
        if (mine != null) {
          await _takeBackClaps();
          for (var round = 0; round < 20; round++) {
            final docs = await _db.query('links', where: [('users', 'ARRAY_CONTAINS', uid)], limit: 100);
            if (docs.isEmpty) break;
            for (final d in docs) {
              await _ignore(_SocialCore._gone, () async {
                if (d.data['state'] == 'on') {
                  await _db.commit([
                    SocialWrite.patch(d.path, const {'state': 'off'})
                  ]);
                }
                await _cleanLink(d.id);
              });
            }
          }
          for (final f in [...friends]) {
            await _sweepChat(f.link);
          }
          await _ignore(_SocialCore._gone, () => _deletePosts(uid));
          _groupIds = [for (final g in (mine.data['groups'] as List?) ?? const []) '$g'];
          for (final g in [..._groupIds]) {
            await _leaveGroup(g);
          }
          await _deleteAll('blocks', where: [('by', 'EQUAL', uid)]);
          await _db.commit([
            SocialWrite.delete('codes/${mine.data['code']}'),
            SocialWrite.delete('users/$uid'),
            SocialWrite.delete('private/$uid'),
          ]);
        }
        await _auth.deleteAccount();
        forget();
        await _keys.leave();
      });
}
