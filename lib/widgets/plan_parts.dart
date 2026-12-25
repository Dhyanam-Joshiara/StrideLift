import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/energy_plan.dart';
import '../models/workout.dart';
import '../services/food_library.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'nutrition_art.dart';
import 'ui_kit.dart';

String planEnergy(num kcal) => ltr('${groupedInt(fit.energyOf(kcal))} ${fit.energyUnit}');

String planGoalName(PlanGoal g) => switch (g) {
      PlanGoal.lose => t.epGoalLose,
      PlanGoal.muscle => t.epGoalMuscle,
      PlanGoal.gain => t.epGoalGain,
      PlanGoal.recomp => t.epGoalRecomp,
      PlanGoal.healthy => t.epGoalHealthy,
    };

String planPaceName(PlanPace p) => switch (p) {
      PlanPace.gentle => t.epPaceGentle,
      PlanPace.steady => t.epPaceSteady,
      PlanPace.faster => t.epPaceFaster,
    };

String planKg(double kg) {
  final shown = fit.toDisplayWeight(kg.abs());
  return ltr('${fmt(fit.isLb ? (shown * 10).round() / 10 : (shown * 100).round() / 100)} ${fit.units}');
}

String planSignedKg(double kg) => '${kg < -0.004 ? '−' : kg > 0.004 ? '+' : ''}${planKg(kg)}';

String planWeekly(double kg) => kg == 0
    ? t.epWeeklySame
    : kg < 0
        ? t.epWeeklyLoss(planKg(kg))
        : t.epWeeklyGain(planKg(kg));

String? planReach(double? target, (int, int)? weeks) {
  if (target == null || weeks == null) return null;
  final kg = fit.weightLabel(target);
  final (soon, late) = weeks;
  String on(int n) {
    final day = shiftDays(todayDate(), n * 7);
    return late <= 40 ? t.shortDate(day) : t.monthYear(day);
  }

  if (soon >= EnergyInput.maxWeeks) return t.epReachLong(kg, 36);
  if (late >= EnergyInput.maxWeeks) return t.epReachOpen(kg, on(soon));
  final (a, b) = (on(soon), on(late));
  return t.epReach(kg, a, a == b ? on(late + 5) : b);
}

String planNoteText(PlanNote n, EnergyInput input) => switch (n) {
      PlanNote.minor => t.epNoteMinor,
      PlanNote.pregnant => input.safety.has(HealthFact.pregnant) ? t.epNotePregnant : '${t.epNotePregnant} ${t.epNoteFromCycle}',
      PlanNote.eating => t.epNoteEating,
      PlanNote.underweight => t.epNoteUnderweight,
      PlanNote.unsaid => t.epNoteUnsaid,
      PlanNote.diabetes => t.epNoteDiabetes,
      PlanNote.kidney => t.epNoteKidney,
      PlanNote.heart => t.epNoteHeart,
      PlanNote.pressure => t.epNotePressure,
      PlanNote.older => t.epNoteOlder,
      PlanNote.lowRoom => t.epNoteLowRoom,
      PlanNote.atFloor => t.epNoteAtFloor(planEnergy((input.floor / 10).ceil() * 10)),
      PlanNote.targetRaised => t.epNoteTargetRaised(fit.weightLabel(input.safeTarget ?? input.weightKg)),
      PlanNote.needsTraining => t.epNoteNeedsTraining,
      PlanNote.longRoad => t.epNoteLongRoad,
      PlanNote.recompSlow => t.epNoteRecompSlow,
    };

TextStyle planBody(GymColors gc, {double size = 13.5, Color? color}) =>
    AppTheme.f(size, weight: FontWeight.w500, color: color ?? gc.textSecondary, height: 1.45);

class PlanCard extends StatelessWidget {
  const PlanCard({super.key, required this.children, this.title});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SoftCard(
        borderColor: Colors.transparent,
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (title != null) ...[
            Text(title!, style: AppTheme.f(16, weight: FontWeight.w800, color: context.gc.text)),
            const SizedBox(height: 8),
          ],
          ...children,
        ]),
      );
}

class PlanNotes extends StatelessWidget {
  const PlanNotes(this.texts, {super.key});

  final List<String> texts;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return PlanCard(children: [
      for (final (i, text) in texts.indexed) ...[
        if (i > 0) const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(PhosphorIconsRegular.info, size: 18, color: gc.accent),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: planBody(gc, color: gc.text))),
        ]),
      ],
    ]);
  }
}

class PlanHabits extends StatelessWidget {
  const PlanHabits({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return PlanCard(title: t.epHabitsTitle, children: [
      Text(t.epHabitsBody, style: planBody(gc)),
      for (final (icon, text) in [
        (PhosphorIconsRegular.clock, t.epHabitMeals),
        (PhosphorIconsRegular.egg, t.epHabitProtein),
        (PhosphorIconsRegular.carrot, t.epHabitPlants),
        (PhosphorIconsRegular.personSimpleWalk, t.epHabitMove),
        (PhosphorIconsRegular.moon, t.epHabitSleep),
      ])
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Row(children: [
            Icon(icon, size: 20, color: gc.accent),
            const SizedBox(width: 14),
            Expanded(child: Text(text, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.35))),
          ]),
        ),
    ]);
  }
}

class PlanFoods extends StatefulWidget {
  const PlanFoods({super.key, required this.style, required this.goal, required this.kcal});

  final int kcal;

  final EatStyle style;
  final int goal;

  @override
  State<PlanFoods> createState() => _PlanFoodsState();
}

