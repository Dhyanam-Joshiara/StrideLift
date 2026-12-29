import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/wellness_screen.dart';
import 'package:gymmane/services/health_metrics.dart';
import 'package:gymmane/services/host.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/home_next.dart';
import 'package:gymmane/models/home_day.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime _at(int ago, int h, [int m = 0]) {
  final d = shiftDays(todayDate(), -ago);
  return DateTime(d.year, d.month, d.day, h, m);
}

List<double> _row(DateTime from, DateTime to) =>
    [to.millisecondsSinceEpoch.toDouble(), to.difference(from).inSeconds / 60];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('gymmane/health');
  var granted = <String>['sleep'];
  var rows = <List<double>>[];
  var reads = 0;
  var allow = false;
  Completer<void>? hold;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    setAppLanguage('en');
    granted = ['sleep'];
    rows = [];
    reads = 0;
    allow = false;
    hold = null;
    androidForTests = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, (c) async {
      switch (c.method) {
        case 'metricsGranted':
          return granted;
        case 'requestMetrics':
          if (allow) granted = ['sleep'];
          return allow;
        case 'readMetric':
          reads++;
          final now = [...rows];
          await hold?.future;
          return now;
        default:
          return null;
      }
    });
  });
  tearDown(() {
    androidForTests = null;
    fit.resetAllData();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> connect() async => fit.setHealthMetric(HealthMetric.sleep, true);

  List<double> lastNight() => _row(_at(1, 23, 40), _at(0, 7, 10));

  test('Home does not ask for a night the phone already knows', () async {
    rows = [_row(_at(2, 23), _at(1, 7)), lastNight()];
    await connect();
    fit.saveSleep(bed: _at(3, 23), wake: _at(2, 7));
    expect(homeNext(_at(0, 9)), isNot(contains(NextThing.sleep)));
  });

  test('a restore of a backup without the switch keeps reading sleep', () async {
    rows = [lastNight()];
    await connect();
    final old = fit.toJson()..['health'] = <String, dynamic>{};
    fit.applyBackup(old);
    await fit.refreshHealth();
    expect(fit.healthShown, contains(HealthMetric.sleep));
    expect(fit.phoneSleepOn(todayDate()).nightMin, 450);
  });

  test('a refresh asked while one runs reads again', () async {
    await connect();
    hold = Completer<void>();
    final first = fit.refreshHealth();
    await Future<void>.delayed(Duration.zero);
    rows = [lastNight()];
    final second = fit.refreshHealth();
    hold!.complete();
    await Future.wait([first, second]);
    expect(fit.phoneSleepOn(todayDate()).nightMin, 450);
  });

  testWidgets('while last night is missing it looks again a few times, only in the foreground', (tester) async {
    await connect();
    reads = 0;
    await fit.refreshHealthOnOpen();
    expect(reads, 1);
    await tester.pump(const Duration(seconds: 21));
    expect(reads, 2);
    rows = [lastNight()];
    await tester.pump(const Duration(seconds: 61));
    expect(reads, 3);
    expect(fit.sleepFeed, SleepFeed.got);
    await tester.pump(const Duration(minutes: 10));
    expect(reads, 3);

    rows = [];
    await fit.refreshHealthOnOpen();
    fit.stopNightWatch();
    reads = 0;
    await tester.pump(const Duration(minutes: 10));
    expect(reads, 0);
  });

  test('why nothing arrives', () async {
    expect(fit.sleepFeed, isNull, reason: 'no Health Connect, no line');
    granted = [];
    await fit.refreshHealth();
    expect(fit.sleepFeed, isNull);

    granted = ['sleep'];
    await connect();
    expect(fit.sleepFeed, SleepFeed.nothing);
    rows = [_row(_at(6, 23), _at(5, 7))];
    await fit.refreshHealth();
    expect(fit.sleepFeed, SleepFeed.waiting);
    expect(fit.lastPhoneNight, shiftDays(todayDate(), -5));
    rows = [_row(_at(0, 2), _at(0, 4, 40))];
    await fit.refreshHealth();
    expect(fit.sleepFeed, SleepFeed.shortOnly);
    granted = [];
    rows = [];
    await fit.refreshHealth();
    expect(fit.sleepFeed, SleepFeed.notAllowed);
    allow = true;
    expect(await fit.allowSleep(), isTrue);
    expect(fit.sleepFeed, SleepFeed.nothing);

    await fit.setHealthMetric(HealthMetric.sleep, false);
    expect(fit.sleepFeed, isNull, reason: 'switched off by the person: no nagging');
    fit.sleepSwitchedOff = false;
    expect(fit.sleepFeed, SleepFeed.off, reason: 'allowed, but the switch got lost');
    expect((fit.healthJson())['slOff'], isNull);
  });

  Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double scale = 1}) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(bottom: 48);
    tester.view.viewPadding = const FakeViewPadding(bottom: 48);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)), child: child!),
      home: Scaffold(
        body: Builder(builder: (context) => TextButton(onPressed: () => showSleepSheet(context), child: const Text('go'))),
      ),
    ));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
  }

  testWidgets('the sleep sheet starts from the night of the phone and says so', (tester) async {
    fit.saveSleep(bed: _at(2, 1), wake: _at(2, 5));
    rows = [lastNight()];
    await connect();
    await open(tester);
    expect(find.text('Last night came from Health Connect, 11:40 PM to 7:10 AM.'), findsOneWidget);
    await tester.ensureVisible(find.text(t.wellSave));
    await tester.tap(find.text(t.wellSave));
    await tester.pumpAndSettle();
    expect(fit.sleepOn(todayDate())!.minutes, 450);
  });

  testWidgets('a typed night that differs can take the times of the phone', (tester) async {
    fit.saveSleep(bed: _at(1, 22), wake: _at(0, 5));
    rows = [lastNight()];
    await connect();
    await open(tester, size: const Size(320, 640), scale: 1.6);
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text(t.sleepHcUse));
    await tester.tap(find.text(t.sleepHcUse));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.wellSave));
    await tester.tap(find.text(t.wellSave));
    await tester.pumpAndSettle();
    expect(fit.sleepOn(todayDate())!.minutes, 450);
  });

  testWidgets('a night that stopped coming says since when and how to fix it', (tester) async {
    rows = [_row(_at(6, 23), _at(5, 7))];
    await connect();
    await open(tester, size: const Size(320, 640), scale: 1.6);
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Nothing from Health Connect since'), findsOneWidget);
    rows = [lastNight()];
    await tester.ensureVisible(find.text(t.sleepHcCheck));
    await tester.tap(find.text(t.sleepHcCheck));
    await tester.pumpAndSettle();
    expect(find.textContaining('came from Health Connect'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
