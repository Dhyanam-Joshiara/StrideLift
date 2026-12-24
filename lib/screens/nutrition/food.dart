part of '../nutrition_screen.dart';

Future<void> showAddFoodSheet(BuildContext context, Meal meal, {ValueChanged<FoodEntry>? onPick, bool focus = false, bool cooking = false}) =>
    _sheet<void>(context, (_) => _AddFoodSheet(meal: meal, onPick: onPick, focus: focus, cooking: cooking));

String catName(FoodCat c) => switch (c) {
      FoodCat.fruit => t.catFruit,
      FoodCat.veg => t.catVeg,
      FoodCat.meat => t.catMeat,
      FoodCat.fish => t.catFish,
      FoodCat.egg => t.catEgg,
      FoodCat.dairy => t.catDairy,
      FoodCat.grain => t.catGrain,
      FoodCat.bakery => t.catBakery,
      FoodCat.legume => t.catLegume,
      FoodCat.nut => t.catNut,
      FoodCat.oil => t.catOil,
      FoodCat.pantry => t.catPantry,
      FoodCat.drink => t.catDrink,
      FoodCat.sauce => t.catSauce,
      FoodCat.spice => t.catSpice,
      FoodCat.indian => t.catIndian,
    };

const _catSlug = {
  FoodCat.fruit: 'banana',
  FoodCat.veg: 'broccoli',
  FoodCat.meat: 'chicken-breast',
  FoodCat.fish: 'salmon',
  FoodCat.egg: 'egg',
  FoodCat.dairy: 'greek-yogurt',
  FoodCat.grain: 'rolled-oats',
  FoodCat.bakery: 'bread',
  FoodCat.legume: 'lentils',
  FoodCat.nut: 'almonds',
  FoodCat.oil: 'olive-oil',
  FoodCat.pantry: 'honey',
  FoodCat.drink: 'orange-juice',
  FoodCat.sauce: 'ketchup',
  FoodCat.spice: 'cinnamon',
  FoodCat.indian: 'dal-tadka',
};

String catPhoto(FoodCat c) => 'asset:assets/food/${_catSlug[c]}.webp';

class _AddFoodSheet extends StatefulWidget {
  const _AddFoodSheet({required this.meal, this.onPick, this.focus = false, this.cooking = false});

  final Meal meal;
  final ValueChanged<FoodEntry>? onPick;
  final bool focus;
  final bool cooking;

  @override
  State<_AddFoodSheet> createState() => _AddFoodSheetState();
}

class _AddFoodSheetState extends State<_AddFoodSheet> {
  final _query = TextEditingController();
  final _focus = FocusNode();
  final _line = _LineFinder();
  final _draft = _LineDraft();
  late Meal _meal = widget.meal;
  final _inputKey = GlobalKey();
  FoodCat? _cat;
  String? _group;
  bool _dishes = false;
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    if (widget.focus) WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
    _focus.addListener(_focused);
    if (fit.waitingCodes.isNotEmpty) WidgetsBinding.instance.addPostFrameCallback((_) => PackLookup.instance.retryWaiting());
  }

  void _focused() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _focus.removeListener(_focused);
    _query.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _closeIf(bool? done) {
    if (done == true && mounted) Navigator.of(context).pop();
  }

  final List<({String name, String amount, List<String> ids})> _added = [];
  bool _scanned = false;

  void _keepGoing(String name, String amount, List<FoodEntry> entries, {bool scanned = false}) {
    if (!mounted || entries.isEmpty) return;
    HapticFeedback.lightImpact();
    setState(() {
      _scanned = scanned;
      _added.add((name: name, amount: amount, ids: [for (final e in entries) e.id]));
      _query.clear();
      _cat = null;
      _group = null;
      _dishes = false;
    });
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  void _takeBack(int i) {
    HapticFeedback.selectionClick();
    for (final id in _added[i].ids) {
      fit.removeEntry(id);
    }
    setState(() => _added.removeAt(i));
  }

  bool _moved = false;

  Future<void> _checkLine(String text) async {
    _focus.unfocus();
    final logged = await _showMealLineSheet(context, text, _meal, _draft);
    if (logged == null || logged.foods.isEmpty || !mounted) return;
    final wasDay = fit.nutritionDay, wasMeal = _meal, wasMoved = _moved;
    final last = logged.foods.last.$1;
    final day = dayOf(last.at);
    if (day != wasDay) fit.setNutritionDay(day);
    _meal = last.meal;
    _moved = wasMoved || day != wasDay || last.meal != wasMeal;
    for (final (e, amount) in logged.foods) {
      _keepGoing(e.name, amount, [e]);
    }
    final ids = {for (final (e, _) in logged.foods) e.id};
    showNotchToast(context, t.mealLineLogged(ids.length),
        icon: PhosphorIconsFill.forkKnife, accent: context.gc.accent, action: t.undo, onTap: () {
      for (final id in ids) {
        fit.removeEntry(id);
      }
      fit.takeBackLine(logged.learned);
      if (day != wasDay) fit.setNutritionDay(wasDay);
      if (mounted) {
        setState(() {
          _added.removeWhere((a) => a.ids.any(ids.contains));
          _meal = wasMeal;
          _moved = wasMoved;
        });
      }
    });
  }

  String get _dayWord {
    final word = _dayName(fit.nutritionDay);
    final today = todayDate();
    return fit.nutritionDay == today || fit.nutritionDay == shiftDays(today, -1) ? word.toLowerCase() : word;
  }

  Future<void> _open(FoodItem f, {bool more = false}) async {
    await FoodSticker.warm(context, f.photo);
    if (!mounted) return;
    final typing = _focus.hasFocus;
    final done = await showLogFoodSheet(context, f, _meal,
        onPick: widget.onPick, more: more, cooking: widget.cooking, onLogged: (e, amount) => _keepGoing(e.name, amount, [e]));
    if (widget.onPick != null) return _closeIf(done);
    if (done == true && typing && mounted) _focus.requestFocus();
  }

  Future<void> _scan() async {
    _focus.unfocus();
    final code = await scanCode(context);
    if (code != null && mounted) await _openCode(code);
  }

  Future<void> _openCode(String code) async {
    final done = await openPack(context, code, _meal,
        onPick: widget.onPick, cooking: widget.cooking, onLogged: (e, amount) => _keepGoing(e.name, amount, [e], scanned: true));
    if (widget.onPick != null) _closeIf(done);
  }

  Future<void> _create(String name) async {
    if (widget.onPick == null) {
      Navigator.of(context).pop();
      showFoodEditor(context, name: name);
      return;
    }
    final f = await showFoodEditor(context, name: name);
    if (f != null && mounted) await _open(f);
  }

  Future<void> _openRecipe(Recipe r) async {
    final pick = widget.onPick;
    if (pick == null) {
      await showRecipeSheet(context, r, _meal,
          onLogged: (added) => _keepGoing(r.name, fit.dishServings(added.first.servings), added));
      return;
    }
    Navigator.of(context).pop();
    HapticFeedback.lightImpact();
    if (!widget.cooking) return pick(fit.dishEntry(r, meal: _meal));
    for (final e in r.items) {
      for (final l in e.leaves) {
        pick(l.copyWith(meal: _meal));
      }
    }
  }

  (String, FoodCat?, String, bool)? _libraryKey;
  List<FoodItem> _libraryHit = const [];

  List<FoodItem> _library(String q) {
    final key = (q, _cat, appLanguage, FoodLibrary.ready);
    if (key == _libraryKey) return _libraryHit;
    _libraryKey = key;
    return _libraryHit = [
      for (final f in FoodLibrary.search(q, appLanguage, cat: _cat, limit: _cat != null && q.isEmpty ? 200 : 60, uncookedFirst: widget.cooking))
        f.item(appLanguage),
    ];
  }

  Widget _section(GymColors gc, String title, {String? trailing}) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 10, left: 2),
        child: Row(children: [
          Expanded(child: _kicker(gc, title.toUpperCase())),
          if (trailing != null) Text(trailing, style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textTertiary)),
        ]),
      );

  EatStyle get _style => fit.energyPlan?.style ?? EatStyle.anything;

  Widget _grid(List<FoodItem> foods) => SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 10,
          childAspectRatio: _tileShape(context),
        ),
        itemCount: foods.length,
        itemBuilder: (context, i) => _FoodTile(
          food: foods[i],
          fits: foods[i].suits(_style),
          onTap: () => _open(foods[i]),
          onLongPress: () => _open(foods[i], more: true),
        ),
      );

  Widget _boxGrid(List<FoodItem> foods) => GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 10,
          childAspectRatio: _tileShape(context),
        ),
        itemCount: foods.length,
        itemBuilder: (context, i) => _FoodTile(
          food: foods[i],
          onTap: () => _open(foods[i]),
          onLongPress: () => _open(foods[i], more: true),
        ),
      );

  Widget _cats(GymColors gc) => SizedBox(
        height: 92,
        child: ListView(
          key: const PageStorageKey('h-food-171'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          children: [
            _catChip(
              gc,
              selected: _dishes,
              label: t.readyDishes,
              art: FoodPlate(
                items: [
                  for (final s in const ['rice', 'chicken-breast', 'broccoli'])
                    ('asset:assets/food/$s.webp', s),
                ],
                size: 50,
              ),
              onTap: () => setState(() {
                _dishes = !_dishes;
                _cat = null;
                _group = null;
              }),
            ),
            const SizedBox(width: 6),
            for (final c in foodCatOrder) ...[
              Pressable(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _cat = _cat == c ? null : c;
                    _dishes = false;
                    _group = null;
                  });
                },
                scale: 0.93,
                child: SizedBox(
                  width: 70,
                  child: Column(children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        color: _cat == c ? gc.accentSoft : gc.bgRaised2,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: _cat == c ? gc.accent.withValues(alpha: 0.75) : Colors.transparent, width: 1.5),
                      ),
                      alignment: Alignment.center,
                      child: FoodSticker(photo: catPhoto(c), name: catName(c), size: 46, tilt: false, shadow: false),
                    ),
                    const SizedBox(height: 6),
                    Text(catName(c),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(11, weight: FontWeight.w700, color: _cat == c ? gc.accent : gc.textSecondary)),
                  ]),
                ),
              ),
              const SizedBox(width: 6),
            ],
            for (final g in fit.foodGroups) ...[
              GestureDetector(
                onLongPress: () => _groupMenu(g),
                child: _catChip(
                  gc,
                  selected: _group == g.id,
                  label: g.name,
                  art: _groupArt(gc, g),
                  onTap: () => setState(() {
                    _group = _group == g.id ? null : g.id;
                    _cat = null;
                    _dishes = false;
                  }),
                ),
              ),
              const SizedBox(width: 6),
            ],
          ],
        ),
      );

  Widget _groupArt(GymColors gc, FoodGroup g) {
    final withPhoto = [for (final f in fit.foodsInGroup(g.id)) if (f.photo.isNotEmpty) f];
    if (withPhoto.isNotEmpty) {
      return FoodSticker(photo: withPhoto.first.photo, name: withPhoto.first.name, size: 46, tilt: false, shadow: false);
    }
    return Text(g.name.characters.first.toUpperCase(),
        style: AppTheme.f(22, weight: FontWeight.w800, color: gc.textSecondary));
  }

  Future<void> _groupMenu(FoodGroup g) async {
    HapticFeedback.mediumImpact();
    final gc = context.gc;
    final action = await showAppSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          SheetTitle(g.name, subtitle: t.foodGroupCount(fit.foodsInGroup(g.id).length)),
          const SizedBox(height: 14),
          OptionGroup([
            OptionItem(t.measureRename,
                icon: PhosphorIconsRegular.pencilSimple, onTap: () => Navigator.of(sheet).pop('rename')),
            OptionItem(t.delete,
                icon: PhosphorIconsRegular.trash, danger: true, onTap: () => Navigator.of(sheet).pop('delete')),
          ]),
        ]),
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'rename') {
      final name = await askText(context, title: t.measureRename, initial: g.name);
      if (name != null) fit.renameFoodGroup(g.id, name);
    } else {
      final ok = await askConfirm(context,
          title: t.foodGroupDeleteTitle(g.name), body: t.foodGroupDeleteBody, confirmLabel: t.delete, danger: true);
      if (!ok) return;
      if (_group == g.id) _group = null;
      fit.deleteFoodGroup(g.id);
    }
    if (mounted) setState(() {});
  }

  Widget _catChip(GymColors gc,
          {required bool selected, required String label, required Widget art, required VoidCallback onTap}) =>
      Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        scale: 0.93,
        child: SizedBox(
          width: 70,
          child: Column(children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: selected ? gc.accentSoft : gc.bgRaised2,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: selected ? gc.accent.withValues(alpha: 0.75) : Colors.transparent, width: 1.5),
              ),
              alignment: Alignment.center,
              child: art,
            ),
            const SizedBox(height: 6),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(11, weight: FontWeight.w700, color: selected ? gc.accent : gc.textSecondary)),
          ]),
        ),
      );

  Widget _addedCard(GymColors gc) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          liveRegion: true,
          child: Row(children: [
            Icon(PhosphorIconsFill.checkCircle, size: 17, color: gc.sage),
            const SizedBox(width: 8),
            Expanded(
              child: Text(_moved ? t.mealLineAddedTo(mealInSentence(_meal), _dayWord) : t.foodAdded,
                  style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)),
            ),
          ]),
        ),
        const SizedBox(height: 4),
        for (final (i, a) in _added.indexed)
          Row(children: [
            Expanded(
              child: Text([a.name, a.amount].where((x) => x.isNotEmpty).join(', '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary)),
            ),
            Semantics(
              button: true,
              label: t.foodRemoveAdded(a.name),
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _takeBack(i),
                child: SizedBox(
                    width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 14, color: gc.textTertiary)),
              ),
            ),
          ]),
        if (_scanned) ...[
          const SizedBox(height: 6),
          GhostButton(label: t.packAnother, icon: PhosphorIconsRegular.barcode, onTap: _scan),
        ],
      ]);

  Widget _recipeRow(Recipe r, {bool fits = true}) => _FoodRow(
        badge: fits ? null : _OffStyle(_style),
        leading: FoodPlate(items: _plateOf(r.items), size: 40, photo: r.photo),
        title: r.name,
        detail: _dishDetail(r),
        onTap: () => _openRecipe(r),
      );

  Widget _searchBar(GymColors gc, String q) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    final tight = MediaQuery.sizeOf(context).width / scale < 230;
    final wide = tight && (q.isNotEmpty || _focus.hasFocus);
    Widget input = _SearchInput(
      key: _inputKey,
      controller: _query,
      focus: _focus,
      hint: t.searchFoodsHint,
      onChanged: (_) => setState(() {}),
      compact: wide,
    );
    if (tight) input = MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: input);
    final buttons = [
      RoundAction(
        label: t.scanRow,
        size: 48,
        onTap: _scan,
        child: Icon(PhosphorIconsRegular.barcode, size: 21, color: gc.text),
      ),
      const SizedBox(width: 8),
      RoundAction(
        label: t.newFood,
        size: 48,
        onTap: () => _create(q),
        child: Icon(PhosphorIconsBold.plus, size: 19, color: gc.text),
      ),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(child: input),
        if (!wide) ...[const SizedBox(width: 8), ...buttons],
      ]),
      if (wide) ...[const SizedBox(height: 8), Row(mainAxisAlignment: MainAxisAlignment.end, children: buttons)],
    ]);
  }

  bool _showWaiting = false;

  List<Widget> _waiting(GymColors gc) {
    final count = fit.waitingCodes.length;
    return [
      const SizedBox(height: 10),
      Semantics(
        button: true,
        expanded: _showWaiting,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _showWaiting = !_showWaiting),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(children: [
              Icon(PhosphorIconsRegular.barcode, size: 18, color: gc.textSecondary),
              const SizedBox(width: 10),
              Expanded(child: _kicker(gc, '${t.packWaitTitle.toUpperCase()} · $count')),
              Icon(_showWaiting ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown,
                  size: 13, color: gc.textTertiary),
            ]),
          ),
        ),
      ),
      if (_showWaiting) _WaitingPacks(onOpen: _openCode),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final q = _query.text.trim();
    final picking = widget.onPick != null;
    final grouped = _group != null;
    final browsing = q.isNotEmpty || _cat != null || _dishes || grouped;
    final recipes = _cat != null || grouped ? const <Recipe>[] : fit.searchRecipes(q);
    final dishes = _cat != null || grouped || (q.isEmpty && !_dishes) ? const <Recipe>[] : fit.searchDishes(q);
    final mine = _dishes ? const <FoodItem>[] : fit.searchFoods(q, cat: _cat, group: _group);
    final found = _dishes || grouped ? const <FoodItem>[] : _library(q);
    final style = _style;
    final library = [for (final f in found) if (f.suits(style)) f];
    final off = [for (final f in found) if (!f.suits(style)) f];
    final offDishes = {for (final d in FoodLibrary.dishes) if (!dishSuits(d, style)) '$kDishPrefix${d.id}'};
    final recents = browsing ? const <FoodItem>[] : fit.recentLibraryFoods;
    final foodsFirst = q.isNotEmpty && library.isNotEmpty;
    final fitDishes = [for (final r in dishes) if (!offDishes.contains(r.id)) r];
    final dishRows = [
      if (fitDishes.isNotEmpty) ...[
        _section(gc, t.readyDishes, trailing: _dishes && q.isEmpty ? '${fitDishes.length}' : null),
        for (final r in fitDishes) _recipeRow(r),
      ],
    ];
    final bare = recipes.isEmpty && dishes.isEmpty && mine.isEmpty && found.isEmpty;
    final line = picking || _cat != null || _dishes || grouped ? null : _line.read(q, nothing: q.isNotEmpty && bare);
    final nothing = line == null && browsing && recipes.isEmpty && dishes.isEmpty && mine.isEmpty && found.isEmpty;
    return _sheetSlivers(
      heightFactor: 0.92,
      controller: _scroll,
      footer: _added.isEmpty ? null : PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop()),
      context, [
      SheetTitle(picking
          ? t.prepAddIngredient
          : _moved
              ? t.mealLineAddTo(mealInSentence(_meal), _dayWord)
              : t.addToMeal(mealInSentence(_meal))),
      const SizedBox(height: 14),
      _searchBar(gc, q),
      if (!picking && q.isEmpty && _cat == null && !grouped && !_dishes && fit.lineUses < 2)
        _LineOffer(
          onTap: (example) => setState(() {
            _query.text = example;
            _query.selection = TextSelection.collapsed(offset: example.length);
          }),
        ),
      if (line != null) ...[const SizedBox(height: 14), _LineRow(line: line, onTap: () => _checkLine(q))],
      if (_added.isNotEmpty) ...[const SizedBox(height: 14), _addedCard(gc)],
      if (!browsing && fit.waitingCodes.isNotEmpty) ..._waiting(gc),
      if (q.isEmpty || _cat != null || _dishes || grouped) ...[const SizedBox(height: 14), _cats(gc)],
      if (fit.aiOn && fit.showEnergy && q.isEmpty && _cat == null && !grouped && !_dishes) ...[
        const SizedBox(height: 14),
        _FoodRow(
          leading: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: gc.accent.withValues(alpha: 0.14), shape: BoxShape.circle),
            child: Icon(PhosphorIconsRegular.sparkle, size: 17, color: gc.accent),
          ),
          title: t.mealAiRow,
          detail: t.mealAiRowHint,
          badge: BetaTag(t.sectionBeta, small: true),
          onTap: () {
            Navigator.of(context).pop();
            showMealAiSheet(context, _meal, onPick: widget.onPick);
          },
        ),
      ],
      if (recipes.isNotEmpty || (!picking && _cat == null && !grouped && q.isEmpty)) ...[
        _section(gc, t.savedMeals),
        if (!picking && _cat == null && !grouped && q.isEmpty)
          _FoodRow(
            leading: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: gc.accent.withValues(alpha: 0.14), shape: BoxShape.circle),
              child: Icon(PhosphorIconsBold.cookingPot, size: 17, color: gc.accent),
            ),
            title: t.dishNew,
            detail: t.dishNewHint,
            onTap: () {
              Navigator.of(context).pop();
              showDishEditor(context, meal: _meal);
            },
          ),
        for (final r in recipes) _recipeRow(r),
      ],
      if (!foodsFirst) ...dishRows,
      if (mine.isNotEmpty) ...[
        _section(gc, grouped ? (fit.foodGroupById(_group!)?.name ?? t.myFoods) : t.myFoods,
            trailing: grouped ? '${mine.length}' : null),
        _grid(mine),
      ],
      if (q.isEmpty && _cat == null && !grouped && !_dishes && fit.archivedFoods.isNotEmpty)
        _ArchivedFold(
          count: fit.archivedFoodList.length,
          open: fit.showArchivedFoods,
          onToggle: fit.toggleArchivedFoods,
          child: _boxGrid(fit.archivedFoodList),
        ),
      if (recents.isNotEmpty) ...[_section(gc, t.recentFoods), _grid(recents)],
      if (library.isNotEmpty) ...[
        _section(gc, _cat == null ? t.foodDatabase : catName(_cat!), trailing: '${library.length}'),
        _grid(library),
      ],
      if (foodsFirst) ...dishRows,
      if (off.isNotEmpty || fitDishes.length < dishes.length) ...[
        _section(gc, t.foodOffStyle(eatStyleName(style))),
        _grid(off),
        const SizedBox(height: 10),
        for (final r in dishes)
          if (offDishes.contains(r.id)) _recipeRow(r, fits: false),
      ],
      if (!browsing && recipes.isEmpty && mine.isEmpty && recents.isEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 22),
          child: Text(t.searchFoodsEmpty,
              textAlign: TextAlign.center, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
        ),
      if (nothing)
        Padding(
          padding: const EdgeInsets.only(top: 26),
          child: Column(children: [
            Text(t.searchFoodsNone(q),
                textAlign: TextAlign.center, style: AppTheme.s(13, color: gc.textSecondary, height: 1.45)),
            if (q.isNotEmpty) ...[
              const SizedBox(height: 14),
              PrimaryButton(
                label: t.createFoodNamed(q),
                height: 52,
                onTap: () => _create(q),
              ),
            ],
          ]),
        ),
      if (q.isNotEmpty && !nothing && line == null)
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Center(child: LinkButton(t.createFoodNamed(q), onTap: () => _create(q))),
        ),
      const SizedBox(height: 18),
      if (!picking)
        GhostButton(
          label: t.quickAdd,
          icon: PhosphorIconsBold.lightning,
          onTap: () {
            Navigator.of(context).pop();
            showQuickAddSheet(context, _meal);
          },
        ),
    ]);
  }
}

