import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/run_screen.dart';
import '../screens/wellness_screen.dart' show hoursText;
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'route_view.dart' show routeClock;
import 'run_plan_parts.dart' show runCapText;
import 'split_names.dart';
import 'ui_kit.dart';

String coachReasonText(CoachReason r) => switch (r) {
      CoachReason.shortSleep => t.coachShortSleep,
      CoachReason.badNight => t.coachBadNight,
      CoachReason.goodSleep => t.coachGoodSleep,
      CoachReason.sleptFor => t.coachSleptFor(_slept()),
      CoachReason.sleptBroken => t.coachSleptBroken(_slept()),
      CoachReason.lowMood => t.coachLowMood,
      CoachReason.tiredMuscles => t.coachTiredMuscles,
      CoachReason.freshMuscles => t.coachFreshMuscles,
      CoachReason.longStreak => t.coachLongStreak(fit.trainingDaysInARow),
      CoachReason.bigLegs => t.coachBigLegs,
      CoachReason.runBuild => t.coachRunBuild,
      CoachReason.runLimit => t.coachRunLimit,
      CoachReason.runJump => runCapText() ?? t.rpJumped,
      CoachReason.hardWeek => t.coachHardWeek,
    };

String _slept() => hoursText(fit.sleepHoursOn(todayDate()) ?? 0);

class CoachCard extends StatelessWidget {
  const CoachCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final coach = fit.coach;
    if (coach == null) return const SizedBox.shrink();
    final routine = fit.todayRoutine;
    final split = fit.activeSplit;
    final focus = split != null
        ? splitDayTitle(split)
        : routine != null && routine.exerciseIds.isNotEmpty
        ? fit.routineTitle(routine)
        : fit.firstWorkoutDue
        ? t.heroFirst
        : fit.suggestedFocus.muscles.map(t.muscle).join(', ');
    final (title, body, icon, tint) = switch (coach.load) {
      CoachLoad.rest => (t.coachRest, t.coachRestBody, PhosphorIconsFill.bed, gc.info),
      CoachLoad.light => (t.coachLight, t.coachLightBody, PhosphorIconsFill.feather, gc.warn),
      CoachLoad.ready => (t.coachReady, (split?.isRest ?? fit.restingToday) ? t.coachReadyRest : t.coachReadyBody(focus), PhosphorIconsFill.lightning, gc.sage),
    };
    final reasons = coach.reasons.map(coachReasonText).join(' · ');
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
      child: Row(children: [
        Icon(icon, size: 22, color: tint),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 2),
            Text(reasons.isEmpty ? body : reasons,
                style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ]),
        ),
      ]),
    );
  }
}

class LiveRunCard extends StatelessWidget {
  const LiveRunCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: RunTracker.instance,
      builder: (context, _) {
        final run = RunTracker.instance;
        if (!run.active) return const SizedBox.shrink();
        final detail = '${run.phase == RunPhase.paused || run.autoPaused ? t.runPaused : t.runRecording} · ${runDistanceText(run.km, activity: run.activity)} · ${routeClock(run.activeSec)}';
        return Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: fit.goRun,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: SoftCard(
              borderColor: gc.accent,
              padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
              child: Row(children: [
                Icon(runActivityIcon(run.activity), size: 26, color: gc.accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(runActivityName(run.activity), style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 2),
                    Text(detail,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                  ]),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                  child: Icon(PhosphorIconsBold.arrowRight, size: 17, color: gc.onEmber),
                ),
              ]),
            )),
          ),
        );
      },
    );
  }
}
