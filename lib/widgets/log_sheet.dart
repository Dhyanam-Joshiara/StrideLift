import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/nutrition.dart' show gapText;
import '../screens/log_sport_sheet.dart';
import '../screens/nutrition_screen.dart' show scanAndLog, showWaterSheet;
import '../screens/progress_screen.dart' show showLogBodyweightSheet;
import '../screens/split_screen.dart' show PickChip, startSplitDay, startSport;
import '../screens/start_sheet.dart';
import '../screens/wellness_screen.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'day_answers.dart';
import 'glass.dart';
import 'home_bib.dart' show programmeToday, raceToday;
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'nap_parts.dart' show napText;
import 'nutrition_art.dart' show NutritionColors;
import 'run_plan_parts.dart' show plannedRunName, raceName;
import 'split_names.dart';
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
  const TileGrid(this.tiles, {super.key, this.color});

  final List<LogTile> tiles;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final columns = MediaQuery.textScalerOf(context).scale(10) >= 13 ? 2 : 3;
    return Column(children: [
      for (var r = 0; r < tiles.length; r += columns) ...[
        if (r > 0) const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var c = r; c < r + columns; c++) ...[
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
          constraints: const BoxConstraints(minHeight: 94),
          padding: const EdgeInsets.fromLTRB(6, 13, 6, 11),
          decoration: BoxDecoration(color: color ?? gc.bgRaised, borderRadius: BorderRadius.circular(18)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            if (tile.look case final look?) LookIcon(look, size: 28) else Icon(tile.icon, size: 28, color: gc.text),
            const SizedBox(height: 7),
            Text(tile.label,
                textAlign: TextAlign.center,
                style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.2)),
            Text(value ?? t.hmAddLow,
                textAlign: TextAlign.center,
                style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      ),
    );
  }
}

