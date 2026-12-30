import 'dart:math' as math;

import 'meal_line.dart';
import 'nutrition.dart';
import 'seasoning.dart';

enum PlateKeep { today, update, copy }

double oneGrams(FoodItem f) {
  if (!f.byWeight) return 0;
  if (f.portions.isNotEmpty) return f.portions.first.grams;
  if (f.isLibrary) return f.portion == null ? 0 : f.portionGrams;
  return f.serving.trim().isEmpty ? 0 : f.grams;
}

LineAmount amountOf(FoodEntry e, FoodItem? food, {bool? counting}) {
  if (e.isDish || e.grams <= 0) return LineAmount.count(e.servings);
  final ones = food == null || e.cooked > 0 || counting == false
      ? const <double>[]
      : food.portions.isNotEmpty
          ? [for (final p in food.portions) p.grams]
          : [oneGrams(food)];
  final fine = food != null && inQuarters(food);
  LineAmount of(double n, double one) =>
      LineAmount.count(n, kind: food!.isLibrary ? food.portion : null, each: one, liquid: e.liquid);
  for (final one in ones) {
    if (one <= 0) continue;
    final n = e.totalGrams / one;
    if (fine && (n - kPinchShare).abs() < 0.01) return of(n, one);
    if (n >= 0.24 && (n * 4 - (n * 4).round()).abs() < 0.02) return of((n * 4).round() / 4, one);
  }
  if (counting == true && ones.isNotEmpty && ones.first > 0) return of(e.totalGrams / ones.first, ones.first);
  return LineAmount.grams(e.shownGrams, liquid: e.liquid);
}

double stepOf(LineAmount a, {required bool up, bool fine = false, double unit = 1}) {
  final by = up ? 1 : -1;
  if (a.byWeight) {
    final now = a.count / unit;
    final sizes = unit == 1 ? const [1.0, 5.0, 10.0, 50.0] : const [0.25, 0.5, 0.5, 2.0];
    final at = unit == 1 ? now : now * 28;
    final step = up
        ? (at < 9.5 ? sizes[0] : at < 49.5 ? sizes[1] : at < 299.5 ? sizes[2] : sizes[3])
        : (at < 10.5 ? sizes[0] : at < 50.5 ? sizes[1] : at < 300.5 ? sizes[2] : sizes[3]);
    final next = ((now + by * step) / step).round() * step;
    return (next < sizes[0] ? sizes[0] : next) * unit;
  }
  if (const {PortionKind.unit, PortionKind.slice}.contains(a.kind) && a.count >= (up ? 0.5 : 1.01)) {
    return up ? math.min(100, a.count.floorToDouble() + 1) : a.count.ceilToDouble() - 1;
  }
  final grain = fine && a.count + by * 0.25 < 1.1 ? 0.25 : 0.5;
  final next = up ? ((a.count / grain + 0.001).floor() + 1) * grain : ((a.count / grain - 0.001).ceil() - 1) * grain;
  return next < grain ? (a.count < grain ? a.count : grain) : (next > 100 ? 100 : next);
}

class PlateFood {
  PlateFood(this.entry, this.amount);

  FoodEntry entry;
  LineAmount amount;

  void setCount(double n) {
    if (n <= 0) return;
    amount = amount.times(n);
    final e = entry;
    entry = e.copyWith(
        servings: e.isDish || e.grams <= 0
            ? n
            : amount.byWeight
                ? (e.cooked > 0 ? n / e.cooked : n) / e.grams
                : amount.grams / e.grams);
  }

  void scale(double by) {
    entry = entry.copyWith(servings: entry.servings * by);
    amount = amount.times(amount.count * by);
  }

  Map<String, dynamic> toJson() => {'e': entry.toJson(), if (!amount.byWeight) 'c': true};

  static PlateFood fromJson(Map<String, dynamic> j, FoodItem? Function(String id) food) {
    final e = FoodEntry.fromJson((j['e'] as Map).cast<String, dynamic>());
    return PlateFood(e, amountOf(e, food(e.foodId), counting: j['c'] == true));
  }
}

class PlateBlock {
  PlateBlock({
    required this.meal,
    required this.foods,
    this.dish = '',
    this.name = '',
    this.factor = 1,
    this.base = const [],
    this.keep = PlateKeep.today,
    this.newName = '',
    this.from = '',
    this.text = '',
    this.options = const [],
    this.unsure = false,
    this.learn = false,
    this.item,
  });

  PlateBlock.food(PlateFood food, {required Meal meal, String from = ''}) : this(meal: meal, foods: [food], from: from);

  Meal meal;
  List<PlateFood> foods;
  String dish;
  String name;
  double factor;
  List<FoodEntry> base;
  PlateKeep keep;
  String newName;
  final String from;

  String text;
  List<String> options;
  LineItem? item;
  bool unsure;
  bool learn;
  bool touched = false;

  bool get isDish => dish.isNotEmpty;

  bool get missing => !isDish && foods.isEmpty;

  String get key => lineKey(text);

  bool get changed => isDish && !sameFoods([for (final f in foods) f.entry], base, factor);

