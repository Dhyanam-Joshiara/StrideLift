import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/brand.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/map_math.dart';
import 'package:gymmane/models/route_track.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/map_tiles.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/route_map.dart';
import 'package:gymmane/widgets/route_view.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<Uint8List> fakeTile() async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  c.drawRect(const Rect.fromLTWH(0, 0, 256, 256), Paint()..color = const Color(0xFFF2EFE9));
  c.drawRect(const Rect.fromLTWH(20, 24, 90, 70), Paint()..color = const Color(0xFFC8E3B4));
  c.drawRect(const Rect.fromLTWH(150, 150, 80, 90), Paint()..color = const Color(0xFFD9D0C9));
  c.drawRect(const Rect.fromLTWH(0, 180, 110, 76), Paint()..color = const Color(0xFFAAD3DF));
  final road = Paint()..color = const Color(0xFFFFFFFF);
  c.drawRect(const Rect.fromLTWH(0, 120, 256, 12), road);
  c.drawRect(const Rect.fromLTWH(128, 0, 10, 256), road);
  c.drawRect(const Rect.fromLTWH(0, 40, 256, 5), road);
  c.drawRect(const Rect.fromLTWH(60, 0, 4, 256), Paint()..color = const Color(0xFFF7C77E));
  final image = await rec.endRecording().toImage(256, 256);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}

RouteTrack loop() => RouteTrack([
      for (var i = 0; i <= 60; i++)
        RoutePoint(28.6 + 0.006 * math.sin(i / 60 * 2 * math.pi), 77.2 + 0.008 * math.cos(i / 60 * 2 * math.pi), t: i * 30),
    ]);

