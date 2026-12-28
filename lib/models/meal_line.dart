import '../services/food_library.dart';
import '../services/near_words.dart';
import 'nutrition.dart';
import 'seasoning.dart';

const kLineMaxChars = 600;
const kLineMaxItems = 30;
const kLineChoices = 200;
const kLineGramsFrom = 20;

enum LineUnit { g, kg, ml, litre, piece, slice, cup, glass, bowl, plate, spoon, tsp, tbsp, handful, pinch, scoop, packet, peg }

class LineItem {
  const LineItem(this.text, {this.number, this.unit, this.size = 1, this.meal, this.rough = false});

  final String text;
  final double? number;
  final LineUnit? unit;
  final double size;
  final Meal? meal;
  final bool rough;

  bool get hasAmount => number != null || unit != null || size != 1;

  String get key => lineKey(text);

  LineItem _with({double? number, LineUnit? unit, double? size, Meal? meal, bool? rough}) => LineItem(text,
      number: number ?? this.number,
      unit: unit ?? this.unit,
      size: size ?? this.size,
      meal: meal ?? this.meal,
      rough: rough ?? this.rough);
}

const _units = {
  'g': LineUnit.g, 'gm': LineUnit.g, 'gms': LineUnit.g, 'gr': LineUnit.g, 'grm': LineUnit.g, 'gram': LineUnit.g, //
  'grams': LineUnit.g, 'ग्राम': LineUnit.g,
  'kg': LineUnit.kg, 'kgs': LineUnit.kg, 'kilo': LineUnit.kg, 'kilos': LineUnit.kg,
  'ml': LineUnit.ml, 'l': LineUnit.litre, 'ltr': LineUnit.litre, 'litre': LineUnit.litre, 'liter': LineUnit.litre,
  'litres': LineUnit.litre, 'liters': LineUnit.litre,
  'piece': LineUnit.piece, 'pieces': LineUnit.piece, 'pc': LineUnit.piece, 'pcs': LineUnit.piece, 'nos': LineUnit.piece,
  'slice': LineUnit.slice, 'slices': LineUnit.slice,
  'cup': LineUnit.cup, 'cups': LineUnit.cup, 'कप': LineUnit.cup,
  'glass': LineUnit.glass, 'glasses': LineUnit.glass, 'gilas': LineUnit.glass, 'गिलास': LineUnit.glass,
  'bowl': LineUnit.bowl, 'bowls': LineUnit.bowl, 'katori': LineUnit.bowl, 'katoris': LineUnit.bowl,
  'katora': LineUnit.bowl, 'vati': LineUnit.bowl, 'कटोरी': LineUnit.bowl,
  'plate': LineUnit.plate, 'plates': LineUnit.plate, 'प्लेट': LineUnit.plate,
  'spoon': LineUnit.spoon, 'spoons': LineUnit.spoon, 'spoonful': LineUnit.spoon, 'chammach': LineUnit.spoon,
  'chamach': LineUnit.spoon, 'chamcha': LineUnit.spoon, 'चम्मच': LineUnit.spoon,
  'tsp': LineUnit.tsp, 'teaspoon': LineUnit.tsp, 'teaspoons': LineUnit.tsp,
  'tbsp': LineUnit.tbsp, 'tablespoon': LineUnit.tbsp, 'tablespoons': LineUnit.tbsp,
  'handful': LineUnit.handful, 'handfuls': LineUnit.handful, 'mutthi': LineUnit.handful, 'muthi': LineUnit.handful,
  'pinch': LineUnit.pinch, 'pinches': LineUnit.pinch, 'chutki': LineUnit.pinch,
  'scoop': LineUnit.scoop, 'scoops': LineUnit.scoop,
  'peg': LineUnit.peg, 'pegs': LineUnit.peg,
  'packet': LineUnit.packet, 'packets': LineUnit.packet, 'pkt': LineUnit.packet,
};

const _numbers = {
  'one': 1.0, 'two': 2.0, 'three': 3.0, 'four': 4.0, 'five': 5.0, 'six': 6.0, 'seven': 7.0, 'eight': 8.0, //
  'nine': 9.0, 'ten': 10.0, 'eleven': 11.0, 'twelve': 12.0, 'couple': 2.0, 'dozen': 12.0, 'quarter': 0.25,
  'half': 0.5, 'ek': 1.0, 'do': 2.0, 'teen': 3.0, 'char': 4.0, 'chaar': 4.0, 'paanch': 5.0, 'panch': 5.0,
  'chhe': 6.0, 'cheh': 6.0, 'saat': 7.0, 'aath': 8.0, 'nau': 9.0, 'das': 10.0, 'aadha': 0.5, 'adha': 0.5,
  'aadhi': 0.5, 'adhi': 0.5, 'dedh': 1.5, 'derh': 1.5, 'dhai': 2.5, 'एक': 1.0, 'दो': 2.0, 'तीन': 3.0,
  'चार': 4.0, 'पांच': 5.0, 'पाँच': 5.0, 'आधा': 0.5, 'आधी': 0.5, 'डेढ़': 1.5, '½': 0.5, '¼': 0.25, '¾': 0.75,
};

const _sizes = {'small': 0.75, 'chota': 0.75, 'choti': 0.75, 'chhota': 0.75, 'chhoti': 0.75, 'medium': 1.0, 'large': 1.5, 'big': 1.5};

const _joins = {'and', 'aur', 'with', 'plus', 'saath', 'sath', 'और'};

const _stops = {'then', 'phir', 'fir', 'followed'};

const _before = {'for', 'at', 'in', 'me', 'mein', 'में'};

const _fillers = {
  'i', 'had', 'have', 'having', 'has', 'ate', 'eaten', 'eat', 'drank', 'took', 'for', 'at', 'in', 'my', 'some', //
  'homemade', 'home', 'made', 'today', 'of', 'the', 'also', 'just', 'about', 'around', 'approx', 'khaya', 'khayi',
  'khaye', 'liya', 'piya', 'maine', 'aaj', 'thoda', 'thodi', 'little', 'me', 'mein', 'ka', 'ki', 'ke', 'ko', 'only',
  'more', 'bhi', 'was', 'meal', 'canteen', 'office', 'hostel', 'mess', 'late', 'night', 'si', 'sa', 'team', 'party',
  'workout', 'gym', 'kal', 'extra', 'zyada', 'wala', 'wali', 'खाया', 'की', 'के', 'का', 'में', 'आज',
};

const kStateWords = {
  'boiled', 'roasted', 'fried', 'grilled', 'steamed', 'baked', 'raw', 'fresh', 'homemade', 'hot', 'cold', 'plain', //
  'tawa', 'tandoori', 'ubla', 'uble', 'ubli', 'bhuna', 'bhuni', 'bhune', 'tala', 'tali', 'sikka', 'sikki', 'dry',
  'uncooked', 'cooked', 'kaccha', 'kacha', 'desi', 'warm', 'chilled', 'leftover', 'sliced', 'chopped',
};

const _changing = {'fried', 'tandoori', 'bhuna', 'bhuni', 'bhune', 'tala', 'tali'};

bool _onlyState(Iterable<String> words) => words.isNotEmpty && words.every(kStateWords.contains);

const _drinkFlavours = {
  'lemon', 'adrak', 'ginger', 'elaichi', 'cardamom', 'masala', 'tulsi', 'honey', 'mint', 'pudina', 'chocolate', 'mango', //
  'strawberry', 'vanilla', 'kesar', 'cinnamon',
};

const _flavours = {..._drinkFlavours, 'butter', 'cheese', 'garlic'};

const _leading = {'ghee', 'atta', 'egg'};

const _spicedTea = {'adrak', 'ginger', 'elaichi', 'cardamom', 'tulsi', 'masala', 'cinnamon'};

const _drinks = {
  'a:masala-chai', 'a:chai-no-sugar', 'a:filter-coffee', 'a:cold-coffee', 'a:sweet-lassi', 'a:mango-lassi', 'a:chaas', //
  'a:nimbu-pani',
};

const _takesFlavour = {'toast', 'sandwich', 'pasta', 'pizza', 'omelette', 'oat', 'ramen'};

const _notTypos = {'makhana', 'coke', 'kaju', 'manchurian'};

const _without = {'without', 'bina'};

