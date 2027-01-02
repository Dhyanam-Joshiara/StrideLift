import 'package:flutter/widgets.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/social/social.dart';
import '../state/fit_state.dart';

class HowTo {
  const HowTo(this.id, this.icon, this.title, this.steps, this.go);

  final String id;
  final IconData icon;
  final String title;
  final List<String> steps;
  final VoidCallback go;
}

List<HowTo> howTos() {
  List<String> s(String text) => text.split('\n');
  return [
    HowTo('first', PhosphorIconsRegular.play, t.stpFirst, s(t.stpFirstSteps), fit.goHome),
    HowTo('plan', PhosphorIconsRegular.calendarCheck, t.stpPlan, s(t.stpPlanSteps), fit.goHome),
    HowTo('find', PhosphorIconsRegular.magnifyingGlass, t.stpFind, s(t.stpFindSteps), fit.goExercises),
    HowTo('more', PhosphorIconsRegular.barbell, t.stpMore, s(t.stpMoreSteps), fit.goHome),
    HowTo('run', PhosphorIconsRegular.personSimpleRun, t.stpRun, s(t.stpRunSteps), () => fit.pushRoute('run')),
    if (fit.nutritionBeta) HowTo('food', PhosphorIconsRegular.bowlFood, t.stpFood, s(t.stpFoodSteps), () => fit.pushRoute('nutrition')),
    if (Social.instance.offered) ...[
      HowTo('friends', PhosphorIconsRegular.usersThree, t.stpFriends, s(t.stpFriendsSteps), () => fit.pushRoute('friends')),
      HowTo('feed', PhosphorIconsRegular.handsClapping, t.stpFeed, s(t.stpFeedSteps), () => fit.pushRoute('friends')),
    ],
    HowTo('score', PhosphorIconsRegular.gauge, t.stpScore, s(t.stpScoreSteps), fit.goHome),
    HowTo('calm', PhosphorIconsRegular.flowerLotus, t.stpCalm, s(t.stpCalmSteps), () => fit.pushRoute('yoga')),
    HowTo('safe', PhosphorIconsRegular.shieldCheck, t.stpSafe, s(t.stpSafeSteps), () => fit.pushRoute('preferences/data')),
  ];
}
