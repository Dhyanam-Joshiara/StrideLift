import 'package:flutter/material.dart';
import 'dart:ui' show Tristate;

import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/screens/social/social_home.dart';
import 'package:gymmane/screens/sticker_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/award_celebration.dart';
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
    final now = DateTime.now();
    for (var d = 1; d <= 20; d += 3) {
      fit.sessions.add(LoggedSession(now.subtract(Duration(days: d)), 1800, [
        LoggedExercise('EIeI8Vf', 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
      ]));
    }
  });

  List<String> nameless(WidgetTester tester) {
    final out = <String>[];
    void walk(SemanticsNode node) {
      final data = node.getSemanticsData();
      final tappable = data.hasAction(SemanticsAction.tap) || data.hasAction(SemanticsAction.longPress);
      final named = [data.label, data.value, data.hint, data.tooltip].any((s) => s.trim().isNotEmpty);
      if (tappable && !named && !node.isInvisible && !data.flagsCollection.isHidden) {
        final el = (tester.allRenderObjects.where((r) => r.debugSemantics == node).firstOrNull?.debugCreator as DebugCreator?)?.element;
        final icons = <String>[];
        void look(Element e) {
          final w = e.widget;
          if (w is Icon) icons.add('${w.icon?.codePoint.toRadixString(16)}');
          if (w.runtimeType.toString().contains('Svg') || w is Text) icons.add(w.toStringShort() + (w is Text ? ' ${w.data}' : ''));
          e.visitChildren(look);
        }
        if (el != null) look(el);
        final chain = el?.debugGetDiagnosticChain().map((e) => e.widget.runtimeType.toString()).where((n) => n.startsWith('_') && !n.startsWith('_Gesture') && !n.startsWith('_Focus') && !n.startsWith('_Single')).take(4).join('<');
        out.add('${node.rect.width.round()}x${node.rect.height.round()} $chain $icons');
      }
      node.visitChildren((c) {
        walk(c);
        return true;
      });
    }

    walk(tester.binding.rootPipelineOwner.semanticsOwner?.rootSemanticsNode ??
        tester.binding.renderViews.first.owner!.semanticsOwner!.rootSemanticsNode!);
    return out;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  testWidgets('every tappable thing on the main pages has a name', (tester) async {
    final handle = tester.ensureSemantics();
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final found = <String, List<String>>{};
    fit.goHome();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    void check(String page) {
      tester.takeException();
      final list = nameless(tester);
      if (list.isNotEmpty) found[page] = list;
    }

    check('home');
    for (final route in const [
      'progress', 'nutrition', 'settings', 'preferences', 'preferences/general', 'preferences/data', 'history',
      'routines', 'split', 'exercises', 'tools', 'measures', 'wellness', 'awards', 'run', 'notes', 'timeline', 'about',
    ]) {
      fit.goHome();
      fit.pushRoute(route);
      await settle(tester);
      check(route);
    }
    fit.goHome();
    fit.startMuscles(const ['chest']);
    await settle(tester);
    check('train');
    fit.startSession();
    await settle(tester);
    check('session');
    fit.discardSession();
    fit.goHome();
    await settle(tester);
    handle.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
    expect(found, isEmpty);
  });

  testWidgets('the Friends card on Home has a name at any time of the day', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: ListView(children: const [FriendsHomeCard()]))));
    await settle(tester);
    expect(find.text(t.socStart), findsOneWidget);
    expect(nameless(tester), isEmpty);
    handle.dispose();
  });

  testWidgets('the back button on History is only the button', (tester) async {
    final handle = tester.ensureSemantics();
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    fit.goHome();
    fit.pushRoute('history');
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    final back = tester.getSemantics(find.bySemanticsLabel(RegExp('^Back')).first);
    expect(back.rect.width, lessThan(80));
    expect(back.rect.height, lessThan(80));
    handle.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  testWidgets('a medal can be closed by name', (tester) async {
    final handle = tester.ensureSemantics();
    var closed = 0;
    await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(body: AwardCelebration(id: AwardId.values.first, onClose: () => closed++))));
    await settle(tester);
    expect(nameless(tester), isEmpty);
    handle.dispose();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  Future<BuildContext> host(WidgetTester tester) async {
    tester.view
      ..physicalSize = const Size(393, 852)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (c) {
      context = c;
      return const SizedBox();
    }))));
    return context;
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  }

  testWidgets('muscles on the drawing can be chosen by name', (tester) async {
    final handle = tester.ensureSemantics();
    fit.goHome();
    fit.startMuscles(const []);
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    final chest = find.semantics.byPredicate((n) => n.label == t.muscle('chest') && n.getSemanticsData().hasAction(SemanticsAction.tap));
    expect(chest, findsOne);
    tester.semantics.tap(chest);
    await settle(tester);
    expect(fit.selectedMuscles, contains('chest'));
    expect(chest.evaluate().single.getSemanticsData().flagsCollection.isSelected, Tristate.isTrue);
    handle.dispose();
    fit.closeTrain();
    await leave(tester);
  });

  testWidgets('switches say on or off', (tester) async {
    final handle = tester.ensureSemantics();
    final context = await host(tester);
    showTrackersSheet(context);
    await settle(tester);
    final switches = find.semantics.byPredicate((n) => n.getSemanticsData().flagsCollection.isToggled != Tristate.none);
    expect(switches, findsAtLeast(3));
    for (final node in switches.evaluate()) {
      expect(node.getSemanticsData().label.trim(), isNotEmpty);
    }
    expect(nameless(tester), isEmpty);
    handle.dispose();
    await leave(tester);
  });

  testWidgets('create my dish, new supplement and the share editor name every button', (tester) async {
    final handle = tester.ensureSemantics();
    var context = await host(tester);
    showSupplementEditor(context);
    await settle(tester);
    expect(nameless(tester), isEmpty);
    expect(find.bySemanticsLabel(t.memoCamera), findsOneWidget);
    await leave(tester);
    context = await host(tester);
    final meal = Meal.breakfast;
    final entry = fit.logQuick('Poha', const Macros(kcal: 200), meal: meal)!;
    showDishEditor(context, recipe: fit.saveRecipe('Mine', [entry, entry.copyWith(id: 'b')]), meal: meal);
    await settle(tester);
    expect(nameless(tester), isEmpty);
    await leave(tester);
    context = await host(tester);
    showStickerEditor(context, fit.sessions.last);
    await settle(tester);
    expect(nameless(tester), isEmpty);
    expect(find.bySemanticsLabel(t.colorWhite), findsOneWidget);
    expect(find.bySemanticsLabel(t.colorOwn), findsOneWidget);
    expect(find.bySemanticsLabel(t.stickerLookN(1)), findsOneWidget);
    handle.dispose();
    await leave(tester);
  });

  testWidgets('steppers say what they change', (tester) async {
    final handle = tester.ensureSemantics();
    await host(tester);
    await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark, home: Scaffold(body: ToolRow(label: 'Servings', control: StepperControl(value: '2', onDec: () {}, onInc: () {})))));
    expect(find.bySemanticsLabel(t.stepLess('servings')), findsOneWidget);
    expect(find.bySemanticsLabel(t.stepMore('servings')), findsOneWidget);
    handle.dispose();
    await leave(tester);
  });

  testWidgets('a full screen medal hides the page behind it', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
            body: Stack(children: [
          TextButton(onPressed: () {}, child: const Text('Behind the medal')),
          AwardCelebration(id: AwardId.values.first, onClose: () {}),
        ]))));
    await settle(tester);
    expect(find.semantics.byLabel('Behind the medal'), findsNothing);
    handle.dispose();
    await leave(tester);
  });
}
