import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/run_screen.dart';
import '../screens/split_screen.dart' show splitDayTitle;
import '../screens/wellness_screen.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'route_view.dart' show routeClock;
import 'ui_kit.dart';

String coachReasonText(CoachReason r) => switch (r) {
      CoachReason.shortSleep => t.coachShortSleep,
      CoachReason.goodSleep => t.coachGoodSleep,
      CoachReason.lowMood => t.coachLowMood,
      CoachReason.tiredMuscles => t.coachTiredMuscles,
      CoachReason.freshMuscles => t.coachFreshMuscles,
      CoachReason.longStreak => t.coachLongStreak(fit.trainingDaysInARow),
      CoachReason.bigLegs => t.coachBigLegs,
      CoachReason.runBuild => t.coachRunBuild,
      CoachReason.runLimit => t.coachRunLimit,
      CoachReason.hardWeek => t.coachHardWeek,
    };

class CoachCard extends StatelessWidget {
  const CoachCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final coach = fit.coach;
    if (coach == null) return const SizedBox.shrink();
    final routine = fit.todayRoutine;
    final split = fit.dayPick ?? (routine == null ? fit.todaySplit : null);
    final focus = split != null
        ? splitDayTitle(split)
        : routine != null && routine.exerciseIds.isNotEmpty
        ? fit.routineTitle(routine)
        : fit.suggestedFocus.muscles.map(t.muscle).join(', ');
    final (title, body, icon, tint) = switch (coach.load) {
      CoachLoad.rest => (t.coachRest, t.coachRestBody, PhosphorIconsFill.bed, gc.info),
      CoachLoad.light => (t.coachLight, t.coachLightBody, PhosphorIconsFill.feather, gc.warn),
      CoachLoad.ready => (t.coachReady, split?.isRest ?? false ? t.coachReadyRest : t.coachReadyBody(focus), PhosphorIconsFill.lightning, gc.sage),
    };
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(icon, size: 20, color: tint),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text))),
        ]),
        const SizedBox(height: 6),
        Text(body, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
        if (coach.reasons.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final r in coach.reasons)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
                child: Text(coachReasonText(r), style: AppTheme.f(12, weight: FontWeight.w700, color: gc.text)),
              ),
          ]),
        ],
      ]),
    );
  }
}

class WellnessCard extends StatelessWidget {
  const WellnessCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = DateTime.now();
    final mood = fit.moodOn(now);
    final hours = fit.sleepHoursOn(now);
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Pressable(
          scale: 0.98,
          onTap: fit.goWellness,
          child: SizedBox(
            height: 48,
            child: Row(children: [
              Icon(PhosphorIconsRegular.moon, size: 19, color: gc.info),
              const SizedBox(width: 10),
              Expanded(
                child: Text(hours == null ? t.wellLogSleep : '${t.wellSleep} ${hoursText(hours)}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
              ),
              Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
            ]),
          ),
        ),
        MoodPicker(value: mood?.value, onPick: (v) => fit.saveMood(v)),
      ]),
    );
  }
}

class RunCard extends StatelessWidget {
  const RunCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: RunTracker.instance,
      builder: (context, _) {
        final run = RunTracker.instance;
        final week = fit.runWeek;
        final live = run.active;
        final title = live ? runActivityName(run.activity) : t.runTitle;
        final detail = live
            ? '${run.phase == RunPhase.paused ? t.runPaused : t.runRecording} · ${runDistanceText(run.km)} · ${routeClock(run.activeSec)}'
            : week == null || week.done <= 0
                ? t.runHomeStart
                : t.runHomeWeek(runDistanceText(week.done, digits: 1));
        return Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: fit.goRun,
            child: SoftCard(
              borderColor: live ? gc.accent : Colors.transparent,
              padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
              child: Row(children: [
                Icon(live ? runActivityIcon(run.activity) : PhosphorIconsRegular.personSimpleRun, size: 26, color: gc.accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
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
                  child: Icon(live ? PhosphorIconsBold.arrowRight : PhosphorIconsFill.play, size: 17, color: gc.onEmber),
                ),
              ]),
            ),
          ),
        );
      },
    );
  }
}
