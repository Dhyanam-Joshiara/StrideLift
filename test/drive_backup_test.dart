import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/services/auto_backup.dart';
import 'package:gymmane/services/backup_zip.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/onboarding_screen.dart';
import 'package:gymmane/services/drive_backup.dart';
import 'package:gymmane/services/drive_client.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/drive_backup_sheet.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Keys implements DriveKeys {
  String? next = 'k1';
  final dropped = <String>[];
  final asked = <(bool, String?)>[];

  @override
  Future<String?> token({required bool ask, String? email}) async {
    asked.add((ask, email));
    return next;
  }

  @override
  Future<void> drop(String token) async {
    dropped.add(token);
    if (next != null) next = 'k${dropped.length + 1}';
  }
}

class _Drive {
  final files = <String, (String, DateTime, Uint8List)>{};
  final waiting = <String, String>{};
  int count = 0;
  int status = 200;
  String reason = '';
  bool offline = false;
  Set<String>? goodKeys;
  DateTime now = DateTime.utc(2026, 1, 1);

  void put(String name, Uint8List bytes) {
    now = now.add(const Duration(hours: 1));
    files['f${++count}'] = (name, now, bytes);
  }

  Future<http.Response> call(http.Request r) async {
    if (offline) throw http.ClientException('no route');
    final key = r.headers['Authorization']?.replaceFirst('Bearer ', '');
    if (goodKeys != null && !goodKeys!.contains(key)) return http.Response('{}', 401);
    if (status != 200) {
      return http.Response(jsonEncode({'error': {'errors': [{'reason': reason}]}}), status);
    }
    final path = r.url.path;
    http.Response json(Object body) => http.Response(jsonEncode(body), 200);
    if (path == '/drive/v3/about') return json({'user': {'emailAddress': 'me@example.com'}});
    if (path == '/upload/drive/v3/files') {
      final meta = jsonDecode(r.body) as Map;
      expect(meta['parents'], ['appDataFolder']);
      waiting['u${++count}'] = meta['name'] as String;
      return http.Response('', 200, headers: {'location': 'https://www.googleapis.com/put/u$count'});
    }
    if (path.startsWith('/put/')) {
      put(waiting.remove(path.split('/').last)!, r.bodyBytes);
      return json({'id': 'f$count'});
    }
    if (path == '/drive/v3/files') {
      expect(r.url.queryParameters['spaces'], 'appDataFolder');
      return json({
        'files': [
          for (final e in files.entries)
            {'id': e.key, 'name': e.value.$1, 'createdTime': e.value.$2.toIso8601String(), 'size': '${e.value.$3.length}'},
        ],
      });
    }
    final id = path.split('/').last;
    if (r.method == 'DELETE') {
      files.remove(id);
      return http.Response('', 204);
    }
    return http.Response.bytes(files[id]!.$3, 200);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tmp;
  late _Drive drive;
  late _Keys keys;
  late DriveBackup b;

  DriveBackup make() => DriveBackup.withKeys(keys,
      client: DriveClient(
          token: () => keys.token(ask: false), dropToken: keys.drop, client: MockClient(drive.call)));

  setUpAll(initializeDateFormatting);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    tmp = await Directory.systemTemp.createTemp('drive_media');
    MediaStore.directory = tmp.path;
    fit.resetAllData();
    AutoBackup.instance.device = 'abcdef';
    drive = _Drive();
    keys = _Keys();
    b = make();
  });

  tearDown(() async {
    MediaStore.directory = null;
    if (tmp.existsSync()) await tmp.delete(recursive: true);
  });

  void record([int minutes = 480]) => fit.saveSleep(
      bed: DateTime(2026, 1, 5).subtract(const Duration(hours: 1)),
      wake: DateTime(2026, 1, 4, 23).add(Duration(minutes: minutes)),
      quality: 4);

  test('connecting remembers the account and survives a restart', () async {
    expect(await b.connect(), isTrue);
    expect((b.connected, b.email), (true, 'me@example.com'));
    final again = make()..load();
    expect((again.connected, again.email, again.daily), (true, 'me@example.com', true));
  });

  test('the account of Friends is asked for, and kept for every later copy', () async {
    final own = DriveBackup.withKeys(keys);
    own.client = DriveClient(
        token: () => keys.token(ask: false, email: own.email.isEmpty ? null : own.email),
        dropToken: keys.drop,
        client: MockClient(drive.call));
    expect(await own.connect(account: 'asha@example.com'), isTrue);
    expect(keys.asked.first, (true, 'asha@example.com'));
    expect(keys.asked.skip(1), everyElement((false, 'asha@example.com')));
  });

  testWidgets('the first start asks for the Google account last, and "no" is fine', (tester) async {
    tester.view.physicalSize = const Size(640, 1280);
    tester.view.devicePixelRatio = 2;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final before = DriveBackup.instance;
    addTearDown(() => DriveBackup.instance = before);
    DriveBackup.instance = b;
    fit.onboarded = false;
    Store.instance.setNote('onboarding', jsonEncode({'at': 8, 'name': 'Asha'}));
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const OnboardingScreen()));
    Future<void> settle() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
    }

    await settle();
    expect(find.text(t.onbSafeTitle), findsOneWidget);
    keys.next = null;
    await tester.runAsync(() async {
      await tester.tap(find.text(t.onbSafeGo));
      await Future<void>.delayed(const Duration(milliseconds: 50));
    });
    await settle();
    expect((b.connected, fit.onboarded), (false, false));
    expect(find.text(t.onbSafeGo), findsOneWidget);
    keys.next = 'k1';
    await tester.runAsync(() async {
      await tester.tap(find.text(t.onbSafeGo));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await settle();
    expect(b.connected, isTrue);
    expect(find.text(t.onbSafeOn), findsOneWidget);
    expect(find.text(b.email), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.byType(GoButton).last);
    await settle();
    expect((fit.onboarded, fit.profile.name), (true, 'Asha'));
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  test('saying no to Google leaves it disconnected', () async {
    keys.next = null;
    expect(await b.connect(), isFalse);
    expect(b.connected, isFalse);
    expect(b.problem!.problem, DriveProblem.signedOut);
  });

  test('an empty app never uploads over real backups', () async {
    await b.connect();
    expect(b.due(), isFalse);
    expect(await b.run(force: true), isFalse);
    expect(drive.files, isEmpty);
  });

  test('a backup uploads once and restores everything', () async {
    await b.connect();
    record();
    expect(b.due(), isTrue);
    expect(await b.run(), isTrue);
    expect(drive.files, hasLength(1));
    expect(isValidBackupZip(drive.files.values.single.$3), isTrue);
    expect(b.due(), isFalse);
    expect(await b.run(), isTrue);
    expect(drive.files, hasLength(1), reason: 'nothing changed, nothing uploaded');

    fit.resetAllData();
    expect(fit.sleepLog, isEmpty);
    await b.refresh();
    expect(await b.restore(b.files!.single), isTrue);
    expect(fit.sleepLog.single.minutes, 480);
  });

  test('only old copies from this phone are pruned', () async {
    await b.connect();
    drive.put('gymmane-auto-zzzzzz-2025-01-01-100000.zip', Uint8List(3));
    for (var i = 0; i < DriveBackup.keep + 3; i++) {
      record(400 + i);
      expect(await b.run(force: true), isTrue);
    }
    final names = drive.files.values.map((f) => f.$1);
    expect(names.where((n) => n.contains('abcdef')), hasLength(DriveBackup.keep));
    expect(names.where((n) => n.contains('zzzzzz')), hasLength(1));
    expect(b.files, hasLength(DriveBackup.keep + 1));
  });

  test('an expired key is swapped once and the upload goes through', () async {
    await b.connect();
    record();
    drive.goodKeys = {'k2'};
    expect(await b.run(), isTrue);
    expect(keys.dropped, ['k1']);
    drive.goodKeys = {};
    expect(await b.run(force: true), isFalse);
    expect(b.problem!.problem, DriveProblem.signedOut);
  });

  test('failures say what went wrong and stay due', () async {
    await b.connect();
    record();
    drive.offline = true;
    expect(await b.run(), isFalse);
    expect(b.problem!.problem, DriveProblem.offline);
    drive.offline = false;
    for (final (status, reason, problem) in [
      (403, 'storageQuotaExceeded', DriveProblem.full),
      (403, 'accessNotConfigured', DriveProblem.blocked),
      (403, 'userRateLimitExceeded', DriveProblem.failed),
      (500, 'backendError', DriveProblem.failed),
    ]) {
      drive
        ..status = status
        ..reason = reason;
      expect(await b.run(), isFalse);
      expect(b.problem!.problem, problem, reason: reason);
      expect(b.lastAt, isNull);
      expect(b.due(), isTrue);
    }
  });

  test('a damaged copy never touches local data', () async {
    await b.connect();
    record();
    drive.put('gymmane-auto-zzzzzz-2025-01-01-100000.zip', Uint8List.fromList([1, 2, 3]));
    await b.refresh();
    expect(await b.restore(b.files!.single), isFalse);
    expect(fit.sleepLog, hasLength(1));
  });

  for (final (size, scale) in [(const Size(320, 568), 1.0), (const Size(393, 852), 1.3)]) {
    testWidgets('the sheet fits ${size.width} at $scale', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        builder: (c, child) =>
            MediaQuery(data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)), child: child!),
        home: Scaffold(
            body: Builder(
                builder: (c) => TextButton(onPressed: () => showDriveBackupSheet(c, backup: b), child: const Text('go')))),
      ));
      await tester.tap(find.text('go'));
      await tester.pumpAndSettle();
      expect(find.text('Connect Google Drive'), findsOneWidget);
      expect(tester.takeException(), isNull);
      for (var i = 0; i < 9; i++) {
        drive.put('gymmane-auto-zzzzzz-2025-01-0${i + 1}-100000.zip', Uint8List(2000));
      }
      await tester.tap(find.text('Connect Google Drive'));
      await tester.pumpAndSettle();
      expect(find.text('me@example.com'), findsOneWidget);
      expect(find.text('Restore'), findsNWidgets(9));
      expect(tester.takeException(), isNull);
    });
  }
}