const _plurals = {
  'samose': 'samosa', 'parathe': 'paratha', 'parathay': 'paratha', 'paranthe': 'paratha', 'rotiyan': 'roti', //
  'kulche': 'kulcha', 'rotiya': 'roti', 'idliyan': 'idli', 'pooriyan': 'puri',
};

const _says = {
  'chini': 'sugar', 'cheeni': 'sugar', 'रोटी': 'roti', 'दाल': 'dal', 'दही': 'dahi', 'चावल': 'chawal', 'चाय': 'chai', //
  'दूध': 'milk', 'पनीर': 'paneer', 'अंडा': 'anda', 'अंडे': 'anda', 'केला': 'banana', 'सब्जी': 'sabzi', 'सब्ज़ी': 'sabzi',
  'पोहा': 'poha', 'इडली': 'idli', 'डोसा': 'dosa', 'पराठा': 'paratha', 'समोसा': 'samosa', 'रोटियां': 'roti', 'रोटियाँ': 'roti',
  'केले': 'banana', 'अंडों': 'anda',
};

const _generic = {
  'paratha': ['a:paratha', 'a:aloo-paratha', 'a:paneer-paratha', 'a:gobi-paratha'],
  'lauki': ['a:lauki-sabzi', 'a:bottle-gourd'],
  'karela': ['a:karela-sabzi', 'a:bitter-gourd'],
  'methi': ['a:aloo-methi', 'a:fenugreek-leaves'],
  'tinda': ['a:tinda-sabzi', 'a:tinda'],
  'turai': ['a:turai-sabzi', 'a:ridge-gourd'],
  'capsicum': ['a:shimla-mirch-sabzi', 'a:green-bell-pepper'],
  'shimla mirch': ['a:shimla-mirch-sabzi', 'a:green-bell-pepper'],
  'kaddu': ['a:kaddu-sabzi', 'a:pumpkin'],
  'arbi': ['a:arbi-sabzi', 'a:taro-root'],
  'saag': ['a:sarson-saag', 'a:chana-saag'],
  'thali': ['d:veg-thali', 'd:chicken-thali'],
  'protein with water': ['a:protein-shake-water'],
  'protein with milk': ['a:protein-shake-milk'],
  'pizza': ['a:cheese-pizza', 'a:veg-pizza', 'd:pizza'],
  'protein shake': ['a:protein-shake-milk', 'a:protein-shake-water'],
  'sabzi': ['a:aloo-sabzi', 'a:mixed-veg', 'a:cabbage-sabzi', 'a:bhindi-masala', 'a:aloo-gobi'],
  'vada': ['a:medu-vada', 'a:batata-vada'],
  'pakora': ['a:onion-pakora', 'a:kadhi'],
  'chutney': ['a:mint-chutney', 'a:coconut-chutney'],
  'halwa': ['a:sooji-halwa', 'a:gajar-halwa'],
  'salad': ['a:green-salad', 'a:kachumber', 'd:mixed-salad', 'd:chicken-salad'],
  'gobi': ['a:aloo-gobi', 'a:cauliflower'],
  'bhindi': ['a:bhindi-masala', 'a:okra'],
  'baingan': ['a:baingan-bharta', 'a:eggplant'],
  'palak': ['a:palak-sabzi', 'a:spinach', 'a:baby-spinach'],
  'pav': ['a:dinner-roll', 'a:hamburger-bun'],
  'black coffee': ['a:espresso', 'a:filter-coffee'],
  'whole egg': ['a:boiled-egg', 'a:egg'],
  'daliya': ['a:daliya-sweet', 'a:daliya-veg'],
  'soup': ['a:tomato-soup', 'a:mixed-veg-soup', 'a:sweet-corn-soup'],
  'gobi sabzi': ['a:aloo-gobi', 'a:cauliflower'],
  'bhindi sabzi': ['a:bhindi-masala', 'a:okra'],
  'baingan sabzi': ['a:baingan-bharta', 'a:eggplant'],
  'lauki sabzi': ['a:bottle-gourd'],
  'paneer sabzi': ['a:matar-paneer', 'a:kadai-paneer', 'a:shahi-paneer', 'a:palak-paneer'],
};

const _greens = {
  'aloo', 'gobi', 'bhindi', 'palak', 'lauki', 'baingan', 'matar', 'karela', 'tinda', 'turai', 'arbi', 'methi', //
  'cabbage', 'bean', 'kathal', 'parwal', 'paneer',
};

const _dishWords = {'sabzi', 'curry'};

const _plainGeneric = {'paratha', 'whole egg'};

const _meant = {
  'coffee': ['a:filter-coffee', 'a:espresso', 'a:cold-coffee'],
  'sprout': ['a:sprouts-salad', 'a:bean-sprouts'],
  'toast': ['a:bread', 'a:white-bread', 'a:toast'],
  'bread toast': ['a:bread', 'a:white-bread', 'a:toast'],
  'brown toast': ['a:whole-wheat-bread', 'a:toasted-whole-wheat-bread'],
  'brown bread toast': ['a:whole-wheat-bread', 'a:toasted-whole-wheat-bread'],
  'wheat toast': ['a:whole-wheat-bread', 'a:toasted-whole-wheat-bread'],
  'atta bread toast': ['a:whole-wheat-bread', 'a:toasted-whole-wheat-bread'],
};

const kDryUpTo = 80;

const _cookedForm = {
  'a:oats': 'a:cooked-oats', 'a:rolled-oats': 'a:cooked-oats', 'a:rice': 'a:steamed-rice', //
  'a:brown-long-grain-rice': 'a:steamed-brown-rice', 'a:pasta': 'a:cooked-pasta', 'a:toor-dal': 'a:plain-dal',
  'a:red-masoor-dal': 'a:masoor-dal', 'a:flattened-rice': 'a:poha', 'a:quinoa': 'a:cooked-quinoa',
};

const _dryForm = {
  'a:cooked-oats': 'a:oats', 'a:steamed-rice': 'a:rice', 'a:steamed-brown-rice': 'a:brown-long-grain-rice', //
  'a:cooked-pasta': 'a:pasta', 'a:plain-dal': 'a:toor-dal', 'a:masoor-dal': 'a:red-masoor-dal', 'a:poha': 'a:flattened-rice',
  'a:cooked-quinoa': 'a:quinoa',
};

const _dryWords = {'raw', 'dry', 'uncooked', 'kaccha', 'kacha'};

const _plainWords = {..._dryWords, 'sliced', 'chopped', 'boiled', 'steamed', 'roasted', 'grilled'};

const _cookedVeg = {
  'okra': 'a:bhindi-masala', 'cauliflower': 'a:aloo-gobi', 'eggplant': 'a:baingan-bharta', //
  'cabbage': 'a:cabbage-sabzi', 'green-bean': 'a:poriyal', 'frozen-green-beans': 'a:poriyal', 'pea': 'a:aloo-matar',
  'frozen-peas': 'a:aloo-matar', 'potato': 'a:aloo-sabzi', 'bottle-gourd': 'a:lauki-sabzi', 'bitter-gourd': 'a:karela-sabzi',
  'fenugreek-leaves': 'a:aloo-methi', 'spinach': 'a:palak-sabzi', 'baby-spinach': 'a:palak-sabzi', 'tinda': 'a:tinda-sabzi',
  'ridge-gourd': 'a:turai-sabzi', 'green-bell-pepper': 'a:shimla-mirch-sabzi', 'red-bell-pepper': 'a:shimla-mirch-sabzi',
  'yellow-bell-pepper': 'a:shimla-mirch-sabzi', 'pumpkin': 'a:kaddu-sabzi', 'butternut-winter-squash': 'a:kaddu-sabzi',
  'taro-root': 'a:arbi-sabzi',
};

const _eatenPlain = {
  'tomato', 'cherry-tomato', 'cucumber', 'onion', 'red-onion', 'spring-onion', 'green-onion', 'shallot', 'carrot', //
  'lettuce', 'iceberg-lettuce', 'romaine-lettuce', 'spring-mix', 'arugula', 'mache', 'watercress', 'celery',
  'breakfast-radish', 'beet', 'green-chili', 'jalapeno', 'red-hot-chili-pepper', 'padron-pepper', 'garlic', 'ginger-root',
  'bean-sprouts', 'broccoli', 'frozen-broccoli', 'corn', 'canned-corn', 'frozen-corn', 'baby-corn', 'sweet-potato',
  'boiled-potato', 'asparagus', 'kale', 'kalamata-olives', 'cornichons', 'marinated-artichokes', 'hearts-palm',
  'roasted-red-peppers', 'frozen-fries', 'nori', 'wakame-seaweed', 'lemon', 'lime',
};

