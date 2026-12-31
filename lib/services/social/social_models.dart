import 'dart:math' as math;

import '../../models/day_clock.dart';

const kSocialRules = 1;
const kNameMost = 24;
const kGroupNameMost = 30;
const kTextMost = 500;
const kFriendsMost = 50;
const kGroupsMost = 5;
const kMembersMost = 20;
const kChallengeDaysMost = 60;

const _letters = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
const _plain = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

String _random(String from, int length, [math.Random? random]) {
  final r = random ?? math.Random.secure();
  return [for (var i = 0; i < length; i++) from[r.nextInt(from.length)]].join();
}

String newCode([math.Random? random]) => _random(_letters, 8, random);

String newId([math.Random? random]) => _random(_plain, 20, random);

String showCode(String code) => code.length == 8 ? '${code.substring(0, 4)}-${code.substring(4)}' : code;

String? readCode(String text) {
  final up = text.toUpperCase();
  final whole = up.replaceAll(RegExp(r'[\s-]'), '');
  final exact = RegExp('^[$_letters]{8}\$');
  if (exact.hasMatch(whole)) return whole;
  final found = RegExp('(?:^|[^A-Z0-9])([$_letters]{4})-([$_letters]{4})(?![A-Z0-9])').firstMatch(up);
  return found == null ? null : '${found.group(1)}${found.group(2)}';
}

final _hidden = RegExp(
    '[\u0000-\u0009\u000b-\u001f\u007f-\u009f\u00ad\u034f\u061c\u115f\u1160\u180b-\u180e\u200b\u200e\u200f\u2028-\u202e\u2060-\u206f\u2800\u3164\ufeff\uffa0\ufff9-\ufffb]');
final _seen = RegExp('[^\\s\u200c\u200d\ufe00-\ufe0f]');

String clipText(String s, int most) {
  if (s.length <= most) return s;
  final last = s.codeUnitAt(most - 1);
  return s.substring(0, last >= 0xD800 && last <= 0xDBFF ? most - 1 : most);
}

String tidyName(String s, [int most = kNameMost]) {
  final name = clipText(s.replaceAll(_hidden, '').replaceAll(RegExp(r'\s+'), ' ').trim(), most).trim();
  return _seen.hasMatch(name) ? name : '';
}

String tidyText(String s, [int most = kTextMost]) => clipText(
        s.replaceAll('\r\n', '\n').replaceAll(_hidden, '').replaceAll(RegExp(r'\n{3,}'), '\n\n').trim(), most)
    .trim();

DateTime mondayOf(DateTime day) => DateTime(day.year, day.month, day.day - (day.weekday - 1));

String isoWeek(DateTime day) {
  final thursday = DateTime.utc(day.year, day.month, day.day - (day.weekday - 1) + 3);
  final first = DateTime.utc(thursday.year);
  final n = 1 + thursday.difference(first).inDays ~/ 7;
  return '${thursday.year}-W${'$n'.padLeft(2, '0')}';
}