class _SearchInput extends StatelessWidget {
  const _SearchInput(
      {super.key, required this.controller, required this.focus, required this.hint, required this.onChanged, this.compact = false});

  final bool compact;

  final TextEditingController controller;
  final FocusNode? focus;
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: EdgeInsets.only(left: compact ? 14 : 16, right: compact ? 2 : 6),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(24)),
      child: Row(children: [
        if (!compact) ...[
          Icon(PhosphorIconsBold.magnifyingGlass, size: 16, color: gc.textSecondary),
          const SizedBox(width: 10),
        ],
        Expanded(
          child: TextField(
            controller: controller,
            focusNode: focus,
            onChanged: onChanged,
            textInputAction: TextInputAction.search,
            keyboardType: TextInputType.text,
            minLines: 1,
            maxLines: 3,
            style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text),
            cursorColor: gc.accent,
            decoration: InputDecoration(
              isCollapsed: true,
              border: InputBorder.none,
              hintText: hint,
              hintStyle: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textTertiary),
            ),
          ),
        ),
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, v, _) => v.text.isEmpty
              ? const SizedBox(width: 10)
              : Semantics(
                  button: true,
                  label: t.a11yClearSearch,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      controller.clear();
                      onChanged('');
                    },
                    child: SizedBox(
                      width: 38,
                      height: 48,
                      child: Icon(PhosphorIconsBold.xCircle, size: 18, color: gc.textTertiary),
                    ),
                  ),
                ),
        ),
      ]),
    );
  }
}

double _tileShape(BuildContext context) =>
    0.66 / (1 + math.max(0, MediaQuery.textScalerOf(context).scale(10) / 10 - 1) * 0.6);

class _FoodTile extends StatelessWidget {
  const _FoodTile({required this.food, required this.onTap, this.onLongPress, this.fits = true});

  final bool fits;