const _staples = {
  'a:roti', 'a:roti-ghee', 'a:phulka', 'a:tandoori-roti', 'a:rumali-roti', 'a:bajra-roti', 'a:jowar-roti', //
  'a:missi-roti', 'a:paratha', 'a:aloo-paratha', 'a:gobi-paratha', 'a:paneer-paratha', 'a:methi-thepla', 'a:butter-naan',
  'a:garlic-naan', 'a:naan', 'a:kulcha', 'a:puri', 'a:steamed-rice', 'a:steamed-brown-rice', 'a:jeera-rice',
};

const kPacketGrams = {'a:ramen-noodles': 70.0};

const _bowlGrams = {'a:makhana-roasted': 15.0, 'a:mixed-dry-fruits': 100.0, 'a:potato-chips': 30.0};

const kMealWords = {
  'breakfast': Meal.breakfast, 'brekkie': Meal.breakfast, 'nashta': Meal.breakfast, 'nashte': Meal.breakfast, //
  'naashta': Meal.breakfast, 'नाश्ता': Meal.breakfast, 'नाश्ते': Meal.breakfast, 'lunch': Meal.lunch,
  'dinner': Meal.dinner, 'supper': Meal.dinner, 'snack': Meal.snacks, 'snacks': Meal.snacks, 'subah': Meal.breakfast,
  'shaam': Meal.snacks, 'शाम': Meal.snacks, 'सुबह': Meal.breakfast, 'dopahar': Meal.lunch, 'दोपहर': Meal.lunch, 'raat': Meal.dinner, 'रात': Meal.dinner,
};

final Map<String, String> _canonical = () {
  final out = <String, String>{};
  for (final e in kFoodSpellings.entries) {
    for (final v in e.value) {
      out.putIfAbsent(v, () => e.key);
    }
  }
  return out;
}();

String singularWord(String w) {
  if (_plurals[w] case final one?) return one;
  if (w.length < 4 || kFoodSpellings.containsKey(w) || !w.endsWith('s') || w.endsWith('ss')) return w;
  if (w.endsWith('ies')) return '${w.substring(0, w.length - 3)}y';
  if (w.endsWith('oes') || w.endsWith('ches') || w.endsWith('shes')) return w.substring(0, w.length - 2);
  return w.substring(0, w.length - 1);
}

String _canon(String w) {
  if (w == 'aur' || w == '&' || w == '+' || w == 'plus' || w == 'और') return 'and';
  if (w == 'saath' || w == 'sath') return 'with';
  final exact = _canonical[w];
  if (exact != null) return exact;
  final one = singularWord(w);
  return _canonical[one] ?? (kFoodSpellings.containsKey('${one}s') ? '${one}s' : one);
}

final _breaks = RegExp(r'[^\p{L}\p{N}\p{M}%&+]+', unicode: true);

String lineKey(String name) => [
      for (final w in foldText(name).split(_breaks))
        if (w.isNotEmpty && !_fillers.contains(w)) _canon(w),
    ].join(' ');

const _sep = ',';

List<String> _words(String line) {
  var start = line.replaceAll(RegExp(r'\[[^\]\n]*\d[^\]\n]*\]\s*[^:\n]{0,40}:'), ' ').replaceAll(RegExp(r'(?<![^\s,;])\d{1,2}\)'), ' $_sep ');
  if (RegExp(r'^\s*\d{1,2}\.\s').hasMatch(start)) {
    start = start.replaceAll(RegExp(r'(?<![^\s,;])\d{1,2}\.(?=\s)'), ' $_sep ');
  }
  var s = start
      .replaceAll(RegExp(r'\bnight\s+(me|mein|ko)\b|\bat night\b'), ' dinner ')
      .replaceAllMapped(RegExp(r'\bextra\s+(butter|cheese)\b'), (m) => ' $_sep ${m[1]}')
      .replaceAll(RegExp(r'\b(pre|post)[\s-]+(workout|gym)\b'), ' ')
      .replaceAll(RegExp(r'\b(less|kam|extra|zyada)\s+(namak|salt|sugar|cheeni|oil|tel|ghee|mirch)\b'), ' ')
      .replaceAll(RegExp(r'\b(namak|salt|sugar|cheeni|oil|tel|ghee|mirch)\s+(kam|zyada)\b'), ' ')
      .replaceAllMapped(RegExp(r'[०-९]'), (m) => '${m[0]!.codeUnitAt(0) - 0x0966}')
      .replaceAllMapped(RegExp(r'[½¼¾]'), (m) => ' ${m[0]} ')
      .replaceAllMapped(RegExp(r'(\d+)\s*[-–]\s*(\d+)(?![\d/])'), (m) => ' ~${m[2]} ')
      .replaceAll(RegExp(r'[,;|।•\n\t!?]|\.(?!\d)|\/(?!\d)|(?<!\d)\/'), ' $_sep ')
      .replaceAll(':', ' : ')
      .replaceAll(RegExp(r'[&+]'), ' and ')
      .replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}%./~:, ]', unicode: true), ' ');
  s = s
      .replaceAllMapped(RegExp(r'(^|\s)x(?=\d)'), (m) => '${m[1]}x ')
      .replaceAllMapped(RegExp(r'(\d)(?=[^\d\s.%/~])'), (m) => '${m[1]} ')
      .replaceAllMapped(RegExp(r'(\p{L}{3,})(?=\d)', unicode: true), (m) => '${m[1]} ');
  return _omelette([for (final w in s.split(' ')) if (w.isNotEmpty) _says[w] ?? w]);
}

const _omelettes = {'omelette', 'omelet', 'omlet', 'amlet', 'omlette', 'ऑमलेट'};
const _eggWords = {'egg', 'eggs', 'anda', 'ande'};

List<String> _omelette(List<String> words) {
  final fried = words.indexWhere((w) => w == 'bhurji');
  final egg = fried > 0 && _eggWords.contains(words[fried - 1]);
  final at = egg ? fried : words.indexWhere(_omelettes.contains);
  if (at < 0) return words;
  final name = egg ? const ['egg'] : const <String>[];
  double? eggs(String w) => _figure(w) ?? _numbers[w];
  String half(double n) => '${n / 2 == (n / 2).roundToDouble() ? (n / 2).round() : n / 2}';
  if (at >= 2 && _eggWords.contains(words[at - 1])) {
    if (eggs(words[at - 2]) case final n? when n >= 1 && n <= 8) {
      return [...words.sublist(0, at - 2), half(n), ...name, ...words.sublist(at)];
    }
  }
  var i = at + 1;
  if (i < words.length && words[i] == 'of') i++;
  if (i + 1 < words.length && _eggWords.contains(words[i + 1])) {
    if (eggs(words[i]) case final n? when n >= 1 && n <= 8) {
      return [...words.sublist(0, at + 1), half(n), ...words.sublist(i + 2)];
    }
  }
  return words;
}

double? _figure(String w) {
  if (RegExp(r'^\d*\.?\d+$').hasMatch(w)) return double.tryParse(w);
  final f = RegExp(r'^(\d+)/(\d+)$').firstMatch(w);
  if (f == null) return null;
  final under = double.parse(f[2]!);
  return under == 0 ? null : double.parse(f[1]!) / under;
}

class _Qty {
  double? number;
  LineUnit? unit;
  double size = 1;
  bool rough = false;
}

class _Name {
  _Name(this.words);
  final List<String> words;
}

class _Join {
  const _Join();
}

class _Built {
  _Built(this.item);
  LineItem item;
}

