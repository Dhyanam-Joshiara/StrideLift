import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb;

import '../l10n/l10n.dart';
import '../services/nfc_tags.dart';
import '../services/own_backup.dart';
import '../state/fit_state.dart';
import '../widgets/ui_kit.dart';
import 'settings_screen.dart';

class HelpTopic {
  const HelpTopic(this.id, this.question, this.answer, {this.section, this.row, this.go, this.also = ''});

  final String id;
  final String question;
  final String answer;
  final String? section;
  final String? row;
  final void Function()? go;
  final String also;

  bool get leads => section != null || go != null;

  bool matches(String query) {
    final words = helpPlain(query).split(RegExp(r'\s+')).where((w) => w.length > 1).toList();
    if (words.isEmpty) return false;
    final hay = helpPlain('$question $answer $also');
    return words.every(hay.contains);
  }
}

String helpPlain(String s) => s
    .toLowerCase()
    .replaceAll(RegExp('[áàäâ]'), 'a')
    .replaceAll(RegExp('[éèëê]'), 'e')
    .replaceAll(RegExp('[íìïî]'), 'i')
    .replaceAll(RegExp('[óòöô]'), 'o')
    .replaceAll(RegExp('[úùüû]'), 'u')
    .replaceAll(RegExp('[¿?¡!.,:;«»“”"()]'), ' ');

const kHelpCommon = ['past', 'otherWorkout', 'superset', 'range', 'dayOff', 'races', 'lb', 'rest', 'import', 'phone', 'homeOrder', 'custom', 'steps', 'slow'];

List<HelpTopic> helpTopics() {
  String s(String id) => SettingsScreen.sectionTitleOf(id);
  return [
    HelpTopic('tips', t.helpTipsQ, t.helpTipsA, go: () => fit.pushRoute('tips')),
    HelpTopic('past', t.helpPastQ, t.helpPastA, go: fit.goHome),
    HelpTopic('otherWorkout', t.helpOtherQ, t.helpOtherA, go: fit.goHome),
    HelpTopic('strava', t.helpStravaQ, t.helpStravaA(s('data'), t.stravaRow), section: 'data', row: t.stravaRow),
    HelpTopic('superset', t.helpSupersetQ, t.helpSupersetA, go: fit.goRoutines),
    HelpTopic('range', t.helpRangeQ, t.helpRangeA, go: fit.goRoutines),
    HelpTopic('dayOff', t.helpDayOffQ, t.helpDayOffA, go: fit.goHome),
    HelpTopic('lb', t.helpLbQ, t.helpLbA(t.exerciseUnitSwitch('lb'))),
    HelpTopic('import', t.helpImportQ, t.helpImportA(s('data'), t.importFromApp), section: 'data', row: t.importFromApp),
    if (OwnBackup.instance.supported) ...[
      HelpTopic('phone', t.helpPhoneQ, t.bkHelpPhoneA(s('data'), t.bkUsedBefore), section: 'data', row: t.bkTitle),
      HelpTopic('gone', t.bkHelpGoneQ, t.bkHelpGoneA(t.bkUsedBefore), section: 'data', row: t.bkTitle),
    ] else
      HelpTopic('phone', t.helpPhoneQ, t.helpPhoneA(s('data'), t.importBackup), section: 'data', row: t.exportBackup),
    HelpTopic('slow', t.helpSlowQ, t.helpSlowA(s('general'), t.perfSetting, t.perfLite),
        section: 'general', row: t.perfSetting),
    HelpTopic(
        'streak',
        t.helpStreakQ,
        fit.streakWeeks
            ? t.helpStreakWeeksA(s('general'), t.streakSetting)
            : t.helpStreakA(s('general'), t.streakSetting),
        section: 'general',
        row: t.streakSetting),
    HelpTopic('rest', t.helpRestQ, t.helpRestA(t.exerciseSettings, titleCase(t.restForExercise), s('training')),
        section: 'training', row: t.restTimer),
    HelpTopic('sides', t.helpSidesQ, t.helpSidesA(t.exerciseSettings, t.eachSide), go: fit.goExercises),
    HelpTopic('pair', t.helpPairQ, t.helpPairA(t.pairSetting), go: fit.goExercises),
    HelpTopic('keep', t.helpKeepQ, t.helpKeepA(t.keepCounting), go: fit.goExercises),
    HelpTopic('race', t.helpRaceQ, t.helpRaceA(t.raceTitle)),
    HelpTopic('races', t.rcHelpQ, t.rcHelpA(t.rcTitle), go: fit.goRaces),
    HelpTopic('plates', t.helpPlatesQ, t.helpPlatesA(t.toolNamePlate, t.placesLabel), go: () => fit.openTool('plate')),
    HelpTopic('homeOrder', t.helpHomeOrderQ, t.helpHomeOrderA(s('home'), t.homeOrderRow), section: 'home'),
    HelpTopic('custom', t.helpCustomQ, t.helpCustomA(titleCase(t.newExercise)), go: fit.goExercises),
    HelpTopic('warmup', t.helpWarmupQ, t.helpWarmupA(t.exerciseSettings, t.autoWarmup, t.toolNameWarmup),
        go: fit.goExercises),
    HelpTopic('flow', t.flowHelpQ, t.flowHelpA, section: 'training', row: t.flowWarmSetting),
    HelpTopic('pass', t.helpPassQ, t.helpPassA(t.gymPass, s('home')), section: 'home', row: t.gymPass),
    if (!kIsWeb && Platform.isAndroid)
      HelpTopic('steps', t.helpStepsQ, t.helpStepsA(health(t.stepsSetting), s('home')),
          section: 'home', row: health(t.stepsSetting)),
    if (NfcTags.available)
      HelpTopic('nfc', t.helpNfcQ, t.helpNfcA(t.nfcRow, s('training')), section: 'training', row: t.nfcRow),
    if (fit.lifeAllowed) HelpTopic('life', t.helpLifeQ, t.helpLifeA(t.lifeTitle, t.homeMore), go: fit.goLifestyle),
    if (fit.nutritionBeta)
      HelpTopic('clean', t.helpCleanQ, t.helpCleanA(t.trackersTitle), go: () => fit.pushRoute('nutrition')),
    if (fit.nutritionBeta && fit.fastOffered) HelpTopic('fast', t.helpFastQ, t.helpFastA(t.fastAdjust), also: t.helpFastWords),
    if (fit.fastDaysOffered) HelpTopic('fastDays', t.helpFdQ, t.helpFdA(t.fdAsk), go: () => fit.pushRoute('nutrition'), also: t.helpFdWords),
    HelpTopic('cover', t.helpCoverQ, t.helpCoverA, go: fit.goSettings),
    HelpTopic('coach', t.helpCoachQ, t.helpCoachA, go: fit.goHome),
    if (fit.showsLevel) HelpTopic('level', t.helpLevelQ, t.helpLevelA, go: fit.goSettings),
  ];
}
