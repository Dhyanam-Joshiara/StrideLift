part of '../nutrition_screen.dart';

typedef _Line = ({List<LineItem> items, List<LineMatch> matches});

final _couldBeList = RegExp(r'[\d½¼¾,+&]|\S\s+\S');

class _LineFinder {
  LineBook? _book;
  Object? _from;
  String? _text;
  _Line? _found;

  _Line? read(String text, {bool nothing = false}) {
    if (!FoodLibrary.ready || !_couldBeList.hasMatch(text)) return null;
    final from = Object.hash(
        fit.foods.length, fit.packs.length, fit.recipes.length, fit.lineChoices.length, FoodLibrary.foods.length, nothing);
    if (from != _from) {
      _from = from;
      _book = fit.lineBook();
      _text = null;
    }
    if (text == _text) return _found;
    _text = text;
    final book = _book!;
    final items = book.parse(text, mealNames: fit.lineMealNames);
    final several = items.length > 1 || items.length == 1 && (items.single.hasAmount || items.single.meal != null);
    if (items.isEmpty || !several && !nothing) return _found = null;
    final matches = book.matchAll(items);
    final shown = matches.any((m) => m.found) || items.length > 1 || items.single.hasAmount;
    return _found = shown ? (items: items, matches: matches) : null;
  }
}

class _LineTarget {
  const _LineTarget(this.id, {this.food, this.dish});

  final String id;
  final FoodItem? food;
  final Recipe? dish;

  String get name => food?.name ?? dish!.name;

  static _LineTarget? of(String id) {
    final food = fit.foodById(id);
    if (food != null) return _LineTarget(id, food: food);
    final own = fit.activeRecipes.where((r) => r.id == id).firstOrNull;
    if (own != null) return _LineTarget(id, dish: own);
    final ready = FoodLibrary.dishes.where((d) => '$kDishPrefix${d.id}' == id).firstOrNull;
    return ready == null ? null : _LineTarget(id, dish: fit.dishRecipe(ready));
  }

  LineAmount amount(LineItem item) {
    final usual = fit.usualAmount(id);
    final f = food;
    if (f != null) return foodAmount(f, item, usual: usual);
    final r = dish!;
    final grams = r.items.fold(0.0, (s, e) => s + e.totalGrams) / r.servings;
    return dishAmount(grams, item, usual: usual == null || usual.grams ? null : usual.count);
  }

  FoodEntry entry(LineAmount a, Meal meal) {
    final f = food;
    if (f == null) return fit.dishEntry(dish!, servings: a.count, meal: meal);
    return fit.entryFor(f, servings: f.byWeight ? a.grams / f.grams : a.count, meal: meal);
  }
}

String _lineCount(_LineTarget target, LineAmount a) {
  if (a.byWeight) return _amount(a.count, a.liquid);
  if (a.kind != null) {
    if (a.kind == PortionKind.tsp && (a.count - kPinchShare).abs() < 0.01) return portionName(PortionKind.pinch);
    return portionCount(a.kind!, a.count);
  }
  if (target.dish != null) return fit.dishServings(a.count);
  final serving = target.food?.serving.trim() ?? '';
  return '${decimalText(fmt(a.count))} × ${serving.isEmpty ? t.servingsUnit : serving}';
}

String _lineShort(LineItem item, LineMatch match) {
  final target = match.found ? _LineTarget.of(match.ids.first) : null;
  if (target == null) return item.text;
  if (!item.hasAmount) return target.name;
  final a = target.amount(item);
  final plain = !a.byWeight && (a.kind == null || a.kind == PortionKind.unit);
  return '${plain ? quarterText(a.count) : _lineCount(target, a)} ${target.name}';
}

class _LineRow extends StatelessWidget {
  const _LineRow({required this.line, required this.onTap});

  final _Line line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final foods = [for (var i = 0; i < line.items.length; i++) _lineShort(line.items[i], line.matches[i])].join(', ');
    return Semantics(
      button: true,
      child: Pressable(
        onTap: onTap,
        scale: 0.98,
        child: Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.fromLTRB(14, 10, 12, 10),
          decoration: BoxDecoration(
            color: gc.accentSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: gc.accent.withValues(alpha: 0.5)),
          ),
          child: Row(children: [
            Icon(PhosphorIconsBold.listChecks, size: 20, color: gc.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(line.items.length > 1 ? t.mealLineAddAll(foods) : t.mealLineAdd(foods),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text, height: 1.3)),
                const SizedBox(height: 2),
                Text(t.mealLineRowHint, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 8),
            Icon(PhosphorIconsBold.arrowDown, size: 15, color: gc.accent),
          ]),
        ),
      ),
    );
  }
}

class _LineOffer extends StatelessWidget {
  const _LineOffer({required this.onTap});

  final ValueChanged<String> onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap(t.mealLineExample);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: Text(t.mealLineHint(t.mealLineExample),
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.35)),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _targetPicture(_LineTarget target, double size) => target.food != null
    ? FoodSticker(photo: target.food!.photo, name: target.name, size: size, tilt: false, shadow: false)
    : FoodPlate(items: _plateOf(target.dish!.items), size: size, photo: target.dish!.photo);

class _LineSearch extends StatefulWidget {
  const _LineSearch({required this.words});

  final String words;

  @override
  State<_LineSearch> createState() => _LineSearchState();
}

class _LineSearchState extends State<_LineSearch> {
  late final _query = TextEditingController(text: widget.words);

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  Future<void> _new() async {
    final f = await showFoodEditor(context, name: _query.text.trim());
    final to = f == null ? null : _LineTarget.of(f.id);
    if (to != null && mounted) Navigator.of(context).pop(to);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final q = _query.text.trim();
    final ids = q.isEmpty
        ? const <String>[]
        : <String>{
            for (final f in fit.searchFoods(q).take(6)) f.id,
            for (final r in fit.searchRecipes(q).take(4)) r.id,
            for (final f in FoodLibrary.search(q, appLanguage, limit: 12)) f.id,
            for (final r in fit.searchDishes(q).take(6)) r.id,
          }.toList();
    final found = [for (final id in ids) ?_LineTarget.of(id)];
    return _sheetFrame(context, heightFactor: 0.88, [
      SheetTitle(t.mealLineSearch),
      const SizedBox(height: 14),
      _SearchInput(
        controller: _query,
        focus: null,
        hint: t.searchFoodsHint,
        onChanged: (_) => setState(() {}),
      ),
      const SizedBox(height: 12),
      for (final x in found)
        _FoodRow(
          leading: _targetPicture(x, 38),
          title: x.name,
          detail: x.food != null
              ? [if (fit.showEnergy) fit.energyOfMacros(x.food!.macros), if (x.food!.byWeight) '${fmt(x.food!.grams)} ${_unitOf(x.food!.liquid)}']
                  .join(' · ')
              : _dishDetail(x.dish!),
          onTap: () => Navigator.of(context).pop(x),
        ),
      if (q.isNotEmpty && found.isEmpty)
        Text(t.searchFoodsNone(q),
            textAlign: TextAlign.center, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
      const SizedBox(height: 12),
      GhostButton(label: t.newFood, icon: PhosphorIconsRegular.carrot, onTap: _new),
    ]);
  }
}
