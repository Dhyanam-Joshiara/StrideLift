import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/goal_date.dart' show GoalAnswer;
import '../models/progress_line.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../screens/share_sheet.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'goal_cards.dart';
import '../services/progress_reports.dart';
import 'look/ground.dart';
import 'look/look_kit.dart';
import 'look/line_track.dart' show LineKind;
import 'look/run_line_chart.dart';
import 'route_view.dart' show routeClock;
import 'run_after_cards.dart' show effortName;
import 'report_sheet.dart';
import 'ui_kit.dart';

String _km(double km, String id) {
  final miles = fit.isMiFor(id);
  final v = miles ? km / kKmPerMile : km;
  return ltr('${decimalText(v.toStringAsFixed(v >= 100 ? 0 : 1))} ${miles ? 'mi' : 'km'}');
}

double _calm(String id, double kg) {
  if (fit.unitsFor(id) == 'kg') return (kg * 2).round() / 2;
  return fit.toShownFor(id, kg) <= 0 ? kg : kg * fit.toShownFor(id, kg).round() / fit.toShownFor(id, kg);
}

String _liftText(LineSeries s, double v) =>
    s.reps ? t.repCount(v.round()) : ltr('${fit.weightValueFor(s.id, _calm(s.id, v))}\u00a0${fit.unitsFor(s.id)}');

String lineValue(LineSeries s, double v) => switch (s.what) {
      LineWhat.distance => ltr(routeClock(v.round())),
      LineWhat.week => _km(v, s.id),
      LineWhat.lift => _liftText(s, v),
      LineWhat.lifted => ltr(fit.volumeLabel(v)),
    };

String lineName(LineSeries s) => switch (s.what) {
      LineWhat.distance => effortName(s.meters),
      LineWhat.week => fit.isMiFor(s.id) ? t.pgWeekMi : t.pgWeek,
      LineWhat.lift => t.catalogName(s.id, fit.exerciseById(s.id)?.name ?? s.id),
      LineWhat.lifted => t.pgLifted,
    };

String lineCaption(LineSeries s) => switch (s.what) {
      LineWhat.distance => s.monthly ? t.pgCapDistance : t.pgCapDistanceWeek,
      LineWhat.week => t.pgCapWeek,
      LineWhat.lift when s.reps => s.monthly ? t.pgCapReps : t.pgCapRepsWeek,
      LineWhat.lift => s.monthly ? t.pgCapLift : t.pgCapLiftWeek,
      LineWhat.lifted => t.pgCapLifted,
    };

String _when(LineSeries s, int i) => s.monthly && !s.sums ? t.monthShort(s.ends[i].month) : t.shortDate(s.ends[i]);

String lineNewsText(LineNews n) {
  final s = n.series;
  switch (n.word) {
    case LineWord.better:
      final than = s!.monthly ? t.pgIn(t.monthInline(s.ends[n.at].month)) : t.pgAgo(daysBetween(s.ends[n.at], s.ends.last) ~/ 7);
      if (s.what == LineWhat.distance) return t.pgFaster(lineName(s), ltr(routeClock(n.gain.round())), than);
      return s.reps ? t.pgMoreReps(lineName(s), n.gain.round(), than) : t.pgStronger(lineName(s), _liftText(s, n.gain), than);
    case LineWord.most:
      return s!.what == LineWhat.week ? t.pgMost(_km(n.gain, s.id)) : t.pgLiftedMost(ltr(fit.volumeLabel(n.gain)));
    case LineWord.sum:
      return s!.what == LineWhat.lifted
          ? t.pgLiftedNews(ltr(fit.volumeLabel(n.gain)))
          : (s.id == 'outdoor-run' ? t.pgRan : t.pgMoved)(_km(n.gain, s.id));
    case LineWord.days:
      return t.pgDays(n.n);
    case LineWord.back:
      return t.pgBack(n.n);
    case LineWord.first:
      return t.pgFirst(n.n);
    case LineWord.food:
      return t.pgFood(n.n);
    case LineWord.none:
      return t.pgNone;
  }
}

class ProgressHead extends StatefulWidget {
  const ProgressHead({super.key});

  @override
  State<ProgressHead> createState() => _ProgressHeadState();
}

class _ProgressHeadState extends State<ProgressHead> {
  static const _tone = GroundTone.track;
  static String? _picked;

