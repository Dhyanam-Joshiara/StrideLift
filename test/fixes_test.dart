import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/language_config.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/run_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/quick_tiles.dart';
import 'package:gymmane/services/run_journal.dart';
import 'package:gymmane/services/run_source.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/muscle_explorer.dart';
import 'package:gymmane/widgets/exercise_parts.dart';
import 'package:gymmane/widgets/zoom_view.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'run_tracker_test.dart' show FakeSource;

void main() {
  englishOnlyForTests = false;
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.setLanguage('en');
    fit.onboarded = true;
    fit.gamification = false;
  });

  DateTime ago(int d) {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day - d, 12);
  }

  void lift(int daysAgo, String id, String muscle) => fit.sessions
    ..add(LoggedSession(ago(daysAgo), 3000, [LoggedExercise(id, id, muscle, [LoggedSet(8, 60)])]))
    ..sort((a, b) => a.date.compareTo(b.date));

  test('presses, push-ups and dips count the shoulders', () {
    for (final e in kExercises.where((e) => e.primary == 'chest')) {
      if (!RegExp('press|push-up|dip', caseSensitive: false).hasMatch(e.name)) continue;
      expect(e.secondary, contains('shoulders'), reason: e.name);
    }
  });

  test('a run or a game between lifting days does not change what comes next', () {
    lift(3, 'EIeI8Vf', 'chest');
    final before = fit.suggestedFocus.muscles;
    fit.logActivity('outdoor-run', end: ago(2), sec: 1800, km: 5);
    fit.logActivity('badminton', end: ago(1), sec: 3600);
    expect(before, contains('back'));
    expect(fit.suggestedFocus.muscles, before);
  });

  test('today\'s pick and split reach the tile, the week and the reminders', () {
    expect(fit.activeSplit, isNull);
    expect(fit.trainsOn(todayDate()), isFalse);
    fit.useSplit('ppl6');
    expect(fit.reminderWeekdays, {1, 2, 3, 4, 5, 6});
    fit.pickToday(const SplitDay(muscles: ['chest', 'triceps'], sports: ['badminton']));
    expect(QuickTiles.state()['today'], 'Chest + Triceps, Badminton');
    expect(fit.trainsOn(todayDate()), isTrue);
    fit.pickToday(SplitDay.rest);
    expect(QuickTiles.state()['today'], t.qsRest);
    expect(fit.trainsOn(todayDate()), isFalse);
    expect(fit.splitOn(shiftDays(todayDate(), 7 - todayDate().weekday + 1))!.muscles, contains('chest'));
  });

  test('mood follows the hour the day starts at', () {
    addTearDown(() => dayCutoffHour = 0);
    dayCutoffHour = 4;
    fit.saveMood(1, date: DateTime(2026, 3, 10, 0, 30));
    expect(fit.moodOn(DateTime(2026, 3, 9))!.value, 1);
    expect(fit.moodOn(DateTime(2026, 3, 10)), isNull);
    fit.saveMood(4, date: DateTime(2026, 3, 9, 22));
    expect(fit.moods, hasLength(1));
  });

  group('runs', () {
    late Directory dir;
    late FakeSource src;
    late DateTime now;
    var at = 0.0;

    RunTracker make() => RunTracker(source: src, now: () => now, journal: FileRunJournal(dir: () async => dir));

    void go(RunTracker run, int sec, double speed) {
      for (var i = 0; i < sec; i++) {
        now = now.add(const Duration(seconds: 1));
        at += speed;
        src.fixes.add(RunFix(10 + at / 111195, 20, now, accuracy: 5));
      }
    }

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('fixes');
      src = FakeSource();
      now = DateTime(2026, 5, 4, 7);
      at = 0;
    });
    tearDown(() => dir.delete(recursive: true));

    test('a gap without GPS keeps its time, so the pace stays honest', () async {
      final run = make();
      await run.start(RunActivity.run, title: '', text: '');
      go(run, 300, 3);
      now = now.add(const Duration(minutes: 3));
      at += 540;
      go(run, 300, 3);
      final shown = run.activeSec;
      final s = fit.saveRun(run.result()!);
      expect(shown, 780);
      expect(s.exercises.single.sets.single.sec, shown);
      expect(s.route!.kmSplits, run.kmSplits);
      expect(s.route!.kmSplits.first, closeTo(333, 12));
      await run.discard();
    });

    test('miles are announced as miles', () async {
      final run = make();
      final heard = <(int, bool)>[];
      run.onSplit = (n, _, miles) => heard.add((n, miles));
      await run.start(RunActivity.run, title: '', text: '');
      go(run, 700, 5);
      expect(heard, [(1, false), (1, true), (2, false), (3, false), (2, true)]);
      expect(run.miSplits.first, closeTo(322, 4));
      await run.discard();
    });

    test('standing still with good GPS is not a weak signal', () async {
      final run = make();
      await run.start(RunActivity.run, title: '', text: '');
      go(run, 20, 3);
      run.signalLost = true;
      go(run, 1, 0);
      expect(run.signalLost, isFalse);
      await run.discard();
    });

    test('guided intervals carry on after the app was closed', () async {
      final written = FileRunJournal(dir: () async => dir);
      final run = RunTracker(source: src, now: () => now, journal: written);
      const plan = IntervalPlan(id: 'speed', warmSec: 30, reps: 4, workSec: 0, workMeters: 100, restSec: 20, coolSec: 0);
      await run.start(RunActivity.run, title: '', text: '', plan: IntervalPlan.fromJson(plan.toJson()));
      go(run, 80, 4);
      final index = run.guide!.index, left = run.guide!.leftSec(run.activeSec.toDouble());
      expect(index, greaterThan(1));
      await written.read();
      final again = make();
      await again.recover();
      expect(again.guide!.index, index);
      expect(again.guide!.steps, hasLength(run.guide!.steps.length));
      expect(again.guide!.leftSec(again.activeSec.toDouble()), closeTo(left, 3));
      await run.discard();
      await again.discard();
    });

    test('distance uses the unit chosen for that sport', () {
      expect(runDistanceText(5), '\u20665.00 km\u2069'.contains('km') ? contains('5.00 km') : isNotEmpty);
      fit.setExerciseDistance('outdoor-run', 'mi');
      expect(runDistanceText(8.04672), contains('5.00 mi'));
      expect(runDistanceText(5, activity: RunActivity.ride), contains('5.00 km'));
      expect(runPaceText(300, RunActivity.run), contains('8:03 /mi'));
    });

    test('the voice speaks the language of its words', () {
      expect(runVoice.$2, 'en');
      setAppLanguage('hi');
      expect(runVoice.$2, 'hi');
      expect(runVoice.$1.intEasy, 'आराम से');
      setAppLanguage('ja');
      expect(runVoice.$2, 'en');
      expect(runVoice.$1.intEasy, 'Easy');
      setAppLanguage('en');
    });
  });

  test('no picture still carries the old name, and the launch screen matches the theme', () {
    final night = File('android/app/src/main/res/values-night/launch.xml').readAsStringSync();
    expect(night, contains('#0B1220'));
    expect(File('lib/services/run_source.dart').readAsStringSync(), contains("name: 'ic_stat_gymmane'"));
  });

  for (final size in [const Size(320, 568), const Size(412, 900)]) {
    testWidgets('tap the body or the picture to see it large at ${size.width}', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 150));
        }
      }

      await tester.pumpWidget(const GymManeApp());
      fit.openExercise('EIeI8Vf');
      await settle();
      await tester.tap(find.bySemanticsLabel(t.zoomPicture));
      await settle();
      expect(find.byType(ZoomView), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.tap(find.bySemanticsLabel('Close'));
      await settle();
      expect(tester.takeException(), isNull, reason: 'closed without zooming');
      await tester.tap(find.bySemanticsLabel(t.zoomPicture));
      await settle();
      final viewer = tester.widget<InteractiveViewer>(find.byType(InteractiveViewer));
      final spot = tester.getCenter(find.byType(InteractiveViewer));
      await tester.tapAt(spot);
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tapAt(spot);
      await settle();
      expect(viewer.transformationController!.value.getMaxScaleOnAxis(), closeTo(2.5, 0.01));
      await tester.tap(find.bySemanticsLabel('Close'));
      await settle();
      expect(find.byType(ZoomView), findsNothing);

      await tester.ensureVisible(find.byType(ExercisePartsCard));
      await settle();
      await tester.longPress(find.bySemanticsLabel(t.zoomBody));
      await settle();
      expect(find.byType(MuscleExplorer), findsOneWidget);
      expect(find.text('Middle chest'), findsWidgets);
      await tester.tap(find.text('Back').last);
      await settle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
