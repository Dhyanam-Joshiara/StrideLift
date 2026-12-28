import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/fasting_foods.dart';
import 'package:gymmane/models/meal_line.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/services/food_library.dart';

const kEveryday = [
  'aloo-tikki', 'veg-sandwich', 'grilled-cheese-sandwich', 'veg-burger', 'cornflakes', 'daliya-sweet', 'daliya-veg', //
  'tomato-soup', 'sweet-corn-soup', 'mixed-veg-soup', 'khakhra', 'fafda', 'dahi-vada', 'veg-chowmein', 'veg-spring-roll',
  'veg-manchurian-dry', 'veg-manchurian-gravy', 'makhana-roasted', 'mixed-dry-fruits', 'rasmalai', 'mango-shake',
  'banana-shake', 'strawberry-shake', 'badam-milk', 'lemon-tea',
];

const kVrat = [
  'sabudana-vada', 'sabudana-kheer', 'kuttu-atta', 'kuttu-roti', 'kuttu-puri', 'kuttu-cheela', 'singhara-atta', //
  'singhara-roti', 'singhara-halwa', 'rajgira', 'rajgira-roti', 'rajgira-laddu', 'samak', 'samak-rice', 'samak-khichdi',
  'vrat-aloo', 'boiled-sweet-potato', 'fruit-chaat', 'fruit-bowl', 'makhana-kheer', 'lauki-halwa', 'potato-chips',
  'peanut-chikki', 'curd-sugar',
];

void main() {
  setUpAll(() {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    FoodLibrary.parseDishes(File('assets/data/dishes.tsv').readAsStringSync());
  });

  LibraryFood food(String slug) => FoodLibrary.byId('a:$slug')!;

  test('each new food has a picture, a portion and energy that matches its parts', () {
    for (final slug in [...kEveryday, ...kVrat]) {
      final f = food(slug);
      final m = f.per100;
      expect(File(f.asset).existsSync(), isTrue, reason: slug);
      expect(f.portionGrams, greaterThan(0), reason: slug);
      final sum = 4 * m.protein + 4 * m.carbs + 9 * m.fat;
      expect(sum, closeTo(m.kcal, m.kcal * 0.1 + 2), reason: slug);
    }
  });

  test('usual portions are believable', () {
    double portion(String slug) => food(slug).per100.kcal * food(slug).portionGrams / 100;
    expect(portion('aloo-tikki'), inInclusiveRange(90, 160));
    expect(portion('veg-burger'), inInclusiveRange(300, 450));
    expect(portion('cornflakes'), inInclusiveRange(90, 130));
    expect(portion('tomato-soup'), inInclusiveRange(70, 140));
    expect(portion('makhana-roasted'), inInclusiveRange(30, 60));
    expect(portion('rasmalai'), inInclusiveRange(130, 220));
    expect(portion('banana-shake'), inInclusiveRange(180, 280));
    expect(portion('lemon-tea'), lessThan(50));
  });

  test('what is not known about makhana stays empty', () {
    final lines = File('assets/data/foods.tsv').readAsLinesSync();
    final head = lines.first.split('\t');
    final row = lines.firstWhere((l) => l.startsWith('a:makhana-roasted\t')).split('\t');
    expect(row[head.indexOf('fi')], '');
    expect(row[head.indexOf('su')], '');
  });

  test('every alias of a new food finds it', () {
    for (final slug in [...kEveryday, ...kVrat, 'sweet-lassi']) {
      for (final word in food(slug).also) {
        expect(FoodLibrary.search(word, 'en').take(3).map((f) => f.slug), contains(slug), reason: word);
      }
    }
  });

  test('meals in one line understand them', () {
    final book = LineBook();
    String read(String line) {
      final items = book.parse(line);
      final matches = book.matchAll(items);
      return [
        for (final (n, item) in items.indexed)
          if (!matches[n].found)
            '?'
          else if (matches[n].ids.first.startsWith(kDishPrefix))
            matches[n].ids.first
          else
            () {
              final food = FoodLibrary.byId(matches[n].ids.first)!;
              final a = foodAmount(food.item('en'), item);
              final count = a.count == a.count.roundToDouble() ? '${a.count.round()}' : '${a.count}';
              return '${food.slug}${a.byWeight ? '=' : '*'}$count';
            }(),
      ].join('; ');
    }

    final lines = {
      '1 bowl daliya': 'daliya-sweet*1',
      '1 katori makhana': 'makhana-roasted*1',
      '1 plate dahi vada': 'dahi-vada*2',
      'veg daliya': 'daliya-veg*1',
      '2 aloo tikki': 'aloo-tikki*2',
      '1 glass banana shake': 'banana-shake*1',
      'handful makhana': 'makhana-roasted*1',
      '1 bowl cornflakes': 'cornflakes*1',
      '1 bowl tomato soup': 'tomato-soup*1',
      'khakhra 2 pieces': 'khakhra*2',
      'dahi vada 2 pieces': 'dahi-vada*2',
      'chole kulche': 'd:chole-kulche',
      'half plate chowmein and 2 spring roll': 'veg-chowmein*0.75; veg-spring-roll*2',
      '2 spring roll aur 1 manchurian': 'veg-spring-roll*2; veg-manchurian-gravy*1',
      'rasmalai 2': 'rasmalai*2',
      '1 glass badam milk': 'badam-milk*1',
      'lemon tea and 2 rusk': 'lemon-tea*1; rusk*2',
      '2 sabudana vada': 'sabudana-vada*2',
      '1 bowl samak khichdi': 'samak-khichdi*1',
      '2 kuttu puri and vrat ke aloo': 'kuttu-puri*2; vrat-aloo*1',
      'fruit chaat': 'fruit-chaat*1',
      '1 glass lassi': 'sweet-lassi*1',
      'shakarkandi 1': 'boiled-sweet-potato*1',
    };
    expect({for (final line in lines.keys) line: read(line)}, lines);
  });

  test('fasting lists name real foods and never say both', () {
    bool real(String id) => id.startsWith(kDishPrefix)
        ? FoodLibrary.dishes.any((d) => '$kDishPrefix${d.id}' == id)
        : FoodLibrary.byId(id) != null;
    for (final id in {...kFastingFoods, ...kNotOnFast}) {
      expect(real(id), isTrue, reason: id);
    }
    expect(kFastingFoods.intersection(kNotOnFast), isEmpty);
    expect(kFastingForMany.difference(kFastingFoods), isEmpty);
  });

  test('a fast day knows the usual foods', () {
    for (final slug in [...kVrat, 'banana', 'whole-milk', 'dahi', 'paneer', 'almonds', 'coconut-water', 'masala-chai']) {
      expect(isFastingFood('a:$slug'), isTrue, reason: slug);
      expect(notOnFast('a:$slug'), isFalse, reason: slug);
    }
    for (final slug in ['roti', 'steamed-rice', 'dal-tadka', 'onion', 'garlic', 'salt', 'veg-sandwich', 'poha', 'chole']) {
      expect(notOnFast('a:$slug'), isTrue, reason: slug);
      expect(isFastingFood('a:$slug'), isFalse, reason: slug);
    }
    for (final slug in ['samak-rice', 'kuttu-roti', 'paneer']) {
      expect(usualForManyOnly('a:$slug'), isTrue, reason: slug);
    }
    expect(isFastingFood('a:carrot') || notOnFast('a:carrot'), isFalse);
  });
}