List<LineItem> parseMealLine(
  String text, {
  required bool Function(String key) known,
  bool Function(String key)? own,
  bool Function(String key)? dish,
  bool Function(String key)? countable,
  bool Function(String key, LineUnit unit)? suits,
  bool Function(String key, {required bool drink})? takes,
  Map<String, Meal> mealNames = const {},
}) {
  final meals = {...kMealWords, for (final e in mealNames.entries) lineKey(e.key): e.value};
  final clipped = text.length > kLineMaxChars ? text.substring(0, kLineMaxChars) : text;
  final out = <LineItem>[];
  Meal? running;
  for (final line in foldText(clipped).split('\n')) {
    final words = _words(line);
    final built = <_Built>[];
    var segment = <Object>[];

    void close() {
      _attachStates(segment, built);
      final only = segment.length == 1 ? segment.single : null;
      final before = built.lastOrNull;
      if (only is _Qty && before != null && !before.item.hasAmount) {
        before.item = before.item._with(number: only.number, unit: only.unit, size: only.size, rough: only.rough);
      } else if (only is _Qty && before != null) {
        before.item = _again(before.item, only);
      } else {
        built.addAll(_resolve(segment, known, own ?? (_) => false, dish ?? (_) => false, countable ?? (_) => false,
            suits ?? (_, _) => true, takes, running));
      }
      segment = <Object>[];
    }

    bool number(String w) => _figure(w) != null || _numbers.containsKey(w) || w.startsWith('~');

    for (var i = 0; i < words.length; i++) {
      final w = words[i];
      final next = i + 1 < words.length ? words[i + 1] : '';
      final prev = i > 0 ? words[i - 1] : '';
      final last = segment.lastOrNull;
      if (w == _sep ||
          _stops.contains(w) ||
          w == 'on' ||
          w == 'over' ||
          w == 'in' && !const {'water', 'oil', 'brine', 'tomato'}.contains(next)) {
        close();
        continue;
      }
      if (w == ':' || w == 'x') continue;
      if ((w == 'evening' || w == 'morning') && meals.containsKey(next)) continue;
      final two = next.isEmpty ? '' : lineKey('$w $next');
      final meal = meals[w] ?? (two.isEmpty ? null : meals[two]);
      if (meal != null && !(next.isNotEmpty && meals[w] != null && known(two))) {
        if (meals[w] == null) i++;
        final after = i + 1 < words.length ? words[i + 1] : '';
        final ends = after.isEmpty || after == _sep || _before.contains(after);
        final back = after != ':' && (_before.contains(prev) || ends);
        close();
        final loose = [for (final b in built) if (b.item.meal == null) b];
        if (back && loose.isNotEmpty) {
          for (final b in loose) {
            b.item = b.item._with(meal: meal);
          }
          if (_before.contains(after)) i++;
        } else {
          running = meal;
        }
        continue;
      }
      var value = w.startsWith('~') ? double.tryParse(w.substring(1)) : _figure(w) ?? _numbers[w];
      if (w == 'do' && value != null && next.isNotEmpty && next != _sep) {
        final name = next == 'pyaza' || next == 'piaza' || known(lineKey('do $next'));
        if (name) value = null;
      }
      if (w == 'half' && (next == 'fry' || next == 'boiled')) value = null;
      if ((w == 'a' || w == 'an')) {
        if (next.isEmpty || next == _sep || number(next) || number(prev) || last is _Qty && last.number != null) continue;
        value = 1;
      }
      if (value != null) {
        if (last is _Qty && last.unit == null && last.number != null && value == 12) {
          last.number = last.number! * 12;
        } else if (last is _Qty && last.unit == null && last.number != null && value < 1 && last.number! >= 1) {
          last.number = last.number! + value;
        } else if (last is _Qty && last.number == null) {
          last.number = value;
          if (w.startsWith('~')) last.rough = true;
        } else if (last is _Join && segment.length > 1 && value == 0.5 && segment[segment.length - 2] is _Qty) {
          final q = segment[segment.length - 2] as _Qty;
          if (q.number != null) q.number = q.number! + 0.5;
          segment.removeLast();
        } else {
          segment.add(_Qty()
            ..number = value
            ..rough = w.startsWith('~'));
        }
        continue;
      }
      final unit = _units[w];
      if (unit != null) {
        final joined = two.isNotEmpty && last is! _Qty && known(two);
        if (!joined && !((unit == LineUnit.g || unit == LineUnit.litre) && (last is! _Qty || last.number == null))) {
          if (last is _Qty && last.unit == null) {
            last.unit = unit;
          } else {
            segment.add(_Qty()..unit = unit);
          }
          continue;
        }
      }
      final size = _sizes[w];
      if (size != null) {
        if (last is _Qty && last.unit == null) {
          last.size = size;
        } else {
          segment.add(_Qty()..size = size);
        }
        continue;
      }
      if (_joins.contains(w)) {
        if (last != null && last is! _Join) segment.add(const _Join());
        continue;
      }
      if (_fillers.contains(w)) continue;
      if (last is _Name) {
        last.words.add(w);
      } else if (last is _Join && segment.length > 1 && segment[segment.length - 2] is _Name) {
        segment.removeLast();
        (segment.last as _Name).words.addAll(['and', w]);
        if (prev == 'with' || prev == 'saath' || prev == 'sath') {
          final n = (segment.last as _Name).words;
          n[n.length - 2] = 'with';
        }
      } else {
        segment.add(_Name([w]));
      }
    }
    close();
    out.addAll([for (final b in built) b.item]);
    if (out.length >= kLineMaxItems) break;
  }
  return out.take(kLineMaxItems).toList();
}

const _describing = {
  'fried', 'masala', 'spicy', 'wali', 'wala', 'style', 'shake', 'soup', 'sandwich', 'curry', 'roll', 'pizza', 'salad', //
  'juice', 'milk', 'fry', 'gravy', 'sweet', 'plain', 'special', 'mixed', 'veg', 'stuffed', 'roasted', 'boiled', 'ka',
  'butter', 'cream', 'sauce', 'cake', 'biscuit', 'ice', 'hot', 'cold', 'green', 'red', 'black', 'white', 'brown',
};

const _alone = {'biscuit', 'milk', 'butter', 'cake'};

const _extra = {'masala', 'spicy', 'fresh', 'hot', 'cold', 'desi', 'mom', 'mummy', 'ghar', 'mess', 'hostel', 'tasty', 'fried', 'wali', 'wala'};

List<String> _split(List<String> words, bool Function(String key) known, bool Function(String key) own,
    [bool Function(String key, {required bool drink})? takes]) {
  bool isName(List<String> w) => known(lineKey(w.join(' ')));
  if (words.length < 2 || isName(words) || words.any((w) => _without.contains(w) || w == 'no')) return [words.join(' ')];
  final pieces = <(List<String>, bool)>[];
  var loose = <String>[];
  var found = 0;
  var i = 0;
  while (i < words.length) {
    var end = 0;
    for (var j = words.length; j > i; j--) {
      if (isName(words.sublist(i, j))) {
        end = j;
        break;
      }
    }
    if (end == 0) {
      loose.add(words[i]);
      i++;
      continue;
    }
    if (loose.isNotEmpty) {
      pieces.add((loose, false));
      loose = <String>[];
    }
    pieces.add((words.sublist(i, end), true));
    found++;
    i = end;
  }
  if (loose.isNotEmpty) pieces.add((loose, false));
  for (var k = pieces.length - 1; k >= 0; k--) {
    if (pieces.length < 2 || !_onlyState(pieces[k].$1)) continue;
    final to = k > 0 ? k - 1 : k + 1;
    pieces[to] = (to < k ? [...pieces[to].$1, ...pieces[k].$1] : [...pieces[k].$1, ...pieces[to].$1], pieces[to].$2);
    pieces.removeAt(k);
  }
  final describes = pieces.any((p) => !p.$2 && p.$1.any((w) => _describing.contains(w) && !(p.$1.length == 1 && _alone.contains(w))));
  for (var k = pieces.length - 1; k > 0; k--) {
    if (_dishWords.contains(lineKey(pieces[k].$1.join(' '))) && _greens.contains(lineKey(pieces[k - 1].$1.last))) {
      pieces[k - 1] = ([...pieces[k - 1].$1, ...pieces[k].$1], true);
      pieces.removeAt(k);
    }
  }
  if (takes != null) {
    for (var k = 0; k < pieces.length && pieces.length > 1; k++) {
      final word = lineKey(pieces[k].$1.join(' '));
      final leading = _leading.contains(word);
      if (!_flavours.contains(word) && !leading) continue;
      bool accepts(int at) {
        if (at < 0 || at >= pieces.length) return false;
        final key = lineKey(pieces[at].$1.join(' '));
        return _drinkFlavours.contains(word) && takes(key, drink: true) || takes(key, drink: false);
      }

      final after = k + 1 < pieces.length && _drinkFlavours.contains(word) && takes(lineKey(pieces[k + 1].$1.join(' ')), drink: true);
      final to = leading
          ? (k + 1 < pieces.length && takes(lineKey(pieces[k + 1].$1.join(' ')), drink: false) ? k + 1 : null)
          : after
          ? k + 1
          : accepts(k - 1)
              ? k - 1
              : accepts(k + 1)
                  ? k + 1
                  : null;
      if (to == null) continue;
      pieces[to] = (to < k ? [...pieces[to].$1, ...pieces[k].$1] : [...pieces[k].$1, ...pieces[to].$1], true);
      pieces.removeAt(k);
      found = pieces.where((p) => p.$2).length;
      if (pieces.length == 1) return [words.join(' ')];
    }
  }
  final headed = const {'khichdi', 'paratha'}.contains(lineKey(words.last));
  if (found < 2 &&
      pieces.length != words.length &&
      pieces.any((p) => p.$1.length > 1) &&
      takes != null &&
      words.any((w) => _flavours.contains(w) || _leading.contains(lineKey(w)))) {
    return [for (final p in pieces) p.$1.join(' ')];
  }
  if (found < 2 || describes || headed) return [words.join(' ')];
  return [for (final p in pieces) p.$1.join(' ')];
}