String dayText(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';

String pairId(String a, String b) => a.compareTo(b) < 0 ? '${a}_$b' : '${b}_$a';

int _int(Object? v) => v is num && v.isFinite ? v.toInt() : 0;

DateTime? _time(Object? v) => v is DateTime ? v : DateTime.tryParse('$v')?.toUtc();

enum SocialMetric { workouts, minutes, km, streak }

const kSocialAge = 16;

class SocialCard {
  const SocialCard({
    this.name = '',
    this.color = 0,
    this.week = '',
    this.workouts,
    this.minutes,
    this.km,
    this.streak,
    this.medals,
    this.updated,
    this.posted,
  });

  final String name;
  final int color;
  final String week;
  final int? workouts;
  final int? minutes;
  final double? km;
  final int? streak;
  final int? medals;
  final DateTime? updated;
  final DateTime? posted;

  num? value(SocialMetric m, {DateTime? today}) {
    final now = today ?? todayDate();
    final current = week == isoWeek(now);
    final late = week == isoWeek(DateTime(now.year, now.month, now.day - 7));
    return switch (m) {
      SocialMetric.workouts => workouts == null ? null : (current ? workouts : 0),
      SocialMetric.minutes => minutes == null ? null : (current ? minutes : 0),
      SocialMetric.km => km == null ? null : (current ? km : 0),
      SocialMetric.streak => streak == null ? null : (current || late ? streak : 0),
    };
  }

  static SocialCard read(Map j) => SocialCard(
        name: tidyName('${j['name'] ?? ''}'),
        color: _int(j['color']).clamp(0, 7),
        week: '${j['week'] ?? ''}',
        workouts: j['workouts'] == null ? null : _int(j['workouts']),
        minutes: j['minutes'] == null ? null : _int(j['minutes']),
        km: j['km'] is num ? (j['km'] as num).toDouble() : null,
        streak: j['streak'] == null ? null : _int(j['streak']),
        medals: j['medals'] == null ? null : _int(j['medals']),
        updated: _time(j['updated']),
        posted: _time(j['posted']),
      );

  Map<String, Object?> toJson() => {
        'name': name,
        'color': color,
        'week': week,
        'workouts': ?workouts,
        'minutes': ?minutes,
        'km': ?km,
        'streak': ?streak,
        'medals': ?medals,
        'updated': ?updated?.toIso8601String(),
        'posted': ?posted?.toIso8601String(),
      };
}

class Friend {
  Friend({
    required this.uid,
    required this.link,
    required this.state,
    required this.asked,
    this.card = const SocialCard(),
    this.theirs = 0,
    this.theirsAt,
    this.cardAt,
  });

  final String uid;
  final String link;
  final String state;
  final bool asked;
  SocialCard card;
  int theirs;
  DateTime? theirsAt;
  DateTime? cardAt;

  bool get on => state == 'on';

  String get name => card.name;

  static Friend? read(String me, String id, Map j) {
    final list = j['users'];
    final users = [if (list is List) for (final u in list) '$u'];
    if (users.length != 2 || !users.contains(me)) return null;
    final i = users.first == me ? 1 : 0;
    final mine = j['by'] == me;
    return Friend(
      uid: users[i],
      link: id,
      state: '${j['state']}',
      asked: mine,
      card: mine
          ? const SocialCard()
          : SocialCard(name: tidyName('${j['fromName'] ?? ''}'), color: _int(j['fromColor']).clamp(0, 7)),
      theirs: _int(j['n$i']),
      theirsAt: _time(j['t$i']),
    );
  }

  Map<String, Object?> toJson() => {
        'uid': uid,
        'link': link,
        'state': state,
        'asked': asked,
        'card': card.toJson(),
        'n': theirs,
        't': ?theirsAt?.toIso8601String(),
      };

  static Friend fromJson(Map j) => Friend(
        uid: '${j['uid']}',
        link: '${j['link']}',
        state: '${j['state']}',
        asked: j['asked'] == true,
        card: SocialCard.read(j['card'] as Map? ?? const {}),
        theirs: _int(j['n']),
        theirsAt: _time(j['t']),
      );
}

class GroupChallenge {
  const GroupChallenge({
    required this.id,
    required this.metric,
    required this.race,
    required this.target,
    required this.start,
    required this.end,
  });

  final String id;
  final SocialMetric metric;
  final bool race;
  final int target;
  final DateTime start;
  final DateTime end;

  bool over(DateTime today) => today.isAfter(end);

  bool waiting(DateTime today) => today.isBefore(start);

  static GroupChallenge? read(Object? raw) {
    if (raw is! Map) return null;
    final start = DateTime.tryParse('${raw['start']}');
    final end = DateTime.tryParse('${raw['end']}');
    final metric = SocialMetric.values.where((m) => m.name == raw['metric']).firstOrNull;
    if (start == null || end == null || metric == null || end.isBefore(start)) return null;
    if (end.difference(start).inDays > kChallengeDaysMost) return null;
    return GroupChallenge(
      id: '${raw['id']}',
      metric: metric,
      race: raw['kind'] != 'target',
      target: _int(raw['target']),
      start: DateTime(start.year, start.month, start.day),
      end: DateTime(end.year, end.month, end.day),
    );
  }

  Map<String, Object?> toJson() => {
        'id': id,
        'metric': metric.name,
        'kind': race ? 'most' : 'target',
        'target': race ? 0 : target,
        'start': dayText(start),
        'end': dayText(end),
      };
}

class GroupMember {
  const GroupMember({required this.uid, required this.card, this.challenge = '', this.score});

  final String uid;
  final SocialCard card;
  final String challenge;
  final double? score;

  static GroupMember read(String uid, Map j) => GroupMember(
        uid: uid,
        card: SocialCard.read(j),
        challenge: '${j['chal'] ?? ''}',
        score: j['score'] is num ? (j['score'] as num).toDouble() : null,
      );

  Map<String, Object?> toJson() => {'uid': uid, ...card.toJson(), 'chal': challenge, 'score': ?score};
}

class SocialGroup {
  SocialGroup({
    required this.id,
    required this.name,
    required this.owner,
    required this.code,
    required this.state,
    this.count = 1,
    this.messages = 0,
    this.lastAt,
    this.challenge,
    this.members = const [],
  });

  final String id;
  final String name;
  final String owner;
  final String code;
  final String state;
  final int count;
  final int messages;
  final DateTime? lastAt;
  final GroupChallenge? challenge;
  List<GroupMember> members;

  GroupMember? member(String uid) => members.where((m) => m.uid == uid).firstOrNull;

  static SocialGroup read(String id, Map j) => SocialGroup(
        id: id,
        name: tidyName('${j['name'] ?? ''}', kGroupNameMost),
        owner: '${j['owner'] ?? ''}',
        code: '${j['code'] ?? ''}',
        state: '${j['state'] ?? ''}',
        count: _int(j['count']),
        messages: _int(j['n']),
        lastAt: _time(j['t']),
        challenge: GroupChallenge.read(j['challenge']),
      );

  Map<String, Object?> toJson() => {
        'id': id,
        'name': name,
        'owner': owner,
        'code': code,
        'state': state,
        'count': count,
        'n': messages,
        't': ?lastAt?.toIso8601String(),
        'challenge': ?challenge?.toJson(),
        'members': [for (final m in members) m.toJson()],
      };

  static SocialGroup fromJson(Map j) => read('${j['id']}', j)
    ..members = [
      for (final m in (j['members'] as List?) ?? const [])
        if (m is Map) GroupMember.read('${m['uid']}', m)
    ];
}

enum SendState { sent, sending, failed }

class ChatMessage {
  ChatMessage({
    required this.id,
    required this.from,
    required this.text,
    required this.at,
    this.cheer = false,
    this.state = SendState.sent,
  });

  final String id;
  final String from;
  final String text;
  final bool cheer;
  DateTime at;
  SendState state;

  static ChatMessage read(String id, Map j) => ChatMessage(
        id: id,
        from: '${j['from'] ?? ''}',
        text: tidyText('${j['text'] ?? ''}'),
        cheer: j['kind'] == 'cheer',
        at: _time(j['at']) ?? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      );

  Map<String, Object?> toJson() =>
      {'id': id, 'from': from, 'text': text, 'kind': cheer ? 'cheer' : 'text', 'at': at.toIso8601String()};
}

typedef Blocked = ({String uid, String name});