LoggedSession ran() => LoggedSession(todayDate().add(const Duration(hours: 7)), 1800, [
      LoggedExercise('outdoor-run', 'Outdoor run', 'cardio', [LoggedSet(0, 0, km: 4.4, sec: 1800)]),
    ], route: loop());

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final asked = <http.Request>[];
  late Uint8List png;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    MapTiles.instance = MapTiles(folder: () async => null, client: MockClient((r) async {
      asked.add(r);
      return http.Response.bytes(png, 200);
    }));
    fit.resetAllData();
    setAppLanguage('en');
    fit
      ..onboarded = true
      ..gamification = false;
    asked.clear();
  });

  test('tile maths', () {
    expect(mercator(0, 0), const Offset(0.5, 0.5));
    expect(mercator(85.05112878, -180).dy, closeTo(0, 1e-6));
    final london = mercator(51.5074, -0.1278);
    expect([(london.dx * 1024).floor(), (london.dy * 1024).floor()], [511, 340]);
    const size = Size(320, 200);
    final points = [mercator(28.6, 77.2), mercator(28.61, 77.22)];
    final cam = MapCamera.fit(points, size);
    for (final p in points) {
      expect((Offset.zero & size).contains(cam.toScreen(p, size)), isTrue);
    }
    expect((cam.toWorld(cam.toScreen(points.first, size), size) - points.first).distance, lessThan(1e-12));
    expect(MapCamera.fit([points.first], size).zoom, kMapFitZoom);
    final tiles = cam.tiles(size);
    expect(tiles.length, lessThan(9));
    for (final (id, _) in tiles) {
      expect(id.z, cam.zoom.round());
      expect(id.x, inInclusiveRange(0, (1 << id.z) - 1));
    }
    expect(cam.zoomedAt(30, Offset.zero, size).zoom, kMapMaxZoom);
    final held = cam.toWorld(const Offset(10, 10), size);
    expect((cam.zoomedAt(cam.zoom + 1, const Offset(10, 10), size).toWorld(const Offset(10, 10), size) - held).distance, lessThan(1e-12));
  });

  test('server address', () {
    expect(validTileUrl(kOsmTileUrl), isTrue);
    expect(validTileUrl('http://a.example/{z}/{x}/{y}.png'), isFalse);
    expect(validTileUrl('https://a.example/{z}/{x}.png'), isFalse);
    expect(MapTiles.userAgent, '$kAppName/$kAppVersion (+$kRepoUrl)');
  });

  const owner = 'test';

  Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 250));

  test('nothing is asked before the yes, then two at a time', () async {
    png = await fakeTile();
    var open = 0, most = 0, count = 0;
    final tiles = MapTiles(folder: () async => null, client: MockClient((r) async {
      count++;
      most = math.max(most, ++open);
      await Future<void>.delayed(const Duration(milliseconds: 5));
      open--;
      expect(r.headers['User-Agent'], MapTiles.userAgent);
      expect(r.url.host, 'tile.openstreetmap.org');
      return http.Response.bytes(png, 200);
    }));
    final ids = [for (var x = 0; x < 8; x++) (z: 12, x: x, y: 0)];
    tiles.want(owner, ids);
    fit.setMapOn(false);
    tiles.want(owner, ids);
    await settle();
    expect(count, 0);
    fit.setMapOn(true);
    tiles.want(owner, ids);
    await settle();
    expect(count, 8);
    expect(most, 2);
    expect(tiles.image(ids.first), isNotNull);
    tiles.want(owner, ids);
    await settle();
    expect(count, 8);
  });

  test('a week on disk, a size limit, stale tiles when offline and polite retries', () async {
    png = await fakeTile();
    final dir = await Directory.systemTemp.createTemp('tiles');
    var now = DateTime.now(), count = 0, status = 200;
    MapTiles make() => MapTiles(
        folder: () async => dir,
        now: () => now,
        client: MockClient((r) async {
          count++;
          return http.Response.bytes(status == 200 ? png : Uint8List(0), status);
        }));
    fit.setMapOn(true);
    const id = (z: 3, x: 1, y: 1);
    Future<MapTiles> ask() async {
      final m = make()..want(owner, [id]);
      await settle();
      return m;
    }

    await ask();
    now = now.add(const Duration(days: 6));
    expect((await ask()).image(id), isNotNull);
    expect(count, 1);
    now = now.add(const Duration(days: 2));
    status = 500;
    final m = await ask();
    expect(count, 2);
    expect(m.image(id), isNotNull);
    await dir.delete(recursive: true);
    await dir.create();
    final off = await ask();
    expect(off.image(id), isNull);
    off.want(owner, [id]);
    await settle();
    expect(count, 3);
    now = now.add(const Duration(seconds: 31));
    status = 429;
    off.want(owner, [id]);
    await settle();
    now = now.add(const Duration(minutes: 5));
    off.want(owner, [(z: 3, x: 2, y: 1)]);
    await settle();
    expect(count, 4);

    for (var i = 0; i < 10; i++) {
      final f = File('${dir.path}/f$i');
      await f.writeAsBytes(Uint8List(1000));
      await f.setLastModified(DateTime(2026, 1, i + 1));
    }
    final small = make()..diskLimit = 5000;
    await small.prune();
    final left = [await for (final f in dir.list()) f.uri.pathSegments.last]..sort();
    expect(left, ['f6', 'f7', 'f8', 'f9']);
    await small.clear();
    expect(await dir.exists(), isFalse);
  });

  Future<void> wait(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 250));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 30)));
    }
  }

  testWidgets('ask once, map with credit, large map, small screen with large text', (tester) async {
    tester.view.physicalSize = const Size(640, 1280);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = const FakeViewPadding(bottom: 96);
    tester.view.viewPadding = const FakeViewPadding(bottom: 96);
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    png = (await tester.runAsync(fakeTile))!;
    final urls = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(const MethodChannel('plugins.flutter.io/url_launcher'), (c) async {
      if (c.method == 'launch') urls.add((c.arguments as Map)['url'] as String);
      return true;
    });
    final s = ran();
    fit.sessions.add(s);
    await tester.pumpWidget(const GymManeApp());
    fit.openWorkout(s);
    await wait(tester);
    expect(find.text(t.mapAskBody), findsOneWidget);
    expect(find.byType(RouteMap), findsNothing);
    expect(asked, isEmpty);
    await Scrollable.ensureVisible(tester.element(find.text(t.mapAskYes)), alignment: 0.5);
    await wait(tester);
    await tester.tap(find.text(t.mapAskYes));
    await wait(tester);
    expect(fit.mapOn, isTrue);
    expect(find.text(t.mapAskBody), findsNothing);
    expect(asked, isNotEmpty);
    expect(asked.length, lessThan(13));
    expect(find.text('© OpenStreetMap contributors'), findsOneWidget);
    await Scrollable.ensureVisible(tester.element(find.byType(MapCredit)), alignment: 0.5);
    await wait(tester);
    expect(tester.getSize(find.byType(MapCredit)).height, greaterThanOrEqualTo(44));
    await tester.tap(find.byType(MapCredit));
    await tester.pump();
    expect(urls.single, contains('openstreetmap.org/copyright'));
    await tester.tapAt(tester.getCenter(find.byType(RouteMap)));
    await wait(tester);
    expect(find.byType(LargeMap), findsOneWidget);
    final credit = find.descendant(of: find.byType(LargeMap), matching: find.byType(MapCredit));
    expect(tester.getBottomLeft(credit).dy, lessThanOrEqualTo(640 - 48));
    await tester.tap(find.bySemanticsLabel(t.mapZoomIn));
    await wait(tester);
    await tester.drag(find.byType(LargeMap), const Offset(60, 40));
    await wait(tester);
    await tester.tap(find.bySemanticsLabel(t.mapWhole));
    await wait(tester);
    await tester.tap(find.bySemanticsLabel('Close'));
    await wait(tester);
    expect(find.byType(LargeMap), findsNothing);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('no tiles leaves the drawn line and no words', (tester) async {
    MapTiles.instance = MapTiles(folder: () async => null, client: MockClient((r) async => throw const SocketException('off')));
    fit.setMapOn(true);
    await tester.pumpWidget(MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
            body: SizedBox(
                height: 300,
                child: RouteMap(lines: [[mercator(1, 1), mercator(1.01, 1.01)]], color: Colors.red, under: const Text('line'))))));
    await wait(tester);
    expect(find.text('line'), findsOneWidget);
    expect(find.byType(MapCredit), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('only my line keeps the line and asks for nothing', (tester) async {
    fit.setMapOn(false);
    final s = ran();
    fit.sessions.add(s);
    await tester.pumpWidget(const GymManeApp());
    fit.openWorkout(s);
    await wait(tester);
    expect(find.byType(RouteArt), findsOneWidget);
    expect(find.byType(RouteMap), findsNothing);
    expect(find.text(t.mapAskBody), findsNothing);
    fit.pushRoute('preferences/training');
    await wait(tester);
    expect(tester.takeException(), isNull);
    expect(asked, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}