  final FoodItem food;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final f = food;
    final one = f.isLibrary && f.portion != null && f.portionGrams > 0;
    return Pressable(
      onTap: onTap,
      onLongPress: onLongPress,
      scale: 0.94,
      child: Column(children: [
        AspectRatio(
          aspectRatio: 1,
          child: Container(
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
            padding: const EdgeInsets.all(9),
            child: Stack(children: [
              Positioned.fill(
                child: LayoutBuilder(
                  builder: (context, c) =>
                      FoodSticker(photo: f.photo, name: f.name, size: c.maxWidth, tilt: false, shadow: false),
                ),
              ),
              if (!fits) PositionedDirectional(top: 0, end: 0, child: _OffStyle(fit.energyPlan!.style)),
            ]),
          ),
        ),
        const SizedBox(height: 6),
        Text(f.name,
            maxLines: 2,
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
            style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.text, height: 1.2)),
        const SizedBox(height: 2),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            [
              if (fit.showEnergy && f.missing.contains('k')) t.notKnown else if (fit.showEnergy) '${f.approx ? '≈ ' : ''}${_energy(one ? f.macros.kcal * f.portionGrams / f.grams : f.macros.kcal)}',
              if (one) portionName(f.portion!) else if (f.isLibrary || (f.code.isNotEmpty && f.grams == 100)) '100 ${_unitOf(f.liquid)}',
            ].join(' · '),
            maxLines: 1,
            style: AppTheme.f(10, weight: FontWeight.w600, color: gc.textTertiary),
          ),
        ),
      ]),
    );
  }
}

class _OffStyle extends StatelessWidget {
  const _OffStyle(this.style);

  final EatStyle style;

  @override
  Widget build(BuildContext context) => Icon(PhosphorIconsBold.prohibit,
      size: 15, color: context.gc.textTertiary, semanticLabel: t.foodOffStyle(eatStyleName(style)));
}

class _FoodRow extends StatelessWidget {
  const _FoodRow({required this.leading, required this.title, required this.detail, required this.onTap, this.badge});

  final Widget leading;
  final String title;
  final String detail;
  final VoidCallback onTap;
  final Widget? badge;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.fromLTRB(10, 9, 12, 9),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          SizedBox(width: 38, height: 38, child: Center(child: leading)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Flexible(
                  child: Text(title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                ),
                if (badge != null) ...[const SizedBox(width: 8), badge!],
              ]),
              const SizedBox(height: 2),
              Text(detail,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textSecondary)),
            ]),
          ),
          Icon(PhosphorIconsBold.plus, size: 15, color: gc.accent),
        ]),
      ),
    );
  }
}

typedef FoodLogged = void Function(FoodEntry entry, String amount);

Future<bool?> showLogFoodSheet(BuildContext context, FoodItem food, Meal meal,
        {ValueChanged<FoodEntry>? onPick, FoodEntry? initial, FoodLogged? onLogged, bool more = false, bool cooking = false}) =>
    _sheet<bool>(
        context,
        (_) => _LogFoodSheet(
            food: food, meal: meal, onPick: onPick, initial: initial, onLogged: onLogged, more: more, cooking: cooking));

class _AmountDial extends StatelessWidget {
  const _AmountDial({
    required this.value,
    required this.unit,
    required this.min,
    required this.max,
    required this.step,
    required this.onChanged,
    this.decimals = false,
    this.liquid,
  });

  final double value;
  final String unit;
  final double min;
  final double max;
  final double step;
  final bool decimals;
  final bool? liquid;
  final ValueChanged<double> onChanged;

  double get _k => liquid != null && fit.isLb ? _ozOf(liquid!) : 1;

  bool get _oz => _k != 1;

  double get _step => !_oz
      ? step
      : step <= 1
          ? 0.1
          : liquid!
              ? 0.5
              : 0.25;

  String get _unit => liquid == null ? unit : _amtUnit(liquid!);

  Future<void> _type(BuildContext context) async {
    final k = _k;
    final v = await askNumber(context, title: t.amountIn(_unit), initial: fmt(_round(value / k)), decimal: true);
    if (v != null && v > 0) onChanged(v * k);
  }

  double _round(double v) => _oz || decimals ? (v * 10).round() / 10 : v.roundToDouble();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final k = _k;
    final dec = decimals || _oz;
    final shown = dec ? fmt(_round(value / k)) : '${value.round()}';
    final lo = min / k, hi = max / k;
    return Column(children: [
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _type(context),
        child: Ltr(child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            RollingText(decimalText(shown), style: AppTheme.f(54, weight: FontWeight.w800, color: gc.text, height: 1.05)),
            const SizedBox(width: 8),
            Text(_unit, style: AppTheme.f(19, weight: FontWeight.w700, color: gc.textSecondary)),
            const SizedBox(width: 6),
            Icon(PhosphorIconsBold.pencilSimple, size: 13, color: gc.textTertiary),
          ],
        )),
      ),
      const SizedBox(height: 6),
      RulerPicker(
        value: (value / k).clamp(lo, hi).toDouble(),
        min: lo,
        max: hi,
        step: _step,
        majorEvery: 10,
        height: 72,
        label: (v) => dec ? fmt(_round(v)) : '${v.round()}',
        onChanged: (v) => onChanged(v * k),
      ),
    ]);
  }
}

class _LeftAfter extends StatelessWidget {
  const _LeftAfter({required this.adding, this.replacing});

  final Macros adding;
  final Macros? replacing;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final eaten = fit.totalOn(fit.nutritionDay);
    if (!eaten.knows('k')) return const SizedBox.shrink();
    final left = fit.leftAfter(adding, replacing: replacing ?? Macros.zero);
    final kcal = fit.energyOf(left.kcal);
    final over = kcal < 0;
    final protein = fit.trackerOn(Tracker.protein) && eaten.knows('p') && adding.knows('p') && left.protein > 0.5 ? left.protein : null;
    final text = over
        ? t.leftAfterOver(_energy(-left.kcal))
        : protein == null
            ? t.leftAfterKcal(_energy(left.kcal))
            : t.leftAfterBoth(_energy(left.kcal), '${protein.round()}');
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(over ? PhosphorIconsBold.warningCircle : PhosphorIconsBold.hourglassMedium,
            size: 12, color: over ? gc.warn : gc.textTertiary),
        const SizedBox(width: 5),
        Flexible(
          child: Text(text,
              textAlign: TextAlign.center,
              style: AppTheme.f(11.5, weight: FontWeight.w600, color: over ? gc.warn : gc.textTertiary)),
        ),
      ]),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      scale: 0.94,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? gc.accentSoft : gc.bgRaised2,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: selected ? gc.accent.withValues(alpha: 0.7) : Colors.transparent),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(label,
              style: AppTheme.f(12.5, weight: FontWeight.w700, color: selected ? gc.accent : gc.textSecondary)),
        ]),
      ),
    );
  }
}

class _ValueRows extends StatelessWidget {
  const _ValueRows({required this.per, required this.title, this.onEdit, this.approx = false});

  final Macros per;
  final String title;
  final VoidCallback? onEdit;
  final bool approx;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget row(String label, String value, Color dot) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(children: [
            Container(width: 7, height: 7, decoration: BoxDecoration(color: dot, shape: BoxShape.circle)),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary))),
            Text(value, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
          ]),
        );
    final missing = per.missing;
    String or(String key, String value) => missing.contains(key) && per.valueOf(key) <= 0
        ? t.notKnown
        : missing.contains(key)
            ? value.replaceFirst(' ', '+ ')
            : value;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: _kicker(gc, title.toUpperCase())),
          if (approx) ...[
            Icon(PhosphorIconsBold.approximateEquals, size: 12, color: gc.warn),
            const SizedBox(width: 4),
            Text(t.approxValues, style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.warn)),
            const SizedBox(width: 10),
          ],
          if (onEdit != null)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onEdit,
              child: Row(children: [
                Icon(PhosphorIconsBold.pencilSimple, size: 13, color: gc.accent),
                const SizedBox(width: 5),
                Text(t.editValues, style: AppTheme.f(12, weight: FontWeight.w800, color: gc.accent)),
              ]),
            ),
        ]),
        const SizedBox(height: 4),
        if (fit.showEnergy) row(sentenceCase(t.kcalLabel), or('k', _energy(per.kcal)), gc.text),
        row(sentenceCase(t.macroProtein), or('p', '${_g(per.protein)} g'), gc.protein),
        row(sentenceCase(t.macroCarbs), or('c', '${_g(per.carbs)} g'), gc.carbs),
        row(sentenceCase(t.macroFat), or('f', '${_g(per.fat)} g'), gc.fat),
        if (per.fiber > 0 || missing.contains('fi')) row(t.fiberLabel, or('fi', '${_g(per.fiber)} g'), gc.sage),
        if (per.sugar > 0 || missing.contains('su')) row(t.sugarLabel, or('su', '${_g(per.sugar)} g'), gc.warn),
        if (per.sodium > 0 || missing.contains('na')) row(t.sodiumLabel, or('na', '${per.sodium.round()} mg'), gc.info),
        if (per.chol > 0) row(t.cholesterolLabel, '${per.chol.round()} mg', gc.textSecondary),
        if (per.iron > 0) row(t.ironLabel, '${fmt((per.iron * 10).round() / 10)} mg', gc.danger),
        if (per.potassium > 0) row(t.potassiumLabel, '${per.potassium.round()} mg', gc.sage),
      ]),
    );
  }
}

class _FoodHero extends StatelessWidget {
  const _FoodHero({required this.photo, required this.name, this.size = 132, this.favId});

  final String photo;
  final String name;
  final double size;
  final String? favId;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SizedBox(
      height: size + 20,
      child: Stack(alignment: Alignment.center, children: [
        Container(
          width: size * 1.7,
          height: size * 1.25,
          decoration: BoxDecoration(
            gradient: RadialGradient(colors: [gc.accent.withValues(alpha: 0.16), gc.accent.withValues(alpha: 0)]),
          ),
        ),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.82, end: 1),
          duration: const Duration(milliseconds: 520),
          curve: Curves.easeOutBack,
          builder: (context, s, child) => Transform.scale(scale: s, child: child),
          child: FoodSticker(photo: photo, name: name, size: size),
        ),
        if (favId != null && favId!.isNotEmpty)
          Positioned(
            top: 0,
            right: 0,
            child: AnimatedBuilder(
              animation: fit,
              builder: (context, _) {
                final on = fit.isFavoriteFood(favId!);
                return RoundAction(
                  label: t.favouritesOnly,
                  size: 42,
                  onTap: () {
                    HapticFeedback.lightImpact();
                    fit.toggleFavoriteFood(favId!);
                  },
                  child: Icon(on ? PhosphorIconsFill.star : PhosphorIconsRegular.star,
                      size: 19, color: on ? gc.accent : gc.textSecondary),
                );
              },
            ),
          ),
      ]),
    );
  }
}

class _LogFoodSheet extends StatefulWidget {
  const _LogFoodSheet({required this.food, required this.meal, this.onPick, this.initial, this.onLogged, this.more = false, this.cooking = false});

  final ValueChanged<FoodEntry>? onPick;
  final FoodEntry? initial;
  final FoodLogged? onLogged;
  final bool more;
  final bool cooking;

  final FoodItem food;
  final Meal meal;

  @override
  State<_LogFoodSheet> createState() => _LogFoodSheetState();
}

List<double> _gramSteps(FoodItem f) => switch (f.cat) {
      FoodCat.spice => [1, 2, 5],
      FoodCat.oil || FoodCat.sauce => [5, 10, 15],
      FoodCat.nut => [15, 30, 50],
      FoodCat.grain || FoodCat.legume => [40, 60, 80],
      FoodCat.meat || FoodCat.fish || FoodCat.indian => [100, 150, 200],
      _ when f.liquid => [200, 330, 500],
      _ => [50, 100, 200],
    };

bool _fineGrams(FoodItem f) => f.cat == FoodCat.spice || f.cat == FoodCat.oil || f.cat == FoodCat.sauce;

String quarterText(double n) {
  final whole = n.floor();
  final part = switch (n - whole) { 0.25 => '¼', 0.5 => '½', 0.75 => '¾', _ => '' };
  return part.isEmpty ? decimalText(fmt(n)) : '${whole == 0 ? '' : whole}$part';
}

String spoonCount(FoodItem food, double n) {
  final big = isSpooned(food) && n >= 3 && (n * 2 / 3) == (n * 2 / 3).roundToDouble();
  return portionCount(big ? PortionKind.tbsp : food.portion!, big ? n / 3 : n);
}

String portionCount(PortionKind kind, double n) {
  if (n == n.roundToDouble()) return portionName(kind, n.round());
  if (kind == PortionKind.tsp || kind == PortionKind.tbsp) {
    return portionName(kind, 2).replaceFirst('2', quarterText(n));
  }
  final shown = decimalText(fmt(n));
  final two = portionName(kind, 2);
  return two.contains('2') ? two.replaceFirst('2', shown) : '$shown × ${portionName(kind)}';
}

class _PortionCounter extends StatelessWidget {
  const _PortionCounter({
    required this.value,
    required this.label,
    required this.onStep,
    required this.onType,
    required this.onPick,
    this.picks = const [0.5, 1, 2, 3, 4],
  });

  final double value;
  final String Function(double n) label;
  final ValueChanged<double> onStep;
  final VoidCallback onType;
  final ValueChanged<double> onPick;
  final List<double> picks;

