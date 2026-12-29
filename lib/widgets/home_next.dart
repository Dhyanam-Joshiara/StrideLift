import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/energy_plan.dart' show HealthFact;
import '../models/home_day.dart';
import '../models/nutrition.dart';
import '../screens/nutrition_screen.dart' show mealName, showAddFoodSheet, showWaterSheet;
import '../screens/wellness_screen.dart' show showSleepSheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'fast_day_card.dart' show FastDayAsk;
import 'home_week.dart' show SmallPill;
import 'liquid_notch.dart';
import 'log_sheet.dart';
import 'look/look_icon.dart';
import 'ui_kit.dart';

const _lookBack = 14;

int homeHour(DateTime now) => now.isBefore(atClock(dayOf(now), 23, 59)) ? now.hour : 23;

Meal? mealNow(DateTime now) {
  final hour = homeHour(now);
  MealSlot? best;
  for (final s in fit.mealSlots) {
    final from = s.from;
    if (s.meal == Meal.snacks || from == null || from > hour) continue;
    if (best == null || from > best.from!) best = s;
  }
  return best?.meal;
}

bool get _foodQuiet =>
    !fit.nutritionBeta || (fit.planSafety?.has(HealthFact.eating) ?? false) || fit.ramadanOn || fit.fastStart != null || fit.fastQuiet(todayDate());

List<NextThing> homeNext(DateTime now) {
  final today = dayOf(now);
  final meal = mealNow(now);
  final recent = [for (var i = 1; i <= _lookBack; i++) shiftDays(today, -i)];
  final goal = fit.activeGoals.waterMl;
  final evening = fit.isEvening(now) && (!fit.eveningOpen || fit.homeExtra(now)?.kind == HomeExtraKind.evening);
  return nextOpen(
    part: dayPartAt(now.hour),
    fresh: fit.fresh(today),
    open: {
      if (!_foodQuiet && meal != null && !fit.entriesOn(today).any((e) => e.meal == meal)) NextThing.food,
      if (!fit.waterSilent && fit.waterReminderOffered && goal > 0 && fit.waterOn(today) < goal) NextThing.water,
      if (fit.sleepHoursOn(today) == null) NextThing.sleep,
      if (fit.moodOn(today) == null && !evening) NextThing.mood,
    },
    used: {
      if (fit.entriesOn(today).isNotEmpty || recent.any((d) => fit.entriesOn(d).isNotEmpty)) NextThing.food,
      if (fit.waterOn(today) > 0 || recent.any((d) => fit.waterOn(d) > 0)) NextThing.water,
      if (recent.any((d) => fit.sleepHoursOn(d) != null)) NextThing.sleep,
      if (recent.any((d) => fit.moodOn(d) != null)) NextThing.mood,
    },
  );
}

extension on FitState {
  bool fresh(DateTime today) {
    final week = shiftDays(today, -7);
    return !sessions.any((s) => s.dayKey.isBefore(week)) &&
        !sleepLog.any((s) => dayOf(s.wake).isBefore(week)) &&
        !moods.any((m) => dayOf(m.date).isBefore(week)) &&
        !foodLog.any((e) => dayOf(e.at).isBefore(week)) &&
        !(profile.since?.isBefore(week) ?? false);
  }
}

List<FoodEntry> usualFor(Meal meal, DateTime today) {
  final days = [
    for (var i = 1; i <= 7; i++) [for (final e in fit.entriesOn(shiftDays(today, -i))) if (e.meal == meal) e],
  ];
  final at = usualMealDay([for (final d in days) {for (final e in d) e.name.trim().toLowerCase()}]);
  return at == null ? const [] : fit.asSaved(days[at], days);
}

String foodNames(List<FoodEntry> foods) {
  final names = {for (final e in foods) e.name.trim()}.toList();
  final said = [
    for (final (i, n) in names.indexed)
      if (i == 0)
        n
      else
        [for (final w in n.split(' ')) w.length > 1 && w.substring(1) == w.substring(1).toLowerCase() ? w.toLowerCase() : w].join(' ')
  ];
  return switch (said.length) {
    0 => '',
    1 => said.first,
    2 => t.partAnd(said[0], said[1]),
    _ => t.hmAndMore(said.take(2).join(', '), said.length - 2),
  };
}

