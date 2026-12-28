part of 'fit_state.dart';

class PlateLogged {
  const PlateLogged(this.added, this.saved, this.undo);

  final List<FoodEntry> added;
  final List<String> saved;
  final VoidCallback undo;
}

mixin MealPlateState on NutritionState, MealLineState, PlateState {
  static const _draftNote = 'plate_drafts';
  Map<String, MealPlate>? _drafts;

  Map<String, MealPlate> get _plateDrafts {
    final known = _drafts;
    if (known != null) return known;
    final out = <String, MealPlate>{};
    try {
      final raw = jsonDecode(Store.instance.note(_draftNote) ?? '{}');
      final from = NutritionState._dk(shiftDays(todayDate(), -2));
      if (raw is Map) {
        for (final e in raw.entries) {
          final plate = '${e.key}'.compareTo(from) < 0 ? null : MealPlate.fromJson(e.value, foodById);
          if (plate != null) out['${e.key}'] = plate;
        }
      }
    } on FormatException {
      return _drafts = out;
    }
    return FoodLibrary.ready ? _drafts = out : out;
  }

  @override
  bool plateWaiting(Meal meal) => draftOf(nutritionDay, meal) != null;

  MealPlate? draftOf(DateTime day, Meal meal) => _plateDrafts[_plateId(day, meal)];

  void keepDraft(DateTime day, Meal meal, MealPlate? plate) {
    final id = _plateId(day, meal), all = _plateDrafts;
    if (plate == null || plate.isEmpty) {
      if (all.remove(id) == null) return;
    } else {
      all[id] = plate;
    }
    _drafts = all;
    _saveDrafts();
    notifyListeners();
  }

  void _saveDrafts() => Store.instance.setNote(
      _draftNote, _plateDrafts.isEmpty ? '' : jsonEncode({for (final e in _plateDrafts.entries) e.key: e.value.toJson()}));

  void clearDrafts() {
    _drafts = {};
    Store.instance.setNote(_draftNote, '');
  }

  FoodEntry plateStart(FoodItem food, Meal meal) {
    final recent = [for (final e in foodLog) if (e.foodId == food.id && !e.isDish && e.grams > 0 == food.byWeight) e]
      ..sort((a, b) => b.at.compareTo(a.at));
    FoodEntry? best;
    var most = 0;
    for (final e in recent.take(10)) {
      final n = recent
          .take(10)
          .where((o) => o.cooked > 0 == e.cooked > 0 && (o.totalGrams - e.totalGrams).abs() < 0.1 && (e.grams > 0 || o.servings == e.servings))
          .length;
      if (n > most) (best, most) = (e, n);
    }
    if (best != null) {
      final servings = food.byWeight ? best.totalGrams / food.grams : best.servings;
      return entryFor(food, servings: servings, meal: meal, cooked: best.cooked > 0);
    }
    if (!food.byWeight) return entryFor(food, meal: meal);
    final pack = food.portions.firstOrNull;
    if (pack != null) {
      final whole = food.portions.length == 1 && pack.name == kPackUnit && pack.grams > (food.liquid ? 350 : 100);
      return entryFor(food, servings: (whole ? 100 : pack.grams) / food.grams, meal: meal);
    }
    if (oneGrams(food) <= 0 && food.canCook && (food.cat == FoodCat.grain || food.cat == FoodCat.legume)) {
      return entryFor(food, servings: 150 / food.cookedYield / food.grams, meal: meal, cooked: true);
    }
    final a = foodAmount(food, const LineItem(''));
    return entryFor(food, servings: (a.byWeight ? a.count : a.grams) / food.grams, meal: meal);
  }

  PlateFood plateFood(FoodEntry e, {bool? counting}) => PlateFood(e, amountOf(e, foodById(e.foodId), counting: counting));

  PlateBlock plateDish(Recipe r, Meal meal, {double factor = 1}) {
    final base = [for (final e in r.items) e.copyWith(servings: e.servings / r.servings)];
    return PlateBlock(
      meal: meal,
      dish: r.id,
      name: r.name,
      base: base,
      factor: factor,
      foods: [for (final e in base) plateFood(e.copyWith(servings: e.servings * factor))],
    );
  }

  PlateBlock plateBlock(FoodEntry e, {String from = ''}) {
    if (!e.isDish) return PlateBlock.food(plateFood(e), meal: e.meal, from: from);
    final own = recipes.where((r) => r.id == e.foodId).firstOrNull;
    return PlateBlock(
      meal: e.meal,
      dish: e.foodId.isEmpty ? e.id : e.foodId,
      name: e.name,
      factor: e.servings,
      base: own == null ? e.parts : [for (final i in own.items) i.copyWith(servings: i.servings / own.servings)],
      foods: [for (final p in e.parts) plateFood(p.copyWith(servings: p.servings * e.servings))],
      from: from,
    );
  }

  MealPlate plateFrom(Iterable<FoodEntry> foods, {bool logged = false}) =>
      MealPlate([for (final e in foods) plateBlock(e, from: logged ? e.id : '')]);

  String newMealName(String name) {
    final used = {for (final r in recipes) r.name.trim().toLowerCase()};
    final plain = name.trim().replaceFirst(RegExp(r' \d+$'), '');
    var n = 2;
    while (used.contains('$plain $n'.toLowerCase())) {
      n++;
    }
    return '$plain $n';
  }

  PlateLogged logPlate(MealPlate plate, DateTime day, {List<FoodEntry> was = const []}) {
    final stamp = _stampFor(day);
    final old = {for (final e in was) e.id: e};
    final rows = <(String, FoodEntry)>[];
    final saved = <String>[], fresh = <String>[], merged = <PlateBlock>{};
    final changedMeals = <String, Recipe>{}, learned = <String, String?>{};

    for (final b in plate.ready) {
      if (b.learn && b.key.isNotEmpty) {
        learned.putIfAbsent(b.key, () => lineChoices[b.key]);
        lineChoices.remove(b.key);
        lineChoices[b.key] = b.isDish ? b.dish : b.foods.single.entry.foodId;
        while (lineChoices.length > kLineChoices) {
          lineChoices.remove(lineChoices.keys.first);
        }
      }
      if (!b.isDish || b.keep == PlateKeep.today) continue;
      final extra = plate.ready.where((x) => x.isDish && x.meal == b.meal).length == 1 ? plate.besides(b) : const <PlateBlock>[];
      if (!b.changed && extra.isEmpty) continue;
      final beside = [for (final x in extra) ...x.entries];
      if (b.keep == PlateKeep.copy) {
        final r = Recipe(
            id: _newId('r'), name: b.newName.trim().isEmpty ? newMealName(b.name) : b.newName.trim(), items: [
          for (final e in [...b.entries, ...beside]) e.copyWith(id: _newId('e')),
        ]);
        recipes.add(r);
        fresh.add(r.id);
        saved.add(r.name);
        b.dish = r.id;
        b.name = r.name;
        b.base = r.items;
        b.foods = [for (final e in r.items) plateFood(e)];
        b.factor = 1;
        b.touched = true;
        merged.addAll(extra);
      } else {
        final i = recipes.indexWhere((r) => r.id == b.dish);
        if (i < 0) continue;
        final r = changedMeals[b.dish] = recipes[i];
        final one = b.factor == 1;
        final items = [...b.perServing, ...beside];
        recipes[i] = r.copyWith(items: [for (final e in items) e.copyWith(id: _newId('e'), servings: e.servings * r.servings)]);
        saved.add(r.name);
        b.touched = true;
        if (one) {
          b.foods = [for (final e in items) plateFood(e)];
          merged.addAll(extra);
        }
        b.base = b.perServing;
      }
      b.keep = PlateKeep.today;
    }

    for (final b in plate.ready) {
      if (merged.contains(b)) continue;
      final e = old[b.from];
      final id = e == null ? _newId('e') : e.id;
      if (e == null) {
        rows.add((id, b.entryAs(id: id, at: stamp)));
        continue;
      }
      final moved = _dayKey(e.at) != _dayKey(day);
      if (!b.touched && b.meal == e.meal && !moved) {
        rows.add((id, e));
        continue;
      }
      final at = moved ? atClock(day, e.at.hour, e.at.minute).add(Duration(seconds: e.at.second)) : e.at;
      rows.add((id, b.touched ? b.entryAs(id: id, at: at) : e.copyWith(at: at, meal: b.meal)));
    }

    final now = {for (final (id, e) in rows) id: e};
    final gone = <FoodEntry>[], before = <FoodEntry>[], added = <FoodEntry>[];
    for (final e in was) {
      final next = now[e.id];
      final i = foodLog.indexWhere((x) => x.id == e.id);
      if (identical(next, e) || i < 0 && next == null) continue;
      if (i >= 0) _takeFrom(foodLog[i], -1);
      if (next == null) {
        gone.add(foodLog.removeAt(i));
        continue;
      }
      if (i >= 0) {
        before.add(foodLog[i]);
        foodLog[i] = next;
      } else {
        foodLog.add(next);
      }
      _takeFrom(next);
    }
    for (final (id, e) in rows) {
      if (old.containsKey(id)) continue;
      foodLog.add(e);
      _takeFrom(e);
      added.add(e);
    }
    if (plate.typed) lineUses++;
    _foodByDay = null;
    _persist();
    notifyListeners();

    void undo() {
      for (final e in added) {
        final i = foodLog.indexWhere((x) => x.id == e.id);
        if (i >= 0) _takeFrom(foodLog.removeAt(i), -1);
      }
      for (final e in before) {
        final i = foodLog.indexWhere((x) => x.id == e.id);
        if (i < 0) continue;
        _takeFrom(foodLog[i], -1);
        foodLog[i] = e;
        _takeFrom(e);
      }
      for (final e in gone) {
        if (foodLog.any((x) => x.id == e.id)) continue;
        foodLog.add(e);
        _takeFrom(e);
      }
      recipes.removeWhere((r) => fresh.contains(r.id));
      for (final r in changedMeals.values) {
        final i = recipes.indexWhere((x) => x.id == r.id);
        if (i >= 0) recipes[i] = recipes[i].copyWith(items: r.items);
      }
      for (final e in learned.entries) {
        final past = e.value;
        past == null ? lineChoices.remove(e.key) : lineChoices[e.key] = past;
      }
      if (plate.typed && lineUses > 0) lineUses--;
      _foodByDay = null;
      _persist();
      notifyListeners();
    }

    return PlateLogged([for (final (_, e) in rows) e], saved, undo);
  }

  List<(FoodItem?, Recipe?)> oftenEaten({int most = 9}) {
    final from = shiftDays(todayDate(), -60);
    final times = <String, int>{}, last = <String, DateTime>{};
    for (final e in foodLog) {
      if (e.foodId.isEmpty) continue;
      final seen = last[e.foodId];
      if (seen == null || e.at.isAfter(seen)) last[e.foodId] = e.at;
      if (!e.at.isBefore(from)) times[e.foodId] = (times[e.foodId] ?? 0) + 1;
    }
    final ids = [...last.keys]..sort((a, b) {
        final n = (times[b] ?? 0).compareTo(times[a] ?? 0);
        return n != 0 ? n : last[b]!.compareTo(last[a]!);
      });
    final out = <(FoodItem?, Recipe?)>[];
    for (final id in ids) {
      if (out.length >= most) break;
      if (id.startsWith(kDishPrefix)) {
        final d = FoodLibrary.dishes.where((d) => '$kDishPrefix${d.id}' == id).firstOrNull;
        if (d != null) out.add((null, dishRecipe(d)));
        continue;
      }
      final f = foodById(id);
      if (f == null || archivedFoods.contains(id) || isSeasoning(f)) continue;
      if (f.isPack && ownByCode(f.code) != null) continue;
      out.add((f, null));
    }
    if (out.length < most) {
      for (final f in foodsByUse) {
        if (out.length >= most) break;
        if (!last.containsKey(f.id) && !archivedFoods.contains(f.id)) out.add((f, null));
      }
    }
    return out;
  }

  List<Recipe> get savedMealsByUse {
    final last = <String, DateTime>{};
    for (final e in foodLog) {
      if (!e.isDish) continue;
      final seen = last[e.foodId];
      if (seen == null || e.at.isAfter(seen)) last[e.foodId] = e.at;
    }
    final all = activeRecipes.reversed.toList();
    final order = {for (final (i, r) in all.indexed) r.id: i};
    return all
      ..sort((a, b) {
        final x = last[a.id], y = last[b.id];
        if (x != null && y != null) return y.compareTo(x);
        if (x != null || y != null) return x != null ? -1 : 1;
        return order[a.id]!.compareTo(order[b.id]!);
      });
  }
}
