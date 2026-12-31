part of 'social.dart';

class ChatRoom {
  ChatRoom(this.id, {required this.isGroup});

  final String id;
  final bool isGroup;
  List<ChatMessage> messages = [];
  bool earlier = false;
  bool ended = false;
  bool loaded = false;
  int quiet = 0;
  Timer? timer;
  Future<void> line = Future.value();
  DateTime? lastSent;
  DateTime? cursor;

  String get parent => isGroup ? 'groups/$id' : 'links/$id';

  String get path => '$parent/messages';
}

mixin _Chats on _SocialCore, _People, _Groups {
  static const pace = [5, 5, 5, 8, 12, 18, 25, 30];
  static const page = 30;
  static const _kept = 40;

  final Map<String, ChatRoom> _rooms = {};
  ChatRoom? _open;
  bool _paused = false;

  ChatRoom? get openRoom => _open;

  @visibleForTesting
  int waitSeconds(ChatRoom r) => pace[math.min(r.quiet, pace.length - 1)];

  int unreadOf(String id, int total, DateTime? at) {
    if (at == null) return 0;
    final seen = _seen[id];
    if (seen?.at != null && !at.isAfter(seen!.at!)) return 0;
    return math.max(1, total - (seen?.n ?? 0));
  }

  int unreadFriend(Friend f) => f.on ? unreadOf(f.link, f.theirs, f.theirsAt) : 0;

  int unreadGroup(SocialGroup g) => chat ? unreadOf(g.id, g.messages, g.lastAt) : 0;

  int get unread =>
      accepted.fold<int>(0, (n, f) => n + unreadFriend(f)) +
      groups.fold<int>(0, (n, g) => n + unreadGroup(g)) +
      incoming.length +
      newPosts;

  List<ChatMessage> visible(ChatRoom r) {
    if (r.isGroup) return r.messages.where((m) => !isBlocked(m.from)).toList();
    return chat ? r.messages : r.messages.where((m) => m.cheer).toList();
  }

  ChatRoom room(String id, {required bool isGroup}) => _rooms[id] ??= _restore(ChatRoom(id, isGroup: isGroup));

  ChatRoom _restore(ChatRoom r) {
    try {
      final raw = Store.instance.note('socialChat_${r.id}');
      if (raw == null || raw.isEmpty) return r;
      r.messages = [
        for (final m in jsonDecode(raw) as List)
          if (m is Map) ChatMessage.read('${m['id']}', m)
      ];
    } catch (e) {
      debugPrint('Friends: saved chat skipped, $e');
    }
    return r;
  }

  void _keepRoom(ChatRoom r) {
    if (_rooms[r.id] != r) return;
    final sent = r.messages.where((m) => m.state == SendState.sent).toList();
    Store.instance.setNote('socialChat_${r.id}',
        jsonEncode([for (final m in sent.skip(math.max(0, sent.length - _kept))) m.toJson()]));
  }

  @override
  void _forgetRoom(String id) {
    final r = _rooms.remove(id);
    r?.timer?.cancel();
    r?.ended = true;
    if (_open == r) _open = null;
    Store.instance.setNote('socialChat_$id', '');
  }

  @override
  void _forgetChats() {
    final ids = {..._rooms.keys, for (final f in friends) f.link, ..._groupIds, for (final g in groups) g.id};
    ids.forEach(_forgetRoom);
  }

  Future<void> openChat(ChatRoom r) async {
    if (_open != null && _open != r) closeChat(_open!);
    _open = r;
    _paused = false;
    r.quiet = 0;
    r.ended = false;
    _markSeen(r);
    await _poll(r, first: true);
  }

  void closeChat(ChatRoom r) {
    r.timer?.cancel();
    r.timer = null;
    if (_open == r) _open = null;
    _keepRoom(r);
    _save();
  }

  void pauseChat() {
    _paused = true;
    _open?.timer?.cancel();
    _open?.timer = null;
  }

  void resumeChat() {
    if (!_paused) return;
    _paused = false;
    final r = _open;
    if (r == null) return;
    r.quiet = 0;
    unawaited(_poll(r));
  }

  void _schedule(ChatRoom r, [int? seconds]) {
    r.timer?.cancel();
    r.timer = null;
    if (_open != r || _paused || r.ended || !active) return;
    r.timer = Timer(Duration(seconds: seconds ?? waitSeconds(r)), () => unawaited(_poll(r)));
  }

  Future<void> _poll(ChatRoom r, {bool first = false}) async {
    if (!active || r.ended || !_running.add('poll/${r.id}')) return;
    r.timer?.cancel();
    int? wait;
    try {
      final from = r.cursor;
      final List<SocialDoc> docs;
      if (first || from == null) {
        docs = (await _db.query(r.path, order: 'at', down: true, limit: page)).reversed.toList();
        if (r.ended) return;
        final ids = {for (final d in docs) d.id};
        final start = docs.isEmpty ? null : ChatMessage.read('', docs.first.data).at;
        r.messages.removeWhere((m) =>
            m.state == SendState.sent &&
            !ids.contains(m.id) &&
            (docs.length < page || start == null || !m.at.isBefore(start)));
        r.earlier = docs.length == page;
        if (r.earlier) r.messages.removeWhere((m) => m.state == SendState.sent && m.at.isBefore(start!));
        r.loaded = true;
      } else {
        docs = await _db.query(r.path,
            where: [('at', 'GREATER_THAN_OR_EQUAL', from.subtract(const Duration(seconds: 5)))],
            order: 'at',
            limit: 50);
        if (r.ended) return;
      }
      final fresh = _merge(r, docs);
      r.quiet = fresh > 0 || first ? 0 : r.quiet + 1;
      if (problem != null) problem = null;
      _markSeen(r, more: first ? 0 : fresh);
      if (fresh > 0 || first) _keepRoom(r);
    } on SocialError catch (e) {
      if (_SocialCore._gone.contains(e.problem)) {
        r.ended = true;
        unawaited(_refresh(true));
      } else {
        _heed(e);
        wait = e.problem == SocialProblem.busy ? 300 : 30;
      }
    } catch (e) {
      debugPrint('Friends: chat, $e');
      wait = 30;
    } finally {
      _running.remove('poll/${r.id}');
      _schedule(r, wait);
      notifyListeners();
    }
  }

  int _merge(ChatRoom r, List<SocialDoc> docs) {
    var fresh = 0;
    final known = {for (final m in r.messages) m.id: m};
    for (final d in docs) {
      final m = ChatMessage.read(d.id, d.data);
      if (r.cursor == null || m.at.isAfter(r.cursor!)) r.cursor = m.at;
      final had = known[d.id];
      if (had == null) {
        r.messages.add(m);
        if (m.from != uid) fresh++;
      } else {
        had
          ..at = m.at
          ..state = SendState.sent;
      }
    }
    _sort(r);
    return fresh;
  }

  void _sort(ChatRoom r) => r.messages.sort((a, b) {
        final late = (a.state == SendState.sent ? 0 : 1) - (b.state == SendState.sent ? 0 : 1);
        return late != 0 ? late : a.at.compareTo(b.at);
      });

  void _markSeen(ChatRoom r, {int more = 0}) {
    DateTime? at = _seen[r.id]?.at;
    var n = (_seen[r.id]?.n ?? 0) + more;
    final cursor = r.cursor;
    if (cursor != null && (at == null || cursor.isAfter(at))) at = cursor;
    final (total, last) = r.isGroup
        ? (group(r.id)?.messages, group(r.id)?.lastAt)
        : (
            friends.where((f) => f.link == r.id).firstOrNull?.theirs,
            friends.where((f) => f.link == r.id).firstOrNull?.theirsAt
          );
    if (total != null && (last == null || (at != null && !last.isAfter(at)))) n = math.max(n, total);
    _seen[r.id] = (n: n, at: at);
  }

  Future<SocialError?> loadEarlier(ChatRoom r) => act('earlier/${r.id}', () async {
        final first = r.messages.where((m) => m.state == SendState.sent).firstOrNull;
        if (first == null) return;
        final docs = await _db.query(r.path,
            where: [('at', 'LESS_THAN', first.at)], order: 'at', down: true, limit: page);
        r.earlier = docs.length == page;
        _merge(r, docs);
      });

  ChatMessage? say(ChatRoom r, String text, {bool cheer = false}) {
    final body = tidyText(text);
    if (!chat && (!cheer || r.isGroup)) return null;
    if (body.isEmpty || r.ended || !active) return null;
    final m = ChatMessage(
        id: newId(), from: uid, text: body, cheer: cheer, at: _clock().toUtc(), state: SendState.sending);
    r.messages.add(m);
    notifyListeners();
    unawaited(_queue(r, m));
    return m;
  }

  Future<SocialError?> cheer(ChatRoom r, String text) async {
    final m = say(r, text, cheer: true);
    if (m == null) return const SocialError(SocialProblem.denied);
    await r.line;
    if (m.state == SendState.sent) return null;
    r.messages.remove(m);
    return problem ?? const SocialError(SocialProblem.denied);
  }

  void retry(ChatRoom r, ChatMessage m) {
    if (m.state != SendState.failed) return;
    m.state = SendState.sending;
    notifyListeners();
    unawaited(_queue(r, m, again: true));
  }

  Future<void> _queue(ChatRoom r, ChatMessage m, {bool again = false}) =>
      r.line = r.line.then((_) => _send(r, m, again));

  Future<void> _send(ChatRoom r, ChatMessage m, bool again) async {
    final last = r.lastSent;
    if (last != null) {
      final wait = gap - _clock().difference(last);
      if (wait > Duration.zero) await Future<void>.delayed(wait > gap ? gap : wait);
    }
    try {
      if (!active) throw const SocialError(SocialProblem.signedOut);
      if (again && await _arrived(r, m)) return;
      await _db.commit(_messageWrites(r, m));
      m.state = SendState.sent;
      problem = null;
      r.quiet = 0;
    } on SocialError catch (e) {
      if (_SocialCore._gone.contains(e.problem)) {
        try {
          if (await _arrived(r, m)) return;
        } on SocialError {
          r.ended = true;
          unawaited(_refresh(true));
        }
      } else {
        _heed(e);
      }
      m.state = SendState.failed;
    } finally {
      r.lastSent = _clock();
      _sort(r);
      if (_open == r) {
        _schedule(r, m.state == SendState.sent ? 2 : null);
      }
      notifyListeners();
    }
  }

  Future<bool> _arrived(ChatRoom r, ChatMessage m) async {
    final d = await _db.get('${r.path}/${m.id}');
    if (d == null) return false;
    m
      ..at = ChatMessage.read(m.id, d.data).at
      ..state = SendState.sent;
    return true;
  }

  List<SocialWrite> _messageWrites(ChatRoom r, ChatMessage m) {
    final message = SocialWrite.create('${r.path}/${m.id}',
        {'from': uid, 'text': m.text, 'kind': m.cheer ? 'cheer' : 'text'},
        stamps: const ['at']);
    if (r.isGroup) {
      return [
        message,
        SocialWrite.patch('${r.parent}/members/$uid', {'mid': m.id}, stamps: const ['mt']),
        SocialWrite.patch(r.parent, const {}, stamps: const ['t'], adds: const {'n': 1}),
      ];
    }
    final i = r.id.startsWith('${uid}_') ? 0 : 1;
    return [
      message,
      SocialWrite.patch(r.parent, {'m$i': m.id}, stamps: ['t$i'], adds: {'n$i': 1}),
    ];
  }

  Future<SocialError?> deleteMessage(ChatRoom r, ChatMessage m) => act('message/${m.id}', () async {
        if (m.state == SendState.sent) await _db.commit([SocialWrite.delete('${r.path}/${m.id}')]);
        r.messages.remove(m);
        _keepRoom(r);
      });
}
