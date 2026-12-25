part of '../nutrition_screen.dart';

const _bananaId = '${kLibraryPrefix}banana';

final _flat = RegExp(r'roti|chapati|naan|paratha|dosa|bhakri|thepla|uttapam|cheela|chilla|kulcha|bhatura|pizza|puri|bread|toast');

final _aside = RegExp(r' \([^)]*\)$');

double _countOf(FoodEntry e, FoodItem? food) {
  if (food == null || !const {PortionKind.unit, PortionKind.slice}.contains(food.portion) || food.portionGrams <= 0) return 0;
  final n = e.cooked > 0 ? 0.0 : e.totalGrams / food.portionGrams;
  return n >= 1.5 && (n - n.round()).abs() < 0.02 ? n.roundToDouble() : 0;
}

String _plateName(FoodEntry e) {
  final n = _countOf(e, fit.foodById(e.foodId));
  final name = e.name.isEmpty ? t.quickAdd : e.name.replaceFirst(_aside, '');
  return n > 1 ? '${n.round()} $name' : name;
}

String _plateNames(List<FoodEntry> foods, {bool numbers = true, int most = 6}) {
  final names = foods.length > most ? [t.recipeItems(foods.length)] : [for (final e in foods) _plateName(e)];
  final kcal = numbers && fit.plateNumbers ? fit.energyOfFoods(foods) : '';
  return [...names, if (kcal.isNotEmpty) kcal].join(', ');
}

ThaliKind _kindOf(FoodEntry e) {
  if (e.isDish || fit.batchOfEntry(e) != null) return ThaliKind.bowl;
  final food = fit.foodById(e.foodId);
  if (e.liquid || food?.cat == FoodCat.drink || food?.portion == PortionKind.glass) return ThaliKind.beside;
  if (_flat.hasMatch(e.foodId) || _flat.hasMatch(e.name.toLowerCase())) return ThaliKind.bread;
  return food?.portion == PortionKind.bowl || food?.cat == FoodCat.indian ? ThaliKind.bowl : ThaliKind.piece;
}

List<FoodEntry> _partsOf(FoodEntry e) => e.isDish ? e.parts : fit.batchOfEntry(e)?.items ?? const [];

ImageProvider? _plateImage(BuildContext context, FoodEntry e) {
  final photo = fit.photoForEntry(e);
  if (photo.isEmpty) return null;
  final px = (120 * MediaQuery.devicePixelRatioOf(context)).round();
  if (isAssetPhoto(photo)) {
    final asset = AssetImage(assetOfPhoto(photo));
    return px >= 300 ? asset : ResizeImage(asset, width: px);
  }
  final path = MediaStore.pathFor(photo);
  return path == null ? null : ResizeImage(localImage(path), width: px);
}

GymColors get _leafColors => GymColors.dark.copyWith(
      bg: kLeaf,
      bgRaised: kLeafDeep,
      bgRaised2: kLeafDeep,
      textSecondary: kLeafSoft,
      textTertiary: kLeafSoft,
      accent: const Color(0xFFFFFFFF),
    );

void _logIdea(BuildContext context, PlateIdea idea, Meal meal) {
  final added = fit.logIdea(idea, meal);
  if (added.isEmpty) return;
  HapticFeedback.mediumImpact();
  showNotchToast(
    context,
    t.loggedToast(mealInSentence(meal)),
    subtitle: _plateNames(added, numbers: false),
    icon: PhosphorIconsFill.forkKnife,
    accent: context.gc.accent,
    action: t.undo,
    onTap: () {
      for (final e in added) {
        fit.removeEntry(e.id);
      }
    },
  );
}

class _FoodHead extends StatelessWidget {
  const _FoodHead({required this.open, required this.onOpen, required this.fuel, required this.shown, required this.onOrder});

  final bool open;
  final VoidCallback onOpen;
  final FuelDay? fuel;
  final bool shown;
  final VoidCallback onOrder;

  static const _tone = GroundTone.leaf;

