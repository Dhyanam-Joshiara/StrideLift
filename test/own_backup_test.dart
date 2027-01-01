import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/fast_day.dart';
import 'package:gymmane/models/backup_rules.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/onboarding_screen.dart';
import 'package:gymmane/screens/welcome_back_screen.dart';
import 'package:gymmane/services/auto_backup.dart';
import 'package:gymmane/services/backup_zip.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/services/own_backup.dart';
import 'package:gymmane/services/own_backup_pack.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/motivation_cards.dart';
import 'package:gymmane/widgets/own_backup_sheet.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

class FakePhone {
  final files = <String, Uint8List>{};
  final calls = <String>[];
  int sdk = 34;
  bool granted = true;
  bool sayYes = true;
  bool full = false;
  String? picked;

  Future<Object?> call(MethodCall c) async {
    calls.add(c.method);
    final a = (c.arguments as Map?) ?? const {};
    switch (c.method) {
      case 'state':
        return {'sdk': sdk, 'granted': sdk >= 29 || granted};
      case 'ask':
        return granted = sayYes;
      case 'pick':
        return picked;
      case 'list':
        return [for (final e in files.entries) {'name': e.key, 'size': e.value.length}];
      case 'write':
        if (full) return false;
        files[a['name'] as String] = File(a['path'] as String).readAsBytesSync();
        return true;
      case 'read':
        final bytes = files[a['name']];
        if (bytes == null) return false;
        File(a['path'] as String).writeAsBytesSync(bytes);
        return true;
      case 'delete':
        return files.remove(a['name']) != null;
    }
    return null;
  }

  List<String> get data => [for (final n in files.keys) if (!n.startsWith(kPhotoPrefix)) n]..sort();
  List<String> get photos => [for (final n in files.keys) if (n.startsWith(kPhotoPrefix)) n]..sort();
}

