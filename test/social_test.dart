import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/home_screen.dart' show HomePages;
import 'package:gymmane/screens/social/friends_screen.dart';
import 'package:gymmane/screens/social/social_chat_screen.dart';
import 'package:gymmane/screens/social/social_feed.dart';
import 'package:gymmane/screens/social/social_group_screen.dart';
import 'package:gymmane/screens/social/social_home.dart';
import 'package:gymmane/screens/social/social_join.dart';
import 'package:gymmane/screens/social/social_parts.dart';
import 'package:gymmane/screens/social/social_sheets.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/share_apps.dart';
import 'package:gymmane/services/social/social.dart';
import 'package:gymmane/services/social/social_auth.dart';
import 'package:gymmane/services/social/social_db.dart';
import 'package:gymmane/services/social/social_stand.dart';
import 'package:gymmane/services/social/social_stats.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/screens/sticker_screen.dart';
import 'package:gymmane/widgets/share_app_row.dart';
import 'package:gymmane/widgets/look/ground.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image/image.dart' as img;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeCloud {
  final docs = <String, Map<String, Object?>>{};
  final calls = <String>[];
  final commits = <List>[];
  DateTime now = DateTime.now().toUtc();
  int status = 200;
  String fault = '';
  bool offline = false;
  bool stale = false;
  bool loseAnswer = false;
  String refreshFault = '';
  int refreshed = 0;
  Set<String> closed = {};
  Future<void> Function(String call)? before;

  http.Client get client => MockClient(_answer);

  http.Response _json(Object body, [int code = 200]) =>
      http.Response.bytes(utf8.encode(jsonEncode(body)), code, headers: {'content-type': 'application/json'});

  http.Response _error(int code, String status, [String message = '']) =>
      _json({'error': {'code': code, 'status': status, 'message': message}}, code);

  Map _doc(String path) =>
      {'name': 'projects/p/databases/(default)/documents/$path', 'fields': encodeFields(docs[path]!)};

  int count(String part) => calls.where((c) => c.contains(part)).length;

  Future<http.Response> _answer(http.Request r) async {
    final path = Uri.decodeComponent(r.url.path);
    calls.add('${r.method} $path');
    await before?.call('$path ${r.body}');
    if (offline) throw http.ClientException('no route');
    if (path.endsWith('accounts:signInWithIdp')) {
      return _json({'localId': 'me', 'idToken': 'id0', 'refreshToken': 'r0', 'expiresIn': '3600'});
    }
    if (path.endsWith('accounts:delete')) return _json({});
    if (path.endsWith('/token')) {
      if (refreshFault.isNotEmpty) return _error(400, 'INVALID_ARGUMENT', refreshFault);
      refreshed++;
      stale = false;
      return _json({'id_token': 'id$refreshed', 'refresh_token': 'r$refreshed', 'expires_in': '3600'});
    }
    if (stale) return _error(401, 'UNAUTHENTICATED');
    if (status != 200) return _error(status, fault);
    now = now.add(const Duration(milliseconds: 10));
    final at = path.split('/documents').last;
    if (at.endsWith(':commit')) {
      final writes = (jsonDecode(r.body) as Map)['writes'] as List;
      commits.add(writes);
      final fail = _commit(writes);
      if (fail != null) return fail;
      if (loseAnswer) {
        loseAnswer = false;
        throw http.ClientException('cut');
      }
      return _json({});
    }
    if (at.endsWith(':runQuery')) return _query(at, (jsonDecode(r.body) as Map)['structuredQuery'] as Map);
    final key = at.substring(1);
    if (closed.any(key.startsWith)) return _error(403, 'PERMISSION_DENIED');
    return docs.containsKey(key) ? _json(_doc(key)) : _error(404, 'NOT_FOUND');
  }

  http.Response? _commit(List writes) {
    String pathOf(Object? name) => '$name'.split('/documents/').last;
    for (final w in writes) {
      final path = pathOf(w['delete'] ?? w['update']['name']);
      if (closed.any(path.startsWith)) return _error(403, 'PERMISSION_DENIED');
      final want = w['currentDocument']?['exists'];
      if (want == true && !docs.containsKey(path)) return _error(404, 'NOT_FOUND');
      if (want == false && docs.containsKey(path)) return _error(409, 'ALREADY_EXISTS');
    }
    for (final w in writes) {
      if (w['delete'] != null) {
        docs.remove(pathOf(w['delete']));
        continue;
      }
      final path = pathOf(w['update']['name']);
      final fields = decodeFields(w['update']['fields']);
      final mask = w['updateMask']?['fieldPaths'] as List?;
      final next = mask == null ? <String, Object?>{} : {...docs[path]!};
      for (final f in mask ?? const []) {
        next.remove(f);
      }
      next.addAll(fields);
      for (final x in (w['updateTransforms'] as List?) ?? const []) {
        final at = '${x['fieldPath']}';
        List values(String kind) => [for (final v in x[kind]['values'] as List) decodeValue(v)];
        next[at] = x['appendMissingElements'] != null
            ? {...?(next[at] as List?), ...values('appendMissingElements')}.toList()
            : x['removeAllFromArray'] != null
                ? [for (final v in (next[at] as List?) ?? const []) if (!values('removeAllFromArray').contains(v)) v]
                : x['increment'] == null
                    ? now
                    : ((next[at] as int?) ?? 0) + (decodeValue(x['increment'])! as int);
      }
      docs[path] = next;
    }
    return null;
  }

  http.Response _query(String at, Map q) {
    final parent = at.substring(0, at.length - ':runQuery'.length);
    final root = '${parent.isEmpty ? '' : '${parent.substring(1)}/'}${q['from'][0]['collectionId']}/';
    if (closed.any(root.startsWith)) {
      return http.Response(jsonEncode([{'error': {'code': 403, 'status': 'PERMISSION_DENIED'}}]), 403);
    }
    final filter = q['where']?['fieldFilter'];
    var found = [
      for (final p in docs.keys)
        if (p.startsWith(root) && !p.substring(root.length).contains('/')) p
    ];
    if (filter != null) {
      final name = '${filter['field']['fieldPath']}';
      final value = decodeValue(filter['value']);
      found = found.where((p) {
        final v = docs[p]![name];
        return switch (filter['op']) {
          'EQUAL' => v == value,
          'ARRAY_CONTAINS' => (v as List?)?.contains(value) ?? false,
          'GREATER_THAN_OR_EQUAL' => !(v! as DateTime).isBefore(value! as DateTime),
          'LESS_THAN' => (v! as DateTime).isBefore(value! as DateTime),
          _ => throw StateError('${filter['op']}'),
        };
      }).toList();
    }
    final order = q['orderBy'] as List?;
    if (order != null) {
      final name = '${order.first['field']['fieldPath']}';
      found.sort((a, b) => (docs[a]![name]! as DateTime).compareTo(docs[b]![name]! as DateTime));
      if (order.first['direction'] == 'DESCENDING') found = found.reversed.toList();
    }
    return _json([
      if (found.isEmpty) {'readTime': 'x'},
      for (final p in found.take(q['limit'] as int)) {'document': _doc(p)},
    ]);
  }

  void message(String box, String id, String from, String text, DateTime at, {String kind = 'text'}) =>
      docs['$box/messages/$id'] = {'from': from, 'text': text, 'kind': kind, 'at': at};

  void friend(String uid, String name, {String state = 'on', String by = 'me', int color = 1, Map<String, Object?>? card, int n = 0, DateTime? at}) {
    final id = pairId('me', uid);
    final i = id.startsWith('me_') ? 1 : 0;
    docs['links/$id'] = {
      'users': id.split('_'), 'by': by, 'state': state, 'code': 'AAAAAAAA', 'fromName': name, 'fromColor': color,
      'n0': 0, 'n1': 0, 'n$i': n, 't$i': ?at,
    };
    docs['users/$uid'] = {'name': name, 'color': color, 'week': isoWeek(todayDate()), ...?card};
  }

  void posted(String by, String id, {Map<String, Object?> data = const {}, DateTime? at}) {
    final when = at ?? now;
    docs['users/$by/posts/$id'] = {
      'kind': 'lift', 'text': '', 'title': 'Leg day', 'photo': false, 'at': when, 'claps': <Object?>[], ...data,
    };
    docs['users/$by']!['posted'] = when;
  }

  void groupOf(String id, String name, String owner, Map<String, Map<String, Object?>> members, {Object? challenge}) {
    docs['groups/$id'] = {
      'owner': owner, 'state': 'on', 'name': name, 'code': 'GGGGGGGG', 'count': members.length, 'n': 0, 'challenge': challenge,
    };
    docs['gcodes/GGGGGGGG'] = {'gid': id, 'name': name};
    for (final e in members.entries) {
      docs['groups/$id/members/${e.key}'] = {'color': 1, 'week': isoWeek(todayDate()), ...e.value};
    }
  }
}

Uint8List jpg([int side = 8]) => img.encodeJpg(img.Image(width: side, height: side));

class FakeKeys implements SocialKeys {
  GoogleProof? next = (token: 'google', access: false);
  int asked = 0;

  @override
  Future<GoogleProof?> googleToken() async {
    asked++;
    return next;
  }

  @override
  Future<void> leave() async {}
}

