import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/nutrition.dart' show gapText;
import '../screens/log_sport_sheet.dart';
import '../screens/nutrition_screen.dart' show scanAndLog, showWaterSheet;
import '../screens/progress_screen.dart' show showLogBodyweightSheet;
import '../screens/split_screen.dart' show PickChip, startSplitDay;
import '../screens/start_sheet.dart';
import '../screens/wellness_screen.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'calendar_card.dart' show planTitleOn;
import 'day_answers.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'nutrition_art.dart' show NutritionColors;
import 'split_names.dart';
import 'svg_icon.dart';
import 'tour_target.dart';
import 'ui_kit.dart';

class LogTile {
  const LogTile(this.icon, this.label, this.onTap, {this.look, this.value, this.onHold, this.hint, this.holdHint, this.tour});

  final IconData icon;
  final LookIconData? look;
  final String label;
  final String? value;
  final VoidCallback onTap;
  final VoidCallback? onHold;
  final String? hint;
  final String? holdHint;
  final String? tour;
}

class TileGrid extends StatelessWidget {
  const TileGrid(this.tiles, {super.key, this.color, this.showValues = true});

  final List<LogTile> tiles;
  final Color? color;
  final bool showValues;

  static const _columns = 3;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(children: [
      for (var r = 0; r < tiles.length; r += _columns) ...[
        if (r > 0) const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var c = r; c < r + _columns; c++) ...[
              if (c > r) const SizedBox(width: 10),
              Expanded(child: c < tiles.length ? _marked(gc, tiles[c]) : const SizedBox.shrink()),
            ],
          ]),
        ),
      ],
    ]);
  }

  Widget _marked(GymColors gc, LogTile tile) {
    final id = tile.tour;
    return id == null ? _tile(gc, tile) : TourTarget(id, child: _tile(gc, tile));
  }

  Widget _tile(GymColors gc, LogTile tile) {
    final value = tile.value;
    final look = tile.look;
    Widget line(String text, TextStyle style) => FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(text, maxLines: 1, style: style));
    return Semantics(
      button: true,
      label: showValues ? '${tile.label}, ${value ?? t.addTitle}' : tile.label,
      excludeSemantics: true,
      onTap: tile.onTap,
      onLongPress: tile.onHold,
      onTapHint: tile.hint,
      onLongPressHint: tile.holdHint,
      child: Pressable(
        onTap: tile.onTap,
        onLongPress: tile.onHold,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 13, 10, 12),
          decoration: BoxDecoration(color: color ?? gc.bgRaised, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (look != null) LookIcon(look, size: 23) else Icon(tile.icon, size: 23, color: gc.accent),
            const SizedBox(height: 9),
            line(tile.label, AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
            if (showValues) ...[
              const SizedBox(height: 1),
              line(value ?? t.addTitle, AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
            ],
          ]),
        ),
      ),
    );
  }
}

void _oneGlass(BuildContext context, DateTime day) {
  HapticFeedback.lightImpact();
  final sip = fit.addGlass(day);
  showNotchToast(context, t.waterAdded(fit.waterLabel(sip.ml)),
      subtitle: t.waterHold,
      icon: PhosphorIconsFill.drop,
      accent: context.gc.water,
      action: t.undo,
      onTap: () => fit.removeWaterSip(sip));
}

List<LogTile> logTiles(BuildContext context, DateTime day, {bool inSheet = false}) {
  final today = todayDate();
  final isToday = day == today;
  VoidCallback open(VoidCallback act) => () {
        if (inSheet) Navigator.of(context).pop();
        act();
      };
  void waterSheet() {
    fit.setNutritionDay(day);
    showWaterSheet(context);
  }

  final food = fit.totalOn(day);
  final water = fit.waterOn(day);
  final hours = fit.sleepHoursOn(day);
  final mood = fit.moodOn(day);
  final weights = fit.bodyweight.where((w) => dayOf(w.date) == day);
  final weight = weights.isNotEmpty ? weights.last : (isToday ? fit.latestBodyweight : null);
  final sports = fit.workOf(fit.sessionsOn(day)).sports;
  return [
    if (fit.nutritionBeta) ...[
      LogTile(PhosphorIconsRegular.forkKnife, t.navFood, open(() {
        fit.goNutritionTab();
        fit.setNutritionDay(day);
      }), look: LookIcons.bowl, value: fit.showEnergy
          ? (food.isEmpty && food.knows('k')
              ? null
              : '${gapText(groupedInt(fit.energyOf(food.kcal)), food.kcal, !food.knows('k'))} ${fit.energyUnit}')
          : (fit.entriesOn(day).isEmpty ? null : t.foodLoggedCount(fit.entriesOn(day).length))),
      LogTile(PhosphorIconsRegular.drop, sentenceCase(t.waterLabel),
          inSheet ? open(waterSheet) : () => _oneGlass(context, day),
          look: LookIcons.bottle,
          value: water == 0 ? null : fit.waterLabel(water),
          onHold: inSheet ? null : waterSheet,
          hint: inSheet ? null : t.waterOneMore(fit.waterLabel(fit.activeGoals.glassMl)),
          holdHint: inSheet ? null : t.waterOptions),
    ],
    LogTile(PhosphorIconsRegular.moon, t.wellSleep,
        open(() => showSleepSheet(context, entry: fit.sleepOn(day), day: day)),
        look: LookIcons.bed,
        value: hours == null ? null : hoursText(hours)),
    LogTile(mood == null ? PhosphorIconsRegular.smiley : moodIcon(mood.value), t.wellMood,
        open(() => showMoodSheet(context, day)),
        look: mood == null ? LookIcons.mood : null,
        value: mood == null ? null : moodWord(mood.value)),
    LogTile(PhosphorIconsRegular.scales, sentenceCase(t.weightLabel),
        open(() => showLogBodyweightSheet(context, day: isToday ? null : day)),
        look: LookIcons.weight,
        value: fit.showWeight
            ? (weight == null ? null : fit.weightLabel(weight.kg))
            : (weights.isEmpty ? null : t.savedShort)),
    LogTile(PhosphorIconsRegular.personSimpleRun, t.logRunSport,
        open(() => isToday ? fit.goRun() : showLogSportSheet(context, day: day)),
        look: LookIcons.run,
        value: sports.isEmpty ? null : sportName(sports.first),
        tour: inSheet ? 'add-run' : null),
  ];
}