void _attachStates(List<Object> segment, List<_Built> built) {
  for (var i = segment.length - 1; i >= 0; i--) {
    final e = segment[i];
    if (e is! _Name) continue;
    final lead = e.words.takeWhile(kStateWords.contains).length;
    if (lead > 0 && lead + 1 < e.words.length && (e.words[lead] == 'and' || e.words[lead] == 'with')) {
      final before = segment.sublist(0, i).whereType<_Name>().lastOrNull;
      if (before != null) {
        before.words.addAll(e.words.sublist(0, lead));
        e.words.removeRange(0, lead + 1);
      }
    }
    if (!_onlyState(e.words)) continue;
    _Name? near(int by) {
      for (var k = i + by; k >= 0 && k < segment.length; k += by) {
        final n = segment[k];
        if (n is _Name && !_onlyState(n.words)) return n;
      }
      return null;
    }

    final before = near(-1), after = near(1);
    if (before != null) {
      before.words.addAll(e.words);
    } else if (after != null) {
      after.words.insertAll(0, e.words);
    } else if (built.lastOrNull case final last?) {
      final item = last.item;
      last.item = LineItem('${item.text} ${e.words.join(' ')}',
          number: item.number, unit: item.unit, size: item.size, meal: item.meal, rough: item.rough);
    }
    segment.removeAt(i);
    if (i < segment.length && i > 0 && segment[i - 1] is _Join && segment[i] is _Join) segment.removeAt(i);
  }
}

List<_Built> _resolve(List<Object> segment, bool Function(String) known, bool Function(String) own,
    bool Function(String) dish,
    bool Function(String) countable,
    bool Function(String, LineUnit) suits,
    bool Function(String, {required bool drink})? takes,
    Meal? meal) {
  while (segment.isNotEmpty && segment.last is _Join) {
    segment.removeLast();
  }
  if (segment.isEmpty) return const [];
  final names = <List<_Built>?>[];
  for (final (i, e) in segment.indexed) {
    if (e is! _Name) {
      names.add(null);
      continue;
    }
    final before = i > 0 ? segment[i - 1] : null;
    final many = before is _Qty && (before.number ?? 0) >= 2 && before.unit == null;
    final whole = e.words.join(' ');
    final key = lineKey(whole);
    final parts = <List<String>>[[]];
    var withOnly = true;
    for (final (k, w) in e.words.indexed) {
      if (k > 0 && (w == 'and' || w == 'with') && k < e.words.length - 1) {
        if (w == 'and') withOnly = false;
        parts.add([]);
      } else {
        parts.last.add(w);
      }
    }
    var one = parts.length == 1;
    if (!one && (own(key) || known(key))) {
      final each = parts.every((p) {
        final part = lineKey(p.join(' '));
        return known(part) && !_generic.containsKey(part);
      });
      one = own(key) || ((withOnly || !each) && !(many && dish(key)));
    }
    final found = one && parts.length > 1
        ? [whole]
        : [for (final p in parts) ..._split(p, known, own, takes)];
    names.add([for (final n in found) _Built(LineItem(n, meal: meal))]);
  }

  final first = segment.first;
  final endsWithQty = segment.last is _Qty;
  List<_Built>? side(int i) => i >= 0 && i < segment.length ? names[i] : null;
  _Built? beyond(int i, int by) {
    for (var k = i + by; k >= 0 && k < segment.length; k += by) {
      final n = names[k];
      if (n != null && n.isNotEmpty) return by < 0 ? n.last : n.first;
      if (segment[k] is _Qty) return null;
    }
    return null;
  }

  for (final (i, e) in segment.indexed) {
    if (e is! _Qty) continue;
    final prev = side(i - 1)?.lastOrNull, next = side(i + 1)?.firstOrNull;
    final forward = first is _Qty || !endsWithQty;
    var order = forward ? [next, prev] : [prev, next];
    if (e.unit == null && prev != null && next != null && !countable(order.first!.item.key)) {
      if (countable(order.last!.item.key)) order = [order.last, order.first];
    }
    if (prev == null && next == null) order = [beyond(i, forward ? 1 : -1), beyond(i, forward ? -1 : 1)];
    var to = order.firstWhere((b) => b != null && !b.item.hasAmount, orElse: () => null);
    if (to != null && e.unit != null && !suits(to.item.key, e.unit!)) {
      final run = [...?side(i - 1), ...?side(i + 1)];
      to = run.reversed.firstWhere((b) => !b.item.hasAmount && suits(b.item.key, e.unit!), orElse: () => to!);
    }
    if (to == null) {
      final near = order.firstWhere((b) => b != null, orElse: () => null) ?? beyond(i, -1) ?? beyond(i, 1);
      if (near != null) near.item = _again(near.item, e);
      continue;
    }
    to.item = to.item._with(number: e.number, unit: e.unit, size: e.size, rough: e.rough);
  }
  return [for (final n in names) ...?n];
}

const _measures = {LineUnit.g, LineUnit.kg, LineUnit.ml, LineUnit.litre};

LineItem _again(LineItem item, _Qty more) {
  if (item.unit == null && _measures.contains(more.unit) && more.number != null) {
    final times = item.number ?? 1;
    return item._with(number: more.number! * times, unit: more.unit, rough: times != 1);
  }
  return item._with(rough: true);
}

class LineMatch {
  const LineMatch(this.ids, {this.sure = false});

  final List<String> ids;
  final bool sure;

  bool get found => ids.isNotEmpty;
}

class LineBook {
  LineBook({
    List<(String, String)> own = const [],
    this.learned = const {},
  }) {
    for (final (id, name) in own) {
      final key = lineKey(name);
      if (key.isEmpty) continue;
      (_own[key] ??= []).add(id);
      _ownNames.add((id, name));
      _ids.add(id);
    }
  }

  final Map<String, String> learned;
  final Map<String, List<String>> _own = {};
  final List<(String, String)> _ownNames = [];
  final Set<String> _ids = {};
  final Map<String, LineMatch> _cache = {};

  static Map<String, List<String>>? _keys;
  static Set<String> _words = const {};
  static final Map<String, List<List<String>>> _named = {};
  static Set<String> _dishKeys = const {};
  static int _keysFrom = 0;

