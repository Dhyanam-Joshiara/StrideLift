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
            Icon(PhosphorIconsBold.listPlus, size: 20, color: gc.accent),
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
            Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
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

class _LineDraft {
  String? text;
  List<_Pick>? rows;
  DateTime? day;

  void clear() {
    text = null;
    rows = null;
    day = null;
  }
}

typedef LineLogged = ({List<(FoodEntry, String)> foods, Map<String, String?> learned});

Future<LineLogged?> _showMealLineSheet(BuildContext context, String text, Meal meal, _LineDraft draft) =>
    _sheet<LineLogged>(context, (_) => _MealLineSheet(text: text, meal: meal, draft: draft), keep: true);

class _Pick {
  _Pick(this.item, this.match, this.meal) {
    target = match.found ? _LineTarget.of(match.ids.first) : null;
    amount = target?.amount(item);
  }

  final LineItem item;
  final LineMatch match;
  Meal meal;
  _LineTarget? target;
  LineAmount? amount;
  bool open = false;
  bool changed = false;

  bool get unsure => target != null && !changed && (!match.sure || (amount?.rough ?? false));

  void use(_LineTarget to) {
    target = to;
    amount = to.amount(item);
    changed = true;
    open = false;
  }

  FoodEntry get entry => target!.entry(amount!, meal);
}

class _MealLineSheet extends StatefulWidget {
  const _MealLineSheet({required this.text, required this.meal, required this.draft});

  final String text;
  final Meal meal;
  final _LineDraft draft;

  @override
  State<_MealLineSheet> createState() => _MealLineSheetState();
}

class _MealLineSheetState extends State<_MealLineSheet> {
  late final LineBook _book = fit.lineBook();
  late final List<_Pick> _rows = () {
    final draft = widget.draft;
    if (draft.text == widget.text && draft.rows != null) return draft.rows!;
    draft.clear();
    final items = _book.parse(widget.text, mealNames: fit.lineMealNames);
    final matches = _book.matchAll(items);
    draft.text = widget.text;
    return draft.rows = [for (final (n, i) in items.indexed) _Pick(i, matches[n], i.meal ?? widget.meal)];
  }();
  late DateTime _day = (widget.draft.text == widget.text ? widget.draft.day : null) ?? fit.nutritionDay;

  List<_Pick> get _ready => [for (final r in _rows) if (r.target != null) r];

  String _dayText(DateTime d) {
    final today = todayDate();
    if (d == today) return t.nutritionToday;
    if (d == shiftDays(today, -1)) return t.nutritionYesterday;
    return t.shortDate(d);
  }

  Future<T?> _choose<T>(String title, List<(String, T)> options) => _sheet<T>(
        context,
        (sheet) => _sheetFrame(sheet, [
          SheetTitle(title),
          const SizedBox(height: 14),
          OptionGroup([
            for (final (label, value) in options) OptionItem(label, onTap: () => Navigator.of(sheet).pop(value)),
          ], scroll: true),
        ]),
      );

  Future<void> _pickDay() async {
    final today = todayDate();
    final v = await _choose<int>(t.mealLineDay, [(t.nutritionToday, 0), (t.nutritionYesterday, -1), (t.mealLinePickDay, 1)]);
    if (v == null || !mounted) return;
    if (v <= 0) return setState(() => widget.draft.day = _day = shiftDays(today, v));
    final floor = shiftDays(today, -90);
    final d = await showDatePicker(
      context: context,
      initialDate: _day.isAfter(today) ? today : _day,
      firstDate: _day.isBefore(floor) ? _day : floor,
      lastDate: today,
    );
    if (d != null && mounted) setState(() => widget.draft.day = _day = dayOf(d));
  }

  Future<void> _pickMeal(Meal from) async {
    final to = await _choose<Meal>(t.mealsOfDay, [for (final s in fit.mealSlots) (mealName(s.meal), s.meal)]);
    if (to == null || !mounted) return;
    setState(() {
      for (final r in _rows) {
        if (r.meal == from) r.meal = to;
      }
    });
  }

