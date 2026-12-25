import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/evening.dart';
import '../models/split.dart';
import '../models/wellness.dart' show tagsForStep;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/calendar_card.dart' show planTitleOn;
import '../widgets/check_in.dart' show strainWord;
import '../widgets/day_answers.dart' show moodWord;
import '../widgets/day_head.dart';
import '../widgets/entrance.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/nutrition_art.dart' show NutritionColors;
import '../widgets/quiet_button.dart';
import '../widgets/ui_kit.dart';
import 'nutrition_screen.dart' show mealName, showAddFoodSheet;
import 'split_screen.dart' show PickChip, showDayPickSheet;
import 'wellness_screen.dart' show hoursText;

String goodText(GoodThing g) => switch (g.kind) {
      GoodKind.record => t.evGoodRecord(g.n),
      GoodKind.back => t.evGoodBack(g.n),
      GoodKind.week => t.evGoodWeek(g.n),
      GoodKind.run => t.evGoodRun(fit.distanceLabelFor('outdoor-run', g.value)),
      GoodKind.workout => g.n > 0 ? t.evGoodSets(g.n) : t.evGoodMinutes(g.value.round()),
      GoodKind.steps => t.evGoodSteps(groupedInt(g.n)),
      GoodKind.protein => t.evGoodProtein,
      GoodKind.water => t.evGoodWater,
      GoodKind.slept => t.evGoodSlept(hoursText(g.value)),
      GoodKind.meals => t.evGoodMeals(g.n),
      GoodKind.free => t.evGoodFree,
      GoodKind.minute => t.evGoodMinute,
    };

class EveningScreen extends StatefulWidget {
  const EveningScreen({super.key});

  @override
  State<EveningScreen> createState() => _EveningScreenState();
}

class _EveningScreenState extends State<EveningScreen> {
  bool _kept = false;

