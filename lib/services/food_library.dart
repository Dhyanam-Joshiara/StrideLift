import 'package:flutter/services.dart';

import '../language_config.dart';
import '../models/energy_plan.dart' show EatStyle;
import '../models/nutrition.dart';
import 'near_words.dart';

const kUncookedEnd = ', uncooked';

class LibraryFood {
  const LibraryFood({
    required this.id,
    required this.names,
    required this.per100,
    this.liquid = false,
    this.portion,
    this.portionGrams = 0,
    this.cat,
    this.approx = false,
    this.cookedYield = 0,
    this.also = const [],
  });

  final String id;
  final Map<String, String> names;
  final Macros per100;
  final bool liquid;
  final PortionKind? portion;
  final double portionGrams;
  final FoodCat? cat;
  final bool approx;
  final double cookedYield;
  final List<String> also;

  String get slug => id.substring(kLibraryPrefix.length);

  String get asset => 'assets/food/$slug.webp';

  String nameFor(String lang) => names[lang] ?? names[lang.split('_').first] ?? names['en'] ?? '';

  bool get uncooked => (names['en'] ?? '').endsWith(kUncookedEnd);

  String get bareName {
    final name = names['en'] ?? '';
    return uncooked ? name.substring(0, name.length - kUncookedEnd.length) : name;
  }

  FoodItem item(String lang) => FoodItem(
        id: id,
        name: nameFor(lang),
        photo: 'asset:$asset',
        grams: 100,
        liquid: liquid,
        portion: portion,
        portionGrams: portionGrams,
        macros: per100,
        cookedYield: cookedYield,
        approx: approx,
        cat: cat,
      );
}

class ReadyDish {
  const ReadyDish({required this.id, required this.names, required this.items});

  final String id;
  final Map<String, String> names;
  final List<(String slug, double grams, bool cooked)> items;

  String nameFor(String lang) => names[lang] ?? names[lang.split('_').first] ?? names['en'] ?? '';
}

String foldText(String s) {
  const from = 'áàâäãåąéèêëęíìîïıóòôöõőøúùûüűñńçćčłśşšźżžğýÿёيكةأإآ';
  const to = 'aaaaaaaeeeeeiiiiiooooooouuuuunnccclssszzzgyyеیکهااا';
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    final c = String.fromCharCode(r);
    final i = from.indexOf(c);
    b.write(i < 0 ? c : to[i]);
  }
  return b.toString();
}

class FoodLibrary {
  FoodLibrary._();

  static final List<LibraryFood> foods = [];
  static final List<ReadyDish> dishes = [];
  static final Map<String, LibraryFood> _byId = {};
  static final Map<String, List<_Entry>> _index = {};
  static final Map<String, List<_Entry>> _dishIndex = {};
  static List<_Entry>? _otherNames;
  static List<_Entry>? _otherDishNames;
  static Future<void>? _loading;

  static bool get ready => foods.isNotEmpty;

  static Future<void> load() => _loading ??= Future.wait([
        rootBundle.loadString('assets/data/foods.tsv').then(parse),
        rootBundle.loadString('assets/data/dishes.tsv').then(parseDishes),
      ]);

  static void parseDishes(String tsv) {
    final lines = tsv.split('\n').where((l) => l.trim().isNotEmpty).toList();
    dishes.clear();
    _dishIndex.clear();
    _otherDishNames = null;
    if (lines.isEmpty) return;
    final head = lines.first.split('\t');
    final items = head.indexOf('items');
    if (items < 0) return;
    for (final line in lines.skip(1)) {
      final c = line.split('\t');
      if (c.length <= items) continue;
      dishes.add(ReadyDish(
        id: c[0],
        names: {
          for (var i = 1; i < items; i++)
            if (c[i].isNotEmpty) head[i]: c[i],
        },
        items: [
          for (final part in c[items].split(' '))
            if (part.split(':') case [final slug, final amount] when slug.isNotEmpty)
              (slug, double.tryParse(amount.replaceAll('c', '')) ?? 0, amount.endsWith('c')),
        ],
      ));
    }
  }