void showMoodSheet(BuildContext context, DateTime day) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) {
          final mood = fit.moodOn(day);
          return AppSheet(children: [
            SheetTitle(day == todayDate() ? t.wellMoodAsk : t.logMoodPast, subtitle: t.longDate(day)),
            const SizedBox(height: 14),
            DayAnswers(
              sleep: false,
              value: mood?.value,
              tags: mood?.tags ?? const [],
              onChange: (v, tags) => fit.saveMood(v!, tags: tags, date: day == todayDate() ? null : atClock(day, 20, 0)),
            ),
            if (mood != null) ...[
              const SizedBox(height: 16),
              PrimaryButton(label: sentenceCase(t.done), onTap: () => Navigator.of(sheet).pop()),
              const SizedBox(height: 4),
              Center(
                child: LinkButton(t.moodRemove, color: sheet.gc.textSecondary, onTap: () {
                  Navigator.of(sheet).pop();
                  removeMood(context, mood);
                }),
              ),
            ] else
              const SizedBox(height: 4),
            Center(
              child: LinkButton(t.logMoodMore, onTap: () {
                Navigator.of(sheet).pop();
                fit.goWellness();
              }),
            ),
          ]);
        },
      ),
    );

Future<DateTime?> pickPastDay(BuildContext context, DateTime from) async {
  final today = todayDate();
  final day = await showDatePicker(
    context: context,
    initialDate: from.isAfter(today) ? today : from,
    firstDate: DateTime(today.year - 10),
    lastDate: today,
  );
  return day == null ? null : dayOf(day);
}

class DaySwitch extends StatelessWidget {
  const DaySwitch({super.key, required this.day, required this.onDay});

  final DateTime day;
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final yesterday = shiftDays(today, -1);
    final other = day != today && day != yesterday;
    return Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.center, children: [
      PickChip(label: t.nutritionToday, on: day == today, onTap: () => onDay(today)),
      PickChip(label: t.nutritionYesterday, on: day == yesterday, onTap: () => onDay(yesterday)),
      PickChip(
        label: other ? t.shortDate(day) : t.addOtherDay,
        icon: PhosphorIconsRegular.calendarBlank,
        on: other,
        onTap: () async {
          final picked = await pickPastDay(context, day);
          if (picked != null) onDay(picked);
        },
      ),
    ]);
  }
}

void showAddSheet(BuildContext context, {DateTime? day}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AddSheet(day: day),
    );

class AddSheet extends StatefulWidget {
  const AddSheet({super.key, this.day});

  final DateTime? day;

  @override
  State<AddSheet> createState() => _AddSheetState();
}

class _AddSheetState extends State<AddSheet> {
  late DateTime _day = widget.day ?? todayDate();

  void _leave(VoidCallback then) {
    Navigator.of(context).pop();
    then();
  }

  void _startToday() => _leave(() {
        final routine = fit.dayPick == null ? fit.todayRoutine : null;
        if (routine != null && routine.exerciseIds.isNotEmpty) return fit.startRoutine(routine);
        final split = fit.activeSplit;
        if (split != null && !split.isRest) return startSplitDay(context, split);
        fit.startSuggested();
      });

  String get _todayTitle {
    final plan = planTitleOn(todayDate());
    if (plan.isNotEmpty && fit.trainsOn(todayDate())) return plan;
    return fit.firstWorkoutDue ? t.heroFirst : musclesTitle(fit.suggestedFocus.muscles);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = _day == todayDate();
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) => AppSheet(children: [
        SheetTitle(today ? t.addTitle : t.addFor(t.longDate(_day))),
        const SizedBox(height: 14),
        TourTarget(
          'add-day',
          child: DaySwitch(
              day: _day,
              onDay: (d) {
                HapticFeedback.selectionClick();
                setState(() => _day = d);
              }),
        ),
        const SizedBox(height: 18),
        TourTarget(
          'add-workout',
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            if (today) ...[
              PrimaryButton(label: t.addStart(_todayTitle), icon: Ic.play, onTap: _startToday),
              const SizedBox(height: 8),
              OptionGroup([
                OptionItem(t.addOtherWorkout,
                    icon: PhosphorIconsRegular.swap, onTap: () => _leave(() => showStartSheet(context))),
                OptionItem(t.addAlreadyDone,
                    icon: PhosphorIconsRegular.pencilSimple,
                    onTap: () => _leave(() => showStartSheet(context, day: _day))),
              ]),
            ] else
              PrimaryButton(
                  label: t.logTitle,
                  onTap: () => _leave(() => showStartSheet(context, day: _day))),
          ]),
        ),
        const SizedBox(height: 18),
        TourTarget('add-log', child: TileGrid(logTiles(context, _day, inSheet: true), color: gc.bgRaised2)),
        if (fit.nutritionBeta) ...[
          const SizedBox(height: 6),
          LinkButton(t.scannerTitle, onTap: () {
            final outer = Navigator.of(context).context;
            fit.setNutritionDay(_day);
            _leave(() => scanAndLog(outer));
          }),
        ],
      ]),
    );
  }
}
