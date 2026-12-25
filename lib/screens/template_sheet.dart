import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/program_templates.dart';
import '../l10n/l10n.dart';
import '../models/exercise.dart' show Exercise, exerciseName;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart' show showAppSheet;
import '../widgets/liquid_notch.dart';
import '../widgets/easy_plan_ask.dart';
import '../widgets/exercise_preview.dart' show showExercisePreview;
import '../widgets/ui_kit.dart';
import 'split_screen.dart' show confirmNewWeek;

String templateShape(ProgramTemplate template) {
  final workouts = fit.templateWorkouts(template);
  final days = workouts.fold(0, (n, w) => n + w.weekdays.length);
  return days == 0 ? t.planWorkouts(workouts.length) : t.planShape(workouts.length, days);
}

String _amount(Exercise ex, ProgramExercise e) {
  if (!e.hasPlan) {
    final open = fit.openingSet(ex.id);
    final timed = fit.isTimed(ex.id);
    final many = timed ? open?.sec ?? 0 : open?.reps ?? 0;
    if (many <= 0 || fit.modeOf(ex.id) == 'cardio') return t.setCount(e.sets);
    return timed ? '${e.sets} × $many s' : '${e.sets} × $many';
  }
  final each = e.sec != null
      ? '${e.sec} s'
      : (e.repsMax != null && e.repsMax != e.reps ? '${e.reps}-${e.repsMax}' : '${e.reps ?? e.repsMax}');
  return '${e.sets} × $each';
}

Future<void> _addPlan(BuildContext context, BuildContext look, ProgramTemplate template, VoidCallback onAdded) async {
  final easy = await askEasyPlan(look, template);
  if (easy == null || !look.mounted) return;
  bool? schedule;
  var replace = false;
  if ((fit.splitId.isNotEmpty || fit.routinesRunWeek) && template.days.any((d) => d.weekday != null)) {
    schedule = await confirmNewWeek(look);
    if (!look.mounted) return;
    replace = schedule;
  }
  final undo = fit.planUndo();
  final planned = fit.plannedWeekDays;
  if (replace) {
    fit.clearHandDates();
    fit.stopSplit();
    fit.stopRoutineWeek();
  }
  final made = fit.applyTemplate(template, schedule: schedule, easy: easy);
  Navigator.pop(look);
  onAdded();
  if (made == 0 || !context.mounted) return;
  if (planned != fit.plannedWeekDays) await askPlanGoal(context);
  if (!context.mounted) return;
  showNotchToast(context, t.templateAdded(made),
      subtitle: template.name,
      icon: PhosphorIconsFill.stack,
      accent: context.gc.sage,
      action: t.undo,
      duration: const Duration(seconds: 6),
      onTap: undo);
}

Future<void> showTemplateLook(BuildContext context, ProgramTemplate template, {required VoidCallback onAdded}) {
  final workouts = fit.templateWorkouts(template);
  final needs = fit.gearFor([for (final w in workouts) for (final m in w.moves) m.$1]).map(t.equipment);
  final left = fit.templateLeftOut(template).map(exerciseName);
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) {
      final gc = sheet.gc;
      return AppSheet(scroll: false, close: true, maxHeight: 0.92, bottom: 16, children: [
        SheetTitle(template.name, subtitle: t.templateBlurb(template.id)),
        const SizedBox(height: 14),
        Flexible(
          child: SheetScroll(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(templateShape(template), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 4),
              Text(needs.isEmpty ? t.planNeedsNothing : t.planNeeds(needs.join(', ')),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              if (left.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(t.planLeftOut(left.join(', ')),
                    style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ],
              const SizedBox(height: 4),
              Text(t.planRepsHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              for (final w in workouts) ...[
                const SizedBox(height: 16),
                Semantics(
                  header: true,
                  child: Text(
                    w.weekdays.isEmpty ? w.name : '${w.name} · ${w.weekdays.map(t.weekdayShort).join(', ')}',
                    style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text),
                  ),
                ),
                for (final (ex, entry) in w.moves)
                  Semantics(
                    button: true,
                    child: Pressable(
                      scale: 0.99,
                      onTap: () => showExercisePreview(sheet, ex),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 44),
                        child: Row(children: [
                          Expanded(
                            child: Text(exerciseName(ex),
                                style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.25)),
                          ),
                          const SizedBox(width: 10),
                          Text(_amount(ex, entry), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
                          const SizedBox(width: 6),
                          Icon(PhosphorIconsRegular.caretRight, size: 13, color: gc.textTertiary),
                        ]),
                      ),
                    ),
                  ),
              ],
            ]),
          ),
        ),
        const SizedBox(height: 12),
        PrimaryButton(label: t.planAdd, height: 52, onTap: () => _addPlan(context, sheet, template, onAdded)),
      ]);
    },
  );
}