  static List<ReadyDish> searchDishes(String query, String lang) {
    final q = foldText(query.trim());
    if (q.isEmpty) return [...dishes];
    final entries = _dishIndex[lang] ??= [for (final d in dishes) _Entry.of(d.names, lang)];
    final others = englishOnly ? _otherDishNames ??= [for (final d in dishes) _Entry.others(d.names)] : null;
    return [for (final i in _ranked(q, entries, (_) => true, others: others)) dishes[i]];
  }

  static void parse(String tsv) {
    final lines = tsv.split('\n').where((l) => l.trim().isNotEmpty).toList();
    if (lines.isEmpty) return;
    _index.clear();
    _otherNames = null;
    final head = lines.first.split('\t');
    int col(String k) => head.indexOf(k);
    final langs = {for (final h in head.skip(1).takeWhile((h) => h != 'k')) h: col(h)};
    String cell(List<String> c, String k) {
      final i = col(k);
      return i < 0 || i >= c.length ? '' : c[i];
    }

    double n(List<String> c, String k) => double.tryParse(cell(c, k)) ?? 0;

    final kinds = PortionKind.values.asNameMap();
    final cats = FoodCat.values.asNameMap();
    foods.clear();
    _byId.clear();
    for (final line in lines.skip(1)) {
      final c = line.split('\t');
      if (c.length < 13) continue;
      final aaText = cell(c, 'aa');
      final amino =
          aaText.isEmpty ? const <double>[] : [for (final v in aaText.split(',')) double.tryParse(v) ?? 0];
      final hasAmino = amino.length == Amino.values.length;
      final f = LibraryFood(
        id: c[0],
        names: {
          for (final e in langs.entries)
            if (c[e.value].isNotEmpty) e.key: c[e.value],
        },
        per100: Macros(
          kcal: n(c, 'k'),
          protein: n(c, 'p'),
          carbs: n(c, 'c'),
          fat: n(c, 'f'),
          fiber: n(c, 'fi'),
          sugar: n(c, 'su'),
          sodium: n(c, 'na'),
          animal: n(c, 'an'),
          sat: n(c, 'sa'),
          mono: n(c, 'mu'),
          poly: n(c, 'po'),
          aminoProtein: hasAmino ? n(c, 'p') : 0,
          amino: hasAmino ? amino : const [],
        ),
        liquid: cell(c, 'ml').isNotEmpty,
        portion: kinds[cell(c, 'kind')],
        portionGrams: n(c, 'g'),
        cat: cats[cell(c, 'cat')],
        approx: cell(c, 'ax').isNotEmpty,
        cookedYield: n(c, 'cy'),
        also: [for (final w in cell(c, 'also').split(',')) if (w.trim().isNotEmpty) w.trim()],
      );
      foods.add(f);
      _byId[f.id] = f;
    }
  }

  static LibraryFood? byId(String id) => _byId[id];

  static List<LibraryFood> inCat(FoodCat cat) => [
        for (final f in foods)
          if (f.cat == cat) f,
      ];

  static List<LibraryFood> search(String query, String lang, {FoodCat? cat, int limit = 60, bool uncookedFirst = false}) {
    final q = foldText(query.trim());
    if (q.isEmpty) {
      if (cat == null) return const [];
      final all = inCat(cat);
      if (uncookedFirst) return all.take(limit).toList();
      return [...all.where((f) => !f.uncooked), ...all.where((f) => f.uncooked)].take(limit).toList();
    }
    final entries = _index[lang] ??= [
      for (final f in foods) _Entry.of(f.names, lang, [if (f.uncooked) f.bareName, ...f.also]),
    ];
    final others = englishOnly ? _otherNames ??= [for (final f in foods) _Entry.others(f.names)] : null;
    var hits = _ranked(q, entries, (i) => cat == null || foods[i].cat == cat,
        others: others,
        shift: (i, score) => foods[i].uncooked
            ? (score < _looseMatch ? _looseMatch : 500) * (uncookedFirst ? -1 : 1)
            : foods[i].cat == FoodCat.indian && score >= 1000 && score < _looseMatch
                ? 600 - score + score % 1000 + score ~/ 1000 * 100
                : 0);
    final dishEnd = hits.lastIndexWhere((i) => foods[i].cat == FoodCat.indian);
    if (cat == null && dishEnd > 0) {
      bool later(int i) => foods[i].cat == FoodCat.spice && !entries[i].names.contains(q);
      final head = hits.sublist(0, dishEnd + 1);
      hits = [
        ...head.where((i) => !later(i)),
        ...head.where(later),
        ...hits.sublist(dishEnd + 1),
      ];
    }
    return [for (final i in hits.take(limit)) foods[i]];
  }