  static bool sameFoods(List<FoodEntry> now, List<FoodEntry> base, double factor) {
    if (now.length != base.length) return false;
    for (var i = 0; i < now.length; i++) {
      final a = now[i], b = base[i];
      if (a.foodId != b.foodId || a.name != b.name || a.cooked != b.cooked || (a.grams - b.grams).abs() > 0.001) return false;
      if ((a.servings - b.servings * factor).abs() > 0.0005 * (1 + b.servings * factor)) return false;
      if (!a.per.sameNumbers(b.per)) return false;
    }
    return true;
  }

  void take(PlateFood f) {
    final e = f.entry;
    final same = e.foodId.isEmpty
        ? null
        : foods.where((x) =>
            x.entry.foodId == e.foodId &&
            x.entry.cooked == e.cooked &&
            x.amount.byWeight == f.amount.byWeight &&
            (x.amount.each - f.amount.each).abs() < 0.001).firstOrNull;
    same == null ? foods.add(f) : same.setCount(same.amount.count + f.amount.count);
    touched = true;
  }

  void setFactor(double n) {
    if (n <= 0 || n == factor) return;
    for (final f in foods) {
      f.scale(n / factor);
    }
    factor = n;
  }

  List<FoodEntry> get entries => [for (final f in foods) f.entry];

  List<FoodEntry> get perServing => [for (final e in entries) e.copyWith(servings: e.servings / factor)];

  FoodEntry entryAs({required String id, required DateTime at}) {
    if (!isDish) return foods.single.entry.copyWith(id: id, at: at, meal: meal);
    return dishOf(dish, name, changed ? perServing : base, factor, id: id, at: at, meal: meal);
  }

  Map<String, dynamic> toJson() => {
        'm': meal.id,
        'f': [for (final f in foods) f.toJson()],
        if (isDish) ...{
          'd': dish,
          'n': name,
          'x': factor,
          'b': [for (final e in base) e.toJson()],
          if (keep != PlateKeep.today) 'k': keep.name,
          if (newName.isNotEmpty) 'w': newName,
        },
        if (text.isNotEmpty) 't': text,
        if (options.isNotEmpty) 'o': options,
        if (unsure) 'u': true,
        if (learn) 'l': true,
      };

  static PlateBlock? fromJson(Map<String, dynamic> j, FoodItem? Function(String id) food) {
    final foods = [
      for (final f in j['f'] is List ? j['f'] as List : const [])
        if (f is Map && f['e'] is Map) PlateFood.fromJson(f.cast<String, dynamic>(), food),
    ];
    final dish = '${j['d'] ?? ''}', text = '${j['t'] ?? ''}';
    if (foods.isEmpty && (dish.isNotEmpty || text.isEmpty)) return null;
    final x = j['x'];
    return PlateBlock(
      meal: Meal('${j['m'] ?? Meal.snacks.id}'),
      foods: foods,
      dish: dish,
      name: '${j['n'] ?? ''}',
      factor: x is num && x > 0 ? x.toDouble() : 1,
      base: [
        for (final e in j['b'] is List ? j['b'] as List : const [])
          if (e is Map) FoodEntry.fromJson(e.cast<String, dynamic>()),
      ],
      keep: PlateKeep.values.firstWhere((k) => k.name == j['k'], orElse: () => PlateKeep.today),
      newName: '${j['w'] ?? ''}',
      text: text,
      options: [for (final o in j['o'] is List ? j['o'] as List : const []) '$o'],
      unsure: j['u'] == true,
      learn: j['l'] == true,
    );
  }
}

FoodEntry dishOf(String dish, String name, List<FoodEntry> parts, double servings,
        {required String id, required DateTime at, required Meal meal}) =>
    FoodEntry(
      id: id,
      at: at,
      meal: meal,
      name: name,
      foodId: dish,
      servings: servings,
      per: parts.fold(Macros.zero, (s, e) => s + e.total),
      water: parts.fold(0, (s, e) => s + e.waterMl),
      parts: parts,
    );

class MealPlate {
  MealPlate([List<PlateBlock>? blocks, this.typed = false]) : blocks = blocks ?? [];

  final List<PlateBlock> blocks;
  bool typed;

  bool get isEmpty => blocks.isEmpty;

  List<PlateBlock> get ready => [for (final b in blocks) if (!b.missing) b];

  int get left => blocks.length - ready.length;

  Macros get total => entries.fold(Macros.zero, (s, e) => s + e.total);

  List<FoodEntry> get entries => [for (final b in ready) ...b.entries];

  int get count => entries.length;

  Set<Meal> get meals => {for (final b in blocks) b.meal};

  List<PlateBlock> besides(PlateBlock b) => [
        for (final x in ready)
          if (!x.isDish && x.meal == b.meal && x.from.isEmpty) x,
      ];

  Map<String, dynamic> toJson() => {
        'b': [for (final b in blocks) b.toJson()],
        if (typed) 't': true,
      };

  static MealPlate? fromJson(Object? raw, FoodItem? Function(String id) food) {
    if (raw is! Map || raw['b'] is! List) return null;
    final blocks = [
      for (final b in raw['b'] as List)
        if (b is Map) ?PlateBlock.fromJson(b.cast<String, dynamic>(), food),
    ];
    return blocks.isEmpty ? null : MealPlate(blocks, raw['t'] == true);
  }
}
