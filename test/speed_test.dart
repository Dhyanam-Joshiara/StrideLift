import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/wellness.dart';
import 'package:gymmane/models/watched_list.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.setLanguage('en');
  });

  DateTime ago(int n) => shiftDays(todayDate(), -n);

  test('no two remembered values share a name', () {
    final seen = <String, String>{};
    for (final f in Directory('lib/state').listSync().whereType<File>()) {
      for (final m in RegExp(r"_remember(?:<[^>]*>)?\(\s*\(?'([A-Za-z0-9]+)'").allMatches(f.readAsStringSync())) {
        expect(seen[m[1]!], isNull, reason: '${m[1]} in ${f.path} and ${seen[m[1]!]}');
        seen[m[1]!] = f.path;
      }
    }
    expect(seen.length, greaterThan(20));
  });

  test('nights, naps and moods are found by day, also right after a change', () {
    SleepEntry night(String id, int back, [int hours = 7]) =>
        SleepEntry(id: id, bed: atClock(ago(back), 0, 0), wake: atClock(ago(back), hours, 0), quality: 3);
    fit.sleepLog.addAll([night('a', 3), night('b', 2)]);
    expect(fit.sleepOn(ago(3))!.id, 'a');
    expect(fit.sleepOn(ago(1)), isNull);
    fit.sleepLog.add(night('c', 1));
    expect(fit.sleepOn(ago(1))!.id, 'c');
    expect(fit.sleepsOfDay(ago(2)).map((e) => e.id), ['b']);
    fit.saveMood(2);
    expect(fit.moodOn(todayDate())!.value, 2);
    fit.saveMood(5);
    expect(fit.moodOn(todayDate())!.value, 5);
    fit.sleepLog.clear();
    expect(fit.sleepOn(ago(1)), isNull);
  });

  test('an own exercise is found, changed and gone at once', () {
    final before = fit.allExercises.length;
    final id = fit.addCustomExercise(name: 'Tyre flip', primary: 'back', equipment: 'Bodyweight');
    expect((fit.allExercises.length, fit.exerciseById(id)!.name), (before + 1, 'Tyre flip'));
    fit.customExercises[0] = fit.customExercises[0].copyWith(secondary: ['glutes']);
    expect(fit.exerciseById(id)!.secondary, ['glutes']);
    fit.customExercises.removeWhere((e) => e.id == id);
    expect((fit.allExercises.length, fit.exerciseById(id)), (before, null));
    expect(identical(fit.allExercises, fit.allExercises), isTrue, reason: 'no new copy for every look');
    expect(() => fit.allExercises.clear(), throwsUnsupportedError);
  });

  test('a watched list notices every change', () {
    final list = WatchedList<int>();
    final steps = <void Function()>[
      () => list.add(1),
      () => list.addAll([2, 3]),
      () => list[0] = 9,
      () => list.insert(0, 4),
      () => list.removeAt(0),
      () => list.removeWhere((x) => x == 9),
      () => list.sort((a, b) => b - a),
      list.clear,
    ];
    for (final step in steps) {
      final was = list.changes;
      step();
      expect(list.changes, greaterThan(was));
    }
    expect(list, isEmpty);
  });

  test('the day of a workout follows its date, length and the hour a day starts', () {
    final s = LoggedSession(DateTime(2026, 5, 5, 1, 30), 3600, []);
    expect(s.dayKey, DateTime(2026, 5, 5));
    dayCutoffHour = 4;
    expect(s.dayKey, DateTime(2026, 5, 4));
    dayCutoffHour = 0;
    s.durationSec = 2 * 3600;
    expect(s.dayKey, DateTime(2026, 5, 4));
    s.date = DateTime(2026, 5, 6, 12);
    expect(s.dayKey, DateTime(2026, 5, 6));
  });

  test('saved text is the same as before, with every marked part filled in', () {
    final text = Store.encode({'a': Store.rawMark('sessions'), 'b': 'x', 'c': Store.rawMark('other')});
    expect(Store.fillRaw(text, {'sessions': r'[1,"$1"]'}), contains(r'"a":[1,"$1"],"b":"x"'));
    expect(Store.fillRaw(text, {}), text);
  });
}