  @override
  Widget build(BuildContext context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v.abs() < 250) return;
          final back = (v > 0) == (Directionality.of(context) == TextDirection.ltr);
          HapticFeedback.selectionClick();
          fit.setNutritionDay(shiftDays(fit.nutritionDay, back ? -1 : 1));
        },
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: Align(alignment: AlignmentDirectional.centerStart, child: _day())),
            if (fuel != null && !shown) ...[
              const SizedBox(width: 6),
              GroundButton(tone: _tone, label: t.fuelShow, look: LookIcons.shoe, onTap: onOrder),
            ],
            const SizedBox(width: 6),
            TourTarget(
              'food-plan',
              child: GroundButton(tone: _tone, label: t.nutritionGoals, look: LookIcons.target, onTap: () => showGoalsSheet(context)),
            ),
            const SizedBox(width: 6),
            GroundButton(
                tone: _tone, label: t.plateMenu, icon: PhosphorIconsBold.dotsThree, onTap: () => _showDayMenu(context)),
          ]),
          if (open) ...[
            const SizedBox(height: 14),
            Theme(
              data: Theme.of(context).copyWith(extensions: [_leafColors]),
              child: _WeekStrip(),
            ),
          ],
          const SizedBox(height: 10),
          if (fuel != null && shown) _FuelTop(day: fuel!) else _PlateTop(),
        ]),
      );

  Widget _day() {
    final today = todayDate(), day = fit.nutritionDay;
    final name = day == today
        ? t.nutritionToday
        : day == shiftDays(today, -1)
            ? t.nutritionYesterday
            : t.dayAndMonth(day);
    return Semantics(
      button: true,
      expanded: open,
      label: t.plateDay(name),
      excludeSemantics: true,
      onTap: onOpen,
      child: Pressable(
        onTap: onOpen,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(color: _tone.deep, borderRadius: BorderRadius.circular(22)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Flexible(child: Text(name, style: AppTheme.f(15, weight: FontWeight.w700, color: _tone.text))),
            const SizedBox(width: 8),
            Icon(open ? PhosphorIconsBold.caretUp : PhosphorIconsBold.caretDown, size: 14, color: _tone.text),
          ]),
        ),
      ),
    );
  }
}

Future<void> _showDayMenu(BuildContext context) => _sheet<void>(
    context,
    (sheet) => _sheetFrame(sheet, [
          SheetTitle(_dayName(fit.nutritionDay)),
          const SizedBox(height: 14),
          OptionGroup([
            OptionItem(t.nutritionCopyDay, icon: PhosphorIconsRegular.copy, onTap: () {
              Navigator.of(sheet).pop();
              _copyDay(context);
            }),
            OptionItem(t.trackersTitle, icon: PhosphorIconsRegular.slidersHorizontal, detail: t.plateCustom, onTap: () {
              Navigator.of(sheet).pop();
              showTrackersSheet(context);
            }),
            if (fit.nutritionOnToday && fit.insightsAbout(training: false).isNotEmpty)
              OptionItem(t.insTitle, icon: PhosphorIconsRegular.lightbulb, onTap: () {
                Navigator.of(sheet).pop();
                showInsightsSheet(context);
              }),
            OptionItem(t.nutritionGoals, icon: PhosphorIconsRegular.target, onTap: () {
              Navigator.of(sheet).pop();
              showGoalsSheet(context);
            }),
          ]),
        ]));

Widget _groundTitle(BuildContext context, String title, {String line = '', String amount = '', bool live = false}) {
  const tone = GroundTone.leaf;
  final big = lookBig(context);
  final head = DisplayScale(
    child: FitTitle(title, style: AppTheme.f(28, weight: FontWeight.w800, color: tone.text, height: 1.1, letterSpacing: -0.4)),
  );
  final side = Text(amount, style: AppTheme.f(17, weight: FontWeight.w700, color: tone.text, height: 1.3));
  return Semantics(
    container: true,
    liveRegion: live,
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (amount.isEmpty)
        head
      else if (big)
        Wrap(spacing: 14, crossAxisAlignment: WrapCrossAlignment.end, children: [head, side])
      else
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(child: head),
          const SizedBox(width: 12),
          side,
        ]),
      if (line.isNotEmpty) ...[
        const SizedBox(height: 3),
        Text(line, style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
      ],
    ]),
  );
}

class _PlateTop extends StatelessWidget {
  const _PlateTop();

