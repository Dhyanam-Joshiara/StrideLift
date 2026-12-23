import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/language_config.dart';
import 'package:gymmane/screens/help_topics.dart';
import 'package:gymmane/screens/settings_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/nutrition_widgets.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    englishOnlyForTests = null;
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  tearDown(() {
    englishOnlyForTests = null;
    fit.voiceLang = null;
    voiceLanguage = null;
    fit.setLanguage('en');
  });

  Map<String, dynamic> hindi() => {...fit.toJson(), 'language': 'hi', 'voice': true, 'voiceLang': 'es'};

  test('someone who had Hindi gets English and the choice stays stored', () {
    expect(kEnglishOnly, isTrue);
    expect(fit.tryApplyBackup(hindi()), isTrue);
    expect((appLanguage, t.languageName, vt.languageName, voiceLocale), ('en', 'English', 'English', 'en'));
    expect(fit.locale, const Locale('en'));
    expect((fit.toJson()['language'], fit.toJson()['voiceLang']), ('hi', 'es'));
    expect(NutritionWidgets.signature().split('|'), isNot(contains('hi')));

    fit.persistNow();
    fit.loadFromStore();
    expect((appLanguage, fit.toJson()['language']), ('en', 'hi'));

    englishOnlyForTests = false;
    fit.loadFromStore();
    expect((appLanguage, voiceLocale), ('hi', 'es'));
  });

  test('no language row in the settings search or the help', () {
    List<String> rows() => [for (final r in const SettingsScreen().searchRows) r.$2];
    expect(rows(), isNot(contains(t.languageLabel)));
    expect([for (final h in helpTopics()) '${h.question} ${h.answer}'].join().toLowerCase(), isNot(contains('language')));
    englishOnlyForTests = false;
    expect(rows(), contains(t.languageLabel));
  });

  testWidgets('the settings page has no language row', (tester) async {
    fit.voiceCoach = true;
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    for (final page in ['general', 'training']) {
      fit.pushRoute('preferences/$page');
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(t.languageLabel), findsNothing);
      expect(find.text(t.voiceLangLabel), findsNothing);
      expect(tester.takeException(), isNull);
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 12));
  });

  test('foods are still found by their names in other languages', () {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    FoodLibrary.parseDishes(File('assets/data/dishes.tsv').readAsStringSync());
    List<String> found(String q) => [for (final f in FoodLibrary.search(q, appLanguage)) f.id];
    for (final q in ['banana', 'kela', 'Plátano', 'platano', 'banane', 'Банан', '香蕉', 'バナナ', 'موز']) {
      expect(found(q), contains('a:banana'), reason: q);
    }
    expect(found('banana').first, 'a:banana');
    expect(FoodLibrary.search('Plátano', appLanguage).first.nameFor(appLanguage), 'Banana');
    expect(found('bananna'), contains('a:banana'));
  });

  test('all languages are still there', () {
    expect(appLanguages, hasLength(greaterThan(20)));
    expect(Directory('lib/l10n').listSync().where((f) => f.path.endsWith('.arb')), hasLength(appLanguages.length));
    expect(File('android/app/src/main/res-languages/values-es/shortcuts.xml').existsSync(), isTrue);
    final native = Directory('android/app/src/main/res').listSync().map((d) => d.path.split('/').last);
    expect(native.where((n) => RegExp(r'^values-[a-z]{2}(-|$)').hasMatch(n)), isEmpty);
    expect(File('android/app/build.gradle.kts').readAsStringSync(), contains('../lib/language_config.dart'));
    expect(File('lib/language_config.dart').readAsStringSync(), contains('kEnglishOnly = true'));
  });
}
