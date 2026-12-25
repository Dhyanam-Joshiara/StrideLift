import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/interval_plan.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/glass.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/route_view.dart' show routeClock;
import '../widgets/run_plan_parts.dart' show plannedRunDetail, plannedRunTitle;
import '../widgets/ui_kit.dart';
import 'station_live.dart' show stationSpoken;

String intervalName(IntervalPlan p) => switch (p.id) {
      IntervalPlan.guidedId => t.rpTodayPlan,
      'walkrun' => t.intWalkRun,
      'speed' => t.intSpeed,
      'long' => t.intLong,
      _ => t.intTempo,
    };

String intervalMeters(int m) => ltr(m >= 1000
    ? '${decimalText((m / 1000).toStringAsFixed(m % 1000 == 0 ? 0 : 1))} km'
    : '$m m');

String intervalWork(IntervalPlan p) => p.byDistance ? intervalMeters(p.workMeters) : routeClock(p.workSec);

String intervalSummary(IntervalPlan p) => t.intSummary(p.reps, intervalWork(p), routeClock(p.restSec));

String runStepName(RunStepKind k, {AppLocalizations? text, bool walks = false}) => switch (k) {
      RunStepKind.work when walks => (text ?? t).rpRun,
      RunStepKind.rest when walks => (text ?? t).rpWalk,
      RunStepKind.warmup => (text ?? t).intWarm,
      RunStepKind.work => (text ?? t).intWork,
      RunStepKind.rest => (text ?? t).intEasy,
      RunStepKind.cooldown => (text ?? t).intCool,
      RunStepKind.station => (text ?? t).rcStation,
    };

String runStepSpoken(IntervalGuide g, AppLocalizations text) {
  if (g.hasStations) return stationSpoken(g, text);
  final s = g.step;
  final own = text.localeName == 'en';
  if (s == null) return g.planned && own ? text.rpRunDoneSpoken : text.intDoneSpoken;
  final size = s.meters > 0
      ? (s.meters >= 1000 && s.meters % 1000 == 0 ? text.intKmSpoken(s.meters ~/ 1000) : text.intMetersSpoken(s.meters))
      : s.sec < 120
          ? text.intSecSpoken(s.sec)
          : text.intMinSpoken((s.sec / 60).round());
  if (own && g.walks) return text.rpSpokenStep(runStepName(s.kind, text: text, walks: true), size);
  return s.kind == RunStepKind.work
      ? text.intWorkSpoken(s.rep, g.reps, size)
      : '${runStepName(s.kind, text: text)}. $size.';
}

class IntervalBanner extends StatelessWidget {
  const IntervalBanner({super.key, required this.run});

  final RunTracker run;

  @override
  Widget build(BuildContext context) {
    final g = run.guide!;
    final s = g.step;
    final next = g.next;
    final sec = run.activeSec.toDouble();
    final hard = s?.kind == RunStepKind.work;
    final fg = hard ? kInk : Colors.white;
    final left = s == null
        ? ''
        : s.meters > 0
            ? intervalMeters((g.leftMeters(run.meters) / 10).ceil() * 10)
            : routeClock(g.leftSec(sec).ceil());
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: ColoredBox(
        color: hard ? kBib : kTrack,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 9, 6, 8),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text(
                      s == null
                          ? (g.planned ? t.rpRunDone : t.intDone)
                          : hard
                              ? (g.walks ? t.rpRunRep(s.rep, g.reps) : t.intRep(s.rep, g.reps))
                              : runStepName(s.kind, walks: g.walks),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(18, weight: FontWeight.w700, color: fg, height: 1.2)),
                  if (next != null)
                    Text(t.intNext(runStepName(next.kind, walks: g.walks)),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(14, weight: FontWeight.w600, color: hard ? kBibSoft : kTrackSoft, height: 1.2)),
                ]),
              ),
              if (s != null) ...[
                const SizedBox(width: 10),
                DisplayScale(
                  child: Builder(builder: (context) {
                    final scaler = MediaQuery.textScalerOf(context);
                    return SizedBox(
                      width: scaler.scale(104),
                      height: scaler.scale(36),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text(left,
                            style: AppTheme.d(32, weight: FontWeight.w800, color: fg)
                                .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                      ),
                    );
                  }),
                ),
                Semantics(
                  button: true,
                  label: t.intSkip,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: run.skipStep,
                    child: SizedBox(
                        width: 48, height: 48, child: Icon(PhosphorIconsFill.skipForward, size: 20, color: fg)),
                  ),
                ),
              ],
            ]),
          ),
          SizedBox(
            height: 5,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: g.progress(sec, run.meters),
                heightFactor: 1,
                child: ColoredBox(color: hard ? kInk : kBib),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

void showIntervalSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final today = fit.runToday;
          final following = fit.followsRunPlan;
          final plan = following ? null : fit.runPlan;
          void pick(IntervalPlan? p) {
            if (following) fit.followRunPlan(false);
            fit.setRunPlan(p);
          }

          Widget row(String label, String value, void Function(int dir) bump) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(children: [
                  Expanded(child: Text(label, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text))),
                  StepperControl(value: value, onDec: () => bump(-1), onInc: () => bump(1)),
                ]),
              );
          return Container(
            padding: sheetPad(sheet),
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.9),
            decoration: sheetDecoration(gc),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const SheetHandle(),
              const SizedBox(height: 20),
              SheetTitle(t.intTitle, subtitle: t.intHint),
              const SizedBox(height: 18),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    OptionGroup([
                      if (today?.guide != null)
                        OptionItem(plannedRunTitle(today!),
                            detail: plannedRunDetail(today), selected: following, onTap: () => fit.followRunPlan(true)),
                      OptionItem(t.intFree, selected: !following && plan == null, onTap: () => pick(null)),
                      for (final p in IntervalPlan.presets)
                        OptionItem(intervalName(p),
                            detail: intervalSummary(plan?.id == p.id ? plan! : p),
                            selected: plan?.id == p.id,
                            onTap: () => plan?.id == p.id ? null : pick(p)),
                    ]),
                    if (plan != null) ...[
                      const SizedBox(height: 12),
                      row(t.intReps, '${plan.reps}', (d) => fit.setRunPlan(plan.copyWith(reps: plan.reps + d))),
                      row(
                          t.intWork,
                          intervalWork(plan),
                          (d) => fit.setRunPlan(plan.copyWith(
                              work: plan.byDistance ? plan.workMeters + 100 * d : plan.workSec + (plan.workSec >= 300 ? 60 : 15) * d))),
                      row(t.intEasy, routeClock(plan.restSec),
                          (d) => fit.setRunPlan(plan.copyWith(restSec: plan.restSec + 15 * d))),
                      row(t.intWarm, routeClock(plan.warmSec),
                          (d) => fit.setRunPlan(plan.copyWith(warmSec: plan.warmSec + 60 * d))),
                      row(t.intCool, routeClock(plan.coolSec),
                          (d) => fit.setRunPlan(plan.copyWith(coolSec: plan.coolSec + 60 * d))),
                    ],
                  ]),
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
            ]),
          );
        },
      ),
    );
