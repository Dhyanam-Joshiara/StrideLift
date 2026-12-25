import 'nutrition.dart';

const kUsualDays = 7;
const kUsualTimes = 2;

String foodKey(FoodEntry e) => e.foodId.isNotEmpty ? e.foodId : e.name.trim().toLowerCase();

bool sameMeal(Set<String> a, Set<String> b) {
  if (a.isEmpty || b.isEmpty) return false;
  final shared = a.intersection(b).length;
  return shared * 3 >= (a.length + b.length - shared) * 2;
}

class UsualMeal {
  const UsualMeal(this.foods, {required this.times, required this.daysAgo});

  final List<FoodEntry> foods;
  final int times;
  final int daysAgo;
}

UsualMeal? usualMeal(List<List<FoodEntry>> before) {
  final days = [
    for (final day in before.take(kUsualDays)) [for (final e in day) if (foodKey(e).isNotEmpty) e],
  ];
  final keys = [for (final day in days) {for (final e in day) foodKey(e)}];
  UsualMeal? best;
  for (var i = 0; i < days.length; i++) {
    final times = keys.where((other) => sameMeal(keys[i], other)).length;
    if (times >= kUsualTimes && times > (best?.times ?? 0)) best = UsualMeal(days[i], times: times, daysAgo: i + 1);
  }
  return best;
}
