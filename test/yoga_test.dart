import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/yoga.dart';
import 'package:gymmane/screens/yoga_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/voice_coach.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/line_art.dart';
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
    fit.setBreathSound(false);
  });

  tearDown(() => VoiceCoach.heard = null);

  Future<void> run(WidgetTester tester, num seconds) async {
    for (var ms = 0; ms < seconds * 1000; ms += 200) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> play(WidgetTester tester, String id, {int rounds = 1}) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => YogaPlayer(yogaById(id)!, rounds: rounds))),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pump();
    await run(tester, 0.4);
  }

  test('a round of the sun salutation has 12 steps for each side, breath by breath', () {
    final sun = yogaById('sun')!;
    expect(sun.steps, hasLength(24));
    expect([for (final s in sun.steps.take(12)) s.pose], [
      'prayer-pose', 'raised-arms-pose', 'standing-forward-fold', 'low-lunge-pose', 'high-plank', 'eight-limb-pose', //
      'cobra-pose', 'downward-dog', 'low-lunge-pose', 'standing-forward-fold', 'raised-arms-pose', 'prayer-pose',
    ]);
    expect([for (final s in sun.steps.take(12)) s.breath.name[0]].join(), 'eieiheieieie');
    expect([for (final s in sun.steps) ?s.cue], ['rightBack', 'rightFront', 'leftBack', 'leftFront']);
    expect(sun.secondsFor(3), 3 * 120 + kRestSec);
    expect(sun.play(3).last.pose, 'corpse-pose');
  });

  test('every flow has known poses, both sides and a sensible length', () {
    expect(kYogaFlows.map((f) => f.id).toSet().length, kYogaFlows.length);
    for (final f in kYogaFlows) {
      expect(f.rounds, contains(f.usual));
      expect(f.secondsFor(f.usual), inInclusiveRange(4 * 60, 10 * 60), reason: f.id);
      for (final pose in f.poses) {
        final ex = fit.exerciseById(kYogaPoses[pose]!);
        expect(ex, isNotNull, reason: pose);
        expect(kLineArt, contains(ex!.art), reason: pose);
        expect(poseCue(YogaStep(pose, 1)), isNotEmpty);
        if (pose != 'glute-bridge') expect(poseCue(YogaStep(pose, 1)), isNot(t.ygCueBridge), reason: pose);
      }
      final one = [for (final s in f.steps) if (s.side == 1) (s.pose, s.seconds)];
      final two = [for (final s in f.steps) if (s.side == 2) (s.pose, s.seconds)];
      expect(one, two, reason: '${f.id} does both sides equally');
    }
  });

  test('slow poses: 4 seconds in, 6 seconds out', () {
    const s = YogaStep('childs-pose', 30);
    expect([for (final sec in [0, 3, 4, 9, 10, 14]) yogaBreathAt(s, sec * 1000)],
        [YogaBreath.inhale, YogaBreath.inhale, YogaBreath.exhale, YogaBreath.exhale, YogaBreath.inhale, YogaBreath.exhale]);
  });

  test('the picture moves into the pose and stays there, cat and cow follow the breath', () async {
    for (final f in kYogaFlows) {
      for (final pose in f.poses) {
        final art = LineArt.parse(await rootBundle.load('assets/lines/${fit.exerciseById(kYogaPoses[pose]!)!.art}.m.bin'));
        for (final ms in pose == 'cat-cow-stretch' ? [kYogaInSec * 1000] : [kYogaEnterMs, 9000, 170000]) {
          final now = art.at(yogaMoment(pose, ms));
          expect((now.frame, now.arrow), (art.frames.length - 1, 0), reason: '$pose at $ms');
        }
      }
    }
    expect(yogaMoment('cat-cow-stretch', 0), 0);
    expect(yogaMoment('cat-cow-stretch', 4000), 0.5);
    expect(yogaMoment('cat-cow-stretch', 9999), closeTo(1, 0.001));
  });

  test('in pregnancy no flow lies on the belly or flat on the back', () {
    expect(fit.yogaFlows.length, kYogaFlows.length);
    fit.setPlanSafety(const PlanSafety({HealthFact.pregnant}));
    expect(fit.yogaFlows, isNotEmpty);
    for (final f in fit.yogaFlows) {
      expect(f.poses.intersection({...kYogaOnBelly, ...kYogaOnBack}), isEmpty, reason: f.id);
    }
  });

  testWidgets('a whole round plays by itself, says each pose and is saved once', (tester) async {
    VoiceCoach.heard = [];
    await play(tester, 'sun');
    expect(find.text('Prayer Pose'), findsOneWidget);
    await run(tester, 5);
    expect(find.text('Raised Arms Pose'), findsOneWidget);
    await run(tester, 10);
    expect(find.text(t.ygCueRightBack), findsOneWidget);
    await run(tester, 170);
    expect(find.text(t.brDone), findsOneWidget);
    expect(VoiceCoach.heard, hasLength(25));
    expect(VoiceCoach.heard!.take(3), ['Prayer Pose', 'Raised Arms Pose', 'Standing Forward Fold']);
    final saved = fit.sessions.single;
    expect((saved.name, saved.exercises.single.id), (t.ygSun, 'surya-namaskar'));
    expect(saved.durationSec, inInclusiveRange(178, 181));
    expect(fit.mobilityDays, [todayDate()]);
    await tester.tap(find.text('Done'));
    await run(tester, 1);
    expect(find.text('open'), findsOneWidget);
    await tester.pump(const Duration(seconds: 30));
  });

  testWidgets('pause stands still, next and back work, and a short try is not saved', (tester) async {
    fit.setYogaVoice(false);
    VoiceCoach.heard = [];
    await play(tester, 'morning');
    await tester.tap(find.bySemanticsLabel(t.ygPause));
    await tester.pump();
    final before = find.textContaining('0:');
    final shown = tester.widgetList<Text>(before).map((w) => w.data).toList();
    await run(tester, 8);
    expect(tester.widgetList<Text>(before).map((w) => w.data).toList(), shown);
    await tester.tap(find.bySemanticsLabel(t.ygGo));
    await tester.tap(find.bySemanticsLabel(t.ygSkip));
    await run(tester, 0.6);
    expect(find.text("Child's Pose"), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(t.ygBack));
    await run(tester, 0.6);
    expect(find.text('Cat-Cow Stretch'), findsOneWidget);
    expect(VoiceCoach.heard, isEmpty);
    await tester.tap(find.text(t.brStop));
    await run(tester, 1);
    expect(find.text('open'), findsOneWidget);
    expect(fit.sessions, isEmpty);
  });

  testWidgets('the page, a flow and the player fit a small phone with large letters', (tester) async {
    tester.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const GymManeApp());
    await run(tester, 2);
    goYoga();
    await run(tester, 1.4);
    expect(find.text(t.ygSun), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(t.ygSun));
    await run(tester, 1);
    await tester.tap(find.widgetWithText(PrimaryButton, t.breathStart));
    await run(tester, 1);
    expect(find.byType(YogaPlayer), findsOneWidget);
    for (var i = 0; i < 24; i++) {
      await tester.tap(find.bySemanticsLabel(t.ygSkip));
      await run(tester, 0.4);
      expect(tester.takeException(), isNull, reason: 'step $i');
    }
    await tester.tap(find.text(t.brStop));
    await run(tester, 1);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 3));
  });
}
