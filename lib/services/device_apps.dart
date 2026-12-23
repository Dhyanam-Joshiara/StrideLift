import 'package:flutter/services.dart';

import 'host.dart';

const _channel = MethodChannel('gymmane/device');

Future<Set<String>> installedPackages(List<String> packages) async {
  if (!onAndroid) return {};
  try {
    return {...?await _channel.invokeListMethod<String>('installed', {'packages': packages})};
  } on PlatformException {
    return {};
  } on MissingPluginException {
    return {};
  }
}

Future<({String maker, int sdk})> phoneInfo() async {
  if (!onAndroid) return (maker: '', sdk: 0);
  try {
    final info = await _channel.invokeMapMethod<String, Object?>('phone');
    return (maker: (info?['maker'] as String? ?? '').toLowerCase(), sdk: (info?['sdk'] as num?)?.toInt() ?? 0);
  } on PlatformException {
    return (maker: '', sdk: 0);
  } on MissingPluginException {
    return (maker: '', sdk: 0);
  }
}

Future<bool> openPackage(String package) async {
  if (!onAndroid) return false;
  try {
    return await _channel.invokeMethod<bool>('openApp', {'package': package}) ?? false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}

enum HealthApp {
  samsung('com.sec.android.app.shealth', 'Samsung Health', ['samsung']),
  moto('com.motorola.watch', 'Moto Watch', ['motorola']),
  miFitness('com.xiaomi.wearable', 'Mi Fitness', ['xiaomi', 'redmi', 'poco']),
  fit('com.google.android.apps.fitness', 'Google Fit', ['google']),
  fitbit('com.fitbit.FitbitMobile', 'Fitbit', ['google']),
  garmin('com.garmin.android.apps.connectmobile', 'Garmin Connect', []),
  zepp('com.huami.watch.hmwatchmanager', 'Zepp', ['amazfit']),
  strava('com.strava', 'Strava', []),
  oura('com.ouraring.oura', 'Oura', []);

  const HealthApp(this.package, this.title, this.makers);

  final String package;
  final String title;
  final List<String> makers;
}

List<HealthApp> healthAppsFor(String maker, Set<String> installed) {
  bool own(HealthApp a) => a.makers.any(maker.contains);
  final shown = [for (final a in HealthApp.values) if (installed.contains(a.package) || own(a)) a];
  int rank(HealthApp a) => (own(a) ? 0 : 2) + (installed.contains(a.package) ? 0 : 1);
  return shown..sort((a, b) => rank(a) != rank(b) ? rank(a) - rank(b) : a.index - b.index);
}
