import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/home_day.dart';
import '../models/profile.dart' show kDefaultName;
import '../models/workout.dart';
import '../services/social/social.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'breathing_screen.dart' show goBreathing;
import '../widgets/cycle_parts.dart' show CycleHomeCard;
import '../widgets/entrance.dart';
import '../widgets/exercise_media.dart';
import '../widgets/glass.dart';
import '../widgets/home_bib.dart';
import '../widgets/home_next.dart';
import '../widgets/home_slot.dart';
import '../widgets/home_week.dart';
import '../widgets/log_sheet.dart' show LogTile;
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/medal.dart' show Medal;
import '../widgets/motivation_sheet.dart' show DayLine;
import '../widgets/ready_card.dart' show ReadyLine;
import '../widgets/run_plan_parts.dart' show runLength;
import '../widgets/snow.dart';
import '../widgets/steps_card.dart';
import '../widgets/streak_sheet.dart';
import '../widgets/today_cards.dart';
import '../widgets/tour_target.dart';
import '../widgets/ui_kit.dart';
import '../widgets/year_card.dart';
import 'history_screen.dart';
import 'lifestyle_screen.dart' show LifeHomeCard;
import 'routines_screen.dart';
import 'yoga_screen.dart' show goYoga;
import 'social/social_home.dart';
import 'social/social_parts.dart' show goFriends;

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (DesktopScope.of(context)) return _desktop(context);
    final gc = context.gc;
    final side = lookSide(context);
    final bib = HomeBib.shown
        ? Rise(
            index: 2,
            child: TourTarget('today', child: _cap(const HomeBib(), 9, radius: 12, from: 0.5, depth: 0.9)),
          )
        : null;
    final blocks = _blocks(context, gc);
    final parts = [
      for (final id in _order) ...?blocks[id],
      if (fit.dayLineOn) const DayLine(),
    ];
    return KeyedSubtree(
      key: const PageStorageKey('home'),
      child: RiseScope(
        id: 'home',
        child: Ground(
          tone: GroundTone.track,
          pinned: t.longDate(todayDate()),
          top: const HomeTop(),
          bridge: bib,
          sheetPadding: EdgeInsets.fromLTRB(side, bib == null ? 18 : 12, side, 104),
          sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const LiveRunCard(),
            const HomeSlot(),
            for (final (i, w) in parts.indexed) ...[
              if (i > 0) const SizedBox(height: 12),
              Rise(index: 3 + i, child: w),
            ],
          ]),
        ),
      ),
    );
  }

  List<String> get _order {
    final order = fit.homeOrderShown;
    return fit.readyKnown || order.first != 'weekdays' ? order : ['log', ...order.where((id) => id != 'log')];
  }

  Widget _desktop(BuildContext context) {
    final gc = context.gc;
    Medal.warm(context);
    final blocks = _blocks(context, gc);
    final tiles = <Widget>[];
    for (final id in _order) {
      final b = blocks[id];
      if (b == null || b.isEmpty) continue;
      final one = b.length == 1
          ? b.single
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
              for (final (i, w) in b.indexed) ...[if (i > 0) const SizedBox(height: 12), w],
            ]);
      tiles.add(id == 'recommended' ? FlowSlot(span: 2, child: one) : FlowSlot(child: one));
    }
    return RiseScope(
      id: 'home',
      child: SingleChildScrollView(
        key: const PageStorageKey('home'),
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(32, 30, 32, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Rise(
              index: 0,
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(color: kTrack, borderRadius: BorderRadius.circular(28)),
                child: Row(children: [
                  const Expanded(child: HomeTop()),
                  if (HomeBib.shown) ...[
                    const SizedBox(width: 32),
                    SizedBox(
                      width: 400,
                      child: TourTarget('today', child: _cap(const HomeBib(), 9, radius: 12, from: 0.5, depth: 0.9)),
                    ),
                  ],
                ]),
              ),
            ),
            const SizedBox(height: 22),
            const LiveRunCard(),
            const HomeSlot(gap: 22),
            CardFlow(minColumn: 340, gap: 22, children: [
              for (final (i, w) in tiles.indexed)
                if (w is FlowSlot) FlowSlot(span: w.span, child: Rise(index: 1 + i, child: w.child)),
            ]),
            if (fit.sessions.isNotEmpty) ...[
              const SizedBox(height: 30),
              Rise(index: tiles.length + 1, child: _lastWorkouts(gc)),
            ],
            if (fit.dayLineOn) const DayLine(),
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
      const SizedBox(height: 10),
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

  Map<String, List<Widget>> _blocks(BuildContext context, GymColors gc) {
    final routines = fit.routinesByLastDone;
    final recommended = fit.showRecommended ? fit.recommendedExercises(8) : const <Exercise>[];
    return {
      'friends': [if (FriendsHomeCard.shown) const FriendsHomeCard()],
      'weekdays': [TourTarget('calendar', child: _cap(const HomeWeekCard(), 3, radius: 20))],
      'log': [
        const TourTarget(
          'log',
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            HomeNextCard(),
            HomeQuickRow(),
          ]),
        ),
        if (fit.lifeOnHome) LifeHomeCard(),
      ],
      'cycle': [if (fit.cycleOn) const CycleHomeCard()],
      'steps': [if (fit.stepsOn && fit.stepsAvailable) StepsCard()],
      'week': [if (fit.showWeekStats) _cap(const _WeekNumbers(), 5, radius: 20, to: 0.42, depth: 0.85)],
      'routines': [
        if (fit.showRoutineRow && routines.isNotEmpty)
          _section(gc, t.routines, fit.goRoutines, LayoutBuilder(
            builder: (context, box) => SingleChildScrollView(
              key: const PageStorageKey('home-routines'),
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: IntrinsicHeight(
                child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  for (final (i, r) in routines.indexed) ...[
                    if (i > 0) const SizedBox(width: 12),
                    SizedBox(width: (box.maxWidth - 12) / 2, child: _RoutineTile(r)),
                  ],
                ]),
              ),
            ),
          )),
      ],
      'recommended': [
        if (recommended.isNotEmpty)
          _section(gc, t.recommended, fit.goExercises, SizedBox(
            height: 110 + MediaQuery.textScalerOf(context).scale(14) * 1.25 * 2 + 14,
            child: ListView.separated(
              key: const PageStorageKey('home-recommended'),
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: recommended.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (_, i) => _recCard(gc, recommended[i]),
            ),
          )),
      ],
      'folders': [_section(gc, t.homeMore, null, HomePages(_moreTiles()))],
    };
  }

  List<LogTile> _moreTiles() => [
        LogTile(PhosphorIconsRegular.barbell, titleCase(t.exercises), fit.goExercises, look: LookIcons.barbell),
        LogTile(PhosphorIconsRegular.listChecks, titleCase(t.routines), fit.goRoutines, look: LookIcons.routine),
        LogTile(PhosphorIconsRegular.calendarDots, t.splitTitle, fit.goSplit, look: LookIcons.calendar),
        LogTile(PhosphorIconsRegular.flagCheckered, t.rcTitle, fit.goRaces, look: LookIcons.finish),
        if (fit.nutritionBeta) LogTile(PhosphorIconsRegular.compass, t.epTitle, fit.goPlan, look: LookIcons.plan),
        LogTile(PhosphorIconsRegular.clockCounterClockwise, sentenceCase(t.historyTitle), fit.goHistory, look: LookIcons.history),
        LogTile(PhosphorIconsRegular.calculator, titleCase(t.tools), fit.goTools, look: LookIcons.tools),
        LogTile(PhosphorIconsRegular.notebook, titleCase(t.journal), fit.goNotes, look: LookIcons.journal),
        LogTile(PhosphorIconsRegular.moonStars, t.wellTitle, fit.goWellness, look: LookIcons.bed),
        LogTile(PhosphorIconsRegular.wind, t.brTitle, goBreathing),
        LogTile(PhosphorIconsRegular.flowerLotus, t.ygTitle, goYoga, look: LookIcons.yogaMat),
        if (fit.cycleForMe) LogTile(PhosphorIconsRegular.circleDashed, t.cycTitle, fit.goCycle, look: LookIcons.cycle),
        if (!fit.knownUnderAge && !fit.lifeOnHome) LogTile(PhosphorIconsRegular.leaf, t.lifeTitle, fit.goLifestyle, look: LookIcons.leaf),
        if (fit.gamification) LogTile(PhosphorIconsRegular.flagBanner, t.challengesTitle, fit.goChallenges, look: LookIcons.target),
        if (Social.instance.offered) LogTile(PhosphorIconsRegular.usersThree, t.socFriends, goFriends, look: LookIcons.friends),
        if (fit.routesOn) LogTile(PhosphorIconsRegular.mapTrifold, titleCase(t.routesBeta), fit.goRoutes, look: LookIcons.route),
        if (fit.recoveryOn) LogTile(PhosphorIconsRegular.thermometerSimple, titleCase(t.recoveryTitle), fit.goRecovery, look: LookIcons.recovery),
      ];

  Widget _section(GymColors gc, String title, VoidCallback? onMore, Widget child) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_heading(gc, title, onMore: onMore), const SizedBox(height: 4), child],
      );

  Widget _heading(GymColors gc, String title, {VoidCallback? onMore}) {
    final line = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(children: [
        Expanded(
          child: Semantics(
              header: true, child: Text(sentenceCase(title), style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text))),
        ),
        if (onMore != null) Text(t.healthSeeAll, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent)),
      ]),
    );
    return onMore == null
        ? line
        : Semantics(
            button: true, child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: onMore, child: line));
  }

  Widget _cap(Widget child, int seed, {double radius = 16, double from = 0, double to = 1, double depth = 1}) =>
      fit.festive ? SnowCap(seed: seed, radius: radius, from: from, to: to, depth: depth, child: child) : child;

  Widget _recCard(GymColors gc, Exercise ex) => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => fit.openExercise(ex.id),
          child: Container(
            width: 140,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              ExerciseMedia(ex: ex, height: 88, radius: 12),
              const SizedBox(height: 8),
              Expanded(
                child: Text(exerciseName(ex),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.25)),
              ),
            ]),
          ),
        ),
      );
}