  bool _is(double n) => (value - n).abs() < 0.01;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(children: [
      Row(children: [
        RoundAction(
          label: t.decrease,
          size: 48,
          bg: gc.bgRaised2,
          onTap: () => onStep(-1),
          child: Icon(PhosphorIconsBold.minus, size: 17, color: gc.text),
        ),
        Expanded(
          child: Semantics(
            button: true,
            hint: t.typeNumber,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onType,
              child: Container(
                constraints: const BoxConstraints(minHeight: 56),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(label(value),
                      style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, height: 1.1)),
                ),
              ),
            ),
          ),
        ),
        RoundAction(
          label: t.increase,
          size: 48,
          bg: gc.bgRaised2,
          onTap: () => onStep(1),
          child: Icon(PhosphorIconsBold.plus, size: 17, color: gc.text),
        ),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        for (final n in picks)
          Expanded(
            child: Semantics(
              button: true,
              selected: _is(n),
              label: label(n),
              excludeSemantics: true,
              child: Pressable(
                scale: 0.94,
                onTap: () {
                  HapticFeedback.selectionClick();
                  onPick(n);
                },
                child: Container(
                  height: 44,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _is(n) ? gc.accentSoft : gc.bgRaised2,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: _is(n) ? gc.accent.withValues(alpha: 0.6) : Colors.transparent),
                  ),
                  child: Text(quarterText(n),
                      style: AppTheme.f(15, weight: FontWeight.w800, color: _is(n) ? gc.accent : gc.text)),
                ),
              ),
            ),
          ),
      ]),
    ]);
  }
}

double steppedPortion(double now, double by, {double grain = 0.5}) =>
    math.max(grain, ((now + by * grain) / grain).round() * grain);

class _LogFoodSheetState extends State<_LogFoodSheet> {
  late Meal _meal = widget.meal;
  late FoodItem _food = widget.food;
  int _unit = 0;

  double get _one => _portionSize;

  late bool _counting = _startCounting;
  late bool _cooked = widget.initial != null
      ? widget.initial!.cooked > 0 && _food.canCook
      : !widget.cooking && !_counting && _food.canCook && (_food.cat == FoodCat.grain || _food.cat == FoodCat.legume);
  late double _grams = _initialGrams;
  late double _count = widget.initial?.servings ?? 1;
  late bool _more = widget.more;
  late bool _table = _startTable;

  late final bool _fine = inQuarters(_food);

  double get _each => _one * (_table ? 3 : 1);

  bool get _startTable {
    final e = widget.initial;
    if (e == null || !isSpooned(_food) || _one <= 0) return false;
    final n = e.totalGrams / _one / 3 * 2;
    return n >= 1.99 && (n - n.round()).abs() < 0.02;
  }

  void _useSpoon(bool table) {
    if (table == _table) return;
    HapticFeedback.selectionClick();
    setState(() {
      _table = table;
      _grams = _each;
    });
  }

  double get _portionSize {
    final f = _food;
    if (!f.byWeight) return 0;
    if (f.portions.isNotEmpty) return f.portions[_unit.clamp(0, f.portions.length - 1)].grams;
    if (f.isLibrary) return f.portion == null ? 0 : f.portionGrams;
    return f.serving.trim().isEmpty ? 0 : f.grams;
  }

  bool get _startCounting {
    if (!_food.byWeight) return true;
    if (_one <= 0) return false;
    final e = widget.initial;
    if (e == null) {
      final only = _food.portions.length == 1 ? _food.portions.first : null;
      return only?.name != kPackUnit || only!.grams <= (_food.liquid ? 350 : 100);
    }
    if (e.cooked > 0) return false;
    final n = e.totalGrams / _one;
    if (_fine && (n - kPinchShare).abs() < 0.01) return true;
    final parts = n * (_fine ? 4 : 2);
    return parts >= 0.99 && (parts - parts.round()).abs() < 0.02;
  }

  double get _initialGrams {
    final f = _food;
    if (!f.byWeight) return 0;
    final e = widget.initial;
    if (e != null) {
      final g = _cooked ? e.shownGrams : e.totalGrams;
      return _counting ? g : g.roundToDouble();
    }
    if (_counting) return _one;
    if (f.isLibrary) return _snapAmt(_cooked ? 150 : _gramSteps(f)[1], f.liquid);
    return f.grams.roundToDouble();
  }

  double get _rawGrams => _cooked ? _grams / _food.cookedYield : _grams;

  double get _servings => _food.byWeight ? _rawGrams / _food.grams : _count;

  double get _portions => _food.byWeight ? (_grams / _each * 1000).round() / 1000 : _count;

  void _setPortions(double n) => setState(() {
        if (_food.byWeight) {
          _grams = _each * n;
        } else {
          _count = n;
        }
      });

  void _step(double by) {
    HapticFeedback.selectionClick();
    _setPortions(steppedPortion(_portions, by, grain: _fine && _portions + by * 0.25 < 1.1 ? 0.25 : 0.5));
  }

  Future<void> _typePortions() async {
    final v = await askNumber(context, title: _food.name, initial: fmt(_portions), decimal: true);
    if (v != null && v > 0 && mounted) _setPortions(v);
  }

  String _countLabel(double n) {
    final kind = _table ? PortionKind.tbsp : (_food.isLibrary ? _food.portion : null);
    if (_fine && (n - kPinchShare).abs() < 0.01) return portionName(PortionKind.pinch);
    if (kind != null) return portionCount(kind, n);
    if (_food.portions.isNotEmpty) return packUnitText(_food.portions[_unit], n, liquid: _food.liquid);
    final unit = _food.serving.trim();
    return unit.isEmpty ? packUnitText(const FoodPortion(kServingUnit, 0), n) : decimalText(servingText(unit, n));
  }

  String get _amountText {
    if (_counting) return _countLabel(_portions);
    return [_amount(_grams, _food.liquid), if (_cooked) t.cookedLabel.toLowerCase()].join(' ');
  }

  void _switchMode() {
    HapticFeedback.selectionClick();
    setState(() {
      _counting = !_counting;
      if (_counting) {
        final raw = _rawGrams;
        _cooked = false;
        _grams = _one * math.max(1, (raw / _one * 2).round()) / 2;
      } else {
        _grams = _snapAmt(_grams, _food.liquid).roundToDouble();
      }
    });
  }

  List<double> get _presets => {
        if (_cooked)
          for (final g in const [100.0, 150.0, 200.0, 250.0, 300.0]) _snapAmt(g, _food.liquid)
        else ...[
          if (!_food.isLibrary) _food.grams.roundToDouble(),
          for (final g in _gramSteps(_food)) _fineGrams(_food) ? g : _snapAmt(g, _food.liquid),
        ],
      }.toList();

  void _useUnit(int i) {
    if (i == _unit) return;
    HapticFeedback.selectionClick();
    setState(() {
      _unit = i;
      _grams = _each;
    });
  }

  Future<void> _fixPack() async {
    final before = fit.numbersBefore(_food.code);
    final fixed = await showPackForm(context, _food.code, from: _food, fix: true);
    if (fixed == null || !mounted) return;
    setState(() {
      final weighed = _food.byWeight == fixed.byWeight;
      _food = fixed;
      if (_unit >= fixed.portions.length) _unit = 0;
      if (weighed && !_counting) return;
      _counting = _startCounting;
      _count = 1;
      _grams = _initialGrams;
    });
    await offerNumbers(context, fixed, before);
  }

  void _editValues() {
    if (_food.isPack) {
      _fixPack();
      return;
    }
    Navigator.of(context).pop();
    showFoodEditor(context, food: _food.isLibrary ? null : _food, from: _food.isLibrary ? _food : null, meal: _meal);
  }

  Future<void> _done() async {
    if (_servings <= 0) {
      HapticFeedback.heavyImpact();
      return;
    }
    final kcal = _food.macros.kcal * _servings;
    if (!await _sureAmount(context, grams: _grams, liquid: _food.liquid, kcal: kcal) || !mounted) return;
    final pick = widget.onPick;
    if (pick != null) {
      pick(fit.entryFor(_food, servings: _servings, meal: _meal, cooked: _cooked));
      Navigator.of(context).pop(true);
      return;
    }
    final amount = _amountText;
    final e = fit.logFood(_food, servings: _servings, meal: _meal, cooked: _cooked);
    Navigator.of(context).pop(true);
    final tell = widget.onLogged;
    tell == null ? _loggedToast(context, e) : tell(e, amount);
  }

  Widget _head(GymColors gc, String? detail) => Row(children: [
        FoodSticker(photo: _food.photo, name: _food.name, size: 64),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(_food.name,
                maxLines: _food.code.isEmpty ? 2 : 3,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text, height: 1.15)),
            if (detail != null && detail.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(detail,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            ],
          ]),
        ),
        const SizedBox(width: 8),
        _FavStar(_food.id),
      ]);

  Widget _counter(GymColors gc) => _PortionCounter(
        value: _portions,
        label: _countLabel,
        picks: _fine ? const [0.25, 0.5, 1, 2, 3] : const [0.5, 1, 2, 3, 4],
        onStep: _step,
        onType: _typePortions,
        onPick: _setPortions,
      );

  Widget _dial(GymColors gc) {
    final food = _food;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (food.canCook) ...[
        Center(
          child: SegToggle([
            SegOption(t.rawLabel, !_cooked, () => setState(() {
                  if (_cooked) _grams = (_grams / food.cookedYield / 5).round() * 5.0;
                  _cooked = false;
                })),
            SegOption(t.cookedLabel, _cooked, () => setState(() {
                  if (!_cooked) _grams = (_grams * food.cookedYield / 5).round() * 5.0;
                  _cooked = true;
                })),
          ]),
        ),
        const SizedBox(height: 4),
        Text(
          _cooked ? t.cookedHint(fmt(food.cookedYield)) : t.rawHint,
          textAlign: TextAlign.center,
          style: AppTheme.s(11.5, color: gc.textTertiary),
        ),
        const SizedBox(height: 8),
      ],
      _AmountDial(
        value: _grams,
        unit: _unitOf(food.liquid),
        liquid: food.liquid,
        min: 0,
        max: _fineGrams(food) ? 200 : food.liquid ? 2000 : 1000,
        step: _fineGrams(food) ? 1 : food.liquid ? 10 : 5,
        onChanged: (v) => setState(() => _grams = v),
      ),
      const SizedBox(height: 10),
      SingleChildScrollView(
        key: const PageStorageKey('h-food-1160'),
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          for (final g in _presets) ...[
            _QuickChip(
                label: _amount(g, food.liquid),
                selected: (g - _grams).abs() < 0.5,
                onTap: () => setState(() => _grams = g)),
            const SizedBox(width: 7),
          ],
        ]),
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final food = _food;
    final unit = _unitOf(food.liquid);
    final total = food.macros * _servings;
    final picking = widget.onPick != null;
    final both = food.byWeight && _one > 0;
    return _sheetFrame(
      context,
      [
        _head(gc, !_counting || food.byWeight && _amountText != _amount(_grams, food.liquid) ? (_counting ? _amount(_grams, food.liquid) : food.serving) : null),
        const SizedBox(height: 14),
        if (_counting && isSpooned(food)) ...[
          Center(
            child: SegToggle([
              SegOption(t.spoonTea, !_table, () => _useSpoon(false)),
              SegOption(t.spoonTable, _table, () => _useSpoon(true)),
            ]),
          ),
          const SizedBox(height: 10),
        ],
        if (_counting && food.portions.length > 1) ...[
          Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SegToggle([
                for (final (i, p) in food.portions.indexed) SegOption(packUnitName(p.name), i == _unit, () => _useUnit(i)),
              ]),
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (_counting) _counter(gc) else _dial(gc),
        if (both)
          Center(child: LinkButton(_counting ? t.foodUseAmount(_amtUnit(food.liquid) == 'g' ? t.unitGrams : _amtUnit(food.liquid)) : t.foodUsePortions, onTap: _switchMode))
        else
          const SizedBox(height: 12),
        _macroSummary(context, total),
        if (food.code.isNotEmpty) _PackNotes(food: food, onFix: _fixPack),
        if (!picking && fit.showFoodGoals && fit.showEnergy && !food.missing.contains('k'))
          _LeftAfter(adding: total, replacing: widget.initial?.total),
        if (!picking) ...[
          const SizedBox(height: 12),
          _MealPicker(value: _meal, onPick: (m) => setState(() => _meal = m)),
        ],
        const SizedBox(height: 8),
        Semantics(
          button: true,
          expanded: _more,
          child: Pressable(
            scale: 0.98,
            onTap: () => setState(() => _more = !_more),
            child: SizedBox(
              height: 48,
              child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Flexible(
                  child: Text(t.foodMore,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.textSecondary)),
                ),
                const SizedBox(width: 6),
                Icon(_more ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown, size: 12, color: gc.textSecondary),
              ]),
            ),
          ),
        ),
        if (_more) _FoodFacts(food: food, cooked: _cooked, unit: unit, onEdit: picking ? null : _editValues),
        if (_more && !picking && !food.isLibrary && !food.isPack) _ownLinks(gc),
      ],
      footer: PrimaryButton(
        label: widget.initial != null
            ? t.save
            : picking
                ? t.prepAddIngredient
                : fit.showEnergy && !food.missing.contains('k')
                    ? t.logAmount(_energy(total.kcal))
                    : t.logFood,
        onTap: _done,
      ),
    );
  }

  Widget _ownLinks(GymColors gc) {
    final food = _food;
    final archived = fit.archivedFoods.contains(food.id);
    return Wrap(alignment: WrapAlignment.center, children: [
      LinkButton(t.editFood, onTap: () {
        Navigator.of(context).pop();
        showFoodEditor(context, food: food);
      }, color: gc.textSecondary),
      if (fit.foods.any((x) => x.id == food.id))
        LinkButton(archived ? t.dishUnarchive : t.dishArchive, onTap: () {
          fit.setFoodArchived(food.id, !archived);
          Navigator.of(context).pop();
          if (!archived) {
            showNotchToast(context, t.foodArchivedToast,
                subtitle: food.name,
                icon: PhosphorIconsFill.archive,
                accent: gc.textSecondary,
                action: t.undo,
                onTap: () => fit.setFoodArchived(food.id, false));
          }
        }, color: gc.textSecondary),
    ]);
  }
}

