import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/app_updater.dart';
import 'package:gymmane/services/backup_zip.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/services/motivation.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_photos.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/award_celebration.dart';
import 'package:gymmane/widgets/motivation_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Source implements RunSource {
  @override
  Future<RunPermission> ensurePermission() async => RunPermission.granted;

  @override
  Stream<RunFix> watch({required String title, required String text}) => const Stream.empty();
}

class _Journal implements RunJournal {
  @override
  Future<void> begin(String activity, DateTime start, {IntervalPlan? plan}) async {}
  @override
  Future<void> step(int index, double fromSec, double fromMeters) async {}
  @override
  Future<void> sample(RouteSample s) async {}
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
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    Guide.instance = Guide();
    AppUpdater.instance = AppUpdater(repo: 'https://github.com/someone/app');
  });

  Future<void> settle(WidgetTester tester, [int times = 12]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> open(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(360, 780)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const GymManeApp());
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  test('two workouts on one day do not double what a workout burns', () {
    for (var i = 1; i <= 4; i++) {
      final d = shiftDays(todayDate(), -i * 3);
      fit.sessions
        ..add(LoggedSession(DateTime(d.year, d.month, d.day, 9), 3600, const []))
        ..add(LoggedSession(DateTime(d.year, d.month, d.day, 19), 3600, const []));
    }
    fit.persistNow();
    final day = fit.burnedOn(fit.sessions.first.dayKey);
    expect(fit.usualSessionKcal, closeTo(day / 2, 1));
  });

  test('restoring a backup keeps the photos of a run that is still going', () async {
    final dir = Directory.systemTemp.createTempSync('together');
    addTearDown(() {
      MediaStore.directory = null;
      dir.deleteSync(recursive: true);
    });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/path_provider'), (_) async => dir.path);
    Directory('${dir.path}/media').createSync();
    MediaStore.directory = '${dir.path}/media';
    final zip = await buildBackupZip();
    final shot = File('${dir.path}/camera.jpg')..writeAsBytesSync([1, 2, 3]);
    final run = RunTracker.instance = RunTracker(source: _Source(), journal: _Journal());
    final photos = RunPhotos.instance =
        RunPhotos(camera: () async => shot.path, lost: () async => const [], supported: true);
    await run.start(RunActivity.run, title: 'Run', text: 'x');
    expect(await photos.take(run), isTrue);
    expect(await restoreBackupZip(zip), isTrue);
    expect(File(MediaStore.pathFor(photos.of(run.startedAt).single.file)!).existsSync(), isTrue);
    await run.discard();
  });

  test('page hints stay away for someone who already trains and updates', () {
    fit.sessions.add(LoggedSession(DateTime.now(), 600, const []));
    final g = Guide.instance = Guide(current: '1.6.0')..init();
    expect((g.newsDue, g.hintFor('progress')), (true, null));
  });

  test('the automatic time steps aside for a daily workout reminder', () {
    final now = DateTime(2026, 3, 2, 7);
    fit.trainReminderMin = 10 * 60;
    final plan = planNudges(snapshotOf(fit, now));
    expect(plan, hasLength(15));
    expect(plan.every((n) => (n.at.hour * 60 + n.at.minute - 600).abs() > 120), isTrue);
    fit.trainReminderMin = null;
    expect(autoNudgeMinute(fit), kNudgeDefaultMin);
    fit.nudgeMin = 10 * 60;
    fit.trainReminderMin = 10 * 60;
    expect(planNudges(snapshotOf(fit, now)), isEmpty);
  });

  testWidgets('with nothing planned the sheet does not blame the phone settings', (tester) async {
    Motivation.instance.askPermission = () async => true;
    addTearDown(() => Motivation.instance.askPermission = null);
    fit
      ..nudgesOn = true
      ..nudgeMin = 10 * 60
      ..trainReminderMin = 10 * 60;
    await open(tester);
    await settle(tester, 4);
    unawaited(showMotivationSheet(tester.element(find.byType(Scaffold).first)));
    await settle(tester, 4);
    await tester.ensureVisible(find.text(t.motShowNow));
    await tester.pump();
    await tester.tap(find.text(t.motShowNow));
    await tester.pump();
    expect(find.text(t.motBlocked), findsNothing);
    expect(find.text(t.motNextNone), findsNWidgets(2));
    await close(tester);
  });

  testWidgets('back closes a medal instead of leaving, and the plan questions are not covered', (tester) async {
    fit.gamification = true;
    fit.pushRoute('plan');
    fit.pendingAwards.add(AwardId.firstWorkout);
    await open(tester);
    await settle(tester, 24);
    expect(find.byType(AwardCelebration), findsNothing);
    fit.goHome();
    await settle(tester, 24);
    expect(find.byType(AwardCelebration), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester, 2);
    expect(find.byType(AwardCelebration), findsNothing);
    expect(fit.pendingAwards, isEmpty);
    fit.partyDay = null;
    fit.pendingAwards.addAll([AwardId.firstStep, AwardId.firstWorkout, AwardId.firstRoutine]);
    fit.goHome();
    await settle(tester, 40);
    expect(find.byType(AwardSummary), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester, 2);
    expect(find.byType(AwardSummary), findsNothing);
    expect(fit.pendingAwards, isEmpty);
    await close(tester);
  });

  testWidgets('a nudge tapped on the workout summary closes the workout first', (tester) async {
    fit.startMuscles(const ['chest']);
    fit.startSession();
    fit.session!.complete = true;
    await open(tester);
    await settle(tester, 4);
    expect(fit.isSessionComplete, isTrue);
    Motivation.instance.onOpen!('wellness');
    await settle(tester, 4);
    expect((fit.route, fit.session), ('wellness', null));
    await close(tester);
  });

  testWidgets('a new person gets the tour and no medal for just starting', (tester) async {
    fit.onboarded = false;
    fit.gamification = true;
    fit.nudgesOn = false;
    Guide.instance.init();
    Guide.instance.welcome();
    fit.completeOnboarding();
    await open(tester);
    for (var i = 0; i < 60 && find.text(t.tipsSkip).evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(AwardCelebration), findsNothing);
    }
    expect(find.text(t.tipsSkip), findsOneWidget);
    expect(find.text(t.medalToast), findsNothing);
    expect(find.byType(NudgeAskCard), findsNothing);
    await tester.binding.handlePopRoute();
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text(t.medalToast), findsNothing);
      expect(find.byType(AwardCelebration), findsNothing);
    }
    expect(fit.hasAward(AwardId.firstStep), isTrue);
    await close(tester);
  });

  testWidgets('someone who updates sees one medal page, then the next update, and no third window', (tester) async {
    for (var i = 1; i <= 12; i++) {
      fit.sessions.add(LoggedSession(shiftDays(DateTime.now(), -i), 3600, [
        LoggedExercise('outdoor-run', 'Run', 'quads', [LoggedSet(0, 0, km: 6, sec: 2000)]),
      ]));
    }
    fit.gamification = true;
    fit.refreshAwards();
    expect(fit.pendingAwards.length, greaterThan(5));
    Guide.instance = Guide(current: '1.6.0')..init();
    AppUpdater.instance
      ..supported = true
      ..stage = UpdateStage.available
      ..update = AppUpdate(version: '9.0.0', notes: '', url: Uri.parse('https://x'), bytes: 1 << 20, sha256: '');
    await open(tester);
    await settle(tester, 20);
    expect(find.byType(AwardSummary), findsOneWidget);
    expect(find.text(t.tipsNewSub), findsNothing);
    await tester.binding.handlePopRoute();
    await settle(tester, 12);
    expect(find.text(t.tipsNewSub), findsNothing);
    expect(find.text(t.updateSafe), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester, 30);
    expect(find.text(t.tipsNewSub), findsNothing);
    expect(find.text(t.updateSafe), findsNothing);
    expect(find.byType(AwardSummary), findsNothing);
    await close(tester);
  });

  test('no food nudges while fasting for Ramadan', () {
    fit.nudgeTopics
      ..clear()
      ..add(NudgeTopic.food);
    final now = DateTime(2026, 3, 4, 7);
    expect(planNudges(snapshotOf(fit, now)).where((n) => n.kind == NudgeKind.general), isNotEmpty);
    fit.ramadan = true;
    expect(planNudges(snapshotOf(fit, now)).where((n) => n.kind == NudgeKind.general), isEmpty);
    fit.ramadan = false;
  });
}
