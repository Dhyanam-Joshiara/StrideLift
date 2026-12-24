import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/services/food_library.dart';

void main() {
  setUpAll(() {
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
    FoodLibrary.parseDishes(File('assets/data/dishes.tsv').readAsStringSync());
  });

  test('every Indian food has a picture, a portion and sums that add up', () {
    final foods = FoodLibrary.inCat(FoodCat.indian);
    expect(foods.length, 133);
    for (final f in foods) {
      final m = f.per100;
      expect(File(f.asset).existsSync(), isTrue, reason: f.id);
      expect(f.portion, isNotNull, reason: f.id);
      expect(f.portionGrams, greaterThan(0), reason: f.id);
      expect(f.approx, isTrue, reason: f.id);
      expect(m.kcal, closeTo(4 * m.protein + 4 * (m.carbs - m.fiber) + 2 * m.fiber + 9 * m.fat, 4), reason: f.id);
      expect(m.protein + m.carbs + m.fat, lessThanOrEqualTo(100.5), reason: f.id);
      expect(m.animal, lessThanOrEqualTo(m.protein + 0.1), reason: f.id);
    }
  });

  test('people find them by English, Hindi or common names', () {
    String top(String q, [String lang = 'en']) => FoodLibrary.search(q, lang).first.slug;
    expect(top('roti'), 'roti');
    expect(FoodLibrary.search('chapati', 'en').map((f) => f.slug), contains('roti'));
    expect(FoodLibrary.search('golgappa', 'en').map((f) => f.slug), contains('pani-puri'));
    expect(top('पनीर', 'hi'), 'paneer');
    expect(top('dosa', 'hi'), isNotEmpty);
    expect(FoodLibrary.search('paneer', 'en').length, greaterThan(6));
    expect(FoodLibrary.searchDishes('thali', 'en'), hasLength(2));
  });

  test('a roti and a katori of dal look like what people expect', () {
    double portion(String slug) {
      final f = FoodLibrary.byId('a:$slug')!;
      return f.per100.kcal * f.portionGrams / 100;
    }

    expect(portion('roti'), inInclusiveRange(80, 125));
    expect(portion('dal-tadka'), inInclusiveRange(100, 180));
    expect(portion('idli'), inInclusiveRange(35, 65));
    expect(portion('samosa'), inInclusiveRange(220, 330));
    expect(FoodLibrary.byId('a:dal-tadka')!.portion, PortionKind.bowl);
  });
}
