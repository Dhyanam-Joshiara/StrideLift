import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'run_tracker_test.dart' show FakeSource;

class _NoJournal implements RunJournal {
  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) async {}
  @override
  Future<void> step(int index, double fromSec, double fromMeters) async {}
  @override
  Future<void> sample(s) async {}
  @override
  Future<void> auto({required DateTime at, DateTime? stoppedAt}) async {}

  @override
  Future<void> mark({required bool paused, required DateTime at}) async {}
  @override
  Future<SavedRun?> read() async => null;
  @override
  Future<void> clear() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
  });

  group('interval plan', () {
    test('steps run warm-up, repeats with rests between them, cool-down', () {
      const p = IntervalPlan(id: 'walkrun', warmSec: 60, reps: 3, workSec: 30, restSec: 20, coolSec: 40);
      expect([for (final s in p.steps) (s.kind.name, s.sec, s.rep)], [
        ('warmup', 60, 0),
        ('work', 30, 1),
        ('rest', 20, 1),
        ('work', 30, 2),
        ('rest', 20, 2),
        ('work', 30, 3),
        ('cooldown', 40, 0),
      ]);
    });

    test('a late tick still lands on the right step without drifting', () {
      final g = IntervalGuide(const IntervalPlan(id: 'walkrun', warmSec: 60, reps: 2, workSec: 30, restSec: 20, coolSec: 0));
      expect(g.advance(59.9, 0), isFalse);
      expect(g.advance(61, 0), isTrue);
      expect(g.step!.kind, RunStepKind.work);
      expect(g.leftSec(61), 29);
      expect(g.advance(111, 0), isTrue);
      expect((g.step!.kind, g.step!.rep, g.leftSec(111)), (RunStepKind.work, 2, 29));
      expect(g.advance(500, 0), isTrue);
      expect((g.finished, g.step, g.progress(500, 0)), (true, null, 1));
      expect(g.advance(900, 0), isFalse);
    });

    test('distance repeats end on metres and the rest starts from then', () {
      final g = IntervalGuide(
          const IntervalPlan(id: 'speed', warmSec: 0, reps: 2, workSec: 0, workMeters: 400, restSec: 90, coolSec: 0));
      expect(g.advance(200, 399), isFalse);
      expect(g.leftMeters(399), 1);
      expect(g.advance(201, 403), isTrue);
      expect((g.step!.kind, g.leftSec(201)), (RunStepKind.rest, 90));
      expect(g.advance(291, 500), isTrue);
      expect(g.leftMeters(500), 400);
    });

    test('settings are kept in bounds, saved and restored', () {
      final p = IntervalPlan.presets[1].copyWith(reps: 99, work: 5, restSec: -4);
      expect((p.reps, p.workMeters, p.workSec, p.restSec), (30, 100, 0, 0));
      fit.setRunPlan(IntervalPlan.presets[1].copyWith(reps: 9));
      final saved = fit.toJson();
      fit.persistNow();
      fit.setRunPlan(null);
      fit.loadFromStore();
      fit.tryApplyBackup(saved);
      expect((fit.runPlan!.id, fit.runPlan!.reps), ('speed', 9));
      expect(IntervalPlan.fromJson({'id': 'nope'}), isNull);
      expect(IntervalPlan.fromJson('x'), isNull);
    });

    test('the tracker announces each step once and pausing holds the clock', () async {
      final src = FakeSource();
      var now = DateTime(2026, 5, 4, 7);
      final run = RunTracker(source: src, now: () => now, journal: _NoJournal());
      final heard = <String>[];
      run.onStep = (g) => heard.add(g.step?.kind.name ?? 'done');
      await run.start(RunActivity.run,
          title: '', text: '', plan: const IntervalPlan(id: 'walkrun', warmSec: 20, reps: 1, workSec: 20, restSec: 0, coolSec: 0));
      var at = 0.0;
      void go(int sec) {
        for (var i = 0; i < sec; i++) {
          now = now.add(const Duration(seconds: 1));
          at += 4;
          src.fixes.add(RunFix(10 + at / 111195, 20, now, accuracy: 5));
        }
      }

      go(15);
      expect(heard, isEmpty);
      run.pause();
      now = now.add(const Duration(minutes: 5));
      await run.resume(title: '', text: '');
      go(3);
      expect(heard, isEmpty, reason: 'five minutes paused are not training');
      go(4);
      expect(heard, ['work']);
      run.skipStep();
      expect(heard, ['work', 'done']);
      go(60);
      expect(heard, ['work', 'done']);
      await run.discard();
      expect(run.guide, isNull);
    });
  });

  group('training load', () {
    void runs(Iterable<int> daysAgo, {int minutes = 40, double km = 7}) {
      final now = DateTime.now();
      for (final d in daysAgo) {
        fit.logActivity('outdoor-run',
            end: DateTime(now.year, now.month, now.day - d, 0, minutes + 1), sec: minutes * 60, km: km);
      }
    }

    test('nothing logged, or only a few days, makes no claims', () {
      expect(fit.trainingForm, isNull);
      runs([0, 3, 6]);
      expect(fit.trainingForm!.zone, FormZone.learning);
    });

    test('an hour of steady running is near one hundred', () {
      runs([1], minutes: 60, km: 10);
      expect(fit.trainingLoad(fit.sessions.single), closeTo(105, 20));
    });

    test('regular training is steady, a sudden jump is too much, a break is rest', () {
      runs([for (var d = 0; d < 80; d += 2) d]);
      expect(fit.trainingForm!.zone, FormZone.steady);
      runs([0, 1, 2, 3, 4, 5], minutes: 120, km: 21);
      expect(fit.trainingForm!.zone, FormZone.tooHard);
      expect(fit.ready!.level, isNot(ReadyLevel.go));
      fit.resetAllData();
      runs([for (var d = 12; d < 80; d += 2) d]);
      expect(fit.trainingForm!.zone, FormZone.easy);
    });

    test('someone new who trains evenly is not told off', () {
      runs([for (var d = 0; d < 24; d += 2) d]);
      expect(fit.trainingForm!.zone, FormZone.steady);
    });

    test('weeks add up and end with this one', () {
      runs([0], km: 5);
      runs([70], km: 9);
      final w = fit.runWeeks();
      expect(w, hasLength(12));
      expect(w.last.km, 5);
      expect(w.fold(0.0, (a, b) => a + b.km), 14);
    });
  });

  for (final (size, scale) in [(const Size(320, 568), 1.0), (const Size(360, 740), 1.3), (const Size(412, 900), 1.0)]) {
    testWidgets('run extras fit ${size.width} at $scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
      }

      fit.onboarded = true;
      fit.gamification = false;
      final now = DateTime.now();
      for (var d = 0; d < 60; d += 3) {
        fit.logActivity('outdoor-run', end: DateTime(now.year, now.month, now.day - d, 0, 1), sec: 2400, km: 7);
      }
      final src = FakeSource();
      RunTracker.instance = RunTracker(source: src, journal: _NoJournal());
      await tester.pumpWidget(const GymManeApp());
      fit.goForm();
      await settle();
      expect(find.text('Training load'), findsWidgets);
      expect(tester.takeException(), isNull);
      fit.popRoute();
      fit.setRunPlan(IntervalPlan.presets[1]);
      fit.goRun();
      await settle();
      await tester.tap(find.text('Guided intervals'));
      await settle();
      expect(find.text('Short repeats'), findsWidgets);
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.text('Short repeats').last)).pop();
      await settle();
      unawaited(RunTracker.instance.start(RunActivity.run, title: '', text: '', plan: fit.runPlan));
      await settle();
      expect(find.text('Warm-up'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.bySemanticsLabel('Skip this step'));
      await settle();
      expect(find.text('Push 1 of 6'), findsOneWidget);
      await RunTracker.instance.discard();
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }

  test('text colours stay readable in every theme', () {
    double contrast(Color a, Color b) {
      final x = a.computeLuminance() + 0.05, y = b.computeLuminance() + 0.05;
      return x > y ? x / y : y / x;
    }

    for (final (name, c) in [('dark', GymColors.dark), ('amoled', GymColors.amoled), ('light', GymColors.light)]) {
      for (final bg in [c.bg, c.bgRaised]) {
        for (final (what, fg) in [
          ('text', c.text), ('secondary', c.textSecondary), ('accent', c.accent), ('sage', c.sage), //
          ('info', c.info), ('warn', c.warn), ('danger', c.danger), ('ember', c.ember), ('brass', c.brass),
        ]) {
          expect(contrast(fg, bg), greaterThanOrEqualTo(4.5), reason: '$name $what');
        }
        expect(contrast(c.textTertiary, bg), greaterThanOrEqualTo(3), reason: '$name tertiary');
      }
      expect(contrast(c.onEmber, c.ember), greaterThanOrEqualTo(4.5), reason: '$name button');
    }
    expect(contrast(Colors.white, kTrack), greaterThanOrEqualTo(4.5));
    expect(contrast(kInk, kBib), greaterThanOrEqualTo(4.5));
  });
}
