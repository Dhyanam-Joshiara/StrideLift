import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/social/social.dart';
import 'package:gymmane/services/social/social_auth.dart';
import 'package:gymmane/services/social/social_stats.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;
import 'package:shared_preferences/shared_preferences.dart';

class _Numbers implements SocialSource {
  int done = 3;

  @override
  int workouts(DateTime from, DateTime to) => done;
  @override
  int minutes(DateTime from, DateTime to) => 90;
  @override
  double km(DateTime from, DateTime to) => 12;
  @override
  int get streak => 6;
  @override
  int get medals => 4;
}

class _Google implements SocialKeys {
  _Google(this.sub);

  final String sub;

  @override
  Future<GoogleProof?> googleToken() async =>
      (token: jsonEncode({'sub': sub, 'email': '$sub@example.com', 'email_verified': true}), access: false);

  @override
  Future<void> leave() async {}
}

final _storePort = int.parse(Platform.environment['SOCIAL_STORE_PORT'] ?? '8471');
final _authPort = int.parse(Platform.environment['SOCIAL_AUTH_PORT'] ?? '9471');

Future<bool> _there(int port) async {
  try {
    (await Socket.connect('127.0.0.1', port, timeout: const Duration(milliseconds: 300))).destroy();
    return true;
  } catch (_) {
    return false;
  }
}

Social _person(String sub, _Numbers numbers) => Social.test(
      hosts: SocialHosts(
        auth: 'http://127.0.0.1:$_authPort/identitytoolkit.googleapis.com/v1',
        token: 'http://127.0.0.1:$_authPort/securetoken.googleapis.com/v1',
        store: 'http://127.0.0.1:$_storePort/v1',
      ),
      client: http.Client(),
      keys: _Google(sub),
      source: numbers,
    );