String homeGreeting(DateTime now, String name) {
  final first = name.trim().isEmpty ? '' : firstNameOf(name);
  return switch (dayPartAt(now.hour)) {
    DayPart.morning => first.isEmpty ? t.hmMorning : t.hmMorningName(first),
    DayPart.day => first.isEmpty ? t.hmDay : t.hmDayName(first),
    DayPart.evening => first.isEmpty ? t.hmEvening : t.hmEveningName(first),
  };
}

String? festiveGreeting() {
  if (!fit.festive) return null;
  final d = seasonNow();
  return switch ((d.month, d.day)) {
    (12, 24) => t.festiveEve,
    (12, 25) => t.festiveChristmas,
    (12, 31) => t.festiveNewYearsEve,
    (1, 1) => t.festiveNewYear,
    (1, 6) => t.festiveKings,
    _ => null,
  };
}

class HomeTop extends StatelessWidget {
  const HomeTop({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    const tone = GroundTone.track;
    final tight = lookNarrow(context) && lookBig(context);
    final festive = festiveGreeting();
    final streak = fit.streakWeeks ? () => showStreakSheet(context) : fit.goProgress;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Rise(
        index: 0,
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (!tight)
                Text(t.longDate(todayDate()),
                    style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
              Semantics(
                header: true,
                child: DisplayScale(
                  child: _hello(context, festive == null ? null : sentenceCase(festive),
                      AppTheme.f(tight ? 22 : 28, weight: FontWeight.w800, color: tone.text, letterSpacing: -0.5, height: 1.12)),
                ),
              ),
            ]),
          ),
          const SizedBox(width: 12),
          if (yearPillYear() case final year?) ...[YearPill(year: year, tone: tone), const SizedBox(width: 8)],
          const FriendsTopButton(),
          if (fit.shownStreak > 0 || fit.sessions.isNotEmpty) GroundButton(
            key: const ValueKey('streak-pill'),
            tone: tone,
            label: fit.shownStreak > 0 ? fit.shownStreakText : t.streakSetting,
            look: LookIcons.streak,
            text: fit.shownStreak > 0 ? '${fit.shownStreak}' : null,
            onTap: streak,
          ),
        ]),
      ),
      if (!fit.readyKnown)
        Rise(
          index: 1,
          child: Padding(
            padding: const EdgeInsets.only(top: 14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(t.hmNew, style: AppTheme.f(16, weight: FontWeight.w700, color: tone.text, height: 1.3)),
              Text(t.hmNewBody, style: AppTheme.f(15, weight: FontWeight.w500, color: tone.soft, height: 1.35)),
            ]),
          ),
        )
      else if (!fit.trainedToday)
        const Rise(index: 1, child: Padding(padding: EdgeInsets.only(top: 14), child: ReadyLine())),
    ]);
  }
}

