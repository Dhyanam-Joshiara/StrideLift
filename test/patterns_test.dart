import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/lifestyle.dart';
import 'package:gymmane/models/patterns.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/evening_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/patterns_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

double _bell(math.Random r) => math.sqrt(-2 * math.log(1 - r.nextDouble())) * math.cos(2 * math.pi * r.nextDouble());

List<PatternDay> _days(math.Random r, int n, {double effect = 0, double noise = 4, double share = 0.5, double drag = 0}) {
  var last = 0.0;
  return [
    for (var i = 0; i < n; i++)
      () {
        final on = r.nextDouble() < share;
        last = drag * last + _bell(r) * noise;
        return (day: DateTime(2026, 1, 1 + i), on: on, value: (on ? effect : 0) + last);
      }(),
  ];
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    EveningReminder.instance.enabled = false;
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.setLanguage('en');
  });

  DateTime at(int ago, int hour, [int minute = 5]) => atClock(shiftDays(todayDate(), -ago), hour, minute);

  group('the rule', () {
    test('it is the one of the lifestyle page, only stricter about chance', () {
      final a = [for (var i = 0; i < 8; i++) i.isEven ? 10.0 : 11.0], b = [for (var i = 0; i < 8; i++) i.isEven ? 7.0 : 8.0];
      expect(compareLife(a, b, smallest: 2)!.gap, compareSides(a, b, smallest: 2)!.gap);
      expect(compareSides(a.sublist(1), b, smallest: 2), isNull);
      final wide = <double>[8.0, 14, 9, 13, 10, 12, 8, 14], low = <double>[6.0, 12, 7, 11, 8, 10, 6, 12];
      expect(compareSides(wide, low, smallest: 1, sure: 1)!.gap, SideGap.more);
      expect(compareSides(wide, low, smallest: 1, sure: 3)!.gap, SideGap.unclear);
    });

    test('people without any pattern are rarely told one', () {
      for (final drag in [0.0, 0.3]) {
        final r = math.Random(11);
        var fooled = 0;
        var loose = 0;
        const people = 1500;
        for (var p = 0; p < people; p++) {
          final asked = {
            for (final k in PatternKind.values)
              k: _days(r, 20 + r.nextInt(80), noise: k.mood ? 0.9 : 4, share: 0.25 + r.nextDouble() * 0.5, drag: drag),
          };
          if (patternsOf(asked).any((x) => x.result.clear)) fooled++;
          if (asked.entries.any((e) =>
              compareSides([for (final d in e.value) if (d.on) d.value], [for (final d in e.value) if (!d.on) d.value],
                      smallest: e.key.smallest)
                  ?.clear ??
              false)) {
            loose++;
          }
        }
        debugPrint('$drag: ${fooled / people} against ${loose / people} with the loose rule');
        expect(fooled / people, lessThan(0.05));
        expect(loose / people, greaterThan(0.15), reason: 'the loose rule would invent something for many people');
      }
    });

    test('a real difference is found', () {
      final r = math.Random(5);
      var found = 0;
      for (var p = 0; p < 300; p++) {
        if (patternOf(PatternKind.sleepLift, _days(r, 60, effect: 5))!.result.gap == SideGap.more) found++;
      }
      expect(found / 300, greaterThan(0.8));
    });

    test('a difference from only one half of the time is not told', () {
      final days = [
        for (var i = 0; i < 40; i++)
          (day: DateTime(2026, 1, 1 + i), on: i.isEven, value: (i < 20 ? (i.isEven ? 20.0 : 0.0) : (i.isEven ? -1.0 : 0.0)) + (i % 3) * 0.1),
      ];
      expect(patternOf(PatternKind.sleepLift, days)!.result.gap, SideGap.unclear);
    });

    test('at most three, newest first, and only one shrug', () {
      List<PatternDay> known(double gap, int from, {double wild = 0}) => [
            for (var i = 0; i < 24; i++)
              (day: DateTime(2026, 1, from + i), on: i.isEven, value: (i.isEven ? gap : 0.0) + (i % 3) * 0.1 + (i % 5 == 0 ? wild : 0)),
          ];
      final all = patternsOf({
        PatternKind.sleepLift: known(5, 1),
        PatternKind.restLift: known(5, 40),
        PatternKind.timeLift: known(3, 1, wild: 60),
        PatternKind.proteinLift: known(3, 1, wild: 60),
        PatternKind.trainMood: known(0, 1),
      });
      expect(all.length, 3);
      expect(all.first.kind, PatternKind.restLift);
      expect(all[1].kind, PatternKind.sleepLift);
      expect(all.last.kind, PatternKind.trainMood);
      expect(patternsOf({PatternKind.timeLift: known(3, 1, wild: 60), PatternKind.proteinLift: known(3, 1, wild: 60)}).length, 1);
    });

    test('steady progress is not mistaken for a pattern', () {
      final up = [for (var i = 0; i < 40; i++) (day: DateTime(2026, 1, 1 + i * 3), value: 60 + i * 1.0)];
      final flat = againstUsual(up);
      expect(flat.length, 40);
      expect(flat.map((d) => d.value.abs()).reduce(math.max), lessThan(1.5));
    });
  });

  void person({required double gain, bool training = true, int days = 90}) {
    final r = math.Random(3);
    for (var ago = days; ago > 0; ago--) {
      final long = (ago * 7919) % 5 < 3;
      fit.saveSleep(bed: at(ago, 7).subtract(Duration(minutes: long ? 480 : 360)), wake: at(ago, 7));
      if (training && ago % 2 == 0) {
        final kg = 60 + (days - ago) * 0.08 + (long ? gain : 0) + _bell(r) * 0.6;
        fit.sessions.add(LoggedSession(at(ago, 18), 3000, [
          LoggedExercise('EIeI8Vf', 'Bench', 'chest', [for (var i = 0; i < 3; i++) LoggedSet(8, kg)]),
        ]));
      }
    }
    fit.sessions.sort((a, b) => a.date.compareTo(b.date));
    fit.persistNow();
  }

  group('simulated people', () {
    test('a new person and someone who only logs workouts see nothing', () {
      expect(PatternsCard.due, isFalse);
      for (var ago = 60; ago > 0; ago -= 3) {
        fit.sessions.add(LoggedSession(at(ago, 18), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)])]));
      }
      expect(fit.patterns, isEmpty);
    });

    test('someone who lifts more after long nights is told so', () {
      person(gain: 4);
      expect(fit.patternNight, 8);
      final p = fit.patterns.firstWhere((p) => p.kind == PatternKind.sleepLift);
      expect(p.result.gap, SideGap.more);
      expect(patternText(p), matches(r'^After 8h 0m of sleep or more you lift [5-8] % more$'));
    });

    test('someone who does not is told that it is the same', () {
      person(gain: 0);
      final p = fit.patterns.firstWhere((p) => p.kind == PatternKind.sleepLift);
      expect(p.result.gap, SideGap.same);
    });

    test('mood counts only when it was noted after the workout', () {
      for (var ago = 40; ago > 0; ago--) {
        final trains = ago.isEven;
        if (trains) {
          fit.sessions.add(LoggedSession(at(ago, 18), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)])]));
        }
        fit.saveMood(trains ? 5 : 3, date: at(ago, ago % 4 == 0 ? 8 : 21));
      }
      final p = fit.patterns.firstWhere((p) => p.kind == PatternKind.trainMood);
      expect(p.result.gap, SideGap.more);
      expect(p.result.withDays, 10);
      expect(p.result.withoutDays, 20);
    });

    test('a few days before there is enough it says how many are missing', () {
      for (var ago = 12; ago > 0; ago--) {
        if (ago.isEven) {
          fit.sessions.add(LoggedSession(at(ago, 9), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)])]));
        }
        fit.saveMood(4, date: at(ago, 21));
      }
      expect(fit.patterns, isEmpty);
      expect(fit.patternNext, (kind: PatternKind.trainMood, days: 4));
    });
  });

  for (final (name, size, scale) in [('small', const Size(320, 640), 1.6), ('phone', const Size(360, 780), 1.3)]) {
    testWidgets('card and page fit, $name', (tester) async {
      tester.view.physicalSize = size * 2;
      tester.view.devicePixelRatio = 2;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      person(gain: 4);
      await tester.pumpWidget(MaterialApp(
          theme: AppTheme.dark, home: Scaffold(body: ListView(padding: const EdgeInsets.all(20), children: const [PatternsCard()]))));
      await tester.pump();
      expect(tester.takeException(), isNull);
      await tester.tap(find.text(patternText(fit.patterns.first)));
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 150));
      }
      expect(find.text(t.patOther), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
