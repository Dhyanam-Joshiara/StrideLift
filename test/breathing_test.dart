import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/breathing.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/screens/breathing_screen.dart';
import 'package:gymmane/services/breath_sound.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit
      ..onboarded = true
      ..gamification = false;
    fit.setLanguage('en');
    fit.profile.open.remove('age');
    fit.profile.age = 30;
    fit.setBreathSound(false);
  });

  Duration s(num v) => Duration(milliseconds: (v * 1000).round());

  test('every rhythm runs in its own time and ends on time', () {
    expect(kBreaths.map((b) => b.id).toSet().length, kBreaths.length);
    final sigh = breathById('sigh')!;
    expect([for (final at in [0, 2.9, 3, 4, 10.9, 11]) breathAt(sigh, s(at), 1).move],
        [BreathMove.inhale, BreathMove.inhale, BreathMove.sip, BreathMove.exhale, BreathMove.exhale, BreathMove.inhale]);
    expect(breathAt(sigh, s(4), 1).left, 7);
    expect(breathAt(sigh, s(60), 1).done, isTrue);
    for (final b in kBreaths.where((b) => !b.rounds)) {
      expect(b.lengths, contains(b.usual), reason: b.id);
      expect(breathAt(b, s(b.usual * 60 - 0.1), b.usual).done, isFalse, reason: b.id);
      if (b.group == BreathGroup.calm) expect(b.perMinute, lessThanOrEqualTo(6), reason: 'slow is what calms');
    }
  });

  test('the strong ones are short and always end with two calm minutes', () {
    final drum = breathById('drum')!;
    expect(kBreaths.where((b) => b.strong).map((b) => b.id), ['retention', 'drum']);
    expect(drum.lengths.last, lessThanOrEqualTo(8));
    expect(drum.perMinute, lessThanOrEqualTo(15));
    expect(breathAt(drum, s(3 * 60 - 1), 3).settling, isFalse);
    final after = breathAt(drum, s(3 * 60 + 1), 3);
    expect((after.settling, after.done, after.move), (true, false, BreathMove.inhale));
    expect(breathAt(drum, s(3 * 60 + kSettleSec), 3).done, isTrue);
  });

  test('strong breathing is not offered to minors, in pregnancy or with a heart or blood pressure answer', () {
    expect(fit.strongBreathing, isTrue);
    fit.profile.age = 17;
    expect(fit.strongBreathing, isFalse);
    fit.profile.age = 30;
    for (final f in [HealthFact.heart, HealthFact.pressure, HealthFact.pregnant]) {
      fit.setPlanSafety(PlanSafety({f}));
      expect(fit.strongBreathing, isFalse, reason: f.name);
    }
    fit.forgetPlanSafety();
    expect(fit.strongBreathing, isTrue);
  });

  test('the circle never jumps', () {
    for (final b in kBreaths.where((b) => b.steps.isNotEmpty)) {
      double? was;
      for (var ms = 0; ms < b.cycle * 2000; ms += 40) {
        final now = breathAt(b, Duration(milliseconds: ms), 10);
        final at = b.steps.indexWhere((x) => x.$1 == now.move);
        final sip = at + 1 < b.steps.length && b.steps[at + 1].$1 == BreathMove.sip;
        final size = breathSize(now.move, now.part, sipNext: sip);
        if (was != null) expect((size - was).abs(), lessThan(0.06), reason: '${b.id} at $ms');
        was = size;
      }
    }
  });

  test('the drum loop closes without a click and can be heard on a phone', () {
    final wav = ByteData.sublistView(drumWav());
    double at(int i) => wav.getInt16(44 + i * 2, Endian.little) / 32768;
    final n = (wav.lengthInBytes - 44) ~/ 2;
    expect(n / 22050, closeTo(64 * 60 / kDrumPerMinute, 0.01));
    expect((at(0) - at(n - 1)).abs(), lessThan(0.01));
    var peak = 0.0;
    for (var i = 0; i < n; i++) {
      peak = math.max(peak, at(i).abs());
    }
    expect(peak, inInclusiveRange(0.4, 0.99));
  });

  test('every exercise says how to breathe, in its steps or in its own line', () {
    final cues = <BreathCue, int>{};
    for (final e in fit.allExercises) {
      final cue = fit.breathCueOf(e);
      final steps = fit.activeExerciseSteps(e).join(' ').toLowerCase();
      if (cue == null) {
        expect(steps, matches(RegExp('exhal|inhal|breath')), reason: e.name);
      } else {
        cues[cue] = (cues[cue] ?? 0) + 1;
      }
    }
    expect(cues.keys.toSet(), BreathCue.values.toSet());
    BreathCue? of(String name) => fit.breathCueOf(fit.allExercises.firstWhere((e) => e.name == name));
    expect(of('Dumbbell Bench Press') ?? BreathCue.push, BreathCue.push);
    expect(of('Cable Seated Row') ?? BreathCue.pull, BreathCue.pull);
    expect(of('Plank') ?? BreathCue.hold, BreathCue.hold);
    expect(of("Child's Pose") ?? BreathCue.stretch, BreathCue.stretch);
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(393, 852), 1.0)]) {
    testWidgets('pages, sheets and the player fit at ${size.width.toInt()}', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      Future<void> settle() async {
        for (var i = 0; i < 5; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
        expect(tester.takeException(), isNull);
      }

      await tester.pumpWidget(const GymManeApp());
      goBreathing();
      await settle();
      final page = tester.element(find.byType(BreathingScreen));
      showBreathGuide(page);
      await settle();
      Navigator.of(page, rootNavigator: true).pop();
      await settle();
      for (final b in kBreaths) {
        showBreathSheet(page, id: b.id);
        await settle();
        final start = find.byWidgetPredicate((w) => w is PrimaryButton && w.label == t.breathStart);
        if (b.strong) {
          expect(tester.widget<PrimaryButton>(start).onTap, isNull, reason: 'first the safety list');
          await tester.ensureVisible(find.text(t.brSafeSure));
          await settle();
          await tester.tap(find.text(t.brSafeSure));
          await settle();
        }
        await tester.tap(start);
        await settle();
        expect(find.byType(BreathPlayer), findsOneWidget, reason: b.id);
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 2300));
          expect(tester.takeException(), isNull, reason: b.id);
        }
        final count = fit.recovery.length;
        await tester.pump(const Duration(seconds: 20));
        await tester.tap(find.text(t.brStop));
        await settle();
        expect(find.text(t.brDone), findsOneWidget, reason: b.id);
        expect((fit.recovery.length, fit.recovery.last.pattern), (count + 1, b.id));
        Navigator.of(tester.element(find.text(t.brDone))).pop();
        await settle();
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 30));
    });
  }

  testWidgets('deep breaths and pause: three rounds, then calm, and the pause is the person\'s own', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: BreathPlayer(breathById('retention')!, minutes: 0)));
    await tester.pump();
    for (var round = 0; round < kRounds; round++) {
      await tester.pump(const Duration(milliseconds: kRoundBreaths * kRoundBreathMs + 50));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text(t.breathHoldOut), findsOneWidget, reason: 'round $round');
      await tester.pump(const Duration(seconds: 12));
      await tester.tap(find.text(t.breathRelease));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text(t.breathRecover), findsOneWidget);
      await tester.pump(const Duration(seconds: kRoundRecoverSec + 1));
      await tester.pump(const Duration(milliseconds: 50));
    }
    expect(find.textContaining(t.brSettle), findsOneWidget);
    await tester.pump(const Duration(seconds: kSettleSec + 1));
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text(t.brDone), findsOneWidget);
    expect(find.textContaining('0:0'), findsNothing, reason: 'the whole time is shown');
    expect(fit.recovery.single.holds, [12, 12, 12]);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 30));
  });
}