  static Map<String, List<String>> get _library {
    final size = Object.hash(FoodLibrary.foods.length, FoodLibrary.dishes.length);
    if (_keys != null && _keysFrom == size) return _keys!;
    final out = <String, List<String>>{};
    void add(String name, String id) {
      for (final n in {name, ...name.split(RegExp(r'[()]'))}) {
        final key = lineKey(n);
        if (key.isEmpty) continue;
        final ids = out[key] ??= [];
        if (!ids.contains(id)) ids.add(id);
      }
    }

    for (final f in FoodLibrary.foods) {
      for (final n in [f.uncooked ? f.bareName : f.names['en'] ?? '', f.names['hi'] ?? '', ...f.also]) {
        add(n, f.id);
      }
    }
    for (final f in FoodLibrary.foods) {
      if (!f.uncooked) add(f.slug.replaceAll('-', ' '), f.id);
    }
    final dishes = <String>{};
    for (final d in FoodLibrary.dishes) {
      for (final n in [d.names['en'] ?? '', d.names['hi'] ?? '']) {
        add(n, '$kDishPrefix${d.id}');
        dishes.add(lineKey(n));
      }
    }
    _dishKeys = dishes;
    _named.clear();
    _words = {for (final k in out.keys) ...k.split(' ')};
    _keysFrom = size;
    return _keys = out;
  }

  bool exists(String id) =>
      _ids.contains(id) ||
      FoodLibrary.byId(id) != null ||
      id.startsWith(kDishPrefix) && FoodLibrary.dishes.any((d) => '$kDishPrefix${d.id}' == id);

  bool knows(String key) =>
      _own.containsKey(key) ||
      learned.containsKey(key) ||
      !_onlyState(key.split(' ')) && (_library.containsKey(key) || _generic.containsKey(key) || _meant.containsKey(key));

  bool suits(String key, LineUnit unit) {
    final id = match(key).ids.firstOrNull;
    final kind = id == null ? null : FoodLibrary.byId(id)?.portion;
    return switch (unit) {
      LineUnit.slice => kind == PortionKind.slice,
      LineUnit.spoon || LineUnit.tbsp || LineUnit.tsp => kind == PortionKind.tbsp || kind == PortionKind.tsp,
      LineUnit.bowl => kind == PortionKind.bowl,
      LineUnit.glass || LineUnit.peg => kind == PortionKind.glass,
      LineUnit.cup => kind == PortionKind.cup || kind == PortionKind.glass,
      LineUnit.piece => kind == PortionKind.unit || kind == PortionKind.slice,
      _ => true,
    };
  }

  bool takes(String key, {required bool drink}) {
    final id = match(key).ids.firstOrNull;
    if (id == null) return false;
    final food = FoodLibrary.byId(id);
    final drinks = _drinks.contains(id) || food?.cat == FoodCat.drink || food?.portion == PortionKind.glass;
    if (drink) return drinks;
    return !drinks && (id.startsWith(kDishPrefix) || food?.cat == FoodCat.indian || _takesFlavour.contains(key));
  }

  bool isCountable(String key) {
    final id = match(key).ids.firstOrNull;
    final kind = id == null ? null : FoodLibrary.byId(id)?.portion;
    return kind == PortionKind.unit || kind == PortionKind.slice;
  }

  bool isOwn(String key) => _own.containsKey(key) || learned.containsKey(key);

  bool isDish(String key) => _library.isNotEmpty && _dishKeys.contains(key);

  List<LineItem> parse(String text, {Map<String, Meal> mealNames = const {}}) {
    final items = parseMealLine(text,
        known: knows, own: isOwn, dish: isDish, countable: isCountable, suits: suits, takes: takes, mealNames: mealNames);
    if (items.length != 1 || matchItem(items.single).found) return items;
    final one = items.single;
    final words = one.text.split(' ');
    if (words.length < 2) return items;
    final pieces = <(String, bool)>[];
    var loose = <String>[];
    var i = 0;
    while (i < words.length) {
      var end = 0;
      for (var j = words.length; j > i; j--) {
        final piece = words.sublist(i, j);
        if (!_onlyState(piece) && knows(lineKey(piece.join(' ')))) {
          end = j;
          break;
        }
      }
      if (end == 0) {
        loose.add(words[i++]);
        continue;
      }
      if (loose.isNotEmpty) pieces.add((loose.join(' '), false));
      loose = <String>[];
      pieces.add((words.sublist(i, end).join(' '), true));
      i = end;
    }
    if (loose.isNotEmpty) pieces.add((loose.join(' '), false));
    if (pieces.where((p) => p.$2).length < 2) return items;
    final first = pieces.indexWhere((p) => p.$2);
    return [
      for (final (n, p) in pieces.indexed)
        n == first
            ? LineItem(p.$1, number: one.number, unit: one.unit, size: one.size, meal: one.meal, rough: one.rough)
            : LineItem(p.$1, meal: one.meal),
    ];
  }

  LineMatch match(String text) => _cache[text] ??= _strict(text, _cooked(text));

  bool _explains(String id, String key) {
    final names = id.startsWith('a:') || id.startsWith(kDishPrefix)
        ? _namesOf(id)
        : [for (final o in _ownNames) if (o.$1 == id) lineKey(o.$2).split(' ')];
    final said = {for (final n in names) ...n};
    return key.split(' ').every((w) => w == 'and' || w == 'with' || kStateWords.contains(w) || said.contains(w));
  }

  LineMatch _strict(String text, LineMatch found) {
    final id = found.ids.firstOrNull;
    final key = lineKey(text);
    if (id == null || !found.sure) return found;
    final listed = learned[key] == id || _plainGeneric.contains(key) || _meant.containsKey(key);
    return listed || _explains(id, key) ? found : LineMatch(found.ids);
  }

  LineMatch _cooked(String text) {
    final key = lineKey(text);
    if (learned.containsKey(key) || _own.containsKey(key)) return _match(text);
    final words = key.split(' ');
    final cut = [
      for (final (i, w) in words.indexed)
        if (i > 0 && (_without.contains(w) || w == 'no' && i + 1 < words.length || w == 'sugar' && i + 1 < words.length && words[i + 1] == 'free')) i,
    ].firstOrNull;
    if (cut != null && !_library.containsKey(key)) {
      final left = words.sublist(0, cut).join(' ');
      final ids = match(left).ids;
      return LineMatch({if (left == 'coffee') ...['d:coffee-milk', 'a:espresso'], ...ids}.where(exists).take(5).toList());
    }
    final back = words.reversed.join(' ');
    if (words.length == 2 && _leading.contains(words.first) && !_library.containsKey(key) && _library.containsKey(back)) {
      return _match(back);
    }
    final plainer = [for (final w in words) if (!_flavours.contains(w) && !(_leading.contains(w) && w == words.first)) w];
    if (plainer.isNotEmpty &&
        plainer.length < words.length &&
        !const {'shake', 'juice', 'ice cream'}.contains(plainer.join(' ')) &&
        !_library.containsKey(key) &&
        !_generic.containsKey(key) &&
        !_meant.containsKey(key) &&
        _found(foldText(text)).isEmpty) {
      final base = match(plainer.join(' '));
      if (base.found) {
        final tea = plainer.length == 1 && plainer.single == 'chai';
        final better = [
          if (tea && words.any(_spicedTea.contains)) 'a:masala-chai',
          if (tea && words.contains('lemon')) 'a:black-tea',
        ];
        return LineMatch({...better, ...base.ids}.where(exists).take(5).toList());
      }
    }
    final state = [
      for (final (i, w) in words.indexed)
        if (kStateWords.contains(w) && !(w == 'fried' && i + 1 < words.length && words[i + 1] == 'rice')) w,
    ];
    final core = [for (final w in words) if (!state.contains(w)) w];
    if (state.isEmpty || _library.containsKey(key)) return _match(text);
    if (core.isEmpty) return const LineMatch([]);
    final turned = [...state, ...core].join(' ');
    if (_library.containsKey(turned)) return _match(turned);
    final plain = match(core.join(' '));
    final wanted = {...core, ...state};
    final better = [
      for (final e in _library.entries)
        if (e.key.split(' ') case final name when name.length == wanted.length && wanted.containsAll(name)) ...e.value,
    ];
    if (better.isNotEmpty) {
      return LineMatch({...better, ...plain.ids}.take(5).toList(), sure: plain.sure);
    }
    if (plain.found) return LineMatch(plain.ids, sure: plain.sure && !state.any(_changing.contains));
    return _match(text);
  }

  static List<List<String>> _namesOf(String id) => _named[id] ??= () {
        final food = FoodLibrary.byId(id);
        final names = food != null
            ? [food.names['en'] ?? '', food.names['hi'] ?? '', ...food.also, food.slug.replaceAll('-', ' ')]
            : [
                for (final d in FoodLibrary.dishes)
                  if ('$kDishPrefix${d.id}' == id) ...[d.names['en'] ?? '', d.names['hi'] ?? ''],
              ];
        return [for (final n in names) lineKey(n).split(' ')];
      }();