final everything = <String, Object?>{
  'profile': {
    'name': 'Asha', 'sex': 'female', 'age': 34, 'born': 1992, 'bday': '1992-04-05', 'h': 163.0, 'w': 61.5, 'act': 1.7,
    'goal': 5, 'photo': 'AAAA', 'handle': 'asha', 'badge': 'gold', 'banner': 'BBBB', 'since': '2024-02-03T00:00:00.000',
  },
  'flow': {'w': false, 'c': false, 'ws': 2, 'cs': 1, 'wa': true, 'ca': true, 'at': '2026-05-01T17:00:00.000'},
  'dark': false, 'theme': 'light', 'units': 'lb', 'lengthUnits': 'cm', 'language': 'en', 'rest': 75, 'miniRest': 25,
  'changeRest': 40, 'sideRest': 10, 'bg': 'grid', 'heatTone': 'green', 'exPins': ['EIeI8Vf'], 'bgDim': 0.4,
  'homeLayout': kHomeLayout, 'bodyKnown': true, 'showFocus': false, 'showRecs': true, 'friendsCard': false, 'showWeek': true,
  'showRoutineRow': true, 'customGear': ['Sled'], 'levelHints': false, 'toastSound': false, 'restGlow': true,
  'festive': true, 'librePodsHrm': true, 'streakGoal': true, 'streakKind': 'days',
  'restPasses': [['2026-01-05T00:00:00.000', 2]], 'weekSeen': '2026-06-08', 'challenges': {'gold': ['2026-01']},
  'autoProgress': 'weight', 'heatLabels': false, 'hideShots': true, 'weekStart': 7, 'dayCutoff': 3, 'autoAdvance': false,
  'autoHold': true, 'keepAwake': false, 'wearHeart': false, 'strapId': 'AA:BB', 'strapName': 'Strap', 'blur': false,
  'textSize': 'large', 'calm': true, 'fine': true, 'hz': false, 'miniBody': false, 'figure': 'female', 'checkIn': false, 'typeNum': true,
  'ai': false, 'routes': false, 'wGlass': true, 'wOpacity': 60, 'mTune': false, 'voice': true, 'voiceLang': 'hi',
  'nfc': true, 'deload': 6, 'deloadFrom': '2026-05-01T00:00:00.000', 'lowEndAsked': true, 'countdown': false,
  'gamify': false, 'pass': false, 'rpe': true, 'effort': 'rir', 'stepKg': 1.25, 'stepLb': 2.5, 'demo': 'small',
  'demoLoop': 'once', 'layout': 'list', 'heatRange': 'year', 'alarmStyle': 'vibrate', 'noSuggest': ['EIeI8Vf'],
  'archived': ['3d7wHyd'], 'levelStay': ['a'], 'levelSeen': {'a': 2}, 'levelShown': {'a': [1, 2]},
  'goals': {'EIeI8Vf': {'t': 100.0, 'd': 1800000000000}}, 'muscleGoal': 15, 'recoverySpeed': 2, 'routeStyle': 1,
  'routeColor': 4280000000, 'mapOn': true, 'mapServer': 'https://tiles.example/{z}/{x}/{y}.png', 'muscleGoals': {'chest': 18}, 'barKg': {'EIeI8Vf': 15.0},
  'stacks': {'EIeI8Vf': [5.0, 10.0]}, 'plateBar': 10.0, 'bars': {'plates': true, 'asked': ['EIeI8Vf'], 'quiet': '2026-05-01T00:00:00.000'},
  'marks': {'EIeI8Vf': {'1': 1200}}, 'exMode': {'3d7wHyd': 'time'},
  'exSecondary': {'EIeI8Vf': ['triceps']}, 'trainAt': 1100, 'trainSmart': true,
  'motivation': {'on': true, 'every': 'twice', 'at': 600, 'topics': ['food'], 'line': false, 'asked': true},
  'training': {'min': 60, 'hints': false, 'idle': 30, 'trained': 'bit', 'weightHints': false, 'suggestedFirst': true}, 'trainAgain': 60, 'onboarded': true,
  'favorites': {'EIeI8Vf': true},
  'notes': [{'id': 'n1', 'x': '', 'd': '2026-05-01T00:00:00.000', 'k': 0, 't': 'Hello', 'c': '2026-05-01T10:00:00.000'}],
  'noteFolders': [{'id': 'f1', 'n': 'Gym', 'k': 2}],
  'places': [{'id': 'p1', 'n': 'Home', 'e': ['Dumbbell'], 'p': {'5.0': 2}, 'b': 10.0}], 'place': 'p1',
  'machines': [{'id': 'm1', 'n': 'Tall tower', 'e': 'Cable', 'pl': 'p1', 'pu': 1}], 'usualPulleys': {'EIeI8Vf': 0},
  'passes': [{'id': 'g1', 'n': 'My gym', 'c': '12345', 'm': '77'}], 'lastPass': 'g1', 'quickPass': 'g1',
  'checkins': ['2026-05-01'], 'daysOff': {'2026-05-02': 'ill'},
  'routines': [{'id': 'r1', 'n': 'Push', 'ex': ['EIeI8Vf']}], 'weeklyPlan': {'1': 'r1'}, 'planExtras': {'2': ['r1']},
  'multiPlan': true, 'savedPlans': [{'id': 's1', 'n': 'Old', 'w': {'3': 'r1'}}], 'planId': '', 'rotation': true,
  'rotationIds': ['r1'], 'rotationNext': 'r1', 'rotationRest': '2026-05-04', 'planMoves': {'2026-05-05': ['r1']},
  'custom': [{'id': 'custom-1', 'n': 'Mine', 'p': 'chest', 'e': 'Other', 'd': 'Beginner'}],
  'exRest': {'EIeI8Vf': 120}, 'exUnits': {'EIeI8Vf': 'lb'}, 'exDist': {'outdoor-run': 'mi'}, 'collapsedGroups': ['PPL'],
  'groupNames': ['PPL'], 'progress': {'EIeI8Vf': 2.5}, 'holdStep': {'plank-hold': 5}, 'repHold': {'EIeI8Vf': 3},
  'warmupRamp': [[50, 8]], 'warmup': ['EIeI8Vf'], 'repsOnly': ['a'], 'repsOnlyOff': ['b'], 'eachSide': ['c'],
  'eachSideOff': ['d'], 'keepCounting': ['e'], 'pairOn': ['f'], 'assisted': ['g'], 'assistedOff': ['h'], 'bodyOn': ['i'],
  'bodyOff': ['j'], 'bodyShare': {'i': 60},
  'sessions': [{'d': '2026-05-01T18:00:00.000', 'dur': 1800, 'ex': [{'id': 'EIeI8Vf', 'n': 'Bench', 'p': 'chest', 's': [{'r': 8, 'w': 40.0, 'pt': [{'r': 4, 'w': 30.0}]}]}], 'n': 'Push', 'wu': [4, 160], 'cd': [3, 150]}],
  'bodyweight': [{'d': '2026-05-01T08:00:00.000', 'kg': 61.5, 'n': 'ok'}],
  'measures': [{'d': '2026-05-01T08:00:00.000', 'k': 'waist', 'v': 70.0}], 'measureEvery': 14,
  'awards': {'first': '2026-05-01T18:00:00.000'}, 'awardsSeen': ['first'], 'partyDay': '2026-05-01T00:00:00.000',
  'photoEvery': 14, 'bodyTl': true,
  'nutrition': {
    'foods': [{'id': 'x1', 'n': 'Dal', 'm': {'k': 100.0}}],
    'log': [
      {'id': 'e1', 'at': '2026-05-01T08:00:00.000', 'ml': 'breakfast', 'n': 'Dal', 'm': {'k': 100.0}},
      {'id': 'e2', 'at': '2026-05-01T08:00:00.000', 'ml': 'breakfast', 'n': 'Rice', 'm': {'k': 100.0}},
      {'id': 'e3', 'at': '2026-05-01T13:00:00.000', 'ml': 'lunch', 'n': 'Rice', 'm': {'k': 100.0}},
    ],
  },
  'energyPlan': {'hidden': true}, 'steps': {'on': true, 'goal': 9000}, 'recovery': {'off': true, 'hg': 12},
  'wellness': {'goal': 450, 'tags': ['Tea'], 'moodTags': ['own:Cricket'], 'calm': '2026-05-01'},
  'lifestyle': {'on': ['alcohol'], 'log': {'alcohol': {'2026-05-01': 1.5, '2026-05-02': 0}, 'weed': {'2026-05-01': true}}, 'aims': {'cigarettes': ['most', 5]}, 'home': false},
  'care': {'water': true, 'bed': true, 'bedAt': 1320, 'okKg': 60.0},
  'split': {'id': 'custom', 'w': {'2': {'m': ['chest']}}}, 'runPlan': {'id': 'plan', 'p': [[0, 300, 0, 0]], 'walk': true},
  'running': {'shoes': [{'id': 's1', 'n': 'Blue', 'u': ['road'], 'm': true}]}, 'health': {'w': true, 'hr': true, 'slOff': true},
  'reportsOff': ['monthly'], 'parts': {'share': true, 'off': true, 'two': {'chestUpper': '2027-01-30'}},
  'soreness': {'a': [{'m': 'chest', 'at': '2026-05-02T09:00:00.000', 'v': 'sore', 'k': 1.2}], 'remind': true},
  'evening': {'remind': true, 'at': 1200, 'done': '2026-05-02'},
  'goalDates': {'lift': false, 'race': false, 'rival': 'best', 'run': {'k': 5.0, 's': 1740}, 'offerOff': '2026-05-02T00:00:00.000'},
  'cycle': {'on': true, 'quiet': true, 'len': 29, 'per': 4, 'life': [{'d': '2026-03-01', 'v': 'copper'}], 'periods': [{'d': '2026-04-01', 'e': '2026-04-05'}], 'days': [{'d': '2026-04-01', 'f': 2, 's': ['cramps'], 'n': 'x'}]},
  'fastDays': {'days': {'2026-05-04': 'meal', '2026-05-13': 'no'}, 'kept': {'2026-04-27': 'meal'}, 'till': fastKey(_dayBefore(DateTime.now().subtract(const Duration(hours: 3)))), 'week': {'1': 'meal'}, 'eka': true, 'ekaKind': 'fruit', 'later': true, 'moved': {'2026-07-10': 1}, 'spans': [{'id': 's1', 'from': '2026-10-11', 'to': '2026-10-20', 'kind': 'vrat'}], 'told': true, 'okFoods': {'a:potato': true}},
  'play': {'bend': ['2026-05-03'], 'levels': false, 'home': false, 'hides': 2, 'gift': 40, 'told': 3, 'since': '2026-05-01'},
  'circuits': [{'id': 'c1', 'n': 'Core', 's': [{'e': 'EIeI8Vf', 'w': 30, 'r': 10}], 'rn': 3, 'rr': 60}],
};