  static const _looseMatch = 3000;

  static List<int> _ranked(String q, List<_Entry> entries, bool Function(int i) wanted,
      {List<_Entry>? others, int Function(int i, int score)? shift}) {
    final typed = splitWords(q);
    if (typed.isEmpty) return const [];
    final forms = [for (final w in typed) spellingsOf(w)];
    final joined = typed.join();
    List<int> run(bool slips, {List<_Entry>? from, int within = 1 << 30}) {
      final list = from ?? entries;
      final scored = <(int, int)>[];
      for (var i = 0; i < list.length; i++) {
        if (!wanted(i)) continue;
        final score = list[i].score(q, typed, forms, joined, slips);
        if (score != null && score < within) scored.add((score + (shift?.call(i, score) ?? 0), i));
      }
      scored.sort((a, b) => a.$1 != b.$1 ? a.$1.compareTo(b.$1) : a.$2.compareTo(b.$2));
      return [for (final s in scored) s.$2];
    }

    final hits = run(false);
    if (others != null) {
      final more = run(false, from: others, within: hits.isEmpty ? 5000 : 1000);
      if (more.isNotEmpty) return {...hits, ...more}.toList();
    }
    return hits.isEmpty ? run(true) : hits;
  }
}

List<T> rankNames<T>(String query, List<T> all, String Function(T) name) {
  final q = foldText(query.trim());
  if (q.isEmpty) return all;
  final plain = [for (final x in all) if (foldText(name(x)).contains(q)) x];
  if (plain.isNotEmpty) return plain;
  final entries = [for (final x in all) _Entry.of({'en': name(x)}, 'en')];
  return [for (final i in FoodLibrary._ranked(q, entries, (_) => true)) all[i]];
}

class _Entry {
  const _Entry(this.names, this.words, this.length);

  factory _Entry.of(Map<String, String> all, String lang, [List<String> also = const []]) {
    final own = foldText(all[lang] ?? all[lang.split('_').first] ?? all['en'] ?? '');
    final whole = {own, foldText(all['en'] ?? ''), foldText(all['hi'] ?? '')}..remove('');
    final names = {
      ...whole,
      for (final n in whole)
        if (n.contains('('))
          for (final part in n.split(RegExp(r'[()]')))
            if (part.trim().isNotEmpty) part.trim(),
      for (final n in also) foldText(n),
    };
    return _Entry([...names], [for (final n in names) splitWords(n)], own.length);
  }

  factory _Entry.others(Map<String, String> all) {
    final names = {for (final e in all.entries) if (e.key != 'en' && e.key != 'hi') foldText(e.value)}..remove('');
    return _Entry([...names], [for (final n in names) splitWords(n)], foldText(all['en'] ?? '').length);
  }

  final List<String> names;
  final List<List<String>> words;
  final int length;

  int? score(String q, List<String> typed, List<List<String>> forms, String joined, bool slips) {
    int? best;
    for (var n = 0; n < names.length; n++) {
      final name = names[n];
      final own = words[n];
      if (own.isEmpty) continue;
      int? rank;
      var lead = false;
      var all = true;
      var worst = wholeWord;
      for (final (k, options) in forms.indexed) {
        int? near;
        for (final o in options) {
          final v = nearness(o, own, slips: slips);
          if (v != null && (near == null || v < near)) near = v;
          if (k == 0 && own.first == o) lead = true;
          if (near == wholeWord) break;
        }
        if (near == null) {
          all = false;
          break;
        }
        if (near > worst) worst = near;
      }
      if (name == q || (all && lead && own.length == typed.length && worst == wholeWord)) {
        rank = 0;
      } else if (all) {
        rank = switch (worst) {
          wholeWord => lead ? 1 : 2,
          wordStart => name.startsWith(q) ? 3 : 4,
          insideWord => 5,
          _ => 6,
        };
      } else if (joined.length > 4 && own.join().contains(joined)) {
        rank = 2;
      }
      if (rank != null && (best == null || rank < best)) best = rank;
    }
    return best == null ? null : best * 1000 + length;
  }
}