Future<void> main() async {
  final ready = await _there(_storePort) && await _there(_authPort);

  test('two people meet, compete, chat, group up and leave', () async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    final run = DateTime.now().microsecondsSinceEpoch;
    final annNumbers = _Numbers();
    final ann = _person('ann$run', annNumbers);
    final bob = _person('bob$run', _Numbers()..done = 1);
    final all = {...kSocialShares};

    void ok(SocialError? e) => expect(e, isNull);
    Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 1300));

    ok(await ann.join(as: '  Ann  ', color: 2, share: all));
    ok(await bob.join(as: 'बॉब', color: 5, share: {'workouts', 'km'}));
    await ann.refresh(force: true);
    await bob.refresh(force: true);
    expect(ann.name, 'Ann');
    expect(ann.problem, isNull);
    final oldAnn = ann.uid;

    expect((await ann.ask('AAAA-AAAA'))?.problem, SocialProblem.badCode);
    expect((await ann.ask(ann.code))?.problem, SocialProblem.ownCode);
    ok(await ann.ask('Add me: ${showCode(bob.code)}'));
    expect((await ann.ask(bob.code))?.problem, SocialProblem.already);
    expect(ann.outgoing.single.name, 'बॉब');
    await bob.refresh(force: true);
    expect(bob.incoming.single.name, 'Ann');
    ok(await bob.accept(bob.incoming.single));
    await ann.refresh(force: true);
    expect(ann.accepted.single.card.workouts, 1);
    expect(ann.accepted.single.card.km, 12);
    expect(ann.accepted.single.card.streak, isNull);
    expect(bob.accepted.single.card.workouts, 3);

    annNumbers.done = 5;
    await ann.upload(force: true);
    await bob.refresh(force: true);
    expect(bob.accepted.single.card.workouts, 5);
    ok(await ann.setShared('workouts', false));
    await bob.refresh(force: true);
    expect(bob.accepted.single.card.workouts, isNull);
    ok(await ann.setShared('workouts', true));

    final link = ann.accepted.single.link;
    final annRoom = ann.room(link, isGroup: false);
    final bobRoom = bob.room(link, isGroup: false);
    ok(await ann.cheer(annRoom, 'Great work this week'));
    await bob.refresh(force: true);
    expect(bob.unread, 1);
    await bob.openChat(bobRoom);
    expect(bobRoom.messages.single.cheer, isTrue);
    expect(bob.unread, 0);
    final long = 'नमस्ते ' * 90;
    final reply = bob.say(bobRoom, long)!;
    await bobRoom.line;
    expect(reply.state, SendState.sent);
    ann.say(annRoom, 'one');
    ann.say(annRoom, 'two');
    await annRoom.line;
    await ann.openChat(annRoom);
    expect([for (final m in annRoom.messages) m.state], everyElement(SendState.sent));
    expect(annRoom.messages.length, 4);
    expect(annRoom.messages[1].text.length, greaterThan(400));
    ok(await ann.deleteMessage(annRoom, annRoom.messages.last));
    expect((await ann.deleteMessage(annRoom, annRoom.messages[1]))?.problem, SocialProblem.denied);
    await bob.openChat(bobRoom);
    expect(bobRoom.messages.length, 3);
    ann.closeChat(annRoom);
    bob.closeChat(bobRoom);

    final noise = img.Image(width: 640, height: 480);
    for (final p in noise) {
      p.setRgb((p.x * 37 + p.y * 11) % 256, (p.x * 7 + p.y * 53) % 256, (p.x * p.y) % 256);
    }
    final picture = (bytes: img.encodeJpg(noise, quality: 40), ratio: 1.33);
    ok(await ann.post(const PostDraft(kind: PostKind.lift, title: 'Leg day', min: 45, sets: 12, kg: 4200, muscles: ['quads']),
        text: 'पैर का दिन', photo: picture));
    expect((await ann.post(const PostDraft(), text: 'too soon'))?.problem, SocialProblem.denied);
    await bob.refresh(force: true);
    expect((bob.feed.single.title, bob.feed.single.text, bob.newPosts), ('Leg day', 'पैर का दिन', 1));
    bob.shelf = PhotoShelf(() async => throw const FileSystemException('no disk'));
    expect(await bob.photoOf(bob.feed.single), picture.bytes);
    ok(await bob.clap(bob.feed.single));
    await ann.refresh(force: true);
    expect(ann.feed.single.claps, {bob.uid});
    ok(await bob.clap(bob.feed.single));
    await ann.refresh(force: true);
    expect(ann.feed.single.claps, isEmpty);
    expect((await bob.deletePost(bob.feed.single))?.problem, SocialProblem.denied);
    ok(await bob.report(who: ann.uid, reason: 'other', place: bob.feed.single.path, text: 'just a test'));
    final again = ann.feed.single.id;
    ok(await ann.post(const PostDraft(), text: 'sent before', id: again));
    expect((ann.feed.length, ann.feed.single.title), (1, 'Leg day'));
    ok(await ann.deletePost(ann.feed.single));
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    await bob.refresh(force: true);
    expect(bob.feed, isEmpty);
    await ann.upload(force: true);

    ok(await ann.report(who: bob.uid, reason: 'mean', place: 'links/$link', text: 'words'));
    expect((await ann.report(who: bob.uid, reason: 'mean'))?.problem, anyOf(isNull, SocialProblem.denied));

    ok(await ann.createGroup('Morning crew'));
    ok(await bob.joinGroup(ann.groups.single.code));
    expect((await bob.joinGroup(ann.groups.single.code))?.problem, SocialProblem.already);
    final gid = ann.groups.single.id;
    ok(await ann.openGroup(gid));
    expect(ann.group(gid)!.members.length, 2);
    expect(ann.group(gid)!.count, 2);
    final today = DateTime.now();
    final day = DateTime(today.year, today.month, today.day);
    ok(await ann.setChallenge(
        ann.group(gid)!,
        GroupChallenge(
            id: newId(), metric: SocialMetric.workouts, race: false, target: 10, start: day, end: DateTime(day.year, day.month, day.day + 7))));
    expect(ann.group(gid)!.member(ann.uid)!.score, 5);
    ok(await bob.openGroup(gid));
    await bob.upload(force: true);
    ok(await ann.openGroup(gid));
    expect(ann.group(gid)!.member(bob.uid)!.score, 1);
    ok(await ann.renameGroup(ann.group(gid)!, 'Evening crew'));

    final annHall = ann.room(gid, isGroup: true);
    final bobHall = bob.room(gid, isGroup: true);
    bob.say(bobHall, 'hello all');
    await bobHall.line;
    await ann.refresh(force: true);
    expect(ann.unreadGroup(ann.group(gid)!), 1);
    await ann.openChat(annHall);
    expect(annHall.messages.single.text, 'hello all');
    expect(ann.nameOf(annHall.messages.single.from, inside: ann.group(gid)), 'बॉब');
    ann.closeChat(annHall);

    ok(await ann.kick(ann.group(gid)!, bob.uid));
    expect(ann.group(gid)!.count, 1);
    await ann.openChat(annHall);
    expect(annHall.messages, isEmpty);
    ann.closeChat(annHall);
    await bob.refresh(force: true);
    expect(bob.groups, isEmpty);
    ok(await bob.joinGroup(ann.group(gid)!.code));

    ok(await bob.replaceCode());
    ok(await bob.setCard(as: 'Bobby', tone: 1));
    await ann.refresh(force: true);
    expect(ann.accepted.single.name, 'Bobby');

    ok(await bob.block(ann.uid, 'Ann'));
    expect(bob.accepted, isEmpty);
    await settle();
    await ann.refresh(force: true);
    expect(ann.accepted, isEmpty);
    expect((await ann.ask(bob.code))?.problem, SocialProblem.denied);
    ok(await bob.unblock(ann.uid));
    ok(await ann.ask(bob.code));
    await bob.refresh(force: true);
    ok(await bob.accept(bob.incoming.single));
    await ann.refresh(force: true);
    await ann.openChat(ann.room(link, isGroup: false));
    expect(ann.room(link, isGroup: false).messages, isEmpty);
    ok(await ann.cheer(ann.room(link, isGroup: false), 'Back again'));

    ok(await ann.deleteAccount());
    expect(ann.joined, isFalse);
    await bob.refresh(force: true);
    expect(bob.accepted, isEmpty);
    expect(bob.groups.single.owner, bob.uid);
    expect(bob.groups.single.count, 1);
    expect((await bob.ask('AAAA-AAAA'))?.problem, SocialProblem.badCode);

    ok(await ann.join(as: 'Ann', color: 1, share: all));
    expect(ann.uid, isNot(oldAnn));
    expect(ann.friends, isEmpty);
    ok(await bob.closeGroup(bob.groups.single));
    ok(await bob.deleteAccount());
    ok(await ann.deleteAccount());

    final left = await http.get(
        Uri.parse('http://127.0.0.1:$_storePort/v1/projects/demo-stridelift/databases/(default)/documents/users'),
        headers: {'Authorization': 'Bearer owner'});
    expect(left.body, isNot(contains(oldAnn)));
    await Future<void>.delayed(const Duration(seconds: 1));
  }, skip: ready ? false : 'needs the Firebase emulators, see docs/FRIENDS_SETUP.md', timeout: const Timeout(Duration(minutes: 2)));

  test('someone who deletes a group and a friendship by hand cannot stop you from leaving', () async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    final run = DateTime.now().microsecondsSinceEpoch;
    final ann = _person('mean$run', _Numbers());
    final bob = _person('calm$run', _Numbers());
    final base = 'http://127.0.0.1:$_storePort/v1/projects/demo-stridelift/databases/(default)/documents';
    const god = {'Authorization': 'Bearer owner'};
    void ok(SocialError? e) => expect(e, isNull);

    ok(await ann.join(as: 'Ann', color: 1, share: {...kSocialShares}));
    ok(await bob.join(as: 'Bob', color: 1, share: {...kSocialShares}));
    await ann.refresh(force: true);
    await bob.refresh(force: true);
    ok(await ann.ask(bob.code));
    await bob.refresh(force: true);
    ok(await bob.accept(bob.incoming.single));
    ok(await ann.createGroup('Trap'));
    final g = ann.groups.single;
    ok(await bob.joinGroup(g.code));
    final link = bob.accepted.single.link;
    ok(await bob.cheer(bob.room(link, isGroup: false), 'private words'));
    ok(await bob.cheer(bob.room(g.id, isGroup: true), 'group words'));
    for (final path in ['groups/${g.id}', 'gcodes/${g.code}', 'links/$link']) {
      expect((await http.delete(Uri.parse('$base/$path'), headers: god)).statusCode, 200);
    }
    ok(await bob.deleteAccount());
    for (final path in ['groups/${g.id}/members', 'groups/${g.id}/messages', 'links/$link/messages']) {
      final left = await http.get(Uri.parse('$base/$path'), headers: god);
      expect(left.body, isNot(contains(path == 'groups/${g.id}/members' ? 'Bob' : 'words')));
    }
    await Future<void>.delayed(const Duration(seconds: 1));
  }, skip: ready ? false : 'needs the Firebase emulators, see docs/FRIENDS_SETUP.md', timeout: const Timeout(Duration(minutes: 1)));
}
