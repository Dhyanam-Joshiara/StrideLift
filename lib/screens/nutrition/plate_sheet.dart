part of '../nutrition_screen.dart';

class _PlateWatch {
  MealPlate? kept;
}

Future<void> showPlateSheet(BuildContext context, Meal meal,
    {List<FoodEntry> foods = const [], FoodItem? food, Recipe? recipe, String code = '', bool edit = false}) async {
  final host = Navigator.of(context).context;
  final watch = _PlateWatch();
  await _sheet<void>(context,
      (_) => _PlateSheet(watch: watch, meal: meal, foods: foods, food: food, recipe: recipe, code: code, edit: edit),
      keep: edit);
  if ((watch.kept?.isEmpty ?? true) || !host.mounted) return;
  showNotchToast(host, t.plateKept, icon: PhosphorIconsRegular.bowlFood, accent: host.gc.accent, sound: false);
}

String _plateAmount(PlateFood f) {
  final e = f.entry, a = f.amount;
  if (e.isDish) return fit.dishServings(a.count);
  if (a.byWeight) return [_amount(a.count, a.liquid), if (e.cooked > 0) t.cookedLabel.toLowerCase()].join(' ');
  if (a.kind != null) {
    if (a.kind == PortionKind.tsp && (a.count - kPinchShare).abs() < 0.01) return portionName(PortionKind.pinch);
    return portionCount(a.kind!, a.count);
  }
  final food = fit.foodById(e.foodId);
  if (food != null && food.portions.isNotEmpty && a.each > 0) {
    final part = food.portions.where((p) => (p.grams - a.each).abs() < 0.001).firstOrNull;
    if (part != null) return packUnitText(part, a.count, liquid: a.liquid);
  }
  final serving = food?.serving.trim() ?? '';
  return serving.isEmpty ? fit.dishServings(a.count) : decimalText(servingText(serving, a.count));
}

String _foodName(FoodEntry e) => e.name.isEmpty ? (fit.showEnergy ? t.plateOnlyCalories : t.quickAdd) : e.name;

enum _NotIn { browse, calories, food, dish, memo, copy, ai }

class _PlateSheet extends StatefulWidget {
  const _PlateSheet({required this.watch, required this.meal, this.foods = const [], this.food, this.recipe, this.code = '', this.edit = false});

  final _PlateWatch watch;
  final Meal meal;
  final List<FoodEntry> foods;
  final FoodItem? food;
  final Recipe? recipe;
  final String code;
  final bool edit;

  @override
  State<_PlateSheet> createState() => _PlateSheetState();
}

class _PlateSheetState extends _FoodFinder<_PlateSheet> {
  final _line = _LineFinder();
  late Meal _meal = widget.meal;
  late DateTime _day = fit.nutritionDay;
  late final List<FoodEntry> _was = widget.edit ? fit.mealFoods(_day, _meal) : const [];
  late MealPlate _plate = widget.edit ? fit.plateFrom(_was, logged: true) : fit.draftOf(_day, _meal) ?? MealPlate();
  bool _touched = false;
  final _unfolded = <PlateBlock, bool>{};
  bool _browse = false;
  bool _all = false;
  bool _numbers = false;
  bool _done = false;

  PlateBlock? _into;

  PlateBlock? get _target => _plate.blocks.contains(_into) ? _into : null;

  @override
  bool get _newBeside => false;

  @override
  bool get _scanBelow => _target == null;

  @override
  String get _searchHint => _target == null || _room < 300 ? super._searchHint : t.plateAddFoodTo(_target!.name);

