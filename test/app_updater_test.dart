import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/brand.dart';
import 'package:gymmane/services/app_updater.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/update_sheet.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const repo = 'https://github.com/someone/app';
  const channel = MethodChannel('gymmane/update');
  final apk = List<int>.generate(50000, (i) => i % 251);
  late Directory dir;
  late List<MethodCall> calls;
  late bool allowed;
  late bool store;
  late int status;
  late Object release;
  late List<int> served;
  late List<Uri> asked;
  late List<Uri> files;
  Object? file;

  Map<String, Object?> make(String tag, {String? url, String? digest, Map<String, Object?> more = const {}}) => {
        'tag_name': tag,
        'body': '## New\r\n- **Faster** runs\n* Fixes',
        'assets': [
          {'name': 'StrideLift-armeabi-v7a.apk', 'size': 1, 'digest': 'sha256:${'0' * 64}', 'browser_download_url': '$repo/releases/download/$tag/a'},
          {
            'name': 'StrideLift-arm64-v8a.apk',
            'size': apk.length,
            'digest': digest ?? 'sha256:${sha256.convert(apk)}',
            'browser_download_url': url ?? '$repo/releases/download/$tag/StrideLift-arm64-v8a.apk',
          },
        ],
        ...more,
      };

  Future<AppUpdater> updater() async {
    final u = AppUpdater(
      repo: repo,
      installed: '1.3.0',
      folder: () async => Directory('${dir.path}/updates'),
      client: MockClient.streaming((r, _) async {
        if (r.url.path.endsWith('/latest/download/$kUpdateFile')) {
          files.add(r.url);
          return file == null || status != 200
              ? http.StreamedResponse(const Stream.empty(), 404)
              : http.StreamedResponse(Stream.value(utf8.encode(jsonEncode(file))), 200);
        }
        asked.add(r.url);
        if (status != 200) return http.StreamedResponse(const Stream.empty(), status);
        if (r.url.host == 'api.github.com') {
          return http.StreamedResponse(Stream.value(utf8.encode(jsonEncode(release))), 200);
        }
        return http.StreamedResponse(
            Stream.fromIterable([for (var i = 0; i < served.length; i += 9000) served.sublist(i, (i + 9000).clamp(0, served.length))]), 200);
      }),
    );
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await u.init();
    debugDefaultTargetPlatformOverride = null;
    return u;
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    Store.instance.setNote('appUpdate', '');
    dir = await Directory.systemTemp.createTemp('update');
    calls = [];
    asked = [];
    files = [];
    file = null;
    allowed = true;
    store = false;
    status = 200;
    release = make('v1.4.0');
    served = apk;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (c) async {
      calls.add(c);
      return switch (c.method) {
        'info' => {'abi': 'arm64-v8a', 'store': store},
        'allowed' => allowed,
        _ => true,
      };
    });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
    if (dir.existsSync()) await dir.delete(recursive: true);
  });

  test('versions compare as numbers', () {
    expect(isNewer('1.10.0', '1.9.9'), isTrue);
    expect(isNewer('2.0.0', '1.99.99'), isTrue);
    expect(isNewer('1.3.0', '1.3.0'), isFalse);
    expect(isNewer('1.2.9', '1.3.0'), isFalse);
  });

  test('the version in the app and in pubspec are the same', () {
    expect(File('pubspec.yaml').readAsStringSync(), contains('version: $kAppVersion+'));
  });

  test('a new release is found, downloaded, checked and handed to the installer', () async {
    final u = await updater();
    await u.check();
    expect(asked.single.toString(), 'https://api.github.com/repos/someone/app/releases/latest');
    expect((u.stage, u.update!.version, u.offer), (UpdateStage.available, '1.4.0', true));
    expect(u.update!.notes, 'New\n• Faster runs\n• Fixes');
    await u.start();
    expect((u.stage, u.problem), (UpdateStage.ready, null));
    final path = (calls.last.arguments as Map)['path'] as String;
    expect(calls.last.method, 'install');
    expect(File(path).readAsBytesSync(), apk);
    final before = asked.length;
    u.stage = UpdateStage.available;
    await u.start();
    expect(asked.length, before, reason: 'a good file is not downloaded twice');
  });

  test('no release, the same one or an old one means up to date', () async {
    final u = await updater();
    for (final r in ['v1.3.0', 'v1.2.0']) {
      release = make(r);
      await u.check();
      expect((u.stage, u.update), (UpdateStage.current, null));
    }
    status = 404;
    await u.check();
    expect(u.stage, UpdateStage.current);
  });

  test('releases that cannot be trusted are ignored', () async {
    final u = await updater();
    for (final bad in [
      make('v1.4.0', url: 'https://evil.example/app.apk'),
      make('v1.4.0', url: '$repo-other/releases/download/v1.4.0/x.apk'),
      make('v1.4.0', digest: ''),
      make('v1.4.0', more: {'prerelease': true}),
      make('v1.4.0', more: {'assets': []}),
      make('latest'),
      ['nonsense'],
    ]) {
      release = bad;
      await u.check();
      expect(u.update, isNull, reason: '$bad');
    }
  });

  test('a changed or cut file is deleted and never installed', () async {
    final u = await updater();
    for (final bad in [apk.sublist(0, 40000), [...apk]..[7] = 1, [...apk, 1]]) {
      served = bad;
      await u.check();
      await u.start();
      expect((u.stage, u.problem), (UpdateStage.failed, UpdateProblem.damaged));
      expect(Directory('${dir.path}/updates').existsSync(), isFalse);
    }
    expect(calls.map((c) => c.method), isNot(contains('install')));
  });

  test('offline says so when asked, and stays quiet on its own', () async {
    final u = await updater();
    status = 500;
    await u.check(quiet: true);
    expect((u.stage, u.problem), (UpdateStage.idle, null));
    await u.check();
    expect((u.stage, u.problem), (UpdateStage.failed, UpdateProblem.offline));
  });

  test('it waits for permission, then continues when the user comes back', () async {
    allowed = false;
    final u = await updater();
    await u.check();
    await u.start();
    expect((u.stage, u.problem, calls.last.method), (UpdateStage.ready, UpdateProblem.blocked, 'allow'));
    await u.onBack();
    expect(calls.map((c) => c.method), isNot(contains('install')));
    await u.install();
    allowed = true;
    await u.onBack();
    expect(calls.last.method, 'install');
  });

  test('it asks at most every ten minutes, remembers a skipped version, and can be switched off', () async {
    var u = await updater();
    await u.checkIfDue();
    await u.checkIfDue();
    expect(asked, hasLength(1));
    u.skip();
    expect(u.offer, isFalse);
    u = await updater();
    await u.checkIfDue();
    expect(asked, hasLength(1), reason: 'the last check survives a restart');
    await u.check(quiet: true);
    expect(u.offer, isFalse);
    await u.check();
    expect(u.offer, isTrue, reason: 'asking by hand shows it again');
    u.setAutomatic(false);
    expect((await updater()).automatic, isFalse);
  });

  test('the small file in the release is enough, GitHub is only asked without it', () async {
    file = make('v1.4.0');
    status = 200;
    final u = await updater();
    await u.checkIfDue();
    expect((files.length, asked.length, u.popDue), (1, 0, true));
    expect(u.update!.version, '1.4.0');
    file = {'tag_name': 'v9.0.0', 'assets': <Object>[]};
    await u.check(quiet: true);
    expect((asked.length, u.update!.version), (1, '1.4.0'));
  });

  test('later means tomorrow, until it is updated', () async {
    final u = await updater();
    var now = DateTime(2026, 5, 4, 9);
    u.clock = () => now;
    await u.check(quiet: true);
    u.markOffered();
    now = now.add(const Duration(hours: 11));
    expect(u.popDue, isFalse);
    now = now.add(const Duration(hours: 2));
    expect(u.popDue, isTrue);
    u.markOffered();
    expect(u.popDue, isFalse);
  });

  testWidgets('a failed check is tried again on its own', (tester) async {
    status = 403;
    final u = await updater();
    await u.checkIfDue();
    expect((asked.length, u.popDue, u.stage), (1, false, UpdateStage.idle));
    status = 200;
    await tester.pump(const Duration(seconds: 21));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pump();
    expect((asked.length, u.popDue), (2, true));
  });

  test('it pops up once per version and remembers that', () async {
    var u = await updater();
    await u.checkIfDue();
    expect(u.popDue, isTrue);
    u.markOffered();
    expect((u.popDue, u.offer), (false, true));
    u = await updater();
    await u.checkIfDue();
    expect((u.popDue, u.offer), (false, true), reason: 'the card stays after a restart');
    release = make('v1.5.0');
    await u.check(quiet: true);
    expect(u.popDue, isTrue);
    u.setAutomatic(false);
    expect(u.popDue, isFalse);
    u.setAutomatic(true);
    u.skip();
    expect((u.popDue, u.offer), (false, false));
  });

  test('a check asked by hand counts as seen', () async {
    final u = await updater();
    await u.check();
    expect((u.offer, u.popDue), (true, false));
  });

  test('a check over ten minutes old is repeated, a newer one is not', () async {
    release = make('v1.3.0');
    void at(Duration ago) => Store.instance.setNote(
        'appUpdate', jsonEncode({'at': DateTime.now().subtract(ago).millisecondsSinceEpoch}));
    at(const Duration(minutes: 8));
    await (await updater()).checkIfDue();
    expect(asked, isEmpty);
    at(const Duration(minutes: 12));
    await (await updater()).checkIfDue();
    expect(asked, hasLength(1));
  });

  test('a file already downloaded is ready to install after a restart', () async {
    var u = await updater();
    await u.check(quiet: true);
    await u.start();
    u = await updater();
    await u.checkIfDue();
    expect((u.stage, u.popDue), (UpdateStage.ready, true));
    calls.clear();
    await u.install();
    expect(calls.last.method, 'install');
  });

  test('an install from the Play Store never updates itself', () async {
    store = true;
    final u = await updater();
    await u.check();
    expect((u.supported, asked.length), (false, 0));
  });

  for (final (width, scale) in [(320.0, 1.0), (360.0, 1.3)]) {
    testWidgets('card and sheet fit at $width x$scale', (tester) async {
      tester.view
        ..physicalSize = Size(width, 700)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      final u = AppUpdater(repo: repo, installed: '1.3.0')
        ..supported = true
        ..stage = UpdateStage.available
        ..update = AppUpdate(
            version: '1.4.0', notes: '• One\n• Two', url: Uri.parse(repo), bytes: 73 * 1024 * 1024, sha256: '');
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(body: ListView(children: [UpdateCard(updater: u), UpdateSettings(updater: u)])),
      ));
      await tester.tap(find.text('Version 1.4.0 is ready').first);
      await tester.pumpAndSettle();
      expect(find.text('You have 1.3.0 · 73 MB'), findsOneWidget);
      expect(tester.takeException(), isNull);
      u
        ..stage = UpdateStage.downloading
        ..progress = 0.42
        ..setAutomatic(true);
      await tester.pump();
      expect(find.text('Downloading, 42%'), findsWidgets);
      u
        ..stage = UpdateStage.failed
        ..problem = UpdateProblem.noFile
        ..setAutomatic(true);
      await tester.pump();
      expect(tester.takeException(), isNull);
      u
        ..stage = UpdateStage.available
        ..setAutomatic(true);
      await tester.pump();
      await tester.tap(find.textContaining(RegExp(r'^later$', caseSensitive: false)));
      await tester.pumpAndSettle();
      expect((u.offer, u.popDue), (true, false), reason: 'later keeps the card');
      expect(find.text('Version 1.4.0 is ready'), findsWidgets);
      await tester.tap(find.bySemanticsLabel('Hide this card'));
      await tester.pumpAndSettle();
      expect(u.offer, isFalse);
    });
  }
}
