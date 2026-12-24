import 'nutrition.dart';

const kSeasonings = [
  'salt', 'turmeric', 'cayenne-pepper', 'cumin', 'coriander-powder', 'garam-masala', 'mustard-seeds', 'hing',
  'green-chili', 'ginger-garlic-paste', 'curry-leaves', 'cilantro',
];

const _strong = {
  'cayenne-pepper', 'ground-nutmeg', 'mace', 'white-pepper', 'black-pepper', 'red-pepper-flakes', 'hot-paprika', //
  'kashmiri-chili-powder', 'chili-powder', 'ground-ginger',
};

const kPinchShare = 0.125;
const kSodiumDay = 2000;

String _slug(FoodItem f) => f.isLibrary ? f.id.substring(kLibraryPrefix.length) : '';

bool isSeasoning(FoodItem f) =>
    f.cat == FoodCat.spice || kSeasonings.contains(_slug(f)) || _slug(f) == 'pink-himalayan-salt';

bool isSalt(FoodItem f) => _slug(f) == 'salt' || _slug(f) == 'pink-himalayan-salt';

bool isSpooned(FoodItem f) => f.portion == PortionKind.tsp && (f.cat == FoodCat.oil || _slug(f) == 'ghee');

bool inQuarters(FoodItem f) => isSeasoning(f) && f.portion == PortionKind.tsp;

List<double> _firstSteps(FoodItem f) {
  if (f.portion != PortionKind.tsp) return const [1];
  if (isSalt(f)) return const [0.25, 0.5, 0.75, 1];
  if (_strong.contains(_slug(f))) return const [kPinchShare, 0.25, 0.5, 0.75, 1];
  if (_slug(f) == 'ginger-garlic-paste') return const [1];
  return const [0.5, 1];
}

double nextSeasoning(FoodItem f, double now) {
  for (final s in _firstSteps(f)) {
    if (s > now + 0.02) return s;
  }
  final step = f.portion == PortionKind.tsp ? 0.5 : 1.0;
  return ((now + 0.02) / step).floor() * step + step;
}