  @override
  Widget build(BuildContext context) {
    final meal = fit.openMeal;
    final foods = fit.mealFoods(fit.nutritionDay, meal);
    final memo = fit.memoOn(fit.nutritionDay, meal);
    final idea = fit.plateIdea(meal);
    final name = mealName(meal);
    final tight = lookNarrow(context) && lookBig(context);
    final most = tight ? 4 : 6;
    final photo = foods.isEmpty ? _memoImage(memo?.photo ?? '', 200) : null;
    final (String title, String line, String amount) = foods.isNotEmpty
        ? (
            name,
            _plateNames(foods, numbers: false, most: most),
            fit.plateNumbers ? fit.energyOfFoods(foods) : ''
          )
        : memo != null
            ? (name, memo.photo.isEmpty ? memo.note : t.memoLogged, '')
            : idea != null
                ? (
                    idea.plan == null ? t.plateUsual(mealInSentence(meal)) : t.plateFromPlan(name),
                    t.plateNotYet(_plateNames(idea.foods, most: most)),
                    ''
                  )
                : fit.fastingNow
                    ? (t.plateFasting, t.plateFastingLine(t.clockTime(fit.fastStart!)), '')
                    : (_due(meal) ? t.plateAsk(mealInSentence(meal)) : name, _due(meal) ? t.plateEmpty : t.nothingLogged, '');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _groundTitle(context, title, line: line, amount: amount),
      const SizedBox(height: 11),
      if (photo != null)
        Center(
          child: Semantics(
            button: true,
            label: t.memoPhotoLabel,
            child: Pressable(onTap: () => showMemoSheet(context, meal), child: photo),
          ),
        )
      else
        _plate(context, meal, foods, idea),
    ]);
  }

  static bool _due(Meal meal) {
    final today = todayDate();
    if (fit.nutritionDay != today) return fit.nutritionDay.isBefore(today);
    final from = fit.slotOf(meal)?.from;
    return from == null || from <= DateTime.now().hour;
  }

  Widget _plate(BuildContext context, Meal meal, List<FoodEntry> foods, PlateIdea? idea) {
    final shown = foods.isNotEmpty ? foods : idea?.foods ?? const <FoodEntry>[];
    final seen = <String, int>{};
    final entries = <Object, FoodEntry>{};
    final dish = shown.length == 1 ? shown.single : null;
    final parts = dish == null || fit.dishPhoto(dish).isNotEmpty ? const <FoodEntry>[] : _partsOf(dish);
    final plate = [
      if (parts.length > 1)
        for (final (i, p) in parts.take(Thali.most).indexed)
          () {
            final id = '${foodKey(dish!)}#part$i';
            entries[id] = dish;
            return ThaliFood(id: id, name: '${_plateName(p)}, ${_plateName(dish)}', image: _plateImage(context, p), kind: _kindOf(p));
          }()
      else
      for (final e in shown)
        () {
          final key = foodKey(e);
          final n = seen[key] = (seen[key] ?? 0) + 1;
          final id = '$key#$n';
          entries[id] = e;
          final kcal = fit.plateNumbers ? fit.energyOfMacros(e.total) : '';
          return ThaliFood(
            id: id,
            name: [_plateName(e), if (kcal.isNotEmpty) kcal, if (foods.isEmpty) t.plateNotYet('').trim()].join(', '),
            image: _plateImage(context, e),
            art: fit.dishPhoto(e).isEmpty && _partsOf(e).length > 1 ? FoodPlate(items: _plateOf(_partsOf(e)), size: 100) : null,
            kind: _kindOf(e),
          );
        }(),
    ];
    final narrow = lookNarrow(context), big = lookBig(context);
    return Thali(
      foods: plate,
      pale: foods.isEmpty && idea != null,
      size: narrow && big ? 176 : narrow || big ? 210 : 244,
      onFood: (f) {
        final e = entries[f.id]!;
        foods.isEmpty ? _openPale(context, e, meal) : showEntrySheet(context, e);
      },
      onAdd: () => showAddFoodSheet(context, meal),
      addSaid: t.addToMeal(mealInSentence(meal)),
      moreSaid: t.plateRest,
      onMore: () => _showMealFoods(context, meal),
    );
  }

  static void _openPale(BuildContext context, FoodEntry e, Meal meal) {
    final food = fit.currentFood(e.foodId);
    final dish = fit.recipes.where((r) => r.id == e.foodId).firstOrNull;
    if (dish != null) {
      showRecipeSheet(context, dish, meal);
    } else if (food != null) {
      showLogFoodSheet(context, food, meal);
    } else {
      showAddFoodSheet(context, meal, focus: true);
    }
  }
}

Future<void> _showMealFoods(BuildContext context, Meal meal) => _sheet<void>(context, (context) {
      final foods = fit.mealFoods(fit.nutritionDay, meal);
      return _sheetFrame(context, [
        SheetTitle(mealName(meal), subtitle: t.recipeItems(foods.length)),
        const SizedBox(height: 16),
        for (final e in foods) ...[_EntryRow(entry: e), const SizedBox(height: _EntryList.gap)],
      ]);
    });

String _runName(FuelRun run) => run.race != null
    ? raceName(run.race!)
    : run.run != null
        ? plannedRunTitle(run.run!)
        : sportName('outdoor-run');

String _minuteText(int minute) {
  final text = t.clockTime(DateTime(2026, 1, 1, (minute ~/ 60) % 24, minute % 60));
  return text.contains(' ') ? text.replaceFirst(':00', '') : text;
}

Future<void> _pickRunTime(BuildContext context) async {
  final now = fit.fuelRunMinute ?? 18 * 60;
  final picked =
      await showTimePicker(context: context, initialTime: TimeOfDay(hour: now ~/ 60 % 24, minute: now % 60), helpText: t.fuelTimeAsk);
  if (picked != null) fit.setFuelRunMinute(picked.hour * 60 + picked.minute);
}

FoodEntry _mainFood(List<FoodEntry> foods) => ([...foods]..sort((a, b) => b.shownGrams.compareTo(a.shownGrams)))
    .firstWhere((e) => fit.photoForEntry(e).isNotEmpty, orElse: () => foods.first);

