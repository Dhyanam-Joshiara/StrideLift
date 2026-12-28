import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:gymmane/models/meal_line.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/services/food_library.dart';

String _number(double v) => v == v.roundToDouble() ? '${v.round()}' : '$v';

String describeLine(LineBook book, String line) {
  final out = <String>[];
  final items = book.parse(line.replaceAll(r'\n', '\n'));
  final matches = book.matchAll(items);
  for (final (n, item) in items.indexed) {
    final match = matches[n];
    final meal = item.meal == null ? '' : '@${item.meal!.id} ';
    if (!match.found) {
      out.add('$meal?');
      continue;
    }
    final id = match.ids.first;
    final LineAmount a;
    var shown = id;
    if (id.startsWith(kDishPrefix)) {
      final dish = FoodLibrary.dishes.firstWhere((d) => '$kDishPrefix${d.id}' == id);
      a = dishAmount(dish.items.fold(0.0, (s, i) => s + i.$2), item);
    } else {
      a = foodAmount(FoodLibrary.byId(id)!.item('en'), item);
      shown = id.substring(kLibraryPrefix.length);
    }
    out.add('$meal$shown${a.byWeight ? '=' : '*'}${_number(a.count)}');
  }
  return out.join('; ');
}

List<(String, String)> lineTable(String path) => [
      for (final l in File(path).readAsLinesSync())
        if (l.trim().isNotEmpty) (l.split(RegExp(r'\t| \| '))[0], l.split(RegExp(r'\t| \| ')).elementAtOrNull(1) ?? ''),
    ];

const _said = {
  'a', 'an', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten', 'half', 'quarter', 'couple', //
  'dozen', 'ek', 'do', 'teen', 'char', 'chaar', 'paanch', 'aadha', 'dedh', 'dhai', 'x', 'g', 'gm', 'gram', 'grams', 'kg',
  'ml', 'l', 'litre', 'piece', 'pieces', 'pc', 'pcs', 'slice', 'slices', 'cup', 'cups', 'glass', 'glasses', 'gilas',
  'bowl', 'bowls', 'katori', 'katoris', 'vati', 'plate', 'plates', 'spoon', 'spoons', 'tsp', 'tbsp', 'chammach',
  'handful', 'mutthi', 'pinch', 'scoop', 'scoops', 'packet', 'small', 'medium', 'large', 'big', 'and', 'aur', 'with',
  'plus', 'saath', 'then', 'on', 'over', 'in', 'for', 'at', 'breakfast', 'lunch', 'dinner', 'snack', 'snacks', 'nashta',
  'nashte', 'subah', 'shaam', 'raat', 'dopahar', 'me', 'mein', 'i', 'had', 'have', 'ate', 'some', 'my', 'today', 'of',
  'the', 'also', 'just', 'about', 'homemade', 'home', 'made', 'khaya', 'liya', 'piya', 'maine', 'aaj', 'thoda', 'thodi',
  'ka', 'ki', 'ke', 'ko', 'only', 'more', 'was', 'meal', 'canteen', 'office', 'hostel', 'mess', 'late', 'night', 'si',
  'team', 'party', 'pre', 'post', 'workout', 'gym', 'kal', 'wala', 'wali', 'extra', 'less', 'kam', 'zyada', 'evening',
  'morning', 'namak', 'salt', 'oil', 'tel', 'थोड़ा', 'एक', 'दो', 'तीन', 'आधा', 'कटोरी', 'गिलास', 'कप', 'प्लेट', 'चम्मच', 'और', 'में',
  'सुबह', 'रात', 'शाम', 'chini', 'cheeni', 'केले',
};

