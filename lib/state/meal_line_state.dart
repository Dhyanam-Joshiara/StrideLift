part of 'fit_state.dart';

mixin MealLineState on FitCore, NutritionState {
  LineBook lineBook() => LineBook(
        own: [
          for (final f in foods)
            if (!archivedFoods.contains(f.id)) (f.id, f.name),
          for (final p in packs)
            if (ownByCode(p.code) == null) (p.id, p.name),
          for (final r in activeRecipes) (r.id, r.name),
        ],
        learned: lineChoices,
      );

  Map<String, Meal> get lineMealNames => {
        for (final s in mealSlots)
          if (s.name.isNotEmpty) s.name: s.meal,
      };

  void forgetLineChoices() {
    lineChoices.clear();
    _persist();
    notifyListeners();
  }

  ({double count, bool grams})? usualAmount(String id) {
    final recent = [
      for (final e in foodLog)
        if (e.foodId == id && e.cooked == 0) e,
    ]..sort((a, b) => b.at.compareTo(a.at));
    if (recent.isEmpty) return null;
    final amounts = [
      for (final e in recent.take(10))
        !e.isDish && e.grams > 0 ? (count: e.totalGrams, grams: true) : (count: e.servings, grams: false),
    ];
    var best = amounts.first;
    var most = 0;
    for (final a in amounts) {
      final n = amounts.where((b) => b == a).length;
      if (n > most) {
        best = a;
        most = n;
      }
    }
    return best;
  }
}
