import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show instantiateImageCodec;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/connect_health_screen.dart';
import 'package:gymmane/screens/run_screen.dart';
import 'package:gymmane/screens/share_sheet.dart';
import 'package:gymmane/services/device_apps.dart';
import 'package:gymmane/services/host.dart';
import 'package:gymmane/services/instagram_story.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/media_store.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_photos.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/services/share_apps.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/share_app_row.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeSource implements RunSource {
  final fixes = StreamController<RunFix>.broadcast(sync: true);

  @override
  Future<RunPermission> ensurePermission() async => RunPermission.granted;

  @override
  Stream<RunFix> watch({required String title, required String text}) => fixes.stream;
}

class MemoryJournal implements RunJournal {
  SavedRun? saved;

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
  Future<SavedRun?> read() async => saved;
  @override
  Future<void> clear() async => saved = null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late Directory dir;
  late File shot;
  late DateTime now;
  late FakeSource source;
  late MemoryJournal journal;
  final calls = <(String, String, Object?)>[];
  var installed = <String>{};
  var granted = <String>[];
  var direct = true;
  var status = 'granted';
  var sdk = 34;

  RunPhotos photos({Future<String?> Function()? camera, Future<List<String>> Function()? lost}) => RunPhotos.instance =
      RunPhotos(camera: camera ?? () async => shot.path, lost: lost ?? () async => const [], supported: true);