class _FuelTop extends StatelessWidget {
  const _FuelTop({required this.day});

  final FuelDay day;

  @override
  Widget build(BuildContext context) {
    const tone = GroundTone.leaf;
    final run = fit.fuelRun;
    final at = day.stops.firstWhere((s) => s.kind == FuelKind.run).minute;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _groundTitle(context, fit.eatingCare ? t.fuelTitleCare : t.fuelTitle),
      Semantics(
        button: true,
        label: t.fuelTimeChange(_minuteText(at)),
        excludeSemantics: true,
        onTap: () => _pickRunTime(context),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _pickRunTime(context),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(children: [
              Flexible(
                child: Text(run == null ? '' : t.fuelRunAt(_runName(run), _minuteText(at)),
                    style: AppTheme.f(15, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.pencilSimple, size: 14, color: tone.soft),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 4),
      FuelLine(next: day.next, marks: [for (final s in day.stops) _mark(context, s, run)]),
    ]);
  }

  FuelMark _mark(BuildContext context, FuelStop s, FuelRun? run) {
    final time = _minuteText(s.minute);
    switch (s.kind) {
      case FuelKind.run:
        final minutes = run?.run?.minutes ?? 0;
        final word = run?.race != null
            ? runLength(run!.race!.km)
            : minutes > 0
                ? '$minutes min'
                : t.fuelRunWord;
        return FuelMark(
          art: (size) => LookIcon(LookIcons.shoe, size: size * 0.72, color: Colors.white, accent: kBib),
          time: time,
          word: word,
          said: run == null ? time : '${t.fuelRunAt(_runName(run), time)}, $word',
          onTap: fit.goRun,
        );
      case FuelKind.snack:
        return FuelMark(
          art: (size) => _foodArt(FoodLibrary.byId(_bananaId)?.item(appLanguage).photo ?? '', t.fuelSnackWord, size),
          time: time,
          word: t.fuelSnackWord,
          said: '${t.fuelSnackTitle}, $time',
        );
      case FuelKind.meal:
        final meal = Meal(s.meal);
        final foods = fit.mealFoods(todayDate(), meal);
        final idea = s.done ? null : fit.plateIdea(meal);
        final list = s.done ? foods : idea?.foods ?? const <FoodEntry>[];
        final main = list.isEmpty ? null : _mainFood(list);
        final total = foods.fold(Macros.zero, (a, e) => a + e.total);
        final kcal = s.done && fit.plateNumbers ? gapText('${fit.energySum(foods)}', total.kcal, !total.knows('k')) : '';
        return FuelMark(
          art: (size) => Opacity(
            opacity: s.done || main == null ? 1 : 0.55,
            child: main == null
                ? LookIcon(LookIcons.bowl, size: size * 0.66, color: Colors.white, accent: kBib)
                : _foodArt(fit.photoForEntry(main), main.name, size),
          ),
          time: time,
          word: kcal.isEmpty ? mealName(meal) : kcal,
          done: s.done,
          said: [
            s.done ? t.fuelStopDone(mealName(meal), time) : t.fuelStopOpen(mealName(meal), time),
            if (kcal.isNotEmpty) '$kcal ${fit.energyUnit}',
          ].join(', '),
          onTap: () => fit.pickMeal(meal),
        );
    }
  }

  static Widget _foodArt(String photo, String name, double size) =>
      FoodSticker(photo: photo, name: name, size: size, tilt: false, shadow: false);
}

class _FuelNext extends StatelessWidget {
  const _FuelNext({required this.day});

  final FuelDay day;

  @override
  Widget build(BuildContext context) {
    final stop = day.coming;
    if (stop == null) return const SizedBox.shrink();
    final time = _minuteText(stop.minute);
    final kicker = t.fuelNext(time);
    switch (stop.kind) {
      case FuelKind.snack:
        final banana = FoodLibrary.byId(_bananaId)?.item(appLanguage);
        return _card(
          context,
          art: FoodSticker(photo: banana?.photo ?? '', name: t.fuelSnackWord, size: 64, tilt: false, shadow: false),
          kicker: kicker,
          title: t.fuelSnackTitle,
          body: t.fuelSnackBody,
          go: banana == null ? null : (t.fuelSnackAdd, () => _addBanana(context, banana)),
          other: (t.fuelElse, () => showAddFoodSheet(context, _snackMeal, focus: true)),
          onClose: () {
            fit.closeSnack();
            showNotchToast(context, t.fuelSnackGone,
                icon: PhosphorIconsRegular.check, accent: context.gc.sage, action: t.undo, onTap: () => fit.closeSnack(on: true));
          },
        );
      case FuelKind.run:
        final run = fit.fuelRun;
        return _card(
          context,
          art: LookIcon(LookIcons.shoe, size: 44),
          kicker: kicker,
          title: run == null ? t.fuelRunWord : _runName(run),
          body: run?.race != null ? raceDayLine() : (run?.run == null ? '' : plannedRunDetail(run!.run!)),
          go: (t.fuelGo, fit.goRun),
        );
      case FuelKind.meal:
        final meal = Meal(stop.meal);
        final idea = fit.plateIdea(meal);
        return _card(
          context,
          art: idea == null ? const LookIcon(LookIcons.bowl, size: 44) : _FuelTop._foodArt(fit.photoForEntry(_mainFood(idea.foods)), '', 64),
          kicker: kicker,
          title: idea == null
              ? mealName(meal)
              : idea.plan == null
                  ? t.plateUsual(mealInSentence(meal))
                  : t.plateFromPlan(mealName(meal)),
          body: idea == null ? t.nothingLogged : t.plateNotYet(_plateNames(idea.foods)),
          go: idea == null
              ? (t.fuelMealAdd(mealInSentence(meal)), () => showAddFoodSheet(context, meal, focus: true))
              : (idea.plan == null ? t.fuelSame : t.plateLogPlan, () => _logIdea(context, idea, meal)),
          other: idea == null ? null : (t.fuelElse, () => showAddFoodSheet(context, meal, focus: true)),
        );
    }
  }

  Meal get _snackMeal => fit.slotOf(Meal.snacks) != null ? Meal.snacks : fit.defaultMeal;

  void _addBanana(BuildContext context, FoodItem banana) {
    final e = fit.logFood(banana, servings: banana.grams > 0 && banana.portionGrams > 0 ? banana.portionGrams / banana.grams : 1, meal: _snackMeal);
    fit.closeSnack();
    HapticFeedback.mediumImpact();
    showNotchToast(context, t.loggedToast(mealInSentence(e.meal)),
        subtitle: e.name, icon: PhosphorIconsFill.forkKnife, accent: context.gc.accent, action: t.undo, onTap: () {
      fit.removeEntry(e.id);
      fit.closeSnack(on: true);
    });
  }

  Widget _card(
    BuildContext context, {
    required Widget art,
    required String kicker,
    required String title,
    required String body,
    (String, VoidCallback)? go,
    (String, VoidCallback)? other,
    VoidCallback? onClose,
  }) {
    final gc = context.gc;
    final big = lookBig(context);
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(kicker, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
      const SizedBox(height: 2),
      Text(title, style: AppTheme.f(20, weight: FontWeight.w700, color: gc.text)),
      if (body.isNotEmpty) ...[
        const SizedBox(height: 3),
        Text(body, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ],
    ]);
    final buttons = [
      if (go != null) GoButton(label: go.$1, height: 50, onTap: go.$2),
      if (other != null) QuietButton(label: other.$1, onTap: other.$2),
    ];
    return _FoodCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (!big) ...[
            SizedBox(width: 64, height: 64, child: Center(child: ExcludeSemantics(child: art))),
            const SizedBox(width: 12),
          ],
          Expanded(child: Padding(padding: const EdgeInsets.only(top: 3), child: text)),
          if (onClose != null)
            Semantics(
              button: true,
              label: t.fuelSnackClose,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onClose,
                child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 15, color: gc.textSecondary)),
              ),
            ),
        ]),
        const SizedBox(height: 12),
        if (big || buttons.length < 2)
          for (final (i, b) in buttons.indexed) ...[if (i > 0) const SizedBox(height: 8), b]
        else
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Expanded(child: buttons.first),
              const SizedBox(width: 6),
              ConstrainedBox(constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.38), child: buttons.last),
            ]),
          ),
      ]),
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({required this.child, this.padding = const EdgeInsets.fromLTRB(14, 13, 14, 14)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) =>
      SoftCard(radius: 20, borderColor: Colors.transparent, padding: padding, child: child);
}

