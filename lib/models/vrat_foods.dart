enum VratFit { usual, unusual, open }

const kVratAlways = {
  'sabudana', 'sago', 'makhana', 'makhane', 'foxnut', 'foxnuts', 'kuttu', 'buckwheat', 'singhara', 'rajgira', 'rajgeera',
  'amaranth', 'sama', 'samak', 'samo', 'sanwa', 'vrat', 'upvas', 'farali', 'falahari', 'phalahari',
};

const kVratFoods = {
  'fruit', 'fruits', 'banana', 'apple', 'orange', 'strawberry', 'tangerine', 'clementine', 'pear', 'peach', 'nectarine', 'grape',
  'grapes', 'watermelon', 'melon', 'kiwi', 'kiwifruit', 'pineapple', 'mango', 'lime', 'cherry', 'plum', 'apricot', 'apricots',
  'fig', 'figs', 'pomegranate', 'persimmon', 'blueberry', 'raspberry', 'blackberry', 'papaya', 'lychee', 'guava', 'chikoo',
  'raisins', 'dates', 'prunes', 'amla', 'milk', 'yogurt', 'curd', 'dahi', 'lassi', 'chaas', 'buttermilk', 'paneer', 'khoya',
  'ghee', 'potato', 'potatoes', 'aloo', 'yam', 'arbi', 'taro', 'yuca', 'coconut', 'nuts', 'almonds', 'almond', 'walnuts', 'cashew', 'cashews',
  'peanuts', 'peanut', 'pistachio', 'pistachios', 'jaggery', 'lemon', 'pani', 'tea', 'chai', 'lauki', 'pumpkin', 'cucumber',
};

const kVratAvoided = {
  'rice', 'roti', 'rotis', 'chapati', 'phulka', 'naan', 'paratha', 'thepla', 'puri', 'bhatura', 'kulcha', 'bread', 'toast',
  'baguette', 'bun', 'roll', 'tortilla', 'pita', 'bagel', 'croissant', 'pizza', 'burger', 'sandwich', 'pasta', 'spaghetti',
  'macaroni', 'penne', 'noodle', 'noodles', 'ramen', 'couscous', 'bulgur', 'wheat', 'flour', 'oats', 'oat', 'granola', 'muesli', 'quinoa',
  'corn', 'cornflakes', 'polenta', 'semolina', 'sooji', 'rava', 'suji', 'maida', 'bajra', 'jowar', 'ragi', 'millet', 'barley',
  'biryani', 'pulao', 'khichdi', 'pongal', 'idli', 'dosa', 'uttapam', 'upma', 'poha', 'vada', 'dhokla', 'samosa', 'kachori', 'pakora',
  'bhel', 'papad', 'momos', 'kheer', 'jalebi', 'gulab', 'biscuit', 'biscuits', 'rusk', 'cookie', 'cake', 'muffin', 'waffles',
  'dal', 'daal', 'sambar', 'rasam', 'lentil', 'lentils', 'rajma', 'chole', 'chana', 'chickpea', 'chickpeas', 'besan', 'bean', 'beans',
  'soya', 'soy', 'tofu', 'moong', 'masoor', 'urad', 'toor', 'sprouts', 'pea', 'peas', 'matar', 'hummus', 'falafel', 'kadhi', 'bhujia', 'namkeen',
  'vermicelli', 'fusilli', 'farfalle', 'tagliatelle', 'linguine', 'rigatoni', 'gnocchi', 'ciabatta', 'focaccia', 'brioche', 'pastry',
  'breadsticks', 'breadcrumbs', 'crackers', 'spelt', 'edamame', 'tempeh', 'ladoo',
  'onion', 'onions', 'garlic', 'leek', 'shallot', 'pav',
  'chicken', 'mutton', 'lamb', 'beef', 'pork', 'ham', 'bacon', 'turkey', 'duck', 'fish', 'salmon', 'tuna', 'prawn', 'prawns', 'shrimp',
  'meat', 'keema', 'sausage', 'egg', 'eggs', 'omelette',
  'beer', 'wine', 'rum', 'vodka', 'gin', 'whiskey', 'brandy',
};

const kVratUsualIds = <String>{'a:almond-flour', 'a:desiccated-coconut', 'a:almond-butter', 'a:peanut-butter', 'a:mixed-nuts'};

const kVratUnusualIds = <String>{'a:trail-mix', 'a:soy-milk', 'a:oat-milk'};

final Map<String, bool> vratMarks = {};

final _words = RegExp(r'[^a-z]+');

VratFit vratFit(String id, String name) {
  final mark = vratMarks[id];
  if (mark != null) return mark ? VratFit.usual : VratFit.unusual;
  if (kVratUsualIds.contains(id)) return VratFit.usual;
  if (kVratUnusualIds.contains(id)) return VratFit.unusual;
  final words = name.toLowerCase().split(_words).toSet();
  if (words.any(kVratAlways.contains)) return VratFit.usual;
  if (words.any(kVratAvoided.contains)) return VratFit.unusual;
  return words.any(kVratFoods.contains) ? VratFit.usual : VratFit.open;
}

List<T> vratFirst<T>(Iterable<T> list, VratFit Function(T x) fit) {
  final all = [for (final x in list) (x, fit(x))];
  return [
    for (final want in const [VratFit.usual, VratFit.open, VratFit.unusual])
      for (final (x, f) in all)
        if (f == want) x,
  ];
}
