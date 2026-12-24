import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/settings_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakePicker extends FilePicker {
  FakePicker(this.bytes);

  final Uint8List bytes;

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    bool allowCompression = false,
    int compressionQuality = 0,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
    bool readSequential = false,
  }) async =>
      FilePickerResult([PlatformFile(name: 'x.zip', size: bytes.length, bytes: bytes)]);
}

Uint8List zipOf(String name, String content) => Uint8List.fromList(ZipEncoder().encodeBytes(Archive()..addFile(ArchiveFile.string(name, content))));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    fit.onboarded = true;
    setAppLanguage('en');
    fit.sessions.add(LoggedSession(DateTime(2026, 6, 1), 600, [LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)])]));
  });

  Future<void> import(WidgetTester tester, Uint8List bytes) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    FilePicker.platform = FakePicker(bytes);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: SettingsScreen(section: 'data'))));
    await tester.pump();
    final row = find.text(t.importBackup);
    await tester.scrollUntilVisible(row, 300, scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(row);
    await tester.pump();
    await tester.tap(row);
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(t.chooseFile));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  final cases = <String, (Uint8List, List<String>)>{
    'not a StrideLift file': (zipOf('holiday.txt', 'hello'), ['This is not a StrideLift backup', 'Nothing was changed. Choose a file whose name starts with stridelift-backup.']),
    'damaged': (Uint8List.fromList([0x50, 0x4B, 3, 4, 1, 2, 3, 4, 5, 6]), ['This file is damaged', 'Nothing was changed. Try another copy.']),
    'newer': (
      Uint8List.fromList(ZipEncoder().encodeBytes(Archive()
        ..addFile(ArchiveFile.string('about.json', jsonEncode({'v': 999, 'app': '9.0.0'})))
        ..addFile(ArchiveFile.string('gymmane.json', jsonEncode({'sessions': []}))))),
      ['This copy comes from a newer version of StrideLift', 'Update the app, then try again. Nothing was changed.']
    ),
  };

  for (final c in cases.entries) {
    testWidgets('a ${c.key} file gets its own words and a warning, not a tick', (tester) async {
      await import(tester, c.value.$1);
      for (final words in c.value.$2) {
        expect(find.text(words), findsOneWidget);
      }
      expect(find.byIcon(PhosphorIconsFill.warningCircle), findsOneWidget);
      expect(find.byIcon(PhosphorIconsFill.checkCircle), findsNothing);
      expect(fit.sessions, hasLength(1));
      expect(tester.takeException(), isNull);
      await close(tester);
    });
  }

  test('a full phone is told apart from other errors', () {
    expect(MediaStore.isFull(const FileSystemException('write', 'x', OSError('No space left on device', 28))), isTrue);
    expect(MediaStore.isFull(const FileSystemException('write', 'x', OSError('Permission denied', 13))), isFalse);
  });

  test('delete everything names what is deleted', () {
    for (final word in ['workouts', 'food', 'sleep', 'mood', 'weight', 'notes', 'photos', 'profile']) {
      expect(t.resetBody.toLowerCase(), contains(word));
    }
  });
}