  static bool _near(String typed, String word) {
    if (typed == word) return true;
    if (typed.length >= 3 && word.startsWith(typed)) return word.length - typed.length <= 2;
    return typed.length >= 5 &&
        !_words.contains(typed) &&
        !_notTypos.contains(typed) &&
        word.isNotEmpty &&
        typed[0] == word[0] &&
        (typed.length - word.length).abs() <= 1 &&
        oneSlip(typed, word);
  }

  static bool _fits(List<String> typed, List<List<String>> names) {
    final joined = typed.join();
    final all = {for (final n in names) ...n};
    if (names.any((n) => n.join() == joined)) return true;
    final off = [for (final w in typed) if (!all.any((n) => _near(w, n))) w];
    if (off.isEmpty) return true;
    if (off.length > 1 || typed.length < 2) return false;
    final w = off.single;
    return w.length >= 4 &&
        !_notTypos.contains(w) &&
        !_words.contains(w) &&
        typed.where((x) => x != w).every(all.contains) &&
        all.any((n) => n.isNotEmpty && n[0] == w[0] && oneSlip(w, n));
  }

  List<String> _found(String query) {
    final typed = [for (final w in lineKey(query).split(' ')) if (w.isNotEmpty && w != 'and' && w != 'with') w];
    if (typed.isEmpty || _library.isEmpty) return const [];
    final foods = [for (final f in FoodLibrary.search(query, 'en', limit: 30)) if (_fits(typed, _namesOf(f.id))) f.id];
    final dishes = [
      for (final d in FoodLibrary.searchDishes(query, 'en'))
        if (_fits(typed, _namesOf('$kDishPrefix${d.id}'))) '$kDishPrefix${d.id}',
    ];
    return [...foods.take(4), ...dishes.take(2), ...foods.skip(4).take(4)];
  }

  List<LineMatch> matchAll(List<LineItem> items) {
    final first = [for (final i in items) matchItem(i)];
    final beside = {
      for (final (i, m) in first.indexed)
        if (_staples.contains(m.ids.firstOrNull)) items[i].meal,
    };
    return [for (final (i, m) in first.indexed) _vegetable(items[i], m, beside.contains(items[i].meal))];
  }

  LineMatch matchItem(LineItem item) {
    final words = item.text.split(' ');
    var said = [for (final w in words) if (_dryWords.contains(w)) w].isNotEmpty;
    var found = match(item.text);
    if (said) {
      final rest = words.where((w) => !_dryWords.contains(w)).join(' ');
      final without = match(rest);
      final id = without.ids.firstOrNull;
      final dry = _dryForm[id] ?? (_cookedForm.containsKey(id) ? id : null);
      if (dry != null) return LineMatch({dry, ...without.ids}.take(5).toList(), sure: true);
      if (!found.found) found = without;
      said = false;
    }
    if (!found.found && words.any(_plainWords.contains)) {
      final ids = match(words.where((w) => !_plainWords.contains(w)).join(' ')).ids;
      bool veg(String x) => FoodLibrary.byId(x)?.cat == FoodCat.veg;
      return LineMatch([...ids.where(veg), ...ids.where((x) => !veg(x))], sure: true);
    }
    final id = found.ids.firstOrNull;
    final key = item.key;
    if (id == null || learned.containsKey(key) || _own.containsKey(key)) return found;
    final counted = (item.number ?? 0) >= 2 && (item.unit == null || item.unit == LineUnit.piece);
    if (counted && _poured(id) && !(_library[key]?.contains(id) ?? false) && !_meant.containsKey(key)) {
      return LineMatch([for (final other in found.ids) if (!_poured(other)) other]);
    }
    final dry = _dryForm[id] ?? (_cookedForm.containsKey(id) ? id : null);
    if (dry == null || words.any((w) => w == 'cooked' || w == 'boiled' || w == 'steamed')) return found;
    final n = item.number;
    final grams = switch (item.unit) {
      LineUnit.g => n,
      LineUnit.kg => (n ?? 1) * 1000,
      null => n != null && n >= kLineGramsFrom ? n : null,
      _ => null,
    };
    if (grams == null) return found;
    final cooked = _cookedForm[dry]!;
    final order = grams <= kDryUpTo ? [dry, cooked] : [cooked, dry];
    return LineMatch({...order, ...found.ids}.take(5).toList());
  }

  static bool _poured(String id) {
    final food = FoodLibrary.byId(id);
    return food != null && (food.liquid || food.cat == FoodCat.drink || (food.names['en'] ?? '').contains('Powder'));
  }

  bool explains(String id, String words) => _explains(id, lineKey(words)) || _meant.containsKey(lineKey(words)) || _plainGeneric.contains(lineKey(words)) || learned[lineKey(words)] == id;

  LineMatch _vegetable(LineItem item, LineMatch found, bool beside) {
    final words = item.text.split(' ');
    final key = item.key;
    if (learned.containsKey(key) || _own.containsKey(key)) return found;
    final id = found.ids.firstOrNull;
    final food = id == null ? null : FoodLibrary.byId(id);
    if (words.any(_plainWords.contains) || words.contains('salad')) {
      final raw = found.ids.where((x) => FoodLibrary.byId(x)?.cat == FoodCat.veg).firstOrNull;
      return raw == null || !_cookedVeg.containsValue(id) || words.contains('sabzi')
          ? found
          : LineMatch({raw, ...found.ids}.toList(), sure: found.sure);
    }
    if (beside && id == 'a:boiled-potato') {
      return LineMatch({'a:aloo-sabzi', ...found.ids}.take(5).toList());
    }
    if (food == null || food.cat != FoodCat.veg || _eatenPlain.contains(food.slug)) return found;
    final dish = _cookedVeg[food.slug];
    if (dish != null) return LineMatch({dish, ...found.ids}.take(5).toList());
    return beside ? const LineMatch([]) : LineMatch(found.ids);
  }

  LineMatch _match(String text) {
    final key = lineKey(text);
    if (key.isEmpty) return const LineMatch([]);
    final chosen = learned[key];
    final mine = _own[key] ?? const <String>[];
    final exact = [...?_library[key]];
    final usual = [for (final id in _generic[key] ?? const <String>[]) if (exists(id)) id];
    final typed = foldText(text);
    var found = _found(typed);
    final plain = [for (final w in splitWords(typed)) singularWord(w)].join(' ');
    final head = key.split(' ').last;
    final headOnly = found.isEmpty &&
        !_library.containsKey(key) &&
        key != head &&
        const {'khichdi', 'paratha'}.contains(head);
    if (headOnly) return LineMatch(match(head).ids);
    if (found.isEmpty && plain != typed) found = _found(plain);
    if (found.isEmpty && key != plain) found = _found(key);
    if (found.isEmpty && plain.contains('vegetable')) found = _found(plain.replaceAll('vegetable', 'veg'));
    if (exact.length > 1) {
      int rank(String id) {
        final i = found.indexOf(id);
        return i < 0 ? found.length : i;
      }

      exact.sort((a, b) => rank(a).compareTo(rank(b)));
    }
    final asked = key.split(' ');
    final near = [
      for (final x in rankNames(typed, _ownNames, (o) => o.$2))
        if (_fits(asked, [lineKey(x.$2).split(' ')])) x.$1,
    ].take(2).toList();
    var dropped = false;
    final last = splitWords(typed);
    if (found.isEmpty && exact.isEmpty && last.length > 1 && _dishWords.contains(_canon(last.last))) {
      found = _found(last.sublist(0, last.length - 1).join(' '));
      dropped = true;
    }
    if (chosen == null && mine.isEmpty && exact.isEmpty && usual.isEmpty && near.isEmpty && found.isEmpty) {
      final words = splitWords(typed);
      for (var skip = 1; skip < words.length && found.isEmpty && _extra.contains(words[skip - 1]); skip++) {
        found = _found(words.sublist(skip).join(' '));
        dropped = true;
      }
    }
    final meant = [for (final id in _meant[key] ?? const <String>[]) if (exists(id)) id];
    final ids = {
      if (chosen != null && exists(chosen)) chosen,
      ...mine,
      ...meant,
      ...exact,
      ...usual,
      ...near,
      ...found,
    }.take(5).toList();
    final sure = !dropped &&
        (chosen != null && ids.firstOrNull == chosen ||
            mine.isNotEmpty ||
            meant.isNotEmpty ||
            exact.isNotEmpty ||
            usual.isNotEmpty && _plainGeneric.contains(key));
    return LineMatch(ids, sure: sure);
  }
}

