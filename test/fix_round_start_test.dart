import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/tips.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/catalog/program_templates.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/guide.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/body_rulers.dart';
import 'package:gymmane/widgets/glass.dart';
import 'package:gymmane/widgets/import_card.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.gamification = false;
    fit.onboarded = true;
    setAppLanguage('en');
  });

  void phone(WidgetTester tester, Size size, [double scale = 1.3]) {
    tester.view
      ..physicalSize = size
      ..devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  Finder next() => find.byType(GoButton).last;

  Future<void> press(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await settle(tester);
    await tester.tap(f);
    await settle(tester);
  }

  LoggedSession lift(DateTime at) => LoggedSession(at, 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
      ]);

  final ready = kProgramTemplates.firstWhere((p) => p.id == 'upperlower');

  group('start questions', () {
    testWidgets('skipping saves no body facts and no weigh-in', (tester) async {
      fit.onboarded = false;
      await open(tester);
      await tester.tap(find.text(t.skip2));
      await settle(tester);
      expect(fit.onboarded, isTrue);
      expect(fit.bodyKnown, isFalse);
      expect(fit.bodyweight, isEmpty);
      await close(tester);
    });

    testWidgets('answers survive a restart and only given facts are saved', (tester) async {
      phone(tester, const Size(360, 780), 1);
      fit.onboarded = false;
      await open(tester);
      await press(tester, next());
      expect(find.text(t.startGoalTitle), findsOneWidget);
      await press(tester, find.text(t.startRun));
      for (var i = 0; i < 4; i++) {
        await press(tester, next());
      }
      expect(find.text(t.onbBodyTitle), findsOneWidget);
      expect(find.text(t.startAdd), findsNWidgets(3));
      expect(find.text(sentenceCase(t.onbStep(5, 8))), findsOneWidget);
      await press(tester, find.text(t.startAdd).last);
      await press(tester, find.text(titleCase(t.save)).evaluate().isEmpty ? find.byType(PrimaryButton).last : find.text(titleCase(t.save)));
      expect(fit.bodyweight, isEmpty, reason: 'nothing is written before the end');
      await close(tester);

      await open(tester);
      expect(find.text(t.onbBodyTitle), findsOneWidget);
      expect(find.text(t.startAdd), findsNWidgets(2));
      await press(tester, next());
      await press(tester, find.text('3').last);
      await press(tester, next());
      expect(find.text(t.startRunTitle), findsOneWidget);
      expect(tester.getTopLeft(find.text(t.startRunTitle)).dy, lessThan(tester.getTopLeft(find.text(t.startPlanTitle)).dy));
      await press(tester, next());
      expect(find.text(t.onbSafeTitle), findsOneWidget);
      expect(fit.onboarded, isFalse);
      await press(tester, find.text(t.partNotNow));
      expect(fit.onboarded, isTrue);
      expect(fit.bodyKnown, isFalse);
      expect(fit.lacks('weight'), isFalse);
      expect(fit.bodyweight.single.kg, closeTo(65, 0.01));
      expect(Store.instance.note('onboarding') ?? '', isEmpty);
      await close(tester);
    });

    testWidgets('just track gives no suggestions', (tester) async {
      phone(tester, const Size(360, 780), 1);
      fit.onboarded = false;
      Store.instance.setNote('onboarding', jsonEncode({'at': 7, 'goal': 'track'}));
      await open(tester);
      expect(find.text(t.onbPlaceTitle), findsOneWidget);
      expect(find.text(t.startPlanTitle), findsNothing);
      await close(tester);
    });

    for (final size in const [Size(320, 640), Size(360, 780)]) {
      testWidgets('every step fits at ${size.width}', (tester) async {
        phone(tester, size);
        fit.onboarded = false;
        await open(tester);
        for (var i = 0; i < 7; i++) {
          expect(tester.takeException(), isNull, reason: 'step $i');
          await press(tester, next());
        }
        expect(tester.takeException(), isNull);
        await close(tester);
        Store.instance.setNote('onboarding', jsonEncode({'at': 8}));
        await open(tester);
        expect(find.text(t.onbSafeTitle), findsOneWidget);
        expect(tester.takeException(), isNull);
        await close(tester);
      });
    }
  });

  group('my week', () {
    test('a ready plan does not mix with a week already chosen', () {
      fit.useSplit('ppl6');
      fit.applyTemplate(ready);
      expect(fit.weeklyPlan, isEmpty);
      expect(fit.splitId, 'ppl6');
    });

    test('switching the week clears hand changes from today and keeps the old plan', () {
      fit.applyTemplate(ready);
      final days = Map.of(fit.weeklyPlan);
      fit.pickDay(shiftDays(todayDate(), 2), const SplitDay(muscles: ['chest']));
      fit.clearHandDates();
      fit.stopRoutineWeek();
      fit.useSplit('ul');
      expect(fit.weeklyPlan, isEmpty);
      expect(fit.splitDates, isEmpty);
      expect(fit.savedPlans.single.week, days);
    });

    testWidgets('choosing a ready week over routines asks first', (tester) async {
      phone(tester, const Size(360, 780), 1);
      fit.applyTemplate(ready);
      fit.goSplit();
      await open(tester);
      await press(tester, find.text(t.splitPpl6));
      expect(find.text(t.weekUseNewTitle), findsOneWidget);
      await press(tester, find.text(t.weekKeepOld));
      expect(fit.splitId, '');
      await press(tester, find.text(t.splitPpl6));
      await press(tester, find.text(t.weekUseNew));
      expect(fit.splitId, 'ppl6');
      expect(fit.weeklyPlan, isEmpty);
      await close(tester);
    });

    testWidgets('routines links to my week', (tester) async {
      fit.goRoutines();
      await open(tester);
      await press(tester, find.text(t.weekOpen));
      expect(fit.route, 'split');
      expect(find.text(t.splitTitle), findsWidgets);
      await close(tester);
    });
  });

  group('dates', () {
    testWidgets('India reads day first and takes a typed date that way', (tester) async {
      tester.platformDispatcher.localeTestValue = const Locale('en', 'IN');
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final at = DateTime(2026, 3, 5, 15, 55);
      expect(t.shortDate(at), '5 Mar');
      expect(t.clockTime(at), '3:55 pm');
      tester.platformDispatcher.alwaysUse24HourFormatTestValue = true;
      expect(t.clockTime(at), '15:55');
      await open(tester);
      final context = tester.element(find.byType(Scaffold).first);
      final words = MaterialLocalizations.of(context);
      expect(words.parseCompactDate('25/03/2002'), DateTime(2002, 3, 25));
      expect(words.formatMediumDate(at), contains('2026'));
      askBirthday(context, DateTime(2000, 6, 1));
      await settle(tester);
      expect(find.textContaining('2000'), findsWidgets);
      await close(tester);
    });
  });

  test('seasonal extras start off and stay on for people who had them', () {
    expect(fit.festiveOn, isFalse);
    final old = jsonDecode(fit.exportJson()) as Map<String, dynamic>..remove('festive');
    fit.importJson(jsonEncode(old));
    expect(fit.festiveOn, isTrue);
  });

  test('ideas wait for three weeks of training', () {
    fit.sessions.add(lift(DateTime.now()));
    expect(fit.enoughForIdeas, isFalse);
    fit.sessions.addAll([lift(shiftDays(todayDate(), -7)), lift(shiftDays(todayDate(), -14))]);
    expect(fit.enoughForIdeas, isTrue);
  });

  testWidgets('tips sit in their own space and the small title stays away', (tester) async {
    for (var i = 1; i < 30; i += 3) {
      fit.sessions.add(lift(DateTime.now().subtract(Duration(days: i))));
    }
    final before = Guide.instance;
    Guide.instance = Guide()
      ..active = true
      ..toured.addAll(kTourSections)
      ..seen = Guide().current;
    addTearDown(() => Guide.instance = before);
    fit.goProgress();
    await open(tester);
    final tip = Guide.instance.hintFor('progress')!;
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
    await settle(tester);
    final under = tester.getRect(find.text(tip.title())).bottom;
    for (final e in find.text(titleCase(t.progress)).hitTestable().evaluate()) {
      expect(tester.getRect(find.byElementPredicate((x) => x == e)).top, greaterThan(under), reason: 'no title on the tip');
    }
    expect(tester.widgetList<ClipRect>(find.byType(ClipRect)).where((c) => c.clipBehavior == Clip.hardEdge), isNotEmpty);
    expect(find.text(tip.title()), findsOneWidget);
    await close(tester);
  });

  testWidgets('without blur the top fade is solid under a title', (tester) async {
    blurEffects = false;
    addTearDown(() => blurEffects = true);
    await tester.pumpWidget(MaterialApp(theme: ThemeData(), home: Builder(builder: (context) => const SizedBox())));
    fit.setPerfLevel('lite');
    await open(tester);
    fit.pushRoute('preferences');
    await settle(tester);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -400));
    await settle(tester);
    final fades = tester
        .widgetList<DecoratedBox>(find.descendant(of: find.byType(EdgeBlur), matching: find.byType(DecoratedBox)))
        .map((d) => (d.decoration as BoxDecoration).gradient)
        .whereType<LinearGradient>();
    expect(fades.first.colors[2].a, 1);
    await close(tester);
  });

  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('the changed pages fit at ${size.width}', (tester) async {
      phone(tester, size);
      for (var i = 1; i < 30; i += 3) {
        fit.sessions.add(lift(DateTime.now().subtract(Duration(days: i))));
        fit.sessions.add(lift(DateTime.now().subtract(Duration(days: i))));
      }
      fit.applyTemplate(ready);
      await open(tester);
      for (final route in const ['home', 'split', 'routines', 'progress', 'run', 'tools', 'settings', 'wellness', 'preferences/widgets']) {
        fit.goHome();
        fit.pushRoute(route);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: route);
      }
      fit.goHome();
      fit.pushRoute('preferences/data');
      await settle(tester);
      await press(tester, find.byType(ImportCard));
      expect(find.text(t.chooseFile).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
      await close(tester);
    });
  }
}
