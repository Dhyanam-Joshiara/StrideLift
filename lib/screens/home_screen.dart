import 'package:flutter/material.dart';
import 'history_screen.dart';
import '../widgets/body_map.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../widgets/medal.dart' show Medal;
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/split.dart';
import '../models/workout.dart';
import '../services/social/social.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/evening_row.dart';
import '../widgets/exercise_media.dart';
import '../widgets/glass.dart';
import '../widgets/ready_card.dart';
import '../widgets/routine_folder.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/scroll_away.dart';
import '../widgets/soreness_card.dart';
import '../widgets/steps_card.dart';
import '../widgets/svg_icon.dart';
import '../widgets/today_cards.dart';
import '../widgets/tour_target.dart';
import '../widgets/track_lanes.dart';
import '../widgets/calendar_card.dart';
import '../widgets/cycle_parts.dart' show CycleHomeCard;
import '../widgets/charts.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/log_sheet.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/mission_card.dart' show MissionCard;
import '../widgets/mobility_sheet.dart';
import '../widgets/motivation_sheet.dart';
import '../widgets/motivation_cards.dart';
import '../widgets/streak_sheet.dart';
import '../widgets/split_names.dart';
import '../widgets/ui_kit.dart';
import '../widgets/update_sheet.dart';
import '../widgets/snow.dart';
import '../widgets/year_card.dart';
import 'routines_screen.dart';
import 'lifestyle_screen.dart' show LifeHomeCard;
import 'log_sport_sheet.dart' show loggableSportIcon;
import 'social/social_parts.dart' show goFriends;
import 'split_screen.dart';
import 'start_sheet.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final recommended = fit.recommendedExercises(8);
    final routines = fit.routinesByLastDone;
    if (DesktopScope.of(context)) return _desktop(context, gc, routines, recommended);

    return RiseScope(
      id: 'home',
      child: SafeArea(
      bottom: false,
      child: ListView(
        key: const PageStorageKey('home'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 116),
        children: riseAll([
            _topBar(gc),
            const DayLine(),
            const SizedBox(height: 20),
            const UpdateCard(),
            const LiveRunCard(),
            const HomeMotivationCards(),
            ..._homeBlocks(context, gc, routines, recommended),
          ]),
      ),
      ),
    );
  }

  Widget _desktop(BuildContext context, GymColors gc, List<Routine> routines, List<Exercise> recommended) {
    Medal.warm(context);
    final blocks = _blockMap(context, gc, routines, recommended);
    Widget one(List<Widget> b) =>
        b.length == 1 ? b.single : Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: b);
    final hero = fit.showFocus || fit.todayRoutine?.exerciseIds.isNotEmpty == true;
    final tiles = <Widget>[];
    final wraps = <Widget Function(Widget)>[];
    void add(Widget w, Widget Function(Widget) wrap) {
      tiles.add(w);
      wraps.add(wrap);
    }
    if (hero) add(_cap(_hero(context, gc), 9, radius: 16, from: 0.5, depth: 0.9), (c) => FlowSlot(child: c));
    if (_extra(gc) case final extra?) add(extra, (c) => FlowSlot(child: c));
    for (final id in fit.homeOrderShown) {
      if (blocks[id] case final b? when b.isNotEmpty) {
        add(one(b), id == 'recommended' ? (c) => FlowSlot(span: 2, child: c) : (c) => FlowSlot(child: c));
      }
    }
    final risen = riseAll(tiles, from: 1);
    return RiseScope(
      id: 'home',
      child: SingleChildScrollView(
        key: const PageStorageKey('home'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(32, 30, 32, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Rise(index: 0, child: _topBar(gc)),
            const DayLine(),
            const SizedBox(height: 26),
            const HomeMotivationCards(),
            if (nudgeAskDue) ...[const NudgeAskCard(), const SizedBox(height: 22)],
            CardFlow(minColumn: 340, gap: 22, children: [
              for (var i = 0; i < risen.length; i++) wraps[i](risen[i]),
            ]),
            if (fit.sessions.isNotEmpty) ...[
              const SizedBox(height: 30),
              Rise(index: risen.length + 1, child: _lastWorkouts(gc)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _lastWorkouts(GymColors gc) {
    final last = [...fit.sessions]..sort((a, b) => b.day.compareTo(a.day));
    final shown = last.take(3).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      _heading(gc, t.historyTitle, onMore: fit.goHistory),
      const SizedBox(height: 14),
      LayoutBuilder(builder: (context, box) {
        final n = CardFlow.columnsFor(box.maxWidth, minColumn: 340, gap: 22);
        final items = shown.take(n).toList();
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          for (var i = 0; i < n; i++) ...[
            if (i > 0) const SizedBox(width: 22),
            Expanded(child: i < items.length ? WorkoutHistoryCard(session: items[i]) : const SizedBox.shrink()),
          ],
        ]);
      }),
    ]);
  }

  List<Widget> _homeBlocks(BuildContext context, GymColors gc, List<Routine> routines, List<Exercise> recommended) {
    final blocks = _blockMap(context, gc, routines, recommended);
    final hero = [
      if (fit.showFocus || fit.todayRoutine?.exerciseIds.isNotEmpty == true)
        TourTarget('today',
            child: ScrollAway(radius: 16, child: _cap(_hero(context, gc), 9, radius: 16, from: 0.5, depth: 0.9))),
      if (_extra(gc) case final extra?) _away(extra),
    ];
    final calendarFirst = fit.homeOrderShown.first == 'weekdays';
    final parts = <Widget>[
      if (!calendarFirst) ...hero,
      for (final id in fit.homeOrderShown) ...[
        ...?blocks[id],
        if (calendarFirst && id == 'weekdays') ...hero,
        if (nudgeAskDue && id == 'log') const NudgeAskCard(),
      ],
    ];
    return [
      for (final (i, w) in parts.indexed) ...[if (i > 0) const SizedBox(height: 14), w],
    ];
  }

  Map<String, List<Widget>> _blockMap(
      BuildContext context, GymColors gc, List<Routine> routines, List<Exercise> recommended) {
    return <String, List<Widget>>{
      'coach': [if (fit.readyKnown && !fit.trainedToday) _away(const ReadyCard())],
      'weekdays': [TourTarget('calendar', child: _away(_weekCard(context, gc)))],
      'log': [
        TourTarget('log', child: _away(TileGrid(logTiles(context, todayDate())))),
        if (fit.lifeOnHome) _away(const LifeHomeCard()),
      ],
      'cycle': [if (fit.cycleOn) _away(const CycleHomeCard())],
      'steps': [
            if (fit.stepsOn && fit.stepsAvailable) _away(StepsCard()),
      ],
      'week': [
            if (fit.showWeekStats) ...[
              _section(gc, t.thisWeek, null, _weekStats(context, gc)),
            ],
      ],
      'routines': [
            if (fit.showRoutineRow && routines.isNotEmpty) ...[
              _section(gc, t.routines, fit.goRoutines, LayoutBuilder(
                builder: (context, box) => SizedBox(
                  height: routineFolderHeight(context),
                  child: ListView.separated(
                    key: const PageStorageKey('home-routines'),
                    scrollDirection: Axis.horizontal,
                    clipBehavior: Clip.none,
                    itemCount: routines.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (_, i) => SizedBox(
                      width: (box.maxWidth - 12) / 2,
                      child: RoutineFolder(
                        routine: routines[i],
                        lastDone: true,
                        onMenu: () => showRoutineMenu(context, routines[i]),
                      ),
                    ),
                  ),
                ),
              )),
            ],
      ],
      'recommended': [
            if (fit.showRecommended && recommended.isNotEmpty) ...[
              _section(gc, t.recommended, fit.goExercises, SizedBox(
                height: 158,
                child: ListView.separated(
                  key: const PageStorageKey('home-recommended'),
                  scrollDirection: Axis.horizontal,
                  itemCount: recommended.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (_, i) => _recCard(gc, recommended[i]),
                ),
              )),
            ],
      ],
      'folders': [_section(gc, t.homeMore, null, TileGrid(_moreTiles(), showValues: false))],
    };
  }

  List<LogTile> _moreTiles() => [
        LogTile(PhosphorIconsRegular.barbell, titleCase(t.exercises), fit.goExercises, look: LookIcons.barbell),
        LogTile(PhosphorIconsRegular.listChecks, _tc(t.routines), fit.goRoutines, look: LookIcons.routine),
        LogTile(PhosphorIconsRegular.calendarDots, t.splitTitle, fit.goSplit, look: LookIcons.calendar),
        LogTile(PhosphorIconsRegular.flagCheckered, t.rcTitle, fit.goRaces, look: LookIcons.finish),
        if (fit.nutritionBeta) LogTile(PhosphorIconsRegular.compass, t.epTitle, fit.goPlan, look: LookIcons.plan),
        LogTile(PhosphorIconsRegular.clockCounterClockwise, sentenceCase(t.historyTitle), fit.goHistory, look: LookIcons.history),
        LogTile(PhosphorIconsRegular.calculator, _tc(t.tools), fit.goTools, look: LookIcons.tools),
        LogTile(PhosphorIconsRegular.notebook, _tc(t.journal), fit.goNotes, look: LookIcons.journal),
        LogTile(PhosphorIconsRegular.moonStars, t.wellTitle, fit.goWellness, look: LookIcons.moon),
        if (fit.cycleForMe) LogTile(PhosphorIconsRegular.circleDashed, t.cycTitle, fit.goCycle, look: LookIcons.cycle),
        if (!fit.knownUnderAge && !fit.lifeOnHome) LogTile(PhosphorIconsRegular.leaf, t.lifeTitle, fit.goLifestyle, look: LookIcons.leaf),
        if (fit.gamification) LogTile(PhosphorIconsRegular.flagBanner, t.challengesTitle, fit.goChallenges, look: LookIcons.target),
        if (Social.instance.available) LogTile(PhosphorIconsRegular.usersThree, t.socFriends, goFriends, look: LookIcons.friends),
        if (fit.routesOn) LogTile(PhosphorIconsRegular.mapTrifold, _tc(t.routesBeta), fit.goRoutes, look: LookIcons.route),
        if (fit.recoveryOn) LogTile(PhosphorIconsRegular.thermometerSimple, _tc(t.recoveryTitle), fit.goRecovery, look: LookIcons.recovery),
      ];

  Widget _away(Widget child, {double dim = 0.45}) => ScrollAway(radius: 16, dim: dim, child: child);

  Widget _section(GymColors gc, String title, VoidCallback? onMore, Widget child) => _away(
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _heading(gc, title, onMore: onMore),
            const SizedBox(height: 14),
            child,
          ],
        ),
        dim: 0,
      );

  Widget _topBar(GymColors gc) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_todayLabel().toUpperCase(),
                  style: AppTheme.f(10.5,
                      weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
              const SizedBox(height: 3),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(t.longDate(todayDate()),
                    maxLines: 1,
                    style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.8, height: 1.1)),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        if (yearPillYear() case final year?) ...[
          YearPill(year: year),
          const SizedBox(width: 12),
        ],
        Builder(
          builder: (context) => Semantics(
            button: true,
            label: fit.shownStreakText,
            excludeSemantics: true,
            onTap: fit.streakWeeks ? () => showStreakSheet(context) : fit.goProgress,
            child: GestureDetector(
              key: const ValueKey('streak-pill'),
              behavior: HitTestBehavior.opaque,
              onTap: fit.streakWeeks ? () => showStreakSheet(context) : fit.goProgress,
              child: Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                  decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(100)),
                  child: Row(
                    children: [
                      SvgPathIcon(Ic.flame, size: 15, color: gc.accent),
                      const SizedBox(width: 6),
                      Text('${fit.shownStreak}', style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _todayLabel() {
    if (!fit.festive) return t.today;
    final d = seasonNow();
    return switch ((d.month, d.day)) {
      (12, 24) => t.festiveEve,
      (12, 25) => t.festiveChristmas,
      (12, 31) => t.festiveNewYearsEve,
      (1, 1) => t.festiveNewYear,
      (1, 6) => t.festiveKings,
      _ => t.today,
    };
  }

  String _tc(String s) => titleCase(s);

  Widget _heading(GymColors gc, String title, {VoidCallback? onMore}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onMore,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: SizedBox(
          height: 30,
          child: Row(
            children: [
              Text(titleCase(title),
                  style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 0)),
              const Spacer(),
              if (onMore != null)
                Container(
                  height: 28,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(12)),
                  child: Text(t.healthSeeAll, style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text)),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, GymColors gc) {
    final split = fit.activeSplit;
    final resting = split == null && fit.restingToday;
    final next = resting && !fit.rotating ? fit.nextPlannedAfter(todayDate()) : null;
    final rest = !resting ? null : next?.routine ?? fit.rotationUpcoming;
    final routine = split != null
        ? null
        : fit.rotating
            ? rest ?? fit.todayRoutine
            : fit.todayRoutine;
    final focus = fit.suggestedFocus;
    final isRoutine = routine != null && routine.exerciseIds.isNotEmpty;
    final off = split?.isRest ?? false;
    final sportOnly = split != null && split.muscles.isEmpty && !off;
    final run = fit.runToday;
    final runOnly = run != null && sportOnly && split.sports.first == 'outdoor-run';
    final today = fit.routinesOn(todayDate());
    final logs = fit.sessionsOn(todayDate());
    final did = fit.workOf(logs);
    final other = isRoutine && rest == null && fit.didOtherThanPlanned(did);
    final free = other || !isRoutine &&
        (did.muscles.isNotEmpty || (did.sports.isNotEmpty && (split?.muscles.isEmpty ?? rest != null)));
    final done = free || (rest == null && isRoutine && fit.pendingRoutinesOn(todayDate()).isEmpty);
    final first = fit.firstWorkoutDue && !isRoutine && !done && split == null && rest == null;
    final logged = done ? logs : const <LoggedSession>[];
    final doneSession = logged.where((s) => routine != null && s.routineId == routine.id).firstOrNull ?? logged.firstOrNull;
    final plan = other ? fit.workPlannedOn(todayDate()) : split != null && did.muscles.isNotEmpty ? split : null;
    final planTitle = planTitleOn(todayDate());
    final moveTo = plan == null ? null : fit.moveTarget(plan, did);
    final summary = fit.daySummary(todayDate());
    final work = done
        ? did
        : first
        ? SplitDay(muscles: {for (final id in fit.firstMoveIds) ?fit.exerciseById(id)?.primary}.toList())
        : split ?? SplitDay(muscles: isRoutine ? fit.routineMuscleSets(routine).keys.toList() : focus.muscles);
    final subtitle = free
        ? [
            if (did.muscles.isNotEmpty && summary != null) ...[
              t.exerciseCount(summary.exercises),
              t.setCount(summary.sets),
            ],
            if ((summary?.durationSec ?? 0) >= 60) '${fit.minutesOf(summary!.durationSec)} min',
          ].join(' · ')
        : off
        ? t.splitRestHint
        : runOnly
        ? [if (run.minutes > 0) '${run.minutes} min', plannedRunDetail(run)].join(' · ')
        : sportOnly
        ? t.splitSportHint
        : split != null
        ? (split.muscles.length > 2 ? split.muscles.map(t.muscle).join(' · ') : '')
        : rest != null
        ? [
            t.rotationRestUpNext(fit.routineTitle(rest)),
            if (next != null)
              t.weekdayShort(next.day.weekday)
            else
              t.rotationPlace(fit.rotationStep + 1, fit.rotationSteps.length),
          ].join(' · ')
        : done
        ? t.routineDoneToday
        : isRoutine
        ? [
            fit.routineSize(routine),
            if (fit.rotating)
              t.rotationPlace(fit.rotationStep + 1, fit.rotationSteps.length)
            else if (today.length > 1)
              t.routineOfDay(today.indexOf(routine) + 1, today.length),
          ].join(' · ')
        : first
        ? t.heroFirstMoves(fit.firstMoveIds.length)
        : (fit.hasData
            ? focus.subtitle
            : t.firstSessionHint);

    final label = free
        ? t.heroDone
        : runOnly
        ? runPlanPlace()
        : split != null
        ? (fit.dayPick != null ? t.pickedToday : splitName(fit.splitId))
        : rest != null
        ? (fit.rotating ? t.rotationTitle : t.weeklyPlan)
        : isRoutine
            ? t.todaysRoutine
            : first
            ? t.heroFirstStep(fit.liftCount + 1)
            : t.todaysFocus;
    final title = free
        ? didTitle(did)
        : split != null
        ? (off
            ? t.restDayShort
            : split.muscles.isEmpty
                ? (runOnly ? plannedRunName(run) : split.sports.map(sportName).join(' + '))
                : musclesTitle(split.muscles))
        : rest != null
        ? t.restDayShort
        : isRoutine
            ? fit.routineTitle(routine)
            : first
            ? (fit.liftCount == 0 ? t.heroFirst : t.firstPlanTitle)
            : sentenceCase(focus.title);

    final card = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: kTrack,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: TrackLanes(progress: fit.goalPct / 100)),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 14, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    if (done) ...[
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(color: kBib, shape: BoxShape.circle),
                        child: Center(child: SvgPathIcon(Ic.checkBold, size: 8, color: kInk)),
                      ),
                      const SizedBox(width: 7),
                    ],
                    if (!done && (rest != null || off)) ...[
                      Icon(PhosphorIconsFill.bed, size: 14, color: kBib),
                      const SizedBox(width: 7),
                    ],
                    Expanded(
                      child: FitText(label.toUpperCase(),
                          style: AppTheme.f(10.5,
                              weight: FontWeight.w700, color: Colors.white.withValues(alpha: 0.85), letterSpacing: 1.4)),
                    ),
                    const SizedBox(width: 8),
                    if (free)
                      const SizedBox(height: 44)
                    else
                      _heroChip(PhosphorIconsBold.swap, t.pickChange, () => showDayPickSheet(context)),
                  ]),
                  const SizedBox(height: 4),
                  Padding(
                    padding: EdgeInsets.only(right: MediaQuery.sizeOf(context).width < 360 ? 0 : 72),
                    child: Text(title,
                        maxLines: first ? 3 : 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(30,
                            weight: FontWeight.w800, color: Colors.white, height: 1.1)),
                  ),
                  if (subtitle.isNotEmpty) const SizedBox(height: 7),
                  if (subtitle.isNotEmpty) Row(children: [
                    if (isRoutine && !free && rest == null && fit.showMiniBody) ...[
                      MiniBody(sets: fit.routineMuscleSets(routine), height: 38),
                      const SizedBox(width: 10),
                    ],
                    Flexible(
                      child: Text(subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.85))),
                    ),
                    if (doneSession != null) ...[
                      const SizedBox(width: 4),
                      Icon(PhosphorIconsBold.caretRight, size: 12, color: Colors.white),
                    ],
                  ]),
                  const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Row(children: [
                    Expanded(
                      child: PrimaryButton(
                        label: done
                            ? t.trainAgain
                            : sportOnly
                            ? t.splitStartSport(sportName(split.sports.first))
                            : rest != null || off
                                ? t.trainAnyway
                                : t.startWorkout,
                        icon: Ic.play,
                        height: 52,
                        bg: done || rest != null || off ? Colors.white.withValues(alpha: 0.18) : kBib,
                        fg: done || rest != null || off ? Colors.white : kInk,
                        onTap: free
                            ? () => showStartSheet(context)
                            : sportOnly
                            ? () => startSport(context, split.sports.first)
                            : off || next != null
                            ? () => showStartSheet(context)
                            : isRoutine
                                ? () => fit.startRoutine(routine)
                                : split == null
                                ? fit.startSuggested
                                : () => fit.startMuscles(split.muscles),
                      ),
                    ),
                    if (isRoutine && !done && rest == null) ...[
                      const SizedBox(width: 10),
                      RoundAction(
                        label: t.moreOptions,
                        size: 52,
                        bg: Colors.white.withValues(alpha: 0.18),
                        onTap: () => showTodayPlanMenu(context, routine),
                        child: Icon(PhosphorIconsBold.dotsThree, size: 22, color: Colors.white),
                      ),
                    ],
                  ])),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, runSpacing: 4, children: [
                    if (done || !(off || rest != null))
                      _heroChip(mobilityIcon(!done), done ? t.mobCool : t.mobWarm,
                          () => showMobilitySheet(context, work, warm: !done)),
                    if (first)
                      _heroChip(PhosphorIconsRegular.listBullets, t.heroNormal, () => fit.startMuscles(focus.muscles)),
                    if (split != null)
                      for (final id in split.sports.skip(sportOnly && !done ? 1 : 0))
                        _heroChip(did.sports.contains(id) ? PhosphorIconsBold.check : loggableSportIcon(id),
                            run != null && id == 'outdoor-run' ? plannedRunTitle(run) : sportName(id),
                            () => startSport(context, id)),
                    if (split == null && run != null)
                      _heroChip(PhosphorIconsRegular.personSimpleRun, plannedRunTitle(run),
                          () => startSport(context, 'outdoor-run')),
                    if (moveTo != null)
                      _heroChip(PhosphorIconsRegular.calendarPlus,
                          t.heroMove(planTitle, t.weekdayShort(moveTo.weekday)), () {
                        fit.swapToday(did, planTo: moveTo);
                        showNotchToast(context, t.heroMoved(planTitle, t.weekday(moveTo.weekday)),
                            icon: PhosphorIconsBold.check, accent: gc.sage);
                      }),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (doneSession == null) return card;
    return Pressable(scale: 0.98, onTap: () => fit.openWorkout(doneSession), child: card);
  }

  Widget _heroChip(IconData icon, String label, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration:
                  BoxDecoration(
                      color: Color.alphaBlend(Colors.white.withValues(alpha: 0.18), kTrack),
                      borderRadius: BorderRadius.circular(10)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(icon, size: 15, color: Colors.white),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13, weight: FontWeight.w700, color: Colors.white)),
                ),
              ]),
            ),
          ),
        ),
      );

  Widget _weekCard(BuildContext context, GymColors gc) => _cap(
      const SoftCard(
        borderColor: Colors.transparent,
        padding: EdgeInsets.fromLTRB(14, 4, 10, 8),
        child: CalendarView(week: true),
      ),
      3);

  Widget _cap(Widget child, int seed, {double radius = 16, double from = 0, double to = 1, double depth = 1}) =>
      fit.festive ? SnowCap(seed: seed, radius: radius, from: from, to: to, depth: depth, child: child) : child;

  Widget _weekStats(BuildContext context, GymColors gc) {
    return _cap(_weekStatsCard(context, gc), 5, to: 0.42, depth: 0.85);
  }

  Widget _weekStatsCard(BuildContext context, GymColors gc) {
    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: _stat(gc, t.volume, fit.volumeValue(fit.volumeThisWeekKg),
                      unit: fit.volumeUnit(fit.volumeThisWeekKg)),
                ),
                Expanded(child: _stat(gc, t.statSets, '${fit.weekSetCount}')),
                Expanded(child: _stat(gc, t.prs, '${fit.prsThisWeek}')),
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => showWeeklyGoalSheet(context),
            child: Column(
              children: [
                GoalRing(pct: fit.goalPct.toDouble(), size: 44),
                const SizedBox(height: 7),
                Text(fit.hasWeeklyGoal ? t.goalDaysShort(fit.daysDoneThisWeek, fit.weeklyTarget) : t.setGoalShort,
                    style: AppTheme.f(11, weight: FontWeight.w700, color: gc.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(GymColors gc, String label, String value, {String unit = ''}) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FitText(label.toUpperCase(),
            style: AppTheme.f(9.5,
                weight: FontWeight.w600, color: gc.textTertiary, letterSpacing: 0.9)),
        const SizedBox(height: 6),
        Ltr(child: Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: RollIn(value, style: AppTheme.f(23, weight: FontWeight.w800, color: gc.text)),
              ),
            ),
            if (unit.isNotEmpty) ...[
              const SizedBox(width: 3),
              Text(unit,
                  style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textSecondary)),
            ],
          ],
        )),
      ],
      ),
    );
  }

  Widget? _extra(GymColors gc) => switch (fit.homeExtraNow?.kind) {
        HomeExtraKind.recovery => const SorenessCard(),
        HomeExtraKind.evening => const EveningRow(),
        HomeExtraKind.photo => _photoNudge(gc),
        HomeExtraKind.raceDay || HomeExtraKind.race => const RaceCard(),
        HomeExtraKind.missions => const MissionCard(),
        null => null,
      };

  Widget _photoNudge(GymColors gc) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: fit.goMoments,
      child: SoftCard(
        radius: 16,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Row(
          children: [
            Icon(PhosphorIconsRegular.camera, size: 19, color: gc.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.photoDueNow, style: AppTheme.f(14.5, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(t.photoInterval(fit.photoIntervalDays),
                      style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                ],
              ),
            ),
            Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _recCard(GymColors gc, Exercise ex) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => fit.openExercise(ex.id),
      child: Container(
        width: 132,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: gc.bgRaised,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ExerciseMedia(ex: ex, height: 88, radius: 12),
            const SizedBox(height: 9),
            Expanded(
              child: Text(exerciseName(ex),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12, weight: FontWeight.w600, color: gc.text, height: 1.25)),
            ),
          ],
        ),
      ),
    );
  }
}

void showWeeklyGoalSheet(BuildContext context) {
  final gc = context.gc;
  showAppSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (sheet) => StatefulBuilder(
      builder: (sheet, setSheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(gc),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SheetHandle(),
            const SizedBox(height: 20),
            Text(t.weeklyGoal,
                textAlign: TextAlign.center,
                style: AppTheme.f(19, color: gc.text)),
            const SizedBox(height: 6),
            Text(t.sessionsLogged(fit.sessionsThisWeek),
                textAlign: TextAlign.center,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            const SizedBox(height: 20),
            Center(
              child: StepperControl(
                name: t.weeklyGoal,
                value: fit.hasWeeklyGoal ? t.perWeek(fit.profile.weeklyGoal) : t.notSetYet,
                minWidth: 148,
                onDec: () => setSheet(() {
                  if (fit.hasWeeklyGoal) fit.updateProfile(weeklyGoalDelta: -1);
                }),
                onInc: () => setSheet(() => fit.updateProfile(weeklyGoalDelta: 1)),
              ),
            ),
            const SizedBox(height: 16),
            Text(t.onbGoalWhy,
                textAlign: TextAlign.center,
                style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
            const SizedBox(height: 22),
            PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
          ],
        ),
      ),
    ),
  );
}

