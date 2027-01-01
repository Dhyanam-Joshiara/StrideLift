import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/brand.dart';
import 'package:gymmane/catalog/tips.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/app_updater.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/guide_host.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sizes = [(320.0, 640.0), (360.0, 780.0)];
  const hinted = ['nutrition', 'progress', 'run', 'routines', 'split', 'exercises', 'wellness'];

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

  Guide fresh({String current = kAppVersion}) => Guide.instance = Guide(current: current)..init();

  Future<void> open(WidgetTester tester, Size size) async {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
    await tester.pumpWidget(const GymManeApp());
  }

  Future<void> settle(WidgetTester tester, [int times = 12]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(minutes: 3));
    await tester.pump(const Duration(minutes: 3));
  }

  void offerUpdate([String version = '9.0.0']) => AppUpdater.instance
    ..supported = true
    ..stage = UpdateStage.available
    ..update = AppUpdate(version: version, notes: '• Better', url: Uri.parse('https://x'), bytes: 1 << 20, sha256: '');

  group('the list of tips', () {
    test('this version has a tip, or says on purpose that it has none', () {
      expect(kTips.any((x) => x.since == kAppVersion) || kVersionsWithoutTips.contains(kAppVersion), isTrue,
          reason: 'Add a tip with since: $kAppVersion to lib/catalog/tips.dart for what is new');
    });

    test('ids are unique and every tip has words', () {
      expect(kTips.map((x) => x.id).toSet().length, kTips.length);
      for (final tip in kTips) {
        expect(tip.title().trim(), isNotEmpty, reason: tip.id);
        expect(tip.body().trim(), isNotEmpty, reason: tip.id);
        expect(RegExp(r'^\d+\.\d+\.\d+$').hasMatch(tip.since), isTrue, reason: tip.id);
      }
    });

    test('every route in a tip is a screen the app has', () {
      final shell = File('lib/app/app_shell.dart').readAsStringSync();
      final screens = {
        'home',
        ...RegExp(r"_Category\('([a-z]+)'")
            .allMatches(File('lib/screens/settings_screen.dart').readAsStringSync())
            .map((m) => 'preferences/${m.group(1)!}'),
        ...RegExp(r"case '([a-z-]+)':\s*return (?:const )?\w+Screen\(").allMatches(shell).map((m) => m.group(1)!),
      };
      for (final tip in kTips) {
        if (tip.route != null) expect(screens, contains(tip.route), reason: tip.id);
      }
    });

    test('each main page has one hint', () {
      final routes = [for (final x in kTips) if (x.kind == TipKind.page) x.route];
      expect(routes, unorderedEquals(hinted));
    });
  });

  group('what has been seen', () {
    test('a new person gets the tour and no list of news', () {
      fit.onboarded = false;
      final g = fresh();
      expect((g.tourDue, g.seen), (false, null));
      g.welcome();
      expect((g.tourDue, g.newsDue), (true, false));
      g.finishTour();
      expect(fresh().tourDue, isFalse);
    });

    test('someone who updates sees the news once, newest first, five at most', () {
      final newest = kTips.map((x) => x.since).reduce((a, b) => isNewer(a, b) ? a : b);
      final g = fresh();
      expect((g.tourDue, g.newsDue), (false, true));
      expect(g.news.first.since, newest);
      expect(g.news.map((x) => x.since), everyElement(isNot('1.0.0')));
      expect(g.news.length, lessThanOrEqualTo(5));
      g.markNews();
      expect(fresh().newsDue, isFalse);
      Store.instance.setNote('guide', '{"seen":"0.9.0"}');
      final all = fresh().news;
      expect(all, hasLength(5));
      expect(all.first.since, newest);
      expect(all.any((x) => x.kind == TipKind.tour), isFalse);
    });

    test('a restored backup on a new phone stays quiet', () {
      fit.onboarded = false;
      final g = fresh();
      fit.sessions.add(LoggedSession(DateTime.now(), 600, const []));
      fit.onboarded = true;
      g.sync();
      expect((g.tourDue, g.newsDue, g.hintFor('progress')), (false, false, null));
    });

    test('closed hints stay closed and reset forgets them', () {
      final g = fresh();
      g.closeHint(g.hintFor('progress')!);
      expect(fresh().hintFor('progress'), isNull);
      fit.resetAllData();
      expect(Guide.instance.seen, isNull);
      expect(Guide.instance.hintFor('progress'), isNotNull);
    });
  });

  for (final (w, h) in sizes) {
    testWidgets('the tour walks through Home at ${w.toInt()}', (tester) async {
      final handle = tester.ensureSemantics();
      fit.onboarded = false;
      fresh().welcome();
      fit.onboarded = true;
      await open(tester, Size(w, h));
      await settle(tester);
      expect(find.text(t.tipCalendarTitle), findsOneWidget);
      expect(find.text('1 of 6'), findsOneWidget);
      for (final title in [t.tipTodayTitle, t.tipLogTitle, t.tipAddTitle, t.tipFoodTabTitle, t.tipFriendsTopTitle]) {
        await tester.tap(find.text(t.tipsNext));
        await settle(tester, 4);
        expect(find.text(title), findsWidgets, reason: title);
        expect(tester.takeException(), isNull, reason: title);
      }
      await tester.tap(find.text(t.tipsGotIt));
      await settle(tester, 4);
      expect(find.text(t.tipsStep(6, 6)), findsNothing);
      expect(Guide.instance.tourDue, isFalse);
      expect(tester.state<ScrollableState>(find.byType(Scrollable).first).position.pixels, 0);
      handle.dispose();
      await close(tester);
    });

    testWidgets('page hints fit and close for good at ${w.toInt()}', (tester) async {
      final handle = tester.ensureSemantics();
      (fresh()..skipAllTours()).markNews();
      Guide.instance.closed.clear();
      await open(tester, Size(w, h));
      for (final route in hinted) {
        fit.goHome();
        fit.pushRoute(route);
        await settle(tester, 4);
        final tip = Guide.instance.hintFor(route)!;
        expect(find.text(tip.title()), findsOneWidget, reason: route);
        expect(find.bySemanticsLabel(t.tipsClose), findsOneWidget, reason: route);
        final error = tester.takeException();
        if (route != 'nutrition' && route != 'routines') expect(error, isNull, reason: route);
        await tester.tap(find.bySemanticsLabel(t.tipsClose));
        await settle(tester, 2);
        expect(find.text(tip.title()), findsNothing, reason: route);
        tester.takeException();
      }
      handle.dispose();
      await close(tester);
    });

    testWidgets('news and the tips page fit at ${w.toInt()}', (tester) async {
      fresh();
      await open(tester, Size(w, h));
      await settle(tester);
      expect(find.text(t.tipsNewSub), findsOneWidget);
      offerUpdate();
      AppUpdater.instance.setAutomatic(true);
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.text(t.tipsNewSub))).pop();
      await settle(tester);
      expect(find.text(t.updateSafe), findsOneWidget, reason: 'the update follows the news');
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.text(t.updateSafe))).pop();
      await settle(tester);
      fit.pushRoute('tips');
      await settle(tester, 4);
      expect(find.text(t.tipsTourAgain), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.enterText(find.byType(TextField), 'warm');
      await tester.pump();
      expect(find.text(t.tipWarmTitle), findsOneWidget);
      expect(find.text(t.tipFoodTitle), findsNothing);
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.text(t.tipsTourAgain));
      await settle(tester, 4);
      await tester.tap(find.text(t.tourNameHome));
      await settle(tester);
      expect(find.text(t.tipCalendarTitle), findsOneWidget);
      await close(tester);
    });
  }

  testWidgets('back closes the tour and it does not return', (tester) async {
    fresh().welcome();
    await open(tester, const Size(360, 780));
    await settle(tester);
    expect(find.text(t.tipsSkip), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text(t.tipsSkip), findsNothing);
    expect((fit.route, Guide.instance.tourDue), ('home', false));
    await close(tester);
  });

  testWidgets('the update opens by itself once, never during a workout or over a sheet', (tester) async {
    (fresh()..skipAllTours()).markNews();
    offerUpdate();
    fit.startMuscles(const ['chest']);
    fit.startSession();
    await open(tester, const Size(360, 780));
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing);
    fit.goHome();
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing, reason: 'the workout is only parked');
    fit.discardSession();
    fit.pushRoute('split');
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing, reason: 'not on inner pages');
    fit.goProgress();
    await settle(tester);
    expect(find.text(t.updateSafe), findsOneWidget);
    await tester.tap(find.text(t.updateNotNow));
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing);
    fit.goHome();
    await settle(tester);
    expect(find.text(t.updateFound('9.0.0')), findsOneWidget);
    await close(tester);
    await open(tester, const Size(360, 780));
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing);
    await close(tester);
  });

  testWidgets('coming back after being away offers a newer version', (tester) async {
    GuideHost.away = Duration.zero;
    addTearDown(() => GuideHost.away = const Duration(minutes: 1));
    fresh().markNews();
    await open(tester, const Size(360, 780));
    await settle(tester);
    offerUpdate();
    AppUpdater.instance.setAutomatic(true);
    await settle(tester);
    expect(find.text(t.updateSafe), findsOneWidget);
    Navigator.of(tester.element(find.text(t.updateSafe))).pop();
    await settle(tester);
    offerUpdate('9.1.0');
    AppUpdater.instance.setAutomatic(true);
    await settle(tester);
    expect(find.text(t.updateSafe), findsNothing, reason: 'one pop-up per open');
    for (final s in [AppLifecycleState.inactive, AppLifecycleState.hidden, AppLifecycleState.paused,
        AppLifecycleState.hidden, AppLifecycleState.inactive, AppLifecycleState.resumed]) {
      tester.binding.handleAppLifecycleStateChanged(s);
    }
    await settle(tester);
    expect(find.text(t.updateSafe), findsOneWidget);
    await close(tester);
  });
}