  void _setCount(_Pick r, double n) {
    if (n <= 0) return;
    setState(() => r.amount = r.amount!.times(n));
  }

  void _step(_Pick r, double by) {
    HapticFeedback.selectionClick();
    final a = r.amount!;
    if (a.byWeight) {
      final step = a.count + by < 10.5 ? 1.0 : (a.count + by < 50.5 ? 5.0 : (a.count + by < 300.5 ? 10.0 : 50.0));
      _setCount(r, math.max(1.0, ((a.count + by * step) / step).round() * step));
      return;
    }
    final fine = r.target!.food != null && inQuarters(r.target!.food!) && a.count + by * 0.25 < 1.1;
    _setCount(r, math.min(100.0, steppedPortion(a.count, by, grain: fine ? 0.25 : 0.5)));
  }

  Future<void> _type(_Pick r) async {
    final v = await askNumber(context, title: r.target!.name, initial: fmt(r.amount!.count), decimal: true);
    if (v != null && mounted) _setCount(r, math.min(v, r.amount!.byWeight ? 6000 : 100));
  }

  Future<void> _search(_Pick r) async {
    final to = await _sheet<_LineTarget>(context, (_) => _LineSearch(words: r.item.text), keep: true);
    if (to != null && mounted) setState(() => r.use(to));
  }

  Future<void> _create(_Pick r) async {
    final f = await showFoodEditor(context, name: r.item.text);
    final to = f == null ? null : _LineTarget.of(f.id);
    if (to != null && mounted) setState(() => r.use(to));
  }

  Future<void> _log() async {
    final ready = _ready;
    if (ready.isEmpty) return;
    for (final r in ready) {
      final e = r.entry;
      if (!await _sureAmount(context, grams: e.totalGrams, liquid: e.liquid, kcal: e.total.kcal) || !mounted) return;
    }
    final learned = <String, String?>{};
    for (final r in ready) {
      if (!r.changed) continue;
      learned.putIfAbsent(r.item.key, () => fit.lineChoices[r.item.key]);
      fit.learnLineChoice(r.item.key, r.target!.id);
    }
    HapticFeedback.lightImpact();
    final added = fit.logLine([for (final r in ready) r.entry], _day);
    widget.draft.clear();
    Navigator.of(context)
        .pop((foods: [for (final (i, r) in ready.indexed) (added[i], _lineCount(r.target!, r.amount!))], learned: learned));
  }

