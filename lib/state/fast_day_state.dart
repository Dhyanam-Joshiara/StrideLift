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

  @override
  FastKind? fastOn(DateTime day) {
    if (fastDays.days.isEmpty) return null;
    final key = dayOf(day);
    final kind = fastDays.chosen(key);
    if (kind == null || !nutritionBeta || _ramadanOver(key)) return null;
    return key.isBefore(todayDate()) || _fastDaysCount ? kind : null;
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
    return plan == null || {for (final e in entriesOn(key)) e.meal}.length >= 2 ? null : plan;
  }

  @override
  bool fastQuiet(DateTime day) => fastOn(day) != null || fastAskOn(day) != null;

  bool ekadashiOn(DateTime day) => fastDays.isEkadashi(dayOf(day), fastPlace);

  void _fastDaysChanged() {
    _persist();
    notifyListeners();
  }

  void setFastDay(DateTime day, FastKind? kind) {
    final key = dayOf(day);
    if (kind != null && !_fastDaysCount && !key.isBefore(todayDate())) return;
    if (kind == null && fastPlanOn(key) == null) {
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
    kind == null ? fastDays.weekly.remove(weekday) : fastDays.weekly[weekday] = kind;
    _fastDaysChanged();
  }

  void setEkadashi(bool on) {
    fastDays.ekadashi = on;
    _fastDaysChanged();
  }

  void setEkadashiKind(FastKind? kind) {
    fastDays.ekadashiKind = kind;
    _fastDaysChanged();
  }

  void setEkadashiLater(bool on) {
    fastDays.later = on;
    _fastDaysChanged();
  }

  void setEkadashiIndia(bool on) {
    fastDays.indiaDates = on;
    _fastDaysChanged();
  }

  void moveEkadashi(DateTime worked, int by) {
    fastDays.move(worked, by);
    _fastDaysChanged();
  }

  List<EkadashiDate> comingEkadashis([int count = 4]) {
    final today = todayDate();
    return fastDays.ekadashis(today, shiftDays(today, 17 * (count + 1)), fastPlace).take(count).toList();
  }

  void addFastSpan(DateTime from, DateTime to, FastKind kind) {
    final a = dayOf(from.isBefore(to) ? from : to), b = dayOf(from.isBefore(to) ? to : from);
    final last = shiftDays(a, FastDays.longestSpan - 1);
    fastDays.spans
      ..add(FastSpan(_newId('s'), a, b.isAfter(last) ? last : b, kind))
      ..sort((x, y) => x.from.compareTo(y.from));
    _fastDaysChanged();
  }

  void removeFastSpan(FastSpan span) {
    fastDays.spans.removeWhere((s) => s.id == span.id);
    _fastDaysChanged();
  }

  void setFastRemind(bool on) {
    fastDays.remind = on;
    if (on) RestAlarm.instance.ensurePermission();
    _fastDaysChanged();
  }

  VratFit vratFitOf(String id, {String name = '', FoodCat? cat}) {
    final marked = vratMarks[id];
    if (marked != null) return marked ? VratFit.usual : VratFit.unusual;
    final food = FoodLibrary.byId(id);
    final parts = [
      for (final d in FoodLibrary.dishes)
        if ('$kDishPrefix${d.id}' == id)
          for (final x in d.items) ('$kLibraryPrefix${x.$1}', ''),
      for (final r in recipes)
        if (r.id == id)
          for (final e in r.items) (e.foodId, e.name),
    ];
    if (parts.isNotEmpty) {
      final fits = [for (final (part, said) in parts) vratFitOf(part, name: said)];
      if (fits.contains(VratFit.unusual)) return VratFit.unusual;
      return fits.contains(VratFit.usual) ? VratFit.usual : VratFit.open;
    }
    final fit = vratFit(id, food?.names['en'] ?? name);
    if (fit != VratFit.open) return fit;
    return switch (cat ?? food?.cat) {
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
          body: n.plan.why == FastWhy.ekadashi && fastDays.ekadashiKind == null ? '' : fastKindName(n.plan.kind),
        ),
    ]);
  }

  @override
  void syncWellReminders({bool force = false}) {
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