class _PlanFoodsState extends State<PlanFoods> {
  @override
  void initState() {
    super.initState();
    if (FoodLibrary.ready) return;
    FoodLibrary.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ideas = planFoods(widget.style, dayKcal: widget.kcal);
    if (ideas.isEmpty) return const SizedBox.shrink();
    return PlanCard(title: t.epFoodsTitle, children: [
      Text(t.epFoodsPick(widget.goal), style: planBody(gc)),
      for (final f in ideas)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Row(children: [
            Image.asset(f.food.asset,
                width: 40,
                height: 40,
                cacheWidth: 120,
                excludeFromSemantics: true,
                errorBuilder: (_, _, _) => const SizedBox(width: 40, height: 40)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(f.food.nameFor(appLanguage), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                Text(
                    fit.showEnergy
                        ? t.epFoodLine(fit.amountLabel(f.grams, f.food.liquid), planEnergy(f.kcal))
                        : fit.amountLabel(f.grams, f.food.liquid),
                    style: planBody(gc, size: 12)),
              ]),
            ),
            const SizedBox(width: 8),
            Text('${f.protein.round()} g', style: AppTheme.f(15, weight: FontWeight.w800, color: gc.protein)),
          ]),
        ),
      const SizedBox(height: 12),
      Text([t.epFoodsAbout, if (widget.style == EatStyle.jain) t.epFoodsJain].join(' '), style: planBody(gc, size: 12)),
    ]);
  }
}

typedef PlanFood = ({LibraryFood food, double grams, double protein, double kcal});

List<PlanFood> planFoods(EatStyle style, {int dayKcal = 0}) => [
      for (final (slug, usual, styles) in kProteinIdeas)
        if (styles.contains(style))
          if (FoodLibrary.byId('a:$slug') case final food?)
            if (_modest(usual, food.per100.kcal, dayKcal) case final grams)
              (food: food, grams: grams, protein: food.per100.protein * grams / 100, kcal: food.per100.kcal * grams / 100),
    ];

double _modest(double grams, double per100, int dayKcal) {
  final room = dayKcal / 6;
  if (dayKcal <= 0 || per100 <= 0 || per100 * grams / 100 <= room) return grams;
  return math.max(10, (room / per100 * 20).floorToDouble() * 5);
}

String eatStyleName(EatStyle s) => switch (s) {
      EatStyle.anything => t.epStyleAnything,
      EatStyle.vegetarian => t.epStyleVegetarian,
      EatStyle.eggs => t.epStyleEggs,
      EatStyle.vegan => t.epStyleVegan,
      EatStyle.jain => t.epStyleJain,
    };

class PlanTrend extends StatelessWidget {
  const PlanTrend({super.key, required this.plan, required this.entries});

  final FoodPlan plan;
  final List<BodyweightEntry> entries;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = DateTime.now();
    final end = [now, plan.from.add(const Duration(days: 28))].reduce((a, b) => a.isAfter(b) ? a : b);
    final latest = entries.isEmpty ? plan.startKg : entries.last.kg;
    Widget key(Color color, String text) => Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 14, height: 3, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 7),
          Flexible(child: Text(text, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.text))),
        ]);
    final small = AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(spacing: 18, runSpacing: 6, children: [
        key(gc.accent, '${t.epActual} ${fit.weightLabel(latest)}'),
        key(gc.textTertiary, '${t.epExpected} ${fit.weightLabel(plan.expectedOn(now))}'),
      ]),
      const SizedBox(height: 14),
      SizedBox(
        height: 130,
        child: Semantics(
          label: '${t.epActual} ${fit.weightLabel(latest)}, ${t.epExpected} ${fit.weightLabel(plan.expectedOn(now))}',
          child: CustomPaint(
            painter: _TrendPainter(
              days: end.difference(plan.from).inMinutes / 1440,
              expected: [plan.startKg, plan.expectedOn(end)],
              actual: [
                for (final e in entries) (math.max(0, e.date.difference(plan.from).inMinutes / 1440), e.kg),
              ],
              line: gc.accent,
              faint: gc.textTertiary,
              grid: gc.border,
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(t.shortDate(plan.from), style: small),
        Text(t.shortDate(end), style: small),
      ]),
    ]);
  }
}

class _TrendPainter extends CustomPainter {
  _TrendPainter({
    required this.days,
    required this.expected,
    required this.actual,
    required this.line,
    required this.faint,
    required this.grid,
  });

  final double days;
  final List<double> expected;
  final List<(double, double)> actual;
  final Color line;
  final Color faint;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    final all = [...expected, for (final a in actual) a.$2];
    var low = all.reduce(math.min), high = all.reduce(math.max);
    final pad = math.max(0.5, (high - low) * 0.2);
    low -= pad;
    high += pad;
    Offset at(double day, double kg) =>
        Offset(4 + (size.width - 8) * (day / days).clamp(0.0, 1.0), size.height * (1 - (kg - low) / (high - low)));
    final rule = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final y in [0.0, 0.5, 1.0]) {
      canvas.drawLine(Offset(0, size.height * y), Offset(size.width, size.height * y), rule);
    }
    final from = at(0, expected.first), to = at(days, expected.last);
    final dash = Paint()
      ..color = faint
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final length = (to - from).distance;
    for (var d = 0.0; d < length; d += 11) {
      canvas.drawLine(Offset.lerp(from, to, d / length)!, Offset.lerp(from, to, math.min(1, (d + 5) / length))!, dash);
    }
    if (actual.isEmpty) return;
    final path = Path();
    for (final (i, a) in actual.indexed) {
      final p = at(a.$1, a.$2);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
        path,
        Paint()
          ..color = line
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round);
    canvas.drawCircle(at(actual.last.$1, actual.last.$2), 4.5, Paint()..color = line);
  }

  @override
  bool shouldRepaint(_TrendPainter o) =>
      o.days != days || o.line != line || o.faint != faint || o.actual.length != actual.length || '${o.expected}${o.actual}' != '$expected$actual';
}