  Widget _chip(GymColors gc, String label, IconData icon, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          scale: 0.96,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 16, color: gc.textSecondary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13.5, weight: FontWeight.w800, color: gc.text)),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIconsBold.caretDown, size: 12, color: gc.textTertiary),
            ]),
          ),
        ),
      );

  Widget _picture(GymColors gc, _LineTarget target, double size) => SizedBox(
        width: size,
        height: size,
        child: target.food != null
            ? FoodSticker(photo: target.food!.photo, name: target.name, size: size, tilt: false, shadow: false)
            : FoodPlate(items: _plateOf(target.dish!.items), size: size, photo: target.dish!.photo),
      );

  Widget _small(String label, VoidCallback onTap) => LinkButton(label, onTap: onTap);

  Widget _others(GymColors gc, _Pick r) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final other in [
          for (final id in r.match.ids)
            if (id != r.target?.id) ?_LineTarget.of(id),
        ].take(3))
          Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => r.use(other));
              },
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  _picture(gc, other, 32),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(other.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
                  ),
                ]),
              ),
            ),
          ),
        Wrap(spacing: 8, children: [
          _small(t.mealLineSearch, () => _search(r)),
          _small(t.newFood, () => _create(r)),
        ]),
      ]);

  Widget _remove(GymColors gc, _Pick r, String name) => Semantics(
        button: true,
        label: t.foodRemoveAdded(name),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => _rows.remove(r));
          },
          child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 15, color: gc.textTertiary)),
        ),
      );

  Widget _card(GymColors gc, _Pick r) {
    final target = r.target;
    if (target == null) {
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 8),
        decoration: BoxDecoration(
          color: gc.bgRaised2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: gc.warn.withValues(alpha: 0.5)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(
              child: Text(t.mealLineNotFound(r.item.text),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
            ),
            _remove(gc, r, r.item.text),
          ]),
          Wrap(spacing: 8, children: [
            _small(t.mealLineSearch, () => _search(r)),
            _small(t.newFood, () => _create(r)),
          ]),
        ]),
      );
    }
    final e = r.entry;
    final tight = MediaQuery.sizeOf(context).width / MediaQuery.textScalerOf(context).scale(1) < 230;
    final change = _small(t.mealLineChange, () => setState(() => r.open = !r.open));
    final amount = _lineCount(target, r.amount!);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(10, 6, 6, 8),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          _picture(gc, target, 42),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(target.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text, height: 1.2)),
              if (fit.showEnergy)
                Text(fit.energyOfMacros(e.total),
                    style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
              if (r.unsure)
                Text(t.mealLineUnsure, style: AppTheme.f(12, weight: FontWeight.w800, color: gc.warn)),
            ]),
          ),
          _remove(gc, r, target.name),
        ]),
        const SizedBox(height: 4),
        Row(children: [
          RoundAction(
            label: t.decrease,
            size: 44,
            bg: gc.bg,
            onTap: () => _step(r, -1),
            child: Icon(PhosphorIconsBold.minus, size: 15, color: gc.text),
          ),
          Expanded(
            child: Semantics(
              button: true,
              hint: t.typeNumber,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _type(r),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(amount, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                  ),
                ),
              ),
            ),
          ),
          RoundAction(
            label: t.increase,
            size: 44,
            bg: gc.bg,
            onTap: () => _step(r, 1),
            child: Icon(PhosphorIconsBold.plus, size: 15, color: gc.text),
          ),
          if (!tight) ...[const SizedBox(width: 2), change],
        ]),
        if (tight) Align(alignment: AlignmentDirectional.centerStart, child: change),
        if (r.open) _others(gc, r),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ready = _ready;
    final total = ready.fold(Macros.zero, (s, r) => s + r.entry.total);
    final missing = _rows.length - ready.length;
    final meals = <Meal>{for (final r in _rows) r.meal};
    final sum = [
      if (fit.showEnergy) fit.energyOfFoods([for (final r in ready) r.entry]),
      t.mealLineProtein(fit.gramsOf(total, 'p')),
    ].join(' · ');
    return _sheetFrame(
      context,
      heightFactor: 0.92,
      footer: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (missing > 0 && ready.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(t.mealLineLeftOut(missing),
                textAlign: TextAlign.center, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.warn, height: 1.3)),
          ),
        if (ready.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(sum,
                textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
          ),
        if (ready.isNotEmpty) PrimaryButton(label: t.mealLineLog(ready.length), onTap: _log),
      ]),
      [
        SheetTitle(t.mealLineTitle, subtitle: t.mealLineSubtitle),
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: _chip(gc, _dayText(_day), PhosphorIconsBold.calendarBlank, _pickDay),
        ),
        for (final m in meals) ...[
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: _chip(gc, mealName(m), _mealIcon(m), () => _pickMeal(m)),
          ),
          const SizedBox(height: 8),
          for (final r in _rows)
            if (r.meal == m) KeyedSubtree(key: ObjectKey(r), child: _card(gc, r)),
        ],
        if (_rows.isEmpty)
          Text(t.mealLineEmpty,
              textAlign: TextAlign.center, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
      ],
    );
  }
}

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
          leading: x.food != null
              ? FoodSticker(photo: x.food!.photo, name: x.name, size: 38, tilt: false, shadow: false)
              : FoodPlate(items: _plateOf(x.dish!.items), size: 38, photo: x.dish!.photo),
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
      GhostButton(label: t.newFood, icon: PhosphorIconsBold.plus, onTap: _new),
    ]);
  }
}