class LineAmount {
  const LineAmount.grams(this.count, {this.liquid = false, this.rough = false})
      : kind = null,
        each = 1,
        byWeight = true;

  const LineAmount.count(this.count, {this.kind, this.each = 0, this.liquid = false, this.rough = false}) : byWeight = false;

  final double count;
  final PortionKind? kind;
  final double each;
  final bool byWeight;
  final bool liquid;
  final bool rough;

  double get grams => count * each;

  LineAmount times(double n) => byWeight
      ? LineAmount.grams(n, liquid: liquid)
      : LineAmount.count(n, kind: kind, each: each, liquid: liquid);
}

const _unitGrams = {
  LineUnit.cup: 150.0,
  LineUnit.glass: 250.0,
  LineUnit.bowl: 150.0,
  LineUnit.plate: 225.0,
  LineUnit.spoon: 15.0,
  LineUnit.tsp: 5.0,
  LineUnit.tbsp: 15.0,
  LineUnit.handful: 30.0,
  LineUnit.pinch: 0.5,
  LineUnit.scoop: 30.0,
  LineUnit.slice: 30.0,
};

const _unitKinds = {
  LineUnit.slice: PortionKind.slice,
  LineUnit.cup: PortionKind.cup,
  LineUnit.glass: PortionKind.glass,
  LineUnit.bowl: PortionKind.bowl,
  LineUnit.tsp: PortionKind.tsp,
  LineUnit.tbsp: PortionKind.tbsp,
  LineUnit.handful: PortionKind.handful,
  LineUnit.pinch: PortionKind.pinch,
  LineUnit.scoop: PortionKind.scoop,
};

const _pieces = {
  'almonds': 1.2, 'roasted-almonds': 1.2, 'cashew': 1.5, 'walnuts': 4.0, 'peanuts': 0.6, 'pistachio': 0.7, //
  'roasted-pistachios': 0.7, 'hazelnut': 1.4, 'pecan': 3.0,
};

const _platePieces = {'idli': 3, 'puri': 4, 'pani-puri': 6, 'momos-veg': 6, 'momos-chicken': 6, 'medu-vada': 2, 'samosa': 2, 'dhokla': 4, //
  'aloo-tikki': 2, 'dahi-vada': 2, 'veg-spring-roll': 2, 'fafda': 5, 'sabudana-vada': 3, 'kuttu-puri': 4, 'rasmalai': 2,
};

double _usualGrams(FoodItem f) => switch (f.cat) {
      FoodCat.spice => 2,
      FoodCat.oil || FoodCat.sauce => 10,
      FoodCat.nut => 30,
      FoodCat.grain || FoodCat.legume => 60,
      FoodCat.meat || FoodCat.fish || FoodCat.indian => 150,
      _ when f.liquid => 250,
      _ => 100,
    };

LineAmount foodAmount(FoodItem f, LineItem item, {({double count, bool grams})? usual}) {
  final slug = f.isLibrary ? f.id.substring(kLibraryPrefix.length) : '';
  final one = !f.byWeight
      ? 0.0
      : f.isLibrary
          ? (f.portion == null ? 0.0 : f.portionGrams)
          : (f.serving.trim().isEmpty ? 0.0 : f.grams);
  final kind = f.isLibrary ? f.portion : null;
  LineAmount weight(double g, {bool rough = false}) =>
      LineAmount.grams(g.clamp(0.1, 6000), liquid: f.liquid, rough: rough || item.rough || g > 6000);
  LineAmount counted(double n, {PortionKind? as, double? each, bool rough = false}) => LineAmount.count(n.clamp(0.1, 100),
      kind: as ?? kind, each: each ?? one, liquid: f.liquid, rough: rough || item.rough || n > 100);
  final n = item.number;
  final unit = item.unit;
  final many = (n ?? 1) * item.size;
  switch (unit) {
    case LineUnit.g || LineUnit.ml:
      return f.byWeight ? weight(n == null ? _usualGrams(f) : n * item.size) : counted(1, rough: true);
    case LineUnit.kg || LineUnit.litre:
      return f.byWeight ? weight(many * 1000) : counted(1, rough: true);
    default:
  }
  if (unit == LineUnit.peg && f.byWeight) {
    return weight((n ?? 1) * (item.size > 1 ? 60 : 30), rough: item.size == 1 || !f.liquid);
  }
  if (!f.byWeight) {
    final same = n == null && unit == null && usual != null && !usual.grams;
    return counted(same ? usual.count * item.size : many);
  }
  if (unit == null) {
    if (n == null) {
      if (usual != null) {
        if (usual.grams) {
          final parts = one > 0 ? usual.count / one * 4 : 0.0;
          if (parts >= 1 && (parts - parts.round()).abs() < 0.02) return counted(parts.round() / 4 * item.size);
          return weight(usual.count * item.size);
        }
        if (one > 0) return counted(usual.count * item.size);
      }
      if (one > 0) {
        final start = isSeasoning(f) && kind == PortionKind.tsp ? nextSeasoning(f, 0) : 1.0;
        return counted(start * item.size);
      }
      return weight(_usualGrams(f) * item.size);
    }
    if (n >= kLineGramsFrom) return weight(n * item.size);
    if (one > 0) return counted(many);
    if (_pieces[slug] case final g?) return counted(many, as: PortionKind.unit, each: g);
    return weight(many * _usualGrams(f), rough: true);
  }
  if (unit == LineUnit.packet && kPacketGrams[f.id] != null) return weight(many * kPacketGrams[f.id]!, rough: true);
  if (unit == LineUnit.piece || unit == LineUnit.packet) {
    final packet = unit == LineUnit.packet;
    if (one > 0) return counted(many, rough: packet || (kind != PortionKind.unit && kind != PortionKind.slice && f.isLibrary));
    if (_pieces[slug] case final g?) return counted(many, as: PortionKind.unit, each: g, rough: packet);
    return weight(many * _usualGrams(f), rough: true);
  }
  if (unit == LineUnit.bowl) {
    if (_bowlGrams[f.id] case final g?) return counted(many, as: PortionKind.bowl, each: g);
  }
  if (unit == LineUnit.plate) {
    if (_platePieces[slug] case final pieces? when one > 0) return counted(many * pieces);
    if (kind == PortionKind.bowl) return counted(many * 1.5);
    if (one > 0) return counted(many, rough: true);
    return weight(many * _unitGrams[unit]!, rough: true);
  }
  if (unit == LineUnit.spoon && (kind == PortionKind.tsp || kind == PortionKind.tbsp)) return counted(many);
  final wanted = unit == LineUnit.spoon ? PortionKind.tbsp : _unitKinds[unit]!;
  if (kind == wanted && one > 0) return counted(many);
  return counted(many, as: wanted, each: _unitGrams[unit]);
}

LineAmount dishAmount(double servingGrams, LineItem item, {double? usual}) {
  final n = item.number;
  final many = (n ?? 1) * item.size;
  final grams = switch (item.unit) {
    LineUnit.g || LineUnit.ml => n,
    LineUnit.kg || LineUnit.litre => (n ?? 1) * 1000,
    _ => null,
  };
  if (grams != null) {
    final share = servingGrams <= 0 ? 1.0 : (grams / servingGrams * 4).round().clamp(1, 160) / 4;
    return LineAmount.count(share, rough: item.rough || servingGrams <= 0 || (share * servingGrams - grams).abs() > 1);
  }
  if (n != null && n >= kLineGramsFrom) return LineAmount.count(1, rough: true);
  final taken = n == null && item.unit == null && usual != null ? usual * item.size : many;
  final asServings = const {null, LineUnit.plate, LineUnit.bowl, LineUnit.piece}.contains(item.unit);
  return LineAmount.count(taken.clamp(0.1, 40), rough: item.rough || !asServings || taken > 40);
}