class _FavStar extends StatelessWidget {
  const _FavStar(this.id);

  final String id;

  @override
  Widget build(BuildContext context) => id.isEmpty
      ? const SizedBox.shrink()
      : AnimatedBuilder(
          animation: fit,
          builder: (context, _) {
            final gc = context.gc;
            final on = fit.isFavoriteFood(id);
            return RoundAction(
              label: t.favouritesOnly,
              size: 44,
              onTap: () {
                HapticFeedback.lightImpact();
                fit.toggleFavoriteFood(id);
              },
              child: Icon(on ? PhosphorIconsFill.star : PhosphorIconsRegular.star,
                  size: 19, color: on ? gc.accent : gc.textSecondary),
            );
          },
        );
}

class _FoodFacts extends StatelessWidget {
  const _FoodFacts({required this.food, required this.cooked, required this.unit, this.onEdit});

  final FoodItem food;
  final bool cooked;
  final String unit;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final f = food;
    final m = f.macros;
    final per100 = f.byWeight ? m * (100 / f.grams) : m;
    final shown = cooked ? per100 * (1 / f.cookedYield) : per100;
    final split = [
      (m.protein * 4, gc.protein, t.macroProtein),
      (m.carbs * 4, gc.carbs, t.macroCarbs),
      (m.fat * 9, gc.fat, t.macroFat),
    ];
    final sum = split.fold(0.0, (s, p) => s + p.$1);
    Widget legend((double, Color, String) p) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Container(width: 8, height: 8, decoration: BoxDecoration(color: p.$2, shape: BoxShape.circle)),
              const SizedBox(width: 6),
              Flexible(
                child: Text(sentenceCase(p.$3),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(11.5, weight: FontWeight.w700, color: gc.textSecondary)),
              ),
            ]),
            const SizedBox(height: 3),
            Text('${(p.$1 / sum * 100).round()} %', style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
          ]),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _ValueRows(
        per: shown,
        title: !f.byWeight
            ? t.perServingShort
            : cooked
                ? '${t.per100(unit)} · ${t.cookedLabel.toLowerCase()}'
                : t.per100(unit),
        approx: f.approx,
        onEdit: onEdit,
      ),
      if (sum > 0 && fit.showEnergy && !const ['p', 'c', 'f'].any(f.missing.contains)) ...[
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _kicker(gc, t.energySplit.toUpperCase()),
            const SizedBox(height: 12),
            _SplitBar(parts: [for (final p in split) (p.$1, p.$2)]),
            const SizedBox(height: 12),
            Row(children: [for (final p in split) legend(p)]),
          ]),
        ),
      ],
      if (m.fat >= 1 && m.hasFatTypes) ...[const SizedBox(height: 12), _FatTypesCard(of: m)],
      if (m.protein >= 5 && m.aminoScores.isNotEmpty) ...[const SizedBox(height: 12), _QualityCard(of: m)],
      const SizedBox(height: 8),
    ]);
  }
}

Future<void> showEntrySheet(BuildContext context, FoodEntry entry) =>
    _sheet<void>(context, (_) => _EntrySheet(entry: entry));

class _EntrySheet extends StatefulWidget {
  const _EntrySheet({required this.entry});

  final FoodEntry entry;

  @override
  State<_EntrySheet> createState() => _EntrySheetState();
}

class _EntrySheetState extends State<_EntrySheet> {
  late double _servings = widget.entry.servings;
  late Meal _meal = widget.entry.meal;
  late DateTime _day = dayOf(widget.entry.at);

  String _dayName(DateTime d) {
    final today = todayDate();
    if (d == today) return t.nutritionToday;
    if (d == shiftDays(today, -1)) return t.nutritionYesterday;
    return t.longDate(d);
  }

  Future<void> _pickDay() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _day,
      firstDate: DateTime(now.year - 5),
      lastDate: shiftDays(todayDate(), NutritionState.kNutritionDaysAhead),
    );
    if (picked != null && mounted) setState(() => _day = DateTime(picked.year, picked.month, picked.day));
  }

  FoodEntry get _live {
    for (final e in fit.foodLog) {
      if (e.id == widget.entry.id) return e;
    }
    return widget.entry;
  }

  double get _scale => _live.cooked > 0 ? _live.cooked : 1;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final e = _live;
    final name = e.name.isEmpty ? t.quickAdd : e.name;
    final unit = _unitOf(e.liquid);
    if (e.isDish) return _dish(context, e);
    return _sheetFrame(context, [
      if (e.foodId.isNotEmpty)
        _FoodHero(
          photo: fit.photoForEntry(e),
          name: e.name,
          size: 112,
          favId: fit.foodById(e.foodId) == null ? null : e.foodId,
        )
      else
        Center(
          child: Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(color: gc.warn.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(16)),
            child: Icon(PhosphorIconsFill.lightning, size: 30, color: gc.warn),
          ),
        ),
      const SizedBox(height: 6),
      SheetTitle(name, subtitle: e.cooked > 0 ? t.cookedLabel : null),
      const SizedBox(height: 14),
      if (e.grams > 0)
        _AmountDial(
          value: (_servings * e.grams * _scale).roundToDouble(),
          unit: unit,
          liquid: e.liquid,
          min: 0,
          max: e.liquid ? 2000 : 1000,
          step: e.liquid ? 10 : 5,
          onChanged: (v) => setState(() => _servings = v / _scale / e.grams),
        )
      else
        _AmountDial(
          value: _servings,
          unit: t.servingsUnit,
          min: 0,
          max: 10,
          step: 0.5,
          decimals: true,
          onChanged: (v) => setState(() => _servings = v),
        ),
      const SizedBox(height: 14),
      _macroSummary(context, e.per * _servings),
      _GapNote([e]),
      const SizedBox(height: 12),
      _ValueRows(
        per: e.grams > 0 ? e.per * (100 / e.grams) : e.per,
        title: e.grams > 0 ? t.per100(unit) : t.perServingShort,
        onEdit: () => showEntryValuesSheet(context, e),
      ),
      ..._place(context, e, name),
    ]);
  }

  Widget _dish(BuildContext context, FoodEntry e) {
    final gc = context.gc;
    final items = [
      for (final p in e.parts) p.copyWith(servings: p.servings * _servings),
    ];
    return _sheetFrame(context, [
      Center(child: FoodPlate(items: _plateOf(e.parts), size: 112, photo: fit.dishPhoto(e))),
      const SizedBox(height: 12),
      SheetTitle(e.name),
      const SizedBox(height: 14),
      _PortionCounter(
        value: _servings,
        label: fit.dishServings,
        onStep: (by) => setState(() => _servings = steppedPortion(_servings, by)),
        onType: () async {
          final v = await askNumber(context, title: t.servingsLabel, initial: fmt(_servings), decimal: true);
          if (v != null && v > 0 && mounted) setState(() => _servings = v.clamp(0.1, 40).toDouble());
        },
        onPick: (n) => setState(() => _servings = n),
      ),
      const SizedBox(height: 14),
      _macroSummary(context, e.per * _servings),
      _GapNote([e]),
      const SizedBox(height: 16),
      _kicker(gc, t.dishIngredients.toUpperCase()),
      const SizedBox(height: 8),
      for (final i in items) _IngredientRow(i),
      ..._place(context, e, e.name),
    ]);
  }

  List<Widget> _place(BuildContext context, FoodEntry e, String name) {
    final gc = context.gc;
    return [
      const SizedBox(height: 14),
      _MealPicker(value: _meal, onPick: (m) => setState(() => _meal = m)),
      const SizedBox(height: 10),
      ToolRow(
        label: t.entryDay,
        control: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _pickDay,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(_dayName(_day), style: AppTheme.f(14, weight: FontWeight.w800, color: gc.accent)),
            const SizedBox(width: 6),
            Icon(PhosphorIconsBold.calendarBlank, size: 15, color: gc.accent),
          ]),
        ),
      ),
      const SizedBox(height: 18),
      PrimaryButton(
        label: t.save,
        onTap: () async {
          if (_servings <= 0) {
            HapticFeedback.heavyImpact();
            return;
          }
          final sure = _servings == e.servings ||
              await _sureAmount(context,
                  grams: _servings * e.grams * _scale, liquid: e.liquid, kcal: e.per.kcal * _servings);
          if (!sure || !context.mounted) return;
          final was = dayOf(e.at);
          fit.updateEntry(e.id, servings: _servings, meal: _meal);
          if (_day != was) fit.moveEntryToDay(e.id, _day);
          Navigator.of(context).pop();
          if (_day != was) {
            showNotchToast(
              context,
              t.movedToDay,
              subtitle: _dayName(_day),
              icon: PhosphorIconsFill.calendarCheck,
              accent: gc.accent,
              action: t.undo,
              onTap: () => fit.moveEntryToDay(e.id, was),
            );
          }
        },
      ),
      const SizedBox(height: 8),
      Wrap(alignment: WrapAlignment.center, children: [
        LinkButton(t.repeatEntry, onTap: () {
            final copy = fit.repeatEntry(e.copyWith(servings: _servings));
            Navigator.of(context).pop();
            if (copy != null) _loggedToast(context, copy);
          }, color: gc.textSecondary),
        if (e.foodId.isEmpty && !e.isDish && e.name.trim().isNotEmpty)
          LinkButton(t.saveToMyFoods, onTap: () {
              final food = fit.promoteEntry(e.id);
              Navigator.of(context).pop();
              if (food == null) return;
              HapticFeedback.lightImpact();
              showNotchToast(context, t.savedToMyFoods,
                  subtitle: food.name, icon: PhosphorIconsFill.bookmarkSimple, accent: gc.sage);
            }, color: gc.textSecondary),
        LinkButton(t.delete, onTap: () {
            final gone = fit.removeEntry(e.id);
            Navigator.of(context).pop();
            if (gone == null) return;
            showNotchToast(
              context,
              t.entryRemoved,
              subtitle: name,
              icon: PhosphorIconsRegular.trash,
              accent: gc.danger,
              action: t.undo,
              onTap: () => fit.restoreEntry(gone),
            );
          }, color: gc.danger),
      ]),
    ];
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow(this.entry, {this.onTap, this.onRemove});

  final FoodEntry entry;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final name = entry.name.isEmpty ? t.quickAdd : entry.name;
    final row = Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        FoodSticker(photo: fit.photoForEntry(entry), name: entry.name, size: 36, tilt: false, shadow: false),
        const SizedBox(width: 10),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
            Text(
              _detailOf([_servingLine(entry, fit.foodById(entry.foodId)), fit.energyOfMacros(entry.total)]),
              style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textSecondary),
            ),
          ]),
        ),
        if (onRemove != null)
          IconButton(
            tooltip: t.foodRemoveAdded(name),
            onPressed: onRemove,
            icon: Icon(PhosphorIconsBold.x, size: 15, color: gc.textTertiary),
          )
        else
          const SizedBox(width: 12),
      ]),
    );
    return onTap == null ? row : Pressable(onTap: onTap!, scale: 0.98, child: row);
  }
}