const _plantMilk = {'oat-milk', 'soy-milk', 'almond-milk', 'coconut-milk-beverage'};
const _meatExtra = {
  'chicken-broth', 'beef-broth-bouillon-canned-soup', 'chicken-broth-cube-dry-soup', 'fish-broth', 'jelly', //
  'oyster-sauce', 'worcestershire-sauce', 'caesar-dressing', 'keema', 'prawn-masala',
};
const _eggExtra = {
  'mayonnaise', 'aioli', 'tartar-sauce', 'ranch-dressing', 'thousand-island-dressing', 'caesar-dressing', //
  'milk-snack-cakes', 'muffin', 'waffles', 'crepes', 'panettone', 'brioche', 'fresh-egg-pasta', 'egg-noodle', 'tagliatelle',
};
const _dairyExtra = {
  'honey', 'honey-mustard-sauce', 'white-chocolate', 'chocolate-hazelnut-spread', 'croissant', 'pain-au-chocolat', //
  'roti-ghee', 'naan', 'sooji-halwa', 'besan-ladoo', 'kaju-katli', 'milk-chocolate',
};
const _rootExtra = {
  'onion', 'red-onion', 'spring-onion', 'green-onion', 'shallot', 'leek', 'garlic', 'garlic-powder', 'onion-powder', //
  'potato', 'boiled-potato', 'taro-root', 'sweet-potato', 'frozen-fries', 'carrot', 'beet', 'turnip', 'parsnip', 'breakfast-radish', 'ginger-root',
  'ground-ginger', 'yuca', 'white-mushroom', 'portabella-mushroom', 'shiitake-mushroom', 'oyster-mushroom',
  'fresh-porcini', 'ginger-garlic-paste', 'tandoori-masala', 'honey', 'garlic-naan', 'aloo-paratha', 'aloo-sabzi', 'aloo-gobi', 'aloo-matar', 'batata-vada',
  'vada-pav', 'pav-bhaji', 'samosa', 'onion-pakora', 'masala-dosa', 'commercial-hummus', 'gnocchi', 'kimchi',
};
final _meatName = RegExp(r'(^|-)(chicken|mutton|fish|beef|pork|lamb|ham|bacon|prawn)(-|$)');
final _eggName = RegExp(r'(^|-)egg(-|$)');
const _notAnimal = {'eggplant', 'butter-bean'};

bool suitsStyle(EatStyle style, {String slug = '', FoodCat? cat, double animal = 0}) {
  if (style == EatStyle.anything) return true;
  if (cat == FoodCat.meat || cat == FoodCat.fish || _meatExtra.contains(slug) || _meatName.hasMatch(slug)) return false;
  final egg = cat == FoodCat.egg || _eggExtra.contains(slug) || _eggName.hasMatch(slug);
  if (egg) return style == EatStyle.eggs;
  return switch (style) {
    EatStyle.vegan => _plantMilk.contains(slug) ||
        !(cat == FoodCat.dairy || _dairyExtra.contains(slug) || (animal > 0 && !_notAnimal.contains(slug))),
    EatStyle.jain => !_rootExtra.contains(slug),
    _ => true,
  };
}

extension FoodStyle on FoodItem {
  bool suits(EatStyle style) =>
      suitsStyle(style, slug: isLibrary ? id.substring(kLibraryPrefix.length) : '', cat: cat, animal: isLibrary ? macros.animal : 0);
}

bool dishSuits(ReadyDish dish, EatStyle style) =>
    dish.items.every((i) => FoodLibrary.byId('$kLibraryPrefix${i.$1}')?.item('en').suits(style) ?? true);
