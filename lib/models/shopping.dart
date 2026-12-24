import '../services/food_library.dart' show foldText, kUncookedEnd;
import 'nutrition.dart';

class ShopLine {
  const ShopLine({required this.key, required this.name, this.grams = 0, this.count = 0, this.liquid = false, this.cat});

  final String key;
  final String name;
  final double grams;
  final double count;
  final bool liquid;
  final FoodCat? cat;
}

List<ShopLine> shoppingLines(
  Iterable<FoodEntry> entries, {
  required ({List<FoodEntry> items, double grams})? Function(FoodEntry e) partsOf,
  required FoodCat? Function(String foodId) catOf,
}) {
  final out = <String, ShopLine>{};
  void add(FoodEntry e, double factor, int depth) {
    final parts = depth < 3 ? partsOf(e) : null;
    if (parts != null && parts.items.isNotEmpty && parts.grams > 0) {
      final share = e.totalGrams > 0 ? e.totalGrams / parts.grams : e.servings;
      for (final i in parts.items) {
        add(i, factor * share, depth + 1);
      }
      return;
    }
    final full = e.name.trim();
    final name = full.endsWith(kUncookedEnd) ? full.substring(0, full.length - kUncookedEnd.length) : full;
    if (name.isEmpty) return;
    final key = foldText(name);
    final old = out[key];
    out[key] = ShopLine(
      key: key,
      name: old?.name ?? name,
      grams: (old?.grams ?? 0) + e.totalGrams * factor,
      count: (old?.count ?? 0) + (e.grams > 0 ? 0 : e.servings * factor),
      liquid: old?.liquid ?? e.liquid,
      cat: old?.cat ?? catOf(e.foodId),
    );
  }

  for (final e in entries) {
    add(e, 1, 0);
  }
  return out.values.toList()..sort((a, b) => a.key.compareTo(b.key));
}

List<String> pastedLines(String text) => [
      for (final raw in text.split(RegExp(r'[\r\n]+')))
        if (raw.replaceFirst(RegExp(r'^\s*(?:[-*\u2022]|\[[ xX]?\]|\d+[.)]\s)\s*'), '').trim() case final line
            when line.isNotEmpty)
          line.length > 80 ? line.substring(0, 80) : line,
    ];