class HomeNextCard extends StatelessWidget {
  const HomeNextCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final now = fit.soreClock();
    final open = homeNext(now);
    final quiet = [
      if (fit.nutritionBeta)
        for (final x in const [NextThing.food, NextThing.water])
          if (!open.contains(x)) x,
    ];
    final fast = FastDayAsk.shown;
    if (open.isEmpty && quiet.isEmpty && !fast) return const SizedBox.shrink();
    final small = fit.sessions.isEmpty && !fit.readyKnown;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.fromLTRB(14, 13, 14, quiet.isEmpty ? 9 : 3),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          header: true,
          child: Text(open.isEmpty && !fast ? t.hmAll : small ? t.hmSmall : t.hmNext,
              style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3)),
        ),
        if (fast) const FastDayAsk(card: false),
        for (final (i, x) in open.indexed) ...[
          if (i > 0 || fast) Divider(height: 1, thickness: 1, color: gc.border),
          _open(context, gc, x, now),
        ],
        if (quiet.isNotEmpty) ...[
          if (open.isNotEmpty || fast) Divider(height: 1, thickness: 1, color: gc.border),
          Wrap(spacing: 18, children: [for (final x in quiet) _quiet(context, gc, x)]),
        ],
      ]),
    );
  }

  Widget _open(BuildContext context, GymColors gc, NextThing x, DateTime now) {
    final today = dayOf(now);
    void food(Meal meal) {
      fit.setNutritionDay(today);
      showAddFoodSheet(context, meal);
    }

    switch (x) {
      case NextThing.food:
        final meal = mealNow(now)!;
        final usual = usualFor(meal, today);
        final names = foodNames(usual);
        final never = fit.foodLog.isEmpty;
        return _row(context, gc,
            look: LookIcons.bowl,
            title: never ? t.hmAte : mealName(meal),
            detail: names.isNotEmpty ? t.hmAgain(names) : never ? t.hmAteHint : t.hmAte,
            onRow: () => food(meal),
            pill: SmallPill(t.addTitle,
                said: names.isEmpty ? '${t.addTitle}, ${mealName(meal)}' : t.hmAddUsual(names, mealName(meal)),
                onTap: usual.isEmpty ? () => food(meal) : () => _again(context, usual, meal, today)));
      case NextThing.water:
        final have = fit.waterOn(today);
        final goal = fit.waterLabel(fit.activeGoals.waterMl);
        final glass = fit.waterLabel(fit.activeGoals.glassMl);
        return _row(context, gc,
            look: LookIcons.bottle,
            title: sentenceCase(t.waterLabel),
            detail: have == 0 ? t.hmWaterGoal(goal) : t.hmWaterOf(fit.waterLabel(have), goal),
            onRow: () => _water(context, today),
            pill: SmallPill('+$glass',
                said: '${sentenceCase(t.waterLabel)}, ${t.waterOneMore(glass)}',
                holdHint: t.waterOptions,
                onHold: () => _water(context, today),
                onTap: () => addOneGlass(context, today)));
      case NextThing.sleep:
        void sleep() => showSleepSheet(context, day: today);
        return _row(context, gc,
            look: LookIcons.bed, title: t.hmSlept, detail: t.hmSleptHint, onRow: sleep,
            pill: SmallPill(t.addTitle, said: '${t.addTitle}, ${t.wellSleep}', onTap: sleep));
      case NextThing.mood:
        void mood() => showMoodSheet(context, today);
        return _row(context, gc,
            look: LookIcons.mood, title: t.wellMoodAsk, detail: t.hmFeelHint, onRow: mood,
            pill: SmallPill(t.addTitle, said: '${t.addTitle}, ${t.wellMood}', onTap: mood));
    }
  }

  void _water(BuildContext context, DateTime today) {
    fit.setNutritionDay(today);
    showWaterSheet(context);
  }

  void _again(BuildContext context, List<FoodEntry> foods, Meal meal, DateTime today) {
    HapticFeedback.lightImpact();
    fit.setNutritionDay(today);
    final added = fit.logEntries(foods, meal);
    showNotchToast(context, t.copiedMealToast(added.length),
        subtitle: mealName(meal),
        icon: PhosphorIconsBold.check,
        accent: context.gc.sage,
        action: t.undo,
        onTap: () {
          for (final e in added) {
            fit.removeEntry(e.id);
          }
        });
  }

  Widget _row(BuildContext context, GymColors gc,
      {required LookIconData look, required String title, required String detail, required VoidCallback onRow, required Widget pill}) {
    final tall = MediaQuery.textScalerOf(context).scale(10) >= 13 && MediaQuery.sizeOf(context).width < 360;
    final words = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
      Text(detail, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
    ]);
    final head = Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onRow,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(children: [LookIcon(look, size: 28), const SizedBox(width: 12), Expanded(child: words)]),
        ),
      ),
    );
    return tall
        ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            head,
            Padding(padding: const EdgeInsets.only(bottom: 10), child: pill),
          ])
        : Row(children: [Expanded(child: head), const SizedBox(width: 10), pill]);
  }

  Widget _quiet(BuildContext context, GymColors gc, NextThing x) {
    final tile = logTiles(context, todayDate())[x == NextThing.food ? 0 : 1];
    final value = tile.value;
    final meal = mealNow(fit.soreClock());
    final done = value != null &&
        (x == NextThing.food
            ? fit.entriesOn(todayDate()).any((e) => meal == null || e.meal == meal)
            : fit.waterOn(todayDate()) >= fit.activeGoals.waterMl);
    return Semantics(
      button: true,
      label: '${tile.label}, ${value ?? t.addTitle}',
      excludeSemantics: true,
      onTap: tile.onTap,
      onLongPress: tile.onHold,
      onTapHint: tile.hint,
      onLongPressHint: tile.holdHint,
      child: Pressable(
        onTap: tile.onTap,
        onLongPress: tile.onHold,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          color: Colors.transparent,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            LookIcon(tile.look!, size: 22, color: gc.textSecondary, accent: gc.textSecondary),
            const SizedBox(width: 8),
            Flexible(
              child: Text(value ?? tile.label, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.2)),
            ),
            if (done) ...[
              const SizedBox(width: 6),
              Icon(PhosphorIconsBold.check, size: 13, color: gc.sage),
            ],
          ]),
        ),
      ),
    );
  }
}

