import 'dart:math' as math;

import 'nutrition.dart';

enum PackRead { found, noNumbers, unknown, damaged }

typedef PackAnswer = ({PackRead read, FoodItem? food});

const kServingUnit = '#serving';
const kSingleUnit = '#single';
const kPackUnit = '#pack';

const kKjPerKcal = 4.184;
const kSaltToSodium = 400.0;

const kPackNumbers = ['k', 'p', 'c', 'f'];
const kPackDetails = ['fi', 'su', 'na', 'sa'];

const _pieces = {
  'biscuit': 'biscuits',
  'cookie': 'cookies',
  'cracker': 'crackers',
  'slice': 'slices',
  'piece': 'pieces',
  'bar': 'bars',
  'square': 'squares',
  'cube': 'cubes',
  'scoop': 'scoops',
  'sachet': 'sachets',
  'packet': 'packets',
  'pouch': 'pouches',
  'bottle': 'bottles',
  'can': 'cans',
  'cup': 'cups',
  'glass': 'glasses',
  'bowl': 'bowls',
  'spoon': 'spoons',
  'roti': 'rotis',
  'chapati': 'chapatis',
  'paratha': 'parathas',
  'idli': 'idlis',
  'papad': 'papads',
  'samosa': 'samosas',
  'momo': 'momos',
  'rusk': 'rusks',
  'toast': 'toasts',
  'bun': 'buns',
  'roll': 'rolls',
  'wrap': 'wraps',
  'tortilla': 'tortillas',
  'muffin': 'muffins',
  'waffle': 'waffles',
  'egg': 'eggs',
  'sausage': 'sausages',
  'nugget': 'nuggets',
  'candy': 'candies',
  'toffee': 'toffees',
  'chocolate': 'chocolates',
  'tablet': 'tablets',
  'date': 'dates',
  'almond': 'almonds',
};

String? pieceOf(String word) {
  final w = word.toLowerCase();
  if (_pieces.containsKey(w)) return w;
  for (final e in _pieces.entries) {
    if (e.value == w) return e.key;
  }
  return null;
}

String? piecesOf(String piece, double n) {
  final many = _pieces[piece];
  return many == null ? null : (n > 1 ? many : piece);
}

String servingText(String serving, double n) {
  final text = serving.trim();
  final many = n == n.roundToDouble() ? '${n.round()}' : '$n';
  final only = _weight.firstMatch(text);
  if (only != null && only.start == 0 && only.end == text.length) {
    final value = _number(only.group(1))! * n;
    return '${value == value.roundToDouble() ? value.round() : (value * 10).round() / 10} ${only.group(2)}';
  }
  final m = RegExp(r'^(\d{1,3})\s+([A-Za-z]+)$').firstMatch(text);
  final piece = pieceOf(m?.group(2) ?? text);
  if (piece != null) {
    final count = n * (m == null ? 1 : int.parse(m.group(1)!));
    return '${count == count.roundToDouble() ? count.round() : count} ${piecesOf(piece, count)}';
  }
  if (n != 1) return '$many × $text';
  return RegExp(r'[\d\u00bc\u00bd\u00be]').hasMatch(text) ? text : '1 $text';
}

double? _number(Object? v) {
  final n = v is num ? v.toDouble() : (v is String ? double.tryParse(v.trim().replaceAll(',', '.')) : null);
  return n == null || !n.isFinite || n < 0 ? null : n;
}

String _text(Object? v) => v is String ? v.replaceAll(RegExp(r'\s+'), ' ').trim() : '';

typedef PackAmount = ({double value, bool liquid});

final _weight = RegExp(
    r'(\d+(?:[.,]\d+)?)\s*(kg|grams?|gms?|g|millilit(?:er|re)s?|ml|cl|dl|lit(?:er|re)s?|l)\b',
    caseSensitive: false);

PackAmount? amountIn(String text) {
  final m = _weight.firstMatch(text);
  final n = m == null ? null : _number(m.group(1));
  if (n == null || n <= 0) return null;
  final unit = m!.group(2)!.toLowerCase();
  return switch (unit) {
    'kg' => (value: n * 1000, liquid: false),
    'cl' => (value: n * 10, liquid: true),
    'dl' => (value: n * 100, liquid: true),
    _ when unit.startsWith('l') => (value: n * 1000, liquid: true),
    _ when unit.startsWith('m') => (value: n, liquid: true),
    _ => (value: n, liquid: false),
  };
}