class _PlateAction extends StatelessWidget {
  const _PlateAction();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final meal = fit.openMeal;
    final idea = fit.plateIdea(meal);
    if (idea == null) {
      final some = fit.mealFoods(fit.nutritionDay, meal).isNotEmpty;
      return GoButton(
        label: some ? t.plateMore : t.addToMeal(mealInSentence(meal)),
        said: t.addToMeal(mealInSentence(meal)),
        height: 54,
        onTap: () => showAddFoodSheet(context, meal, focus: !some),
      );
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      GoButton(label: idea.plan == null ? t.plateSame : t.plateLogPlan, height: 54, onTap: () => _logIdea(context, idea, meal)),
      Row(children: [
        const SizedBox(width: 4),
        Expanded(
          child: Text(idea.plan == null ? t.plateWhy(idea.times) : t.fromPlan(idea.plan!.name),
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
        ),
        LinkButton(t.plateNotToday, size: 14, onTap: () {
          HapticFeedback.selectionClick();
          fit.closeUsual(meal);
        }),
      ]),
    ]);
  }
}

class _TypeRow extends StatelessWidget {
  const _TypeRow();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget round(String label, IconData icon, VoidCallback onTap) => Semantics(
          button: true,
          label: label,
          child: Pressable(
            onTap: onTap,
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(color: gc.bgRaised, shape: BoxShape.circle),
              child: Icon(icon, size: 24, color: gc.text),
            ),
          ),
        );
    return Row(children: [
      Expanded(
        child: Semantics(
          button: true,
          label: t.searchFoodsPrompt,
          hint: t.plateType,
          excludeSemantics: true,
          onTap: () => showAddFoodSheet(context, fit.openMeal, focus: true),
          child: Pressable(
            onTap: () => showAddFoodSheet(context, fit.openMeal, focus: true),
            scale: 0.98,
            child: Container(
              constraints: const BoxConstraints(minHeight: 54),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(27)),
              child: Row(children: [
                Icon(PhosphorIconsRegular.pencilSimpleLine, size: 22, color: gc.accent),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(lookNarrow(context) || lookBig(context) ? t.searchFoodsPrompt : t.plateType,
                      maxLines: 2,
                      style: AppTheme.f(15, weight: FontWeight.w600, color: gc.textSecondary, height: 1.2)),
                ),
              ]),
            ),
          ),
        ),
      ),
      const SizedBox(width: 6),
      round(t.scanRow, PhosphorIconsRegular.barcode, () => scanAndLog(context)),
      const SizedBox(width: 6),
      round(t.plateNew, PhosphorIconsBold.plus, () => _showNewMenu(context)),
    ]);
  }
}