List<String> silentMistakes(LineBook book, String raw) {
  final line = raw.replaceAll(r'\n', '\n');
  final items = book.parse(line);
  final matches = book.matchAll(items);
  final amounts = <LineAmount?>[];
  for (final (n, item) in items.indexed) {
    final id = matches[n].ids.firstOrNull;
    if (id == null) {
      amounts.add(null);
    } else if (id.startsWith(kDishPrefix)) {
      final dish = FoodLibrary.dishes.firstWhere((d) => '$kDishPrefix${d.id}' == id);
      amounts.add(dishAmount(dish.items.fold(0.0, (s, i) => s + i.$2), item));
    } else {
      amounts.add(foodAmount(FoodLibrary.byId(id)!.item('en'), item));
    }
  }
  final asked = [
    for (final (n, m) in matches.indexed) !m.found || !m.sure || (amounts[n]?.rough ?? false),
  ];
  final out = <String>[];
  for (final (n, item) in items.indexed) {
    if (asked[n]) continue;
    final id = matches[n].ids.first;
    if (!book.explains(id, item.text)) out.add('"${item.text}" is not explained by $id');
    final a = amounts[n]!;
    final unit = item.unit;
    final number = item.number;
    if (number != null && (unit == LineUnit.g || unit == LineUnit.ml) && a.byWeight && (a.count - number * item.size).abs() > 0.01) {
      out.add('$number ${unit!.name} shown as ${a.count}');
    }
    if (number != null && unit == null && !a.byWeight && item.size == 1 && number < 20 && a.count != number) {
      out.add('$number shown as ${a.count}');
    }
  }
  if (items.isNotEmpty && !asked.contains(true)) {
    final text = foldText(line)
        .replaceAll(RegExp(r'\[[^\]]*\]\s*[^:]*:'), ' ')
        .replaceAll(RegExp(r'(?<![^\s,;])\d{1,2}[\).](?=\s)'), ' ')
        .replaceAll(RegExp(r'\b(less|kam|extra|zyada)\s+(sugar|cheeni|ghee|mirch)\b'), ' ')
        .replaceAll(RegExp(r'\d+ \d/\d|\d*[½¼¾]'), ' ')
        .replaceAll(RegExp(r'\b1\s+(?=[a-z]+\s+\d+\s*(ml|g)\b)'), ' ');
    final named = {for (final i in items) ...i.key.split(' ')};
    final ids = [for (final m in matches) if (m.found) m.ids.first];
    for (final word in text.split(RegExp(r'[^\p{L}\p{M}]+', unicode: true))) {
      if (word.isEmpty || _said.contains(word) || named.contains(lineKey(word))) continue;
      if (ids.any((id) => book.explains(id, word))) continue;
      out.add('the word "$word" is gone');
    }
    final figures = [for (final m in RegExp(r'(?<![\d/.])\d+(\.\d+)?(?![\d/.%])').allMatches(text)) double.parse(m[0]!)];
    final kept = [for (final i in items) ?i.number];
    for (final f in figures) {
      if (kept.contains(f)) {
        kept.remove(f);
      } else if (!RegExp('omelet|omlet|amlet|bhurji').hasMatch(line) && !line.contains('-')) {
        out.add('the number $f is gone');
      }
    }
  }
  return out;
}

const eight = '2 roti, 1 katori dal, curd, 1 bowl rice, aloo sabzi, 2 papad, 1 glass chaas, gulab jamun';

Future<void> open(WidgetTester tester, {Size size = const Size(393, 852), double text = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = text;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  await tester.pumpWidget(const GymManeApp());
  await tester.pump(const Duration(milliseconds: 500));
  showAddFoodSheet(tester.element(find.byType(Scaffold).first), Meal.lunch);
  await settle(tester);
}

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

Future<void> typeLine(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField).first, text);
  await settle(tester);
}

Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await Scrollable.ensureVisible(tester.element(finder.first), alignment: 0.5);
  await tester.pump(const Duration(milliseconds: 200));
  await tester.tap(finder.first);
  await settle(tester);
}

Finder inPlate(Finder f) => find.descendant(of: find.byType(CustomScrollView).last, matching: f);

Future<void> logIt(WidgetTester tester) => tapOn(tester, find.textContaining(RegExp('^Log ')));

Future<void> reopen(WidgetTester tester, [Meal meal = Meal.lunch]) async {
  showAddFoodSheet(tester.element(find.byType(Scaffold).first), meal);
  await settle(tester);
}