Widget _hello(BuildContext context, String? festive, TextStyle style) => LayoutBuilder(builder: (context, box) {
      final now = fit.soreClock();
      final name = fit.profile.name == kDefaultName ? '' : fit.profile.name;
      if (festive != null || name.isEmpty) return FitTitle(festive ?? homeGreeting(now, ''), style: style);
      final p = TextPainter(
          text: TextSpan(
              text: firstNameOf(name),
              style: DefaultTextStyle.of(context).style.merge(style).copyWith(fontSize: style.fontSize! * 0.7)),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1)
        ..layout();
      final fits = p.width <= box.maxWidth;
      p.dispose();
      return FitTitle(homeGreeting(now, fits ? name : ''), style: style);
    });

class HomePages extends StatelessWidget {
  const HomePages(this.tiles, {super.key});

  final List<LogTile> tiles;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final scale = MediaQuery.textScalerOf(context).scale(10) / 10;
    return LayoutBuilder(builder: (context, box) {
      final n = (box.maxWidth / (82 * scale)).floor().clamp(2, 4);
      return Column(children: [
        for (var r = 0; r < tiles.length; r += n) ...[
          if (r > 0) const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (var c = r; c < r + n; c++) ...[
                if (c > r) const SizedBox(width: 8),
                Expanded(child: c < tiles.length ? _tile(gc, tiles[c]) : const SizedBox.shrink()),
              ],
            ]),
          ),
        ],
      ]);
    });
  }

  Widget _tile(GymColors gc, LogTile tile) => Semantics(
        button: true,
        label: tile.label,
        excludeSemantics: true,
        onTap: tile.onTap,
        child: Pressable(
          onTap: tile.onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 70),
            padding: const EdgeInsets.fromLTRB(3, 11, 3, 9),
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(18)),
            child: Column(children: [
              if (tile.look case final look?) LookIcon(look, size: 28) else Icon(tile.icon, size: 28, color: gc.text),
              const SizedBox(height: 4),
              Text(tile.label,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text, height: 1.2)),
            ]),
          ),
        ),
      );
}