class HomeQuickRow extends StatelessWidget {
  const HomeQuickRow({super.key, this.tiles});

  final List<LogTile>? tiles;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  List<LogTile> _now(BuildContext context) {
    final open = homeNext(fit.soreClock());
    return [
      for (final x in logTiles(context, todayDate()).skip(fit.nutritionBeta ? 2 : 0))
        if (!(x.label == t.wellSleep && open.contains(NextThing.sleep)) &&
            !(x.label == t.wellMood && open.contains(NextThing.mood)))
          x,
    ];
  }

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final tiles = this.tiles ?? _now(context);
    String word(int i) => tiles[i].value ?? (tiles[i].label == t.logRunSport ? t.hmSport : tiles[i].label);
    final style = AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.15);
    final base = DefaultTextStyle.of(context).style.merge(style);
    double wide(int i) {
      final p = TextPainter(
          text: TextSpan(text: word(i), style: base),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          maxLines: 1)
        ..layout();
      final w = p.width.ceilToDouble();
      p.dispose();
      return w + 39;
    }

    Widget pill(int i) {
      final tile = tiles[i];
      return Semantics(
        button: true,
        label: '${tile.label}, ${tile.value ?? t.addTitle}',
        excludeSemantics: true,
        onTap: tile.onTap,
        child: Pressable(
          onTap: tile.onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
            decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(22)),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              if (tile.look case final look?) LookIcon(look, size: 21) else Icon(tile.icon, size: 21, color: gc.text),
              const SizedBox(width: 5),
              Flexible(child: Text(word(i), style: style)),
            ]),
          ),
        ),
      );
    }

    return LayoutBuilder(builder: (context, box) {
      final needs = [for (var i = 0; i < tiles.length; i++) wide(i)];
      final room = box.maxWidth - 6 * (tiles.length - 1);
      if (needs.fold(0.0, (a, b) => a + b) <= room) {
        final spare = (room - needs.fold(0.0, (a, b) => a + b)) / tiles.length;
        return Row(children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            SizedBox(width: needs[i] + spare, child: pill(i)),
          ],
        ]);
      }
      return Column(children: [
        for (var r = 0; r < tiles.length; r += 2) ...[
          if (r > 0) const SizedBox(height: 8),
          Row(children: [
            Expanded(child: pill(r)),
            if (r + 1 < tiles.length) ...[const SizedBox(width: 8), Expanded(child: pill(r + 1))],
          ]),
        ],
      ]);
    });
  }
}