Future<void> _showNewMenu(BuildContext context) {
  final meal = fit.openMeal;
  return _sheet<void>(context, (sheet) {
    void go(VoidCallback act) {
      Navigator.of(sheet).pop();
      act();
    }

    return _sheetFrame(sheet, [
      SheetTitle(t.addToMeal(mealInSentence(meal)), subtitle: _dayName(fit.nutritionDay)),
      const SizedBox(height: 14),
      OptionGroup([
        OptionItem(t.quickAdd,
            icon: PhosphorIconsRegular.lightning, onTap: () => go(() => showQuickAddSheet(context, meal))),
        OptionItem(t.memoTitle, icon: PhosphorIconsRegular.camera, onTap: () => go(() => showMemoSheet(context, meal))),
        OptionItem(t.plateCopyDay,
            icon: PhosphorIconsRegular.copy,
            onTap: () => go(() => showMealMenu(context, meal, fit.mealFoods(fit.nutritionDay, meal)))),
        OptionItem(t.newFood, icon: PhosphorIconsRegular.plus, onTap: () => go(() => showFoodEditor(context))),
        OptionItem(t.dishNew,
            icon: PhosphorIconsRegular.cookingPot, detail: t.dishNewHint, onTap: () => go(() => showDishEditor(context, meal: meal))),
      ]),
    ]);
  });
}

class _MealButtons extends StatefulWidget {
  const _MealButtons({required this.picked});

  final Meal? picked;

  @override
  State<_MealButtons> createState() => _MealButtonsState();
}

