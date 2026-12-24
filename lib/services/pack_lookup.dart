import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../brand.dart';
import '../models/food_pack.dart';
import '../models/nutrition.dart';
import '../state/fit_state.dart';

enum PackFind { found, noNumbers, unknown, offline, slow, busy, many, damaged }

typedef PackResult = ({PackFind find, FoodItem? food});

class PackLookup {
  PackLookup({http.Client? client}) : _given = client;

  static PackLookup instance = PackLookup();

  static const site = 'https://world.openfoodfacts.org';
  static const agent = '$kAppName/$kAppVersion ($kRepoUrl)';
  static const perMinute = 10;
  static const patience = Duration(seconds: 12);
  static const retryEvery = Duration(minutes: 5);
  static const _maxBytes = 1024 * 1024;
  static const _fields = [
    'code',
    'product_name',
    'product_name_en',
    'generic_name',
    'generic_name_en',
    'brands',
    'quantity',
    'product_quantity',
    'product_quantity_unit',
    'serving_size',
    'serving_quantity',
    'serving_quantity_unit',
    'nutrition_data_per',
    'nutriments',
    'categories_tags',
  ];

  DateTime Function() clock = DateTime.now;

  final http.Client? _given;
  late final http.Client _http = _given ?? http.Client();
  final List<DateTime> _sent = [];
  DateTime? _retried;
  bool _retrying = false;

  static Uri address(String code) => Uri.parse('$site/api/v2/product/$code.json?fields=${_fields.join(',')}');

  static String pageOf(String code) => '$site/product/$code';

  bool _mayAsk() {
    final now = clock();
    _sent.removeWhere((at) => now.difference(at).abs() >= const Duration(minutes: 1));
    if (_sent.length >= perMinute) return false;
    _sent.add(now);
    return true;
  }

  Future<PackResult> ask(String code) async {
    PackResult just(PackFind find) => (find: find, food: null);
    if (!_mayAsk()) return just(PackFind.many);
    final http.Response answer;
    try {
      answer = await _http.get(address(code), headers: kIsWeb ? null : const {'User-Agent': agent}).timeout(patience);
    } on TimeoutException {
      return just(PackFind.slow);
    } catch (_) {
      return just(PackFind.offline);
    }
    if (answer.statusCode != 200 && answer.statusCode != 404) {
      return just(PackFind.busy);
    }
    if (answer.bodyBytes.length > _maxBytes) return just(PackFind.damaged);
    try {
      final read = readPack(jsonDecode(utf8.decode(answer.bodyBytes)), code);
      return switch (read.read) {
        PackRead.found => (find: PackFind.found, food: read.food),
        PackRead.noNumbers => (find: PackFind.noNumbers, food: read.food),
        PackRead.unknown => just(PackFind.unknown),
        PackRead.damaged => just(PackFind.damaged),
      };
    } catch (_) {
      return just(PackFind.damaged);
    }
  }

  Future<PackResult> find(String code) async {
    final r = await ask(code);
    switch (r.find) {
      case PackFind.found:
        fit.keepPack(r.food!);
        fit.dropWaitingCode(code);
      case PackFind.noNumbers || PackFind.unknown:
        fit.waitForCode(code, why: WaitingCode.unknownWhy);
      case PackFind.offline || PackFind.slow || PackFind.busy || PackFind.many || PackFind.damaged:
        fit.waitForCode(code, why: r.find.name);
    }
    return r;
  }

  Future<void> retryWaiting() async {
    if (_retrying || !fit.packLookup || !fit.packLookupAsked) return;
    final now = clock();
    if (_retried != null && now.difference(_retried!).abs() < retryEvery) return;
    final codes = [
      for (final w in fit.waitingCodes)
        if (!w.unknown && fit.foodByCode(w.code) == null) w.code,
    ];
    if (codes.isEmpty) return;
    _retrying = true;
    _retried = now;
    try {
      for (final code in codes.take(5)) {
        final r = await ask(code);
        if (r.find == PackFind.found) {
          fit.keepPack(r.food!);
        } else if (r.find == PackFind.unknown || r.find == PackFind.noNumbers) {
          fit.waitForCode(code, why: WaitingCode.unknownWhy);
        } else {
          fit.waitForCode(code, why: r.find.name);
          break;
        }
      }
    } finally {
      _retrying = false;
    }
  }
}
