import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/day_sleep.dart';
import 'package:gymmane/models/missions.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/wellness.dart';
import 'package:gymmane/screens/wellness_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/wear/wear_sync.dart';
import 'package:gymmane/widgets/day_answers.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/nap_parts.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:sync/sync.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime _at(int ago, int h, [int m = 0]) {
  final d = shiftDays(todayDate(), -ago);
  return DateTime(d.year, d.month, d.day, h, m);
}

SleepEntry _sleep(String id, DateTime bed, DateTime wake, {bool nap = false, int? q}) =>
    SleepEntry(id: id, bed: bed, wake: wake, nap: nap, quality: q);

void main() {
  final today = todayDate();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setUnits('kg');
    fit.setLanguage('en');
  });
  tearDown(() => fit.resetAllData());

  void night([int ago = 0, int? quality]) => fit.saveSleep(bed: _at(ago, 8), wake: _at(ago, 12, 30), quality: quality);

  List<double> phone(DateTime from, DateTime to) =>
      [to.millisecondsSinceEpoch.toDouble(), to.difference(from).inMinutes.toDouble()];

  void phoneBrings(List<List<double>> rows) {
    fit.healthByDay[HealthMetric.sleep] = HealthMetrics.byDay(HealthMetric.sleep, rows);
    fit.sleepSpans
      ..clear()
      ..addAll(HealthMetrics.sleepByDay(rows));
  }

  group('the rule', () {
    test('the longest sleep is the main one, a nap never is', () {
      final a = _sleep('a', _at(0, 8), _at(0, 12, 30));
      final b = _sleep('b', _at(0, 17), _at(0, 22));
      final n = _sleep('n', _at(0, 14), _at(0, 15), nap: true);
      final r = settleSleeps([a, b, n]);
      expect([for (final e in r.mains) e.id], ['b']);
      expect([for (final e in r.others) e.id], ['a', 'n']);
      expect(settleSleeps([n]).mains, isEmpty);
      expect(settleSleeps([a, a]).others, isEmpty, reason: 'the same id twice is one sleep');
    });

    test('the day is main sleep plus naps, overlapping minutes count once', () {
      final a = _sleep('a', _at(0, 8), _at(0, 12, 30));
      final n = _sleep('n', _at(0, 12), _at(0, 13), nap: true);
      expect(daySleep(main: a).totalMin, 270);
      expect(daySleep(main: a, others: [n]).totalMin, 300);
      expect(daySleep(main: a, others: [n]).napMin, 30);
      final alone = daySleep(others: [n]);
      expect((alone.totalMin, alone.hours, alone.napOnly, alone.napMin), (null, null, true, 60));
    });

    test('phone: pieces less than an hour apart are one night, short sleeps are naps', () {
      final p = phoneSleep([
        (from: _at(1, 23), to: _at(0, 2)),
        (from: _at(0, 2, 30), to: _at(0, 6)),
        (from: _at(0, 15), to: _at(0, 15, 40)),
      ]);
      expect(p.nightMin, 390);
      expect(p.naps, hasLength(1));
      expect(phoneSleep([(from: _at(0, 15), to: _at(0, 16))]).night, isEmpty);
    });
  });

  test('a nap adds to the hours, not to nights, bedtime or medals', () {
    for (var i = 0; i < 4; i++) {
      fit.saveSleep(bed: _at(i + 1, 23), wake: _at(i, 5, 30));
      fit.addNap(shiftDays(today, -i), 60);
    }
    expect(fit.sleepHoursOn(today), 7.5);
    expect(fit.averageSleep(4), 7.5);
    expect(fit.sleepLog, hasLength(4));
    final glance = fit.sleepSummary!;
    expect((glance.average, glance.missed, glance.bedtime, glance.spread), (7.5, 2.0, 23 * 60, 0));
    expect(fit.awardValue(AwardId.sleep7), 4);
    expect(fit.awardValue(AwardId.rested7), 0, reason: 'nights of 6h 30m stay nights of 6h 30m');
    expect(fit.usualWake, 5 * 60 + 30);
  });

  test('a nap alone leaves the night unknown', () {
    fit.addNap(today, 60);
    expect(fit.sleepHoursOn(today), isNull);
    expect(fit.sleepOn(today), isNull);
    expect(fit.readinessFor('chest').lastNight, isNull);
    expect(fit.readyKnown, isFalse);
    expect(fit.sleepSummary, isNull);
    fit.saveSleep(bed: _at(1, 23), wake: _at(0, 7));
    expect(fit.sleepHoursOn(today), 9);
  });

  test('ready score and hints see the whole day', () {
    night(0, 3);
    expect(fit.readinessFor('chest').lastNight, 4.5);
    final short = fit.ready!.parts[ReadyPart.sleep]!;
    fit.saveSecondSleep(bed: _at(0, 16), wake: _at(0, 19, 30));
    expect(fit.readinessFor('chest').lastNight, 8);
    expect(fit.ready!.parts[ReadyPart.sleep]!, greaterThan(short));
    expect(fit.sleepOn(today)!.quality, 3, reason: 'the answer belongs to the main sleep');
  });

  test('a longer second sleep becomes the main one and both keep their answers', () {
    night(0, 2);
    fit.saveSecondSleep(bed: _at(0, 16), wake: _at(0, 21));
    expect(fit.sleepOn(today)!.minutes, 300);
    expect(fit.napsOn(today).single.quality, 2);
    fit.deleteSleep(fit.sleepOn(today)!);
    expect((fit.sleepOn(today)!.minutes, fit.sleepOn(today)!.quality), (270, 2));
  });

  test('logging the night again keeps the nap, undo brings everything back', () {
    night();
    fit.addNap(today, 30);
    fit.saveSleep(bed: _at(0, 7), wake: _at(0, 13));
    expect((fit.sleepLog.length, fit.napLog.length, fit.sleepHoursOn(today)), (1, 1, 6.5));
    final before = fit.allSleeps;
    final gone = fit.sleepOn(today)!;
    fit.deleteSleep(gone);
    expect((fit.sleepLog.length, fit.napLog.length), (0, 1));
    fit.restoreSleep(gone);
    expect(fit.sleepHoursOn(today), 6.5);
    fit.deleteSleep(fit.napLog.single);
    fit.putSleepsBack(before);
    expect(fit.sleepHoursOn(today), 6.5);
  });

  test('two overlapping sleeps become one, with the answers of the kept one', () {
    night(0, 4);
    final nap = _sleep('x', _at(0, 12), _at(0, 13));
    expect([for (final e in fit.clashesWith(nap.bed, nap.wake)) e.wake], [_at(0, 12, 30)]);
    expect(fit.clashesWith(_at(0, 12, 30), _at(0, 13)), isEmpty, reason: 'touching is not overlapping');
    expect(fit.joinSleeps(fit.sleepOn(today)!, [nap]), isTrue);
    expect((fit.sleepOn(today)!.minutes, fit.sleepOn(today)!.quality, fit.napLog.length), (300, 4, 0));
    fit.saveSleep(bed: _at(1, 23), wake: _at(0, 7));
    expect(fit.clashesWith(_at(1, 22), _at(1, 23, 30)), hasLength(1), reason: 'also across midnight');
  });

  group('saved', () {
    test('comes back after a restart and a backup, and is cleared', () {
      night(0, 4);
      fit.addNap(today, 20);
      fit.saveSecondSleep(bed: _at(0, 16), wake: _at(0, 17));
      final raw = fit.exportJson();
      fit.persistNow();
      fit.loadFromStore();
      expect((fit.sleepLog.length, fit.napLog.length), (1, 2));
      expect(fit.sleepHoursOn(today), closeTo(5.83, 0.01));
      fit.resetAllData();
      expect((fit.napLog.length, fit.sleepSpans.length), (0, 0));
      expect(fit.importJson(raw), isTrue);
      expect(fit.sleepHoursOn(today), closeTo(5.83, 0.01));
      expect(fit.napLog.where((e) => !e.timed).single.minutes, 20);
    });

    test('an older app version still finds exactly one night a day', () {
      night(0, 4);
      fit.addNap(today, 30);
      fit.saveSecondSleep(bed: _at(0, 17), wake: _at(0, 20, 30));
      final saved = jsonDecode(jsonEncode(fit.wellnessJson())) as Map;
      final row = (saved['sleep'] as List).single as Map;
      expect(row.keys.toSet(), {'id', 'b', 'w', 'q'});
      expect(DateTime.parse(row['w'] as String), _at(0, 12, 30));
      expect(saved['naps'], hasLength(2));
    });

    test('damaged naps are left out', () {
      fit.loadWellness({'naps': [3, {'id': 'a'}, {'id': 'b', 'b': 'x', 'w': 'y'}]});
      expect(fit.napLog, isEmpty);
    });

    test('two phones: a nap on one and an answer on the other both stay', () {
      night();
      final base = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      fit.addNap(today, 30);
      final mine = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final merged = mergeStates(base, mine, incomingNewer: false);
      fit.loadWellness((merged['wellness'] as Map).cast<String, dynamic>());
      expect((fit.sleepLog.length, fit.napLog.length, fit.sleepHoursOn(today)), (1, 1, 5.0));
    });

    test('two phones that both logged the same night do not double it', () {
      fit.loadWellness({
        'sleep': [
          _sleep('a', _at(1, 23), _at(0, 7)).toJson(),
          _sleep('b', _at(1, 23, 30), _at(0, 7)).toJson(),
        ],
      });
      expect((fit.sleepLog.length, fit.sleepHoursOn(today)), (1, 8.0));
    });

    test('the watch gets naps without notes', () {
      final out = slimForWatch({
        'wellness': {
          'naps': [{..._sleep('n', _at(0, 14), _at(0, 15), nap: true).toJson(), 'n': 'private'}],
        },
      });
      expect((((out['wellness'] as Map)['naps'] as List).single as Map).keys, isNot(contains('n')));
    });
  });

  group('Health Connect', () {
    test('night and nap are recognised and the hours are hours', () {
      phoneBrings([phone(_at(1, 23), _at(0, 6)), phone(_at(0, 15), _at(0, 15, 30))]);
      final d = fit.daySleepOn(today);
      expect((d.nightMin, d.napMin, d.hours, d.phoneNap), (420, 30, 7.5, true));
      expect(fit.averageSleep(7), 7.5);
      expect(fit.awardValue(AwardId.rested7), 1);
    });

    test('a nap from the phone alone is no night', () {
      phoneBrings([phone(_at(0, 15), _at(0, 16))]);
      expect(fit.sleepHoursOn(today), isNull);
      expect(fit.daySleepOn(today).napOnly, isTrue);
      expect(fit.awardValue(AwardId.sleep7), 0);
    });

    test('what the person typed is never doubled', () {
      phoneBrings([phone(_at(1, 23), _at(0, 6)), phone(_at(0, 15), _at(0, 15, 30))]);
      fit.saveSleep(bed: _at(1, 23, 30), wake: _at(0, 6, 30));
      expect(fit.sleepHoursOn(today), 7.5, reason: 'typed night, plus the nap only the phone knows');
      fit.addNap(today, 20);
      expect(fit.sleepHoursOn(today), closeTo(7.33, 0.01), reason: 'the typed nap replaces the one of the phone');
    });

    test('a night in two pieces around midnight belongs to the morning', () {
      final rows = [phone(_at(1, 22), _at(1, 23, 50)), phone(_at(0, 0, 10), _at(0, 6))];
      phoneBrings(rows);
      expect(HealthMetrics.byDay(HealthMetric.sleep, rows), {HealthMetrics.dayKey(today): [460]});
      expect(fit.daySleepOn(shiftDays(today, -1)).napMin, 0);
    });

    test('the pieces are saved, and older data without them still counts', () {
      phoneBrings([phone(_at(1, 23), _at(0, 6)), phone(_at(0, 15), _at(0, 15, 30))]);
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.daySleepOn(today).napMin, 30);
      fit.sleepSpans.clear();
      expect((fit.daySleepOn(today).hours, fit.daySleepOn(today).napMin), (7.5, 0));
    });
  });

  test('missions count the whole day, a nap alone is not a sleep note', () {
    final week = MissionWeek(today, shiftDays(today, 1), const []);
    fit.saveSleep(bed: _at(1, 23), wake: _at(0, 5));
    expect(fit.missionValue(week, const Mission(MissionKind.sleep, 1, MissionTier.easy)), 0);
    fit.addNap(today, 60);
    expect(fit.missionValue(week, const Mission(MissionKind.sleep, 1, MissionTier.easy)), 1);
    fit.deleteSleep(fit.sleepOn(today)!);
    expect(fit.missionValue(week, const Mission(MissionKind.sleepLog, 1, MissionTier.easy)), 0);
  });

  for (final (w, h, scale) in const [(320.0, 640.0, 1.6), (360.0, 780.0, 1.3), (393.0, 852.0, 1.0)]) {
    testWidgets('add, edit, undo and overlap at ${w.toInt()} with text $scale', (tester) async {
      tester.view
        ..physicalSize = Size(w, h)
        ..devicePixelRatio = 1
        ..padding = const FakeViewPadding(top: 28, bottom: 48)
        ..viewPadding = const FakeViewPadding(top: 28, bottom: 48);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      Future<void> tapOn(Finder f) async {
        await Scrollable.ensureVisible(tester.element(f.last), alignment: 0.5);
        await settle();
        await tester.tap(f.last);
        await settle();
      }

      night(0, 2);
      fit.saveMood(4);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      fit.goWellness();
      await settle();

      await tapOn(find.widgetWithText(GhostButton, titleCase(t.napAdd)));
      await tapOn(find.widgetWithText(AnswerChip, '30 min'));
      expect((fit.napLog.single.minutes, fit.sleepHoursOn(today)), (30, 5.0));
      expect(find.text(t.napToday('5h 0m')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('^Nap, 30 min')), findsWidgets);
      await tester.tap(find.text(t.undo));
      await settle();
      expect(fit.napLog, isEmpty);

      showSleepSheet(tester.element(find.byType(WellnessScreen)), entry: fit.sleepOn(today));
      await settle();
      await tapOn(find.descendant(of: find.byType(SleepSheet), matching: find.widgetWithText(GhostButton, titleCase(t.napAdd))));
      await tapOn(find.descendant(of: find.byType(SleepSheet), matching: find.widgetWithText(AnswerChip, '1h 30m')));
      expect(find.descendant(of: find.byType(SleepSheet), matching: find.text('6h 0m')), findsOneWidget);
      Navigator.of(tester.element(find.byType(SleepSheet))).pop();
      await settle();

      final nap = fit.napLog.single;
      showNapSheet(tester.element(find.byType(WellnessScreen)), today, entry: nap);
      await settle();
      await tapOn(find.descendant(of: find.byType(NapSheet), matching: find.widgetWithText(AnswerChip, '20 min')));
      expect((fit.napLog.single.id, fit.napLog.single.minutes), (nap.id, 20));
      showNapSheet(tester.element(find.byType(WellnessScreen)), today, entry: fit.napLog.single);
      await settle();
      await tapOn(find.descendant(of: find.byType(NapSheet), matching: find.text(t.wellDelete)));
      expect(fit.napLog, isEmpty);

      final clash = _sleep('c', _at(0, 12), _at(0, 13), nap: true);
      for (final join in [false, true]) {
        showNapSheet(tester.element(find.byType(WellnessScreen)), today, entry: clash);
        await settle();
        await tapOn(find.descendant(of: find.byType(NapSheet), matching: find.text(t.wellSave)));
        expect(find.text(t.napClashTitle), findsOneWidget);
        await tester.tap(find.text(titleCase(join ? t.napClashJoin(sleepTimes((from: _at(0, 8), to: _at(0, 13)))) : t.napClashChange)));
        await settle();
        expect(fit.sleepHoursOn(today), join ? 5.0 : 4.5);
        if (!join) {
          Navigator.of(tester.element(find.byType(NapSheet))).pop();
          await settle();
        }
      }
      expect((fit.napLog.length, fit.sleepOn(today)!.quality), (0, 2));

      fit.deleteSleep(fit.sleepOn(today)!);
      await settle();
      showSleepSheet(tester.element(find.byType(WellnessScreen)));
      await settle();
      await tapOn(find.text(t.napOnly));
      await tapOn(find.descendant(of: find.byType(NapSheet), matching: find.widgetWithText(AnswerChip, '30 min')));
      expect(fit.sleepHoursOn(today), isNull);
      expect(find.text(t.napNoNight('30 min')), findsOneWidget);
      expect(find.text(t.wellSleepAsk), findsWidgets);
      final tile = logTiles(tester.element(find.byType(WellnessScreen)), today).firstWhere((x) => x.label == t.wellSleep);
      expect(tile.value, 'Nap 30 min');
      semantics.dispose();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
