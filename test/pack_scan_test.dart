import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/brand.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/barcode.dart';
import 'package:gymmane/models/food_pack.dart';
import 'package:gymmane/models/nutrition.dart';
import 'package:gymmane/screens/nutrition_screen.dart';
import 'package:gymmane/services/food_library.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/pack_lookup.dart';
import 'package:gymmane/services/pack_scanner.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/ui_kit.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sync/sync.dart';

const biscuitCode = '8901719110849';
const colaCode = '5000112637922';

Map<String, dynamic> builtByHand(String code, Map<String, dynamic> product) =>
    {'code': code, 'product': product, 'status': 1, 'status_verbose': 'product found'};

final biscuits = builtByHand(biscuitCode, {
  'product_name': 'Glucose Biscuits',
  'product_name_en': 'Glucose Biscuits',
  'brands': 'Test Bakers, Test Group',
  'quantity': '100 g',
  'product_quantity': '100',
  'product_quantity_unit': 'g',
  'serving_size': '3 biscuits (18.8 g)',
  'serving_quantity': 18.8,
  'serving_quantity_unit': 'g',
  'nutrition_data_per': '100g',
  'nutriments': {
    'energy-kcal_100g': 454,
    'energy-kj_100g': 1900,
    'energy_100g': 1900,
    'proteins_100g': 6.9,
    'carbohydrates_100g': 77.3,
    'sugars_100g': 25.5,
    'fat_100g': 13,
    'saturated-fat_100g': 6,
    'salt_100g': 0.75,
    'sodium_100g': 0.3,
    'fiber_100g': '1.2',
  },
  'categories_tags': ['en:snacks', 'en:biscuits'],
});

final cola = builtByHand(colaCode, {
  'product_name': 'Cola',
  'brands': 'Cola House',
  'quantity': '6 x 330 ml',
  'product_quantity': 1980,
  'product_quantity_unit': 'ml',
  'nutriments': {'energy_100g': 180, 'proteins_100g': 0, 'carbohydrates_100g': 10.6, 'sugars_100g': 10.6, 'fat_100g': 0, 'salt_100g': 0},
  'categories_tags': ['en:beverages', 'en:colas'],
});

const unknown = {'code': '96385074', 'status': 0, 'status_verbose': 'product not found'};