class _MealButtonsState extends State<_MealButtons> {
  final _scroll = ScrollController();
  final _keys = <Meal, GlobalKey>{};
  Meal? _seen;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _reveal(Meal? meal) {
    if (_seen == meal || meal == null) return;
    final first = _seen == null;
    _seen = meal;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final at = _keys[meal]?.currentContext;
      if (!mounted || at == null || !_scroll.hasClients || _scroll.position.maxScrollExtent <= 0) return;
      final box = at.findRenderObject()! as RenderBox, bar = context.findRenderObject()! as RenderBox;
      final x = box.localToGlobal(Offset.zero, ancestor: bar).dx + _scroll.offset;
      final to = (x + box.size.width / 2 - bar.size.width / 2).clamp(0.0, _scroll.position.maxScrollExtent);
      first || lookStill(context)
          ? _scroll.jumpTo(to)
          : _scroll.animateTo(to, duration: const Duration(milliseconds: 260), curve: Curves.easeOutCubic);
    });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final day = fit.nutritionDay;
    final meals = fit.mealsShown;
    final scaler = MediaQuery.textScalerOf(context);
    const gap = 6.0;
    final title = AppTheme.f(14, weight: FontWeight.w700), small = AppTheme.f(13, weight: FontWeight.w600);
    _reveal(widget.picked);
    String under(Meal m) {
      final foods = fit.mealFoods(day, m);
      if (foods.isEmpty) return fit.memoOn(day, m) == null ? t.plateTabAdd : t.memoLogged;
      if (!fit.plateNumbers) return t.recipeItems(foods.length);
      final total = foods.fold(Macros.zero, (a, e) => a + e.total);
      return gapText('${fit.energySum(foods)}', total.kcal, !total.knows('k'));
    }

    double wide(Meal m) {
      double of(String s, TextStyle style) {
        final p = TextPainter(text: TextSpan(text: s, style: style), textDirection: TextDirection.ltr, textScaler: scaler, maxLines: 1)
          ..layout();
        final w = p.width;
        p.dispose();
        return w;
      }

      return math.max(math.max(of(mealName(m), title), of(under(m), small)) + 16, 60);
    }

    return LayoutBuilder(builder: (context, box) {
      final each = [for (final m in meals) math.min(wide(m), box.maxWidth * 0.7)];
      final spare = box.maxWidth - each.fold(0.0, (a, b) => a + b) - gap * (meals.length - 1);
      final more = spare > 0 ? spare / meals.length : 12.0;
      return SingleChildScrollView(
        controller: _scroll,
        key: const PageStorageKey('h-meals-322'),
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        physics: spare > 0 ? const NeverScrollableScrollPhysics() : null,
        child: Row(children: [
          for (final (i, m) in meals.indexed) ...[
            if (i > 0) const SizedBox(width: gap),
            SizedBox(key: _keys.putIfAbsent(m, GlobalKey.new), width: each[i] + more - 0.01, child: _button(gc, m, under(m), title, small)),
          ],
        ]),
      );
    });
  }

  Widget _button(GymColors gc, Meal m, String under, TextStyle title, TextStyle small) {
    final on = m == widget.picked;
    final empty = under == t.plateTabAdd;
    return Semantics(
      button: true,
      selected: on,
      label: '${mealName(m)}, ${empty ? t.nothingLogged : under}${!empty && fit.plateNumbers && fit.mealFoods(fit.nutritionDay, m).isNotEmpty ? ' ${fit.energyUnit}' : ''}',
      excludeSemantics: true,
      onTap: () => _pick(m),
      child: Pressable(
        onTap: () => _pick(m),
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          decoration: BoxDecoration(color: on ? gc.text : gc.bgRaised, borderRadius: BorderRadius.circular(14)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(mealName(m), maxLines: 1, style: title.copyWith(color: on ? gc.bg : gc.text))),
            FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(under, maxLines: 1, style: small.copyWith(color: on ? gc.bg : gc.textSecondary))),
          ]),
        ),
      ),
    );
  }

  void _pick(Meal m) {
    HapticFeedback.selectionClick();
    fit.pickMeal(m);
  }
}

