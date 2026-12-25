import 'package:flutter/widgets.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/missions.dart';
import '../state/fit_state.dart';
import 'part_hints.dart' show partName;
import 'look/look_icon.dart';

String missionTitle(Mission m) => switch (m.kind) {
      MissionKind.part => t.misPart(m.target, partName(m.part!)),
      MissionKind.run => m.tier == MissionTier.stretch ? t.misRunMore(m.target) : t.misRun(m.target),
      MissionKind.rep => t.misRep,
      MissionKind.fresh => t.misFresh,
      MissionKind.back => t.misBack,
      MissionKind.walk => fit.daysTrainedLately > 0 ? t.misWalk(m.target) : t.misWalkAny(m.target),
      MissionKind.mobility => t.misMobility(m.target),
      MissionKind.rest => t.misRest(m.target),
      MissionKind.sleep => t.misSleep(m.target),
      MissionKind.sleepLog => t.misSleepLog(m.target),
      MissionKind.mood => t.misMood(m.target),
      MissionKind.sore => t.misSore,
      MissionKind.note => t.misNote,
      MissionKind.protein => t.misProtein(m.target),
      MissionKind.breakfast => t.misBreakfast(m.target),
      MissionKind.meals => t.misMeals(m.target),
      MissionKind.water => t.misWater(m.target),
    };

String missionWhy(MissionWeek w, Mission m) {
  final f = fit.missionFacts(week: w.start);
  final last = m.part == null ? null : fit.daysSincePart(m.part!);
  String days(int n, String none) => n > 0 ? t.misWhyDays(n) : none;
  return switch (m.kind) {
    MissionKind.part => last == null || last == 0 ? t.misWhyPartNew : t.misWhyPart(last),
    MissionKind.run when f.runsPlanned != null => t.misWhyRunPlan,
    MissionKind.run when m.tier == MissionTier.stretch =>
      t.misWhyRunMore(fit.distanceLabel(fit.missionRunCap(w.start).floorToDouble())),
    MissionKind.run => t.misWhyRun,
    MissionKind.rep => t.misWhyRep,
    MissionKind.fresh => t.misWhyFresh,
    MissionKind.back => t.misWhyBack,
    MissionKind.walk => t.misWhyWalk,
    MissionKind.mobility => f.mobility == 0 ? t.misWhyMobility : t.misWhyMobilityAgain,
    MissionKind.rest => w.eased || f.care == MissionCare.off || f.care == MissionCare.tired ? t.misWhyRestCare : t.misWhyRest,
    MissionKind.sleep => days(f.goodNights, t.misWhySleepLog),
    MissionKind.sleepLog => t.misWhySleepLog,
    MissionKind.mood => t.misWhyMood,
    MissionKind.sore => t.misWhySore,
    MissionKind.note => t.misWhyNote,
    MissionKind.protein => days(f.proteinDays, t.misWhyMeals),
    MissionKind.breakfast => days(f.breakfasts, t.misWhyMeals),
    MissionKind.meals => t.misWhyMeals,
    MissionKind.water => days(f.waterGoalDays, t.misWhyMeals),
  };
}

IconData missionIcon(MissionKind kind) => switch (kind) {
      MissionKind.part => PhosphorIconsRegular.target,
      MissionKind.run => PhosphorIconsRegular.personSimpleRun,
      MissionKind.rep => PhosphorIconsRegular.trendUp,
      MissionKind.fresh => PhosphorIconsRegular.sparkle,
      MissionKind.back => PhosphorIconsRegular.barbell,
      MissionKind.walk => PhosphorIconsRegular.personSimpleWalk,
      MissionKind.mobility => PhosphorIconsRegular.personSimpleTaiChi,
      MissionKind.rest => PhosphorIconsRegular.couch,
      MissionKind.sleep || MissionKind.sleepLog => PhosphorIconsRegular.moonStars,
      MissionKind.mood => PhosphorIconsRegular.smiley,
      MissionKind.sore => PhosphorIconsRegular.heartbeat,
      MissionKind.note => PhosphorIconsRegular.notebook,
      MissionKind.protein => PhosphorIconsRegular.egg,
      MissionKind.breakfast => PhosphorIconsRegular.coffee,
      MissionKind.meals => PhosphorIconsRegular.forkKnife,
      MissionKind.water => PhosphorIconsRegular.drop,
    };

LookIconData? missionLook(MissionKind kind) => switch (kind) {
      MissionKind.part || MissionKind.rep || MissionKind.fresh || MissionKind.back => LookIcons.barbell,
      MissionKind.run => LookIcons.run,
      MissionKind.walk => LookIcons.steps,
      MissionKind.mobility => LookIcons.yogaMat,
      MissionKind.rest => LookIcons.moon,
      MissionKind.sleep || MissionKind.sleepLog => LookIcons.bed,
      MissionKind.mood => LookIcons.mood,
      MissionKind.sore => LookIcons.recovery,
      MissionKind.note => LookIcons.journal,
      MissionKind.protein || MissionKind.breakfast || MissionKind.meals => LookIcons.bowl,
      MissionKind.water => LookIcons.bottle,
    };