Future<void> close(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 10));
}

void main() {
  setUpAll(() {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    FoodLibrary.parseDishes(File('assets/data/dishes.tsv').readAsStringSync());
  });

  test('the table of real lines is understood', () {
    final rows = lineTable('test/meal_line_table.tsv');
    expect(rows.length, greaterThanOrEqualTo(120));
    final book = LineBook();
    final wrong = [
      for (final (line, expected) in rows)
        if (describeLine(book, line) != expected) '$line\n    want $expected\n    got  ${describeLine(book, line)}',
    ];
    expect(wrong, isEmpty, reason: '${wrong.length} of ${rows.length}\n${wrong.join('\n')}');
  });

  test('no row without a question hides a word or an amount', () {
    final book = LineBook();
    final lines = [
      for (final (line, _) in lineTable('test/meal_line_table.tsv')) line,
      ...File('test/meal_line_lists.txt').readAsLinesSync().where((l) => l.trim().isNotEmpty),
    ];
    final silent = [
      for (final line in lines)
        for (final why in silentMistakes(book, line)) '$line: $why',
    ];
    expect(silent, isEmpty, reason: '${silent.length} in ${lines.length} lines\n${silent.join('\n')}');
  });

  group('rules', () {
    test('a meal word gives its own group, the sheet meal is used otherwise', () {
      final items = LineBook().parse('breakfast: poha\nlunch: 2 roti\ndal');
      expect([for (final i in items) i.meal?.id], ['breakfast', 'lunch', 'lunch']);
      expect(LineBook().parse('2 roti').single.meal, isNull);
      expect(LineBook().parse('tiffin 2 idli', mealNames: {'Tiffin': const Meal('m1')}).single.meal, const Meal('m1'));
    });

    test('do is a number only where an amount can stand', () {
      final book = LineBook(own: [('f1', 'Do pyaza')]);
      expect(book.parse('do roti').single.number, 2);
      expect(book.parse('do pyaza').single.number, isNull);
      expect(book.parse('dosa').single.number, isNull);
      expect(book.parse('dahi').single.number, isNull);
    });

    test('own foods and own dishes come first when the name is the same', () {
      final book = LineBook(own: [('f1', 'Dal'), ('r1', 'Mum thali')]);
      expect(book.match('dal').ids.first, 'f1');
      expect(book.match('dal').sure, isTrue);
      expect(book.parse('2 mum thali and roti').map((i) => i.text), ['mum thali', 'roti']);
      expect(book.match('mum thali').ids.first, 'r1');
    });

    test('a short word never matches inside another name', () {
      final book = LineBook();
      for (final id in book.match('salad').ids) {
        expect(id, isNot(contains('dosa')));
      }
      expect(book.match('salad').ids.first, 'a:green-salad');
      expect(book.match('chiken').ids, isNotEmpty);
    });

    test('a weight that could be dry or cooked asks', () {
      final book = LineBook();
      LineMatch first(String line) => book.matchAll(book.parse(line)).single;
      expect(first('30g oats').ids.take(2), ['a:oats', 'a:cooked-oats']);
      expect(first('200g rice').ids.take(2), ['a:steamed-rice', 'a:rice']);
      expect(first('50g rice').ids.first, 'a:rice');
      expect(first('50g rice').sure, isFalse);
      expect(first('1 katori rice').ids.first, 'a:steamed-rice');
      expect(first('100g chicken').ids.first, 'a:cooked-chicken-breast');
    });

    test('a cooking word is never a food of its own', () {
      final book = LineBook();
      for (final line in ['2 eggs 100g paneer roasted', 'chicken breast 150g boiled', 'boiled 2 eggs', 'roasted', 'hot']) {
        for (final i in book.parse(line)) {
          expect(kStateWords.containsAll(i.text.split(' ')), isFalse, reason: line);
          expect(i.text, isNot('roasted'), reason: line);
        }
      }
      expect(book.parse('2 eggs 100g paneer roasted'), hasLength(2));
    });

    test('certain means every typed word is explained', () {
      final book = LineBook();
      LineMatch first(String line) => book.matchAll(book.parse(line)).single;
      expect(first('chickn curry').sure, isFalse);
      expect(first('fried egg 2').sure, isFalse);
      expect(first('1 cup coffee without sugar').sure, isFalse);
      expect(first('pizza 2 slice').sure, isFalse);
      expect(first('protein shake').sure, isFalse);
      expect(first('canteen thali').sure, isFalse);
      expect(first('2 roti').sure, isTrue);
      expect(first('boiled egg').sure, isTrue);
      expect(book.match('cake').ids.firstOrNull, isNot('a:cola'));
      expect(book.match('coke').ids.first, 'a:cola');
    });

    test('a learned choice wins and a vanished one is skipped', () {
      expect(LineBook(learned: {'dal': 'a:dal-makhani'}).match('daal').ids.first, 'a:dal-makhani');
      expect(LineBook(learned: {'dal': 'f9'}).match('dal').ids.first, 'a:plain-dal');
    });

    test('nonsense and very long text stay calm', () {
      final book = LineBook();
      expect(book.parse(''), isEmpty);
      expect(book.parse('!!!! 😀😀 ....'), isEmpty);
      expect(book.parse('roti, ' * 500).length, lessThanOrEqualTo(kLineMaxItems));
      expect(book.parse('a' * 5000).length, 1);
      for (final odd in ['1/0 roti', '999999999 roti', 'x', 'and and and', ': :', '2x', '½', 'with']) {
        for (final i in book.parse(odd)) {
          book.match(i.text);
        }
      }
    });

    test('eight foods are read quickly', () {
      final warm = LineBook();
      for (final i in warm.parse(eight)) {
        warm.match(i.text);
      }
      final first = Stopwatch()..start();
      final book = LineBook();
      final items = book.parse(eight);
      for (final i in items) {
        book.match(i.text);
      }
      first.stop();
      final again = Stopwatch()..start();
      for (var n = 0; n < 20; n++) {
        for (final i in book.parse(eight)) {
          book.match(i.text);
        }
      }
      again.stop();
      expect(items.length, 8);
      stdout.writeln('eight foods: first ${first.elapsedMilliseconds} ms, '
          'each further key ${(again.elapsedMicroseconds / 20 / 1000).toStringAsFixed(1)} ms');
      expect(first.elapsedMilliseconds, lessThan(600));
    });
  });

  group('the page', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.onboarded = true;
      fit.gamification = false;
      fit.setLanguage('en');
    });

    testWidgets('nothing is saved before the tap, and undo takes it back', (tester) async {
      await open(tester);
      await typeLine(tester, '2 roti, 1 katori dal, curd');
      expect(find.text('Add all: 2 Roti (Chapati), 1 katori Plain Dal, Dahi (Curd)'), findsOneWidget);
      expect(find.textContaining('Nothing found'), findsNothing);
      await tapOn(tester, find.textContaining('Add all'));
      expect(find.text(t.plateOn), findsOneWidget);
      expect(find.text('2 pieces'), findsOneWidget);
      expect(fit.foodLog, isEmpty);
      await logIt(tester);
      expect(fit.foodLog.map((e) => e.foodId), ['a:roti', 'a:plain-dal', 'a:dahi']);
      expect(fit.foodLog.first.totalGrams, 80);
      expect(fit.foodLog.every((e) => e.meal == Meal.lunch), isTrue);
      await tapOn(tester, find.text(t.undo));
      expect(fit.foodLog, isEmpty);
      await close(tester);
    });

    testWidgets('one plain food does not offer the list', (tester) async {
      await open(tester);
      for (final q in ['roti', 'dal chawal', 'roti with ghee', 'paneer butter masala', 'zzqq ffgg']) {
        await typeLine(tester, q);
        expect(find.textContaining('Add all'), findsNothing, reason: q);
        expect(find.textContaining('Add: '), findsNothing, reason: q);
      }
      await typeLine(tester, 'poha for breakfast');
      expect(find.text('Add: Poha'), findsOneWidget);
      await typeLine(tester, '2 roti');
      expect(find.text('Add: 2 Roti (Chapati)'), findsOneWidget);
      await close(tester);
    });

    testWidgets('a changed match is remembered, kept in backups and can be forgotten', (tester) async {
      await open(tester);
      await typeLine(tester, '2 roti, 1 dal');
      await tapOn(tester, find.textContaining('Add all'));
      await tapOn(tester, find.textContaining('98 kcal'));
      await tapOn(tester, find.text('Dal Tadka'));
      expect(fit.lineChoices, isEmpty);
      await logIt(tester);
      expect(fit.foodLog.last.foodId, 'a:dal-tadka');
      expect(fit.lineChoices, {'dal': 'a:dal-tadka'});
      expect(fit.lineBook().match('daal').ids.first, 'a:dal-tadka');
      final saved = fit.toJson();
      fit.resetAllData();
      expect(fit.lineChoices, isEmpty);
      fit.tryApplyBackup(saved);
      expect(fit.lineChoices, {'dal': 'a:dal-tadka'});
      fit.forgetLineChoices();
      expect(fit.lineBook().match('dal').ids.first, 'a:plain-dal');
      await close(tester);
    });

    testWidgets('not found is said, left out and never guessed', (tester) async {
      await open(tester);
      await typeLine(tester, '2 roti, zzqq ffgg');
      await tapOn(tester, find.textContaining('Add all'));
      expect(find.text('Not found: zzqq ffgg'), findsOneWidget);
      expect(find.text(t.mealLineLeftOut(1)), findsOneWidget);
      await logIt(tester);
      expect(fit.foodLog.single.foodId, 'a:roti');
      await close(tester);
    });

    testWidgets('a line with nothing known still shows every part', (tester) async {
      await open(tester);
      await typeLine(tester, 'half plate sizzler and 2 modak');
      await tapOn(tester, find.textContaining('Add all'));
      expect(find.text('Not found: sizzler'), findsOneWidget);
      expect(find.text('Not found: modak'), findsOneWidget);
      expect(find.textContaining(RegExp('^Log lunch')), findsNothing);
      await typeLine(tester, 'canteen thali');
      expect(find.textContaining('Add: Veg thali'), findsOneWidget);
      await close(tester);
    });

    test('a scanned pack typed by its full name wins', () {
      fit.keepPack(const FoodItem(id: 'b:8901', name: 'Aloo Bhujia, Bikaji', grams: 100, macros: Macros(kcal: 560)));
      final book = fit.lineBook();
      final items = book.parse('1 aloo bhujia bikaji');
      expect(items, hasLength(1));
      expect(book.matchAll(items).single.ids.first, 'b:8901');
      expect(book.matchAll(items).single.sure, isTrue);
    });

    testWidgets('search fills a row that was not found', (tester) async {
      await open(tester);
      await typeLine(tester, '2 roti, zzqq');
      await tapOn(tester, find.textContaining('Add all'));
      await tapOn(tester, find.text('Search'));
      await tester.enterText(find.byType(TextField).last, 'banana');
      await settle(tester);
      await tapOn(tester, find.text('Banana').first);
      expect(find.text(t.mealLineLeftOut(1)), findsNothing);
      await logIt(tester);
      expect(fit.foodLog.map((e) => e.foodId), ['a:roti', 'a:banana']);
      expect(fit.lineChoices, {'zzqq': 'a:banana'});
      await close(tester);
    });

    testWidgets('amounts can be stepped, the meal and the day changed', (tester) async {
      await open(tester);
      await typeLine(tester, 'breakfast: 2 idli, chai');
      await tapOn(tester, find.textContaining('Add all'));
      await tapOn(tester, find.bySemanticsLabel(t.plateMoreOf('Idli')));
      expect(find.text('3 pieces'), findsOneWidget);
      await tapOn(tester, inPlate(find.text(t.mealBreakfast)));
      await tapOn(tester, find.text(t.mealDinner).last);
      await tapOn(tester, inPlate(find.text(t.nutritionToday)));
      await tapOn(tester, find.text(t.nutritionYesterday).last);
      await logIt(tester);
      expect(fit.foodLog.every((e) => e.meal == Meal.dinner), isTrue);
      expect(dayOf(fit.foodLog.first.at), shiftDays(todayDate(), -1));
      expect(fit.foodLog.first.servings * fit.foodLog.first.grams, 120);
      await close(tester);
    });

    testWidgets('the usual amount is used when none is typed', (tester) async {
      final roti = FoodLibrary.byId('a:roti')!.item('en');
      for (var i = 0; i < 3; i++) {
        fit.logFood(roti, servings: 1.2);
      }
      fit.logFood(roti, servings: 0.4);
      expect(fit.usualAmount('a:roti'), (count: 120.0, grams: true));
      await open(tester);
      await typeLine(tester, 'roti, curd');
      await tapOn(tester, find.textContaining('Add all'));
      expect(find.text('3 pieces'), findsOneWidget);
      await close(tester);
    });

    testWidgets('own dishes are logged by servings', (tester) async {
      final part = fit.entryFor(FoodLibrary.byId('a:roti')!.item('en'), servings: 0.8);
      final dish = fit.saveRecipe('Mum thali', [part])!;
      await open(tester);
      await typeLine(tester, '2 mum thali, curd');
      await tapOn(tester, find.textContaining('Add all'));
      await logIt(tester);
      expect(fit.foodLog.first.foodId, dish.id);
      expect(fit.foodLog.first.servings, 2);
      expect(fit.foodLog.first.isDish, isTrue);
      await close(tester);
    });

    testWidgets('no calories anywhere when they are hidden', (tester) async {
      fit.setTracker(Tracker.calories, false);
      await open(tester);
      await typeLine(tester, '2 roti, 1 katori dal');
      expect(find.textContaining('kcal'), findsNothing);
      await tapOn(tester, find.textContaining('Add all'));
      expect(find.textContaining('kcal'), findsNothing);
      expect(find.textContaining('g protein'), findsOneWidget);
      await close(tester);
    });

    testWidgets('the whole meal line is offered at once and goes after two uses', (tester) async {
      await open(tester);
      final offer = find.text('Or type the whole meal: 2 roti, 1 katori dal, curd');
      expect(offer, findsOneWidget);
      await tapOn(tester, offer);
      expect(find.textContaining('Add all'), findsNothing, reason: 'an example is not food that was eaten');
      await typeLine(tester, '2 roti, 1 katori dal, curd');
      await tapOn(tester, find.textContaining('Add all'));
      await logIt(tester);
      await reopen(tester);
      expect(offer, findsOneWidget);
      await typeLine(tester, '2 idli, chai');
      await tapOn(tester, find.textContaining('Add all'));
      await logIt(tester);
      await reopen(tester);
      expect(offer, findsNothing);
      final saved = fit.toJson();
      fit.resetAllData();
      fit.tryApplyBackup(saved);
      expect(fit.lineUses, 2);
      await close(tester);
    });

    testWidgets('after another day and meal the page goes there and stays there', (tester) async {
      await open(tester);
      await typeLine(tester, '2 idli, chai');
      await tapOn(tester, find.textContaining('Add all'));
      await tapOn(tester, inPlate(find.text(t.mealLunch)));
      await tapOn(tester, find.text(t.mealDinner).last);
      await tapOn(tester, inPlate(find.text(t.nutritionToday)));
      await tapOn(tester, find.text(t.nutritionYesterday).last);
      await logIt(tester);
      expect((fit.nutritionDay, fit.openMeal), (shiftDays(todayDate(), -1), Meal.dinner));
      await reopen(tester, Meal.dinner);
      expect(find.text('Add to dinner, yesterday'), findsOneWidget);
      await typeLine(tester, '2 roti, curd');
      await tapOn(tester, find.textContaining('Add all'));
      await logIt(tester);
      expect(fit.foodLog.every((e) => e.meal == Meal.dinner), isTrue);
      expect(fit.foodLog.every((e) => dayOf(e.at) == shiftDays(todayDate(), -1)), isTrue);
      await close(tester);
    });

    testWidgets('changes stay when the window is closed, and undo forgets what was learned', (tester) async {
      await open(tester);
      await typeLine(tester, '2 roti, 1 dal');
      await tapOn(tester, find.textContaining('Add all'));
      await tapOn(tester, find.bySemanticsLabel(t.plateMoreOf('Roti (Chapati)')));
      await tapOn(tester, find.textContaining('98 kcal'));
      await tapOn(tester, find.text('Dal Tadka'));
      Navigator.of(tester.element(find.text(t.plateOn))).pop();
      await settle(tester);
      expect(fit.foodLog, isEmpty);
      await reopen(tester);
      expect(find.text('3 pieces'), findsOneWidget);
      expect(find.textContaining('Dal Tadka'), findsOneWidget);
      await logIt(tester);
      expect(fit.lineChoices, {'dal': 'a:dal-tadka'});
      for (var i = 0; i < 20 && find.text(t.undo).evaluate().isEmpty; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      await tapOn(tester, find.text(t.undo));
      expect(fit.foodLog, isEmpty);
      expect(fit.lineChoices, isEmpty);
      expect(fit.lineUses, 0);
      await close(tester);
    });

    testWidgets('at 320 wide with the largest text the typed line has room', (tester) async {
      await open(tester, size: const Size(320, 640), text: 1.6);
      await typeLine(tester, '2 roti, 1 katori dal, curd');
      final field = tester.getSize(find.byType(TextField).first).width;
      final size = tester.widget<TextField>(find.byType(TextField).first).style!.fontSize!;
      final scaler = MediaQuery.textScalerOf(tester.element(find.byType(EditableText).first));
      expect(field, greaterThanOrEqualTo(20 * scaler.scale(size) * 0.53));
      expect(find.bySemanticsLabel(t.scanRow), findsOneWidget);
      expect(tester.takeException(), isNull);
      await close(tester);
    });

    testWidgets('waiting barcodes fold into one row', (tester) async {
      for (final code in ['8901063162426', '8901063162600', '8901063023901']) {
        fit.waitForCode(code);
      }
      await open(tester);
      expect(find.text('8901063162426'), findsNothing);
      await tapOn(tester, find.textContaining(t.packWaitTitle));
      expect(find.text('8901063162426'), findsOneWidget);
      await close(tester);
    });

    for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(320, 640), 1.6), (const Size(360, 780), 1.3)]) {
      testWidgets('fits ${size.width.round()}x${size.height.round()} at text $scale', (tester) async {
        await open(tester, size: size, text: scale);
        await typeLine(tester, '$eight, zzqq ffgg');
        expect(tester.takeException(), isNull);
        await tapOn(tester, find.textContaining('Add all'));
        expect(tester.takeException(), isNull);
        await tapOn(tester, find.textContaining('Roti (Chapati)'));
        expect(tester.takeException(), isNull);
        await tapOn(tester, find.textContaining('Roti (Chapati)'));
        await logIt(tester);
        expect(tester.takeException(), isNull);
        expect(fit.foodLog.length, 8);
        await close(tester);
      });
    }
  });

  testWidgets('a food without known values is not shown as 0 in a typed meal', (tester) async {
    fit.saveFood(name: 'Zebra Bar', grams: 40, liquid: false, macros: const Macros(carbs: 20, fat: 5), missing: {'k', 'p'});
    await open(tester);
    await typeLine(tester, '2 roti, 1 zebra bar');
    await tapOn(tester, find.textContaining('Add all'));
    expect(find.text('Zebra Bar'), findsWidgets);
    expect(find.textContaining('?'), findsWidgets);
    expect(find.textContaining('+ kcal'), findsWidgets);
    expect(find.text('0 kcal'), findsNothing);
    expect(tester.takeException(), isNull);
    await close(tester);
  });
}
