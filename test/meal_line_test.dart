import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/meal_line.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/services/food_library.dart';

String _number(double v) => v == v.roundToDouble() ? '${v.round()}' : '$v';

String describeLine(LineBook book, String line) {
  final out = <String>[];
  for (final item in book.parse(line)) {
    final match = book.match(item.text);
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
}