  void mock(String name, Object? Function(MethodCall call) answer) =>
      messenger.setMockMethodCallHandler(MethodChannel(name), (call) async {
        calls.add((name, call.method, call.arguments));
        return answer(call);
      });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    dir = Directory.systemTemp.createTempSync('runphotos');
    shot = File('${dir.path}/camera.jpg')..writeAsBytesSync(base64Decode(_pixel));
    Directory('${dir.path}/media').createSync();
    MediaStore.directory = '${dir.path}/media';
    now = DateTime(2026, 5, 4, 7);
    source = FakeSource();
    journal = MemoryJournal();
    RunTracker.instance = RunTracker(source: source, journal: journal, now: () => now);
    calls.clear();
    installed = {};
    granted = [];
    direct = true;
    status = 'granted';
    sdk = 34;
    androidForTests = true;
    instagramAppIdForTests = null;
    mock('gymmane/device', (c) => switch (c.method) {
          'installed' => [for (final p in (c.arguments as Map)['packages'] as List) if (installed.contains(p)) p],
          'phone' => {'maker': 'samsung', 'sdk': sdk},
          _ => true,
        });
    mock('gymmane/story', (c) => c.method == 'shareTo' ? direct : true);
    mock('gymmane/health', (c) {
      final args = c.arguments is Map ? c.arguments as Map : const {};
      final at = DateTime.now().subtract(const Duration(days: 1)).millisecondsSinceEpoch.toDouble();
      return switch (c.method) {
        'status' => status,
        'takeUsage' => false,
        'metricsGranted' => granted,
        'readSteps' => [for (var i = 0; i < (args['ranges'] as List).length; i++) 4000],
        'readMetric' => args['metric'] == 'workouts' ? [[at, at + 1800000, 0.0]] : <Object>[],
        _ => true,
      };
    });
    mock('dev.fluttercommunity.plus/share', (c) => 'ok');
    mock('plugins.flutter.io/path_provider', (c) => dir.path);
  });

  tearDown(() {
    androidForTests = null;
    instagramAppIdForTests = null;
    dir.deleteSync(recursive: true);
    MediaStore.directory = null;
  });

  Future<RunTracker> running() async {
    final run = RunTracker.instance;
    await run.start(RunActivity.run, title: 'Run', text: 'x');
    for (var i = 1; i <= 400; i++) {
      now = now.add(const Duration(seconds: 1));
      source.fixes.add(RunFix(10 + i * 3 / 111195.0, 20, now, accuracy: 5, altitude: 100));
    }
    return run;
  }

  String note(double m) => runDistanceText(m / 1000, digits: 1);

  LoggedSession save(RunTracker run) {
    final result = run.result()!;
    final saved = fit.saveRun(result);
    RunPhotos.instance.attach(result.start, saved, note);
    return saved;
  }

  int files() => Directory('${dir.path}/media').listSync().length;

  group('photos during a run', () {
    test('a photo keeps its distance and joins the saved run', () async {
      final run = await running();
      final p = photos();
      expect(await p.take(run), isTrue);
      expect(run.phase, RunPhase.running);
      expect(p.of(run.startedAt).single.meters, closeTo(1200, 10));
      expect(fit.moments, isEmpty);
      final saved = save(run);
      await run.discard();
      final moment = fit.momentsOf(saved).single;
      expect(moment.note, '1.2 km');
      expect(moment.run, isTrue);
      expect(fit.runPhotoFiles(), {moment.file});
      expect(p.shots, isEmpty);

      final json = fit.toJson();
      fit.resetAllData();
      expect(fit.moments, isEmpty);
      fit.tryApplyBackup(json);
      expect(fit.moments.single.run, isTrue);
    });

    test('the run keeps recording while the camera is open', () async {
      final run = await running();
      final open = Completer<String?>();
      final p = photos(camera: () => open.future);
      final taking = p.take(run);
      now = now.add(const Duration(seconds: 30));
      source.fixes.add(RunFix(10 + 1300 / 111195.0, 20, now, accuracy: 5));
      expect(run.meters, greaterThan(1250));
      open.complete(shot.path);
      await taking;
      expect(p.of(run.startedAt).single.meters, closeTo(1200, 10));
      await run.discard();
    });

    test('cancelling the camera leaves nothing behind', () async {
      final run = await running();
      final p = photos(camera: () async => null);
      expect(await p.take(run), isTrue);
      expect(p.shots, isEmpty);
      expect(Store.instance.note('run_photos'), isNot(contains('pending')));
      await run.discard();
    });

    test('a photo survives the app being closed while the camera is open', () async {
      final run = await running();
      final start = run.startedAt!;
      unawaited(photos(camera: () => Completer<String?>().future).take(run));
      final later = photos(lost: () async => [shot.path]);
      journal.saved = SavedRun('run', start, run.samples.toList(), 400000);
      final again = RunTracker(source: source, journal: journal, now: () => now);
      await again.recover();
      await later.restore(again);
      expect(again.phase, RunPhase.paused);
      expect(later.of(again.startedAt).single.meters, closeTo(1200, 10));
      expect(files(), 1);
      await again.discard();
      await run.discard();
    });

    test('photos of a run that could not come back go to the profile', () async {
      final run = await running();
      final p = photos();
      await p.take(run);
      final later = photos();
      await later.restore(RunTracker(source: source, journal: MemoryJournal()));
      expect(fit.moments.single.run, isTrue);
      expect(later.shots, isEmpty);
      await run.discard();
    });

    test('discarding can keep or delete the photos', () async {
      final run = await running();
      final p = photos();
      await p.take(run);
      p.discard(run.startedAt, keep: true, note: note);
      expect(fit.moments.single.note, '1.2 km');
      expect(p.shots, isEmpty);
      expect(files(), 1);
      await p.take(run);
      p.discard(run.startedAt, keep: false);
      for (var i = 0; i < 100 && files() > 1; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      expect(fit.moments, hasLength(1));
      expect(files(), 1);
      await run.discard();
    });
  });

  group('health apps', () {
    test('the maker of the phone comes first', () {
      final apps = healthAppsFor('samsung', {'com.strava', 'com.sec.android.app.shealth'});
      expect(apps, [HealthApp.samsung, HealthApp.strava]);
      expect(healthAppsFor('motorola', {'com.google.android.apps.fitness'}), [HealthApp.moto, HealthApp.fit]);
      expect(healthAppsFor('nothing', const {}), isEmpty);
    });

    test('check now says what arrived and adds the workout once', () async {
      granted = ['steps', 'workouts'];
      fit.hcWorkouts = true;
      final got = await fit.checkHealth();
      expect((got.stepDays, got.workouts, got.added), (7, 1, 1));
      expect(healthArrivalText(got), 'Arrived in the last 7 days: 7 days of steps, 1 workout. 1 new workout was added.');
      expect((await fit.checkHealth()).added, 0);
    });

    test('nothing allowed means nothing arrived', () async {
      final got = await fit.checkHealth();
      expect(got.empty, isTrue);
      expect(healthArrivalText(got), t.connectNothing);
    });

    test('a longer watch copy of a run recorded here is skipped', () {
      final end = DateTime(2026, 5, 4, 8);
      fit.logActivity('outdoor-run', end: end, sec: 1500, km: 4);
      double ms(DateTime d) => d.millisecondsSinceEpoch.toDouble();
      final wide = [ms(end.subtract(const Duration(minutes: 40))), ms(end.add(const Duration(minutes: 20))), 0.0];
      expect(fit.importWatchWorkouts([wide]), 0);
      final other = [wide[0], wide[1], 2.0];
      expect(fit.importWatchWorkouts([other]), 1);
    });

    test('a run still being recorded is not imported over', () async {
      final run = await running();
      double ms(DateTime d) => d.millisecondsSinceEpoch.toDouble();
      expect(fit.importWatchWorkouts([[ms(run.startedAt!), ms(now), 0.0]]), 0);
      await run.discard();
      expect(fit.importWatchWorkouts([[ms(run.startedAt ?? DateTime(2026, 5, 4, 7)), ms(now), 0.0]]), 1);
    });
  });

  group('sharing', () {
    Iterable<(String, String, Object?)> shared() =>
        calls.where((c) => c.$1 == 'gymmane/story' || c.$1 == 'dev.fluttercommunity.plus/share');

    test('only installed apps are offered', () async {
      installed = {'com.whatsapp', 'com.reddit.frontpage'};
      expect(await installedShareApps(), [ShareApp.whatsapp, ShareApp.reddit]);
    });

    test('a picture goes straight to the chosen app', () async {
      await shareToApp(ShareApp.whatsapp, shot);
      final call = shared().single;
      expect(call.$2, 'shareTo');
      expect((call.$3 as Map)['package'], 'com.whatsapp');
      expect((call.$3 as Map)['path'], '${dir.path}/stories/send/camera.jpg');
    });

    test('a refused app falls back to the share sheet', () async {
      direct = false;
      await shareToApp(ShareApp.snapchat, shot);
      expect(shared().map((c) => c.$2), ['shareTo', 'share']);
    });

    test('a see-through sticker gets a full story backdrop', () async {
      final out = await onShareBackdrop(base64Decode(_pixel));
      final codec = await instantiateImageCodec(out);
      final image = (await codec.getNextFrame()).image;
      expect((image.width, image.height), (1080, 1920));
    });

    test('Instagram stories need an app id', () async {
      expect(await shareInstagramStory(null, background: shot), isFalse);
      await shareToApp(ShareApp.instagram, shot);
      expect(shared().single.$2, 'shareTo');
      calls.clear();
      instagramAppIdForTests = '123';
      await shareToApp(ShareApp.instagram, shot);
      expect(shared().single.$2, 'share');
      expect((shared().single.$3 as Map)['appId'], '123');
    });
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(360, 780), 1.3)]) {
    Future<void> Function(WidgetTester) screens(Future<void> Function(WidgetTester tester, Future<void> Function() settle) body) =>
        (tester) async {
          tester.view
            ..physicalSize = size
            ..devicePixelRatio = 1;
          tester.platformDispatcher.textScaleFactorTestValue = scale;
          final semantics = tester.ensureSemantics();
          addTearDown(() {
            tester.view.reset();
            tester.platformDispatcher.clearAllTestValues();
          });
          Future<void> settle() async {
            for (var i = 0; i < 6; i++) {
              await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
              await tester.pump(const Duration(milliseconds: 200));
            }
            expect(tester.takeException(), isNull);
          }

          await body(tester, settle);
          semantics.dispose();
          await tester.pumpWidget(const SizedBox());
          await tester.pump(const Duration(seconds: 10));
        };

    testWidgets('run screen and discard choice at $size', screens((tester, settle) async {
      photos();
      fit.goRun();
      await tester.pumpWidget(const GymManeApp());
      await settle();
      await tester.runAsync(running);
      await settle();
      await tester.tap(find.bySemanticsLabel(t.runPhotoTake));
      await settle();
      expect(find.bySemanticsLabel(t.runPhotoCount(1)), findsOneWidget);
      expect(tester.getSize(find.bySemanticsLabel(t.runPhotoCount(1))).height, greaterThanOrEqualTo(44));
      await tester.tap(find.bySemanticsLabel(t.runPause));
      await settle();
      await tester.tap(find.bySemanticsLabel(t.runDiscard));
      await settle();
      expect(find.text(t.runDiscardPhotos(1)), findsOneWidget);
      await tester.ensureVisible(find.text(t.runKeepPhotos));
      await settle();
      await tester.tap(find.text(t.runKeepPhotos));
      await settle();
      expect(RunTracker.instance.active, isFalse);
      expect(fit.moments, hasLength(1));
      fit.goMoments();
      await settle();
      expect(find.text(t.photosRuns), findsOneWidget);
      fit.goSettings();
      await settle();
    }));

    testWidgets('connect health apps at $size', screens((tester, settle) async {
      installed = {'com.sec.android.app.shealth', 'com.strava'};
      granted = ['steps'];
      await tester.pumpWidget(const GymManeApp());
      await settle();
      openConnectHealth(tester.element(find.byType(Scaffold).first));
      await settle();
      expect(find.text(t.connectReady), findsOneWidget);
      expect(find.text(t.connectSamsungStep), findsOneWidget);
      await tester.scrollUntilVisible(find.text(t.connectCheck), 200, scrollable: find.byType(Scrollable).last);
      await settle();
      await tester.tap(find.text(t.connectCheck));
      await settle();
      await tester.scrollUntilVisible(find.textContaining('7 days of steps'), 100, scrollable: find.byType(Scrollable).last);
      await settle();
    }));

    testWidgets('an older phone is told the truth at $size', screens((tester, settle) async {
      status = 'unsupported';
      sdk = 31;
      await tester.pumpWidget(const GymManeApp());
      await settle();
      openConnectHealth(tester.element(find.byType(Scaffold).first));
      await settle();
      expect(find.text(t.connectOldTitle), findsOneWidget);
      expect(find.text(t.connectCheck), findsNothing);
    }));

    testWidgets('share buttons and medal card at $size', screens((tester, settle) async {
      installed = {for (final a in ShareApp.values) a.package};
      await tester.pumpWidget(const GymManeApp());
      await settle();
      showShareSheet(tester.element(find.byType(Scaffold).first));
      await settle();
      expect(find.byType(ShareAppRow), findsOneWidget);
      for (final a in ShareApp.values) {
        expect(find.bySemanticsLabel(t.shareTo(a.title)), findsOneWidget);
      }
      expect(find.bySemanticsLabel(t.shareTo(t.shareMore)), findsOneWidget);
      Navigator.of(tester.element(find.byType(ShareAppRow))).pop();
      await settle();
      showShareSheet(tester.element(find.byType(Scaffold).first), medal: AwardId.values.first);
      await settle();
      expect(find.byType(MedalShareCard), findsOneWidget);
    }));
  }
}

const _pixel =
    'iVBORw0KGgoAAAANSUhEUgAAAAwAAAAQCAIAAACtAwlQAAAAG0lEQVR4nGN064liIASYCKoYVTSqiIGBgYEBANrCAUxIo+mjAAAAAElFTkSuQmCC';