  static bool get _canReport =>
      fit.sessions.isNotEmpty ||
      fit.sleepLog.isNotEmpty ||
      fit.moods.isNotEmpty ||
      (ProgressReports.mayShowFood && fit.foodLog.isNotEmpty) ||
      (ProgressReports.mayShowWeight && fit.bodyweight.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final all = fit.progressSeries;
    LineSeries? named(String? key) => all.where((s) => s.key == key).firstOrNull;
    final mine = named(_picked);
    final news = fit.progressNews(mine ?? all.firstOrNull);
    final shown = mine ?? named(news.series?.key) ?? all.firstOrNull;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(
            child: Text(sentenceCase(t.progressTitle),
                style: AppTheme.f(18, weight: FontWeight.w700, color: _tone.text, height: 1.15))),
        if (fit.sessions.isNotEmpty) ...[
          GroundButton(
              tone: _tone,
              label: sentenceCase(t.historyTitle),
              icon: PhosphorIconsRegular.clockCounterClockwise,
              onTap: fit.goHistory),
          const SizedBox(width: 6),
        ],
        if (_canReport) ...[
          GroundButton(tone: _tone, label: t.reportTitle, icon: PhosphorIconsRegular.fileText, onTap: () => showReportSheet(context)),
          const SizedBox(width: 6),
        ],
        GroundButton(tone: _tone, label: t.share, icon: PhosphorIconsRegular.shareNetwork, onTap: () => showShareSheet(context)),
      ]),
      const SizedBox(height: 11),
      DisplayScale(
          child: FitTitle(lineNewsText(news),
              lines: 3, style: AppTheme.d(27, weight: FontWeight.w800, color: _tone.text, height: 1.12))),
      if (shown != null) ...[
        const SizedBox(height: 14),
        if (all.length > 1) _chips(context, all, shown),
        const SizedBox(height: 10),
        _chart(context, shown),
        _foot(context, shown),
      ],
      const SizedBox(height: 4),
    ]);
  }

  Widget _chips(BuildContext context, List<LineSeries> all, LineSeries shown) => SizedBox(
        height: MediaQuery.textScalerOf(context).scale(15) + 29,
        child: OverflowBox(
          maxWidth: MediaQuery.sizeOf(context).width,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: lookSide(context)),
            itemCount: all.length,
            separatorBuilder: (_, _) => const SizedBox(width: 6),
            itemBuilder: (context, i) {
              final s = all[i], on = s.key == shown.key;
              return Semantics(
                button: true,
                selected: on,
                child: Pressable(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _picked = s.key);
                  },
                  child: Container(
                    constraints: const BoxConstraints(minWidth: 44),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: on ? Colors.white : _tone.deep, borderRadius: BorderRadius.circular(24)),
                    child: Text(lineName(s), style: AppTheme.f(15, weight: FontWeight.w700, color: on ? kInk : _tone.text)),
                  ),
                ),
              );
            },
          ),
        ),
      );

  Widget _chart(BuildContext context, LineSeries s) {
    final known = [for (var i = 0; i < s.values.length; i++) if (s.values[i] != null) i];
    final last = known.last, first = known.first;
    final what = '${lineName(s)}. ${lineCaption(s)}';
    return RunLineChart(
      key: ValueKey(s.key),
      tone: _tone,
      labels: [for (var i = 0; i < s.ends.length; i++) _when(s, i)],
      lines: [
        ChartLine(
            values: s.values,
            write: (v) => lineValue(s, v),
            lowIsGood: s.lowIsGood,
            kind: s.what == LineWhat.lift || s.what == LineWhat.lifted ? LineKind.lift : LineKind.run),
      ],
      single: t.pgStart,
      said: known.length == 1
          ? t.pgSaidOne(what, lineValue(s, s.values[last]!), _when(s, last))
          : t.pgSaid(what, lineValue(s, s.values[first]!), _when(s, first), lineValue(s, s.values[last]!), _when(s, last)),
      goal: _goal(context, s),
      onOpen: s.sources.isEmpty
          ? null
          : (_, i) {
              final from = s.sources[i];
              if (from != null) fit.openWorkout(from);
            },
    );
  }

  ChartGoal? _goal(BuildContext context, LineSeries s) {
    final value = fit.goalOnLine(s);
    if (value == null) return null;
    final view = fit.goalViews.where((g) => s.what == LineWhat.distance ? g.run != null : g.id == s.id).firstOrNull;
    if (view == null || view.reached != null) return null;
    final a = view.resting ? null : view.answer;
    final detail = switch (a?.answer) {
      GoalAnswer.range => t.pgGoalWeeks(a!.low, a.high),
      GoalAnswer.open => t.pgGoalWeek(a!.low),
      GoalAnswer.close => t.pgGoalClose,
      _ => '',
    };
    return ChartGoal(value: value, title: t.pgGoal(lineValue(s, value)), detail: detail, onTap: () => showGoalsSheet(context));
  }

  Widget _foot(BuildContext context, LineSeries s) {
    final can = s.what == LineWhat.distance || s.what == LineWhat.lift;
    final set = can && fit.goalOnLine(s) == null && (s.what != LineWhat.distance || fit.runAim == null);
    return Row(children: [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(lineCaption(s), style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.25)),
        ),
      ),
      if (set) ...[
        const SizedBox(width: 8),
        LinkButton(t.pgGoalSet,
            size: 15,
            color: _tone.text,
            onTap: () => showGoalSheet(context, s.what == LineWhat.lift ? AimKind.lift : AimKind.run, id: s.what == LineWhat.lift ? s.id : '')),
      ],
    ]);
  }
}
