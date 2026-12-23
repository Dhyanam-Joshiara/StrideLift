import 'package:flutter/widgets.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';

enum TipKind { tour, page, fresh }

enum TipTopic { start, train, food, body, more }

class Tip {
  const Tip(this.id,
      {required this.since,
      required this.kind,
      required this.topic,
      required this.icon,
      required this.title,
      required this.body,
      this.route});

  final String id;
  final String since;
  final TipKind kind;
  final TipTopic topic;
  final IconData icon;
  final String Function() title;
  final String Function() body;
  final String? route;
}

const kVersionsWithoutTips = <String>{'1.6.1'};

final List<Tip> kTips = [
  Tip('calendar',
      since: '1.0.0',
      kind: TipKind.tour,
      topic: TipTopic.start,
      icon: PhosphorIconsRegular.calendarBlank,
      title: () => t.tipCalendarTitle,
      body: () => t.tipCalendarBody,
      route: 'home'),
  Tip('today',
      since: '1.0.0',
      kind: TipKind.tour,
      topic: TipTopic.start,
      icon: PhosphorIconsRegular.play,
      title: () => t.tipTodayTitle,
      body: () => t.tipTodayBody,
      route: 'home'),
  Tip('log',
      since: '1.0.0',
      kind: TipKind.tour,
      topic: TipTopic.start,
      icon: PhosphorIconsRegular.squaresFour,
      title: () => t.tipLogTitle,
      body: () => t.tipLogBody,
      route: 'home'),
  Tip('add',
      since: '1.0.0',
      kind: TipKind.tour,
      topic: TipTopic.start,
      icon: PhosphorIconsRegular.plus,
      title: () => t.tipAddTitle,
      body: () => t.tipAddBody,
      route: 'home'),
  Tip('food',
      since: '1.0.0',
      kind: TipKind.tour,
      topic: TipTopic.food,
      icon: PhosphorIconsRegular.forkKnife,
      title: () => t.tipFoodTabTitle,
      body: () => t.tipFoodTabBody,
      route: 'nutrition'),
  Tip('page-nutrition',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.food,
      icon: PhosphorIconsRegular.magnifyingGlass,
      title: () => t.tipFoodTitle,
      body: () => t.tipFoodBody,
      route: 'nutrition'),
  Tip('page-progress',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.body,
      icon: PhosphorIconsRegular.chartLineUp,
      title: () => t.tipProgressTitle,
      body: () => t.tipProgressBody,
      route: 'progress'),
  Tip('page-run',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.personSimpleRun,
      title: () => t.tipRunTitle,
      body: () => t.tipRunBody,
      route: 'run'),
  Tip('page-routines',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.listChecks,
      title: () => t.tipRoutinesTitle,
      body: () => t.tipRoutinesBody,
      route: 'routines'),
  Tip('page-split',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.calendarDots,
      title: () => t.tipSplitTitle,
      body: () => t.tipSplitBody,
      route: 'split'),
  Tip('page-exercises',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.barbell,
      title: () => t.tipExercisesTitle,
      body: () => t.tipExercisesBody,
      route: 'exercises'),
  Tip('page-wellness',
      since: '1.0.0',
      kind: TipKind.page,
      topic: TipTopic.body,
      icon: PhosphorIconsRegular.moonStars,
      title: () => t.tipSleepTitle,
      body: () => t.tipSleepBody,
      route: 'wellness'),
  Tip('past-day',
      since: '1.5.0',
      kind: TipKind.fresh,
      topic: TipTopic.start,
      icon: PhosphorIconsRegular.clockCounterClockwise,
      title: () => t.tipPastTitle,
      body: () => t.tipPastBody,
      route: 'home'),
  Tip('move-workout',
      since: '1.5.0',
      kind: TipKind.fresh,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.calendarPlus,
      title: () => t.tipMoveTitle,
      body: () => t.tipMoveBody,
      route: 'home'),
  Tip('warm-cool',
      since: '1.5.0',
      kind: TipKind.fresh,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.thermometerSimple,
      title: () => t.tipWarmTitle,
      body: () => t.tipWarmBody,
      route: 'home'),
  Tip('plan',
      since: '1.6.0',
      kind: TipKind.fresh,
      topic: TipTopic.food,
      icon: PhosphorIconsRegular.target,
      title: () => t.tipPlanTitle,
      body: () => t.tipPlanBody,
      route: 'plan'),
  Tip('nudge',
      since: '1.6.0',
      kind: TipKind.fresh,
      topic: TipTopic.more,
      icon: PhosphorIconsRegular.bell,
      title: () => t.tipNudgeTitle,
      body: () => t.tipNudgeBody,
      route: 'preferences/alerts'),
  Tip('run-photo',
      since: '1.6.0',
      kind: TipKind.fresh,
      topic: TipTopic.train,
      icon: PhosphorIconsRegular.camera,
      title: () => t.tipRunPhotoTitle,
      body: () => t.tipRunPhotoBody,
      route: 'run'),
  Tip('medals',
      since: '1.6.0',
      kind: TipKind.fresh,
      topic: TipTopic.body,
      icon: PhosphorIconsRegular.medal,
      title: () => t.tipMedalsTitle,
      body: () => t.tipMedalsBody,
      route: 'awards'),
  Tip('health-apps',
      since: '1.6.0',
      kind: TipKind.fresh,
      topic: TipTopic.body,
      icon: PhosphorIconsRegular.heartbeat,
      title: () => t.tipHealthTitle,
      body: () => t.tipHealthBody,
      route: 'run'),
];

void openTip(Tip tip) {
  switch (tip.route) {
    case null:
      return;
    case 'home':
      fit.goHome();
    case 'progress':
      fit.goProgress();
    case 'exercises':
      fit.goExercises();
    case 'nutrition':
      if (fit.route != 'nutrition') fit.goNutrition();
    default:
      if (fit.route != tip.route) fit.pushRoute(tip.route!);
  }
}