Future<void> showEntryValuesSheet(BuildContext context, FoodEntry entry, {ValueChanged<Macros>? onSave}) =>
    _sheet<void>(context, (_) => _EntryValuesSheet(entry: entry, onSave: onSave));

class _EntryValuesSheet extends StatefulWidget {
  const _EntryValuesSheet({required this.entry, this.onSave});

  final FoodEntry entry;
  final ValueChanged<Macros>? onSave;

  @override
  State<_EntryValuesSheet> createState() => _EntryValuesSheetState();
}

class _EntryValuesSheetState extends State<_EntryValuesSheet> {
  late final double _k = widget.entry.grams > 0 ? 100 / widget.entry.grams : 1;
  late final _shown = widget.entry.per * _k;
  late final _name = TextEditingController(text: widget.entry.name);
  late final _kcal = TextEditingController(text: _seed(fit.energyOf(_shown.kcal).toDouble()));
  late final _p = TextEditingController(text: _seed(_shown.protein));
  late final _start = [for (final c in [_kcal, _p, _c, _f]) c.text];

  Set<String> get _stillMissing {
    final fields = {'k': _kcal, 'p': _p, 'c': _c, 'f': _f}.entries.toList();
    final typed = {for (final (i, e) in fields.indexed) if (e.value.text.trim().isNotEmpty && e.value.text != _start[i]) e.key};
    final whole = const {'p', 'c', 'f'}.every((k) => typed.contains(k) || widget.entry.per.knows(k));
    return {
      for (final k in widget.entry.per.missing)
        if (!typed.contains(k) && !(k == 'k' && whole)) k,
    };
  }

  late final _c = TextEditingController(text: _seed(_shown.carbs));
  late final _f = TextEditingController(text: _seed(_shown.fat));

  @override
  void dispose() {
    for (final c in [_name, _kcal, _p, _c, _f]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final e = widget.entry;
    final old = e.per;
    return _sheetFrame(context, [
      SheetTitle(t.editValues, subtitle: e.grams > 0 ? t.per100(_unitOf(e.liquid)) : t.perServingShort),
      const SizedBox(height: 16),
      _TextInput(controller: _name, hint: t.foodNameHint, label: t.nameLabel),
      const SizedBox(height: 10),
      _MacroInputs(kcal: _kcal, protein: _p, carbs: _c, fat: _f, hint: e.per.missing.isEmpty ? '0' : '–'),
      const SizedBox(height: 10),
      Text(t.editValuesHint, textAlign: TextAlign.center, style: AppTheme.s(11.5, color: context.gc.textTertiary, height: 1.4)),
      const SizedBox(height: 18),
      PrimaryButton(
        label: t.save,
        onTap: () {
          final m = _macrosOf(_kcal, _p, _c, _f) * (1 / _k);
          final next = Macros(
            kcal: m.kcal,
            protein: m.protein,
            carbs: m.carbs,
            fat: m.fat,
            fiber: old.fiber,
            sugar: old.sugar,
            sodium: old.sodium,
            chol: old.chol,
            iron: old.iron,
            potassium: old.potassium,
            animal: old.protein <= 0 ? 0 : old.animal / old.protein * m.protein,
            sat: old.sat,
            trans: old.trans,
            mono: old.mono,
            poly: old.poly,
            aminoProtein: old.protein <= 0 ? 0 : old.aminoProtein / old.protein * m.protein,
            amino: old.protein <= 0 ? const [] : [for (final a in old.amino) a / old.protein * m.protein],
          ).lacking(_stillMissing);
          if (next.isEmpty) {
            HapticFeedback.heavyImpact();
            return;
          }
          final tell = widget.onSave;
          tell == null ? fit.editEntryValues(e.id, name: _name.text, per: next) : tell(next);
          Navigator.of(context).pop();
        },
      ),
    ]);
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField(
      {required this.label, required this.controller, required this.color, this.suffix = 'g', this.hint = '0'});

  final String label;
  final TextEditingController controller;
  final Color color;
  final String suffix;
  final String hint;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        FitText(label, style: AppTheme.f(9.5, weight: FontWeight.w700, color: color, letterSpacing: 0.9)),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
              style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text),
              cursorColor: color,
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: hint,
                hintStyle: AppTheme.f(hint == '0' ? 19 : 15, weight: FontWeight.w800, color: gc.textTertiary),
                contentPadding: const EdgeInsets.only(top: 4),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 3),
            child: Text(suffix, style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textSecondary)),
          ),
        ]),
      ]),
    );
  }
}

double _read(TextEditingController c) => double.tryParse(c.text.trim().replaceAll(',', '.')) ?? 0;

String _seed(double v) => v <= 0 ? '' : fmt((v * 10).round() / 10);

class _MacroInputs extends StatelessWidget {
  const _MacroInputs({required this.kcal, required this.protein, required this.carbs, required this.fat, this.hint = '0'});

  final String hint;

  final TextEditingController kcal, protein, carbs, fat;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(children: [
      Row(children: [
        if (fit.showEnergy) ...[
          Expanded(
            child: _NumberField(
                label: fit.energyUnit.toUpperCase(), controller: kcal, color: gc.text, suffix: fit.energyUnit, hint: hint),
          ),
          const SizedBox(width: 8),
        ],
        Expanded(child: _NumberField(label: t.macroProtein, controller: protein, color: gc.protein, hint: hint)),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(child: _NumberField(label: t.macroCarbs, controller: carbs, color: gc.carbs, hint: hint)),
        const SizedBox(width: 8),
        Expanded(child: _NumberField(label: t.macroFat, controller: fat, color: gc.fat, hint: hint)),
      ]),
      ListenableBuilder(
        listenable: Listenable.merge([kcal, protein, carbs, fat]),
        builder: (context, _) {
          final est = fit.energyOf(_read(protein) * 4 + _read(carbs) * 4 + _read(fat) * 9);
          final typed = _read(kcal);
          final off = fit.showEnergy && est > 0 && (typed <= 0 || ((est - typed).abs() > 40 && (est - typed).abs() / est > 0.25));
          return AnimatedSize(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: !off
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Row(children: [
                      Icon(PhosphorIconsBold.calculator, size: 14, color: typed > 0 ? gc.warn : gc.textTertiary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(t.kcalFromMacros('$est ${fit.energyUnit}'),
                            style: AppTheme.f(12, weight: FontWeight.w600, color: typed > 0 ? gc.warn : gc.textSecondary)),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          kcal.text = '$est';
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          child: Text(t.useValue, style: AppTheme.f(12.5, weight: FontWeight.w800, color: gc.accent)),
                        ),
                      ),
                    ]),
                  ),
          );
        },
      ),
    ]);
  }
}

Macros _macrosOf(
  TextEditingController k,
  TextEditingController p,
  TextEditingController c,
  TextEditingController f, {
  TextEditingController? fiber,
  TextEditingController? sugar,
  TextEditingController? sodium,
  TextEditingController? chol,
  TextEditingController? sat,
  TextEditingController? trans,
  TextEditingController? mono,
  TextEditingController? poly,
  TextEditingController? iron,
  TextEditingController? potassium,
}) {
  final protein = _read(p), carbs = _read(c), fat = _read(f);
  var kcal = fit.kcalFromShown(_read(k));
  if (kcal <= 0) kcal = protein * 4 + carbs * 4 + fat * 9;
  return Macros(
    kcal: kcal,
    protein: protein,
    carbs: carbs,
    fat: fat,
    fiber: fiber == null ? 0 : _read(fiber),
    sugar: sugar == null ? 0 : _read(sugar),
    sodium: sodium == null ? 0 : _read(sodium),
    chol: chol == null ? 0 : _read(chol),
    sat: sat == null ? 0 : _read(sat),
    trans: trans == null ? 0 : _read(trans),
    mono: mono == null ? 0 : _read(mono),
    poly: poly == null ? 0 : _read(poly),
    iron: iron == null ? 0 : _read(iron),
    potassium: potassium == null ? 0 : _read(potassium),
  );
}

Future<void> showQuickAddSheet(BuildContext context, Meal meal, {AiFoodPick? pick}) =>
    _sheet<void>(context, (_) => _QuickAddSheet(meal: meal, pick: pick), keep: true);

class _QuickAddSheet extends StatefulWidget {
  const _QuickAddSheet({required this.meal, this.pick});

  final Meal meal;
  final AiFoodPick? pick;

  @override
  State<_QuickAddSheet> createState() => _QuickAddSheetState();
}

class _QuickAddSheetState extends State<_QuickAddSheet> {
  final _name = TextEditingController();
  final _kcal = TextEditingController();
  final _p = TextEditingController();
  final _c = TextEditingController();
  final _f = TextEditingController();
  final _amount = TextEditingController();
  late Meal _meal = widget.meal;
  bool _per100 = false;

  @override
  void initState() {
    super.initState();
    final f = widget.pick?.food;
    if (f == null) return;
    String v(double? x) => _seed(x ?? 0);
    _name.text = f.name;
    final g = f.grams;
    _per100 = f.per100 || g == null;
    _kcal.text = f.kcal == null ? '' : _seed(fit.energyOf(f.kcal!).toDouble());
    _p.text = v(f.protein);
    _c.text = v(f.carbs);
    _f.text = v(f.fat);
    if (_per100 && g != null && g > 0) _amount.text = _seed(g / (fit.isLb ? _ozOf(false) : 1));
  }

  @override
  void dispose() {
    for (final c in [_name, _kcal, _p, _c, _f, _amount]) {
      c.dispose();
    }
    super.dispose();
  }

  void _setPer100(bool on) {
    if (on == _per100) return;
    HapticFeedback.selectionClick();
    setState(() => _per100 = on);
  }

  Future<void> _log() async {
    var macros = _macrosOf(_kcal, _p, _c, _f);
    var grams = 0.0;
    if (_per100) {
      grams = _read(_amount) * (fit.isLb ? _ozOf(false) : 1);
      macros = grams > 0 ? macros * (grams / 100) : Macros.zero;
    }
    if (!await _sureAmount(context, grams: grams, kcal: macros.kcal) || !mounted) return;
    final e = fit.logQuick(_name.text, macros, meal: _meal);
    if (e == null) {
      HapticFeedback.heavyImpact();
      return;
    }
    Navigator.of(context).pop();
    _loggedToast(context, e);
  }

  @override
  Widget build(BuildContext context) => KeepTyped(watch: [_name, _kcal, _p, _c, _f, _amount], read: () => [for (final c in [_name, _kcal, _p, _c, _f, _amount]) c.text].join('|'), onSave: _log, child: _form(context));

  Widget _form(BuildContext context) {
    return _sheetFrame(context, [
      SheetTitle(t.quickAdd, subtitle: t.quickAddHint),
      const SizedBox(height: 18),
      _TextInput(controller: _name, hint: t.quickAddName),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(
          child: Text(_per100 ? t.per100(_unitOf(false)).toUpperCase() : t.perServing,
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: context.gc.textTertiary, letterSpacing: 1.4)),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SegToggle([
              SegOption(t.perServingShort, !_per100, () => _setPer100(false)),
              SegOption('100 ${_unitOf(false)}', _per100, () => _setPer100(true)),
            ], hPad: 11, vPad: 5, fontSize: 11.5),
          ),
        ),
      ]),
      const SizedBox(height: 8),
      _MacroInputs(kcal: _kcal, protein: _p, carbs: _c, fat: _f),
      AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: _per100
            ? Padding(
                padding: const EdgeInsets.only(top: 8),
                child: _NumberField(
                    label: t.quickAddAmount.toUpperCase(),
                    controller: _amount,
                    color: context.gc.textTertiary,
                    suffix: _amtUnit(false)),
              )
            : const SizedBox(width: double.infinity),
      ),
      const SizedBox(height: 12),
      _MealPicker(value: _meal, onPick: (m) => setState(() => _meal = m)),
      const SizedBox(height: 18),
      PrimaryButton(label: t.logFood, onTap: _log),
    ]);
  }
}

class _TextInput extends StatelessWidget {
  const _TextInput({required this.controller, required this.hint, this.label});

  final TextEditingController controller;
  final String hint;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (label != null)
          Text(label!, style: AppTheme.f(9.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 0.9)),
        TextField(
          controller: controller,
          textCapitalization: TextCapitalization.sentences,
          style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text),
          cursorColor: gc.accent,
          decoration: InputDecoration(
            isDense: true,
            border: InputBorder.none,
            hintText: hint,
            hintStyle: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.textTertiary),
            contentPadding: const EdgeInsets.only(top: 4),
          ),
        ),
      ]),
    );
  }
}

