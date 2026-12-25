import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/cycle.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/cycle_reminder.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/wear/wear_sync.dart';
import 'package:gymmane/widgets/cycle_calendar.dart';
import 'package:gymmane/widgets/cycle_lap.dart';
import 'package:gymmane/widgets/cycle_parts.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/cycle_sheets.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

DateTime d(int y, int m, int day) => DateTime.utc(y, m, day);

CycleLog logOf(DateTime first, List<int> lengths, {int bleed = 5, CycleLife life = CycleLife.natural, bool lastOpen = false}) {
  final log = CycleLog()..setLife(life, first);
  var at = first;
  for (var i = 0; i <= lengths.length; i++) {
    log.periods.add(CyclePeriod(at, end: i == lengths.length && lastOpen ? null : cycleShift(at, bleed - 1)));
    if (i < lengths.length) at = cycleShift(at, lengths[i]);
  }
  return log;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('dates', () {
    test('a day is only a date, whatever the clock or the time zone says', () {
      expect(cycleDayFrom('2026-03-29T23:30:00.000Z'), d(2026, 3, 29));
      expect(cycleDayFrom('2026-03-29T00:10:00+05:30'), d(2026, 3, 29));
      expect(cycleDate(DateTime(2026, 3, 29, 23, 59)), d(2026, 3, 29));
      expect(cycleDays(cycleDate(DateTime(2026, 3, 28)), cycleDate(DateTime(2026, 3, 30))), 2);
      expect(cycleDayFrom('2026-02-30'), isNull);
      expect(cycleDayFrom(12), isNull);
    });

    test('leap day and new year are counted', () {
      expect(cycleDays(d(2028, 2, 28), d(2028, 3, 1)), 2);
      final log = logOf(d(2027, 12, 6), [28, 28, 28], lastOpen: true);
      expect([for (final p in log.periods) cycleDayText(p.start)], ['2027-12-06', '2028-01-03', '2028-01-31', '2028-02-28']);
      expect([for (final s in log.spans) s.length], [28, 28, 28]);
      final (g, _) = log.guess(d(2028, 2, 29));
      expect(g!.likely, d(2028, 3, 27));
      expect(log.phaseOn(d(2028, 2, 29), today: d(2028, 2, 29)), CyclePhase.period);
    });
  });

  group('the next period', () {
    test('comes from the own last cycles, with their spread', () {
      final log = logOf(d(2026, 1, 1), [27, 30, 28, 29]);
      final (g, why) = log.guess(d(2026, 4, 30));
      expect(why, isNull);
      expect((g!.low, g.usual, g.high, g.cycles), (27, 29, 30, 4));
      expect(g.early, cycleShift(log.periods.last.start, 27));
    });

    test('only the last six cycles count', () {
      final log = logOf(d(2025, 1, 1), [40, 40, 26, 26, 26, 26, 26, 26]);
      final (g, _) = log.guess(cycleShift(log.periods.last.start, 3));
      expect((g!.low, g.usual, g.high), (25, 26, 27));
    });

    test('ovulation is counted back from it, not day 14 of every cycle', () {
      for (final (length, day) in [(21, 7), (28, 14), (35, 21)]) {
        final log = logOf(d(2026, 1, 1), [length, length, length]);
        final last = log.periods.last.start;
        final (g, _) = log.guess(last);
        final (from, to) = g!.ovulation!;
        expect((cycleDays(last, from), cycleDays(last, to)), (day - 2, day + 2));
        expect(log.phaseOn(cycleShift(last, day), today: last), CyclePhase.ovulation);
        expect(log.phaseOn(cycleShift(last, day + 5), today: last), CyclePhase.luteal);
      }
    });

    test('ring, text and calendar show the same days', () {
      final logs = [
        logOf(d(2026, 1, 1), [27, 29, 28, 30, 28]),
        logOf(d(2026, 1, 1), [28, 28, 28]),
        logOf(d(2026, 1, 1), [22, 36, 24, 23]),
        logOf(d(2026, 1, 1), [20, 21, 19], bleed: 8),
        logOf(d(2026, 1, 1), [33]),
        logOf(d(2026, 1, 1), [], lastOpen: true)..length = 28,
        logOf(d(2026, 1, 1), [], bleed: 9)..length = 16,
      ];
      for (final log in logs) {
        final last = log.periods.last.start;
        for (final today in [last, cycleShift(last, 12)]) {
          final g = log.guess(today).$1!;
          final ring = [
            for (final (phase, from, to) in g.parts)
              if (phase == CyclePhase.ovulation)
                for (var o = from; o < to; o++) cycleShift(last, o),
          ];
          final calendar = [
            for (var o = 0; o <= g.high; o++)
              if (log.phaseOn(cycleShift(last, o), today: today) == CyclePhase.ovulation) cycleShift(last, o),
          ];
          final text = [
            if (g.ovulation case (final from, final to))
              for (var x = from; !x.isAfter(to); x = cycleShift(x, 1)) x,
          ];
          expect(ring, text);
          expect(calendar, text);
        }
      }
      final (from, to) = logs.first.guess(logs.first.periods.last.start).$1!.ovulation!;
      expect(cycleDays(from, to) + 1, 6);
    });

    test('few cycles give a wider range, none give none', () {
      final one = logOf(d(2026, 1, 1), [28]);
      final (a, _) = one.guess(d(2026, 2, 1));
      expect((a!.low, a.high), (25, 31));
      final typed = logOf(d(2026, 1, 1), [])..length = 30;
      final (b, _) = typed.guess(d(2026, 1, 2));
      expect((b!.low, b.usual, b.high, b.cycles), (26, 30, 34, 0));
      expect(logOf(d(2026, 1, 1), []).guess(d(2026, 1, 2)), (null, CycleSilence.few));
      expect(CycleLog().guess(d(2026, 1, 2)), (null, CycleSilence.noStart));
    });

    test('very uneven cycles get no date, but the day still counts', () {
      final log = logOf(d(2026, 1, 1), [22, 41, 30]);
      final last = log.periods.last.start;
      expect(log.guess(last), (null, CycleSilence.uneven));
      expect(log.phaseOn(cycleShift(last, 2), today: cycleShift(last, 2)), CyclePhase.period);
      expect(log.phaseOn(cycleShift(last, 12), today: cycleShift(last, 12)), isNull);
    });

    test('an irregular cycle needs three full cycles', () {
      final log = logOf(d(2026, 1, 1), [26, 33], life: CycleLife.irregular)..length = 30;
      expect(log.guess(log.periods.last.start), (null, CycleSilence.few));
      final more = logOf(d(2026, 1, 1), [26, 33, 30], life: CycleLife.irregular);
      expect(more.guess(more.periods.last.start).$1!.usual, 30);
    });

    test('late is counted from the end of the range and later the app goes quiet', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28]);
      final last = log.periods.last.start;
      expect(log.lateBy(cycleShift(last, 29)), 0);
      expect(log.lateBy(cycleShift(last, 32)), 3);
      expect(log.phaseOn(cycleShift(last, 32), today: cycleShift(last, 32)), isNull);
      expect(log.guess(cycleShift(last, 60)), (null, CycleSilence.old));
    });

    test('a forgotten period does not count as one long cycle', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 70, 28]);
      expect([for (final s in log.spans) s.length], [28, 28, 28]);
    });

    test('days before a period can be PMS days', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28]);
      final last = log.periods.last.start;
      expect(log.pmsOn(cycleShift(last, 20), today: last), isFalse);
      expect(log.pmsOn(cycleShift(last, 22), today: last), isTrue);
      expect(log.pmsOn(cycleShift(d(2026, 1, 1), 25), today: last), isTrue);
    });
  });

  group('logging', () {
    test('a forgotten end is guessed and asked about', () {
      final log = CycleLog()..start(d(2026, 5, 1), today: d(2026, 5, 1));
      final p = log.periods.single;
      expect(log.assumedEnd(p), d(2026, 5, 5));
      expect(log.endAskDue(d(2026, 5, 6)), isFalse);
      expect(log.endAskDue(d(2026, 5, 7)), isTrue);
      expect(log.phaseOn(d(2026, 5, 7), today: d(2026, 5, 7)), isNot(CyclePhase.period));
      log.stillGoing(d(2026, 5, 7));
      expect(log.endAskDue(d(2026, 5, 8)), isFalse);
      expect(log.phaseOn(d(2026, 5, 7), today: d(2026, 5, 8)), CyclePhase.period);
      expect(log.end(d(2026, 5, 8), today: d(2026, 5, 8)), isTrue);
      expect(log.usualBleed, 8);
      expect(log.endAskDue(d(2026, 5, 20)), isFalse);
    });

    test('nobody is asked about an end from the setup or weeks ago', () {
      final log = CycleLog()..start(d(2026, 5, 1), today: d(2026, 5, 12), past: true);
      expect(log.endAskDue(d(2026, 5, 12)), isFalse);
      expect(log.openOn(d(2026, 5, 12)), isNull);
      final old = CycleLog()..start(d(2026, 5, 1), today: d(2026, 5, 1));
      expect(old.endAskDue(d(2026, 5, 25)), isFalse);
    });

    test('logged flow makes an open period longer', () {
      final log = CycleLog()..start(d(2026, 5, 1), today: d(2026, 5, 1));
      for (var i = 0; i < 7; i++) {
        log.setDay(d(2026, 5, 1 + i), const CycleDay(flow: CycleFlow.light));
      }
      expect(log.assumedEnd(log.periods.single), d(2026, 5, 7));
      expect(log.loggedBleeding(d(2026, 5, 6)), isTrue);
    });

    test('two starts close together are one period', () {
      final log = CycleLog()..start(d(2026, 5, 1), today: d(2026, 5, 20));
      log.end(d(2026, 5, 3), today: d(2026, 5, 20));
      expect(log.start(d(2026, 5, 6), today: d(2026, 5, 20)), CycleStarted.joined);
      expect(log.periods, hasLength(1));
      expect(log.loggedEnd(log.periods.single), d(2026, 5, 6));
      expect(log.start(d(2026, 4, 29), today: d(2026, 5, 20)), CycleStarted.moved);
      expect(log.periods.single.start, d(2026, 4, 29));
      expect(log.start(d(2026, 4, 29), today: d(2026, 5, 20)), CycleStarted.same);
      expect(log.start(d(2026, 5, 11), today: d(2026, 5, 20)), CycleStarted.added);
      expect(log.spans, isEmpty);
      expect(log.start(d(2026, 5, 21), today: d(2026, 5, 20)), CycleStarted.future);
    });

    test('a period can be added in the past, changed and removed', () {
      final log = logOf(d(2026, 1, 1), [56]);
      expect(log.start(d(2026, 1, 29), today: d(2026, 3, 1)), CycleStarted.added);
      expect([for (final s in log.spans) s.length], [28, 28]);
      expect(log.end(d(2026, 2, 3), today: d(2026, 3, 1)), isTrue);
      expect(log.periods[1].end, d(2026, 2, 3));
      log.remove(log.periods[1]);
      expect(log.periods, hasLength(2));
      expect(log.end(d(2025, 12, 1), today: d(2026, 3, 1)), isFalse);
    });

    test('a day without anything is not kept', () {
      final log = CycleLog()..setDay(d(2026, 1, 1), const CycleDay(note: 'x'));
      log.setDay(d(2026, 1, 1), const CycleDay());
      expect(log.days, isEmpty);
    });
  });

  group('the situation', () {
    test('nothing is estimated without a natural cycle', () {
      for (final life in [CycleLife.hormonal, CycleLife.pregnant, CycleLife.menopause]) {
        final log = logOf(d(2026, 1, 1), [28, 28, 28], life: life)..length = 28;
        final last = log.periods.last.start;
        expect(log.guess(last), (null, CycleSilence.life));
        expect(log.phaseOn(cycleShift(last, 14), today: cycleShift(last, 14)), isNull);
        expect(log.phaseOn(last, today: last), CyclePhase.period);
        expect(log.spans, isEmpty);
      }
    });

    test('cycles on the pill do not count after it', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28], life: CycleLife.hormonal);
      log.setLife(CycleLife.natural, d(2026, 4, 1));
      expect(log.guess(d(2026, 4, 2)), (null, CycleSilence.noStart));
      log.start(d(2026, 4, 30), today: d(2026, 4, 30));
      expect(log.guess(d(2026, 4, 30)), (null, CycleSilence.few));
      log.start(d(2026, 6, 1), today: d(2026, 6, 1));
      expect(log.guess(d(2026, 6, 1)).$1!.usual, 32);
    });

    test('a wrong tap in the settings loses nothing', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28]);
      final before = log.guess(d(2026, 3, 30)).$1!.usual;
      log.setLife(CycleLife.hormonal, d(2026, 3, 30));
      log.setLife(CycleLife.natural, d(2026, 3, 30));
      expect(log.lives, hasLength(1));
      log.setLife(CycleLife.pregnant, d(2026, 3, 30));
      log.setLife(CycleLife.natural, d(2026, 4, 2));
      expect(log.guess(d(2026, 4, 3)).$1!.usual, before);
    });

    test('from natural to a copper coil the cycles go on', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28])..setLife(CycleLife.copper, d(2026, 3, 28));
      expect(log.guess(d(2026, 3, 30)).$1!.cycles, 3);
    });
  });

  group('when to ask a doctor', () {
    List<CycleAlert> of(CycleLog log, DateTime today, {int? age}) => log.alerts(today: today, age: age);

    test('an ordinary log says nothing', () {
      final log = logOf(d(2026, 1, 1), [27, 29, 28, 30]);
      expect(of(log, cycleShift(log.periods.last.start, 10)), isEmpty);
      expect(of(CycleLog(), d(2026, 1, 1)), isEmpty);
    });

    test('often short or long, with a wider range for teenagers', () {
      final short = logOf(d(2026, 1, 1), [19, 20, 27]);
      expect(of(short, short.periods.last.start), [CycleAlert.shortCycles]);
      final long = logOf(d(2026, 1, 1), [38, 40, 30]);
      expect(of(long, long.periods.last.start, age: 30), [CycleAlert.longCycles]);
      expect(of(long, long.periods.last.start, age: 15), isEmpty);
      final once = logOf(d(2026, 1, 1), [40, 28, 29, 28]);
      expect(of(once, once.periods.last.start), isEmpty);
    });

    test('long bleeding: once over 8 days, or twice over 7', () {
      final nine = logOf(d(2026, 1, 1), []);
      nine.end(d(2026, 1, 9), today: d(2026, 1, 9));
      expect(of(nine, d(2026, 1, 9)), [CycleAlert.longBleeding]);
      final eight = logOf(d(2026, 1, 1), [], bleed: 8);
      expect(of(eight, d(2026, 1, 9)), isEmpty);
      final twice = logOf(d(2026, 1, 1), [28], bleed: 8);
      expect(of(twice, d(2026, 2, 10)), [CycleAlert.longBleeding]);
    });

    test('a guessed end never counts as long bleeding', () {
      final log = CycleLog()
        ..bleed = 10
        ..start(d(2026, 1, 1), today: d(2026, 1, 1));
      expect(of(log, d(2026, 1, 14)), isEmpty);
    });

    test('bleeding between periods, not a single spot and not next to a period', () {
      final log = logOf(d(2026, 1, 1), [28]);
      log.setDay(d(2026, 1, 15), const CycleDay(flow: CycleFlow.spotting));
      log.setDay(d(2026, 1, 28), const CycleDay(flow: CycleFlow.spotting));
      log.setDay(d(2026, 1, 7), const CycleDay(flow: CycleFlow.light));
      expect(of(log, d(2026, 2, 1)), isEmpty);
      log.setDay(d(2026, 1, 16), const CycleDay(flow: CycleFlow.light));
      expect(of(log, d(2026, 2, 1)), [CycleAlert.between]);
    });

    test('three months without a period, unless there is a known reason', () {
      final log = logOf(d(2026, 1, 1), [28]);
      final last = log.periods.last.start;
      expect(of(log, cycleShift(last, 89)), isEmpty);
      expect(of(log, cycleShift(last, 90)), [CycleAlert.noPeriod]);
      log.setLife(CycleLife.pregnant, cycleShift(last, 60));
      expect(of(log, cycleShift(last, 90)), isEmpty);
    });

    test('bleeding a year after the last one, and bleeding in pregnancy', () {
      final log = logOf(d(2024, 1, 1), [], life: CycleLife.menopause);
      log.setDay(d(2025, 6, 1), const CycleDay(flow: CycleFlow.spotting));
      expect(of(log, d(2025, 6, 2), age: 54), [CycleAlert.afterMenopause]);
      final baby = CycleLog()..setLife(CycleLife.pregnant, d(2026, 1, 1));
      baby.setDay(d(2026, 2, 1), const CycleDay(flow: CycleFlow.spotting));
      expect(of(baby, d(2026, 2, 1)), [CycleAlert.pregnantBleeding]);
      expect(of(baby, d(2026, 3, 1)), isEmpty);
    });

    test('very heavy bleeding and strong pain', () {
      final log = logOf(d(2026, 1, 1), []);
      log.setDay(d(2026, 1, 2), const CycleDay(flow: CycleFlow.heavy, signs: {kSignSoaking, 'cramps', kSignStrongPain}));
      expect(of(log, d(2026, 1, 3)), [CycleAlert.strongPain, CycleAlert.veryHeavy]);
      expect(of(log, d(2026, 2, 20)), isEmpty);
      final heavy = logOf(d(2026, 1, 1), [28]);
      for (final p in heavy.periods) {
        for (var i = 0; i < 3; i++) {
          heavy.setDay(cycleShift(p.start, i), const CycleDay(flow: CycleFlow.heavy));
        }
      }
      expect(of(heavy, d(2026, 2, 3)), [CycleAlert.veryHeavy]);
    });
  });

  group('own patterns', () {
    test('wait for three full cycles', () {
      expect(CyclePatterns.of(logOf(d(2026, 1, 1), [28, 28]), {}), isNull);
    });

    test('about the same is a valid result', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28]);
      final p = CyclePatterns.of(log, {CycleMetric.sleep: (day) => 7.5 + day.day % 2 * 0.2, CycleMetric.mood: (_) => null})!;
      expect(p.metrics.single.same, isTrue);
      expect(p.cycles, 3);
    });

    test('a real difference and a symptom in one phase are named', () {
      final log = logOf(d(2026, 1, 1), [28, 28, 28]);
      final today = log.periods.last.start;
      for (final p in log.periods.take(3)) {
        for (var i = 0; i < 2; i++) {
          log.setDay(cycleShift(p.start, i), const CycleDay(signs: {'cramps'}));
        }
        for (final i in [1, 9, 14, 22]) {
          final day = cycleShift(p.start, i);
          log.setDay(day, CycleDay(signs: {...?log.days[day]?.signs, 'cravings'}));
        }
      }
      final found = CyclePatterns.of(log, {
        CycleMetric.mood: (day) => log.phaseOn(day, today: today) == CyclePhase.luteal ? 3 : 4,
      })!;
      expect((found.metrics.single.high == CyclePhase.luteal, found.metrics.single.low), (false, CyclePhase.luteal));
      expect(found.signs.firstWhere((s) => s.sign == CycleSign.cramps).phase, CyclePhase.period);
      expect(found.signs.firstWhere((s) => s.sign == CycleSign.cravings).phase, isNull);
    });
  });

  test('water weight is only mentioned around a period and only for a real jump', () {
    final log = logOf(d(2026, 1, 1), [28, 28, 28]);
    final last = log.periods.last.start;
    List<(DateTime, double)> w(int day, double kg) =>
        [(cycleShift(last, day - 12), 60), (cycleShift(last, day - 8), 60.1), (cycleShift(last, day), kg)];
    expect(cycleWaterWeight(log, w(25, 60.8), today: cycleShift(last, 25)), isTrue);
    expect(cycleWaterWeight(log, w(25, 60.2), today: cycleShift(last, 25)), isFalse);
    expect(cycleWaterWeight(log, w(12, 60.8), today: cycleShift(last, 12)), isFalse);
    expect(cycleWaterWeight(log, w(25, 60.8), today: cycleShift(last, 29)), isFalse);
  });

  test('broken or unknown data never breaks loading', () {
    final log = CycleLog()
      ..load({
        'len': 'x',
        'per': 900,
        'life': [{'d': '2026-01-01', 'v': 'martian'}, 3],
        'periods': [{'d': 'no'}, {'d': '2026-02-01', 'e': '2026-01-01'}, {'d': '2026-02-01'}, null],
        'days': [{'d': '2026-02-01', 'f': 99, 's': ['cramps', 'fromTheFuture', 4], 'n': 5}, {'d': '2026-02-02'}],
      });
    expect((log.length, log.bleed, log.life), (null, kLongestBleed, CycleLife.natural));
    expect(log.periods.single.end, isNull);
    expect(log.days.values.single.signs, {'cramps', 'fromTheFuture'});
    log.load('nonsense');
    expect(log.isEmpty, isTrue);
  });

  group('in the app', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.gamification = false;
      fit.setLanguage('en');
    });

    DateTime ago(int n) => cycleShift(fit.cycleToday, -n);

    void threeCycles({int day = 11}) {
      fit.switchCycleOn(life: CycleLife.natural);
      fit.changeCycle((c) {
        for (var i = 4; i >= 0; i--) {
          c.start(ago(day + 28 * i), today: fit.cycleToday);
          if (i > 0 || day > 5) c.end(ago(day + 28 * i - 4), today: fit.cycleToday);
        }
        c.setDay(ago(day - 1), const CycleDay(flow: CycleFlow.heavy, signs: {'cramps'}, note: 'private words'));
      });
    }

    test('off until switched on, and saved and restored whole', () {
      expect(fit.cycleOn, isFalse);
      expect(fit.toJson().containsKey('cycle'), isFalse);
      threeCycles();
      fit
        ..setCycleQuiet(true)
        ..setCycleRemind(true)
        ..setCycleUsual(length: 29, bleed: 4);
      final saved = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      fit.resetAllData();
      expect((fit.cycleOn, fit.cycle.isEmpty, fit.cycleRemind), (false, true, false));
      expect(fit.tryApplyBackup(saved), isTrue);
      expect(jsonEncode(fit.toJson()['cycle']), jsonEncode(saved['cycle']));
      expect((fit.cycle.periods.length, fit.cycleQuiet, fit.cycleRemind), (5, true, true));
    });

    test('an old backup without a cycle loads, and an old app only skips the new part', () {
      final old = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      expect(fit.tryApplyBackup(old), isTrue);
      expect(fit.cycleOn, isFalse);
    });

    test('one button deletes only the cycle', () {
      threeCycles();
      fit.addBodyweight(60);
      fit.deleteCycle();
      expect(fit.cycleJson(), {'asked': true});
      expect(fit.bodyweight, hasLength(1));
      expect(fit.cycleOfferDue, isFalse);
    });

    test('two phones merge their logs by day', () {
      threeCycles();
      final a = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final b = jsonDecode(jsonEncode(a)) as Map<String, dynamic>;
      ((b['cycle'] as Map)['days'] as List).add({'d': cycleDayText(ago(2)), 's': ['tired']});
      final merged = mergeStates(a, b, incomingNewer: true);
      expect(((merged['cycle'] as Map)['days'] as List), hasLength(2));
      expect(((merged['cycle'] as Map)['periods'] as List), hasLength(5));
    });

    test('the log stays out of the watch, the AI text, the CSV and the plan', () {
      fit.sessions.add(LoggedSession(DateTime.now(), 1800, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)])]));
      final before = [fit.planRequestText(), fit.exportCsv()];
      threeCycles();
      expect([fit.planRequestText(), fit.exportCsv()], before);
      expect(slimForWatch(fit.toJson()).containsKey('cycle'), isFalse);
    });

    test('the reminder is off by default and says nothing about a period', () {
      threeCycles();
      expect(fit.cycleNoteAt, isNull);
      fit.setCycleRemind(true);
      final at = fit.cycleNoteAt!;
      expect(cycleDate(at), cycleShift(fit.cycle.guess(fit.cycleToday).$1!.early, -1));
      expect(CycleReminder.instance.plannedFor, at);
      expect(CycleReminder.instance.title, 'StrideLift: a note for you');
      for (final word in ['period', 'cycle', 'bleed']) {
        expect('${t.cycNotif} ${t.cycNotifChannel} ${t.cycNotifChannelWhy}'.toLowerCase(), isNot(contains(word)));
      }
      fit.setCycleLife(CycleLife.hormonal);
      expect(CycleReminder.instance.plannedFor, isNull);
    });

    test('offered to women once, never pushed on anyone', () {
      fit.sessions.add(LoggedSession(DateTime.now(), 1800, []));
      expect((fit.cycleForMe, fit.cycleOfferDue), (false, false));
      fit.updateProfile(sex: 'female');
      expect((fit.cycleForMe, fit.cycleOfferDue), (true, true));
      fit.declineCycle();
      expect((fit.cycleForMe, fit.cycleOfferDue), (true, false));
    });

    test('a doctor note can be closed and stays closed for a while', () {
      threeCycles();
      fit.changeCycle((c) => c.setDay(ago(1), const CycleDay(signs: {'cramps', kSignStrongPain})));
      expect(fit.cycleAlert, CycleAlert.strongPain);
      expect(fit.cycleWantsEasy, isFalse);
      fit.closeCycleAlert(CycleAlert.strongPain);
      expect(fit.cycleAlert, isNull);
      fit.changeCycle((c) => c.setDay(fit.cycleToday, const CycleDay(signs: {'tired'})));
      expect(fit.cycleWantsEasy, isTrue);
    });

    test('undo brings back the log', () {
      threeCycles();
      final before = jsonEncode(fit.cycleJson());
      final undo = fit.cycleUndo();
      fit.changeCycle((c) => c.start(fit.cycleToday, today: fit.cycleToday));
      undo();
      expect(jsonEncode(fit.cycleJson()), before);
    });

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 250));
      }
    }

    Future<void> scrollThrough(WidgetTester tester) async {
      final list = find.byType(Scrollable).evaluate().map((e) => (e as StatefulElement).state as ScrollableState).firstWhere((s) => s.position.axis == Axis.vertical);
      for (var y = 0.0; y < list.position.maxScrollExtent; y += 300) {
        list.position.jumpTo(y);
        await tester.pump(const Duration(milliseconds: 120));
        expect(tester.takeException(), isNull);
      }
      list.position.jumpTo(0);
      await tester.pump(const Duration(milliseconds: 120));
    }

    for (final (size, scale) in [(const Size(320, 640), 1.6), (const Size(360, 780), 1.3)]) {
      testWidgets('every screen fits ${size.width.toInt()} at text $scale', (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);
        await tester.pumpWidget(const GymManeApp());
        fit.goCycle();
        await settle(tester);
        expect(tester.takeException(), isNull);
        expect(find.text(t.cycSwitchOn), findsNothing);
        await tester.tap(find.text(t.cycLifeNatural));
        await settle(tester);
        await scrollThrough(tester);
        await tester.scrollUntilVisible(find.text(t.cycSwitchOn), 200, scrollable: find.byType(Scrollable).first);
        await tester.ensureVisible(find.text(t.cycSwitchOn));
        await settle(tester);
        await tester.tap(find.text(t.cycSwitchOn));
        await settle(tester);
        expect(fit.cycleOn, isTrue);
        await scrollThrough(tester);

        for (final life in CycleLife.values) {
          fit.changeCycle((c) => c.clear());
          threeCycles();
          fit.setCycleLife(life);
          await settle(tester);
          await scrollThrough(tester);
        }
        fit.setCycleLife(CycleLife.natural);
        fit.changeCycle((c) => c
          ..clear()
          ..start(ago(8), today: fit.cycleToday));
        await settle(tester);
        expect(find.text(t.cycEndAsk), findsOneWidget);
        expect(tester.takeException(), isNull);

        final context = tester.element(find.byType(CycleLap));
        for (final open in [
          () => showCycleSettings(context),
          () => showCyclePhasesSheet(context),
          () => showCycleDaySheet(context, fit.cycleToday),
        ]) {
          open();
          await settle(tester);
          expect(tester.takeException(), isNull);
          Navigator.of(tester.element(find.byType(AppSheet))).pop();
          await settle(tester);
        }
        fit.goHome();
        await settle(tester);
        await tester.scrollUntilVisible(find.byType(CycleHomeCard), 200, scrollable: find.byType(Scrollable).first);
        expect(find.byType(CycleHomeCard), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 10));
      });
    }

    testWidgets('one tap starts a period, one tap ends it, and Home can stay silent', (tester) async {
      tester.view.physicalSize = const Size(393, 2600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      fit.switchCycleOn(life: CycleLife.natural, length: 28);
      await tester.pumpWidget(const GymManeApp());
      fit.goCycle();
      await settle(tester);
      await tester.tap(find.text(t.cycStarted));
      await settle(tester);
      expect(fit.cycle.periods.single.start, fit.cycleToday);
      await tester.tap(find.widgetWithText(GoButton, t.cycEnded));
      await settle(tester);
      expect(fit.cycle.periods.single.end, fit.cycleToday);
      final (from, to) = fit.cycle.guess(fit.cycleToday).$1!.ovulation!;
      final words = t.cycOvulationRange(cycleRangeText(from, to));
      expect(find.text(words), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp('${t.cycRingLabel(1)}.*${RegExp.escape(words)}')), findsOneWidget);
      await tester.tap(find.text(t.cycCramps));
      await settle(tester);
      expect(fit.cycle.days[fit.cycleToday]!.has(CycleSign.cramps), isTrue);
      expect(find.text(t.cycEasy), findsOneWidget);
      expect(find.byType(CycleCalendar, skipOffstage: false), findsOneWidget);
      fit.goHome();
      await settle(tester);
      expect(find.textContaining(t.cycPeriod, skipOffstage: false), findsWidgets);
      fit.setCycleQuiet(true);
      await settle(tester);
      final card = find.byType(CycleHomeCard, skipOffstage: false);
      final shown = tester.widgetList<Text>(find.descendant(of: card, matching: find.byType(Text), skipOffstage: false));
      expect([for (final w in shown) w.data], [t.cycTitle]);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  });
}
