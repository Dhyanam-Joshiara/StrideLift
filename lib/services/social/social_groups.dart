part of 'social.dart';

mixin _Groups on _SocialCore, _People {
  SocialGroup? group(String id) => groups.where((g) => g.id == id).firstOrNull;

  List<Friend> get _others => accepted;

  String nameOf(String who, {SocialGroup? inside}) {
    if (who == uid) return name;
    final card = inside?.member(who)?.card ?? _others.where((f) => f.uid == who).firstOrNull?.card;
    return card?.name ?? '';
  }

  @override
  Future<void> _readGroups() async {
    final who = uid;
    final found = <SocialGroup>[];
    final lost = <String>[];
    for (final id in [..._groupIds]) {
      SocialDoc? d;
      try {
        d = await _db.get('groups/$id');
      } on SocialError catch (e) {
        if (e.problem != SocialProblem.denied) rethrow;
      }
      if (d == null) {
        if (await _db.get('groups/$id/members/$uid') == null) {
          lost.add(id);
        } else if (group(id) case final old?) {
          found.add(old);
        }
        continue;
      }
      final g = SocialGroup.read(id, d.data)..members = group(id)?.members ?? const [];
      if (g.state == 'off') {
        if (g.owner == uid) unawaited(_ignore(_SocialCore._gone, () => _close(g)).catchError((Object _) {}));
        continue;
      }
      found.add(g);
      final seen = _seen[id];
      if (_seenBaseline || (seen?.at != null && g.lastAt != null && !g.lastAt!.isAfter(seen!.at!))) {
        _seen[id] = (n: g.messages, at: g.lastAt);
      }
    }
    if (uid != who) return;
    groups = found;
    if (lost.isNotEmpty) {
      for (final id in lost) {
        await _sweepMine(id);
      }
      _groupIds.removeWhere(lost.contains);
      lost.forEach(_forgetRoom);
      await _db.commit([
        SocialWrite.patch('private/$uid', {'groups': _groupIds})
      ]);
    }
  }

  Future<void> _sweepMine(String id) => _ignore(
      _SocialCore._gone, () => _deleteAll('groups/$id/messages', where: [('from', 'EQUAL', uid)]));

  void _putGroup(SocialGroup g) {
    groups = [
      for (final x in groups) x.id == g.id ? g : x,
      if (group(g.id) == null) g,
    ];
  }

  Future<void> _readGroup(String id) async {
    final d = await _db.get('groups/$id');
    if (d == null) throw const SocialError(SocialProblem.missing);
    final members = await _db.query('groups/$id/members', limit: 50);
    final g = SocialGroup.read(id, d.data)..members = [for (final m in members) GroupMember.read(m.id, m.data)];
    _putGroup(g);
    _changed();
  }

  Future<SocialError?> openGroup(String id) => act('group/$id', () async {
        try {
          await upload();
          await _readGroup(id);
        } on SocialError catch (e) {
          if (_SocialCore._gone.contains(e.problem)) await _refresh(true);
          rethrow;
        }
      });

  Future<SocialError?> createGroup(String title) => act('newGroup', () async {
        final label = tidyName(title, kGroupNameMost);
        if (label.isEmpty) throw const SocialError(SocialProblem.failed, 'no name');
        if (_groupIds.length >= kGroupsMost) throw const SocialError(SocialProblem.tooMany);
        for (var left = 3;; left--) {
          final id = newId();
          final key = newCode();
          try {
            await _db.commit([
              SocialWrite.patch('private/$uid', {
                'groups': [..._groupIds, id]
              }),
              SocialWrite.create('groups/$id', {
                'owner': uid,
                'state': 'on',
                'name': label,
                'code': key,
                'count': 1,
                'n': 0,
                'challenge': null,
              }, stamps: const ['made']),
              SocialWrite.create('gcodes/$key', {'gid': id, 'name': label}),
              _memberWrite(id, key),
            ]);
            await _enterGroup(id);
            return;
          } on SocialError catch (e) {
            if (left <= 1 || !_SocialCore._gone.contains(e.problem)) rethrow;
          }
        }
      });

  SocialWrite _memberWrite(String id, String key) => SocialWrite.create('groups/$id/members/$uid', {
        'name': name,
        'color': color,
        ...weekStats(source, _today(), shared),
        'code': key,
      }, stamps: const ['joined', 'updated']);

  Future<void> _enterGroup(String id) async {
    _groupIds = [..._groupIds.where((g) => g != id), id];
    _save();
    try {
      await _readGroup(id);
      final g = group(id);
      if (g != null) _seen[id] = (n: g.messages, at: g.lastAt);
      _changed();
    } on SocialError catch (e) {
      _heed(e);
    }
    unawaited(upload(force: true));
  }

  Future<SocialError?> joinGroup(String text) => act('newGroup', () async {
        final key = readCode(text);
        if (key == null) throw const SocialError(SocialProblem.badCode);
        final found = await _db.get('gcodes/$key');
        if (found == null) throw const SocialError(SocialProblem.badCode);
        final id = '${found.data['gid']}';
        if (_groupIds.contains(id)) throw const SocialError(SocialProblem.already);
        if (_groupIds.length >= kGroupsMost) throw const SocialError(SocialProblem.tooMany);
        try {
          await _db.commit([
            SocialWrite.patch('private/$uid', {
              'groups': [..._groupIds, id]
            }),
            _memberWrite(id, key),
            SocialWrite.patch('groups/$id', const {}, adds: const {'count': 1}),
          ]);
        } on SocialError catch (e) {
          if (!_SocialCore._gone.contains(e.problem)) rethrow;
          if (await _db.get('groups/$id/members/$uid') == null) throw const SocialError(SocialProblem.full);
          await _db.commit([
            SocialWrite.patch('private/$uid', {
              'groups': [..._groupIds, id]
            })
          ]);
        }
        await _enterGroup(id);
      });

  Future<SocialError?> renameGroup(SocialGroup g, String title) => act('group/${g.id}', () async {
        final label = tidyName(title, kGroupNameMost);
        if (label.isEmpty) throw const SocialError(SocialProblem.failed, 'no name');
        await _db.commit([
          SocialWrite.patch('groups/${g.id}', {'name': label}),
          SocialWrite.patch('gcodes/${g.code}', {'name': label}),
        ]);
        await _readGroup(g.id);
      });

  Future<SocialError?> setChallenge(SocialGroup g, GroupChallenge? c) => act('group/${g.id}', () async {
        await _db.commit([
          SocialWrite.patch('groups/${g.id}', {'challenge': c?.toJson()})
        ]);
        await _readGroup(g.id);
        await upload(force: true);
        await _readGroup(g.id);
      });

  Future<SocialError?> kick(SocialGroup g, String who) => act('group/${g.id}', () async {
        await _deleteAll('groups/${g.id}/messages', where: [('from', 'EQUAL', who)]);
        final next = newCode();
        await _db.commit([
          SocialWrite.patch('groups/${g.id}', {'code': next, 'gone': who}, adds: const {'count': -1}),
          SocialWrite.delete('groups/${g.id}/members/$who'),
          SocialWrite.create('gcodes/$next', {'gid': g.id, 'name': g.name}),
          SocialWrite.delete('gcodes/${g.code}'),
        ]);
        await _deleteAll('groups/${g.id}/messages', where: [('from', 'EQUAL', who)]);
        await _readGroup(g.id);
      });

  Future<void> _close(SocialGroup g) async {
    if (g.state == 'on') {
      await _db.commit([
        SocialWrite.patch('groups/${g.id}', const {'state': 'off'})
      ]);
    }
    await _deleteAll('groups/${g.id}/messages');
    final members = await _db.query('groups/${g.id}/members', limit: 50);
    for (final m in members) {
      if (m.id != uid) await _ignore(_SocialCore._gone, () => _db.commit([SocialWrite.delete(m.path)]));
    }
    final left = _groupIds.where((x) => x != g.id).toList();
    await _db.commit([
      SocialWrite.delete('groups/${g.id}/members/$uid'),
      SocialWrite.delete('gcodes/${g.code}'),
      SocialWrite.delete('groups/${g.id}'),
      SocialWrite.patch('private/$uid', {'groups': left}),
    ]);
    _groupIds = left;
  }

  Future<void> _dropGroup(String id) async {
    groups = groups.where((g) => g.id != id).toList();
    _groupIds = _groupIds.where((g) => g != id).toList();
    _seen.remove(id);
    _sentCards.remove('groups/$id/members/$uid');
    _forgetRoom(id);
    _changed();
  }

  Future<SocialError?> closeGroup(SocialGroup g) => act('group/${g.id}', () async {
        await _close(g);
        await _dropGroup(g.id);
      });

  @override
  Future<void> _leaveGroup(String id) async {
    final me = 'groups/$id/members/$uid';
    for (var tries = 3; await _db.get(me) != null; tries--) {
      if (tries == 0) throw const SocialError(SocialProblem.denied);
      final d = await _db.get('groups/$id');
      final g = SocialGroup.read(id, d?.data ?? const {'state': 'off'});
      String? next;
      if (g.owner == uid) {
        final members = await _db.query('groups/$id/members', limit: 50);
        next = (members.where((m) => m.id != uid).toList()
              ..sort((a, b) => '${a.data['joined']}'.compareTo('${b.data['joined']}')))
            .firstOrNull
            ?.id;
        if (next == null || g.state == 'off') {
          await _close(g);
          await _dropGroup(id);
          return;
        }
      }
      await _sweepMine(id);
      await _ignore(
          _SocialCore._gone,
          () => _db.commit([
                if (g.state == 'on')
                  SocialWrite.patch('groups/$id', {'gone': uid, 'owner': ?next}, adds: const {'count': -1}),
                SocialWrite.delete(me),
              ]));
    }
    await _sweepMine(id);
    await _db.commit([
      SocialWrite.patch('private/$uid', {'groups': _groupIds.where((x) => x != id).toList()})
    ]);
    await _dropGroup(id);
  }

  Future<SocialError?> leaveGroup(SocialGroup g) => act('group/${g.id}', () => _leaveGroup(g.id));
}