class _MealRows extends StatelessWidget {
  const _MealRows({required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final foods = fit.mealFoods(fit.nutritionDay, meal);
    final memo = fit.memoOn(fit.nutritionDay, meal);
    if (foods.isEmpty && memo == null) return const SizedBox.shrink();
    final total = foods.fold(Macros.zero, (a, e) => a + e.total);
    Widget action(String label, IconData icon, VoidCallback onTap) => Semantics(
          button: true,
          label: label,
          child: Pressable(
            onTap: onTap,
            child: SizedBox(width: 44, height: 44, child: Icon(icon, size: 20, color: gc.textSecondary)),
          ),
        );
    final macros = [
      if (fit.trackerOn(Tracker.protein)) '${t.proteinLetter} ${fit.gramsOf(total, 'p')}',
      if (fit.trackerOn(Tracker.carbs)) '${t.carbsLetter} ${fit.gramsOf(total, 'c')}',
      if (fit.trackerOn(Tracker.fat)) '${t.fatLetter} ${fit.gramsOf(total, 'f')}',
    ].join('  ');
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: _FoodCard(
        padding: const EdgeInsets.fromLTRB(10, 4, 10, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const SizedBox(width: 4),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(foods.isEmpty ? mealName(meal) : t.recipeItems(foods.length),
                    style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                if (foods.isNotEmpty && macros.isNotEmpty && !fit.eatingCare)
                  FitText(macros, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ]),
            ),
            action(t.memoTitle, PhosphorIconsRegular.camera, () => showMemoSheet(context, meal)),
            action(t.quickAdd, PhosphorIconsRegular.lightning, () => showQuickAddSheet(context, meal)),
            action(t.mealOptions, PhosphorIconsBold.dotsThree, () => showMealMenu(context, meal, foods)),
          ]),
          if (memo != null) Padding(padding: const EdgeInsets.fromLTRB(4, 0, 4, 6), child: _MemoRow(memo)),
          if (foods.isNotEmpty) ...[const SizedBox(height: 4), _EntryList(entries: foods)],
        ]),
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  const _DayBar();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final day = fit.nutritionDay;
    final total = fit.totalOn(day);
    final goals = fit.goalsFor(day);
    final known = fit.showFoodGoals;
    final numbers = fit.plateNumbers;
    final budget = fit.kcalBudgetOn(day);
    final eaten = fit.energySum(fit.entriesOn(day));
    final left = fit.energyOf(budget) - eaten;
    final unit = fit.energyUnit;
    final meals = {
      for (final e in fit.entriesOn(day)) e.meal,
      for (final m in fit.mealsShown) if (fit.memoOn(day, m) != null) m,
    }.length;
    final goal = numbers && known && budget > 0 && (left >= 0 || !fit.foodRules.minor);
    final bare = meals == 0 && !known;
    final head = goal
        ? switch (left) {
            < 0 => t.plateOver('${groupedInt(-left)} $unit'),
            _ when total.knows('k') => t.plateLeft('${groupedInt(left)} $unit'),
            _ => t.plateLeftMost('${groupedInt(left)} $unit'),
          }
        : numbers && meals > 0
            ? t.plateEaten('${gapText(groupedInt(eaten), total.kcal, !total.knows('k'))} $unit')
            : meals == 0
                ? t.nothingLogged
                : t.plateMealsLogged(meals);
    Widget gram(Tracker tr, String key, String label, int aim) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(known ? t.plateGrams(fit.gramsOf(total, key), aim) : '${fit.gramsOf(total, key)} g',
              style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
          Text(sentenceCase(label), style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
        ]);
    final grams = fit.eatingCare || bare
        ? const <Widget>[]
        : [
            if (fit.trackerOn(Tracker.protein)) gram(Tracker.protein, 'p', t.macroProtein, goals.protein),
            if (fit.trackerOn(Tracker.carbs)) gram(Tracker.carbs, 'c', t.macroCarbs, goals.carbs),
            if (fit.trackerOn(Tracker.fat)) gram(Tracker.fat, 'f', t.macroFat, goals.fat),
          ];
    final big = lookBig(context);
    final title = Text(head, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text));
    final of = goal ? Text(t.plateOf(groupedInt(fit.energyOf(budget))), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)) : null;
    return _FoodCard(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          hint: t.plateDayNumbers,
          child: Pressable(
            scale: 0.98,
            onTap: () => _showDayNumbers(context),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisAlignment: MainAxisAlignment.center, children: [
                if (big) ...[title, ?of] else Row(children: [Expanded(child: title), if (of != null) ...[const SizedBox(width: 10), of]]),
                if (goal) ...[
                  const SizedBox(height: 9),
                  _FlatBar(share: total.kcal / budget),
                ],
                if (grams.isNotEmpty) ...[
                  const SizedBox(height: 9),
                  if (big)
                    Wrap(spacing: 18, runSpacing: 8, children: grams)
                  else
                    Row(children: [for (final g in grams) Expanded(child: g)]),
                ],
              ]),
            ),
          ),
        ),
        if (!fit.eatingCare) _GapNote(fit.entriesOn(day), keys: fit.gapsOn(day)),
      ]),
    );
  }
}

class _FlatBar extends StatelessWidget {
  const _FlatBar({required this.share});

  final double share;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(5),
        child: Container(
          height: 10,
          color: gc.bgRaised2,
          alignment: AlignmentDirectional.centerStart,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: share.clamp(0.0, 1.0)),
            duration: Duration(milliseconds: lookStill(context) ? 0 : 500),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => FractionallySizedBox(
              widthFactor: v,
              heightFactor: 1,
              child: DecoratedBox(decoration: BoxDecoration(color: gc.accent, borderRadius: BorderRadius.circular(5))),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> _showDayNumbers(BuildContext context) => _sheet<void>(
    context,
    (sheet) => _sheetFrame(sheet, [
          SheetTitle(t.plateDayNumbers, subtitle: _dayName(fit.nutritionDay)),
          const SizedBox(height: 14),
          _HeroCard(),
          const SizedBox(height: 12),
          GhostButton(
              label: t.nutritionGoals,
              icon: PhosphorIconsRegular.target,
              onTap: () {
                Navigator.of(sheet).pop();
                showGoalsSheet(context);
              }),
        ]));

class _RunTimeAsk extends StatelessWidget {
  const _RunTimeAsk(this.run);

  final FuelRun run;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final big = lookBig(context);
    final pick = Pressable(
      onTap: () => _pickRunTime(context),
      child: Semantics(
        button: true,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
          child: Text(t.fuelTimePick, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
        ),
      ),
    );
    return _FoodCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          const LookIcon(LookIcons.shoe, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.fuelTimeAsk, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Text('${_runName(run)}. ${t.fuelTimeAskBody}',
                  style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
            ]),
          ),
          if (!big) ...[const SizedBox(width: 10), IntrinsicWidth(child: pick)],
        ]),
        if (big) ...[const SizedBox(height: 10), pick],
      ]),
    );
  }
}