const deviceOnly = {'alarmSound', 'alarmSoundName', 'alarmAskedAt', 'recoveryLive', 'media', 'shots', 'moments', 'homeOrder', 'plate'};

DateTime _dayBefore(DateTime t) => DateTime(t.year, t.month, t.day - 1);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final png = Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 1, 2, 3, 4]);
  late Directory tmp;
  late FakePhone phone;
  late DateTime now;
  late OwnBackup b;

  OwnBackup make() => OwnBackup(
      testing: true, now: () => now, home: () async => '${tmp.path}/home', temp: () async => '${tmp.path}/temp');

  setUpAll(initializeDateFormatting);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    tmp = await Directory.systemTemp.createTemp('own_backup');
    for (final d in ['home', 'temp', 'media']) {
      Directory('${tmp.path}/$d').createSync();
    }
    MediaStore.directory = '${tmp.path}/media';
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    phone = FakePhone();
    now = DateTime(2026, 6, 15, 20, 0);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(OwnBackup.channel, phone.call);
    Store.instance.setNote('ownBackup', '');
    b = OwnBackup.instance = make();
    b.load();
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(OwnBackup.channel, null);
    OwnBackup.instance.dispose();
    OwnBackup.instance = OwnBackup();
    MediaStore.directory = null;
    if (tmp.existsSync()) await tmp.delete(recursive: true);
  });

  void workout([int day = 1, double kg = 40]) => fit.sessions.add(LoggedSession(DateTime(2026, 5, day, 18), 1800, [
        LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, kg)]),
      ]));

  File android([String name = 'data.zip']) => File('${tmp.path}/home/android_backup/$name');

  Future<String> media(String name, Uint8List bytes) async {
    final f = File('${tmp.path}/$name')..writeAsBytesSync(bytes);
    return (await MediaStore.importFor('note', f.path))!;
  }

  void freshInstall() {
    fit.resetAllData();
    MediaStore.directory = '${tmp.path}/media2';
    Directory('${tmp.path}/media2').createSync();
    Store.instance.setNote('ownBackup', '');
  }

  group('rules', () {
    test('names can be read back and foreign names are ignored', () {
      final at = DateTime(2026, 12, 3, 7, 5, 9);
      expect(backupName(at), 'StrideLift-2026-12-03-070509.zip');
      expect(BackupFile.parse(backupName(at, photos: true))!.photos, isTrue);
      expect(BackupFile.parse(backupName(at))!.at, at);
      expect(BackupFile.parse('gymmane-auto-abc-2026-12-03-070509.zip'), isNull);
      expect(BackupFile.parse('StrideLift-2026-12-03-070509 (1).zip'), isNull);
    });

    test('keeps the last five, one for each month and two photo files', () {
      final end = DateTime(2026, 6, 15, 20);
      final files = [
        for (var i = 0; i < 250; i++) BackupFile(backupName(DateTime(2026, 6, 15 - i, 20)), DateTime(2026, 6, 15 - i, 20)),
        for (var i = 0; i < 4; i++)
          BackupFile(backupName(DateTime(2026, 6, 15 - 7 * i, 20), photos: true), DateTime(2026, 6, 15 - 7 * i, 20), photos: true),
      ];
      final drop = backupsToDrop(files, now: end, since: DateTime(2020)).toSet();
      final kept = [for (final f in files) if (!drop.contains(f.name)) f.name];
      expect(kept, [
        for (final d in ['06-15', '06-14', '06-13', '06-12', '06-11', '05-31', '04-30', '03-31', '02-28', '01-31'])
          'StrideLift-2026-$d-200000.zip',
        'StrideLift-2025-12-31-200000.zip',
        'StrideLift-photos-2026-06-15-200000.zip',
        'StrideLift-photos-2026-06-08-200000.zip',
      ]);
    });

    test('files from before a reset or a restore are never removed', () {
      final since = DateTime(2026, 6, 1);
      final files = [for (var i = 0; i < 60; i++) BackupFile('$i', DateTime(2026, 6, 15 - i, 20))];
      final drop = backupsToDrop(files, now: DateTime(2026, 6, 15, 20), since: since);
      expect(drop, isNotEmpty);
      expect(files.where((f) => f.at.isBefore(since)).any((f) => drop.contains(f.name)), isFalse);
    });

    test('once a day, and stale only after seven days of failing', () {
      final at = DateTime(2026, 6, 15, 20);
      expect(backupDue(now: at, last: null), isTrue);
      expect(backupDue(now: at, last: DateTime(2026, 6, 15, 7)), isFalse);
      expect(backupDue(now: at, last: DateTime(2026, 6, 14, 23)), isTrue);
      bool stale(int days, bool failed) =>
          backupStale(now: at, last: at.subtract(Duration(days: days)), since: at, failed: failed);
      expect([stale(6, true), stale(7, true), stale(30, false)], [false, true, false]);
      expect(photosDue(now: at, last: at.add(const Duration(days: 40))), isTrue);
    });
  });

  group('saving', () {
    test('writes a checked file and a small copy for Android', () async {
      workout();
      expect(await b.run(), isTrue);
      expect(phone.data, ['StrideLift-2026-06-15-200000.zip']);
      expect(readBackupInfo(android().path).workouts, 1);
      expect(b.lastAt, now);
      final again = make()..load();
      expect((again.lastAt, again.on, again.failed), (now, true, false));
    });

    test('nothing changed, nothing written', () async {
      workout();
      await b.run();
      now = now.add(const Duration(days: 1));
      expect(await b.run(), isTrue);
      expect(phone.data, hasLength(1));
      workout(2);
      expect(await b.run(), isTrue);
      expect(phone.data, hasLength(2));
    });

    test('an empty app, a running workout and the off switch write nothing', () async {
      expect(await b.run(force: true), isFalse);
      workout();
      fit.startMuscles(const ['chest']);
      fit.startSession();
      expect(b.training, isTrue);
      expect(await b.run(force: true), isFalse);
      fit.discardSession();
      await b.setOn(false);
      expect(await b.run(), isFalse);
      expect(phone.files, isEmpty);
      expect(android().existsSync(), isFalse);
    });

    test('switching off removes the copy Android would take', () async {
      workout();
      await b.run();
      expect(android().existsSync(), isTrue);
      await b.setOn(false);
      expect(android().existsSync(), isFalse);
      expect(phone.data, hasLength(1));
    });

    test('leaving the app saves once a day', () async {
      workout();
      Future<void> leave() async {
        b.onLeave();
        for (var i = 0; i < 100 && b.running; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 20));
        }
      }

      await leave();
      workout(2);
      await leave();
      expect(phone.data, hasLength(1));
      now = now.add(const Duration(days: 1));
      await leave();
      expect(phone.data, hasLength(2));
    });

    test('a full phone is told apart from success and goes stale after a week', () async {
      workout();
      await b.run();
      phone.full = true;
      workout(2);
      now = now.add(const Duration(days: 3));
      expect(await b.run(), isFalse);
      expect((b.failed, b.stale), (true, false));
      now = now.add(const Duration(days: 4));
      expect((b.stale, b.staleDue), (true, true));
      b.closeStale();
      expect((b.stale, b.staleDue), (true, false));
      phone.full = false;
      expect(await b.run(), isTrue);
      expect(b.stale, isFalse);
    });

    test('old phones need one yes, asked only after a workout', () async {
      phone
        ..sdk = 27
        ..granted = false;
      await b.refreshAccess();
      expect((b.needsOk, b.askDue), (true, false));
      workout();
      expect(b.askDue, isTrue);
      expect(await b.run(), isFalse);
      expect(phone.files, isEmpty);
      expect(await b.askAccess(), isTrue);
      expect(b.askDue, isFalse);
      for (var i = 0; i < 100 && phone.files.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(phone.files, hasLength(1));
      while (b.running) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
    });

    test('the folder of the user already has it, so it is not written twice', () async {
      workout();
      fit.persistNow();
      Store.instance.setNote(
          'autoBackup', jsonEncode({'mode': 'daily', 'uri': 'x', 'name': 'Mine', 'device': 'abcdef', 'at': 5, 'crc': stateCrc(localSyncState())}));
      AutoBackup.instance.init();
      expect(await b.run(), isTrue);
      expect(phone.files, isEmpty);
      expect(android().existsSync(), isTrue);
      Store.instance.setNote('autoBackup', jsonEncode({'mode': 'off', 'device': 'abcdef'}));
      AutoBackup.instance.init();
    });

    test('few photos travel in the same file', () async {
      workout();
      fit.saveNote(exerciseId: '', date: DateTime(2026, 5, 1), kind: NoteKind.note, text: 'x', media: [await media('a.png', png)]);
      await b.run();
      expect(phone.photos, isEmpty);
      final names = ZipDecoder().decodeBytes(phone.files.values.single).files.map((f) => f.name);
      expect(names.where((n) => n.startsWith('media/notes/')), hasLength(1));
      expect(readBackupInfo(android().path).left, 1);
    });

    test('many photos get their own file once a week', () async {
      workout();
      final big = Uint8List(kSmallMediaBytes + 10);
      fit.saveNote(exerciseId: '', date: DateTime(2026, 5, 1), kind: NoteKind.note, text: 'x', media: [await media('a.png', big)]);
      await b.run();
      expect((phone.data.length, phone.photos.length), (1, 1));
      expect(phone.files[phone.data.single]!.length, lessThan(100000));
      fit.saveNote(exerciseId: '', date: DateTime(2026, 5, 2), kind: NoteKind.note, text: 'y', media: [await media('b.png', png)]);
      now = now.add(const Duration(days: 2));
      await b.run();
      expect((phone.data.length, phone.photos.length), (2, 1));
      now = now.add(const Duration(days: 5));
      workout(3);
      await b.run();
      expect(phone.photos, hasLength(2));
    });
  });

  group('secrets', () {
    test('nothing private to this phone gets into any copy', () async {
      workout();
      for (final k in ['social', 'driveBackup', 'socialChat_1', 'energySafety', 'watch']) {
        Store.instance.setNote(k, '{"token":"SECRET-$k"}');
      }
      await b.run();
      for (final bytes in [...phone.files.values, android().readAsBytesSync()]) {
        for (final f in ZipDecoder().decodeBytes(bytes).files) {
          expect(utf8.decode(f.readBytes()!, allowMalformed: true), isNot(contains('SECRET')));
        }
      }
    });

    test('Android is allowed to take one folder and nothing else', () {
      final manifest = File('android/app/src/main/AndroidManifest.xml').readAsStringSync();
      expect(manifest, contains('android:dataExtractionRules="@xml/data_extraction_rules"'));
      expect(manifest, contains('android:fullBackupContent="@xml/backup_rules"'));
      expect(manifest, contains('android:hasFragileUserData="true"'));
      String xml(String p) => File('android/app/src/main/res/$p.xml').readAsStringSync();
      Set<String> paths(String s) => {for (final m in RegExp('<include domain="([a-z]+)" path="([^"]+)"').allMatches(s)) '${m[1]}:${m[2]}'};
      final rules = xml('xml/data_extraction_rules');
      expect(rules, contains('<cloud-backup disableIfNoEncryptionCapabilities="true">'));
      expect(rules, contains('<device-transfer>'));
      expect(paths(rules), {'file:android_backup/'});
      final v28 = xml('xml-v28/backup_rules');
      expect(paths(v28), {'file:android_backup/'});
      expect('requireFlags='.allMatches(v28), hasLength('<include'.allMatches(v28).length));
      expect(paths(xml('xml/backup_rules')), {'file:nothing_without_encryption/'});
    });
  });

  group('coming back', () {
    test('every saved field survives', () async {
      final source = File('lib/state/fit_state.dart').readAsStringSync();
      final body = source.substring(source.indexOf('Map<String, dynamic> toJson() => {'), source.indexOf('static List<Object?> _sessionParts'));
      final keys = {for (final m in RegExp(r"^ {8}(?:if .*?\) )?'(\w+)':", multiLine: true).allMatches(body)) m[1]!};
      expect(keys.length, greaterThan(120));
      expect(keys.difference({...everything.keys, ...deviceOnly}), isEmpty,
          reason: 'add the new field to this test so backups keep it');

      expect(fit.tryApplyBackup(jsonDecode(jsonEncode(everything)) as Map<String, dynamic>), isTrue);
      final before = localSyncState();
      final forgotten = <String>[];
      void same(String where, Object? got, Object? want) {
        if (jsonEncode(got) != jsonEncode(want)) forgotten.add('$where: ${jsonEncode(want)} became ${jsonEncode(got)}');
      }

      for (final k in everything.keys) {
        if (k == 'planId' || k == 'nutrition' || k == 'awardsSeen') continue;
        final want = everything[k], got = before[k];
        if (want is Map) {
          for (final e in want.entries) {
            same('$k.${e.key}', (got as Map?)?[e.key], e.value);
          }
        } else if (want is List && want.isNotEmpty && want.first is Map) {
          for (final e in (want.first as Map).entries) {
            if (e.value is! List && e.value is! Map) same('$k.${e.key}', (got as List?)?.firstOrNull?[e.key], e.value);
          }
        } else {
          same(k, got, want);
        }
      }
      expect(forgotten, isEmpty);

      expect(await b.run(), isTrue);
      final file = File('${tmp.path}/copy.zip')..writeAsBytesSync(phone.files.values.single);
      freshInstall();
      final next = OwnBackup.instance = make()..load();
      expect(await next.restore(file.path), RestoreOutcome.done);
      final after = localSyncState();
      final set = fit.sessions.single.exercises.single.sets.single;
      expect((set.parts.single.reps, set.parts.single.weight, set.volume), (4, 30.0, 8 * 40.0 + 4 * 30.0));
      expect((fit.weightHints, fit.partHints, fit.shareByMuscle), (false, false, true));
      for (final k in {...before.keys, ...after.keys}) {
        if (k == 'live' || k == 'media') continue;
        expect(jsonEncode(after[k]), jsonEncode(before[k]), reason: '$k changed');
      }
      fit.loadFromStore();
      final reopened = localSyncState();
      for (final k in before.keys) {
        expect(jsonEncode(reopened[k]), jsonEncode(before[k]), reason: '$k changed after reopening');
      }
    });

    test('a fresh install finds what Android put back and asks', () async {
      expect(fit.tryApplyBackup(jsonDecode(jsonEncode(everything)) as Map<String, dynamic>), isTrue);
      await b.run();
      freshInstall();
      final next = OwnBackup.instance = make();
      await next.init();
      expect((next.found!.workouts, next.found!.meals, next.found!.weights), (1, 2, 1));
      expect(backupWhat(next.found!), '1 workout, 2 meals, 1 weigh-in');
      expect(fit.sessions, isEmpty);
      expect(await next.bringBackFound(), RestoreOutcome.done);
      expect((fit.sessions.length, fit.onboarded, next.found), (1, true, null));
    });

    test('starting new keeps the found copy, also after new backups', () async {
      workout();
      workout(2);
      await b.run();
      freshInstall();
      final next = OwnBackup.instance = make();
      await next.init();
      await next.startNew();
      expect(next.found, isNull);
      final third = make();
      await third.init();
      expect(third.found, isNull);
      third.dispose();
      fit.completeOnboarding();
      workout(9);
      now = now.add(const Duration(days: 1));
      expect(await next.run(), isTrue);
      expect(readBackupInfo(android().path).workouts, 1);
      final kept = (await next.copies()).where((c) => c.kept).single;
      expect(await next.restore((await next.fetch(kept))!), RestoreOutcome.done);
      expect(fit.sessions, hasLength(2));
    });

    test('an onboarded app never shows a found copy', () async {
      workout();
      await b.run();
      Store.instance.setNote('ownBackup', '');
      final next = make();
      await next.init();
      expect(next.found, isNull);
      next.dispose();
    });

    test('bad files change nothing and say why', () async {
      workout();
      await b.run();
      final good = phone.files.values.single;
      Future<RestoreOutcome> of(List<int> bytes) => b.restore((File('${tmp.path}/bad.zip')..writeAsBytesSync(bytes)).path);
      final broken = Uint8List.fromList(good);
      final at = broken.length ~/ 3;
      for (var i = at; i < at + 40; i++) {
        broken[i] = broken[i] ^ 0x5A;
      }
      Uint8List zip(Map<String, String> files) {
        final a = Archive();
        files.forEach((k, v) => a.addFile(ArchiveFile.string(k, v)));
        return ZipEncoder().encodeBytes(a);
      }

      expect(await of(broken), RestoreOutcome.damaged);
      expect(await of(good.sublist(0, good.length ~/ 2)), RestoreOutcome.damaged);
      expect(await of(const []), RestoreOutcome.damaged);
      expect(await of(zip({'photo.txt': 'hi'})), RestoreOutcome.foreign);
      expect(await of(utf8.encode('{"workouts":[]}')), RestoreOutcome.foreign);
      expect(await of(zip({'gymmane.json': '{"profile":{},"sessions":[]}', 'about.json': '{"v":99,"app":"9.0.0"}'})), RestoreOutcome.newer);
      expect(await of(zip({'gymmane.json': '{"profile":{},"sessions":[{"d":"nope"}]}'})), RestoreOutcome.failed);
      expect(fit.sessions.single.exercises.single.sets.single.weight, 40);
      expect(await b.restore('${tmp.path}/none.zip'), RestoreOutcome.damaged);
    });

    test('older backups from Export still open, zip and json', () async {
      workout();
      final zip = File('${tmp.path}/old.zip')..writeAsBytesSync(await buildBackupZip());
      final json = File('${tmp.path}/old.json')..writeAsStringSync(fit.exportJson());
      for (final f in [zip, json]) {
        fit.resetAllData();
        expect(await b.restore(f.path), RestoreOutcome.done);
        expect(fit.sessions, hasLength(1));
      }
    });

    test('what was there before is kept until and after a restore', () async {
      workout();
      final old = File('${tmp.path}/old.zip')..writeAsBytesSync(await buildBackupZip());
      workout(2);
      workout(3);
      expect(await b.restore(old.path), RestoreOutcome.done);
      expect(fit.sessions, hasLength(1));
      final before = File('${tmp.path}/x.zip')..writeAsBytesSync(phone.files.values.single);
      expect(readBackupInfo(before.path).workouts, 3);

      phone
        ..files.clear()
        ..full = true;
      workout(4);
      expect(await b.restore(old.path), RestoreOutcome.done);
      final kept = (await b.copies()).where((c) => c.kept).toList();
      expect(readBackupInfo(kept.single.path!).workouts, 2);
    });

    test('photos left out of the data file come back from the photo file', () async {
      workout();
      final big = Uint8List(kSmallMediaBytes + 10)..[7] = 9;
      fit.saveNote(exerciseId: '', date: DateTime(2026, 5, 1), kind: NoteKind.note, text: 'x', media: [await media('a.png', big)]);
      final bench = File('${tmp.path}/bench.png')..writeAsBytesSync(png);
      await fit.attachExerciseMedia('EIeI8Vf', bench.path);
      await b.run();
      final data = File('${tmp.path}/d.zip')..writeAsBytesSync(phone.files[phone.data.single]!);
      final photos = File('${tmp.path}/p.zip')..writeAsBytesSync(phone.files[phone.photos.single]!);
      freshInstall();
      final next = OwnBackup.instance = make()..load();
      expect(await next.restore(data.path), RestoreOutcome.done);
      expect(next.missing, 2);
      expect(await next.addPhotos(data.path), 0);
      expect(await next.addPhotos(photos.path), 2);
      expect(next.missing, 0);
      expect(await MediaStore.readBytes(fit.notes.single.media.single), big);
      expect(await MediaStore.readBytes(fit.mediaFor('EIeI8Vf')), png);
    });

    test('older app versions can still read the new file', () async {
      workout();
      await b.run();
      final data = jsonDecode(utf8.decode(ZipDecoder().decodeBytes(phone.files.values.single).findFile('gymmane.json')!.readBytes()!)) as Map;
      expect(data.keys.toSet().difference({...localSyncState().keys, ...mediaGroups, 'media'}), isEmpty);
      expect((data['sessions'] as List), hasLength(1));
    });

    test('deleting everything also removes the copies inside the app', () async {
      workout();
      await b.run();
      fit.resetAllData();
      await b.forget();
      expect(android().existsSync(), isFalse);
      expect(phone.data, hasLength(1));
      final next = make();
      await next.init();
      expect(next.found, isNull);
      next.dispose();
    });
  });

  group('screens', () {
    Future<void> show(WidgetTester tester, Size size, Widget child) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(child);
      await tester.pump(const Duration(milliseconds: 800));
    }

    Future<void> settle(WidgetTester tester, bool Function() until) async {
      for (var i = 0; i < 80 && !until(); i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 25)));
        await tester.pump(const Duration(milliseconds: 50));
      }
      await tester.pump(const Duration(milliseconds: 400));
    }

    Future<void> leave(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    }

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('the first page asks before bringing data back at $size', (tester) async {
        late OwnBackup next;
        await tester.runAsync(() async {
          fit.tryApplyBackup(jsonDecode(jsonEncode(everything)) as Map<String, dynamic>);
          await b.run();
          freshInstall();
          fit.setLanguage('en');
          next = OwnBackup.instance = make();
          await next.look();
        });
        await show(tester, size, const GymManeApp());
        expect(find.byType(WelcomeBackScreen), findsOneWidget);
        expect(find.textContaining('We found your data from'), findsOneWidget);
        expect(find.textContaining('1 workout, 2 meals'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(titleCase(t.bkYes)));
        await settle(tester, () => fit.onboarded && !next.restoring);
        expect(find.byType(WelcomeBackScreen), findsNothing);
        expect(fit.sessions, hasLength(1));
        expect(tester.takeException(), isNull);
        await leave(tester);
      });

      testWidgets('start new leads to the normal first page at $size', (tester) async {
        late OwnBackup next;
        await tester.runAsync(() async {
          workout();
          await b.run();
          freshInstall();
          next = OwnBackup.instance = make();
          await next.look();
        });
        await show(tester, size, const GymManeApp());
        await tester.runAsync(next.startNew);
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(OnboardingScreen), findsOneWidget);
        Scrollable.ensureVisible(tester.element(find.text(t.bkUsedBefore)), alignment: 0.5);
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(t.bkUsedBefore));
        await tester.pump();
        expect(phone.calls, contains('pick'));
        await leave(tester);
      });

      testWidgets('the backups sheet fits and its switches work at $size', (tester) async {
        workout();
        await tester.runAsync(b.run);
        late BuildContext ctx;
        await show(
            tester,
            size,
            MaterialApp(
                theme: AppTheme.light,
                home: Scaffold(body: Builder(builder: (c) {
                  ctx = c;
                  return const SizedBox.expand();
                }))));
        Future<void> tap(String text) async {
          await tester.ensureVisible(find.text(text));
          await tester.pump(const Duration(milliseconds: 400));
          await tester.tap(find.text(text));
          await tester.pump(const Duration(milliseconds: 100));
        }

        var shared = 0;
        showOwnBackupSheet(ctx, onShare: () async => shared++);
        await tester.pump(const Duration(seconds: 1));
        expect(find.textContaining('Last backup'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tap(t.bkShare);
        expect(shared, 1);
        await tap(t.bkPhotos);
        expect(b.withPhotos, isFalse);
        await tap(t.bkBring);
        await tester.pump(const Duration(seconds: 1));
        await settle(tester, () => find.text(t.bkOther).evaluate().isNotEmpty);
        expect(find.textContaining('Jun 15, 2026'), findsWidgets);
        expect(tester.takeException(), isNull);
        await leave(tester);
      });
    }

    testWidgets('Home shows one calm line when backups keep failing', (tester) async {
      workout();
      fit.declineNudges();
      await tester.runAsync(b.run);
      phone.full = true;
      workout(2);
      now = now.add(const Duration(days: 8));
      await tester.runAsync(b.run);
      await show(tester, const Size(320, 640),
          MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: HomeMotivationCards())));
      expect(find.text(t.bkStaleHome(t.dayAndMonth(DateTime(2026, 6, 15)))), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.bySemanticsLabel(t.tipsClose));
      await tester.pump();
      expect(find.text(t.bkStaleHome(t.dayAndMonth(DateTime(2026, 6, 15)))), findsNothing);
      await leave(tester);
    });
  });
}
