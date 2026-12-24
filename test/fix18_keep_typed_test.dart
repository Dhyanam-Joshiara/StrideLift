import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/exercises_screen.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/ui_kit.dart' show titleCase;
import 'package:gymmane/widgets/workout_notes.dart';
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

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  void phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  }

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await settle(tester);
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  }

  testWidgets('leaving a half written note asks first', (tester) async {
    phone(tester);
    fit.goNotes();
    fit.openNoteEditor();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, 'Half a thought');
    await tester.pump();
    await back(tester);
    expect(fit.route, 'note-edit');
    expect(find.text(t.keepTitle), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.tap(find.text(titleCase(t.keepWriting)));
    await settle(tester);
    expect(find.text('Half a thought'), findsOneWidget);
    await back(tester);
    await tester.tap(find.text(titleCase(t.save)).last);
    await settle(tester);
    expect(fit.route, 'notes');
    expect(fit.notes.single.text, 'Half a thought');
    await close(tester);
  });

  testWidgets('an unchanged note just closes, and throwing away keeps nothing', (tester) async {
    phone(tester);
    fit.goNotes();
    fit.openNoteEditor();
    await tester.pumpWidget(const GymManeApp());
    await settle(tester);
    await back(tester);
    expect(fit.route, 'notes');
    fit.openNoteEditor();
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, 'No');
    await tester.pump();
    await back(tester);
    await tester.tap(find.text(titleCase(t.keepDrop)));
    await settle(tester);
    expect(fit.route, 'notes');
    expect(fit.notes, isEmpty);
    await close(tester);
  });

  Future<BuildContext> host(WidgetTester tester) async {
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: Scaffold(body: Builder(builder: (c) {
      context = c;
      return const SizedBox();
    }))));
    return context;
  }

  final sheets = <String, void Function(BuildContext)>{
    'own exercise': (c) => showCreateExerciseSheet(c),
    'new food': (c) => showFoodEditor(c),
    'quick add': (c) => showQuickAddSheet(c, Meal.breakfast),
    'workout note': (c) => showWorkoutNoteEditor(c, 'EIeI8Vf'),
  };

  for (final sheet in sheets.entries) {
    testWidgets('${sheet.key} asks before typed text is lost', (tester) async {
      phone(tester);
      var context = await host(tester);
      sheet.value(context);
      await settle(tester);
      await back(tester);
      expect(find.byType(TextField), findsNothing, reason: 'nothing typed, nothing asked');
      context = await host(tester);
      sheet.value(context);
      await settle(tester);
      await tester.enterText(find.byType(TextField).first, 'Mine');
      await tester.pump();
      await back(tester);
      expect(find.text(t.keepTitle), findsOneWidget);
      await tester.tap(find.text(titleCase(t.keepWriting)));
      await settle(tester);
      expect(find.text('Mine'), findsOneWidget);
      await tester.tapAt(const Offset(10, 10));
      await settle(tester);
      await tester.tap(find.text(titleCase(t.keepDrop)));
      await settle(tester);
      expect(find.byType(TextField), findsNothing);
      expect(tester.takeException(), isNull);
      await close(tester);
    });
  }
}