class FakeSource implements SocialSource {
  int done = 2;

  @override
  int workouts(DateTime from, DateTime to) => done;
  @override
  int minutes(DateTime from, DateTime to) => 95;
  @override
  double km(DateTime from, DateTime to) => 7.5;
  @override
  int get streak => 4;
  @override
  int get medals => 9;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeCloud cloud;
  late FakeKeys keys;
  late FakeSource source;
  late DateTime clock;

  Social build({String project = 'p'}) => Social.test(
      project: project, client: cloud.client, keys: keys, source: source, clock: () => clock, gap: Duration.zero);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    cloud = FakeCloud();
    keys = FakeKeys();
    source = FakeSource();
    clock = DateTime.now();
    openChatId = null;
    openGroupId = null;
  });

  tearDown(() {
    Social.instance.forget();
    Social.instance = Social.test(project: '');
  });

  Future<Social> joined({Set<String> share = const {'workouts', 'minutes', 'km', 'streak', 'medals'}}) async {
    final s = Social.instance = build();
    expect(await s.join(as: 'Me', color: 3, share: share), isNull);
    await s.refresh(force: true);
    return s;
  }

  group('small parts', () {
    test('ISO weeks agree with the calendar, whatever the week start', () {
      expect(isoWeek(DateTime(2026, 12, 31)), '2026-W53');
      expect(isoWeek(DateTime(2027, 1, 3)), '2026-W53');
      expect(isoWeek(DateTime(2027, 1, 4)), '2027-W01');
      expect(isoWeek(DateTime(2024, 12, 30)), '2025-W01');
      expect(isoWeek(DateTime(2021, 1, 3)), '2020-W53');
      expect(mondayOf(DateTime(2026, 12, 27)), DateTime(2026, 12, 21));
    });

    test('codes are clear and are found in a pasted invitation', () {
      for (var i = 0; i < 200; i++) {
        final c = newCode();
        expect(c, matches(RegExp(r'^[A-HJ-KM-NP-Z2-9]{8}$')));
        expect(readCode(showCode(c).toLowerCase()), c);
        expect(readCode(t.socInvite(showCode(c), 'https://example.com/a')), c);
      }
      expect(readCode('hello'), isNull);
      expect(readCode('AAAA-AAA0'), isNull);
      expect(newId(), matches(RegExp(r'^[A-Za-z0-9]{20}$')));
    });

    test('the ready message says what to do, and can be pasted as a whole', () async {
      final s = await joined();
      final text = friendInvite();
      expect(text, contains(showCode(s.code)));
      expect(text, contains('https://github.com/Dhyanam-Joshiara/StrideLift\n'));
      expect(readCode(text), s.code);
      cloud.groupOf('g1', 'Sunday Runners 2027', 'me', {'me': {'name': 'Me'}});
      final g = SocialGroup(id: 'g1', owner: 'me', name: 'Sunday Runners 2027', code: 'ABCD2345', state: 'on');
      expect(readCode(groupInvite(g)), 'ABCD2345');
    });

    testWidgets('WhatsApp gets the message, without it the phone asks which app', (tester) async {
      final sent = <(String, Object?)>[];
      final messenger = tester.binding.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(const MethodChannel('gymmane/story'), (c) async {
        sent.add((c.method, (c.arguments as Map)['package']));
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(const MethodChannel('gymmane/story'), null));
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark,
          home: Scaffold(
              body: SingleChildScrollView(
                  child: InvitePanel(code: 'ABCD2345', invite: 'Hello', apps: () async => [ShareApp.whatsapp])))));
      expect(find.text(t.socSendInvite), findsOneWidget);
      await tester.pump();
      expect(find.text('Hello'), findsOneWidget);
      await tester.tap(find.text(t.socSendWhatsapp));
      await tester.pump();
      expect(sent, [('textTo', 'com.whatsapp')]);
      expect(find.text(t.socOtherApps), findsOneWidget);
    });

    test('names and texts are cleaned without breaking scripts or emoji', () {
      expect(tidyName('  An\u202en \n B\u0000ob '), 'Ann Bob');
      expect(tidyName('क्\u200dष'), 'क्\u200dष');
      expect(tidyName('x' * 40).length, kNameMost);
      expect(clipText('${'a' * 23}😀', 24), 'a' * 23);
      expect(tidyText('a\n\n\n\n\nb'), 'a\n\nb');
      expect(tidyText('y' * 900).length, kTextMost);
    });

    test('values survive the trip to the server format', () {
      final data = {
        'a': 1, 'b': 2.5, 'c': 'x', 'd': true, 'e': null, 'f': [1, 'y'], 'g': {'h': 3},
        'i': DateTime.utc(2026, 5, 4, 3, 2, 1, 5, 6),
      };
      expect(decodeFields(jsonDecode(jsonEncode(encodeFields(data)))), data);
    });

    test('numbers of an older week count as zero, a streak lasts one more week', () {
      final today = DateTime(2026, 12, 23);
      SocialCard card(String week) => SocialCard(week: week, workouts: 4, km: 3, streak: 8);
      expect(card('2026-W52').value(SocialMetric.workouts, today: today), 4);
      expect(card('2026-W51').value(SocialMetric.workouts, today: today), 0);
      expect(card('2026-W51').value(SocialMetric.streak, today: today), 8);
      expect(card('2026-W50').value(SocialMetric.streak, today: today), 0);
      expect(card('2026-W52').value(SocialMetric.minutes, today: today), isNull);
    });

    test('the week comes from the real log, Monday to Sunday', () {
      fit.weekStartDay = DateTime.sunday;
      final monday = mondayOf(todayDate());
      void add(DateTime day) => fit.sessions.add(LoggedSession(day.add(const Duration(hours: 9)), 1800, [
            LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, sec: 1800, km: 5)])
          ]));
      add(shiftDays(monday, -1));
      add(monday);
      fit.sessions.sort((a, b) => a.date.compareTo(b.date));
      fit.notifyListeners();
      final stats = weekStats(const FitSource(), todayDate(), {...kSocialShares});
      expect(stats['workouts'], 1);
      expect(stats['minutes'], 30);
      expect(stats['km'], 5.0);
      expect(stats['week'], isoWeek(todayDate()));
    });
  });

  group('joining', () {
    test('sends only what is agreed', () async {
      await joined(share: {'workouts'});
      final card = cloud.docs['users/me']!;
      expect(card.keys, unorderedEquals(['name', 'color', 'week', 'workouts', 'updated']));
      expect(cloud.docs['private/me']!['age13'], true);
      expect(cloud.docs['codes/${Social.instance.code}'], {'uid': 'me', 'name': 'Me', 'color': 3});
    });

    test('canceling Google changes nothing', () async {
      keys.next = null;
      final s = build();
      expect((await s.join(as: 'Me', color: 0, share: {}))?.problem, SocialProblem.canceled);
      expect(s.joined, isFalse);
      expect(cloud.docs, isEmpty);
    });

    test('a returning person gets everything back', () async {
      final first = await joined(share: {'km'});
      final code = first.code;
      cloud.friend('zed', 'Zed', n: 3, at: cloud.now);
      await first.signOut();
      expect(first.joined, isFalse);
      expect(cloud.docs.containsKey('users/me'), isTrue);
      expect(await first.join(as: 'Other', color: 7, share: {...kSocialShares}), isNull);
      await first.refresh(force: true);
      expect((first.name, first.code), ('Other', code), reason: 'the name just typed counts');
      expect(first.shared, {'km'});
      expect(first.unread, 0);
    });

    test('joining again keeps what was off, and takes what is switched off now', () async {
      final s = Social.instance = build();
      await s.join(as: 'Asha', color: 2, share: {'workouts', 'minutes', 'km'});
      final code = s.code;
      await s.signOut();
      expect(cloud.docs['users/me']!.containsKey('km'), isTrue);
      expect(await s.join(as: 'Asha K', color: 5, share: {'workouts', 'minutes', 'streak'}), isNull);
      await s.refresh(force: true);
      expect(s.shared, {'workouts', 'minutes'});
      expect((s.name, s.color, s.code), ('Asha K', 5, code));
      final card = cloud.docs['users/me']!;
      expect([for (final k in kSocialShares) if (card.containsKey(k)) k], ['workouts', 'minutes']);
      expect((card['name'], cloud.docs['codes/$code']!['name']), ('Asha K', 'Asha K'));
    });

    test('state survives a restart and works offline', () async {
      cloud.friend('zed', 'Zed', card: {'workouts': 5});
      await joined();
      cloud.offline = true;
      final again = build()..load();
      expect(again.active, isTrue);
      expect(again.accepted.single.card.workouts, 5);
      await again.refresh(force: true);
      expect(again.problem?.problem, SocialProblem.offline);
      expect(again.accepted.single.name, 'Zed');
    });

    test('a damaged file does not stop the app', () {
      Store.instance.setNote('social', '{"on":true,"uid":5,"seen":[1]');
      Store.instance.setNote('socialCache', '[]');
      expect((build()..load()).joined, isFalse);
    });
  });

  group('standing', () {
    StandRow row(String name, num? value, {bool me = false}) => (uid: name, name: name, color: 0, value: value, me: me);
    Stand of(List<StandRow> rows) => standOf(SocialMetric.workouts, rows);

    test('place, distance and words', () {
      final behind = of([row('Me', 2, me: true), row('Asha', 4), row('Ben', 3), row('Cy', 1)]);
      expect((behind.place, behind.of, behind.gap, behind.next), (3, 4, 1, 'Ben'));
      expect(standText(behind), t.socHookGap(metricValue(SocialMetric.workouts, 1), 'Ben'));
      final front = of([row('Me', 5, me: true), row('Asha', 4)]);
      expect((front.place, front.leads, standText(front)), (1, true, t.socHookLead));
      final tie = of([row('Asha', 4), row('Me', 4, me: true)]);
      expect((tie.place, tie.leads, tie.rows.first.me, standText(tie)), (1, false, true, t.socHookTie('Asha')));
      expect(standText(of([row('Me', 0, me: true), row('Asha', 0)])), t.socHookFresh);
      expect(standText(of([row('Me', 3, me: true)])), t.socHookAlone);
      expect(standText(of([row('Me', null, me: true), row('Asha', 1)])), t.socHookHidden);
      expect(standText(of([row('Me', 3, me: true), row('Asha', null)])), t.socHookOnly);
    });

    test('a short list always shows you and the one ahead', () {
      final s = of([for (var i = 0; i < 9; i++) row('F$i', 20 - i), row('Me', 3, me: true)]);
      expect([for (final r in s.shown(4)) r.name], ['F0', 'F1', 'F8', 'Me']);
      expect([for (final r in s.shown(20)) r.name].length, 10);
      expect(s.share(s.rows.first), 1);
    });
  });

  group('feed', () {
    setUp(() => cloud
      ..friend('zed', 'Zed')
      ..friend('cat', 'Cat')
      ..friend('abe', 'Abe', state: 'asked', by: 'abe'));

    test('shows posts of friends, newest first, and only asks where something is new', () async {
      cloud
        ..posted('zed', 'p1', at: cloud.now.subtract(const Duration(hours: 3)))
        ..posted('cat', 'p2', data: {'title': 'Morning run', 'kind': 'run', 'km': 5.2, 'min': 31});
      final s = await joined();
      expect([for (final p in s.feed) p.id], ['p2', 'p1']);
      expect((s.newPosts, s.unread), (2, 3));
      expect(postFacts(s.feed.first).first.$1, '5.2');
      s.seenFeed();
      expect(s.newPosts, 0);
      cloud.calls.clear();
      clock = clock.add(const Duration(minutes: 2));
      await s.refresh();
      expect(cloud.count('users/zed:runQuery'), 0);
      expect(cloud.count('users/me:runQuery'), 1);
      cloud.now = cloud.now.add(const Duration(minutes: 5));
      cloud.posted('zed', 'p3');
      clock = clock.add(const Duration(minutes: 2));
      await s.refresh();
      expect(cloud.count('users/zed:runQuery'), 1);
      expect((s.feed.first.id, s.newPosts), ('p3', 1));
      cloud.docs.remove('users/zed/posts/p3');
      cloud.docs['users/zed']!['posted'] = cloud.now.add(const Duration(minutes: 1));
      clock = clock.add(const Duration(minutes: 2));
      await s.refresh();
      expect([for (final p in s.feed) p.id], ['p2', 'p1'], reason: 'a deleted post goes on the next look');
      cloud.docs['users/zed/posts/p1']!['claps'] = ['cat', 'me'];
      clock = clock.add(const Duration(minutes: 11));
      await s.refresh();
      expect(s.feed.last.claps, {'cat', 'me'}, reason: 'claps are looked up again after a while');
    });

    test('a workout, words and a photo go out in one step, numbers are the real ones', () async {
      final s = await joined();
      final session = LoggedSession(DateTime.now(), 2700, [
        LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60), LoggedSet(8, 60)]),
      ], name: 'Push day');
      final photo = (bytes: Uint8List.fromList(List.filled(900, 7)), ratio: 0.8);
      cloud.commits.clear();
      expect(await s.post(PostDraft.of(session), text: ' Felt strong ', photo: photo), isNull);
      expect(cloud.commits.length, 1);
      final id = s.feed.single.id;
      final doc = cloud.docs['users/me/posts/$id']!;
      expect((doc['title'], doc['text'], doc['min'], doc['sets'], doc['kg'], doc['photo']),
          ('Push day', 'Felt strong', 45, 2, 960, true));
      expect(doc['muscles'], ['chest']);
      expect(cloud.docs['users/me/posts/$id/photo/p']!['b'], base64Encode(photo.bytes));
      expect(cloud.docs['users/me']!['posted'], isA<DateTime>());
      expect((cloud.docs['users/me']!['post'], cloud.docs['users/me']!['pn']), (id, 1));
      expect(await s.photoOf(s.feed.single), photo.bytes);
      expect(await s.deletePost(s.feed.single), isNull);
      expect(cloud.docs.keys.where((k) => k.contains('/posts/')), isEmpty);
      expect(s.feed, isEmpty);
    });

    test('a photo of a friend is fetched once, kept, and a missing one gives nothing', () async {
      final home = await Directory.systemTemp.createTemp('feed');
      addTearDown(() => home.delete(recursive: true));
      cloud
        ..posted('zed', 'p1', data: {'photo': true, 'ratio': 1.5})
        ..posted('cat', 'p2', data: {'photo': true})
        ..docs['users/zed/posts/p1/photo/p'] = {'b': base64Encode(jpg())};
      final s = Social.instance = build()..shelf = _SlowShelf(() async => home);
      await s.join(as: 'Me', color: 3, share: {...kSocialShares});
      await s.refresh(force: true);
      final p = s.feed.firstWhere((p) => p.id == 'p1');
      final both = await Future.wait([s.photoOf(p), s.photoOf(p)]);
      expect(both, everyElement(jpg()));
      expect(cloud.count('p1/photo/p'), 1);
      expect(await s.photoOf(s.feed.firstWhere((p) => p.id == 'p2')), isNull);
      cloud.docs['users/cat/posts/p2/photo/p'] = {'b': base64Encode(jpg(2400))};
      expect(await s.photoOf(s.feed.firstWhere((p) => p.id == 'p2')), isNull, reason: 'no phone has to open a giant picture');
      for (var i = 0; i < 200 && !await File('${home.path}/feed/p1.jpg').exists(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(await PhotoShelf(() async => home).read('p1'), jpg());
      await s.signOut();
      for (var i = 0; i < 200 && await File('${home.path}/feed/p1.jpg').exists(); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }
      expect(await File('${home.path}/feed/p1.jpg').exists(), isFalse);
    });

    test('a clap goes out once, comes back, and is taken back when it fails', () async {
      cloud.posted('zed', 'p1');
      final s = await joined();
      final p = s.feed.single;
      expect(await s.clap(p), isNull);
      expect(cloud.docs['users/zed/posts/p1']!['claps'], ['me']);
      expect(p.claps, {'me'});
      expect(await s.clap(p), isNull);
      expect(cloud.docs['users/zed/posts/p1']!['claps'], isEmpty);
      expect(p.claps, isEmpty);
      cloud.offline = true;
      expect((await s.clap(p))!.problem, SocialProblem.offline);
      expect(p.claps, isEmpty);
    });

    test('a lost answer never posts twice', () async {
      final s = await joined();
      cloud.loseAnswer = true;
      final id = newId();
      expect((await s.post(const PostDraft(), text: 'Once', id: id))!.problem, SocialProblem.offline);
      expect(s.feed, isEmpty);
      expect(await s.post(const PostDraft(), text: 'Once', id: id), isNull);
      expect(cloud.docs.keys.where((k) => k.startsWith('users/me/posts/')).length, 1);
      expect(s.feed.length, 1);
    });

    test('leaving takes the claps back, a post is reported on its own', () async {
      cloud
        ..posted('zed', 'p1', data: {'claps': ['me', 'cat']})
        ..posted('cat', 'p' * 20);
      final s = await joined();
      final p = s.feed.firstWhere((p) => p.by == 'cat');
      expect(await s.report(who: 'cat', reason: 'mean', place: p.path), isNull);
      expect(await s.report(who: 'cat', reason: 'mean', place: 'links/x'), isNull);
      expect(cloud.docs.keys.where((k) => k.startsWith('reports/')), ['reports/me_cat_mean_${'p' * 20}', 'reports/me_cat_mean']);
      expect(await s.deleteAccount(), isNull);
      expect(cloud.docs['users/zed/posts/p1']!['claps'], ['cat']);
    });

    test('ten posts a day, and nothing after signing out', () async {
      final s = await joined();
      for (var i = 0; i < 10; i++) {
        expect(await s.post(const PostDraft(), text: 'Note $i'), isNull);
      }
      expect((await s.post(const PostDraft(), text: 'One more'))!.problem, SocialProblem.tooMany);
      await s.signOut();
      expect(s.feed, isEmpty);
      expect(Store.instance.note('socialCache') ?? '', isNot(contains('Note 1')));
    });

    test('old posts go, the end of a friendship hides the rest, deleting the account removes all', () async {
      cloud.posted('zed', 'p1');
      final s = await joined();
      cloud
        ..posted('me', 'old', at: cloud.now.subtract(const Duration(days: 31)), data: {'photo': true})
        ..docs['users/me/posts/old/photo/p'] = {'b': 'x'}
        ..posted('me', 'mine');
      clock = clock.add(const Duration(hours: 21));
      await s.refresh();
      await pumpEventQueue();
      expect(cloud.docs.keys.where((k) => k.startsWith('users/me/posts/')), ['users/me/posts/mine']);
      expect([for (final p in s.feed) p.id], containsAll(['p1', 'mine']));
      expect(await s.remove(s.friend('zed')!), isNull);
      expect([for (final p in s.feed) p.id], ['mine']);
      expect(await s.deleteAccount(), isNull);
      expect(cloud.docs.keys.where((k) => k.startsWith('users/me')), isEmpty);
    });

    test('closed posts of one friend do not stop the others, odd posts never throw', () async {
      cloud
        ..posted('zed', 'p1')
        ..posted('cat', 'p2', data: {'kind': 7, 'km': 'x', 'muscles': 'chest', 'ratio': 'wide', 'claps': 3, 'text': 'a\u202eb'})
        ..closed = {'users/zed/posts'};
      final s = await joined();
      expect([for (final p in s.feed) (p.id, p.kind, p.text)], [('p2', PostKind.note, 'ab')]);
      expect(s.problem, isNull);
    });

    test('a photo gets small, straight and loses its place', () async {
      final big = img.Image(width: 2400, height: 1800);
      for (final p in big) {
        p.setRgb((p.x * 7) % 256, (p.y * 5) % 256, (p.x + p.y) % 256);
      }
      big.exif.imageIfd['Make'] = 'Phone';
      big.exif.gpsIfd['GPSLatitudeRef'] = 'N';
      final raw = img.encodeJpg(big, quality: 95);
      expect(String.fromCharCodes(raw), contains('Exif'));
      final small = (await shrinkPhoto(raw))!;
      expect(small.bytes.length, lessThanOrEqualTo(kPhotoMost));
      expect(base64Encode(small.bytes).length, lessThan(300000));
      expect(small.ratio, closeTo(4 / 3, 0.02));
      expect(String.fromCharCodes(small.bytes), isNot(contains('Exif')));
      expect(await shrinkPhoto(Uint8List.fromList([1, 2, 3])), isNull);
    });

    test('a picture without background gets one, and loses the empty space', () async {
      img.Image sticker(int shade) {
        final pic = img.Image(width: 540, height: 960, numChannels: 4);
        img.fillRect(pic, x1: 40, y1: 300, x2: 400, y2: 600, color: img.ColorRgba8(shade, shade, shade, 255));
        return pic;
      }

      for (final (shade, ground) in [(255, lessThan(60)), (0, greaterThan(200))]) {
        final small = (await shrinkPhoto(img.encodePng(sticker(shade))))!;
        final back = img.decodeJpg(small.bytes)!;
        expect(small.ratio, inInclusiveRange(0.8, 1.45));
        expect(back.height, lessThan(500), reason: 'the empty part is cut off');
        expect(back.getPixel(3, 3).r, ground, reason: 'white words need a dark ground, black words a light one');
        expect((back.getPixel(back.width ~/ 2, back.height ~/ 2).r - shade).abs(), lessThan(12));
      }
      final solid = img.fill(img.Image(width: 300, height: 200, numChannels: 4), color: img.ColorRgba8(200, 30, 30, 255));
      final kept = img.decodeJpg((await shrinkPhoto(img.encodePng(solid)))!.bytes)!;
      expect((kept.width, kept.height), (300, 200), reason: 'a normal photo stays as it is');
      final nothing = img.Image(width: 50, height: 50, numChannels: 4);
      expect(await shrinkPhoto(img.encodePng(nothing)), isNotNull);
    });
  });

  group('the same Google account', () {
    test('its address comes from the sign-in and is never saved', () async {
      final body = base64Url.encode(utf8.encode(jsonEncode({'email': 'asha@example.com'}))).replaceAll('=', '');
      final auth = SocialAuth(apiKey: 'k', http_: MockClient((r) async =>
          http.Response(jsonEncode({'localId': 'a', 'idToken': 'x.$body.y', 'refreshToken': 'c'}), 200)));
      await auth.signIn((token: 'one', access: false));
      expect(await auth.email(), 'asha@example.com');
      final s = await joined();
      expect(await s.googleEmail(), '', reason: 'an odd key gives no address and no error');
      expect(Store.instance.note('social'), isNot(contains('email')));
    });
  });

  group('Google', () {
    GoogleSignInException fault(GoogleSignInExceptionCode code, String text) =>
        GoogleSignInException(code: code, description: text);

    testWidgets('no answer after picking the account: the second way takes over', (tester) async {
      final asked = <String>[];
      final google = GoogleSocialKeys(account: () {
        asked.add('account');
        return Completer<String?>().future;
      }, access: () async {
        asked.add('access');
        return 'ya29';
      });
      GoogleProof? got;
      unawaited(google.googleToken().then((v) => got = v));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump(const Duration(minutes: 5));
      expect(asked, ['account']);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump(const Duration(seconds: 7));
      expect(got, isNull);
      await tester.pump(const Duration(seconds: 2));
      expect(asked, ['account', 'access']);
      expect(got, (token: 'ya29', access: true));
    });

    testWidgets('silence on both ways ends with a message', (tester) async {
      Object? fell;
      final silent = GoogleSocialKeys(account: () => Completer<String?>().future, access: () => Completer<String?>().future);
      unawaited(silent.googleToken().then<void>((_) {}, onError: (Object e) => fell = e));
      await tester.pump(const Duration(seconds: 21));
      expect(fell, isNull);
      await tester.pump(const Duration(seconds: 21));
      expect((fell! as SocialError).problem, SocialProblem.google);
      expect((fell! as SocialError).detail, 'no answer / no answer');
    });

    testWidgets('closing the window asks nothing more, a wrong setup says why', (tester) async {
      var second = 0;
      Future<SocialError> run(GoogleSignInException first, [GoogleSignInException? then]) async {
        final google = GoogleSocialKeys(account: () async => throw first, access: () async {
          second++;
          if (then != null) throw then;
          return null;
        });
        try {
          await google.googleToken();
        } on SocialError catch (e) {
          return e;
        }
        throw StateError('no fault');
      }

      final closed = await run(fault(GoogleSignInExceptionCode.canceled, 'activity is cancelled by the user.'));
      expect((closed.problem, second), (SocialProblem.canceled, 0));
      final wrong = await run(fault(GoogleSignInExceptionCode.canceled, '[16] Account reauth failed.'),
          fault(GoogleSignInExceptionCode.unknownError, 'SDK reported an exception: 10:'));
      expect((wrong.problem, second), (SocialProblem.google, 1));
      expect(wrong.detail, contains('10:'));
      expect(wrong.detail, contains('reauth'));
    });

    test('Firebase is told which kind of proof it gets', () async {
      final bodies = <String>[];
      final auth = SocialAuth(apiKey: 'k', http_: MockClient((r) async {
        bodies.add('${(jsonDecode(r.body) as Map)['postBody']}');
        return http.Response(jsonEncode({'localId': 'a', 'idToken': 'b', 'refreshToken': 'c'}), 200);
      }));
      await auth.signIn((token: 'one', access: false));
      await auth.signIn((token: 'two', access: true));
      expect(bodies, ['id_token=one&providerId=google.com', 'access_token=two&providerId=google.com']);
    });
  });

  group('keys', () {
    test('an old key is renewed once and the call repeated', () async {
      final s = await joined();
      cloud.stale = true;
      expect(await s.ask('AAAA-AAAA'), isA<SocialError>().having((e) => e.problem, 'problem', SocialProblem.badCode));
      expect(cloud.refreshed, 1);
    });

    test('keys are renewed before they run out, also when the phone clock jumps', () async {
      final s = await joined();
      clock = clock.add(const Duration(minutes: 56));
      await s.refresh(force: true);
      expect(cloud.refreshed, 1);
      clock = clock.subtract(const Duration(days: 30));
      await s.refresh(force: true);
      expect(cloud.refreshed, 2);
      expect(s.problem, isNull);
    });

    test('a revoked key asks to sign in again and keeps the lists', () async {
      cloud.friend('zed', 'Zed');
      final s = await joined();
      cloud
        ..stale = true
        ..refreshFault = 'TOKEN_EXPIRED';
      await s.refresh(force: true);
      expect(s.needsSignIn, isTrue);
      expect(s.friends, isNotEmpty);
      cloud
        ..stale = false
        ..refreshFault = '';
      expect(await s.signInAgain(), isNull);
      expect(s.active, isTrue);
    });

    test('an account deleted on another phone is cleared here', () async {
      final s = await joined();
      cloud.docs.clear();
      await s.refresh(force: true);
      expect(s.joined, isFalse);
      expect(s.removedElsewhere, isTrue);
    });
  });

  group('friends', () {
    test('double taps send one request', () async {
      cloud.docs['codes/BBBBBBBB'] = {'uid': 'zed', 'name': 'Zed', 'color': 2};
      final s = await joined();
      final both = await Future.wait([s.ask('BBBB-BBBB'), s.ask('BBBB-BBBB')]);
      expect(both.first, isNull);
      expect(both.last?.problem, SocialProblem.again);
      expect(s.outgoing.single.name, 'Zed');
      expect((await s.ask('BBBB-BBBB'))?.problem, SocialProblem.already);
    });

    test('typing the code of someone who already asked accepts them', () async {
      cloud.docs['codes/BBBBBBBB'] = {'uid': 'zed', 'name': 'Zed', 'color': 2};
      cloud.friend('zed', 'Zed', state: 'asked', by: 'zed');
      final s = await joined();
      expect(s.incoming, hasLength(1));
      expect(s.unread, 1);
      expect(await s.ask('BBBB-BBBB'), isNull);
      expect(cloud.docs['links/me_zed']!['state'], 'on');
    });

    test('removing deletes the chat for both and the link', () async {
      cloud.friend('zed', 'Zed');
      for (var i = 0; i < 73; i++) {
        cloud.message('links/me_zed', 'm$i', 'zed', 'x', cloud.now);
      }
      final s = await joined();
      expect(await s.remove(s.accepted.single), isNull);
      expect(cloud.docs.keys.where((k) => k.startsWith('links/')), isEmpty);
    });

    test('a half-finished goodbye is finished later', () async {
      cloud.friend('zed', 'Zed', state: 'off');
      cloud.message('links/me_zed', 'm1', 'zed', 'x', cloud.now);
      final s = await joined();
      expect(s.friends, isEmpty);
      expect(cloud.docs.keys.where((k) => k.startsWith('links/')), isEmpty);
    });

    test('a friend whose profile is closed or gone does not break the list', () async {
      cloud
        ..friend('zed', 'Zed')
        ..friend('abe', 'Abe', card: {'workouts': 1})
        ..closed = {'users/zed'};
      final s = await joined();
      expect(s.accepted, hasLength(2));
      expect(s.problem, isNull);
    });

    test('too many calls today: background work stops for a while', () async {
      final s = await joined();
      cloud
        ..status = 429
        ..fault = 'RESOURCE_EXHAUSTED';
      await s.refresh(force: true);
      expect(s.problem?.problem, SocialProblem.busy);
      final before = cloud.calls.length;
      source.done = 5;
      await s.refresh();
      await s.upload();
      expect(cloud.calls.length, before);
    });
  });

  group('numbers', () {
    test('are sent only when they changed and not too often', () async {
      final s = await joined();
      await s.upload(force: true);
      final before = cloud.commits.length;
      await s.upload(force: true);
      expect(cloud.commits.length, before);
      source.done = 3;
      await s.upload();
      expect(cloud.commits.length, before);
      clock = clock.add(const Duration(minutes: 6));
      await s.upload();
      expect(cloud.commits.length, before + 1);
      expect(cloud.docs['users/me']!['workouts'], 3);
      s.forget();
    });

    test('switching one off removes it online at once, also in groups', () async {
      final s = await joined();
      expect(await s.createGroup('Crew'), isNull);
      final gid = s.groups.single.id;
      expect(cloud.docs['groups/$gid/members/me']!['workouts'], 2);
      expect(await s.setShared('workouts', false), isNull);
      expect(cloud.docs['users/me']!.containsKey('workouts'), isFalse);
      expect(cloud.docs['groups/$gid/members/me']!.containsKey('workouts'), isFalse);
      cloud.offline = true;
      expect((await s.setShared('km', false))?.problem, SocialProblem.offline);
      expect(s.shared, contains('km'));
    });
  });

  group('chat', () {
    late Social s;
    late ChatRoom room;
    setUp(() async {
      cloud.friend('zed', 'Zed', n: 2, at: DateTime.now().toUtc().subtract(const Duration(minutes: 1)));
      cloud.message('links/me_zed', 'a', 'zed', 'one', DateTime.now().toUtc().subtract(const Duration(minutes: 2)));
      cloud.message('links/me_zed', 'b', 'zed', 'two', DateTime.now().toUtc().subtract(const Duration(minutes: 1)));
      s = await joined();
    });

    test('unread counts go away once read', () async {
      s.signOut();
      await s.join(as: 'Me', color: 1, share: {});
      await s.refresh(force: true);
      expect(s.unread, 0);
      cloud.docs['links/me_zed']!.addAll({'n1': 5, 't1': DateTime.now().toUtc().add(const Duration(seconds: 9))});
      await s.refresh(force: true);
      expect(s.unread, 3);
    });

    test('a phone clock that is ahead does not hide new messages', () async {
      clock = DateTime.now().add(const Duration(days: 2));
      room = s.room('me_zed', isGroup: false);
      await s.openChat(room);
      s.say(room, 'mine');
      await room.line;
      cloud.message('links/me_zed', 'c', 'zed', 'three', cloud.now.add(const Duration(seconds: 1)));
      s
        ..pauseChat()
        ..resumeChat();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect([for (final m in room.messages) m.text], ['one', 'two', 'mine', 'three']);
      s.closeChat(room);
    });

    test('quiet chats are asked less and less, a new message wakes them', () async {
      room = s.room('me_zed', isGroup: false);
      await s.openChat(room);
      expect(s.waitSeconds(room), 5);
      for (var i = 0; i < 9; i++) {
        s
          ..pauseChat()
          ..resumeChat();
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      room.quiet = 40;
      expect(s.waitSeconds(room), 30);
      s.say(room, 'hey');
      await room.line;
      expect(s.waitSeconds(room), 5);
      s.pauseChat();
      final before = cloud.calls.length;
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(cloud.calls.length, before);
      expect(room.timer, isNull);
      s.closeChat(room);
    });

    test('a lost answer never sends twice', () async {
      room = s.room('me_zed', isGroup: false);
      cloud.loseAnswer = true;
      final m = s.say(room, 'once')!;
      await room.line;
      expect(m.state, SendState.failed);
      s.retry(room, m);
      await room.line;
      expect(m.state, SendState.sent);
      expect(cloud.docs.values.where((d) => d['text'] == 'once'), hasLength(1));
      expect(cloud.docs['links/me_zed']!['n0'], 1);
    });

    test('the chat ends when the friendship ended', () async {
      room = s.room('me_zed', isGroup: false);
      await s.openChat(room);
      cloud
        ..closed = {'links/me_zed'}
        ..docs.remove('links/me_zed');
      final m = s.say(room, 'still there?')!;
      await room.line;
      expect(m.state, SendState.failed);
      expect(room.ended, isTrue);
      expect(s.say(room, 'x'), isNull);
    });

    test('messages of blocked people are hidden in groups', () async {
      cloud.groupOf('g1', 'Crew', 'zed', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed'}});
      cloud.docs['private/me']!['groups'] = ['g1'];
      cloud.message('groups/g1', 'x', 'zed', 'hidden', cloud.now);
      await s.refresh(force: true);
      expect(await s.block('zed', 'Zed'), isNull);
      expect(cloud.docs['blocks/me_zed']!['name'], 'Zed');
      room = s.room('g1', isGroup: true);
      await s.openChat(room);
      expect(room.messages, hasLength(1));
      expect(s.visible(room), isEmpty);
      s.closeChat(room);
    });
  });

  group('groups and leaving', () {
    test('a group you were removed from disappears, a failing server does not remove it', () async {
      final s = await joined();
      cloud.groupOf('g1', 'Crew', 'zed', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed'}});
      cloud.docs['private/me']!['groups'] = ['g1'];
      await s.refresh(force: true);
      expect(s.groups.single.name, 'Crew');
      cloud.status = 503;
      await s.refresh(force: true);
      expect(s.groups, hasLength(1));
      cloud
        ..status = 200
        ..docs.remove('groups/g1/members/me')
        ..closed = {'groups/g1/x'}
        ..docs.remove('groups/g1');
      await s.refresh(force: true);
      expect(s.groups, isEmpty);
      expect(cloud.docs['private/me']!['groups'], isEmpty);
    });

    test('scores of a challenge follow the shared numbers', () async {
      final s = await joined();
      await s.createGroup('Crew');
      final today = todayDate();
      final c = GroupChallenge(
          id: newId(), metric: SocialMetric.km, race: false, target: 20, start: today, end: shiftDays(today, 6));
      expect(await s.setChallenge(s.groups.single, c), isNull);
      expect(s.groups.single.member('me')!.score, 7.5);
      expect(s.groups.single.challenge!.target, 20);
      await s.setShared('km', false);
      expect(cloud.docs['groups/${s.groups.single.id}/members/me']!.containsKey('score'), isFalse);
    });

    test('deleting the account leaves nothing behind and can be continued', () async {
      cloud
        ..friend('zed', 'Zed')
        ..message('links/me_zed', 'a', 'zed', 'x', cloud.now);
      final s = await joined();
      await s.createGroup('Mine');
      cloud.groupOf('g1', 'Crew', 'me', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed', 'joined': cloud.now}});
      cloud.message('groups/g1', 'b', 'me', 'mine', cloud.now);
      cloud.message('groups/g1', 'c', 'zed', 'theirs', cloud.now);
      (cloud.docs['private/me']!['groups']! as List).add('g1');
      await s.refresh(force: true);
      cloud.closed = {'codes/'};
      expect(await s.deleteAccount(), isNotNull);
      expect(s.leaving, isTrue);
      expect(s.active, isFalse);
      final again = Social.instance = build()..load();
      expect(again.leaving, isTrue);
      cloud.closed = {};
      expect(await again.deleteAccount(), isNull);
      expect(again.joined, isFalse);
      final left = jsonEncode(cloud.docs.map((k, v) => MapEntry(k, '$v')));
      expect(cloud.docs['groups/g1']!['owner'], 'zed');
      expect(cloud.docs.keys.where((k) => k.endsWith('/me') || k.contains('me_') || k.startsWith('codes/')), isEmpty);
      expect(cloud.docs.containsKey('groups/g1/messages/b'), isFalse);
      expect(cloud.docs.containsKey('groups/g1/messages/c'), isTrue);
      expect(left, isNot(contains('Mine')));
      expect(cloud.count('accounts:delete'), 1);
      expect(Store.instance.note('social'), isNot(contains('r0')));
    });

    test('deleting asks Google again when the sign-in is old', () async {
      final s = await joined();
      clock = clock.add(const Duration(hours: 3));
      keys.next = null;
      expect((await s.deleteAccount())?.problem, SocialProblem.canceled);
      expect((s.joined, s.leaving), (true, false));
      expect(cloud.docs.containsKey('users/me'), isTrue);
    });

    test('resetting the app forgets the account on this phone', () async {
      final s = await joined();
      fit.resetAllData();
      expect(s.joined, isFalse);
      expect(Store.instance.note('social'), isNot(contains('"key":"r')));
    });
  });

  group('safety', () {
    const chat = 'socialChat_me_zed';

    Future<Social> withChat() async {
      cloud.friend('zed', 'Zed', n: 1, at: DateTime.now().toUtc());
      cloud.message('links/me_zed', 'a', 'zed', 'secret words', DateTime.now().toUtc());
      final s = await joined();
      final room = s.room('me_zed', isGroup: false);
      await s.openChat(room);
      expect(Store.instance.note(chat), contains('secret words'));
      return s;
    }

    test('a friendship ended by the other side removes the chat here and online', () async {
      final s = await withChat();
      final room = s.openRoom!;
      cloud.docs.remove('links/me_zed');
      await s.refresh(force: true);
      s.closeChat(room);
      expect(s.friends, isEmpty);
      expect(room.ended, isTrue);
      expect(Store.instance.note(chat), isEmpty);
      expect(cloud.docs.keys.where((k) => k.startsWith('links/')), isEmpty);
    });

    test('signing out with a chat open leaves no words, names or tokens', () async {
      final s = await withChat();
      final room = s.openRoom!;
      await s.signOut();
      s.closeChat(room);
      final left = [for (final k in ['social', 'socialCache', chat]) Store.instance.note(k)].join();
      for (final word in ['secret words', 'Zed', 'zed', 'r0', '"me"']) {
        expect(left, isNot(contains(word)));
      }
    });

    test('work still running at sign-out writes nothing back', () async {
      cloud.docs['codes/ZZZZZZZ2'] = {'uid': 'zed', 'name': 'Zed', 'color': 1};
      final s = await joined();
      final gate = Completer<void>();
      cloud.before = (call) => call.contains('links/me_zed') ? gate.future : Future.value();
      final asking = s.ask('ZZZZZZZ2');
      source.done = 6;
      await Future<void>.delayed(const Duration(milliseconds: 10));
      await s.signOut();
      gate.complete();
      await asking;
      expect(s.friends, isEmpty);
      expect('${Store.instance.note('socialCache')}${Store.instance.note('social')}', isNot(contains('zed')));
    });

    test('a number switched off during an upload stays off', () async {
      final s = await joined();
      final gate = Completer<void>();
      var held = false;
      cloud.before = (call) {
        if (held || !call.contains(':commit')) return Future.value();
        held = true;
        return gate.future;
      };
      source.done = 7;
      final sending = s.upload(force: true);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      final switching = s.setShared('workouts', false);
      await Future<void>.delayed(const Duration(milliseconds: 80));
      gate.complete();
      await sending;
      expect(await switching, isNull);
      expect(cloud.docs['users/me']!.containsKey('workouts'), isFalse);
    });

    test('blocking works when the friendship changed in the meantime', () async {
      cloud.friend('zed', 'Zed');
      final s = await joined();
      cloud.docs.remove('links/me_zed');
      expect(await s.block('zed', 'Zed'), isNull);
      expect(cloud.docs.containsKey('blocks/me_zed'), isTrue);
      expect(s.isBlocked('zed'), isTrue);
      cloud.friend('yan', 'Yan', state: 'asked', by: 'yan');
      await s.refresh(force: true);
      cloud.docs['links/me_yan']!['state'] = 'on';
      cloud.docs['blocks/me_yan'] = {'by': 'me', 'who': 'yan', 'name': 'Yan'};
      expect(await s.block('yan', 'Yan'), isNull);
      cloud.docs.remove('blocks/me_zed');
      expect(await s.unblock('zed'), isNull);
      expect(s.isBlocked('zed'), isFalse);
    });

    test('after being removed from a group, own messages there are deleted', () async {
      final s = await joined();
      cloud.groupOf('g1', 'Crew', 'zed', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed'}});
      cloud.docs['private/me']!['groups'] = ['g1'];
      cloud.message('groups/g1', 'a', 'me', 'mine', cloud.now);
      cloud.message('groups/g1', 'b', 'zed', 'theirs', cloud.now);
      await s.refresh(force: true);
      cloud
        ..docs.remove('groups/g1/members/me')
        ..docs.remove('groups/g1');
      await s.refresh(force: true);
      expect(cloud.docs.keys.where((k) => k.contains('messages')), ['groups/g1/messages/b']);
    });

    test('handing over and leaving is one step, and is tried again when it is disturbed', () async {
      final s = await joined();
      cloud.groupOf('g1', 'Crew', 'zed', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed', 'joined': cloud.now}});
      cloud.docs['private/me']!['groups'] = ['g1'];
      await s.refresh(force: true);
      var disturbed = 0;
      cloud.before = (call) async {
        final leaving = call.contains(':commit') && call.contains('"gone"');
        if (leaving && disturbed++ == 0) {
          cloud.docs['groups/g1']!['owner'] = 'me';
          cloud.closed = {'groups/g1'};
        } else {
          cloud.closed = {};
        }
      };
      expect(await s.leaveGroup(s.groups.single), isNull);
      expect(disturbed, 2);
      expect(cloud.docs['groups/g1']!['owner'], 'zed');
      expect(cloud.docs['groups/g1']!['count'], 1);
      expect(cloud.docs.containsKey('groups/g1/members/me'), isFalse);
      final last = cloud.commits.lastWhere((w) => jsonEncode(w).contains('"gone"'));
      expect(jsonEncode(last), allOf(contains('"owner"'), contains('members/me')));
    });

    test('a challenge of many years is ignored instead of freezing the app', () {
      final raw = {'id': 'c', 'metric': 'km', 'kind': 'most', 'target': 0, 'start': '2000-01-01'};
      expect(GroupChallenge.read({...raw, 'end': '2099-12-31'}), isNull);
      expect(GroupChallenge.read({...raw, 'end': '2000-02-25'}), isNotNull);
      expect(GroupChallenge.read({...raw, 'end': 5}), isNull);
    });

    test('names that show nothing or change direction are cleaned', () {
      expect(tidyName('\u3164\u2800'), '');
      expect(tidyName('\u200d\u200c\ufe0f'), '');
      expect(tidyName('\u061cAnn\u202egnp'), 'Anngnp');
      expect(tidyName('बॉब क्ष्म'), 'बॉब क्ष्म');
    });

    test('odd documents never throw', () async {
      const odd = [null, true, -5, 1e300, 9007199254740993, 'x\u0000\u202e', <Object?>[], <String, Object?>{'a': 1}];
      for (final v in odd) {
        final all = {
          for (final k in ['name', 'color', 'week', 'workouts', 'minutes', 'km', 'streak', 'medals', 'updated', 'chal', 'score',
              'state', 'owner', 'code', 'count', 'n', 't', 'challenge', 'by', 'fromName', 'fromColor', 'n0', 'n1', 't0', 't1',
              'from', 'text', 'kind', 'at'])
            k: v
        };
        final card = SocialCard.read(all);
        for (final m in SocialMetric.values) {
          card.value(m);
        }
        jsonEncode(SocialGroup.read('g', all).toJson());
        jsonEncode(GroupMember.read('u', all).toJson());
        jsonEncode(ChatMessage.read('m', all).toJson());
        Friend.read('me', 'l', {...all, 'users': v});
        jsonEncode(Friend.read('me', 'me_zed', {...all, 'users': ['me', 'zed']})!.toJson());
        GroupChallenge.read({'id': v, 'metric': v, 'kind': v, 'target': v, 'start': v, 'end': v});
      }
    });

    test('sign-in tokens are cut out of error texts', () {
      final (_, text) = socialFault(http.Response(
          jsonEncode({'error': {'message': 'INVALID_IDP_RESPONSE : Unable to parse id_token: eyJhbGci.eyJzdWIi.c2ln-_x end'}}), 400));
      expect(text, contains('INVALID_IDP_RESPONSE'));
      expect(text, contains('*** end'));
      expect(text, isNot(contains('eyJ')));
    });

    test('a backup holds no token, chat or friend', () async {
      await withChat();
      final backup = fit.exportJson();
      for (final word in ['secret words', 'Zed', '"r0"', 'me_zed', 'social']) {
        expect(backup, isNot(contains(word)));
      }
    });
  });

  group('screens', () {
    Future<void> show(WidgetTester tester, Size size) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
    }

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
    }

    Future<void> end(WidgetTester tester) async {
      Social.instance.forget();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
    }

    Future<void> down(WidgetTester tester, Type screen) async {
      for (var i = 0; i < 6; i++) {
        await tester.drag(find.descendant(of: find.byType(screen), matching: find.byType(Scrollable)).first, const Offset(0, -320),
            warnIfMissed: false);
        await tester.pump(const Duration(milliseconds: 200));
        expect(tester.takeException(), isNull);
      }
    }

    testWidgets('without the three values nothing is shown', (tester) async {
      Social.instance = Social.test(project: '');
      expect(Social.instance.configured, isFalse);
      Social.instance.init();
      await show(tester, const Size(360, 5000));
      expect(find.byType(HomePages), findsWidgets);
      expect(find.text(t.wellTitle), findsWidgets);
      expect(find.text(t.socFriends), findsNothing);
      expect(cloud.calls, isEmpty);
      await end(tester);
    });

    testWidgets('with them the tile opens the join page', (tester) async {
      Social.instance = build();
      await show(tester, const Size(360, 5000));
      await tester.tap(find.text(t.socFriends));
      await settle(tester);
      expect(find.byType(SocialJoin), findsOneWidget);
      expect(find.text(t.socPointOwnBody), findsOneWidget);
      await tester.tap(find.text(t.socJoinGo));
      await settle(tester);
      expect(find.textContaining(t.socNeverBody), findsOneWidget);
      expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);
      expect(find.text(t.socNeedName), findsOneWidget);
      await tester.tap(find.text(t.socContinue));
      await settle(tester);
      expect(keys.asked, 0);
      await tester.tap(find.text(t.socAge));
      await tester.tap(find.text(t.socAccept));
      await settle(tester);
      await tester.enterText(find.byType(TextField), 'Asha');
      await settle(tester);
      await tester.tap(find.text(t.socContinue));
      await settle(tester);
      expect(keys.asked, 1);
      expect(find.text(t.socHookAlone), findsWidgets);
      expect(find.text(t.socLaneFree), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      await end(tester);
    });

    testWidgets('a failed sign-in stays readable on the page', (tester) async {
      Social.instance = build();
      cloud
        ..status = 400
        ..fault = 'INVALID_ARGUMENT';
      await show(tester, const Size(360, 5000));
      goFriends();
      await settle(tester);
      await tester.tap(find.text(t.socJoinGo));
      await settle(tester);
      await tester.tap(find.text(t.socAge));
      await tester.tap(find.text(t.socAccept));
      await tester.enterText(find.byType(TextField), 'Asha');
      await settle(tester);
      await tester.tap(find.text(t.socContinue));
      await settle(tester);
      expect(find.textContaining('profile: INVALID_ARGUMENT'), findsOneWidget);
      expect(find.text(t.socContinue), findsOneWidget);
      expect(tester.takeException(), isNull);
      await end(tester);
    });

    testWidgets('a profile under 16 cannot join', (tester) async {
      Social.instance = build();
      fit.updateProfile(ageDelta: 15 - fit.profile.age);
      fit.bodyKnown = true;
      await show(tester, const Size(360, 5000));
      goFriends();
      await settle(tester);
      expect(find.text(t.socAdultOnly), findsOneWidget);
      expect(find.text(t.socJoinGo), findsNothing);
      await end(tester);
    });

    testWidgets('back leaves the form first, then the page', (tester) async {
      Social.instance = build();
      await show(tester, const Size(360, 780));
      goFriends();
      await settle(tester);
      await tester.tap(find.text(t.socJoinGo));
      await settle(tester);
      expect(find.text(t.socRunner), findsWidgets);
      expect(fit.handleBack(), isTrue);
      await settle(tester);
      expect(find.text(t.socJoinGo), findsOneWidget);
      expect(fit.handleBack(), isTrue);
      await settle(tester);
      expect(find.byType(SocialJoin), findsNothing);
      await end(tester);
    });

    testWidgets('Home invites after the first workout, and "Not now" is final', (tester) async {
      Social.instance = build();
      await show(tester, const Size(360, 5000));
      expect(find.byKey(const ValueKey('friends-top')), findsOneWidget);
      expect(find.byType(FriendsHomeCard), findsNothing);
      fit.sessions.add(LoggedSession(DateTime.now(), 600, [
        LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)]),
      ]));
      fit.setLanguage('en');
      fit.goHome();
      fit.toggleWeekStats();
      await settle(tester);
      expect(find.byType(FriendsHomeCard), findsOneWidget);
      expect(find.text(t.socExample), findsOneWidget);
      await tester.tap(find.descendant(of: find.byType(FriendsHomeCard), matching: find.text(t.partNotNow)));
      await settle(tester);
      expect((fit.friendsCard, find.byType(FriendsHomeCard).evaluate().length), (false, 0));
      expect(find.byKey(const ValueKey('friends-top')), findsOneWidget);
      expect(cloud.calls, isEmpty);
      await end(tester);
    });

    testWidgets('Home shows the race, a request and the number of news', (tester) async {
      cloud
        ..friend('zed', 'Zed', card: {'workouts': 4}, n: 2, at: cloud.now)
        ..friend('cat', 'Cat', card: {'minutes': 5})
        ..friend('abe', 'Abe', state: 'asked', by: 'abe');
      final s = Social.instance = build();
      await tester.runAsync(() async {
        await s.join(as: 'Me', color: 1, share: {...kSocialShares});
        await s.refresh(force: true);
      });
      await show(tester, const Size(360, 5000));
      final card = find.byType(FriendsHomeCard);
      Finder on(String text) => find.descendant(of: card, matching: find.text(text));
      expect(on(t.socPlace('2nd', 2)), findsOneWidget, reason: 'who shares nothing is not counted');
      expect(on(t.socWantsYou('Abe')), findsOneWidget);
      expect(on('Zed'), findsOneWidget);
      expect(find.descendant(of: find.byKey(const ValueKey('friends-top')), matching: find.text('${s.unread}')), findsOneWidget);
      expect(on('Cat'), findsNothing, reason: 'nobody stands at the start because they share nothing');
      await tester.tap(card);
      await settle(tester);
      expect(find.byType(FriendsScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
      await end(tester);
    });

    testWidgets('under 16 nothing on Home points to Friends', (tester) async {
      Social.instance = build();
      fit.updateProfile(ageDelta: 15 - fit.profile.age);
      fit.bodyKnown = true;
      fit.sessions.add(LoggedSession(DateTime.now(), 600, []));
      await show(tester, const Size(360, 5000));
      expect(find.byType(FriendsHomeCard), findsNothing);
      expect(find.byKey(const ValueKey('friends-top')), findsNothing);
      expect(find.text(t.socFriends), findsNothing);
      await end(tester);
    });

    testWidgets('with chat switched off, cheers have their own page', (tester) async {
      cloud
        ..friend('zed', 'Zed', n: 3, at: cloud.now)
        ..message('links/me_zed', 'a', 'zed', 'a written line', cloud.now)
        ..message('links/me_zed', 'b', 'zed', 'made up', cloud.now, kind: 'cheer')
        ..message('links/me_zed', 'c', 'zed', t.socCheer1, cloud.now, kind: 'cheer');
      final s = Social.instance = Social.test(client: cloud.client, keys: keys, gap: Duration.zero, chat: false);
      await tester.runAsync(() async {
        await s.join(as: 'Me', color: 1, share: {...kSocialShares});
        await s.refresh(force: true);
      });
      await show(tester, const Size(360, 780));
      goFriends();
      await settle(tester);
      expect(find.text(t.socChatNote), findsNothing);
      goFriendChat(s.friend('zed')!);
      await settle(tester);
      expect(find.text(t.socCheer1), findsOneWidget);
      expect(find.text(t.socCheer), findsOneWidget);
      expect(find.text('a written line'), findsNothing);
      expect(find.text('made up'), findsNothing);
      expect(find.byType(TextField), findsNothing);
      expect(s.say(s.room('me_zed', isGroup: false), 'hello'), isNull);
      expect(tester.takeException(), isNull);
      await end(tester);
    });

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('a workout picture goes to the feed at ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
        final s = Social.instance = build();
        await show(tester, size);
        final work = LoggedSession(DateTime.now(), 5700, [
          LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)]),
        ]);
        unawaited(showStickerEditor(tester.element(find.byType(Navigator).first), work));
        await settle(tester);
        expect(ShareAppRow.hasFeed, isFalse, reason: 'only for people who joined');
        await tester.runAsync(() => s.join(as: 'Me', color: 1, share: {...kSocialShares}));
        await tester.tap(find.descendant(of: find.byType(StickerEditor), matching: find.byWidgetPredicate((w) => w is PrimaryButton && w.label == t.share)));
        await settle(tester);
        expect(find.text(t.shareFeed), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(t.shareFeed));
        for (var i = 0; i < 100 && find.text(t.socPostTitle).evaluate().isEmpty; i++) {
          await tester.pump(const Duration(milliseconds: 50));
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
        }
        await settle(tester);
        expect(find.text(t.socPostTitle), findsOneWidget);
        expect(find.byType(WholePicture), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(t.socPostGo));
        for (var i = 0; i < 40 && s.feed.isEmpty; i++) {
          await tester.pump(const Duration(milliseconds: 50));
          await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
        }
        await settle(tester);
        expect(s.feed.single.photo, isTrue);
        expect(cloud.docs['${s.feed.single.path}/photo/p'], isNotNull);
        expect(find.byType(StickerEditor), findsOneWidget, reason: 'back at the picture, to share it elsewhere too');
        expect(tester.takeException(), isNull);
        await end(tester);
      });

      testWidgets('the keyboard leaves room to write and send at ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
        const keyboard = 300.0;
        final top = size.height - keyboard;
        cloud
          ..friend('zed', 'Zed', card: {'workouts': 2}, at: cloud.now)
          ..groupOf('g1', 'Runners', 'me', {'me': {'name': 'Me'}, 'zed': {'name': 'Zed'}});
        final s = Social.instance = build();
        await show(tester, size);
        goFriends();
        await settle(tester);
        await tester.tap(find.text(t.socJoinGo));
        await settle(tester);
        await tester.ensureVisible(find.byType(TextField).first);
        await settle(tester);
        tester.view.viewInsets = const FakeViewPadding(bottom: keyboard * 2);
        addTearDown(tester.view.resetViewInsets);
        await tester.showKeyboard(find.byType(TextField).first);
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(tester.getRect(find.byType(Ground).last).bottom, closeTo(top, 1), reason: 'the form ends at the keyboard');
        tester.view.viewInsets = FakeViewPadding.zero;
        FocusManager.instance.primaryFocus?.unfocus();
        await settle(tester);
        await tester.runAsync(() async {
          await s.join(as: 'Me', color: 1, share: {...kSocialShares});
          cloud.docs['private/me']!['groups'] = ['g1'];
          await s.refresh(force: true);
          await s.refresh(force: true);
        });
        await settle(tester);
        for (final (path, open) in [('links/me_zed', () => goFriendChat(s.friend('zed')!)), ('groups/g1', () => goGroupChat(s.groups.single))]) {
          await tester.runAsync(() async {
            open();
            await Future<void>.delayed(const Duration(milliseconds: 20));
          });
          await settle(tester);
          final input = find.descendant(of: find.byType(SocialChatScreen), matching: find.byType(TextField));
          await tester.tap(input);
          tester.view.viewInsets = const FakeViewPadding(bottom: keyboard * 2);
          await settle(tester);
          expect(tester.takeException(), isNull);
          final box = tester.getRect(input);
          expect(box.bottom, lessThanOrEqualTo(top));
          expect(box.bottom, greaterThan(top - 40), reason: 'right above the keyboard, not at the top');
          await tester.enterText(input, 'See you at the gym');
          await settle(tester);
          final button = find.byIcon(PhosphorIconsFill.paperPlaneRight);
          expect(button.hitTestable(), findsOneWidget);
          await tester.tap(button);
          final sent = s.room(path.split('/').last, isGroup: path.startsWith('groups'));
          for (var i = 0; i < 40 && sent.messages.last.state == SendState.sending; i++) {
            await tester.pump(const Duration(milliseconds: 50));
            await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 5)));
          }
          expect(sent.messages.last.state, SendState.sent);
          await settle(tester);
          expect(cloud.docs.entries.where((e) => e.key.startsWith('$path/') && e.value['text'] == 'See you at the gym'), hasLength(1));
          expect(find.text('See you at the gym').hitTestable(), findsOneWidget, reason: 'and the message is seen above the box');
          expect(tester.widget<TextField>(input).controller!.text, isEmpty);
          tester.view.viewInsets = FakeViewPadding.zero;
          FocusManager.instance.primaryFocus?.unfocus();
          fit.popRoute();
          await settle(tester);
        }
        await end(tester);
      });

      testWidgets('every page fits at ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
        final today = todayDate();
        const long = 'Maximiliana Alexandrin';
        final c = GroupChallenge(
            id: newId(), metric: SocialMetric.km, race: false, target: 20, start: today, end: shiftDays(today, 6));
        cloud
          ..friend('zed', long, card: {'workouts': 12, 'minutes': 1240, 'km': 142.5, 'streak': 365, 'medals': 40},
              n: 120, at: cloud.now)
          ..friend('abe', 'Abe', state: 'asked', by: 'abe')
          ..friend('cat', 'Cat', card: {'medals': 1})
          ..message('links/me_zed', 'a', 'zed', 'A long line that has to wrap more than once on a small phone', cloud.now)
          ..message('links/me_zed', 'b', 'me', 'ok', cloud.now)
          ..message('links/me_zed', 'c', 'zed', t.socCheer1, cloud.now, kind: 'cheer')
          ..groupOf('g1', 'The very early morning runners', 'me', {
            'me': {'name': 'Me', 'workouts': 3, 'chal': c.id, 'score': 7.5},
            'zed': {'name': long, 'workouts': 12, 'chal': c.id, 'score': 22.0},
            'cat': {'name': 'Cat'},
          }, challenge: c.toJson())
          ..message('groups/g1', 'a', 'zed', 'hello', cloud.now)
          ..message('groups/g1', 'b', 'gone', 'bye', cloud.now)
          ..posted('zed', 'p1', data: {
            'title': 'The very long legs and shoulders day with a friend', 'min': 124, 'sets': 38, 'kg': 24850,
            'muscles': ['quads', 'glutes'], 'text': 'Word ' * 50, 'claps': ['cat'],
          })
          ..posted('cat', 'p2', at: cloud.now.subtract(const Duration(days: 3)), data: {'kind': 'run', 'title': 'Run', 'km': 42.2, 'photo': true, 'ratio': 0.5});
        final s = Social.instance = build();
        await tester.runAsync(() async {
          await s.join(as: 'Me', color: 1, share: {...kSocialShares});
          cloud.docs['private/me']!['groups'] = ['g1'];
          await s.refresh(force: true);
          await s.refresh(force: true);
        });
        await show(tester, size);
        goFriends();
        await settle(tester);
        expect(find.byType(FriendsScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(find.byType(PostCard), findsNWidgets(2));
        expect(s.newPosts, 0, reason: 'seen once the feed is open');
        final clap = find.descendant(of: find.byType(PostCard).first, matching: find.text(t.socClapToo(1)));
        unawaited(Scrollable.ensureVisible(tester.element(clap), alignment: 0.5));
        await settle(tester);
        await tester.runAsync(() async {
          await tester.tap(clap);
          await Future<void>.delayed(const Duration(milliseconds: 20));
        });
        await settle(tester);
        expect(find.text(t.socClaps(2)), findsOneWidget);
        expect(cloud.docs['users/zed/posts/p1']!['claps'], ['cat', 'me']);
        await down(tester, FriendsScreen);
        expect(tester.takeException(), isNull);
        expect(find.text(t.socPhotoRetry), findsOneWidget, reason: 'the photo is missing in the cloud');
        unawaited(Scrollable.ensureVisible(tester.element(find.text(t.socTabPeople)), alignment: 0.5));
        await settle(tester);
        await tester.tap(find.text(t.socTabPeople));
        await settle(tester);
        expect(find.byType(PostCard), findsNothing);
        expect(find.text(t.socGroups), findsOneWidget);
        await down(tester, FriendsScreen);

        final context = tester.element(find.byType(FriendsScreen));
        for (final open in [
          () => showAddFriend(context),
          () => showFriendSheet(context, 'zed'),
          () => showPersonMenu(context, 'zed', long),
          () => showSocialSettings(context),
          () => showCardEdit(context),
          () => showNewGroup(context),
          () => showReportSheet(context, who: 'zed'),
          () => showRulesSheet(context),
          () => showChallengeSheet(context, s.groups.single),
          () => showPostSheet(context),
          () => showPostSheet(context, session: LoggedSession(DateTime.now(), 3000, [
                LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)]),
              ])),
        ]) {
          open();
          await settle(tester);
          expect(tester.takeException(), isNull);
          Navigator.of(context, rootNavigator: true).popUntil((r) => r.isFirst);
          await settle(tester);
        }

        goFriendChat(s.friend('zed')!);
        await settle(tester);
        expect(find.byType(SocialChatScreen), findsOneWidget);
        expect(find.text('ok'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.enterText(find.byType(TextField), 'Nice\nwork');
        await settle(tester);
        await tester.tap(find.bySemanticsLabel(t.socSend));
        await settle(tester);
        expect(find.text('Nice\nwork'), findsOneWidget);
        expect(tester.takeException(), isNull);
        fit.handleBack();
        await settle(tester);

        goGroup(s.groups.single);
        await settle(tester);
        expect(find.byType(SocialGroupScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
        await down(tester, SocialGroupScreen);
        goGroupChat(s.groups.single);
        await settle(tester);
        expect(find.text(t.socFormer), findsOneWidget);
        expect(tester.takeException(), isNull);
        await end(tester);
      });
    }
  });
}

class _SlowShelf extends PhotoShelf {
  _SlowShelf(super.home);

  @override
  Future<void> keep(String id, Uint8List bytes) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    await super.keep(id, bytes);
  }
}
