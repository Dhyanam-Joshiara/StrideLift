import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/desktop.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/help_topics.dart';
import 'package:gymmane/screens/log_sport_sheet.dart';
import 'package:gymmane/screens/split_screen.dart' show PickChip;
import 'package:gymmane/screens/template_sheet.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/progress_reminder.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/award_celebration.dart';
import 'package:gymmane/widgets/level_line.dart';
import 'package:gymmane/widgets/liquid_notch.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

LoggedSession did(int ago) => LoggedSession(DateTime.now().subtract(Duration(days: ago)), 1800, [
      LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 20)]),
    ]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    ProgressReminder.instance.enabled = false;
    fit.resetAllData();
    fit
      ..onboarded = true
      ..startCountdown = false
      ..gamification = false;
    fit.setPerfLevel('lite');
    fit.setLanguage('en');
    fit.goHome();
  });

  Future<void> settle(WidgetTester tester, [int times = 6]) async {
    for (var i = 0; i < times; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> open(WidgetTester tester, Size size, double scale) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  }

  BuildContext page(WidgetTester tester) => tester.element(find.byType(Scaffold).first);

  test('new people follow their phone, old data keeps its theme', () {
    expect(FitState().themePref, 'system');
    final old = jsonDecode(fit.exportJson()) as Map<String, dynamic>..['theme'] = 'dark';
    fit.importJson(jsonEncode(old));
    expect(fit.themePref, 'dark');
  });

  for (final (size, scale) in const [(Size(393, 852), 1.0), (Size(320, 640), 1.6)]) {
    testWidgets('Back stays while a coloured page is scrolled, ${size.width.round()}', (tester) async {
      final handle = tester.ensureSemantics();
      await open(tester, size, scale);
      for (final (go, route) in [(fit.goRun, 'run'), (fit.goWellness, 'wellness'), (fit.goCycle, 'cycle')]) {
        fit.goHome();
        await settle(tester);
        go();
        await settle(tester);
        expect(fit.route, route);
        final scroll = tester
            .stateList<ScrollableState>(find.byType(Scrollable))
            .where((s) => s.position.axis == Axis.vertical && s.position.maxScrollExtent > 260)
            .firstOrNull;
        if (scroll == null) continue;
        scroll.position.jumpTo(scroll.position.maxScrollExtent);
        await settle(tester);
        final word = MaterialLocalizations.of(page(tester)).backButtonTooltip;
        final back = find.bySemanticsLabel(word).last;
        expect(tester.getTopLeft(back).dy, inInclusiveRange(0, 20), reason: route);
        expect(tester.getSize(back).shortestSide, greaterThanOrEqualTo(44));
        await tester.tapAt(tester.getCenter(back));
        await settle(tester);
        expect(fit.route, 'home', reason: route);
      }
      handle.dispose();
      await close(tester);
    });

    testWidgets('logging a sport: the usual ones first, Save always there, ${size.width.round()}', (tester) async {
      await open(tester, size, scale);
      fit.sessions.add(LoggedSession(DateTime.now(), 1800, [LoggedExercise('badminton', 'Badminton', 'shoulders', [LoggedSet(0, 0)])]));
      showLogSportSheet(page(tester));
      await settle(tester);
      final sheet = find.byType(LogSportSheet);
      expect(find.descendant(of: sheet, matching: find.byType(PickChip)), findsNWidgets(7));
      expect(tester.getBottomLeft(find.text(t.runLogSave)).dy, lessThan(size.height));
      expect(tester.widgetList<PickChip>(find.byType(PickChip)).first.on, isTrue);
      await Scrollable.ensureVisible(tester.element(find.text(t.sportAll)), alignment: 0.5);
      await settle(tester, 2);
      await tester.tap(find.text(t.sportAll));
      await settle(tester);
      expect(find.descendant(of: sheet, matching: find.byType(PickChip)), findsNWidgets(kLoggableSports.length));
      expect(tester.getBottomLeft(find.text(t.runLogSave)).dy, lessThan(size.height));
      await close(tester);
    });
  }

  test('people above level 25 hear once why the number changed', () {
    fit.gamification = true;
    fit.importJson(fit.exportJson());
    expect(fit.oldLevel, isNull);
  });

  testWidgets('the level line says it until the window was opened', (tester) async {
    fit.gamification = true;
    final data = {'sessions': [for (var i = 1; i <= 300; i++) did(i).toJson()], 'onboarded': true};
    Store.instance.save(data);
    fit.loadFromStore();
    fit.setPerfLevel('lite');
    fit.refreshPlay();
    final was = fit.oldLevel;
    expect(was, 31);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: Scaffold(body: ListenableBuilder(listenable: fit, builder: (_, _) => LevelLine()))));
    expect(find.text(t.lvNew(fit.level.level)), findsOneWidget);
    await tester.tap(find.byType(LevelLine));
    await settle(tester);
    expect(find.text(t.lvNew(fit.level.level)), findsNWidgets(2));
    Navigator.pop(tester.element(find.byType(LevelSheet)));
    await settle(tester);
    expect(fit.oldLevel, isNull);
    expect(find.text(t.lvNew(fit.level.level)), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('a plan with other days offers one weekly number, undo brings the old one back', (tester) async {
    fit.updateProfile(weeklyGoalDelta: 2);
    await open(tester, const Size(393, 852), 1);
    showTemplateLook(page(tester), kProgramTemplates.first, onAdded: () {});
    await settle(tester);
    await tester.tap(find.text(t.planAdd));
    await settle(tester);
    if (find.text(t.easyPlanYes).evaluate().isNotEmpty) {
      await tester.tap(find.text(t.easyPlanYes));
      await settle(tester);
    }
    expect(find.text(t.planGoalTitle(3)), findsOneWidget);
    await tester.tap(find.text(t.planGoalYes));
    await settle(tester, 8);
    expect(fit.profile.weeklyGoal, 3);
    await tester.tap(find.text(t.undo));
    await settle(tester);
    expect(fit.profile.weeklyGoal, 2);
    expect(fit.routines, isEmpty);
    await close(tester);
  });

  testWidgets('new medals never cover the buttons on Profile', (tester) async {
    fit.gamification = true;
    fit.goSettings();
    await open(tester, const Size(393, 852), 1);
    fit.pendingAwards.add(AwardId.firstStep);
    fit.persistNow();
    fit.goHome();
    fit.goSettings();
    await settle(tester, 20);
    expect(notchToastShowing(page(tester)), isFalse);
    await close(tester);
  });

  testWidgets('the picture for sharing is not read aloud', (tester) async {
    final handle = tester.ensureSemantics();
    await open(tester, const Size(393, 852), 1);
    showDialog<void>(
        context: page(tester), useSafeArea: false, builder: (_) => AwardCelebration(id: AwardId.firstWorkout, onClose: () {}));
    await settle(tester, 20);
    expect(find.semantics.byLabel(t.awardUnlocked.toUpperCase()), findsOne);
    handle.dispose();
    await close(tester);
  });

  test('the cycle tile rests from 55 on, unless it is switched on', () {
    DateTime born(int age) => DateTime(DateTime.now().year - age - 1, 1, 1);
    fit.updateProfile(sex: 'female', birthday: born(40));
    expect(fit.cycleForMe, isTrue);
    fit.updateProfile(birthday: born(63));
    expect(fit.cycleForMe, isFalse);
    expect(fit.cycleOfferDue, isFalse);
    fit.cycleOn = true;
    expect(fit.cycleForMe, isTrue);
  });

  test('the search knows the words people type', () {
    fit.gamification = true;
    for (final (word, id) in const [('cover', 'cover'), ('coach', 'coach'), ('level', 'level'), ('fasting', 'fast'), ('race', 'races')]) {
      expect(helpTopics().where((h) => h.matches(word)).map((h) => h.id), contains(id), reason: word);
    }
  });

  testWidgets('a wide window shows the coloured top as a card', (tester) async {
    DesktopScope.forceWide = true;
    addTearDown(() => DesktopScope.forceWide = false);
    fit.bgPattern = 'grid';
    fit.goSettings();
    await open(tester, const Size(1280, 900), 1);
    final name = find.text(fit.displayName).first;
    final card = find.ancestor(of: name, matching: find.byWidgetPredicate((w) => w is ClipRRect && w.borderRadius == BorderRadius.circular(28)));
    expect(card, findsWidgets);
    expect(tester.getTopLeft(card.first).dy, greaterThan(20));
    await close(tester);
  });

  testWidgets('a long title gets smaller before it is cut', (tester) async {
    await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: const Scaffold(body: SizedBox(width: 165, child: ScreenTitle('Exercises', size: 22)))));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(tester.widget<Text>(find.text('Exercises')).style!.fontSize, lessThan(22));
    await tester.pumpWidget(const SizedBox());
  });
}
