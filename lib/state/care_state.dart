part of 'fit_state.dart';

const kDismissDays = 14;
const kShopKeepDays = 7;

class ShopOwn {
  const ShopOwn(this.id, this.text, {this.done = false});

  final String id;
  final String text;
  final bool done;

  ShopOwn toggled() => ShopOwn(id, text, done: !done);

  Map<String, dynamic> toJson() => {'id': id, 'n': text, if (done) 'x': true};
}

typedef ShopPlanRow = ({ShopLine line, bool done});

typedef ShopSnapshot = ({List<ShopOwn> own, Map<String, DateTime> ticked, Map<String, DateTime> cleared});

mixin CareState on EnergyPlanState, WellnessState {
  bool waterReminderOn = false;
  DateTime? waterSnoozedUntil;
  bool bedReminderOn = false;
  int? bedReminderMin;
  double okWeightKg = 0;
  final Map<String, DateTime> dismissedInsights = {};
  final List<ShopOwn> shopOwn = [];
  final Map<String, DateTime> shopTicked = {};
  final Map<String, DateTime> shopCleared = {};
  String? _waterSig;
  String? _bedSig;
  int _careSeq = 0;

  Map<String, dynamic> careJson() {
    Map<String, String> dates(Map<String, DateTime> m) => {for (final e in m.entries) e.key: e.value.toIso8601String()};
    return {
      if (waterReminderOn) 'water': true,
      'snooze': ?waterSnoozedUntil?.toIso8601String(),
      if (bedReminderOn) 'bed': true,
      'bedAt': ?bedReminderMin,
      if (okWeightKg > 0) 'okKg': okWeightKg,
      if (dismissedInsights.isNotEmpty) 'seen': dates(dismissedInsights),
      if (shopOwn.isNotEmpty) 'shop': [for (final s in shopOwn) s.toJson()],
      if (shopTicked.isNotEmpty) 'ticked': dates(shopTicked),
      if (shopCleared.isNotEmpty) 'cleared': dates(shopCleared),
    };
  }

  void loadCare(Object? raw) {
    final j = raw is Map ? raw : const {};
    void dates(Map<String, DateTime> into, Object? m) {
      into.clear();
      if (m is! Map) return;
      for (final e in m.entries) {
        final d = DateTime.tryParse('${e.value}');
        if (d != null) into['${e.key}'] = d;
      }
    }

    waterReminderOn = j['water'] == true;
    waterSnoozedUntil = DateTime.tryParse('${j['snooze']}');
    bedReminderOn = j['bed'] == true;
    bedReminderMin = (j['bedAt'] as num?)?.toInt().clamp(0, 24 * 60 - 1);
    okWeightKg = (j['okKg'] as num?)?.toDouble() ?? 0;
    dates(dismissedInsights, j['seen']);
    shopOwn
      ..clear()
      ..addAll([
        for (final e in (j['shop'] is List ? j['shop'] as List : const []))
          if (e is Map && e['n'] is String) ShopOwn('${e['id']}', e['n'] as String, done: e['x'] == true),
      ]);
    dates(shopTicked, j['ticked']);
    dates(shopCleared, j['cleared']);
  }

  void _careChanged() {
    _persist();
    notifyListeners();
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
    syncWellReminders();
  }

  bool get waterReminderOffered {
    final s = planSafety;
    return s == null || !(s.has(HealthFact.heart) || s.has(HealthFact.kidney));
  }

  bool get waterSilent =>
      ramadanOn || !nutritionBeta || !trackerOn(Tracker.water) || (fastStart != null && trackerOn(Tracker.fasting) && fastOn(todayDate()) == null);

  DateTime? get lastDrinkToday {
    final today = todayDate();
    DateTime? last;
    for (final at in [
      for (final w in waterSipsOn(today)) w.at,
      for (final e in entriesOn(today))
        if (e.waterMl > 0) e.at,
    ]) {
      if (last == null || at.isAfter(last)) last = at;
    }
    return last;
  }

  List<WaterNote> waterNotes(DateTime now) {
    if (!waterReminderOn || !waterReminderOffered || waterSilent) return const [];
    final goal = activeGoals.waterMl;
    if (goal <= 0) return const [];
    final today = todayDate();
    final ml = waterOn(today);
    final last = lastDrinkToday;
    String amount(int v) => isLb
        ? t.waterRemAmountOz(WellReminders.grouped((v / 29.5735).round()), WellReminders.grouped((goal / 29.5735).round()))
        : t.waterRemAmount(WellReminders.grouped(v), WellReminders.grouped(goal));
    String body(DateTime at) {
      final sameDay = dayOf(at) == today;
      if (!sameDay || last == null) return amount(sameDay ? ml : 0);
      final gone = at.difference(last).inMinutes;
      return t.waterRemBody(amount(ml), gone < 60 ? t.remMinutes(math.max(1, gone)) : t.wellHours(gone ~/ 60, gone % 60));
    }

    return [
      for (final at in waterTimes(now, lastSip: last, goalMet: ml >= goal, snoozedUntil: waterSnoozedUntil))
        (at: at, title: t.waterRemTitle, body: body(at), amount: amount(dayOf(at) == today ? ml : 0), ml: dayOf(at) == today ? ml : 0, goal: goal),
    ];
  }

  int get usualWake => usualWakeMinute([for (final e in sleepLog.reversed.take(14)) e.wake]);

  int get bedMinute => bedReminderMin ?? suggestedBedMinute(usualWake, sleepGoalMin);

  String clockText(int minute) => '${minute ~/ 60}:${(minute % 60).toString().padLeft(2, '0')}';

  List<({DateTime at, String title, String body})> bedNotes(DateTime now) => !bedReminderOn
      ? const []
      : [
          for (final at in bedTimes(now, bedMinute))
            (
              at: at,
              title: t.bedRemTitle,
              body: t.bedRemBody(clockText((at.hour * 60 + at.minute + 15 + sleepGoalMin) % (24 * 60))),
            ),
        ];

  void syncWellReminders({bool force = false}) {
    if (_loading) return;
    final water = !waterReminderOn
        ? 'off'
        : '${todayDate()}|${waterOn(todayDate())}|$lastDrinkToday|${activeGoals.waterMl}|$waterSilent|$waterReminderOffered|$waterSnoozedUntil|$isLb|${t.localeName}';
    if (force || water != _waterSig) {
      final first = _waterSig == null;
      _waterSig = water;
      if (waterReminderOn || !first) {
        WellReminders.instance.scheduleWater(
          waterNotes(DateTime.now()),
          add: '+${waterLabel(kWaterStep)}',
          tpl: isLb ? t.waterRemAmountOz('{a}', '{b}') : t.waterRemAmount('{a}', '{b}'),
          oz: isLb,
        );
      }
    }
    final bed = !bedReminderOn ? 'off' : '${todayDate()}|$bedMinute|$sleepGoalMin|${t.localeName}';
    if (force || bed != _bedSig) {
      final first = _bedSig == null;
      _bedSig = bed;
      if (bedReminderOn || !first) WellReminders.instance.scheduleBed(bedNotes(DateTime.now()));
    }
  }

  void wireWellReminders() {
    WellReminders.instance
      ..onWaterAdd = addWaterAt
      ..onWaterLater = snoozeWater
      ..listen();
  }

  Future<void> wellRemindersOnOpen() async {
    await WellReminders.instance.takePending();
    syncWellReminders(force: true);
  }

  void addWaterAt(DateTime at) {
    waterLog.add(WaterSip(at, kWaterStep));
    waterSnoozedUntil = null;
    _careChanged();
  }

  @override
  void addWater([int? ml]) {
    waterSnoozedUntil = null;
    super.addWater(ml);
  }

  @override
  WaterSip addGlass(DateTime day) {
    if (dayOf(day) == todayDate()) waterSnoozedUntil = null;
    return super.addGlass(day);
  }

  void snoozeWater() {
    waterSnoozedUntil = DateTime.now().add(const Duration(hours: 1));
    _careChanged();
  }

  void setWaterReminder(bool on) {
    waterReminderOn = on && waterReminderOffered;
    waterSnoozedUntil = null;
    if (waterReminderOn) RestAlarm.instance.ensurePermission();
    _careChanged();
  }

  void setBedReminder(bool on) {
    bedReminderOn = on;
    if (on) RestAlarm.instance.ensurePermission();
    if (!on) WellReminders.instance.cancelBedSnooze();
    _careChanged();
  }

  void setBedReminderTime(int? minute) {
    bedReminderMin = minute;
    _careChanged();
  }

  void keepWeight(double kg) {
    okWeightKg = kg;
    _careChanged();
  }

  bool weightConfirmed(double kg) => okWeightKg > 0 && (kg - okWeightKg).abs() <= okWeightKg * 0.03;

  bool get foodInsightsAllowed =>
      nutritionBeta &&
      foodGoalKnown &&
      !(energyPlan?.habits ?? false) &&
      !expecting &&
      profile.age >= EnergyInput.adultAge &&
      !(planSafety?.has(HealthFact.eating) ?? false);

  List<FoodDay> get _insightDays {
    final today = todayDate();
    return [
      for (var i = 1; i <= 28; i++)
        if (shiftDays(today, -i) case final d when entriesOn(d).isNotEmpty && !fastQuiet(d))
          if ((totalOn(d), goalsFor(d)) case (final total, final goal) when total.knows('k'))
            FoodDay(d,
                proteinKnown: total.knows('p'),
                kcal: total.kcal, protein: total.protein, kcalGoal: goal.kcal, proteinGoal: goal.protein, training: isTrainingDay(d)),
    ];
  }

  List<LiftDays> get _insightLifts {
    final since = shiftDays(todayDate(), -35);
    final ids = {
      for (final s in sessions)
        if (!s.date.isBefore(since))
          for (final e in s.exercises)
            if (e.workingSets.isNotEmpty) e.id,
    };
    return [
      for (final id in ids)
        if (modeOf(id).isEmpty && !isAssisted(id) && !isRepsOnly(id)) LiftDays(id, oneRmByDay(id)),
    ];
  }

  List<int> get _insightWeeks {
    final start = weekStartOf(todayDate());
    final weeks = List<int>.filled(4, 0);
    for (final s in sessions) {
      final day = _dayKey(s.day);
      if (!day.isBefore(start)) continue;
      final i = ((start.difference(day).inHours / 24).round() - 1) ~/ 7;
      if (i >= weeks.length) continue;
      if (s.deload && i == 0) return const [];
      weeks[i] += s.setCount;
    }
    return weeks;
  }

  List<Insight> get insights => _remember('careInsights', _insights,
      (todayDate(), foodLog.length, foodLog.lastOrNull, waterLog.length, sleepLog.length, moods.length, showEnergy, dismissedInsights.length));

  List<Insight> _insights() {
    final today = todayDate();
    final kidney = planSafety?.has(HealthFact.kidney) ?? false;
    return buildInsights(
      today: today,
      days: _insightDays,
      lifts: _insightLifts,
      weeks: _insightWeeks,
      logged: foodLoggedDays,
      fasts: {for (var i = 1; i <= 14; i++) if (shiftDays(today, -i) case final d when fastOn(d) != null) d},
      foodRules: foodInsightsAllowed,
      calorieRules: showEnergy,
      proteinRule: trackerOn(Tracker.protein) && !kidney,
      hidden: {
        for (final e in dismissedInsights.entries)
          if (today.difference(e.value).inDays < kDismissDays) e.key,
      },
    );
  }

  List<Insight> insightsAbout({required bool training}) => [
        for (final i in insights)
          if (i.kind.training == training) i,
      ];

  void dismissInsight(String key) {
    final today = todayDate();
    dismissedInsights
      ..removeWhere((_, d) => today.difference(d).inDays >= kDismissDays)
      ..[key] = today;
    _careChanged();
  }

  void restoreInsight(String key) {
    dismissedInsights.remove(key);
    _careChanged();
  }

  ({List<FoodEntry> items, double grams})? _partsOf(FoodEntry e) {
    if (e.isDish) return (items: e.parts, grams: 1);
    final batch = batchById(e.foodId);
    if (batch != null) return (items: batch.items, grams: batch.totalGrams);
    for (final r in recipes) {
      if (r.id == e.foodId) return (items: r.items, grams: r.items.fold(0.0, (s, i) => s + i.totalGrams));
    }
    return null;
  }

  List<FoodEntry> plannedAhead([int days = 7]) {
    final today = todayDate();
    return [
      for (var i = 0; i < days; i++)
        if (planOn(shiftDays(today, i)) case final plan?)
          for (final e in plan.items)
            if (!entriesOn(shiftDays(today, i)).any((x) => x.meal == e.meal)) e,
    ];
  }

  bool _within(DateTime? at) => at != null && todayDate().difference(at).inDays < kShopKeepDays;

  List<ShopPlanRow> get shopFromPlan {
    final rows = [
      for (final line in shoppingLines(plannedAhead(), partsOf: _partsOf, catOf: (id) => foodById(id)?.cat))
        if (!_within(shopCleared[line.key])) (line: line, done: _within(shopTicked[line.key])),
    ];
    return [...rows.where((r) => !r.done), ...rows.where((r) => r.done)];
  }

  List<ShopOwn> get shopMine => [...shopOwn.where((s) => !s.done), ...shopOwn.where((s) => s.done)];

  bool get shopHasTicked => shopOwn.any((s) => s.done) || shopFromPlan.any((r) => r.done);

  int addShopItems(String text) {
    var n = 0;
    for (final line in pastedLines(text)) {
      final i = shopOwn.indexWhere((s) => foldText(s.text) == foldText(line));
      if (i >= 0) {
        if (shopOwn[i].done) shopOwn[i] = shopOwn[i].toggled();
        continue;
      }
      shopOwn.add(ShopOwn('sh${DateTime.now().microsecondsSinceEpoch}-${_careSeq++}', line));
      n++;
    }
    _careChanged();
    return n;
  }

  void toggleShopOwn(String id) {
    final i = shopOwn.indexWhere((s) => s.id == id);
    if (i < 0) return;
    shopOwn[i] = shopOwn[i].toggled();
    _careChanged();
  }

  void toggleShopPlan(String key) {
    if (_within(shopTicked[key])) {
      shopTicked.remove(key);
    } else {
      shopTicked[key] = todayDate();
    }
    _careChanged();
  }

  ShopSnapshot clearShopTicked() {
    final before = (own: [...shopOwn], ticked: {...shopTicked}, cleared: {...shopCleared});
    shopCleared.removeWhere((_, d) => !_within(d));
    for (final r in shopFromPlan) {
      if (r.done) shopCleared[r.line.key] = todayDate();
    }
    shopTicked.clear();
    shopOwn.removeWhere((s) => s.done);
    _careChanged();
    return before;
  }

  void restoreShop(ShopSnapshot s) {
    shopOwn
      ..clear()
      ..addAll(s.own);
    shopTicked
      ..clear()
      ..addAll(s.ticked);
    shopCleared
      ..clear()
      ..addAll(s.cleared);
    _careChanged();
  }
}
