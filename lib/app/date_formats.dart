import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';

import '../l10n/l10n.dart';

Locale get pickerLocale {
  final region = englishRegion;
  return Locale('en', !phoneUses24h && const {'GB', 'IE', 'ZA'}.contains(region) ? 'IN' : region);
}

void pickerWeekStart(int weekday) =>
    DateFormat.yMMMMEEEEd(pickerLocale.toString()).dateSymbols.FIRSTDAYOFWEEK = weekday - 1;

class EnglishDatesDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const EnglishDatesDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en' && locale.countryCode != null;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    GlobalMaterialLocalizations.delegate.load(locale);
    final name = locale.toString();
    return SynchronousFuture<MaterialLocalizations>(getMaterialTranslation(
      locale,
      DateFormat.y(name),
      DateFormat.yMd(name),
      DateFormat.yMMMd(name),
      DateFormat.yMMMd(name),
      DateFormat.yMMMMEEEEd(name),
      DateFormat.yMMMM(name),
      DateFormat.MMMd(name),
      NumberFormat.decimalPattern(name),
      NumberFormat('00', name),
    )!);
  }

  @override
  bool shouldReload(EnglishDatesDelegate old) => false;
}