Future<FoodItem?> showFoodEditor(
  BuildContext context, {
  FoodItem? food,
  FoodItem? from,
  Meal? meal,
  bool asShake = false,
  String name = '',
  AiFoodPick? pick,
}) =>
    _sheet<FoodItem?>(
        context, (_) => _FoodEditor(food: food, from: from, meal: meal, asShake: asShake, name: name, pick: pick), keep: true);

class _PhotoChoice extends StatelessWidget {
  const _PhotoChoice({
    required this.photo,
    required this.name,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String? photo;
  final String name;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ready = photo != null;
    return Opacity(
      opacity: ready ? 1 : 0.4,
      child: Pressable(
        onTap: ready ? onTap : () {},
        child: Column(children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: 74,
            height: 74,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: gc.bgRaised2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: selected ? gc.accent : gc.border, width: selected ? 2 : 1),
            ),
            child: ready
                ? FoodSticker(photo: photo!, name: name, size: 60, tilt: false, shadow: false)
                : Icon(PhosphorIconsRegular.scissors, size: 22, color: gc.textTertiary),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: AppTheme.f(12,
                  weight: selected ? FontWeight.w800 : FontWeight.w600, color: selected ? gc.text : gc.textSecondary)),
        ]),
      ),
    );
  }
}

class _FoodEditor extends StatefulWidget {
  const _FoodEditor({this.food, this.from, this.meal, this.asShake = false, this.name = '', this.pick});

  final FoodItem? food;
  final FoodItem? from;
  final Meal? meal;
  final bool asShake;
  final String name;
  final AiFoodPick? pick;

  @override
  State<_FoodEditor> createState() => _FoodEditorState();
}

mixin _StickerDrafts<T extends StatefulWidget> on State<T> {
  bool _working = false;
  String? _cutPhoto;
  String? _plainPhoto;
  CutoutDraft? _draft;

  String get _photoKind;
  String get _photo;
  set _photo(String v);
  bool _owned(String? p);

  void _dropDrafts({String? keep}) {
    for (final p in [_cutPhoto, _plainPhoto]) {
      if (p != null && p != keep && _owned(p)) MediaStore.delete(p);
    }
    _cutPhoto = null;
    _plainPhoto = null;
  }

  Future<void> _pick() async {
    final source = await pickPhotoSource(context);
    if (source == null) return;
    final shot = await ImagePicker().pickImage(source: source, maxWidth: 1400, maxHeight: 1400, imageQuality: 92);
    if (shot == null || !mounted) return;
    final bytes = await shot.readAsBytes();
    if (!mounted) return;
    setState(() => _working = true);
    final draftFuture = prepareCutout(bytes);
    final plain = await makeSticker(bytes, cutout: false);
    final draft = await draftFuture;
    final cut = draft != null && draft.found ? await renderSticker(draft, draft.mask) : null;
    final cutSaved = cut == null ? null : await MediaStore.saveBytes(_photoKind, 'png', cut);
    final plainSaved = plain == null ? null : await MediaStore.saveBytes(_photoKind, 'png', plain.png);
    if (!mounted) {
      for (final p in [cutSaved, plainSaved]) {
        if (p != null) MediaStore.delete(p);
      }
      return;
    }
    _dropDrafts();
    setState(() {
      _draft = draft;
      _cutPhoto = cutSaved;
      _plainPhoto = plainSaved;
      _photo = cutSaved ?? plainSaved ?? _photo;
      _working = false;
    });
  }

  Future<void> _retouch() async {
    final draft = _draft;
    if (draft == null || _working) return;
    final out = await showCutoutEditor(context, draft);
    if (out == null || !mounted) return;
    final saved = await MediaStore.saveBytes(_photoKind, 'png', out.png);
    if (saved == null) return;
    if (!mounted) {
      MediaStore.delete(saved);
      return;
    }
    final old = _cutPhoto;
    setState(() {
      _draft = draft.withMask(out.mask);
      _cutPhoto = saved;
      _photo = saved;
    });
    if (old != null && _owned(old)) MediaStore.delete(old);
  }

  void _choose(String? photo) {
    if (photo == null || photo == _photo) return;
    HapticFeedback.selectionClick();
    setState(() => _photo = photo);
  }

  Widget _photoChoices(String name) {
    final gc = context.gc;
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        _PhotoChoice(
          photo: _cutPhoto,
          name: name,
          label: t.cutoutTry,
          selected: _cutPhoto != null && _photo == _cutPhoto,
          onTap: () => _choose(_cutPhoto),
        ),
        const SizedBox(width: 14),
        _PhotoChoice(
          photo: _plainPhoto,
          name: name,
          label: t.cutoutKeep,
          selected: _photo == _plainPhoto,
          onTap: () => _choose(_plainPhoto),
        ),
      ]),
      if (_draft != null) ...[
        const SizedBox(height: 12),
        Pressable(
          onTap: _retouch,
          scale: 0.95,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration:
                BoxDecoration(color: gc.accent.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(100)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(PhosphorIconsBold.paintBrush, size: 14, color: gc.accent),
              const SizedBox(width: 7),
              Text(_draft!.found ? t.cutoutEdit : t.cutoutByHand,
                  style: AppTheme.f(12.5, weight: FontWeight.w800, color: gc.accent)),
            ]),
          ),
        ),
      ],
    ]);
  }
}

class _FoodEditorState extends State<_FoodEditor> with _StickerDrafts {
  late final FoodItem? _base = widget.food ?? widget.from;
  late final _name = TextEditingController(text: _base?.name ?? widget.name.trim());
  late final _serving = TextEditingController(text: _base?.serving ?? '');
  late final _grams = TextEditingController(text: _seed((_base?.grams ?? 0) / _k));
  late bool _liquid = _base?.liquid ?? false;

  double get _k => fit.isLb ? _ozOf(_liquid) : 1;
  late final _kcal = TextEditingController(text: _seed(fit.energyOf(_base?.macros.kcal ?? 0).toDouble()));
  late final _fi = TextEditingController(text: _seed(_base?.macros.fiber ?? 0));
  late final _su = TextEditingController(text: _seed(_base?.macros.sugar ?? 0));
  late final _na = TextEditingController(text: _seed(_base?.macros.sodium ?? 0));
  late final _chol = TextEditingController(text: _seed(_base?.macros.chol ?? 0));
  late final _sat = TextEditingController(text: _seed(_base?.macros.sat ?? 0));
  late final _trans = TextEditingController(text: _seed(_base?.macros.trans ?? 0));
  late final _mono = TextEditingController(text: _seed(_base?.macros.mono ?? 0));
  late final _poly = TextEditingController(text: _seed(_base?.macros.poly ?? 0));
  late final _fe = TextEditingController(text: _seed(_base?.macros.iron ?? 0));
  late final _ka = TextEditingController(text: _seed(_base?.macros.potassium ?? 0));
  late final bool _minerals = fit.trackerOn(Tracker.minerals) || (_base?.macros.hasMinerals ?? false);
  late bool _extras = (_base?.macros.hasExtras ?? false) ||
      (_base?.macros.hasFatTypes ?? false) ||
      (_base?.macros.hasMinerals ?? false);
  late bool _shake = widget.asShake || (widget.food != null && fit.isShakeFood(widget.food!.id));
  late int _water = _base?.water ?? 0;
  late double _animalShare = _shareOf(_base?.macros);
  late FoodCat? _cat = _base?.cat;
  late String _group = widget.food?.group ?? '';
  bool _per100 = false;
  late final _p = TextEditingController(text: _seed(_base?.macros.protein ?? 0));
  late final _c = TextEditingController(text: _seed(_base?.macros.carbs ?? 0));
  late final _f = TextEditingController(text: _seed(_base?.macros.fat ?? 0));
  @override
  late String _photo = _base?.photo ?? '';

  @override
  String get _photoKind => 'food';

  @override
  bool _owned(String? photo) =>
      photo != null && photo.isNotEmpty && !isAssetPhoto(photo) && photo != widget.food?.photo;

  @override
  void initState() {
    super.initState();
    final pick = widget.pick;
    if (pick != null) _take(pick);
  }

