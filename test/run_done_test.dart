import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/run_line.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/session_photos.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/check_in.dart' show strainWord;
import 'package:gymmane/widgets/route_view.dart';
import 'package:gymmane/widgets/run_after_cards.dart';
import 'package:gymmane/widgets/run_done.dart';
import 'package:gymmane/widgets/ui_kit.dart' show sentenceCase;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final noon = todayDate().subtract(const Duration(hours: 12));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    fit
      ..setUnits('kg')
      ..onboarded = true
      ..gamification = false;
  });

  RouteTrack track(List<int> splits, int sec, Map<int, double>? efforts) => RouteTrack([
        for (var i = 0; i <= 40; i++)
          RoutePoint(12.97 + math.sin(i / 7) * 0.007, 77.59 + math.cos(i / 7) * 0.009, t: (sec * i / 40).round(), ele: 900.0 + i % 9),
      ], climb: 24, kmSplits: splits, efforts: efforts);

  LoggedSession run(int daysAgo, List<int> splits, double km, int sec,
      {String id = 'outdoor-run', Map<int, double>? efforts, bool route = true, int? hr}) {
    final s = LoggedSession(noon.subtract(Duration(days: daysAgo)), sec + 30, [
      LoggedExercise(id, 'Run', 'quads', [LoggedSet(0, 0, sec: sec, km: km)]),
    ], route: route ? track(splits, sec, efforts) : null, hrAvg: hr);
    fit.sessions
      ..add(s)
      ..sort((a, b) => a.date.compareTo(b.date));
    fit.persistNow();
    return s;
  }

  test('longer bars are faster kilometres, the fastest is marked, the last part has its length', () {
    final stops = runDoneStops(RunFacts.of(run(0, [380, 372, 368, 365, 380], 5.2, 1940)));
    expect([for (final s in stops) s.title], ['km 1', 'km 2', 'km 3', 'km 4', 'km 5', 'Finish, 200 m']);
    expect([for (final s in stops) s.best], [false, false, false, true, false, false]);
    expect(stops[3].bar, 1);
    expect(stops[0].bar, closeTo(0.35, 0.001));
    expect(stops[2].bar!, greaterThan(stops[1].bar!));
    expect(stops.last.time, '1:15');
  });

  test('one kilometre has no bar, an even distance has no rest, rides go by fives', () {
    expect(runDoneStops(RunFacts.of(run(0, [380], 1.0, 380))).single.bar, isNull);
    final ride = runDoneStops(RunFacts.of(run(1, List.filled(12, 150), 12.4, 1860, id: 'outdoor-cycling')));
    expect([for (final s in ride) s.title], ['km 5', 'km 10', 'Finish, 2.4 km']);
    expect(ride.first.time, '12:30');
  });

  test('only the part both runs have is compared, and only good news is told', () {
    run(3, [390, 382, 380, 378], 4, 1530);
    final s = run(0, [380, 372, 368, 365, 380], 5.2, 1940);
    final before = runBefore(s)!;
    expect(before.units, 4);
    expect(before.gap, closeTo(1530 - 1485, 12));
    fit.sessions.clear();
    run(3, [350, 350, 350, 350], 4, 1400);
    final slow = run(0, [380, 372, 368, 365, 380], 5.2, 1940);
    expect(runBefore(slow)!.gap, lessThan(-5));
    fit.beatRun = false;
    expect(runBefore(slow), isNull);
    expect(splitGap(const [], 5000, (m) => m / 3, 1000), isNull);
  });

  test('a new best names the distance and the gain, a doubtful one waits', () {
    run(40, [430, 425, 420, 420, 415], 5, 2110, efforts: {5000: 2110});
    final s = run(0, [380, 372, 368, 365, 380], 5.0, 1960, efforts: {5000: 1960});
    expect(runRecord(s)!.title, 'New best: 5 km in 32:40');
    expect(runRecord(s)!.medal, AwardId.km5);
    fit.sessions.clear();
    run(40, [430, 425, 420, 420, 415], 5, 2110, efforts: {5000: 2110});
    final wild = run(0, [300, 300, 300, 300, 300], 5.0, 1500, efforts: {5000: 1500});
    expect(runRecord(wild), isNull);
  });

  test('a workout with a run in it keeps the workout page', () {
    final s = run(0, [380], 1, 380);
    expect(RunDone.fits(s), isTrue);
    s.exercises.add(LoggedExercise('EIeI8Vf', 'Bench press', 'chest', [LoggedSet(8, 60)]));
    expect(RunDone.fits(s), isFalse);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 7; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('everything about a finished run can be reached', (tester) async {
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    run(3, [390, 382, 380, 378], 4, 1530);
    final s = run(0, [380, 372, 368, 365, 380], 5.2, 1940, efforts: {1000: 365}, hr: 152);
    fit.goHome();
    fit.openWorkout(s);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    expect(find.textContaining('faster than'), findsWidgets);
    expect(find.text('Climbed'), findsOneWidget);
    expect(find.text('152 bpm'), findsOneWidget);
    for (final label in [t.copyWorkout, t.stickerOpen, t.editEntry]) {
      expect(find.bySemanticsLabel(label), findsOneWidget);
    }
    expect(find.text(sentenceCase(t.done)), findsNothing);
    await tester.tap(find.bySemanticsLabel(t.rlShowRoute));
    await settle(tester);
    expect(find.byType(RouteHeroCard), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(t.rlShowLine));
    await settle(tester);
    for (var i = 1; i <= 5; i++) {
      expect(find.bySemanticsLabel('${t.rfHard} ${strainWord(i)}'), findsOneWidget);
    }
    await tester.ensureVisible(find.bySemanticsLabel('${t.rfHard} ${strainWord(3)}'));
    await settle(tester);
    await tester.tap(find.bySemanticsLabel('${t.rfHard} ${strainWord(3)}'));
    await settle(tester);
    expect(s.strain, 3);
    for (final type in [SessionPhotos, RunFeelCard, RunBestsCard]) {
      expect(find.byType(type, skipOffstage: false), findsOneWidget);
    }
    expect(find.text(t.stravaRow, skipOffstage: false), findsOneWidget);
    expect(find.text(t.rdEarlier, skipOffstage: false), findsOneWidget);
    semantics.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  for (final (size, scale) in const [(Size(320, 640), 1.6), (Size(360, 780), 1.3), (Size(393, 852), 1.0), (Size(820, 1180), 1.0)]) {
    testWidgets('finished runs fit ${size.width.round()}x${size.height.round()} at $scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      fit.goHome();
      await tester.pumpWidget(const GymManeApp());
      run(30, [430, 425, 420, 420, 415], 5, 2110, efforts: {5000: 2110});
      for (final (i, s) in [
        run(5, [380, 372, 368, 365, 380], 5.2, 1980, efforts: {5000: 1960}, hr: 152),
        run(4, [for (var i = 0; i < 42; i++) 330 + i % 9], 42.2, 14200),
        run(3, const [], 0.4, 200),
        run(2, const [], 0, 1800, route: false),
        run(1, const [], 5, 1800, id: 'running', route: false),
        run(0, List.filled(30, 140), 30.5, 4300, id: 'outdoor-cycling'),
      ].indexed) {
        RunDone.fresh = i.isEven ? s : null;
        fit.goHome();
        fit.openWorkout(s);
        await settle(tester);
        expect(find.byType(RunDone), findsOneWidget);
        expect(tester.takeException(), isNull);
        expect(find.text(sentenceCase(t.done)), i.isEven ? findsOneWidget : findsNothing);
      }
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