  @override
  void initState() {
    super.initState();
    final resumed = !widget.edit && !_plate.isEmpty;
    if (!FoodLibrary.ready) {
      FoodLibrary.load().then((_) {
        if (!mounted) return;
        setState(() {
          if (resumed && !_touched && widget.foods.isEmpty) _plate = fit.draftOf(_day, _meal) ?? _plate;
        });
      });
    }
    final food = widget.food, recipe = widget.recipe;
    if (widget.foods.isNotEmpty) {
      _plate = MealPlate([
        ...fit.plateFrom([for (final e in widget.foods) e.copyWith(meal: _meal)]).blocks,
        ..._plate.blocks,
      ]);
    }
    if (food != null) _add(_loose(food), quiet: true);
    if (recipe != null) _add(fit.plateDish(recipe, _meal), quiet: true);
    if (resumed && (food != null || recipe != null || widget.foods.isNotEmpty)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _keep());
    }
    if (widget.code.isNotEmpty) WidgetsBinding.instance.addPostFrameCallback((_) => _openCode(widget.code));
    if (!widget.edit && _plate.isEmpty && widget.code.isEmpty && fit.activeRecipes.isEmpty && fit.oftenEaten(most: 1).isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
    }
  }

  void _keep() {
    if (widget.edit || _done) return;
    final some = _plate.ready.isNotEmpty;
    widget.watch.kept = some ? _plate : null;
    fit.keepDraft(_day, _meal, some ? _plate : null);
  }

  void _change(VoidCallback act) {
    if (_done) return;
    act();
    _touched = true;
    _keep();
    if (mounted) setState(() {});
  }

  void _shut() {
    _query.clear();
    _focus.unfocus();
    _browse = false;
    _cat = null;
    _group = null;
    _dishes = false;
    _into = null;
  }

  void _addInside(PlateBlock b) {
    HapticFeedback.selectionClick();
    setState(() {
      _shut();
      _into = b;
    });
    _toTop();
    _focus.requestFocus();
  }

  PlateBlock _loose(FoodItem f) => PlateBlock.food(fit.plateFood(fit.plateStart(f, _meal)), meal: _meal);

  void _add(PlateBlock b, {bool quiet = false}) {
    if (b.isDish && b.from.isEmpty) {
      final same = _plate.blocks
          .where((x) => x.dish == b.dish && x.meal == b.meal && x.from.isEmpty && !x.changed && !x.unsure)
          .firstOrNull;
      if (same != null && !b.unsure && !b.learn) return same.setFactor(same.factor + b.factor);
    } else if (!b.missing) {
      final e = b.foods.single;
      final same = e.entry.foodId.isEmpty || b.unsure || b.learn
          ? null
          : _plate.blocks.where((x) {
              if (x.isDish || x.missing || x.from.isNotEmpty || x.meal != b.meal || x.unsure) return false;
              final y = x.foods.single;
              return y.entry.foodId == e.entry.foodId &&
                  y.entry.cooked == e.entry.cooked &&
                  y.amount.byWeight == e.amount.byWeight &&
                  (y.amount.each - e.amount.each).abs() < 0.001;
            }).firstOrNull;
      if (same != null) return same.foods.single.setCount(same.foods.single.amount.count + e.amount.count);
    }
    _plate.blocks.insert(0, b);
  }

  void _put(List<PlateBlock> blocks, {bool typed = false}) {
    if (blocks.isEmpty) return;
    HapticFeedback.lightImpact();
    final into = _target;
    _change(() {
      _shut();
      if (into != null) {
        _unfolded[into] = true;
        for (final b in blocks) {
          if (!b.missing && !b.unsure && b.dish != into.dish) b.foods.forEach(into.take);
        }
      }
      for (final b in blocks.reversed) {
        if (into == null || b.missing || b.unsure || b.dish == into.dish) _add(b);
      }
      if (typed) _plate.typed = true;
    });
    _toTop();
  }

  @override
  Future<void> _open(FoodItem f, {bool more = false}) async {
    if (!more) return _put([_loose(f)]);
    await showLogFoodSheet(context, f, _meal, more: true, onPlate: (e, counting) => _put([
          PlateBlock.food(fit.plateFood(e, counting: counting), meal: _meal),
        ]), onEdit: _editFood);
  }

  @override
  void _openRecipe(Recipe r) => _put([fit.plateDish(r, _meal)]);

  @override
  Future<void> _openCode(String code) async {
    final food = await packFor(context, code);
    if (food == null || !mounted) return;
    if (fit.foodLog.any((e) => e.foodId == food.id)) return _put([_loose(food)]);
    await showLogFoodSheet(context, food, _meal, onPlate: (e, counting) => _put([
          PlateBlock.food(fit.plateFood(e, counting: counting), meal: _meal),
        ]), onEdit: _editFood);
  }

  @override
  Future<void> _create(String name) async {
    final f = await showFoodEditor(context, name: name);
    if (f != null && mounted) _put([_loose(f)]);
  }

  Future<void> _editFood(FoodItem food) async {
    final f = await showFoodEditor(context, food: food.isLibrary ? null : food, from: food.isLibrary ? food : null);
    if (f != null && mounted) _refresh({food.id, f.id}, f, [food]);
  }

  void _refresh(Set<String> ids, FoodItem now, List<FoodItem> before) => _change(() {
        for (final b in _plate.blocks) {
          for (final f in b.foods) {
            final e = fit.withNumbers([f.entry], ids, now, before).single;
            if (!identical(e, f.entry)) b.touched = true;
            f.entry = e;
          }
          b.base = fit.withNumbers(b.base, ids, now, before);
        }
      });

  @override
  void _submit(String text) {
    final line = _line.read(text.trim());
    if (line != null) _putLine(text.trim());
  }

  void _putLine(String text) {
    final line = _line.read(text, nothing: true);
    if (line == null) return;
    final meals = {for (final i in line.items) i.meal ?? _meal};
    if (_plate.isEmpty && meals.length == 1) _meal = meals.single;
    _put([
      for (final (n, i) in line.items.indexed)
        _typed(_LineTarget.of(line.matches[n].ids.firstOrNull ?? ''), i, i.meal ?? _meal, line.matches[n].ids, sure: line.matches[n].sure),
    ], typed: true);
  }

  PlateBlock _typed(_LineTarget? to, LineItem item, Meal meal, List<String> options, {bool sure = false, bool learn = false}) {
    if (to == null) return PlateBlock(meal: meal, foods: [], text: item.text, item: item);
    final a = to.amount(item);
    final dish = to.dish;
    final b = dish != null
        ? fit.plateDish(dish, meal, factor: a.count)
        : PlateBlock.food(PlateFood(to.entry(a, meal), a), meal: meal);
    return b
      ..text = item.text
      ..item = item
      ..options = options
      ..learn = learn
      ..unsure = !learn && (!sure || a.rough);
  }

  void _use(PlateBlock b, _LineTarget to) => _change(() {
        final i = _plate.blocks.indexOf(b);
        if (i < 0) return;
        _plate.blocks[i] = _typed(to, b.item ?? LineItem(b.text), b.meal, b.options, learn: true);
      });

  Future<void> _searchFor(PlateBlock b) async {
    final to = await _sheet<_LineTarget>(context, (_) => _LineSearch(words: b.text), keep: true);
    if (to != null) _use(b, to);
  }

  Future<void> _newFor(PlateBlock b) async {
    final f = await showFoodEditor(context, name: b.text);
    final to = f == null ? null : _LineTarget.of(f.id);
    if (to != null) _use(b, to);
  }

  void _gone(String title, String name, VoidCallback back) => showNotchToast(context, title,
      subtitle: name, icon: PhosphorIconsRegular.trash, accent: context.gc.textSecondary, action: t.undo, onTap: () => _change(back));

  void _remove(PlateBlock b, String name) {
    HapticFeedback.selectionClick();
    final i = _plate.blocks.indexOf(b);
    if (i < 0) return;
    _change(() => _plate.blocks.removeAt(i));
    _gone(t.entryRemoved, name, () => _plate.blocks.insert(math.min(i, _plate.blocks.length), b));
  }

  void _removeFood(PlateBlock b, PlateFood f) {
    if (b.foods.length == 1) return _remove(b, _foodName(f.entry));
    HapticFeedback.selectionClick();
    final i = b.foods.indexOf(f);
    if (i < 0) return;
    final factor = b.factor;
    _change(() {
      b.foods.removeAt(i);
      b.touched = true;
    });
    _gone(t.entryRemoved, _foodName(f.entry), () {
      if (b.factor != factor) f.scale(b.factor / factor);
      b.foods.insert(math.min(i, b.foods.length), f);
    });
  }

  void _clear() {
    HapticFeedback.mediumImpact();
    final all = [..._plate.blocks];
    _change(_plate.blocks.clear);
    _gone(t.plateCleared, '', () => _plate.blocks.addAll(all));
  }

  void _count(PlateBlock b, PlateFood f, double n) => _change(() {
        f.setCount(n);
        b.touched = true;
        b.unsure = false;
      });

  void _step(PlateBlock b, PlateFood f, bool up) {
    HapticFeedback.selectionClick();
    final food = f.entry.isDish ? null : fit.foodById(f.entry.foodId);
    _count(b, f,
        stepOf(f.amount, up: up, fine: food != null && inQuarters(food), unit: fit.isLb && f.amount.byWeight ? _ozOf(f.amount.liquid) : 1));
  }

  Future<void> _tune(PlateBlock b, PlateFood f) async {
    final e = f.entry;
    final food = e.isDish ? null : fit.currentFood(e.foodId);
    if (food == null) {
      final k = f.amount.byWeight && fit.isLb ? _ozOf(f.amount.liquid) : 1.0;
      final v = await askNumber(context, title: _foodName(e), initial: fmt((f.amount.count / k * 100).round() / 100), decimal: true);
      if (v != null && v > 0) _count(b, f, math.min(v * k, f.amount.byWeight ? 6000 : 100));
      return;
    }
    await showLogFoodSheet(context, food, b.meal, initial: e, amount: f.amount, onPlate: (n, counting) {
      final own = !e.per.sameNumbers(food.macros * (food.byWeight && e.grams > 0 ? e.grams / food.grams : 1)) &&
          n.grams == e.grams &&
          n.per.sameNumbers(food.macros);
      _change(() {
        f.entry = own ? n.copyWith(id: e.id, per: e.per) : n.copyWith(id: e.id);
        f.amount = amountOf(f.entry, fit.foodById(n.foodId), counting: counting);
        b.touched = true;
        b.unsure = false;
      });
    }, onEdit: _editFood);
  }

  void _factor(PlateBlock b, double n) {
    HapticFeedback.selectionClick();
    _change(() {
      b.setFactor(n.clamp(0.1, 40).toDouble());
      b.touched = true;
      b.unsure = false;
    });
  }

  Future<void> _typeFactor(PlateBlock b) async {
    final v = await askNumber(context, title: t.servingsLabel, initial: fmt(b.factor), decimal: true);
    if (v != null && v > 0) _factor(b, v);
  }

  Future<T?> _choose<T>(String title, List<OptionItem> Function(void Function(T) pick) items) => _sheet<T>(
        context,
        (sheet) => _sheetFrame(sheet, [
          SheetTitle(title),
          const SizedBox(height: 14),
          OptionGroup(items((v) => Navigator.of(sheet).pop(v))),
        ]),
      );

  String _dayText(DateTime d) {
    final today = todayDate();
    if (d == today) return t.nutritionToday;
    if (d == shiftDays(today, -1)) return t.nutritionYesterday;
    return t.shortDate(d);
  }

  void _moveTo(DateTime day, Meal meal) => _change(() {
        if (!widget.edit) fit.keepDraft(_day, _meal, null);
        _day = day;
        _meal = meal;
      });

  Future<void> _pickDay() async {
    final today = todayDate();
    final v = await _choose<int>(t.mealLineDay, (pick) => [
          for (final (label, by) in [(t.nutritionToday, 0), (t.nutritionYesterday, -1), (t.mealLinePickDay, 1)])
            OptionItem(label, onTap: () => pick(by)),
        ]);
    if (v == null || !mounted) return;
    if (v <= 0) return _moveTo(shiftDays(today, v), _meal);
    final floor = shiftDays(today, -90);
    final d = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: _day.isBefore(floor) ? _day : floor,
      lastDate: _day.isAfter(today) ? _day : today,
    );
    if (d != null && mounted) _moveTo(dayOf(d), _meal);
  }

  Future<void> _pickMeal(Meal from) async {
    final to = await _choose<Meal>(t.mealsOfDay, (pick) => [
          for (final s in fit.mealSlots)
            OptionItem(mealName(s.meal), icon: _mealIcon(s.meal), selected: s.meal == from, onTap: () => pick(s.meal)),
        ]);
    if (to == null || !mounted || to == from) return;
    for (final b in _plate.blocks) {
      if (b.meal == from) b.meal = to;
    }
    _moveTo(_day, _meal == from ? to : _meal);
  }

  Future<void> _notInList() async {
    final calories = fit.showEnergy;
    final v = await _choose<_NotIn>(t.plateNotIn, (pick) => [
          OptionItem(t.plateBrowse,
              icon: PhosphorIconsRegular.squaresFour, detail: t.plateBrowseHint, onTap: () => pick(_NotIn.browse)),
          OptionItem(t.newFood,
              icon: PhosphorIconsRegular.carrot, detail: t.plateNewFoodHint, onTap: () => pick(_NotIn.food)),
          OptionItem(t.dishNew, icon: PhosphorIconsRegular.cookingPot, onTap: () => pick(_NotIn.dish)),
          OptionItem(calories ? t.plateOnlyCalories : t.quickAdd,
              icon: PhosphorIconsRegular.lightning,
              detail: calories ? t.plateOnlyCaloriesHint : null,
              onTap: () => pick(_NotIn.calories)),
          OptionItem(t.plateCopyDay, icon: PhosphorIconsRegular.copy, onTap: () => pick(_NotIn.copy)),
          OptionItem(t.memoTitle, icon: PhosphorIconsRegular.camera, detail: t.plateMemoHint, onTap: () => pick(_NotIn.memo)),
          if (fit.aiOn && calories)
            OptionItem(t.mealAiRow, icon: PhosphorIconsRegular.sparkle, detail: t.mealAiRowHint, onTap: () => pick(_NotIn.ai)),
        ]);
    if (v == null || !mounted) return;
    switch (v) {
      case _NotIn.browse:
        setState(() => _browse = true);
        _toTop();
      case _NotIn.calories:
        await showQuickAddSheet(context, _meal, onPick: (e) => _put([fit.plateBlock(e)]));
      case _NotIn.food:
        await _create('');
      case _NotIn.dish:
        final r = await showDishEditor(context, meal: _meal);
        if (r != null && mounted) _put([fit.plateDish(r, _meal)]);
      case _NotIn.memo:
        await showMemoSheet(context, _meal);
        if (mounted) setState(() {});
      case _NotIn.copy:
        await _copyFrom();
      case _NotIn.ai:
        await showMealAiSheet(context, _meal, onPick: (e) => _put([fit.plateBlock(e.copyWith(meal: _meal))]));
    }
  }

  Future<void> _copyFrom() async {
    final foods = await _sheet<List<FoodEntry>>(context, (sheet) {
      final days = fit.daysWithMeal(_meal), whole = fit.daysWithMeal(null);
      List<FoodEntry> of(DateTime d, {bool all = false}) => [for (final e in fit.entriesOn(d)) if (all || e.meal == _meal) e];
      OptionItem row(DateTime d, {bool all = false}) => OptionItem(
            _dayName(d),
            icon: all ? PhosphorIconsRegular.calendarDots : PhosphorIconsRegular.copy,
            detail: _plateNames(of(d, all: all)),
            onTap: () => Navigator.of(sheet).pop(of(d, all: all)),
          );
      return _sheetFrame(sheet, [
        SheetTitle(t.plateCopyDay),
        const SizedBox(height: 14),
        if (days.isEmpty && whole.isEmpty)
          Text(t.repeatNone, textAlign: TextAlign.center, style: AppTheme.s(13, color: context.gc.textSecondary)),
        if (days.isNotEmpty) ...[
          _kicker(context.gc, mealName(_meal)),
          const SizedBox(height: 8),
          OptionGroup([for (final d in days) row(d)]),
        ],
        if (whole.isNotEmpty) ...[
          const SizedBox(height: 18),
          _kicker(context.gc, t.repeatWholeDay),
          const SizedBox(height: 8),
          OptionGroup([for (final d in whole) row(d, all: true)]),
        ],
      ]);
    });
    if (foods != null && mounted) _put([for (final e in foods) fit.plateBlock(e)]);
  }

  String _suggestedName() {
    final names = <String>[
      for (final b in _plate.ready)
        b.isDish ? b.name : _foodName(b.foods.single.entry).replaceFirst(_aside, '').replaceFirst(kUncookedEnd, ''),
    ];
    if (names.length == 1) return names.single;
    final shown = names.take(3).toList();
    return shown.join(', ');
  }

  Future<void> _saveAsMeal() async {
    final name = await askText(context, title: t.saveAsMeal, hint: t.savedMealNameHint, initial: _suggestedName());
    if (name == null || !mounted) return;
    final r = fit.saveRecipe(name, _plate.entries);
    if (r == null) return;
    if (!widget.edit && _plate.left == 0) {
      _change(() => _plate.blocks
        ..clear()
        ..add(fit.plateDish(r, _meal)));
    }
    showNotchToast(context, t.savedMealToast, subtitle: r.name, icon: PhosphorIconsFill.cookingPot, accent: context.gc.sage);
  }

  bool _differs(PlateBlock b) {
    if (!b.isDish) return false;
    if (b.changed) return true;
    return fit.isOwnRecipe(b.dish) &&
        _plate.ready.where((x) => x.isDish && x.meal == b.meal).length == 1 &&
        _plate.besides(b).isNotEmpty;
  }

  String get _justNow => _day == todayDate() ? t.plateToday : t.plateThisTime;

  Future<void> _pickKeep(PlateBlock b) async {
    final v = await _choose<PlateKeep>(t.plateKeepTitle(b.name), (pick) => [
          OptionItem(_justNow,
              detail: fit.isOwnRecipe(b.dish) ? t.plateTodayHint : null,
              selected: b.keep == PlateKeep.today,
              onTap: () => pick(PlateKeep.today)),
          if (fit.isOwnRecipe(b.dish))
            OptionItem(t.plateUpdate,
                detail: t.plateUpdateHint, selected: b.keep == PlateKeep.update, onTap: () => pick(PlateKeep.update)),
          OptionItem(t.plateCopyNew,
              detail: fit.isOwnRecipe(b.dish) ? t.plateCopyNewHint : null,
              selected: b.keep == PlateKeep.copy,
              onTap: () => pick(PlateKeep.copy)),
        ]);
    if (v == null || !mounted) return;
    var name = '';
    if (v == PlateKeep.copy) {
      name = (await askText(context,
                  title: t.saveAsMeal, hint: t.savedMealNameHint, initial: b.newName.isEmpty ? fit.newMealName(b.name) : b.newName))
              ?.trim() ??
          '';
      if (name.isEmpty || !mounted) return;
    }
    _change(() {
      b.keep = v;
      b.newName = name;
    });
  }

  Future<void> _log() async {
    if (_done) return;
    final ready = _plate.ready;
    if (ready.isEmpty && !(widget.edit && _touched)) return;
    for (final b in ready) {
      final grams = b.isDish ? 0.0 : b.foods.single.entry.totalGrams;
      final kcal = b.entries.fold(0.0, (s, e) => s + e.total.kcal);
      if (!await _sureAmount(context, grams: grams, liquid: !b.isDish && b.foods.single.entry.liquid, kcal: kcal) || !mounted) return;
    }
    for (final b in ready) {
      if (!_differs(b)) b.keep = PlateKeep.today;
    }
    HapticFeedback.lightImpact();
    final meal = ready.isEmpty ? _meal : ready.first.meal;
    final wasDay = fit.nutritionDay;
    final out = fit.logPlate(_plate, _day, was: _was);
    _done = true;
    widget.watch.kept = null;
    if (!widget.edit) fit.keepDraft(_day, _meal, null);
    if (_day != wasDay) fit.setNutritionDay(_day);
    if (meal != widget.meal && fit.pickedMeal != null || _day != wasDay) fit.pickMeal(meal);
    final accent = context.gc.accent;
    final names = _plateNames(out.added, numbers: false);
    Navigator.of(context).pop();
    showNotchToast(
      context,
      widget.edit ? t.plateEdited(mealName(meal)) : t.loggedToast(mealInSentence(meal)),
      subtitle: [
        if (out.saved.isNotEmpty) '${t.savedMealToast}: ${out.saved.join(', ')}' else if (names.isNotEmpty) names,
        if (_day != wasDay) _dayText(_day),
      ].join(' · '),
      icon: PhosphorIconsFill.forkKnife,
      accent: accent,
      action: t.undo,
      onTap: () {
        out.undo();
        if (_day != wasDay) fit.setNutritionDay(wasDay);
      },
    );
  }

  Future<void> _ask() async {
    final choice = await askKeep(context);
    if (!mounted) return;
    if (choice == KeepChoice.drop) {
      _done = true;
      Navigator.of(context).pop();
    }
    if (choice == KeepChoice.save) await _log();
  }

  double get _room => math.min(MediaQuery.sizeOf(context).width, 600) / MediaQuery.textScalerOf(context).scale(1);

  Widget _stepper(GymColors gc, String name, String amount, void Function(bool up) step, VoidCallback type, {required Color bg}) {
    Widget button(IconData icon, String label, bool up) => Semantics(
          button: true,
          label: label,
          child: Pressable(
            scale: 0.9,
            onTap: () => step(up),
            child: SizedBox(width: 44, height: 44, child: Icon(icon, size: 15, color: gc.text)),
          ),
        );
    final text = Semantics(
      button: true,
      hint: t.typeNumber,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: type,
        child: Container(
          height: 44,
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(amount,
                maxLines: 1,
                style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text).copyWith(
                    decoration: TextDecoration.underline,
                    decorationStyle: TextDecorationStyle.dotted,
                    decorationColor: gc.textTertiary)),
          ),
        ),
      ),
    );
    final wide = _room >= 345;
    return Container(
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(22)),
      child: Row(mainAxisSize: wide ? MainAxisSize.min : MainAxisSize.max, children: [
        button(PhosphorIconsBold.minus, t.plateLess(name), false),
        if (wide) SizedBox(width: 62, child: text) else Expanded(child: text),
        button(PhosphorIconsBold.plus, t.plateMoreOf(name), true),
      ]),
    );
  }

  Widget _row(GymColors gc,
      {Widget? leading,
      required String name,
      required String sub,
      required String amount,
      required void Function(bool up) step,
      required VoidCallback type,
      required VoidCallback remove,
      required VoidCallback open,
      required Color pill,
      bool? unfolded,
      bool unsure = false,
      bool strong = false}) {
    final wide = _room >= 345;
    TextSpan worded(String text, bool caret) => TextSpan(children: [
          TextSpan(text: text),
          if (caret)
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 6),
                child: Icon(unfolded! ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown, size: 11, color: gc.textTertiary),
              ),
            ),
        ]);
    final title = Semantics(
      button: true,
      expanded: unfolded,
      label: [name, sub, if (unsure) t.mealLineUnsure].where((x) => x.isNotEmpty).join(', '),
      excludeSemantics: true,
      onTap: open,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: open,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text.rich(worded(name, unfolded != null && sub.isEmpty),
                    maxLines: wide ? 3 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(strong ? 14.5 : 13.5,
                        weight: strong ? FontWeight.w800 : FontWeight.w700, color: gc.text, height: 1.2)),
                if (sub.isNotEmpty)
                  Text.rich(worded(sub, unfolded != null),
                      style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                if (unsure) Text(t.mealLineUnsure, style: AppTheme.f(12, weight: FontWeight.w800, color: gc.warn, height: 1.3)),
              ]),
        ),
      ),
    );
    final gone = Semantics(
      button: true,
      label: t.foodRemoveAdded(name),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: remove,
        child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 14, color: gc.textTertiary)),
      ),
    );
    final control = _stepper(gc, name, amount, step, type, bg: pill);
    final picture = leading != null && _room >= 380 ? [SizedBox(width: 34, height: 34, child: leading), const SizedBox(width: 8)] : const <Widget>[];
    if (wide) return Row(children: [...picture, Expanded(child: title), const SizedBox(width: 6), control, gone]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [Expanded(child: title), gone]),
      Padding(padding: const EdgeInsetsDirectional.only(end: 10, bottom: 4), child: control),
    ]);
  }

  String _kcal(Iterable<FoodEntry> foods) => fit.plateNumbers ? fit.energyOfFoods(foods) : '';

  Iterable<FoodEntry> _rows(Iterable<PlateBlock> blocks) => [
        for (final b in blocks)
          b.isDish ? dishOf(b.dish, b.name, b.entries, 1, id: '', at: _day, meal: b.meal) : b.foods.single.entry,
      ];

  bool _hasOthers(PlateBlock b) => b.unsure || b.options.length > 1;

  void _flip(PlateBlock b) => setState(() => _asking = _asking == b ? null : b);

  Widget _food(GymColors gc, PlateBlock b, PlateFood f, {required bool inside}) => _row(
        gc,
        leading: inside ? null : _foodPicture(gc, f.entry),
        name: _foodName(f.entry),
        sub: [_kcal([f.entry]), if (fit.fastFoodUnusual(f.entry.foodId, name: f.entry.name, day: _day)) FastFoodMark.text(_day)]
            .where((x) => x.isNotEmpty)
            .join(' · '),
        amount: _plateAmount(f),
        step: (up) => _step(b, f, up),
        type: () => _tune(b, f),
        remove: () => _removeFood(b, f),
        open: !inside && _hasOthers(b) ? () => _flip(b) : () => _tune(b, f),
        unfolded: !inside && _hasOthers(b) ? _asking == b : null,
        unsure: !inside && b.unsure,
        pill: inside ? gc.bgRaised : gc.bg,
        strong: !inside,
      );

  Widget _foodPicture(GymColors gc, FoodEntry e) => e.foodId.isEmpty
      ? Icon(PhosphorIconsBold.lightning, size: 18, color: gc.warn)
      : e.isDish || fit.batchOfEntry(e) != null
          ? FoodPlate(items: _plateOf(_partsOf(e)), size: 34)
          : FoodSticker(photo: fit.photoForEntry(e), name: e.name, size: 34, tilt: false, shadow: false);

  Widget _card(GymColors gc, PlateBlock b) {
    if (b.missing) return _missing(gc, b);
    final inside = b.isDish;
    final open = inside && (_unfolded[b] ?? fit.isOwnRecipe(b.dish));
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: EdgeInsets.fromLTRB(10, 6, 0, open ? 8 : 6),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (!inside)
          _food(gc, b, b.foods.single, inside: false)
        else
          _row(
            gc,
            leading: FoodPlate(
                items: _plateOf(b.entries), size: 34, photo: fit.recipes.where((r) => r.id == b.dish).firstOrNull?.photo ?? ''),
            name: b.name,
            sub: [_kcal(_rows([b])), if (!open) t.recipeItems(b.foods.length) else if (!fit.plateNumbers) t.plateWhole]
                .where((x) => x.isNotEmpty)
                .join(' · '),
            amount: fit.dishServings((b.factor * 100).round() / 100),
            step: (up) => _factor(b, steppedPortion(b.factor, up ? 1 : -1)),
            type: () => _typeFactor(b),
            remove: () => _remove(b, b.name),
            open: () => _hasOthers(b) ? _flip(b) : setState(() => _unfolded[b] = !open),
            unfolded: _hasOthers(b) ? _asking == b : open,
            unsure: b.unsure,
            pill: gc.bg,
            strong: true,
          ),
        if (_asking == b) _others(gc, b),
        if (open)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 6),
            child: Container(
              padding: const EdgeInsetsDirectional.only(start: 10),
              decoration: BoxDecoration(border: BorderDirectional(start: BorderSide(color: gc.border, width: 2))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                for (final f in b.foods)
                  KeyedSubtree(
                    key: ObjectKey(f),
                    child: Padding(padding: const EdgeInsets.symmetric(vertical: 3), child: _food(gc, b, f, inside: true)),
                  ),
                _addRow(gc, b),
              ]),
            ),
          )
        else if (inside && _hasOthers(b))
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: _fold(gc, t.plateInside(b.foods.length), false, () => setState(() => _unfolded[b] = true)),
          ),
      ]),
    );
  }

  Widget _addRow(GymColors gc, PlateBlock b) => Semantics(
        button: true,
        label: t.plateAddFoodTo(b.name),
        excludeSemantics: true,
        onTap: () => _addInside(b),
        child: Pressable(
          scale: 0.98,
          onTap: () => _addInside(b),
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            margin: const EdgeInsetsDirectional.only(top: 4, end: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(23)),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(PhosphorIconsBold.plus, size: 15, color: gc.accent),
              const SizedBox(width: 8),
              Flexible(child: Text(t.plateAddFood, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.accent))),
            ]),
          ),
        ),
      );

  Widget _intoLine(GymColors gc, PlateBlock b) => Padding(
        padding: const EdgeInsets.only(top: 6),
        child: Row(children: [
          SizedBox(width: 34, height: 34, child: FoodPlate(items: _plateOf(b.entries), size: 34)),
          const SizedBox(width: 10),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(t.plateInto(b.name), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.3)),
            ),
          ),
          LinkButton(t.cancel, color: gc.textSecondary, onTap: () => setState(_shut)),
        ]),
      );

  Widget _fold(GymColors gc, String label, bool open, VoidCallback onTap) => Semantics(
        button: true,
        expanded: open,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(child: Text(label, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary))),
              const SizedBox(width: 6),
              Icon(open ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown, size: 12, color: gc.textSecondary),
            ]),
          ),
        ),
      );

  PlateBlock? _asking;

  Widget _others(GymColors gc, PlateBlock b) {
    final now = b.isDish ? b.dish : b.foods.firstOrNull?.entry.foodId;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final other in [
        for (final id in b.options)
          if (id != now) ?_LineTarget.of(id),
      ].take(3))
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              _use(b, other);
            },
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [
                SizedBox(width: 32, height: 32, child: _targetPicture(other, 32)),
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
      _fixes(b),
    ]);
  }

  Widget _fixes(PlateBlock b) => Wrap(spacing: 8, children: [
        LinkButton(t.mealLineSearch, onTap: () => _searchFor(b)),
        LinkButton(t.newFood, onTap: () => _newFor(b)),
      ]);

  Widget _missing(GymColors gc, PlateBlock b) => Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.fromLTRB(12, 4, 0, 4),
        decoration: BoxDecoration(
          color: gc.bgRaised2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: gc.warn.withValues(alpha: 0.5)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(
              child: Text(t.mealLineNotFound(b.text),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
            ),
            Semantics(
              button: true,
              label: t.foodRemoveAdded(b.text),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _remove(b, b.text),
                child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 14, color: gc.textTertiary)),
              ),
            ),
          ]),
          _fixes(b),
        ]),
      );

  Widget _chip(GymColors gc, String label, IconData icon, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          scale: 0.96,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(24)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 16, color: gc.textSecondary),
              const SizedBox(width: 8),
              Flexible(
                child: Text(label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(13.5, weight: FontWeight.w800, color: gc.text, height: 1.2)),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIconsBold.caretDown, size: 12, color: gc.textTertiary),
            ]),
          ),
        ),
      );

  List<Widget> _list(GymColors gc) {
    final meals = _plate.meals;
    final many = meals.length > 1;
    final total = _plate.total;
    final numbers = [
      _kcal(_rows(_plate.ready)),
      if (!fit.eatingCare) t.mealLineProtein(fit.gramsOf(total, 'p')),
    ].where((x) => x.isNotEmpty).join(' · ');
    return [
      const SizedBox(height: 8),
      Row(children: [
        Expanded(
          child: Semantics(
            liveRegion: true,
            label: t.plateOnSaid(t.recipeItems(_plate.count)),
            excludeSemantics: true,
            child: Text(t.plateOn, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
          ),
        ),
        LinkButton(t.plateClear, color: gc.textSecondary, onTap: _clear),
      ]),
      const SizedBox(height: 4),
      for (final m in meals) ...[
        if (many) ...[
          Align(alignment: AlignmentDirectional.centerStart, child: _chip(gc, mealName(m), _mealIcon(m), () => _pickMeal(m))),
          const SizedBox(height: 8),
        ],
        for (final b in _plate.blocks)
          if (b.meal == m) KeyedSubtree(key: ObjectKey(b), child: _card(gc, b)),
      ],
      Wrap(spacing: 8, runSpacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
        if (!many) _chip(gc, mealName(meals.first), _mealIcon(meals.first), () => _pickMeal(meals.first)),
        _chip(gc, _dayText(_day), PhosphorIconsBold.calendarBlank, _pickDay),
      ]),
      if (_plate.ready.isNotEmpty) ...[
        if (numbers.isNotEmpty) _fold(gc, numbers, _numbers, () => setState(() => _numbers = !_numbers)),
        if (_numbers && numbers.isNotEmpty) ...[
          _macroSummary(context, total),
          if (fit.showFoodGoals && fit.showEnergy && !widget.edit) _LeftAfter(adding: total),
          _SodiumNote(total),
          const SizedBox(height: 8),
        ],
        if (!fit.eatingCare) _GapNote(_plate.entries, onFilled: _refresh),
        if (_changed.length > 1)
          for (final b in _changed) _keepRow(gc, b),
        if (_changed.isEmpty && !(_plate.ready.length == 1 && fit.isOwnRecipe(_plate.ready.single.dish)))
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Transform.translate(
                offset: const Offset(-12, 0), child: LinkButton(t.plateSaveThis, onTap: _saveAsMeal, size: 13.5)),
          ),
      ],
    ];
  }

  List<PlateBlock> get _changed => _plate.ready.where(_differs).toList();

  Widget _keepRow(GymColors gc, PlateBlock b) {
    final word = switch (b.keep) {
      PlateKeep.today => _justNow,
      PlateKeep.update => t.plateUpdate,
      PlateKeep.copy => t.plateNamed(b.newName),
    };
    final said = Text(t.plateDiffers(b.name),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.25));
    final chip = _chip(gc, word, b.keep == PlateKeep.today ? PhosphorIconsBold.check : PhosphorIconsBold.bookmarkSimple, () => _pickKeep(b));
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _room < 300 || b.keep != PlateKeep.today
          ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [if (_room >= 300) said, if (_room >= 300) const SizedBox(height: 4), chip])
          : Row(children: [Expanded(child: said), const SizedBox(width: 10), chip]),
    );
  }

  Widget? _foot(GymColors gc) {
    if (_query.text.trim().isNotEmpty || _target != null) return null;
    final ready = _plate.ready;
    if (ready.isEmpty && !(widget.edit && _touched)) return null;
    final meals = _plate.meals, changed = _changed;
    final meal = mealInSentence(meals.length == 1 ? meals.first : _meal);
    final what = widget.edit ? t.plateSaveMeal(meal) : meals.length > 1 ? t.mealLineLog(_plate.count) : t.plateLogMeal(meal);
    final energy = _kcal(_rows(_plate.ready));
    return Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (_plate.left > 0)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(t.mealLineLeftOut(_plate.left),
              textAlign: TextAlign.center, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.warn, height: 1.3)),
        ),
      if (changed.length == 1) _keepRow(gc, changed.single),
      PrimaryButton(label: energy.isEmpty || ready.isEmpty ? what : t.plateWithEnergy(what, energy), onTap: _log),
    ]);
  }

  Widget _oftenGrid() {
    final all = fit.oftenEaten();
    bool odd((FoodItem?, Recipe?) x) =>
        fit.fastFoodUnusual(x.$1?.id ?? x.$2?.id ?? '', name: x.$1?.name ?? x.$2?.name ?? '', cat: x.$1?.cat, day: _day);
    final often = [for (final x in all) if (!odd(x)) x, for (final x in all) if (odd(x)) x];
    return _tileGrid(often);
  }

  Widget _tiles(List<FoodItem> foods) => _tileGrid([for (final f in foods) (f, null)]);

  Widget _tileGrid(List<(FoodItem?, Recipe?)> often) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 12,
        crossAxisSpacing: 10,
        childAspectRatio: _tileShape(context),
      ),
      itemCount: often.length,
      itemBuilder: (context, i) {
        final (food, dish) = often[i];
        if (dish != null) return _DishTile(dish: dish, onTap: () => _openRecipe(dish));
        return _FoodTile(food: food!, adds: _loose(food).foods.single, fits: food.suits(_style), onTap: () => _open(food), onLongPress: () => _open(food, more: true));
      },
    );
  }

  List<Widget> _offers(GymColors gc) {
    final into = _target;
    final meals = into == null ? fit.savedMealsByUse : const <Recipe>[];
    final often = fit.oftenEaten(most: 1).isNotEmpty;
    final few = meals.length <= 4 ? 4 : 3;
    final known = {for (final (f, _) in fit.oftenEaten()) f?.id};
    final ideas = [for (final f in fit.fastFoodIdeas(_day)) if (!known.contains(f.id)) f];
    return [
      if (into != null && !often) ...[
        const SizedBox(height: 14),
        Text(t.plateIntoHint, style: AppTheme.s(13.5, color: gc.textSecondary, height: 1.45)),
      ],
      if (_plate.isEmpty && fit.lineUses < 2)
        _LineOffer(onTap: _focus.requestFocus),
      if (_plate.isEmpty && ideas.isNotEmpty) ...[_section(gc, t.plateFastFoods), _tiles(ideas)],
      if (meals.isNotEmpty) ...[
        _section(gc, t.savedMeals),
        for (final r in _all ? meals : meals.take(few)) _recipeRow(r),
        if (meals.length > few)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Transform.translate(
              offset: const Offset(-12, 0),
              child: LinkButton(_all ? t.plateFewMeals : t.plateAllMeals(meals.length), onTap: () => setState(() => _all = !_all)),
            ),
          ),
      ],
      if (often) ...[_section(gc, t.plateOften), _oftenGrid()],
      if (!often && meals.isEmpty && _plate.isEmpty && fit.lineUses > 1)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(t.searchFoodsEmpty, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
        ),
      const SizedBox(height: 14),
      Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: _notInList,
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: gc.border)),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.plateNotIn, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(fit.showEnergy ? t.plateNotInHint : t.plateNotInHintBare,
                      style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 14),
    ];
  }

  String get _title {
    if (_target case final b?) return t.addToMeal(b.name);
    final meal = mealInSentence(_meal);
    if (widget.edit) return t.plateEdit(meal);
    if (_day == todayDate()) return t.addToMeal(meal);
    final word = _dayName(_day);
    return t.mealLineAddTo(meal, _day == shiftDays(todayDate(), -1) ? word.toLowerCase() : word);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final q = _query.text.trim();
    final looking = q.isNotEmpty || _browse;
    final into = _target;
    final filtered = _cat != null || _dishes || _group != null;
    final found = looking ? _found(gc, q) : null;
    final line = q.isEmpty || filtered ? null : _line.read(q, nothing: found!.none);
    final sheet = _sheetSlivers(
      heightFactor: 0.92,
      controller: _scroll,
      footer: _foot(gc),
      context,
      [
        SheetTitle(_title),
        const SizedBox(height: 6),
        PinnedHeaderSliver(
          child: DecoratedBox(
            decoration: BoxDecoration(color: gc.bgRaised, boxShadow: [BoxShadow(color: gc.bgRaised, spreadRadius: 1)]),
            child: Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: _searchBar(gc, q)),
          ),
        ),
        if (into != null && (q.isEmpty || _room >= 300)) _intoLine(gc, into),
        if (looking) ...[
          if (line != null) ...[const SizedBox(height: 6), _LineRow(line: line, onTap: () => _putLine(q))],
          if (q.isEmpty) ...[
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Transform.translate(
                offset: const Offset(-12, 0),
                child: LinkButton(t.plateBrowseBack, onTap: () => setState(_shut)),
              ),
            ),
            _cats(gc),
          ],
          ...found!.rows,
          if (found.none && line == null) _nothing(gc, q) else if (q.isNotEmpty && line == null) _createLink(q),
          const SizedBox(height: 18),
        ] else ...[
          if (fit.waitingCodes.isNotEmpty) ..._waiting(gc),
          if (!_plate.isEmpty && into == null) ..._list(gc),
          ..._offers(gc),
        ],
      ],
    );
    return PopScope(
      canPop: _done || !looking && into == null && (!widget.edit || !_touched),
      onPopInvokedWithResult: (gone, _) {
        if (gone) return;
        looking || into != null ? setState(_shut) : _ask();
      },
      child: sheet,
    );
  }
}

class _DishTile extends StatelessWidget {
  const _DishTile({required this.dish, required this.onTap});

  final Recipe dish;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      onTap: onTap,
      scale: 0.94,
      child: Column(children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.all(9),
            child: LayoutBuilder(
                builder: (context, c) => FoodPlate(items: _plateOf(dish.items), size: c.maxWidth, photo: dish.photo)),
          ),
        ),
        const SizedBox(height: 6),
        Text(dish.name,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text, height: 1.2)),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(fit.showEnergy ? fit.energyOfMacros(dish.perServing) : t.dishOneServing,
              maxLines: 1, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
        ),
      ]),
    );
  }
}