http.Response json(Object body, [int status = 200]) =>
    http.Response.bytes(utf8.encode(jsonEncode(body)), status, headers: {'content-type': 'application/json'});

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  final asked = <http.Request>[];
  Future<http.Response> Function(http.Request) answer = (_) async => json(unknown, 404);
  var native = <String, Object? Function(MethodCall)>{};

  setUpAll(() => FoodLibrary.parse(File('assets/data/foods.tsv').readAsStringSync()));

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    asked.clear();
    PackLookup.instance = PackLookup(client: MockClient((r) {
      asked.add(r);
      return answer(r);
    }));
    native = {
      'state': (_) => {'camera': true, 'granted': true},
      'ask': (_) => 'granted',
      'scan': (_) => {'end': 'code', 'text': biscuitCode, 'format': 'EAN_13'},
    };
    binding.defaultBinaryMessenger.setMockMethodCallHandler(PackScanner.channel, (c) async => native[c.method]?.call(c));
  });

  tearDown(() => binding.defaultBinaryMessenger.setMockMethodCallHandler(PackScanner.channel, null));

  FoodItem read(Map<String, dynamic> body, String code) {
    final r = readPack(body, code);
    expect(r.read, PackRead.found);
    return r.food!;
  }

  group('codes', () {
    String? ok(String raw, [String format = '']) {
      final r = readBarcode(raw, format: format);
      return r.problem == null ? r.code : null;
    }

    test('the common kinds are read and the check digit is verified', () {
      expect(ok(biscuitCode), biscuitCode);
      expect(ok('8 901719 110849'), biscuitCode);
      expect(ok('96385074'), '96385074');
      expect(ok('036000291452'), '0036000291452');
      expect(ok('0036000291452'), '0036000291452');
      expect(ok('01234565', 'UPC_E'), '0012345000065');
      expect(ok('01234565'), '0012345000065');
      expect(ok('04252614', 'UPC_E'), '0042100005264');
      expect(readBarcode('8901719110848').problem, CodeProblem.check);
      expect(readBarcode('0000000000000').problem, CodeProblem.check);
      expect(readBarcode('12345').problem, CodeProblem.length);
      expect(readBarcode('').problem, CodeProblem.empty);
      expect(readBarcode('hello').problem, CodeProblem.notNumbers);
    });

    test('a QR code counts only with a product number inside', () {
      expect(ok('https://id.gs1.org/01/09506000134352/10/ABC?17=261231', 'QR_CODE'), '9506000134352');
      expect(ok('https://brand.example/gtin/8901719110849', 'QR_CODE'), biscuitCode);
      expect(ok('(01)09506000134352(10)ABC', 'QR_CODE'), '9506000134352');
      expect(ok('https://brand.example/offer?id=123456789012', 'QR_CODE'), isNull);
      expect(ok('8901719110849 is our number', 'QR_CODE'), isNull);
    });
  });

  group('reading the answer', () {
    test('a complete product', () {
      final f = read(biscuits, biscuitCode);
      expect(f.name, 'Glucose Biscuits, Test Bakers');
      expect((f.grams, f.liquid, f.odd, f.missing.isEmpty), (100, false, false, true));
      expect(f.macros.kcal, 454);
      expect(f.macros.sodium, closeTo(300, 0.01));
      expect(f.macros.fiber, 1.2);
      expect([for (final p in f.portions) p.name], ['biscuit', kPackUnit]);
      expect(f.portions.first.grams, closeTo(6.27, 0.01));
    });

    test('kJ only becomes kcal, and a drink is counted in ml', () {
      final f = read(cola, colaCode);
      expect(f.macros.kcal, closeTo(43.02, 0.01));
      expect(f.liquid, isTrue);
      expect(f.missing, {'fi', 'sa'});
      expect([for (final p in f.portions) (p.name, p.grams)], [(kSingleUnit, 330)]);
      expect(f.odd, isFalse);
    });

    test('missing values are unknown, not zero', () {
      final f = read(builtByHand(biscuitCode, {
        'product_name': 'Mystery mix',
        'nutriments': {'energy-kcal_100g': 380, 'proteins_100g': 9},
      }), biscuitCode);
      expect(f.missing, containsAll(['c', 'f', 'fi', 'su', 'na', 'sa']));
      expect(f.missing, isNot(contains('k')));
      expect(f.odd, isFalse);
      final back = FoodItem.fromJson((jsonDecode(jsonEncode(f.toJson())) as Map).cast());
      expect(back.missing, f.missing);
    });

    test('per serving only, with and without a weight', () {
      Map<String, dynamic> each(Map<String, dynamic> more) => builtByHand(biscuitCode, {
            'product_name': 'Bar',
            'nutrition_data_per': 'serving',
            'nutriments': {'energy-kcal_serving': 200, 'proteins_serving': 10, 'carbohydrates_serving': 20, 'fat_serving': 8.5, 'salt_serving': 0.5},
            ...more,
          });
      final weighed = read(each({'serving_size': '1 bar (50 g)', 'serving_quantity': '50'}), biscuitCode);
      expect((weighed.grams, weighed.macros.kcal, weighed.macros.sodium), (100, 400, 400));
      expect(weighed.portions.single.name, 'bar');
      final plain = read(each({'serving_size': '1 bar'}), biscuitCode);
      expect((plain.grams, plain.macros.kcal, plain.serving), (0, 200, '1 bar'));
    });

    test('numbers that cannot be right are flagged', () {
      FoodItem with_(Map<String, dynamic> n) => read(builtByHand(biscuitCode, {'product_name': 'X', 'nutriments': n}), biscuitCode);
      expect(with_({'energy-kcal_100g': 1900, 'proteins_100g': 7, 'carbohydrates_100g': 77, 'fat_100g': 13}).odd, isTrue);
      expect(with_({'energy-kcal_100g': 45, 'proteins_100g': 7, 'carbohydrates_100g': 77, 'fat_100g': 13}).odd, isTrue);
      expect(with_({'energy-kcal_100g': 400, 'proteins_100g': 70, 'carbohydrates_100g': 77, 'fat_100g': 13}).odd, isTrue);
      expect(with_({'energy-kcal_100g': 60, 'proteins_100g': 0, 'carbohydrates_100g': 2, 'sugars_100g': 20, 'fat_100g': 0}).odd, isTrue);
      expect(with_({'energy-kcal_100g': 899, 'proteins_100g': 0, 'carbohydrates_100g': 0, 'fat_100g': 99.9}).odd, isFalse);
      expect(with_({'energy-kcal_100g': 0, 'proteins_100g': 0, 'carbohydrates_100g': 0, 'fat_100g': 0}).odd, isFalse);
      expect(with_({'energy-kcal_100g': 43, 'proteins_100g': 0.5, 'carbohydrates_100g': 3.5, 'fat_100g': 0, 'alcohol_100g': 5}).odd, isFalse);
      expect(with_({'energy-kcal_100g': 350, 'proteins_100g': 13, 'carbohydrates_100g': 65, 'fiber_100g': 40, 'fat_100g': 3}).odd, isFalse);
    });

    test('unknown, empty and damaged answers', () {
      expect(readPack(unknown, '96385074').read, PackRead.unknown);
      expect(readPack(const {'status': 1}, '1').read, PackRead.damaged);
      expect(readPack(const [1, 2], '1').read, PackRead.damaged);
      expect(readPack(null, '1').read, PackRead.damaged);
      final named = readPack(builtByHand(biscuitCode, {'product_name': 'Only a name', 'nutriments': []}), biscuitCode);
      expect((named.read, named.food!.name), (PackRead.noNumbers, 'Only a name'));
      final silly = readPack(builtByHand(biscuitCode, {
        'product_name': 7,
        'brands': 3,
        'serving_quantity': 'many',
        'categories_tags': 'x',
        'nutriments': {'energy-kcal_100g': 'a lot', 'proteins_100g': -4, 'fat_100g': '9,5'},
      }), biscuitCode);
      expect((silly.read, silly.food!.macros.fat, silly.food!.missing.contains('p')), (PackRead.found, 9.5, true));
    });

    test('serving texts become portions', () {
      FoodPortion? of(String s, double g) => servingPortion(s, g);
      expect(of('1 biscuit (12.5 g)', 12.5)!.name, 'biscuit');
      expect(of('4 slices (100 g)', 100)!.grams, 25);
      expect(of('30 g', 30)!.name, kServingUnit);
      expect(of('1/2 cup (120 g)', 120)!.name, kServingUnit);
      expect(of('about 12 chips (28 g)', 28)!.name, 'about 12 chips');
      expect(of('x', 0), isNull);
      String at(String unit, double n, {double grams = 30, bool liquid = false}) => packUnitText(FoodPortion(unit, grams), n, liquid: liquid);
      expect([for (final n in [0.5, 1.0, 3.0]) at('biscuit', n)], ['½ biscuit', '1 biscuit', '3 biscuits']);
      expect([for (final n in [0.5, 1.0, 1.5, 2.0]) at(kPackUnit, n)], ['Half pack', 'Whole pack', '1½ packs', '2 packs']);
      expect([for (final n in [0.5, 1.0, 2.0]) at(kServingUnit, n, grams: 250, liquid: true)], ['125 ml', '250 ml', '500 ml']);
      expect([at(kSingleUnit, 1), at(kServingUnit, 1, grams: 0), at(kServingUnit, 2, grams: 0)], ['1 single pack', '1 portion', '2 portions']);
      expect([at('about 12 chips', 1), at('about 12 chips', 2)], ['about 12 chips', '2 × about 12 chips']);
      expect([for (final n in [0.5, 1.0, 2.0]) servingText('1 bar', n)], ['0.5 bar', '1 bar', '2 bars']);
      expect([servingText('250 ml', 1), servingText('250 ml', 2), servingText('bar', 1)], ['250 ml', '500 ml', '1 bar']);
      expect([servingText('1 scoop (30 g)', 1), servingText('handful', 1), servingText('handful', 2)], ['1 scoop (30 g)', '1 handful', '2 × handful']);
    });
  });

  group('looking up', () {
    test('sends only the barcode, with the app name and address', () async {
      answer = (_) async => json(biscuits);
      final r = await PackLookup.instance.find(biscuitCode);
      expect(r.find, PackFind.found);
      final sent = asked.single;
      expect(sent.url.host, 'world.openfoodfacts.org');
      expect(sent.url.path, '/api/v2/product/$biscuitCode.json');
      expect(sent.url.queryParameters.keys, ['fields']);
      expect(sent.headers['User-Agent'], '$kAppName/$kAppVersion ($kRepoUrl)');
      expect(sent.body, isEmpty);
      expect(fit.foodByCode(biscuitCode)!.name, 'Glucose Biscuits, Test Bakers');
    });

    test('every kind of trouble has its own answer and keeps the code', () async {
      Future<PackFind> with_(Future<http.Response> Function(http.Request) a) async {
        answer = a;
        return (await PackLookup.instance.find(biscuitCode)).find;
      }

      expect(await with_((_) async => throw const SocketException('no')), PackFind.offline);
      expect(await with_((_) async => http.Response('busy', 429)), PackFind.busy);
      expect(await with_((_) async => http.Response('down', 503)), PackFind.busy);
      expect(await with_((_) async => http.Response('<html>Sign in to the wifi</html>', 200)), PackFind.damaged);
      expect(await with_((_) async => http.Response('{"code":"89', 200)), PackFind.damaged);
      expect([for (final w in fit.waitingCodes) w.code], [biscuitCode]);
      expect(fit.waitingCodes.single.why, 'damaged');
      expect(await with_((_) async => json(unknown, 404)), PackFind.unknown);
      expect(fit.waitingCodes.single.unknown, isTrue);
    });

    testWidgets('slow internet ends by itself', (tester) async {
      answer = (_) => Completer<http.Response>().future;
      PackFind? got;
      unawaited(PackLookup.instance.find(biscuitCode).then((r) => got = r.find));
      await tester.pump(PackLookup.patience + const Duration(seconds: 1));
      expect(got, PackFind.slow);
      expect(fit.waitingCodes.single.code, biscuitCode);
      await tester.pump(const Duration(seconds: 2));
    });

    test('never more than ten questions a minute', () async {
      answer = (_) async => json(unknown, 404);
      for (var i = 0; i < 14; i++) {
        await PackLookup.instance.ask(biscuitCode);
      }
      expect(asked.length, PackLookup.perMinute);
      final now = DateTime.now();
      PackLookup.instance.clock = () => now.add(const Duration(minutes: 2));
      await PackLookup.instance.ask(biscuitCode);
      expect(asked.length, PackLookup.perMinute + 1);
    });

    test('waiting codes are tried again later, but not when the lookup is off', () async {
      fit.setPackLookup(false);
      fit.waitForCode(biscuitCode);
      fit.waitForCode('96385074');
      await PackLookup.instance.retryWaiting();
      expect(asked, isEmpty);
      fit.setPackLookup(true);
      answer = (r) async => r.url.path.contains(biscuitCode) ? json(biscuits) : json(unknown, 404);
      await PackLookup.instance.retryWaiting();
      expect(fit.packByCode(biscuitCode), isNotNull);
      expect({for (final w in fit.waitingCodes) w.code: w.unknown}, {biscuitCode: false, '96385074': true});
    });
  });

  group('saved', () {
    test('own numbers win over the list, and survive a backup, a sync and a reset', () {
      final list = read(biscuits, biscuitCode);
      fit.keepPack(list);
      fit.waitForCode('96385074');
      fit.setPackLookup(false);
      final own = fit.saveFood(
          name: 'My biscuits', code: biscuitCode, grams: 100, macros: const Macros(kcal: 460, protein: 7), missing: {'c', 'f'}, portions: list.portions);
      fit.logFood(list, servings: 0.2, meal: Meal.lunch);
      expect(fit.foodByCode(biscuitCode)!.id, own.id);
      expect(fit.searchFoods('biscuits').map((f) => f.id), [own.id]);

      final saved = (jsonDecode(jsonEncode(fit.toJson())) as Map).cast<String, dynamic>();
      fit.resetAllData();
      expect((fit.packs.isEmpty, fit.waitingCodes.isEmpty, fit.packLookup, fit.packLookupAsked), (true, true, true, false));
      expect(fit.foodByCode(biscuitCode), isNull);

      final merged = mergeStates(fit.toJson(), saved, incomingNewer: true);
      expect(fit.tryApplyBackup(merged), isTrue);
      final back = fit.foodByCode(biscuitCode)!;
      expect((back.name, back.portions.length), ('My biscuits', 2));
      expect(back.missing, {'c', 'f'});
      expect(fit.packByCode(biscuitCode)!.macros.kcal, 454);
      expect(fit.waitingCodes.single.code, '96385074');
      expect(fit.packLookup, isFalse);
      expect(fit.foodById(fit.foodLog.single.foodId)!.name, list.name);
    });

    test('an old backup without packs still loads', () {
      final old = fit.toJson();
      (old['nutrition'] as Map).remove('packs');
      expect(fit.tryApplyBackup(old), isTrue);
      expect((fit.packs.isEmpty, fit.packLookup, fit.packLookupAsked), (true, true, false));
      for (final broken in [7, 'x', [], {'items': 4, 'wait': [1, {'id': 'abc'}]}, {'items': [{'id': 'b:1'}]}]) {
        fit.loadPacks(broken);
        expect((fit.packs.isEmpty, fit.waitingCodes.isEmpty), (true, true));
      }
    });

    test('editing an own food in the big editor keeps the barcode', () {
      final own = fit.saveFood(name: 'Mix', code: biscuitCode, grams: 100, macros: const Macros(kcal: 380), missing: {'p', 'c'});
      fit.saveFood(id: own.id, name: 'Mix', grams: 100, macros: const Macros(kcal: 380, protein: 9));
      final now = fit.ownByCode(biscuitCode)!;
      expect(now.code, biscuitCode);
      expect(now.missing, {'c'});
    });
  });

  group('screens', () {
    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 150));
      }
    }

    BuildContext ctx(WidgetTester tester) => tester.element(find.byType(Scaffold).first);

    Future<void> open(WidgetTester tester, {Size size = const Size(360, 780), double text = 1.3}) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = text;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await tester.pumpWidget(const GymManeApp());
      fit.goNutritionTab();
      await settle(tester);
    }

    Future<void> tap(WidgetTester tester, Finder f) async {
      if (f.evaluate().isEmpty) {
        fail('$f is not among ${[for (final w in tester.widgetList<Text>(find.byType(Text))) w.data].skip(20).toList()}');
      }
      await tester.ensureVisible(f.last);
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(f.last);
      await settle(tester);
    }

    Future<void> close(WidgetTester tester) async {
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 15));
    }

    testWidgets('scan, ask once, log, scan another without internet', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      answer = (_) async => json(biscuits);
      await open(tester);
      unawaited(scanAndLog(ctx(tester), meal: Meal.lunch));
      await settle(tester);
      expect(find.text(t.packAskTitle), findsOneWidget);
      expect(asked, isEmpty);
      await tap(tester, find.text(t.packAskYes));
      expect(asked, hasLength(1));
      expect(find.text('Glucose Biscuits, Test Bakers'), findsOneWidget);
      expect(find.text(t.packSource), findsOneWidget);
      expect(find.text('1 biscuit'), findsOneWidget);
      await tap(tester, find.text(t.platePut));
      expect(fit.foodLog, isEmpty);
      expect(find.text('1 biscuit'), findsOneWidget);
      await tap(tester, find.textContaining(RegExp('^Log lunch')));
      expect(fit.foodLog.single.total.kcal, closeTo(28.5, 0.2));
      answer = (_) async => throw const SocketException('offline');
      unawaited(scanAndLog(ctx(tester), meal: Meal.lunch));
      await settle(tester);
      expect(find.text('1 biscuit'), findsOneWidget);
      expect(find.text(t.platePut), findsNothing, reason: 'a known pack goes straight on the plate');
      expect(asked, hasLength(1));
      debugDefaultTargetPlatformOverride = null;
      await close(tester);
    });

    testWidgets('no internet: said plainly, code kept, add it yourself', (tester) async {
      answer = (_) async => throw const SocketException('offline');
      fit.setPackLookup(true);
      await open(tester);
      unawaited(openPack(ctx(tester), biscuitCode, Meal.lunch));
      await settle(tester);
      expect(find.text(t.packOffline), findsOneWidget);
      expect(fit.waitingCodes.single.code, biscuitCode);
      await tap(tester, find.text(t.packAddOwn));
      expect(find.text(t.packCode(biscuitCode)), findsWidgets);
      await tap(tester, find.text(titleCase(t.save)));
      expect(find.text(t.packNeedName), findsOneWidget);
      final fields = find.descendant(of: find.byType(BottomSheet).last, matching: find.byType(EditableText));
      await tester.enterText(fields.at(0), 'Shop chips');
      await tester.enterText(fields.at(1), '540');
      await tester.enterText(fields.at(2), '6');
      await tester.enterText(fields.at(5), '30');
      await tap(tester, find.text(titleCase(t.save)));
      final own = fit.ownByCode(biscuitCode)!;
      expect((own.name, own.macros.kcal, own.macros.protein), ('Shop chips', 540, 6));
      expect(own.missing, containsAll(['c', 'f']));
      expect(own.portions.single.grams, 30);
      expect(fit.waitingCodes, isEmpty);
      expect(find.text(t.notKnown), findsNWidgets(2));
      expect(find.text(t.packMissing('carbs, fat')), findsOneWidget);
      expect(find.text(t.packSourceOwn), findsOneWidget);
      await close(tester);
    });

    testWidgets('wrong numbers are corrected for this barcode and win next time', (tester) async {
      fit.keepPack(read(biscuits, biscuitCode));
      await open(tester);
      unawaited(openPack(ctx(tester), biscuitCode, Meal.lunch));
      await settle(tester);
      await tap(tester, find.text(t.packWrong));
      expect(find.text(t.packFixTitle), findsOneWidget);
      await tester.enterText(find.descendant(of: find.byType(BottomSheet).last, matching: find.byType(EditableText)).at(2), '10');
      await tap(tester, find.text(titleCase(t.save)));
      final own = fit.ownByCode(biscuitCode)!;
      expect((own.macros.protein, own.macros.kcal, own.macros.sugar), (10, 454, 25.5));
      expect([for (final p in own.portions) p.name], ['biscuit', kPackUnit]);
      expect(find.text(t.packSourceOwn), findsOneWidget);
      expect(fit.foodByCode(biscuitCode)!.id, own.id);
      await close(tester);
    });

    testWidgets('a wrong check digit is explained, a right number goes on', (tester) async {
      await open(tester);
      String? got;
      unawaited(scanCode(ctx(tester)).then((c) => got = c));
      await settle(tester);
      await tester.enterText(find.byType(EditableText).last, '8901719110848');
      await tap(tester, find.text(t.packTypeGo));
      expect(find.text(t.packBadCheck), findsOneWidget);
      await tester.enterText(find.byType(EditableText).last, biscuitCode);
      await tap(tester, find.text(t.packTypeGo));
      expect(got, biscuitCode);
      await close(tester);
    }, variant: const TargetPlatformVariant({TargetPlatform.linux}));

    testWidgets('the camera is explained first, and a refusal leaves other ways', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      final calls = <String>[];
      native['state'] = (_) => {'camera': true, 'granted': false};
      native['ask'] = (_) {
        calls.add('ask');
        return 'blocked';
      };
      await open(tester);
      unawaited(scanCode(ctx(tester)));
      await settle(tester);
      expect(find.text(t.scannerBody), findsOneWidget);
      expect(calls, isEmpty);
      await tap(tester, find.text(t.scannerGet));
      expect(calls, ['ask']);
      expect(find.text(t.packNoCamera), findsOneWidget);
      expect(find.text(t.packPhoneSettings), findsOneWidget);
      await tap(tester, find.text(t.packType));
      expect(find.text(t.packTypeHint), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
      await close(tester);
    });

    testWidgets('staying offline is respected and can be changed', (tester) async {
      await open(tester);
      unawaited(openPack(ctx(tester), biscuitCode, Meal.lunch));
      await settle(tester);
      await tap(tester, find.text(t.packAskNo));
      expect(fit.packLookup, isFalse);
      expect(find.text(t.packOff), findsOneWidget);
      expect(asked, isEmpty);
      expect(find.text(t.packSwitchOn), findsOneWidget);
      await close(tester);
    });

    testWidgets('hidden calories stay hidden on every page', (tester) async {
      fit.setTracker(Tracker.calories, false);
      fit.keepPack(read(biscuits, biscuitCode));
      await open(tester);
      unawaited(openPack(ctx(tester), biscuitCode, Meal.lunch));
      await settle(tester);
      expect(find.textContaining('kcal', findRichText: true), findsNothing);
      expect(find.textContaining('KCAL'), findsNothing);
      await tap(tester, find.text(t.packWrong));
      expect(find.textContaining('KCAL'), findsNothing);
      await tap(tester, find.text(titleCase(t.save)));
      expect(fit.ownByCode(biscuitCode)!.macros.kcal, 454);
      await close(tester);
    });

    for (final (size, text) in [(const Size(320, 640), 1.3), (const Size(320, 640), 1.6), (const Size(360, 780), 1.3)]) {
      testWidgets('nothing overflows at ${size.width.round()} wide and text $text', (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        native['state'] = (_) => {'camera': true, 'granted': false};
        native['ask'] = (_) => 'refused';
        final odd = read(builtByHand(biscuitCode, {
          ...(biscuits['product'] as Map<String, dynamic>),
          'product_name_en': 'Whole wheat digestive biscuits with dark chocolate and almonds',
          'nutriments': {'energy-kcal_100g': 1900, 'proteins_100g': 7},
        }), biscuitCode);
        fit.keepPack(odd);
        fit.waitForCode('96385074');
        fit.waitForCode(colaCode, why: WaitingCode.unknownWhy);
        await open(tester, size: size, text: text);
        showAddFoodSheet(ctx(tester), Meal.lunch);
        await settle(tester);
        await tap(tester, find.byIcon(PhosphorIconsRegular.barcode).hitTestable().first);
        await tap(tester, find.text(t.scannerGet));
        await tap(tester, find.text(t.packType));
        await tester.enterText(find.byType(EditableText).last, biscuitCode);
        await tap(tester, find.text(t.packTypeGo));
        expect(find.text(t.packOdd), findsOneWidget);
        await tap(tester, find.text(t.foodMore));
        await tap(tester, find.text(t.packWrong));
        Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
        await settle(tester);
        showAddFoodSheet(ctx(tester), Meal.lunch);
        await settle(tester);
        await tap(tester, find.textContaining(t.packWaitTitle));
        expect(find.textContaining(t.packWaitUnknown), findsOneWidget);
        Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
        await settle(tester);
        showShoppingSheet(ctx(tester));
        await settle(tester);
        Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
        await settle(tester);
        fit.setPackLookup(true);
        for (final trouble in <Future<http.Response> Function(http.Request)>[
          (_) async => throw const SocketException('x'),
          (_) async => json(unknown, 404),
        ]) {
          answer = trouble;
          unawaited(openPack(ctx(tester), '4006381333931', Meal.lunch));
          await settle(tester);
          Navigator.of(ctx(tester)).popUntil((r) => r.isFirst);
          await settle(tester);
        }
        debugDefaultTargetPlatformOverride = null;
        await close(tester);
      });
    }

    testWidgets('the plus sheet offers it for the chosen day', (tester) async {
      await open(tester);
      showAddSheet(ctx(tester));
      await settle(tester);
      expect(find.text(t.scannerTitle), findsOneWidget);
      await tap(tester, find.text(t.scannerTitle));
      expect(find.text(t.packTypeHint), findsOneWidget);
      await close(tester);
    }, variant: const TargetPlatformVariant({TargetPlatform.linux}));
  });
}