  void _touched(VoidCallback act) {
    HapticFeedback.selectionClick();
    act();
    if (fit.eveningOpen) fit.closeEvening();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final today = todayDate();
    final mood = fit.moodOn(today);
    final workout = fit.eveningWorkout;
    final meal = fit.missingMeal(DateTime.now());
    final parts = <Widget>[
      _card(gc, t.evMood, [
        DayStrip(
          value: mood?.value,
          word: moodWord,
          onPick: (v) => _touched(() => fit.saveMood(v, tags: tagsForStep(mood?.tags ?? const [], v, sleep: false).kept)),
        ),
      ]),
      if (fit.eveningWater) _water(context, gc, today),
      if (meal != null)
        _line(gc, LookIcons.bowl, t.evMeal(mealName(meal)), t.evMealAdd, () {
          fit.setNutritionDay(today);
          showAddFoodSheet(context, meal);
        }),
      if (workout != null)
        _card(gc, t.evWorkout, [
          _StrainPick(value: workout.strain, onPick: (v) => _touched(() => fit.feelSession(workout, stars: false, value: v))),
        ]),
      _tomorrow(context, gc),
    ];
    const tone = GroundTone.track;
    return RiseScope(
      id: 'evening',
      child: Ground(
        tone: tone,
        pinned: t.evTitle,
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            GroundButton(
                tone: tone,
                label: MaterialLocalizations.of(context).backButtonTooltip,
                icon: PhosphorIconsBold.caretLeft,
                onTap: fit.popRoute),
            const SizedBox(width: 10),
            Expanded(child: Text(t.evTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text))),
          ]),
          const SizedBox(height: 14),
          MergeSemantics(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(t.evGoodLabel, style: AppTheme.f(15, weight: FontWeight.w600, color: tone.soft)),
              const SizedBox(height: 4),
              DisplayScale(
                child: FitTitle(goodText(fit.goodToday),
                    lines: 3, style: AppTheme.f(27, weight: FontWeight.w800, color: tone.text, height: 1.15)),
              ),
            ]),
          ),
          const SizedBox(height: 4),
        ]),
        bar: GoButton(
          label: t.evClose,
          onTap: () {
            fit.closeEvening();
            fit.popRoute();
          },
        ),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll([
          for (final p in parts) ...[p, const SizedBox(height: 12)],
          Text(t.evSkipLine,
              textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
          const SizedBox(height: 18),
          EveningReminderRow(),
        ])),
      ),
    );
  }

  Widget _card(GymColors gc, String title, List<Widget> children) => SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(14, 13, 14, 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3)),
          const SizedBox(height: 10),
          ...children,
        ]),
      );

  Widget _line(GymColors gc, LookIconData icon, String text, String action, VoidCallback onTap) => SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 8, 8).resolve(Directionality.of(context)),
        child: Row(children: [
          LookIcon(icon, size: 28),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.3))),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.42),
            child: QuietButton(label: action, height: 44, onTap: onTap),
          ),
        ]),
      );

  Widget _water(BuildContext context, GymColors gc, DateTime today) {
    final goal = fit.activeGoals;
    final ml = fit.waterOn(today);
    return _line(gc, LookIcons.bottle, t.evWaterOf(fit.waterLabel(ml), fit.waterLabel(goal.waterMl)),
        t.evWaterAdd(fit.waterLabel(goal.glassMl)), () {
      _touched(() {
        final sip = fit.addGlass(today);
        showNotchToast(context, t.waterAdded(fit.waterLabel(sip.ml)),
            icon: PhosphorIconsFill.drop, accent: gc.water, action: t.undo, onTap: () => fit.removeWaterSip(sip));
      });
    });
  }

  Widget _tomorrow(BuildContext context, GymColors gc) {
    final day = shiftDays(todayDate(), 1);
    final trains = fit.trainsOn(day) && fit.dayOffOn(day) == null;
    final title = trains ? planTitleOn(day) : '';
    final free = !trains && (fit.dayOffOn(day) != null || (fit.dayPickOn(day)?.isRest ?? false) || fit.restOn(day));
    final to = trains ? fit.nextFreeAfter(day) : null;
    void change(VoidCallback act, String said) {
      final undo = fit.planUndo();
      _touched(act);
      showNotchToast(context, said, icon: PhosphorIconsBold.check, accent: gc.sage, action: t.undo, onTap: undo);
    }

    return _card(gc, t.evTomorrow, [
      Text(trains ? (title.isEmpty ? t.calPlanned : title) : free ? t.evFreeDay : t.evNoPlan,
          style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.35)),
      const SizedBox(height: 12),
      Wrap(spacing: 8, runSpacing: 8, children: [
        if (trains || free)
          PickChip(label: t.evKeep, on: _kept, onTap: () => _touched(() => setState(() => _kept = !_kept)))
        else
          PickChip(label: t.evRestDay, on: false, onTap: () => change(() => fit.pickDay(day, SplitDay.rest), t.evIsFree)),
        if (trains) ...[
          PickChip(label: t.evRest, on: false, onTap: () => change(() => fit.pickDay(day, SplitDay.rest), t.evIsFree)),
          if (to != null)
            PickChip(
                label: t.evMoveTo(t.weekday(to.weekday)),
                on: false,
                onTap: () => change(() => fit.moveDay(day, to), t.rdMoved(t.weekday(to.weekday)))),
        ] else
          PickChip(label: t.evPlan, on: false, onTap: () => showDayPickSheet(context, date: day)),
      ]),
      const SizedBox(height: 4),
    ]);
  }
}

class _StrainPick extends StatelessWidget {
  const _StrainPick({required this.value, required this.onPick});

  final int? value;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (var i = 1; i <= 5; i++) ...[
          if (i > 1) const SizedBox(width: 8),
          Expanded(
            child: Semantics(
              button: true,
              selected: value == i,
              label: strainWord(i),
              child: Pressable(
                scale: 0.94,
                onTap: () => onPick(i),
                child: Container(
                  height: 48,
                  color: Colors.transparent,
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 12.0 + i * 7,
                    decoration: BoxDecoration(
                      color: value == i ? gc.ember : gc.bgRaised2,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ]),
      const SizedBox(height: 8),
      ExcludeSemantics(
        child: value == null
            ? Row(children: [
                Expanded(child: Text(strainWord(1), style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary))),
                Text(strainWord(5), style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ])
            : Text(strainWord(value!),
                textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w800, color: gc.text)),
      ),
    ]);
  }
}

class EveningReminderRow extends StatelessWidget {
  const EveningReminderRow({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final at = TimeOfDay(hour: fit.eveningMin ~/ 60, minute: fit.eveningMin % 60);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
        button: true,
        toggled: fit.eveningRemind,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => fit.setEveningRemind(!fit.eveningRemind),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.evRemind, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(t.evRemindHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ]),
              ),
              const SizedBox(width: 12),
              TinySwitch(on: fit.eveningRemind),
            ]),
          ),
        ),
      ),
      if (fit.eveningRemind)
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              final picked = await showTimePicker(context: context, initialTime: at);
              if (picked != null) fit.setEveningMin(picked.hour * 60 + picked.minute);
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(children: [
                Expanded(child: Text(t.bedRemAt, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary))),
                Text(at.format(context), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.accent)),
              ]),
            ),
          ),
        ),
    ]);
  }
}
