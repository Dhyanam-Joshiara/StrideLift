import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/models/fast_day.dart';
import 'package:gymmane/models/home_day.dart';
import 'package:gymmane/models/insights.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/report_doc.dart';
import 'package:gymmane/models/tithi.dart';
import 'package:gymmane/models/vrat_foods.dart';
import 'package:gymmane/screens/progress_screen.dart' show showDaySheet;
import 'package:gymmane/services/fast_reminder.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/motivation.dart';
import 'package:gymmane/services/report_content.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/wear/wear_sync.dart';
import 'package:gymmane/widgets/fast_day_card.dart';
import 'package:gymmane/widgets/home_next.dart';
import 'package:sync/sync.dart';
import 'package:gymmane/widgets/ui_kit.dart' show sentenceCase;
import 'package:shared_preferences/shared_preferences.dart';

const india = SkyPlace.india;

DateTime ist(int y, int m, int d, int h, int min) => DateTime.utc(y, m, d, h, min).subtract(const Duration(minutes: 330));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    for (final family in manifest) {
      final loader = FontLoader(family['family'] as String);
      for (final font in family['fonts'] as List) {
        loader.addFont(rootBundle.load(font['asset'] as String));
      }
      await loader.load();
    }
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    FastReminder.instance.enabled = false;
    fit.resetAllData();
    fit.fastPlaceForTests = india;
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.profile
      ..age = 30
      ..heightCm = 175
      ..weightKg = 75;
    fit.bodyKnown = true;
    fit.forgetPlanSafety();
  });

  final today = todayDate();
  DateTime ago(int n) => shiftDays(today, -n);

  const ekaPlace = SkyPlace('Test', 28.6, 77.2, 330);

  void ekadashiOn(List<DateTime> days) {
    for (var y = today.year - 2; y <= today.year + 2; y++) {
      seedEkadashis(y, ekaPlace, [for (final d in days) if (d.year == y) d]);
    }
    fit.fastPlaceForTests = ekaPlace;
  }

  void rulesSince(DateTime day) => fit.fastDays.till = shiftDays(day, -1);

  void eat(DateTime day, String id, Meal meal, {double grams = 300}) {
    fit.setNutritionDay(day);
    fit.logFood(FoodLibrary.byId(id)!.item('en'), servings: grams / 100, meal: meal);
    fit.setNutritionDay(today);
  }

  void eatNormal(DateTime day) {
    eat(day, 'a:poha', Meal.breakfast, grams: 400);
    eat(day, 'a:steamed-rice', Meal.lunch, grams: 500);
    eat(day, 'a:roti', Meal.dinner, grams: 200);
  }

  group('the sky', () {
    test('the eleventh tithi starts and ends when the published tables for New Delhi say', () {
      final published = [
        (ist(2026, 1, 13, 15, 17), ist(2026, 1, 14, 17, 52)),
        (ist(2026, 1, 28, 16, 35), ist(2026, 1, 29, 13, 55)),
        (ist(2026, 2, 12, 12, 22), ist(2026, 2, 13, 14, 25)),
        (ist(2026, 2, 27, 0, 33), ist(2026, 2, 27, 22, 32)),
        (ist(2026, 5, 26, 5, 10), ist(2026, 5, 27, 6, 21)),
        (ist(2026, 6, 11, 0, 57), ist(2026, 6, 11, 22, 36)),
        (ist(2026, 6, 24, 18, 12), ist(2026, 6, 25, 20, 9)),
      ];
      final worked = elevenths(DateTime.utc(2026), DateTime.utc(2027));
      for (final (start, end) in published) {
        final x = worked.firstWhere((x) => x.start.difference(start).inHours.abs() < 24);
        expect(x.start.difference(start).inMinutes.abs(), lessThanOrEqualTo(3), reason: '$start');
        expect(x.end.difference(end).inMinutes.abs(), lessThanOrEqualTo(3), reason: '$end');
      }
    });

    test('the fast days match the published days', () {
      final y26 = ekadashisIn(2026), y27 = ekadashisIn(2027);
      for (final d in [
        DateTime(2026, 1, 14), DateTime(2026, 1, 29), DateTime(2026, 2, 13), DateTime(2026, 2, 27), DateTime(2026, 5, 27),
        DateTime(2026, 6, 11), DateTime(2026, 6, 25), DateTime(2026, 7, 10),
      ]) {
        expect(y26, contains(d));
      }
      for (final d in [DateTime(2027, 1, 3), DateTime(2027, 6, 1), DateTime(2027, 6, 30), DateTime(2027, 7, 14), DateTime(2027, 12, 23)]) {
        expect(y27, contains(d));
      }
      expect(y26, hasLength(24));
      expect(y27, hasLength(25));
    });

    test('a later calendar moves only the days whose tithi starts too late', () {
      final plain = ekadashisIn(2026), later = ekadashisIn(2026, later: true);
      expect(later, contains(DateTime(2026, 7, 11)));
      expect(later, contains(DateTime(2026, 1, 14)));
      expect([for (final (i, d) in plain.indexed) later[i].difference(d).inHours ~/ 24], everyElement(inInclusiveRange(0, 1)));
      expect([for (final (i, d) in plain.indexed) if (later[i] != d) d], [DateTime(2026, 7, 10), DateTime(2026, 11, 20)]);
    });

    test('24 to 26 days a year from 2025 to 2040, never two close together', () {
      for (final later in [false, true]) {
        final all = [for (var y = 2025; y <= 2040; y++) ...ekadashisIn(y, later: later)];
        for (var y = 2025; y <= 2040; y++) {
          expect(all.where((d) => d.year == y).length, inInclusiveRange(24, 26));
        }
        for (var i = 1; i < all.length; i++) {
          final gap = DateTime.utc(all[i].year, all[i].month, all[i].day)
              .difference(DateTime.utc(all[i - 1].year, all[i - 1].month, all[i - 1].day))
              .inDays;
          expect(gap, inInclusiveRange(13, 16), reason: '${all[i]}');
        }
      }
    });

    test('sunrise and places', () {
      final delhi = sunriseOn(DateTime(2026, 1, 14), india).add(const Duration(minutes: 330));
      expect(delhi.hour * 60 + delhi.minute, inInclusiveRange(7 * 60 + 10, 7 * 60 + 20));
      expect(placeFor(january: 330, july: 330).name, 'New Delhi');
      expect(placeFor(january: 0, july: 60).name, 'London');
      expect(placeFor(january: -300, july: -240).name, 'New York');
      expect(placeFor(january: 660, july: 600).name, 'Sydney');
      expect(placeFor(january: 765, july: 765).offset, 765);
      expect(ekadashisIn(2027, place: placeFor(january: -300, july: -240)).first, DateTime(2027, 1, 2));
      for (final (january, july) in [(780, 780), (840, 840), (-660, -660), (60, 120), (765, 825)]) {
        expect(ekadashisIn(2027, place: placeFor(january: january, july: july)).length, inInclusiveRange(24, 26));
      }
    });
  });

  group('the plan', () {
    test('Monday one meal, Ekadashi before Monday, several days in between', () {
      final f = FastDays()..weekly[DateTime.monday] = FastKind.meal;
      expect(f.planned(DateTime(2026, 7, 6), india)!.kind, FastKind.meal);
      expect(f.planned(DateTime(2026, 7, 7), india), isNull);
      f
        ..ekadashi = true
        ..ekadashiKind = FastKind.fruits;
      expect(f.planned(DateTime(2026, 4, 13), india)!.why, FastWhy.ekadashi);
      expect(f.planned(DateTime(2026, 4, 13), india)!.kind, FastKind.fruits);
      f.spans.add(FastSpan('s', DateTime(2026, 10, 11), DateTime(2026, 10, 20), FastKind.vratMeal));
      expect(f.planned(DateTime(2026, 10, 12), india)!.why, FastWhy.span);
      expect(f.planned(DateTime(2026, 10, 21), india), isNull);
    });

    test('one date can move by a day and back, never further', () {
      final f = FastDays()..ekadashi = true;
      final worked = DateTime(2026, 7, 10);
      f.move(worked, 1);
      f.move(worked, 1);
      expect(f.isEkadashi(DateTime(2026, 7, 11), india), isTrue);
      expect(f.isEkadashi(worked, india), isFalse);
      f.move(worked, -1);
      expect(f.moved, isEmpty);
      expect(f.isEkadashi(worked, india), isTrue);
    });

    test('saved, restored, merged and tolerant of nonsense', () {
      fit
        ..setFastWeekday(DateTime.monday, FastKind.meal)
        ..setEkadashi(true)
        ..setEkadashiKind(FastKind.fruits)
        ..moveEkadashi(DateTime(2027, 1, 3), 1)
        ..setEkadashiLater(true)
        ..addFastSpan(DateTime(2027, 4, 7), DateTime(2027, 4, 15), FastKind.vratMeal)
        ..setFastRemind(true)
        ..setFastFoodFine('a:potato')
        ..setFastDay(ago(3), FastKind.fruits)
        ..toldFastDays();
      final saved = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      final before = jsonEncode(fit.fastDaysJson());
      fit.resetAllData();
      expect(fit.fastDaysJson(), isNull);
      expect(fit.toJson().containsKey('fastDays'), isFalse);
      expect(fit.tryApplyBackup(saved), isTrue);
      expect(jsonEncode(fit.fastDaysJson()), before);
      final other = jsonDecode(jsonEncode(saved)) as Map<String, dynamic>;
      ((other['fastDays'] as Map)['days'] as Map)[fastKey(ago(9))] = 'meal';
      final merged = mergeStates(saved, other, incomingNewer: true);
      expect(((merged['fastDays'] as Map)['days'] as Map), hasLength(2));
      expect((merged['fastDays'] as Map)['spans'], hasLength(1));
      fit.loadFastDays({
        'days': {'x': 'meal', '2026-01-01': 'water', '2026-01-02': 'no', '2026-01-03': 'vrat'},
        'week': {'9': 'meal', '2': 7, '3': 'fruit'},
        'moved': {'2026-01-01': 5},
        'spans': [3, {'id': 's', 'from': '2026-02-02', 'to': '2026-01-01', 'kind': 'meal'}],
        'okFoods': ['a'],
      });
      expect(fit.fastDays.days, {'2026-01-02': null, '2026-01-03': FastKind.vratMeal});
      expect(fit.fastDays.weekly, {3: FastKind.fruits});
      expect(fit.fastDays.moved, isEmpty);
      expect(fit.fastDays.spans, isEmpty);
      fit.loadFastDays('old');
      expect(fit.fastDaysJson(), isNull);
    });

    test('it stays on the phone, not on the watch', () {
      fit.setFastDay(today, FastKind.meal);
      expect(fit.toJson().containsKey('fastDays'), isTrue);
      expect(slimForWatch(fit.toJson()).containsKey('fastDays'), isFalse);
    });
  });

  group('the app asks and does not decide', () {
    setUp(() {
      ekadashiOn([today]);
      fit.setEkadashi(true);
    });

    test('ask me each time: planned, then yes, not today and undo', () {
      expect(fit.fastAskOn(today)!.kind, FastKind.fruits);
      expect(fit.fastOn(today), isNull);
      final undo = fit.fastDayUndo(today);
      fit.setFastDay(today, FastKind.meal);
      expect(fit.fastAskOn(today), isNull);
      expect(fit.fastOn(today), FastKind.meal);
      undo();
      expect(fit.fastAskOn(today), isNotNull);
      fit.setFastDay(today, null);
      expect(fit.fastAskOn(today), isNull);
      expect(fit.fastQuiet(today), isFalse);
    });

    test('two meals logged: nobody asks any more', () {
      eat(today, 'a:poha', Meal.breakfast);
      expect(fit.fastAskOn(today), isNotNull);
      eat(today, 'a:roti', Meal.lunch);
      expect(fit.fastAskOn(today), isNull);
    });

    test('under 18, eating care, pregnancy and Ramadan: not offered and not asked', () {
      expect(fit.fastDaysOffered, isTrue);
      fit.setPlanSafety(const PlanSafety({HealthFact.eating}));
      expect((fit.fastDaysOffered, fit.fastAskOn(today)), (false, null));
      fit.setPlanSafety(const PlanSafety({HealthFact.pregnant}));
      expect((fit.fastDaysOffered, fit.fastAskOn(today)), (false, null));
      fit.setFastDay(today, FastKind.fruits);
      expect(fit.fastOn(today), isNull);
      fit.setPlanSafety(const PlanSafety({}));
      fit.profile.age = 16;
      expect((fit.fastDaysOffered, fit.fastAskOn(today)), (false, null));
      fit.profile.age = 30;
      fit.setFastDay(today, FastKind.fruits);
      expect(fit.fastOn(today), FastKind.fruits);
      fit.setRamadan(true);
      expect((fit.fastDaysOffered, fit.fastOn(today), fit.fastAskOn(today)), (false, null, null));
      fit.setRamadan(false);
      expect(fit.fastOn(today), FastKind.fruits);
    });

    test('blood pressure and diabetes ask for the doctor', () {
      expect(fit.fastDayNeedsDoctor, isFalse);
      fit.setPlanSafety(const PlanSafety({HealthFact.pressure}));
      expect(fit.fastDayNeedsDoctor, isTrue);
      expect(fit.fastDaysOffered, isTrue);
      fit.setPlanSafety(const PlanSafety({HealthFact.diabetes}));
      expect(fit.fastDayNeedsDoctor, isTrue);
    });
  });

  group('a day with a fixed kind counts by itself', () {
    final weekday = today.weekday;

    test('from the start of the day, without a question', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      expect(fit.fastOn(today), FastKind.meal);
      expect(fit.fastAskOn(today), isNull);
      expect(fit.fastOn(shiftDays(today, 7)), FastKind.meal);
      expect(fastPlateWords(today)!.$1, t.fdDayMeal);
      fit.setFastDay(today, FastKind.vratMeal);
      expect(fit.fastOn(today), FastKind.vratMeal);
      final undo = fit.fastDayUndo(today);
      fit.setFastDay(today, null);
      expect(fit.fastOn(today), isNull);
      undo();
      expect(fit.fastOn(today), FastKind.vratMeal);
    });

    test('Ekadashi with a kind and several days too', () {
      ekadashiOn([today]);
      fit.setEkadashiKind(FastKind.fruits);
      fit.setEkadashi(true);
      expect(fit.fastOn(today), FastKind.fruits);
      expect(fit.fastAskOn(today), isNull);
      fit.setEkadashi(false);
      expect(fit.fastOn(today), isNull);
      fit.addFastSpan(today, shiftDays(today, 3), FastKind.vratMeal);
      expect([for (var i = 0; i < 5; i++) fit.fastOn(shiftDays(today, i))], [for (var i = 0; i < 4; i++) FastKind.vratMeal, null]);
    });

    test('a weekday that is also Ekadashi with ask: one question with the kind of the weekday', () {
      ekadashiOn([today, ago(7)]);
      fit
        ..setFastWeekday(weekday, FastKind.meal)
        ..setEkadashi(true);
      fit.fastDays.ekadashiLast = FastKind.fruits;
      expect(fit.fastAskOn(today)!.kind, FastKind.meal);
      expect(fit.fastOn(today), isNull);
      rulesSince(ago(10));
      expect(fit.fastOn(ago(7)), FastKind.meal, reason: 'the weekday still holds when nobody answered');
    });

    test('ask without an answer never counts', () {
      ekadashiOn([ago(3)]);
      fit.setEkadashi(true);
      rulesSince(ago(10));
      fit.setFastRemind(true);
      expect(fit.fastOn(ago(3)), isNull);
      expect(fit.fastDays.kept, isEmpty);
    });

    test('never backwards, and past days that nobody touched count', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      expect(fit.fastOn(ago(7)), isNull);
      rulesSince(ago(15));
      expect(fit.fastOn(ago(7)), FastKind.meal);
      expect(fit.fastOn(ago(14)), FastKind.meal);
      expect(fit.fastOn(ago(21)), isNull);
      fit.setFastRemind(true);
      expect(fit.fastDays.kept, {fastKey(ago(7)): FastKind.meal, fastKey(ago(14)): FastKind.meal});
      expect(fit.fastDays.till, ago(1));
      expect(fit.fastOn(ago(7)), FastKind.meal);
    });

    test('changing or switching off a rule leaves the past alone, switching on again as well', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      rulesSince(ago(8));
      fit.setFastWeekday(weekday, FastKind.fruits);
      expect((fit.fastOn(ago(7)), fit.fastOn(today)), (FastKind.meal, FastKind.fruits));
      fit.setFastWeekday(weekday, null);
      expect((fit.fastOn(ago(7)), fit.fastOn(today)), (FastKind.meal, null));
      expect(fit.fastDays.till, isNull);
      fit.setFastWeekday(ago(2).weekday, FastKind.meal);
      expect(fit.fastOn(ago(2)), isNull);
      fit.setFastDay(ago(7), null);
      expect(fit.fastOn(ago(7)), isNull);
    });

    test('moving a date or a later calendar leaves past Ekadashis alone', () {
      ekadashiOn([ago(5)]);
      fit
        ..setEkadashiKind(FastKind.fruits)
        ..setEkadashi(true);
      rulesSince(ago(10));
      fit.moveEkadashi(ago(5), 1);
      expect((fit.fastOn(ago(5)), fit.fastOn(ago(4))), (FastKind.fruits, null));
    });

    test('three normal main meals: not a fasting day in averages, unless the person said so', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      rulesSince(ago(8));
      eatNormal(ago(7));
      expect(fit.fastOn(ago(7)), isNull);
      expect(fit.fastsIn(ago(8), ago(6)).days, 0);
      fit.setFastDay(ago(7), FastKind.meal);
      expect(fit.fastOn(ago(7)), FastKind.meal);
      fit.addFastSpan(today, today, FastKind.fruits);
      for (final m in [Meal.breakfast, Meal.lunch, Meal.dinner]) {
        eat(today, 'a:banana', m);
      }
      expect(fit.fastOn(today), FastKind.fruits, reason: 'three times fruit is fasting food');
      eatNormal(today);
      expect(fit.fastOn(today), isNull);
    });

    test('rules rest under 18, with eating care and in pregnancy, and those days never count later', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      for (final fact in [HealthFact.eating, HealthFact.pregnant]) {
        fit.setPlanSafety(PlanSafety({fact}));
        expect((fit.fastOn(today), fit.fastQuiet(today)), (null, false));
      }
      rulesSince(ago(8));
      fit.setFastRemind(true);
      expect(fit.fastDays.kept, isEmpty);
      fit.setPlanSafety(const PlanSafety({}));
      expect((fit.fastOn(ago(7)), fit.fastOn(today)), (null, FastKind.meal));
      fit.profile.age = 16;
      expect(fit.fastOn(today), isNull);
    });

    test('kept days survive saving, resetting clears them', () {
      fit.setFastWeekday(weekday, FastKind.meal);
      rulesSince(ago(8));
      fit.setFastRemind(true);
      final saved = jsonDecode(jsonEncode(fit.toJson())) as Map<String, dynamic>;
      fit.resetAllData();
      expect(fit.fastOn(ago(7)), isNull);
      fit.tryApplyBackup(saved);
      expect((fit.fastOn(ago(7)), fit.fastOn(today)), (FastKind.meal, FastKind.meal));
    });
  });

  group('what a fasting day changes', () {
    test('no usual meal, no missing meal, no open food on Home, water stays', () {
      for (var i = 1; i <= 7; i++) {
        eatNormal(ago(i));
      }
      final noon = DateTime(today.year, today.month, today.day, 13);
      expect(fit.usualFor(Meal.lunch), isNotNull);
      expect(fit.missingMeal(noon), isNotNull);
      expect(homeNext(noon), contains(NextThing.food));
      fit.setTracker(Tracker.fasting, true);
      fit.setFastDay(today, FastKind.meal);
      fit.startFast();
      expect(fit.usualFor(Meal.lunch), isNull);
      expect(fit.plateIdea(Meal.lunch), isNull);
      expect(fit.missingMeal(noon), isNull);
      expect(homeNext(noon), isNot(contains(NextThing.food)));
      expect(fit.waterSilent, isFalse);
      expect(fit.eveningWater, isTrue);
      fit.setFastDay(today, null);
      expect(fit.waterSilent, isTrue);
    });

    test('goals of all days stay as they are', () {
      final before = [for (var i = 0; i < 7; i++) fit.goalsFor(ago(i)).kcal];
      fit.setFastDay(today, FastKind.meal);
      fit.setFastDay(ago(1), FastKind.meal);
      expect([for (var i = 0; i < 7; i++) fit.goalsFor(ago(i)).kcal], before);
    });

    test('averages tell the days without fasting apart', () {
      final day = ago(3);
      for (var i = 1; i <= 5; i++) {
        eatNormal(ago(i));
      }
      final usual = fit.totalOn(ago(1)).kcal.round();
      for (final e in fit.entriesOn(day)) {
        fit.removeEntry(e.id);
      }
      eat(day, 'a:banana', Meal.dinner);
      fit.setFastDay(day, FastKind.fruits);
      expect(fit.fastsIn(ago(5), ago(1)), (days: 1, energy: usual));
      expect(fastWithout(ago(5), ago(1)), 'Without 1 fasting day: ${fit.energyText(usual)} a day');
      final r = fit.rangeReport(ago(5), ago(1));
      final text = '${[for (final b in reportBlocks(r, ReportKind.nutrition)) if (b is RepGroup) b.lines.join() else if (b is RepDay) b.subtitle]}';
      expect(text, contains('Without 1 fasting day'));
      expect(text, contains('Fasting day, fruits and fasting food'));
      expect(fit.reportNutritionCsv(r).split('\n').first, endsWith('fasting_day'));
      expect(fit.reportNutritionCsv(r), contains(',fruits'));
      fit.setTracker(Tracker.calories, false);
      expect(fastWithout(ago(5), ago(1)), isNull);
    });

    test('insights, patterns and weight hints do not learn from it', () {
      final logged = {for (var i = 1; i <= 8; i++) ago(i), ago(20)};
      Insight? logging(Set<DateTime> fasts) =>
          buildInsights(today: today, logged: logged, fasts: fasts).where((i) => i.kind == InsightKind.logging).firstOrNull;
      expect(logging({}), isNotNull);
      expect(logging({ago(9), ago(10)}), isNull);
    });

    test('My plan never answers a fasting time with less food', () {
      final from = today.subtract(const Duration(days: 40));
      final plan = FoodPlan(
        goal: PlanGoal.lose, style: EatStyle.anything, move: DayMove.sitting, years: LiftYears.fresh, sessions: 3,
        pace: PlanPace.gentle, maintenance: 2600, kcal: 2300, protein: 120, carbs: 280, fat: 70, fiber: 30, water: 2500,
        weeklyKg: -0.3, startKg: 80, from: from, changed: from, habits: false,
      );
      const body = EnergyInput(sex: 'male', age: 30, heightCm: 178, weightKg: 80, goal: PlanGoal.lose, sessions: 3, safety: PlanSafety({}));
      PlanReview review(int fasts, double pace) =>
          PlanReview.of(plan: plan, now: body, kcal: 2300, today: today, actualWeekly: pace, fastDays: fasts);
      expect(review(0, 0.1).kind, PlanCheck.less);
      expect(review(4, 0.1).kind, PlanCheck.fasting);
      expect(review(4, 0.1).proposes, isFalse);
      expect(review(4, -0.8).kind, PlanCheck.more);
    });

    test('a food nudge skips fasting days', () {
      final fasts = {shiftDays(today, 1), shiftDays(today, 2)};
      final nudges = planNudges(MotivationSnapshot(
          now: DateTime(today.year, today.month, today.day, 6), topics: {NudgeTopic.food}, fasting: fasts.contains));
      final days = {for (final n in nudges) if (n.kind != NudgeKind.farewell) dayOf(n.at)};
      expect(days, isNotEmpty);
      expect(days.intersection(fasts), isEmpty);
    });

    test('missions leave breakfast and full days alone', () {
      eatNormal(ago(2));
      expect(fit.missionFacts(week: fit.weekStartOf(today)).breakfastOk, isTrue);
      fit.setFastDay(ago(1), FastKind.meal);
      expect(fit.missionFacts(week: fit.weekStartOf(today)).breakfastOk, isFalse);
    });

    test('one training sentence, below pain, illness and bad sleep', () {
      ReadyTip tip({bool sick = false, String? pain, Readiness day = const Readiness(), int? hardRow}) =>
          readyScore(ReadyInput(fasting: true, sickToday: sick, painAt: pain, day: day, hardRow: hardRow ?? 0)).tip;
      expect(tip(), ReadyTip.fasting);
      expect(tip(sick: true), ReadyTip.sick);
      expect(tip(pain: 'x'), ReadyTip.careful);
      expect(tip(day: const Readiness(sleep: [4], lastNight: 4)), isNot(ReadyTip.fasting));
      expect(readyScore(const ReadyInput(fasting: true, work: ReadyWork.rest)).tip, ReadyTip.freeDay);
      final plain = readyScore(const ReadyInput(lastNight: 8, mood: 4, recovered: 1));
      final fasting = readyScore(const ReadyInput(lastNight: 8, mood: 4, recovered: 1, fasting: true));
      expect(fasting.number, plain.number);
      expect(fasting.reasons.first.why, ReadyWhy.fasting);
      expect(fasting.reasons.length, lessThanOrEqualTo(3));
    });
  });

  group('fasting foods', () {
    test('what is usual and what is not', () {
      VratFit of(String id) => fit.vratFitOf(id);
      for (final id in ['a:sabudana-khichdi', 'a:banana', 'a:whole-milk', 'a:dahi', 'a:potato', 'a:almonds', 'a:avocado']) {
        expect(of(id), VratFit.usual, reason: id);
      }
      for (final id in ['a:steamed-rice', 'a:roti', 'a:dal-tadka', 'a:onion', 'a:garlic', 'a:egg', 'a:cod', 'a:aloo-paratha']) {
        expect(of(id), VratFit.unusual, reason: id);
      }
      expect(of('a:eggplant'), VratFit.open);
      expect(vratFit('own', 'Kuttu roti'), VratFit.usual);
      expect(vratFit('own', 'Samak rice khichdi'), VratFit.usual);
    });

    test('first in the list, marked gently, and fine for ever', () {
      final foods = [for (final id in ['a:roti', 'a:carrot', 'a:banana']) FoodLibrary.byId(id)!.item('en')];
      List<String> ids() => [for (final f in fit.fastFoodsFirst(foods)) f.id];
      expect(ids(), ['a:roti', 'a:carrot', 'a:banana']);
      fit.setFastDay(today, FastKind.meal);
      expect(ids(), ['a:roti', 'a:carrot', 'a:banana']);
      expect(fit.fastFoodUnusual('a:roti'), isFalse);
      fit.setFastDay(today, FastKind.fruits);
      expect(ids(), ['a:banana', 'a:carrot', 'a:roti']);
      expect(fit.fastFoodUnusual('a:roti'), isTrue);
      fit.setFastFoodFine('a:roti');
      expect(fit.fastFoodUnusual('a:roti'), isFalse);
    });

    test('own foods by their words, own dishes by what is in them', () {
      expect(vratFit('own', 'Paneer sandwich'), VratFit.unusual);
      expect(vratFit('own', 'Banana shake'), VratFit.usual);
      expect(vratFit('own', 'Grandma special'), VratFit.open);
      expect(fit.vratFitOf('own', name: 'Hilsa', cat: FoodCat.fish), VratFit.unusual);
    });
  });

  test('the note the evening before is off, then plain, and never for an answered day', () {
    final now = DateTime(2026, 7, 8, 12);
    fit
      ..setEkadashi(true)
      ..setFastWeekday(DateTime.monday, FastKind.meal);
    expect(fit.fastNotes(now), isEmpty);
    fit.setFastRemind(true);
    final notes = fit.fastNotes(now);
    expect(notes.first.at, DateTime(2026, 7, 9, 19));
    expect(notes.first.plan.why, FastWhy.ekadashi);
    expect(notes[1].at, DateTime(2026, 7, 12, 19));
    expect(notes.length, FastReminder.slots);
    expect(FastReminder.instance.planned.map((n) => n.title).toSet().difference({t.fdTomorrow, t.fdTomorrowEka}), isEmpty);
    fit.setFastDay(DateTime(2026, 7, 10), null);
    expect(fit.fastNotes(now).first.at, DateTime(2026, 7, 12, 19));
    fit.setFastRemind(false);
    expect(FastReminder.instance.planned, isEmpty);
  });

  group('on the screen', () {
    Future<BuildContext> open(WidgetTester tester, Size size, double text) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.view.padding = const FakeViewPadding(top: 24, bottom: 48);
      tester.view.viewPadding = const FakeViewPadding(top: 24, bottom: 48);
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const GymManeApp());
      await tester.pump(const Duration(seconds: 1));
      return tester.element(find.byType(Scaffold).first);
    }

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
    }

    Future<void> done(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 12));
    }

    for (final (size, text) in [(const Size(320, 640), 1.6), (const Size(393, 852), 1.0)]) {
      testWidgets('two taps make today a fasting day, two more undo it, $size', (tester) async {
        final context = await open(tester, size, text);
        showDaySheet(context, today);
        await settle(tester);
        await tester.ensureVisible(find.text(t.fdAsk));
        await tester.pump();
        await tester.tap(find.text(t.fdAsk));
        await settle(tester);
        expect(find.textContaining(t.fdSafe), findsOneWidget);
        await tester.ensureVisible(find.text(t.fdMeal));
        await tester.pump();
        await tester.tap(find.text(t.fdMeal));
        await settle(tester);
        expect(fit.fastOn(today), FastKind.meal);
        expect(tester.takeException(), isNull);
        showFastDaySheet(context, today);
        await settle(tester);
        expect(find.textContaining(t.fdSafe), findsNothing);
        await tester.ensureVisible(find.text(t.fdNone));
        await tester.pump();
        await tester.tap(find.text(t.fdNone));
        await settle(tester);
        expect(fit.fastOn(today), isNull);
        expect(fit.fastDays.days, isEmpty);
        expect(tester.takeException(), isNull);
        await done(tester);
      });

      testWidgets('the page of fasting days, $size', (tester) async {
        final context = await open(tester, size, text);
        showFastDaysSheet(context);
        await settle(tester);
        await tester.ensureVisible(find.bySemanticsLabel(t.weekday(1)).first);
        await tester.pump();
        await tester.tap(find.bySemanticsLabel(t.weekday(1)).first);
        await settle(tester);
        expect(fit.fastDays.weekly, {1: FastKind.meal});
        await tester.ensureVisible(find.text(t.fdEkaOn));
        await tester.pump();
        await tester.tap(find.text(t.fdEkaOn));
        await settle(tester);
        expect(fit.fastDays.ekadashi, isTrue);
        final next = fit.comingEkadashis().first;
        final later = find.bySemanticsLabel(t.fdLater(fastDayText(next.day)));
        await tester.ensureVisible(later);
        await tester.pump();
        expect(tester.getSize(later).height, greaterThanOrEqualTo(44));
        await tester.tap(later);
        await settle(tester);
        expect(fit.fastDays.moved, {fastKey(next.worked): 1});
        expect(find.text(t.fdMoved), findsOneWidget);
        await tester.ensureVisible(find.text(sentenceCase(t.done)));
        await tester.pump();
        expect(tester.getRect(find.text(sentenceCase(t.done))).bottom, lessThan(size.height - 48));
        expect(tester.takeException(), isNull);
        await done(tester);
      });

      testWidgets('Home asks quietly once, $size', (tester) async {
        ekadashiOn([today]);
        fit.setFastWeekday(today.weekday, FastKind.meal);
        fit.setEkadashi(true);
        await open(tester, size, text);
        fit.goHome();
        await settle(tester);
        await tester.dragUntilVisible(find.text(t.fdNotToday), find.byType(Scrollable).first, const Offset(0, -120));
        await tester.ensureVisible(find.text(t.fdYes));
        await tester.pump();
        expect(find.text(t.fdBothToday), findsOneWidget);
        await tester.tap(find.text(t.fdYes), warnIfMissed: false);
        await settle(tester);
        expect(fit.fastOn(today), FastKind.meal);
        expect(find.text(t.fdNotToday), findsNothing);
        expect(tester.takeException(), isNull);
        await done(tester);
      });

      testWidgets('a doctor question comes first with high blood pressure, $size', (tester) async {
        fit.setPlanSafety(const PlanSafety({HealthFact.pressure}));
        final context = await open(tester, size, text);
        showFastDaySheet(context, today);
        await settle(tester);
        await tester.ensureVisible(find.text(t.fdMeal));
        await tester.pump();
        await tester.tap(find.text(t.fdMeal));
        await settle(tester);
        expect(find.text(t.fdDoctorAsk), findsOneWidget);
        expect(fit.fastOn(today), isNull);
        await tester.tap(find.text(t.fastAskYes));
        await settle(tester);
        expect(fit.fastOn(today), FastKind.meal);
        expect(tester.takeException(), isNull);
        await done(tester);
      });
    }

    testWidgets('a fixed day does not ask on Home', (tester) async {
      fit.setFastWeekday(today.weekday, FastKind.meal);
      await open(tester, const Size(393, 2400), 1);
      fit.goHome();
      await settle(tester);
      expect(find.byType(HomeNextCard), findsOneWidget);
      expect(find.text(t.fdNotToday), findsNothing);
      expect(find.text(t.fdEkaToday), findsNothing);
      await done(tester);
    });

    testWidgets('the Fasting card on Food has the row and the timer still runs', (tester) async {
      fit.setTracker(Tracker.fasting, true);
      fit.startFast();
      await open(tester, const Size(393, 1800), 1);
      fit.goNutritionTab();
      await settle(tester);
      expect(find.text(t.fastEnd), findsOneWidget);
      expect(find.byType(FastDayRow), findsOneWidget);
      fit.setFastDay(today, FastKind.meal);
      await settle(tester);
      expect(find.text(t.fdDayMeal), findsWidgets);
      expect(fit.fasting, isTrue);
      expect(tester.takeException(), isNull);
      await done(tester);
    });

    testWidgets('a marked food can be fine for ever', (tester) async {
      fit.setFastDay(today, FastKind.fruits);
      final food = FoodLibrary.byId('a:roti')!.item('en');
      await tester.pumpWidget(MaterialApp(
        theme: ThemeData(extensions: const [GymColors.dark]),
        home: Scaffold(body: ListenableBuilder(listenable: fit, builder: (_, _) => FastFoodMark(food.id, name: food.name, cat: food.cat))),
      ));
      expect(find.text(t.fdNotFast).evaluate().length + find.text(t.fdNotEka).evaluate().length, 1);
      fit.setFastFoodFine(food.id);
      await tester.pump();
      expect(find.byType(Icon), findsNothing);
      await done(tester);
    });
  });
}
