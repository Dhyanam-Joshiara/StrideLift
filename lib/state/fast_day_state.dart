part of 'fit_state.dart';

const kFastNoteHour = 19;

mixin FastDayState on CareState {
  final FastDays fastDays = FastDays();
  SkyPlace? fastPlaceForTests;
  String? _fastNoteSig;

  SkyPlace? _fastHere;
  int _fastHereYear = 0;

  SkyPlace get fastPlace {
    if (fastPlaceForTests case final fixed?) return fixed;
    final year = todayDate().year;
    if (_fastHereYear != year) {
      _fastHereYear = year;
      _fastHere = phonePlace(year);
    }
    return _fastHere!;
  }

  bool get fastDaysOffered => nutritionBeta && fastOffered && !eatingCare && !expecting && !ramadanOn;

  bool get _fastDaysCount => nutritionBeta && mayFast && !expecting;

  bool get fastDayNeedsDoctor => fastNeedsDoctor || (planSafety?.has(HealthFact.pressure) ?? false);

  bool _ramadanOver(DateTime day) => ramadanOn && !day.isBefore(ramadanFrom ?? todayDate());

  bool _ateNormally(DateTime day, FastKind kind) => {
        for (final e in entriesOn(day))
          if (_mainMeals.contains(e.meal))
            if (kind == FastKind.meal || vratFitOf(e.foodId, name: e.name) == VratFit.unusual) e.meal,
      }.length >= _mainMeals.length;

  static const _mainMeals = {Meal.breakfast, Meal.lunch, Meal.dinner};

  @override
  FastKind? fastOn(DateTime day) {
    if (fastDays.days.isEmpty && fastDays.kept.isEmpty && !fastDays.repeats) return null;
    final key = dayOf(day);
    if (!nutritionBeta || _ramadanOver(key)) return null;
    final past = key.isBefore(todayDate());
    if (!past && !_fastDaysCount) return null;
    if (fastDays.answered(key)) return fastDays.chosen(key);
    if (!past && fastAskOn(key) != null) return null;
    final kind = fastDays.itself(key, fastPlace);
    return kind == null || _ateNormally(key, kind) ? null : kind;
  }

  FastPlan? fastPlanOn(DateTime day) {
    if (!fastDays.repeats || !_fastDaysCount) return null;
    final key = dayOf(day);
    return _ramadanOver(key) ? null : fastDays.planned(key, fastPlace);
  }

  FastPlan? fastAskOn(DateTime day) {
    final key = dayOf(day);
    if (!fastDays.repeats || fastDays.answered(key)) return null;
    final plan = fastPlanOn(key);
    return plan == null || !plan.ask || {for (final e in entriesOn(key)) e.meal}.length >= 2 ? null : plan;
  }

  @override
  bool fastQuiet(DateTime day) => fastOn(day) != null || fastAskOn(day) != null;

  bool ekadashiOn(DateTime day) => fastDays.isEkadashi(dayOf(day), fastPlace);

  void _fastDaysChanged() {
    _persist();
    notifyListeners();
  }

  bool _settleFasts() =>
      fastDays.settle(todayDate(), fastPlace, counts: (d) => _fastDaysCount && !_ramadanOver(d));

  void _fastRule(VoidCallback change) {
    _settleFasts();
    change();
    _settleFasts();
    if (!fastDays.repeats) fastDays.till = null;
    _fastDaysChanged();
  }

  void setFastDay(DateTime day, FastKind? kind) {
    final key = dayOf(day);
    if (kind != null && !_fastDaysCount && !key.isBefore(todayDate())) return;
    if (kind == null && fastPlanOn(key) == null && !fastDays.kept.containsKey(fastKey(key))) {
      fastDays.days.remove(fastKey(key));
    } else {
      fastDays.days[fastKey(key)] = kind;
      if (kind != null && fastDays.ekadashi && fastPlanOn(key)?.why == FastWhy.ekadashi) fastDays.ekadashiLast = kind;
    }
    _fastDaysChanged();
  }

  VoidCallback fastDayUndo(DateTime day) {
    final key = fastKey(dayOf(day));
    final had = fastDays.days.containsKey(key), was = fastDays.days[key], last = fastDays.ekadashiLast;
    return () {
      had ? fastDays.days[key] = was : fastDays.days.remove(key);
      fastDays.ekadashiLast = last;
      _fastDaysChanged();
    };
  }

  void toldFastDays() {
    if (fastDays.told) return;
    fastDays.told = true;
    _fastDaysChanged();
  }

  void setFastWeekday(int weekday, FastKind? kind) {
    _fastRule(() => kind == null ? fastDays.weekly.remove(weekday) : fastDays.weekly[weekday] = kind);
  }

  void setEkadashi(bool on) {
    _fastRule(() => fastDays.ekadashi = on);
  }

  void setEkadashiKind(FastKind? kind) {
    _fastRule(() => fastDays.ekadashiKind = kind);
  }

  void setEkadashiLater(bool on) {
    _fastRule(() => fastDays.later = on);
  }

  void setEkadashiIndia(bool on) {
    _fastRule(() => fastDays.indiaDates = on);
  }

  void moveEkadashi(DateTime worked, int by) {
    _fastRule(() => fastDays.move(worked, by));
  }

  List<EkadashiDate> comingEkadashis([int count = 4]) {
    final today = todayDate();
    return fastDays.ekadashis(today, shiftDays(today, 17 * (count + 1)), fastPlace).take(count).toList();
  }

  void addFastSpan(DateTime from, DateTime to, FastKind kind) {
    final a = dayOf(from.isBefore(to) ? from : to), b = dayOf(from.isBefore(to) ? to : from);
    final last = shiftDays(a, FastDays.longestSpan - 1);
    _fastRule(() => fastDays.spans
      ..add(FastSpan(_newId('s'), a, b.isAfter(last) ? last : b, kind))
      ..sort((x, y) => x.from.compareTo(y.from)));
  }

  void removeFastSpan(FastSpan span) {
    _fastRule(() => fastDays.spans.removeWhere((s) => s.id == span.id));
  }

  void setFastRemind(bool on) {
    fastDays.remind = on;
    if (on) RestAlarm.instance.ensurePermission();
    _fastDaysChanged();
  }

  VratFit vratFitOf(String id, {String name = '', FoodCat? cat}) {
    if (id.startsWith(kLibraryPrefix) || id.startsWith(kDishPrefix)) return vratFit(id, name);
    final own = recipes.where((r) => r.id == id).firstOrNull;
    if (own != null && own.items.isNotEmpty) {
      final fits = [for (final e in own.items) vratFitOf(e.foodId, name: e.name)];
      if (fits.contains(VratFit.unusual)) return VratFit.unusual;
      return fits.contains(VratFit.usual) ? VratFit.usual : VratFit.open;
    }
    final fit = vratFit(id, name);
    if (fit != VratFit.open) return fit;
    return switch (cat) {
      FoodCat.fruit || FoodCat.nut => VratFit.usual,
      FoodCat.meat || FoodCat.fish || FoodCat.egg || FoodCat.grain || FoodCat.bakery || FoodCat.legume => VratFit.unusual,
      _ => VratFit.open,
    };
  }

  FastKind? _vratOn(DateTime day) => switch (fastOn(day) ?? fastAskOn(day)?.kind) {
        final kind? when kind.vrat => kind,
        _ => null,
      };

  List<FoodItem> fastFoodsFirst(List<FoodItem> foods, {DateTime? day}) =>
      _vratOn(day ?? nutritionDay) == null ? foods : vratFirst(foods, (f) => vratFitOf(f.id, name: f.name, cat: f.cat));

  List<FoodItem> fastFoodIdeas(DateTime day) => _vratOn(day) == null
      ? const []
      : [
          for (final id in _vratOn(day) == FastKind.fruits
              ? const ['banana', 'apple', 'papaya', 'makhana-roasted', 'coconut-water', 'sabudana-khichdi']
              : const ['sabudana-khichdi', 'samak-khichdi', 'kuttu-roti', 'makhana-roasted', 'banana', 'apple'])
            ?FoodLibrary.byId('a:$id')?.item(appLanguage),
        ];

  bool fastFoodUnusual(String id, {String name = '', FoodCat? cat, DateTime? day}) =>
      _vratOn(day ?? nutritionDay) != null && !fastDays.fineFoods.contains(id) && vratFitOf(id, name: name, cat: cat) == VratFit.unusual;

  void setFastFoodFine(String id, [bool fine = true]) {
    fine ? fastDays.fineFoods.add(id) : fastDays.fineFoods.remove(id);
    _fastDaysChanged();
  }

  ({int days, int? kcal}) fastsIn(DateTime from, DateTime to) {
    var fasts = 0, n = 0;
    var sum = 0.0;
    for (var d = dayOf(from); !d.isAfter(to); d = shiftDays(d, 1)) {
      if (fastOn(d) != null) {
        if (!d.isAfter(todayDate())) fasts++;
        continue;
      }
      if (entriesOn(d).isEmpty) continue;
      final total = totalOn(d);
      if (!total.knows('k')) continue;
      n++;
      sum += total.kcal;
    }
    return (days: fasts, kcal: n == 0 ? null : (sum / n).round());
  }

  List<({DateTime at, FastPlan plan})> fastNotes(DateTime now) {
    if (!fastDays.remind || !fastDays.repeats) return const [];
    final today = dayOf(now);
    final out = <({DateTime at, FastPlan plan})>[];
    for (var i = 1; i <= 45 && out.length < FastReminder.slots; i++) {
      final day = shiftDays(today, i);
      final at = DateTime(day.year, day.month, day.day - 1, kFastNoteHour);
      if (!at.isAfter(now) || fastDays.answered(day)) continue;
      if (fastPlanOn(day) case final plan?) out.add((at: at, plan: plan));
    }
    return out;
  }

  void syncFastNotes({bool force = false}) {
    if (_loading) return;
    final notes = fastNotes(DateTime.now());
    final sig = notes.isEmpty ? 'off' : '${notes.map((n) => '${n.at}${n.plan.why}${n.plan.kind}').join()}|${t.localeName}';
    if (sig == _fastNoteSig && !force) return;
    final first = _fastNoteSig == null;
    _fastNoteSig = sig;
    if (notes.isEmpty && first && !force) return;
    FastReminder.instance.schedule([
      for (final n in notes)
        (
          at: n.at,
          title: n.plan.why == FastWhy.ekadashi ? t.fdTomorrowEka : t.fdTomorrow,
          body: n.plan.ask ? '' : fastKindName(n.plan.kind),
        ),
    ]);
  }

  @override
  void syncWellReminders({bool force = false}) {
    if (!_loading && _settleFasts()) _persist();
    super.syncWellReminders(force: force);
    syncFastNotes(force: force);
  }

  Map<String, dynamic>? fastDaysJson() {
    final out = fastDays.toJson();
    return out.isEmpty ? null : out;
  }

  void loadFastDays(Object? raw) => fastDays.load(raw);
}

String fastKindName(FastKind kind) => switch (kind) {
      FastKind.meal => t.fdMeal,
      FastKind.fruits => t.fdFruits,
      FastKind.vratMeal => t.fdVrat,
    };

String fastDayName(FastKind kind) => switch (kind) {
      FastKind.meal => t.fdDayMeal,
      FastKind.fruits => t.fdDayFruits,
      FastKind.vratMeal => t.fdDayVrat,
    };