void addOneGlass(BuildContext context, DateTime day) {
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
  final slept = fit.daySleepOn(day);
  final hours = slept.hours;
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
          inSheet ? open(waterSheet) : () => addOneGlass(context, day),
          look: LookIcons.bottle,
          value: water == 0 ? null : fit.waterLabel(water),
          onHold: inSheet ? null : waterSheet,
          hint: inSheet ? null : t.waterOneMore(fit.waterLabel(fit.activeGoals.glassMl)),
          holdHint: inSheet ? null : t.waterOptions),
    ],
    LogTile(PhosphorIconsRegular.moon, t.wellSleep,
        open(() => showSleepSheet(context, entry: fit.sleepOn(day), day: day)),
        look: LookIcons.bed,
        value: hours != null ? hoursText(hours) : (slept.napOnly ? t.napShort(napText(slept.napMin)) : null)),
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
          final heavy = day == todayDate() && fit.heavyDays;
          return AppSheet(children: [
            SheetTitle(day == todayDate() ? t.wellMoodAsk : t.logMoodPast, subtitle: t.longDate(day)),
            const SizedBox(height: 14),
            DayAnswers(
              sleep: false,
              value: mood?.value,
              tags: mood?.tags ?? const [],
              helpLine: !heavy,
              onChange: (v, tags) => fit.saveMood(v!, tags: tags, date: day == todayDate() ? null : atClock(day, 20, 0)),
            ),
            if (heavy) ...[const SizedBox(height: 14), const HeavyDaysCard()],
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
      scrim: const Color(0xA8040810),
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

  ({String label, VoidCallback run}) get _start {
    if (fit.sessionParked) return (label: t.hmBack, run: fit.stepBackIntoSession);
    final today = todayDate();
    final race = raceToday;
    if (race != null) {
      return (
        label: t.addStart(raceName(race)),
        run: () => race.kind.isEmpty ? startSport(context, 'outdoor-run') : fit.goRunPlan(),
      );
    }
    final programme = programmeToday;
    if (programme != null && !fit.trainedToday && (programme.parts.length != 1 || programme.run == null)) {
      return (label: t.hmSession, run: fit.goRunPlan);
    }
    final routine = fit.dayPick == null ? fit.todayRoutine : null;
    final planned = routine != null && routine.exerciseIds.isNotEmpty;
    final split = fit.activeSplit;
    final idle = fit.dayOffOn(today) != null || (split?.isRest ?? (!planned && fit.restingToday)) || fit.trainedToday;
    if (idle) return (label: t.hmStartAny, run: () => showStartSheet(context));
    if (planned) return (label: t.addStart(fit.routineTitle(routine)), run: () => fit.startRoutine(routine));
    if (split != null) {
      final run = fit.runToday;
      final name = split.muscles.isNotEmpty
          ? musclesTitle(split.muscles)
          : run != null && split.sports.first == 'outdoor-run'
              ? plannedRunName(run)
              : sportName(split.sports.first);
      return (label: t.addStart(split.muscles.isNotEmpty ? _lowAll(name) : _low(name)), run: () => startSplitDay(context, split));
    }
    return (
      label: t.addStart(fit.firstWorkoutDue ? t.heroFirst : _lowAll(musclesTitle(fit.suggestedFocus.muscles))),
      run: fit.startSuggested,
    );
  }

  String _lowAll(String s) => appLanguage == 'en' ? s.toLowerCase() : s;

  String _low(String s) => s.isEmpty || appLanguage != 'en' ? s : '${s[0].toLowerCase()}${s.substring(1)}';

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final side = lookSide(context);
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) {
        final gc = context.gc;
        final today = _day == todayDate();
        final start = _start;
        return Container(
          constraints: BoxConstraints(maxHeight: media.size.height * 0.9),
          decoration: BoxDecoration(
            color: gc.bg,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(kSheetRadius)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SizedBox(height: 10),
            Center(
              child: Container(
                  width: 44, height: 5, decoration: BoxDecoration(color: gc.border, borderRadius: BorderRadius.circular(3))),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(side, 8, side, 10),
              child: Row(children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: FitTitle(today ? t.addTitle : t.addFor(t.longDate(_day)),
                        style: AppTheme.f(today ? 25 : 22, weight: FontWeight.w800, color: gc.text, height: 1.15)),
                  ),
                ),
                const SizedBox(width: 12),
                Semantics(
                  button: true,
                  label: MaterialLocalizations.of(context).closeButtonLabel,
                  excludeSemantics: true,
                  onTap: () => Navigator.of(context).maybePop(),
                  child: Pressable(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                      child: Icon(PhosphorIconsBold.x, size: 17, color: gc.text),
                    ),
                  ),
                ),
              ]),
            ),
            Flexible(
              child: SheetScroll(
                padding: EdgeInsets.fromLTRB(side, 2, side, 14 + media.padding.bottom),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  TourTarget('add-day', child: _days(gc)),
                  const SizedBox(height: 14),
                  TourTarget(
                    'add-workout',
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      if (today) ...[
                        GoButton(label: start.label, icon: start.label == t.hmSession ? null : PhosphorIconsFill.play, onTap: () => _leave(start.run)),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
                          child: Column(children: [
                            _line(gc, LookIcons.routine, t.addOtherWorkout, () => _leave(() => showStartSheet(context))),
                            Divider(height: 1, thickness: 1, color: gc.border),
                            _line(gc, LookIcons.history, t.addAlreadyDone,
                                () => _leave(() => showStartSheet(context, day: _day))),
                            Divider(height: 1, thickness: 1, color: gc.border),
                            _line(gc, LookIcons.finish, t.rcTitle, () => _leave(fit.hasProgramme ? fit.goRunPlan : fit.goRaces)),
                          ]),
                        ),
                      ] else
                        GoButton(label: t.logTitle, onTap: () => _leave(() => showStartSheet(context, day: _day))),
                    ]),
                  ),
                  const SizedBox(height: 12),
                  TourTarget('add-log', child: TileGrid(logTiles(context, _day, inSheet: true))),
                  if (fit.nutritionBeta) ...[
                    const SizedBox(height: 4),
                    Center(child: _scan(gc)),
                  ],
                ]),
              ),
            ),
          ]),
        );
      },
    );
  }

  Widget _days(GymColors gc) {
    final today = todayDate(), yesterday = shiftDays(today, -1);
    final other = _day != today && _day != yesterday;
    void set(DateTime d) {
      HapticFeedback.selectionClick();
      setState(() => _day = d);
    }

    final chips = [
      DayPill(t.nutritionToday, _day == today, () => set(today)),
      DayPill(t.nutritionYesterday, _day == yesterday, () => set(yesterday)),
      DayPill(other ? t.shortDate(_day) : t.addOtherDay, other, () async {
        final picked = await pickPastDay(context, _day);
        if (picked != null && mounted) set(picked);
      }),
    ];
    return lookBig(context)
        ? Wrap(spacing: 8, runSpacing: 8, children: chips)
        : Row(children: [
            for (final (i, c) in chips.indexed) ...[if (i > 0) const SizedBox(width: 8), Expanded(child: c)],
          ]);
  }

  Widget _line(GymColors gc, LookIconData look, String label, VoidCallback onTap) => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 54),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(children: [
                LookIcon(look, size: 26),
                const SizedBox(width: 12),
                Expanded(child: Text(label, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25))),
                const SizedBox(width: 8),
                Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
              ]),
            ),
          ),
        ),
      );

  Widget _scan(GymColors gc) {
    void scan() {
      final outer = Navigator.of(context).context;
      fit.setNutritionDay(_day);
      _leave(() => scanAndLog(outer));
    }

    return Semantics(
      button: true,
      child: Pressable(
        onTap: scan,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          color: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(PhosphorIconsRegular.barcode, size: 21, color: gc.accent),
            const SizedBox(width: 9),
            Flexible(
              child: Text(t.scannerTitle, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.accent, height: 1.2)),
            ),
          ]),
        ),
      ),
    );
  }
}

class DayPill extends StatelessWidget {
  const DayPill(this.label, this.on, this.onTap, {super.key});

  final String label;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(color: on ? gc.text : gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(label,
                textAlign: TextAlign.center,
                style: AppTheme.f(15, weight: FontWeight.w700, color: on ? gc.bg : gc.text, height: 1.15)),
          ),
        ),
      ),
    );
  }
}