  @override
  void dispose() {
    for (final c in [_name, _serving, _grams, _kcal, _p, _c, _f, _fi, _su, _na, _chol, _sat, _trans, _mono, _poly, _fe, _ka]) {
      c.dispose();
    }
    _dropDrafts();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) {
      HapticFeedback.heavyImpact();
      return;
    }
    var grams = (_read(_grams) * _k).clamp(0, 5000).toDouble();
    if (_per100 && grams <= 0) grams = 100;
    final typed = _macrosOf(_kcal, _p, _c, _f,
        fiber: _fi,
        sugar: _su,
        sodium: _na,
        chol: _chol,
        sat: _sat,
        trans: _trans,
        mono: _mono,
        poly: _poly,
        iron: _fe,
        potassium: _ka);
    final saved = fit.saveFood(
      id: widget.food?.id,
      name: name,
      photo: _photo,
      serving: _serving.text,
      grams: grams,
      liquid: _liquid,
      cookedYield: _base?.cookedYield ?? 0,
      macros: _withSource(_keepDetail(_per100 ? typed * (grams / 100) : typed)),
      cat: _cat,
      water: _water,
      group: _group,
    );
    fit.setShakeTag(saved.id, _shake);
    if (widget.asShake) fit.setShakeFood(saved.id);
    _dropDrafts(keep: _photo);
    _photo = widget.food?.photo ?? '';
    final created = widget.food == null;
    Navigator.of(context).pop(saved);
    if (created) HapticFeedback.lightImpact();
    final meal = widget.meal;
    if (meal != null) showLogFoodSheet(context, saved, meal);
  }

  Future<void> _fromAi() async {
    final pick = await showFoodAiSheet(context);
    if (pick == null || !mounted) return;
    setState(() => _take(pick));
    showNotchToast(context, t.foodAiFilled,
        subtitle: t.foodAiFilledHint, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage);
  }

  void _take(AiFoodPick pick) {
    final f = pick.food;
    String v(double? x) => _seed(x ?? 0);
    _liquid = pick.liquid;
    if (f.name.isNotEmpty) _name.text = f.name;
    if (pick.serving.isNotEmpty) _serving.text = pick.serving;
    final g = f.grams;
    _grams.text = g == null || g <= 0 ? '' : _seed(g / _k);
    _per100 = f.per100 || g == null;
    _kcal.text = f.kcal == null ? '' : _seed(fit.energyOf(f.kcal!).toDouble());
    _p.text = v(f.protein);
    _c.text = v(f.carbs);
    _f.text = v(f.fat);
    _fi.text = v(f.fiber);
    _su.text = v(f.sugar);
    _na.text = v(f.sodium);
    _chol.text = v(f.chol);
    _sat.text = v(f.sat);
    _trans.text = v(f.trans);
    _mono.text = v(f.mono);
    _poly.text = v(f.poly);
    _fe.text = v(f.iron);
    _ka.text = v(f.potassium);
    final extra = [f.fiber, f.sugar, f.sodium, f.chol, f.sat, f.trans, f.mono, f.poly, f.iron, f.potassium];
    if (extra.any((x) => (x ?? 0) > 0)) _extras = true;
  }

  void _setPer100(bool on) {
    if (on == _per100) return;
    HapticFeedback.selectionClick();
    final grams = _read(_grams) * _k;
    if (grams > 0) {
      final k = on ? 100 / grams : grams / 100;
      for (final c in [_kcal, _p, _c, _f, _fi, _su, _na, _chol, _sat, _trans, _mono, _poly, _fe, _ka]) {
        final v = _read(c);
        if (v > 0) c.text = _seed(v * k);
      }
    }
    setState(() => _per100 = on);
  }

  Widget _catPicker(GymColors gc) => SizedBox(
        height: 40,
        child: ListView(
          key: const PageStorageKey('h-food-2035'),
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          children: [
            for (final c in foodCatOrder) ...[
              Pill(
                label: catName(c),
                bg: _cat == c ? gc.accentSoft : gc.bgRaised2,
                fg: _cat == c ? gc.accent : gc.textSecondary,
                fontSize: 12.5,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _cat = _cat == c ? null : c;
                    if (_cat != null) _group = '';
                  });
                },
              ),
              const SizedBox(width: 6),
            ],
            for (final g in fit.foodGroups) ...[
              Pill(
                label: g.name,
                bg: _group == g.id ? gc.accentSoft : gc.bgRaised2,
                fg: _group == g.id ? gc.accent : gc.textSecondary,
                fontSize: 12.5,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() {
                    _group = _group == g.id ? '' : g.id;
                    if (_group.isNotEmpty) _cat = null;
                  });
                },
              ),
              const SizedBox(width: 6),
            ],
            Pill(
              label: '+ ${t.foodGroupNew}',
              bg: Colors.transparent,
              fg: gc.textSecondary,
              fontSize: 12.5,
              onTap: () async {
                final name = await askText(context, title: t.foodGroupNew, hint: t.foodGroupHint);
                if (name == null || name.trim().isEmpty || !mounted) return;
                final id = fit.addFoodGroup(name);
                setState(() {
                  _group = id;
                  _cat = null;
                });
              },
            ),
          ],
        ),
      );

  static double _shareOf(Macros? m) {
    if (m == null || m.protein <= 0) return 0;
    final r = m.animal / m.protein;
    return r >= 0.75 ? 1 : (r <= 0.25 ? 0 : 0.5);
  }

  Macros _withSource(Macros m) {
    if (!fit.trackerOn(Tracker.animal) || _shareOf(m) == _animalShare) return m;
    return Macros(
      kcal: m.kcal,
      protein: m.protein,
      carbs: m.carbs,
      fat: m.fat,
      fiber: m.fiber,
      sugar: m.sugar,
      sodium: m.sodium,
      chol: m.chol,
      iron: m.iron,
      potassium: m.potassium,
      animal: m.protein * _animalShare,
      sat: m.sat,
      trans: m.trans,
      mono: m.mono,
      poly: m.poly,
      aminoProtein: m.aminoProtein,
      amino: m.amino,
    );
  }

  Macros _keepDetail(Macros m) {
    final old = _base?.macros;
    if (old == null || old.protein <= 0) return m;
    final k = m.protein / old.protein;
    return Macros(
      kcal: m.kcal,
      protein: m.protein,
      carbs: m.carbs,
      fat: m.fat,
      fiber: m.fiber,
      sugar: m.sugar,
      sodium: m.sodium,
      chol: m.chol,
      iron: m.iron,
      potassium: m.potassium,
      animal: old.animal * k,
      sat: m.sat,
      trans: m.trans,
      mono: m.mono,
      poly: m.poly,
      aminoProtein: old.aminoProtein * k,
      amino: [for (final a in old.amino) a * k],
    );
  }

  void _archive() {
    final food = widget.food!;
    final on = !fit.archivedFoods.contains(food.id);
    fit.setFoodArchived(food.id, on);
    Navigator.of(context).pop();
    if (on) {
      showNotchToast(context, t.foodArchivedToast,
          subtitle: food.name,
          icon: PhosphorIconsFill.archive,
          accent: context.gc.textSecondary,
          action: t.undo,
          onTap: () => fit.setFoodArchived(food.id, false));
    }
  }

  Future<void> _delete() async {
    final food = widget.food!;
    final ok = await askConfirm(
      context,
      title: t.deleteFoodTitle(food.name),
      body: t.deleteFoodBody,
      confirmLabel: t.delete,
      danger: true,
    );
    if (!ok || !mounted) return;
    _dropDrafts();
    fit.deleteFood(food.id);
    _photo = '';
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => KeepTyped(watch: [_name, _serving, _grams, _kcal, _p, _c, _f, _fi, _su, _na, _chol, _sat, _trans, _mono, _poly, _fe, _ka], read: () => [_photo, for (final c in [_name, _serving, _grams, _kcal, _p, _c, _f, _fi, _su, _na, _chol, _sat, _trans, _mono, _poly, _fe, _ka]) c.text].join('|'), onSave: _save, canSave: () => _name.text.trim().isNotEmpty, child: _form(context));

  Widget _form(BuildContext context) {
    final gc = context.gc;
    return _sheetFrame(context, [
      SheetTitle(widget.food != null
          ? t.editFood
          : widget.from != null
              ? t.editValues
              : t.newFood,
          subtitle: widget.from != null ? t.editLibraryHint : null),
      const SizedBox(height: 16),
      if (widget.food == null && widget.from == null && fit.aiOn && fit.showEnergy) ...[
        _FoodRow(
            leading: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(color: gc.accent.withValues(alpha: 0.14), shape: BoxShape.circle),
              child: Icon(PhosphorIconsRegular.sparkle, size: 17, color: gc.accent),
            ),
            title: t.foodAiRow,
            detail: t.foodAiRowHint,
            badge: BetaTag(t.sectionBeta, small: true),
            onTap: _fromAi,
          ),
        const SizedBox(height: 12),
      ],
      Center(
        child: Pressable(
          onTap: _working ? () {} : _pick,
          child: SizedBox(
            width: 136,
            height: 136,
            child: _working
                ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    SizedBox(
                      width: 26,
                      height: 26,
                      child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.accent),
                    ),
                    const SizedBox(height: 12),
                    Text(t.cutoutWorking, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
                  ])
                : _photo.isEmpty
                    ? Container(
                        decoration: BoxDecoration(
                          color: gc.bgRaised2,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: gc.border),
                        ),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(PhosphorIconsRegular.camera, size: 30, color: gc.accent),
                          const SizedBox(height: 8),
                          Text(t.addPhoto, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.text)),
                        ]),
                      )
                    : FoodSticker(photo: _photo, name: _name.text, size: 136, tilt: false),
          ),
        ),
      ),
      const SizedBox(height: 10),
      if (_plainPhoto != null && !_working)
        _photoChoices(_name.text)
      else
        Text(t.foodPhotoHint, textAlign: TextAlign.center, style: AppTheme.s(12, color: gc.textTertiary)),
      const SizedBox(height: 16),
      _TextInput(controller: _name, hint: t.foodNameHint, label: t.nameLabel),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(flex: 3, child: _TextInput(controller: _serving, hint: t.servingHint, label: t.servingLabel)),
        const SizedBox(width: 8),
        Expanded(
          flex: 2,
          child: _NumberField(
              label: t.servingWeight, controller: _grams, color: gc.textTertiary, suffix: _amtUnit(_liquid)),
        ),
      ]),
      const SizedBox(height: 14),
      Text(t.foodCategory, style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      const SizedBox(height: 8),
      _catPicker(gc),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(
          child: Text(_per100 ? t.per100(_unitOf(_liquid)).toUpperCase() : t.perServing,
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
        ),
        Flexible(
          flex: 2,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SegToggle([
              SegOption(t.perServingShort, !_per100, () => _setPer100(false)),
              SegOption('100 ${_unitOf(_liquid)}', _per100, () => _setPer100(true)),
            ], hPad: 11, vPad: 5, fontSize: 11.5),
          ),
        ),
      ]),
      const SizedBox(height: 8),
      _MacroInputs(kcal: _kcal, protein: _p, carbs: _c, fat: _f),
      const SizedBox(height: 8),
      if (_extras) ...[
        Row(children: [
          Expanded(child: _NumberField(label: t.fiberLabel.toUpperCase(), controller: _fi, color: gc.sage)),
          const SizedBox(width: 8),
          Expanded(child: _NumberField(label: t.sugarLabel.toUpperCase(), controller: _su, color: gc.warn)),
          const SizedBox(width: 8),
          Expanded(
            child: _NumberField(
                label: t.sodiumLabel.toUpperCase(), controller: _na, color: gc.textSecondary, suffix: 'mg'),
          ),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(
            child: _NumberField(
                label: t.cholesterolLabel.toUpperCase(), controller: _chol, color: gc.textSecondary, suffix: 'mg'),
          ),
          const SizedBox(width: 8),
          if (_minerals) ...[
            Expanded(
              child: _NumberField(label: t.ironLabel.toUpperCase(), controller: _fe, color: gc.danger, suffix: 'mg'),
            ),
            const SizedBox(width: 8),
            Expanded(
              child:
                  _NumberField(label: t.potassiumLabel.toUpperCase(), controller: _ka, color: gc.sage, suffix: 'mg'),
            ),
          ] else
            const Spacer(flex: 2),
        ]),
        const SizedBox(height: 14),
        Text(t.fatTypes.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: _NumberField(label: t.fatSaturated.toUpperCase(), controller: _sat, color: gc.warn)),
          const SizedBox(width: 8),
          Expanded(child: _NumberField(label: t.fatTrans.toUpperCase(), controller: _trans, color: gc.danger)),
        ]),
        const SizedBox(height: 8),
        Row(children: [
          Expanded(child: _NumberField(label: t.fatMono.toUpperCase(), controller: _mono, color: gc.sage)),
          const SizedBox(width: 8),
          Expanded(child: _NumberField(label: t.fatPoly.toUpperCase(), controller: _poly, color: gc.info)),
        ]),
        const SizedBox(height: 6),
        Text(t.fatTypesHint, textAlign: TextAlign.center, style: AppTheme.s(11.5, color: gc.textTertiary, height: 1.4)),
      ] else
        Center(
          child: LinkButton(t.moreNutrients, onTap: () => setState(() => _extras = true), size: 12.5),
        ),
      if (fit.trackerOn(Tracker.animal)) ...[
        const SizedBox(height: 6),
        Row(children: [
          Expanded(
            child: Text(t.proteinSource, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
          ),
          SegToggle([
            for (final (share, label) in [
              (1.0, t.proteinAnimalShort),
              (0.5, t.proteinMixedShort),
              (0.0, t.proteinPlantShort),
            ])
              SegOption(label, _animalShare == share, () {
                HapticFeedback.selectionClick();
                setState(() => _animalShare = share);
              }),
          ], hPad: 11),
        ]),
        const SizedBox(height: 4),
      ],
      const SizedBox(height: 10),
      _ShakeToggle(on: _shake, onTap: () => setState(() => _shake = !_shake)),
      if (fit.trackerOn(Tracker.water)) ...[
        const SizedBox(height: 10),
        _WaterToggle(
          ml: _water,
          onChanged: (v) => setState(() => _water = v),
          suggest: () {
            final g = double.tryParse(_grams.text.replaceAll(',', '.')) ?? 0;
            final ml = _liquid && g > 0 ? (g * _k).round() : 0;
            return ml > 0 ? ml : (_shake ? 400 : 250);
          },
        ),
      ],
      const SizedBox(height: 18),
      PrimaryButton(label: t.save, onTap: _working ? () {} : _save),
      if (widget.food != null) ...[
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          LinkButton(fit.archivedFoods.contains(widget.food!.id) ? t.dishUnarchive : t.dishArchive, onTap: _archive, color: gc.textSecondary),
          LinkButton(t.delete, onTap: _delete, color: gc.danger),
        ]),
      ],
    ]);
  }
}

class _WaterToggle extends StatelessWidget {
  const _WaterToggle({required this.ml, required this.onChanged, required this.suggest});

  final int ml;
  final ValueChanged<int> onChanged;
  final int Function() suggest;

  int get _step => fit.isLb ? 30 : 50;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final on = ml > 0;
    return Semantics(
      toggled: on,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
        decoration: BoxDecoration(
          color: on ? gc.water.withValues(alpha: 0.1) : gc.bgRaised2,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: on ? gc.water.withValues(alpha: 0.45) : gc.border),
        ),
        child: Column(children: [
          Pressable(
            onTap: () {
              HapticFeedback.selectionClick();
              onChanged(on ? 0 : suggest());
            },
            scale: 0.98,
            child: Row(children: [
              SizedBox(
                width: 30,
                height: 36,
                child: Icon(PhosphorIconsFill.drop, size: 22, color: on ? gc.water : gc.textTertiary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.countsAsWater, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(t.countsAsWaterHint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                ]),
              ),
              const SizedBox(width: 10),
              TinySwitch(on: on),
            ]),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: on
                ? Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: ToolRow(
                      label: t.waterPerServing,
                      control: StepperControl(
                        value: fit.waterLabel(ml),
                        minWidth: 86,
                        onDec: () => onChanged((ml - _step).clamp(_step, 5000)),
                        onInc: () => onChanged((ml + _step).clamp(_step, 5000)),
                        onEdit: () async {
                          final k = fit.isLb ? 29.5735 : 1.0;
                          final v = await askNumber(context,
                              title: '${t.waterPerServing} (${fit.isLb ? 'fl oz' : 'ml'})',
                              initial: '${(ml / k).round()}', decimal: false);
                          if (v != null && v > 0) onChanged((v * k).round().clamp(1, 5000));
                        },
                      ),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ]),
      ),
    );
  }
}

class _ShakeToggle extends StatelessWidget {
  const _ShakeToggle({required this.on, required this.onTap});

  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      toggled: on,
      button: true,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        scale: 0.98,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
          decoration: BoxDecoration(
            color: on ? gc.protein.withValues(alpha: 0.1) : gc.bgRaised2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? gc.protein.withValues(alpha: 0.45) : gc.border),
          ),
          child: Row(children: [
            Image.asset('assets/img/peek-shake.webp', width: 30, height: 36, fit: BoxFit.contain),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.shakeTag, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 2),
                Text(t.shakeTagHint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 10),
            TinySwitch(on: on),
          ]),
        ),
      ),
    );
  }
}
