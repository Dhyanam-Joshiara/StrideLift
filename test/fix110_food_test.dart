import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/models/energy_plan.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/models/workout.dart' show BodyweightEntry;
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/week_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.bodyKnown = true;
    fit.gamification = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
    fit.setUseKj(false);
    fit.profile
      ..sex = 'male'
      ..age = 34
      ..heightCm = 180
      ..weightKg = 80;
    FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync());
  });

  group('high blood pressure or regular medicines', () {
    const pressure = PlanSafety({HealthFact.pressure});
    EnergyInput lose(PlanSafety safety) => EnergyInput(
        sex: 'male', age: 45, heightCm: 172, weightKg: 88, goal: PlanGoal.lose, sessions: 3, safety: safety);

    test('leads to the gentle pace and a word with the doctor, water and protein stay', () {
      final p = lose(pressure), other = lose(const PlanSafety({}));
      expect([for (final o in other.options) o.pace], PlanPace.values);
      expect([for (final o in p.options) o.pace], [PlanPace.gentle]);
      expect(p.notes, contains(PlanNote.pressure));
      expect(p.waterMl, other.waterMl);
      expect(p.waterMl, isNotNull);
      expect(p.proteinPerKg, other.proteinPerKg);
      expect(p.habitsOnly, isFalse);
    });

    test('is saved, old answers load, and an older app reads it as careful', () {
      PlanSafety? back(PlanSafety s) => PlanSafety.fromJson(jsonDecode(jsonEncode(s.toJson())));
      expect(back(pressure)!.facts, {HealthFact.pressure});
      const both = PlanSafety({HealthFact.pressure, HealthFact.eating, HealthFact.kidney});
      expect(back(both)!.facts, both.facts);
      expect(PlanSafety.fromJson({'said': true, 'facts': ['heart']})!.facts, {HealthFact.heart});
      expect(PlanSafety.fromJson({'said': true, 'facts': <String>[]})!.said, isTrue);
      expect(pressure.toJson()['facts'], ['pressure']);
      expect(both.toJson()['facts'], isNot(contains('pressure')));
      expect(PlanSafety.fromJson({'said': true, 'facts': ['newer']})!.said, isFalse);
    });

    test('asks for the doctor before a hard race programme, not more', () {
      final plain = fit.missionCare;
      fit.setPlanSafety(pressure);
      expect(fit.raceCare, {RaceCare.pressure});
      expect(fit.missionCare, plain);
      expect(fit.waterReminderOffered, isTrue);
      expect(fit.fastNeedsDoctor, isFalse);
    });
  });

  test('Your week shows what a person who only logs food does', () {
    final from = shiftDays(fit.weekStartDate, -7);
    final noon = from.add(const Duration(hours: 12));
    for (var i = 0; i < 3; i++) {
      fit.setNutritionDay(shiftDays(from, i));
      fit.logQuick('Dal', const Macros(kcal: 300, protein: 12));
    }
    fit.setNutritionDay(from);
    fit.addWater(250);
    fit.bodyweight
      ..add(BodyweightEntry(noon, 78))
      ..add(BodyweightEntry(shiftDays(from, 5).add(const Duration(hours: 8)), 77.5));
    final w = weekSummary(from);
    expect([for (final r in weekRows(w)) (r.$1, r.$2)], [
      (t.repFoodDays, '3'),
      (t.wkWater, '1'),
      (t.repWeight, t.repFromTo('78 kg', '77.5 kg')),
    ]);
    expect(weekShareText(w), isNot(contains('kg')));
    expect(weekShareText(w), isNot(contains(t.wkStatWorkouts)));
  });
}