class _RoutineTile extends StatelessWidget {
  const _RoutineTile(this.routine);

  final Routine routine;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final sets = fit.routineMuscleSets(routine).entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final ago = fit.daysSinceDone(routine.id);
    void menu() => showRoutineMenu(context, routine);
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.975,
        onTap: () => fit.openRoutine(routine.id),
        onLongPress: menu,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 4, 4, 13),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              LookIcon((sets.isEmpty ? null : muscleLook(sets.first.key)) ?? LookIcons.routine, size: 28),
              const Spacer(),
              Semantics(
                container: true,
                button: true,
                label: t.moreOptions,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: menu,
                  child: SizedBox.square(
                    dimension: 44,
                    child: Icon(PhosphorIconsBold.dotsThree, size: 20, color: gc.textSecondary),
                  ),
                ),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(fit.routineTitle(routine),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                const SizedBox(height: 2),
                Text([t.exerciseCount(routine.exerciseIds.length), if (ago != null) t.lastDoneAgo(ago)].join(', '),
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

class _WeekNumbers extends StatelessWidget {
  const _WeekNumbers();

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final from = fit.weekStartDate;
    final week = [for (final s in fit.sessions) if (!s.dayKey.isBefore(from)) s];
    final km = week.where(fit.isRunSession).fold(0.0, (n, s) => n + fit.runKmOf(s));
    final kg = fit.volumeThisWeekKg;
    final cells = [
      ('${week.length}', t.hmWorkouts(week.length)),
      ('${week.fold(0, (n, s) => n + s.durationSec) ~/ 60}', t.hmMinutes),
      if (kg > 0) (fit.volumeValue(kg), fit.volumeUnit(kg)),
      if (km > 0) (runLength(km).replaceAll(RegExp(r'[^0-9.,]'), ''), fit.isMiFor('outdoor-run') ? 'mi' : 'km'),
    ];
    final line = [
      t.hmSets(fit.weekSetCount),
      if (fit.prsThisWeek > 0) t.hmRecords(fit.prsThisWeek),
      fit.hasWeeklyGoal ? t.goalDaysShort(fit.daysDoneThisWeek, fit.weeklyTarget) : t.setGoalShort,
    ].join(', ');
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: () => showWeeklyGoalSheet(context),
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(t.hmWeekNumbers,
                style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3)),
            const SizedBox(height: 6),
            Wrap(alignment: WrapAlignment.spaceBetween, spacing: 16, runSpacing: 8, children: [
              for (final (value, label) in cells)
                MergeSemantics(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    DisplayScale(
                        child: Text(value, style: AppTheme.d(22, weight: FontWeight.w800, color: gc.text, height: 1.15))),
                    Text(label, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
                  ]),
                ),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              Expanded(
                  child: Text(line, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3))),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
            ]),
          ]),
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

