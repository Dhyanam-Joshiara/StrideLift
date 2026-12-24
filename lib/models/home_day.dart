enum DayPart { morning, day, evening }

DayPart dayPartAt(int hour) => hour >= 4 && hour < 12
    ? DayPart.morning
    : hour >= 12 && hour < 18
        ? DayPart.day
        : DayPart.evening;

String ordinal(int n) {
  final ten = n.abs() % 100;
  final end = ten >= 11 && ten <= 13
      ? 'th'
      : switch (n.abs() % 10) {
          1 => 'st',
          2 => 'nd',
          3 => 'rd',
          _ => 'th',
        };
  return '${thousands(n)}$end';
}

String thousands(int n) => '$n'.replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]},');

String firstNameOf(String name) {
  final words = name.trim().split(RegExp(r'\s+'));
  final title = words.length > 1 && words.first.endsWith('.');
  return title ? '${words[0]} ${words[1]}' : words.first;
}

enum NextThing { food, water, sleep, mood }

List<NextThing> nextOpen({
  required DayPart part,
  required Set<NextThing> open,
  required Set<NextThing> used,
  bool fresh = false,
  int most = 2,
}) {
  final order = switch (part) {
    DayPart.morning => const [NextThing.food, NextThing.sleep, NextThing.water, NextThing.mood],
    DayPart.day => const [NextThing.food, NextThing.water, NextThing.sleep, NextThing.mood],
    DayPart.evening => const [NextThing.food, NextThing.mood, NextThing.water, NextThing.sleep],
  };
  return [
    for (final x in order)
      if (open.contains(x) && (fresh || used.contains(x))) x,
  ].take(most).toList();
}

int? usualMealDay(List<Set<String>> days) {
  int? best;
  var most = 1;
  for (final (i, foods) in days.indexed) {
    if (foods.isEmpty) continue;
    final same = days.where((d) => d.length == foods.length && d.containsAll(foods)).length;
    if (same > most) {
      most = same;
      best = i;
    }
  }
  return best;
}