PackAmount? _amount(Object? value, Object? unit, String text) {
  final n = _number(value);
  final typed = amountIn(text);
  if (n == null || n <= 0) return typed;
  final u = _text(unit).toLowerCase();
  if (u != 'g' && u != 'ml') return typed == null ? (value: n, liquid: false) : (value: n, liquid: typed.liquid);
  return (value: n, liquid: u == 'ml');
}

FoodPortion? servingPortion(String text, double grams) {
  if (grams <= 0 || grams > 5000) return null;
  final words = text.replaceAll(RegExp(r'\([^)]*\)'), ' ').replaceAll(_weight, ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  final m = RegExp(r'^(\d{1,3})\s+([A-Za-z]+)$').firstMatch(words);
  final count = m == null ? 0 : int.parse(m.group(1)!);
  final piece = m == null ? pieceOf(words) : pieceOf(m.group(2)!);
  if (piece != null && (m == null || count > 0)) return FoodPortion(piece, grams / math.max(1, count));
  final plain = words.length >= 3 && words.length <= 28 && RegExp(r'^[A-Za-z0-9 ]*[A-Za-z][A-Za-z0-9 -]*$').hasMatch(words);
  return FoodPortion(plain ? words : kServingUnit, grams);
}

double? _singleOf(String quantity) {
  final m = RegExp(r'(\d{1,2})\s*(?:x|\u00d7|\*)\s*(?=\d)', caseSensitive: false).firstMatch(quantity);
  if (m == null || int.parse(m.group(1)!) < 2) return null;
  return amountIn(quantity.substring(m.end))?.value;
}

List<FoodPortion> _portions(FoodPortion? serving, double? single, double pack, bool liquid) {
  final small = liquid ? 1000 : 600;
  final all = [
    ?serving,
    if (single != null && single > 0 && single <= small) FoodPortion(kSingleUnit, single),
    if (pack > 0 && pack <= small) FoodPortion(kPackUnit, pack),
  ];
  return [
    for (final (i, p) in all.indexed)
      if (!all.take(i).any((q) => (q.grams - p.grams).abs() < 0.5)) p,
  ];
}

bool numbersLookOdd(Macros per100, {double alcohol = 0, double polyols = 0, bool weighed = true}) {
  final m = per100, missing = per100.missing;
  final p = m.protein, c = m.carbs, f = m.fat;
  if (weighed) {
    if ([p, c, f, m.fiber, m.sugar, m.sat].any((v) => v > 100.5)) return true;
    if (p + c + f > 106 || m.kcal > 930 || m.sodium > 40500) return true;
  }
  if (!missing.contains('c') && m.sugar > c + 1.5) return true;
  if (!missing.contains('f') && m.sat > f + 1) return true;
  if (missing.contains('k')) return false;
  final spirit = alcohol * 5.5;
  final low = 4 * p + 4 * c + 9 * f + spirit - 4 * math.min(m.fiber, c) - 2.4 * math.min(polyols, c);
  final high = 4 * p + 4 * c + 9 * f + spirit + 2 * m.fiber;
  final slack = math.max(30, high * 0.2);
  if (m.kcal < low - slack) return true;
  final whole = !missing.contains('p') && !missing.contains('c') && !missing.contains('f');
  return whole && m.kcal > high + slack;
}

String _named(Map<String, dynamic> p) {
  for (final k in const ['product_name_en', 'product_name', 'generic_name_en', 'generic_name']) {
    final v = _text(p[k]);
    if (v.isNotEmpty) return v.length > 80 ? v.substring(0, 80).trim() : v;
  }
  return '';
}

String packName(Map<String, dynamic> p) {
  final name = _named(p);
  final brands = p['brands'];
  final brand = _text(brands is List ? (brands.isEmpty ? '' : brands.first) : brands).split(',').first.trim();
  if (name.isEmpty) return brand;
  final plain = RegExp(r'[^a-z0-9]');
  final known = name.toLowerCase().replaceAll(plain, '').contains(brand.toLowerCase().replaceAll(plain, ''));
  return brand.isEmpty || known ? name : '$name, $brand';
}

PackAnswer readPack(Object? json, String code) {
  if (json is! Map) return (read: PackRead.damaged, food: null);
  final status = json['status'];
  final product = json['product'];
  if (product is! Map || product.isEmpty) {
    final gone = status == 0 || status == '0' || status == 'failure';
    return (read: gone ? PackRead.unknown : PackRead.damaged, food: null);
  }
  final p = product.cast<String, dynamic>();
  final raw = p['nutriments'];
  final n = raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};
  final servingText = _text(p['serving_size']);
  final quantity = _text(p['quantity']);
  final serving = _amount(p['serving_quantity'], p['serving_quantity_unit'], servingText);
  final pack = _amount(p['product_quantity'], p['product_quantity_unit'], quantity);
  final tags = p['categories_tags'];
  final drink = tags is List && tags.contains('en:beverages');
  final liquid = pack?.liquid ?? serving?.liquid ?? drink;

  Map<String, double> values(String end) {
    double? of(String key) => _number(n['$key$end']);
    final kcal = of('energy-kcal'), kj = of('energy-kj') ?? of('energy');
    final salt = of('salt'), sodium = of('sodium');
    return {
      'k': ?(kcal != null && (kcal > 0 || (kj ?? 0) <= 0) ? kcal : (kj == null ? null : kj / kKjPerKcal)),
      'p': ?of('proteins'),
      'c': ?(of('carbohydrates') ?? of('carbohydrates-total')),
      'f': ?of('fat'),
      'fi': ?of('fiber'),
      'su': ?of('sugars'),
      'na': ?(sodium != null ? sodium * 1000 : (salt == null ? null : salt * kSaltToSodium)),
      'sa': ?of('saturated-fat'),
      'tf': ?of('trans-fat'),
      'mu': ?of('monounsaturated-fat'),
      'po': ?of('polyunsaturated-fat'),
      'ch': ?of('cholesterol')?.milli,
      'fe': ?of('iron')?.milli,
      'ka': ?of('potassium')?.milli,
      'al': ?of('alcohol'),
      'pl': ?of('polyols'),
    };
  }

  bool useful(Map<String, double> v) => kPackNumbers.any(v.containsKey);
  var v = values('_100g');
  var base = 100.0;
  final sameKind = serving != null && serving.liquid == liquid;
  if (!useful(v)) {
    final each = values('_serving');
    if (useful(each) && sameKind) {
      v = each.map((k, x) => MapEntry(k, k == 'al' ? x : x * 100 / serving.value));
    } else if (useful(each)) {
      v = each;
      base = 0;
    }
  }
  final missing = {for (final k in [...kPackNumbers, ...kPackDetails]) if (!v.containsKey(k)) k};
  final macros = Macros.fromJson({for (final e in v.entries) e.key: (e.value * 100).round() / 100, 'mi': missing.toList()});
  final portion = sameKind ? servingPortion(servingText, serving.value) : null;
  final food = FoodItem(
    id: '$kPackPrefix$code',
    code: code,
    name: packName(p),
    grams: base,
    liquid: base > 0 && liquid,
    serving: base > 0 ? '' : (servingText.length > 28 ? '' : servingText),
    macros: macros,
    odd: numbersLookOdd(macros, alcohol: v['al'] ?? 0, polyols: v['pl'] ?? 0, weighed: base > 0),
    portions: base <= 0
        ? const []
        : _portions(portion, _singleOf(quantity), pack != null && pack.liquid == liquid ? pack.value : 0, liquid),
  );
  return (read: useful(v) ? PackRead.found : PackRead.noNumbers, food: food);
}

extension on double {
  double get milli => this * 1000;
}

class WaitingCode {
  const WaitingCode(this.code, {this.why = '', this.at});

  static const unknownWhy = 'unknown';

  final String code;
  final String why;
  final DateTime? at;

  bool get unknown => why == unknownWhy;

  Map<String, dynamic> toJson() => {'id': code, if (why.isNotEmpty) 'y': why, 'at': ?at?.toIso8601String()};

  static WaitingCode? fromJson(Map<String, dynamic> j) {
    final code = j['id'];
    if (code is! String || !RegExp(r'^\d{8,14}$').hasMatch(code)) return null;
    return WaitingCode(code,
        why: j['y'] is String ? j['y'] as String : (j['u'] == true ? unknownWhy : ''), at: DateTime.tryParse('${j['at']}'));
  }
}
