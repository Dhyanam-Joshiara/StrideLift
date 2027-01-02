import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/awards.dart';
import '../l10n/l10n.dart';
import '../models/progress_report.dart';
import '../screens/recap_screen.dart' show openRecap;
import '../services/file_share.dart';
import '../services/progress_reports.dart';
import '../screens/social/social_feed.dart' show showPostSheet;
import '../services/social/post_photo.dart';
import '../services/share_apps.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart' show showAppSheet;
import 'liquid_notch.dart';
import 'nutrition_art.dart' show ValueLineChart;
import 'run_after_cards.dart' show paceText;
import 'share_app_row.dart';
import 'share_cards.dart';
import 'track_lanes.dart';
import 'ui_kit.dart';
import 'week_sheet.dart';

String reportName(ProgressPeriod p) => switch (p.kind) {
      ProgressKind.weekly => t.repWeekOf(t.shortDate(p.from)),
      ProgressKind.monthly => t.repMonthName(t.monthName(p.from.month), '${p.from.year}'),
      ProgressKind.milestone => p.months < 12 || p.months % 12 != 0 ? t.repMonthsName(p.months) : t.repYearsName(p.months ~/ 12),
    };

String reportDates(ProgressPeriod p) => p.from.year == p.last.year
    ? '${t.shortDate(p.from)} - ${t.shortDateYear(p.last)}'
    : '${t.shortDateYear(p.from)} - ${t.shortDateYear(p.last)}';

String _liftName(String id) {
  final ex = fit.exerciseById(id);
  if (ex != null) return t.catalogName(ex.id, ex.name);
  for (final s in fit.sessions.reversed) {
    for (final e in s.exercises) {
      if (e.id == id) return e.name;
    }
  }
  return id;
}

Future<void> openProgressReport(BuildContext context, ProgressPeriod p) {
  if (p.kind == ProgressKind.weekly) {
    final report = ProgressReports.instance.build(p);
    return showWeekSheet(context, from: p.from, onShare: () => showReportShare(context, report));
  }
  final report = ProgressReports.instance.build(p);
  if (p.months >= 6) {
    return Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ReportStory(report)));
  }
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(close: true, children: [
      SheetTitle(reportName(p), subtitle: reportDates(p)),
      const SizedBox(height: 16),
      ...reportSections(sheet, report),
      const SizedBox(height: 18),
      PrimaryButton(label: t.repShare, onTap: () => showReportShare(sheet, report)),
      if (p.kind == ProgressKind.monthly && p.from == fit.recapMonth) ...[
        const SizedBox(height: 10),
        GhostButton(
            label: t.repStory,
            icon: PhosphorIconsRegular.playCircle,
            onTap: () {
              final host = Navigator.of(sheet).context;
              Navigator.of(sheet).pop();
              openRecap(host);
            }),
      ],
    ]),
  );
}

Widget _row(GymColors gc, String label, String value, [String? note]) => MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            flex: 2,
            child: Text(label, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
              Text(value, textAlign: TextAlign.end, style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)),
              if (note != null)
                Text(note,
                    textAlign: TextAlign.end,
                    style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ]),
          ),
        ]),
      ),
    );

Widget _head(GymColors gc, String text, [String? note]) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Semantics(header: true, child: Text(text, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text))),
        if (note != null) Text(note, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ]),
    );

Widget _words(GymColors gc, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text(text, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.text, height: 1.45)),
    );

String _monthDiff(ProgressReport r) {
  final month = t.monthName(DateTime(r.period.from.year, r.period.from.month - 1).month);
  final d = r.workouts - r.workoutsBefore!;
  return d == 0 ? t.repSameAsMonth(month) : (d > 0 ? t.repMoreThanMonth(d, month) : t.repFewerThanMonth(-d, month));
}

String? _timeDiff(ProgressReport r) {
  final before = r.secondsBefore;
  if (before == null || before < 60) return null;
  final month = t.monthName(DateTime(r.period.from.year, r.period.from.month - 1).month);
  final d = r.seconds ~/ 60 - before ~/ 60;
  if (d == 0) return t.repSameAsMonth(month);
  final time = weekTime(d.abs() * 60);
  return d > 0 ? t.repTimeMore(time, month) : t.repTimeLess(time, month);
}

String _range(String a, String b) => t.repFromTo(a, b);

List<(DateTime, double)> _fewer(List<(DateTime, double)> weights) => [
      for (var i = 0; i < math.min(weights.length, 20); i++)
        weights[weights.length <= 20 ? i : (i * (weights.length - 1) / 19).round()],
    ];

List<Widget> _totals(BuildContext context, ProgressReport r, {bool headline = false}) {
  final gc = context.gc;
  final month = r.period.kind == ProgressKind.monthly;
  final ran = headline && _ranOnly(r);
  return [
    if (r.workouts > 0 && !headline) _row(gc, t.repWorkouts, '${r.workouts}', r.workoutsBefore == null ? null : _monthDiff(r)),
    if (r.seconds >= 60 && !headline) _row(gc, t.repTime, weekTime(r.seconds), _timeDiff(r)),
    if (!month && r.activeDays > 0) _row(gc, t.repActiveDays, '${r.activeDays}'),
    if (r.runs > 0 && !ran) _row(gc, t.repRuns, r.runKm > 0 ? '${r.runs} · ${fit.distanceLabel(r.runKm)}' : '${r.runs}'),
    if (r.weeksInARow >= 2) _row(gc, t.repInARow, '${r.weeksInARow}', r.passed > 0 ? t.repPassUsed(r.passed) : null),
  ];
}

List<Widget> _calm(BuildContext context, ProgressReport r) {
  if (!r.quieter && !r.calmer) return const [];
  final pace = r.pace;
  final good = r.best != null || r.lifts.isNotEmpty || (pace != null && pace.now < pace.then);
  return [
    _words(context.gc, !r.quieter || good ? t.repCalm : (r.period.kind == ProgressKind.monthly ? t.repQuieterMonth : t.repQuieter)),
  ];
}

List<Widget> _perTime(BuildContext context, ProgressReport r, double chart) => [
      if (r.buckets.any((n) => n > 0)) ...[
        _head(context.gc, r.period.months > 3 ? t.repPerMonth : t.repPerWeek),
        CountBars(
          height: chart,
          values: r.buckets,
          openLast: r.lastBarOpen,
          labels: [
            for (final d in r.bucketStarts)
              r.period.months > 3 ? t.repMonthName(t.monthName(d.month), '${d.year}') : t.shortDate(d),
          ],
        ),
      ],
    ];

List<Widget> _lifts(BuildContext context, ProgressReport r) => [
      if (r.lifts.isNotEmpty) ...[
        _head(context.gc, t.repThenNow, t.repThenNowNote(kWindowDays)),
        for (final l in r.lifts)
          ThenNow(
            name: _liftName(l.id),
            change: '+${fit.weightLabel(l.now - l.then)}',
            then: (fit.weightLabel(l.then), l.then),
            now: (fit.weightLabel(l.now), l.now),
          ),
        Text(t.repLiftNote, style: AppTheme.f(11.5, weight: FontWeight.w500, color: context.gc.textTertiary)),
      ],
    ];

List<Widget> _pace(BuildContext context, ProgressReport r) {
  final pace = r.pace;
  if (pace == null) return const [];
  final diff = pace.then - pace.now;
  return [
    if (r.lifts.isEmpty) _head(context.gc, t.repThenNow, t.repThenNowNote(kWindowDays)),
    ThenNow(
      name: t.repPace,
      change: diff.abs() < 1 ? t.repNoChange : (diff > 0 ? t.repFaster(paceText(diff)) : t.repSlower(paceText(-diff))),
      then: (paceText(pace.then), 1 / pace.then),
      now: (paceText(pace.now), 1 / pace.now),
    ),
  ];
}

List<Widget> _weightLine(BuildContext context, ProgressReport r, double chart) {
  final gc = context.gc;
  final weights = r.weights;
  if (weights.length < 3) return const [];
  final line = _fewer(weights);
  final span = _range(fit.weightLabel(weights.first.$2), fit.weightLabel(weights.last.$2));
  return [
    _head(gc, t.repWeightLine, span),
    Semantics(
      label: '${t.repWeightLine}, $span',
      child: ExcludeSemantics(
        child: ValueLineChart(
          values: [for (final w in line) fit.toDisplayWeight(w.$2)],
          labels: [
            for (var i = 0; i < line.length; i++) i == 0 || i == line.length - 1 ? t.shortDate(line[i].$1) : '',
          ],
          tags: [for (var i = 0; i < line.length; i++) i == 0 || i == line.length - 1 ? null : ''],
          format: (v) => fmt((v * 10).round() / 10),
          color: gc.accent,
          fromZero: false,
          height: chart,
        ),
      ),
    ),
  ];
}

List<Widget> _balance(BuildContext context, ProgressReport r) => [
      if (r.muscles.isNotEmpty) ...[
        _head(context.gc, t.repBalance),
        for (final m in r.muscles.take(8)) _muscleBar(context.gc, t.muscle(m.$1), m.$2, r.muscles.first.$2),
      ],
    ];

List<Widget> _daily(BuildContext context, ProgressReport r) {
  final gc = context.gc;
  final medals = [for (final m in r.medals) if (AwardId.values.asNameMap()[m] case final id?) awardName(id)];
  return [
    if (medals.isNotEmpty || r.foodDays > 0 || r.sleep != null) _head(gc, t.repDaily),
    if (medals.isNotEmpty) _row(gc, t.repMedals, '${medals.length}', medals.take(3).join(', ')),
    if (r.foodDays > 0) _row(gc, t.repFoodDays, '${r.foodDays}'),
    if (r.sleep case final h?) _row(gc, t.repSleep, weekTime((h * 60).round() * 60)),
    if (r.sleepHabit case final s?) ...[_head(gc, t.repHabit), _words(gc, t.repHabitSleep(s.rested, s.short))],
  ];
}

List<Widget> _next(BuildContext context, ProgressReport r) => [
      if (r.next case final step?) ...[
        _head(context.gc, t.repNext),
        _words(
            context.gc,
            switch (step) {
              NextStep.keepGoing => t.repNextKeep(r.workouts),
              NextStep.twoWorkouts => t.repNextTwo,
              NextStep.addMuscle => t.repNextMuscle(t.muscle(r.nextMuscle!)),
              NextStep.tryWorkout => t.repNextTry,
            }),
      ],
    ];

List<Widget> reportSections(BuildContext context, ProgressReport r) {
  final gc = context.gc;
  if (r.period.kind == ProgressKind.monthly) {
    final weights = r.weights;
    final names = [for (final m in r.muscles.take(3)) t.muscle(m.$1)];
    return [
      ..._totals(context, r),
      if (r.best case final b?)
        _row(gc, t.repBest, _liftName(b.id), _range(fit.weightLabel(b.then), fit.weightLabel(b.now))),
      if (names.isNotEmpty) _row(gc, t.repMuscles, names.join(', ')),
      if (weights.length >= 2)
        _row(gc, t.repWeight, _range(fit.weightLabel(weights.first.$2), fit.weightLabel(weights.last.$2))),
      if (r.sleep case final h?) _row(gc, t.repSleep, weekTime((h * 60).round() * 60)),
      if (r.foodDays > 0 && r.workouts == 0) _row(gc, t.repFoodDays, '${r.foodDays}'),
      ..._perTime(context, r, 112),
      ..._calm(context, r),
    ];
  }
  return [
    ..._totals(context, r),
    ..._perTime(context, r, 112),
    ..._lifts(context, r),
    ..._pace(context, r),
    ..._weightLine(context, r, 140),
    ..._balance(context, r),
    ..._daily(context, r),
    ..._calm(context, r),
    ..._next(context, r),
  ];
}

bool _ranOnly(ProgressReport r) => r.runKm > 0 && r.runs == r.workouts;

class ReportHeadline extends StatelessWidget {
  const ReportHeadline(this.report, {super.key, this.height = 180});

  final ProgressReport report;
  final double height;

  @override
  Widget build(BuildContext context) {
    final r = report;
    final hours = r.seconds ~/ 3600;
    final time = hours >= 1 ? t.repHeroHours(hours) : (r.seconds >= 60 ? weekTime(r.seconds) : null);
    final (big, word, under) = _ranOnly(r)
        ? (
            fit.distanceLabel(r.runKm),
            t.repHeroRan,
            [t.repHeroRuns(r.runs), if (r.seconds >= 60) weekTime(r.seconds)].join(', ')
          )
        : r.workouts > 0
            ? ('${r.workouts}', t.repHeroWorkouts(r.workouts), time)
            : r.foodDays > 0
                ? ('${r.foodDays}', t.repHeroFood(r.foodDays), null)
                : ('${r.period.months}', t.repHeroMonths(r.period.months), null);
    return MergeSemantics(
      child: TrackCard(
        progress: 1,
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: math.max(0, height - 38), minWidth: double.infinity),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(big,
                  maxLines: 1,
                  style: AppTheme.f(76, weight: FontWeight.w900, color: Colors.white, letterSpacing: -3, height: 1.05)),
            ),
            Text(word, style: AppTheme.f(22, weight: FontWeight.w800, color: Colors.white, height: 1.2)),
            if (under != null) ...[
              const SizedBox(height: 8),
              Text(under, style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.35)),
            ],
          ]),
        ),
      ),
    );
  }
}

List<Widget> storyBlocks(BuildContext context, ProgressReport r, double room) {
  final chart = (room * 0.36).clamp(130.0, 250.0);
  Widget card(List<Widget> children) => SoftCard(
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      );
  return [
    ReportHeadline(r, height: (room * 0.34).clamp(150.0, 240.0)),
    for (final part in [
      _totals(context, r, headline: true),
      _perTime(context, r, chart),
      _lifts(context, r),
      _pace(context, r),
      _weightLine(context, r, chart),
      _balance(context, r),
      _daily(context, r),
      [..._calm(context, r), ..._next(context, r)],
    ])
      if (part.isNotEmpty) card(part),
  ];
}

class ThenNow extends StatelessWidget {
  const ThenNow({super.key, required this.name, required this.change, required this.then, required this.now});

  final String name;
  final String change;
  final (String, double) then;
  final (String, double) now;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final most = math.max(then.$2, now.$2);
    Widget bar(String when, (String, double) value, Color color) => Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(children: [
            SizedBox(
              width: MediaQuery.textScalerOf(context).scale(38),
              child: Text(when, style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textSecondary)),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: most <= 0 ? 0 : value.$2 / most,
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: const BorderRadius.horizontal(right: Radius.circular(4)),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: MediaQuery.textScalerOf(context).scale(74),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerEnd,
                child: Text(value.$1, style: AppTheme.f(13, weight: FontWeight.w800, color: gc.text)),
              ),
            ),
          ]),
        );
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.end, spacing: 8, children: [
            Text(name, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text)),
            Text(change, style: AppTheme.f(19, weight: FontWeight.w900, color: gc.text)),
          ]),
          bar(t.repThen, then, gc.textTertiary),
          bar(t.repNow, now, gc.accent),
        ]),
      ),
    );
  }
}

Widget _muscleBar(GymColors gc, String name, int sets, int most) => MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(
              flex: 3,
              child: Text(name, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary))),
          const SizedBox(width: 8),
          Expanded(
            flex: 5,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: most == 0 ? 0 : sets / most,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: gc.accent,
                    borderRadius: const BorderRadiusDirectional.horizontal(end: Radius.circular(4))
                        .resolve(TextDirection.ltr),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
              width: 40,
              child: Text('$sets',
                  textAlign: TextAlign.end, style: AppTheme.f(12.5, weight: FontWeight.w800, color: gc.text))),
        ]),
      ),
    );

class CountBars extends StatelessWidget {
  const CountBars({super.key, required this.values, required this.labels, this.height = 112, this.openLast = false});

  final bool openLast;

  final double height;

  final List<int> values;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final most = values.fold(1, math.max);
    final small = AppTheme.f(11, weight: FontWeight.w600, color: gc.textTertiary);
    final names = [for (final (i, l) in labels.indexed) openLast && i == labels.length - 1 ? t.repNotFull(l) : l];
    return Semantics(
      label: [for (var i = 0; i < values.length; i++) '${names[i]}: ${values[i]}'].join(', '),
      child: ExcludeSemantics(
        child: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Column(children: [
            SizedBox(
              height: height,
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                for (var i = 0; i < values.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 1),
                      child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                        if (values[i] > 0 && (i == values.indexOf(most) || i == values.length - 1))
                          FittedBox(fit: BoxFit.scaleDown, child: Text('${values[i]}', style: small.copyWith(color: gc.text))),
                        const SizedBox(height: 2),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 22),
                          child: Container(
                            height: 2 + (height - 32) * values[i] / most,
                            decoration: BoxDecoration(
                              color: values[i] == 0
                                  ? gc.bgRaised2
                                  : (openLast && i == values.length - 1 ? gc.accent.withValues(alpha: 0.3) : gc.accent),
                              border: openLast && i == values.length - 1 && values[i] > 0 ? Border.all(color: gc.accent) : null,
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                            ),
                          ),
                        ),
                      ]),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: 6),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Flexible(child: Text(names.first, style: small)),
              const SizedBox(width: 8),
              if (labels.length > 1) Flexible(child: Text(names.last, style: small, textAlign: TextAlign.end)),
            ]),
          ]),
        ),
      ),
    );
  }
}

class ReportStory extends StatefulWidget {
  const ReportStory(this.report, {super.key});

  final ProgressReport report;

  @override
  State<ReportStory> createState() => _ReportStoryState();
}

class _ReportStoryState extends State<ReportStory> {
  final _pages = PageController();
  final List<GlobalKey> _keys = [];
  List<double> _heights = const [];
  int _at = 0;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _measure() {
    if (!mounted) return;
    final found = <double>[];
    for (final key in _keys) {
      final box = key.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.hasSize) return;
      found.add(box.size.height);
    }
    if (found.length == _heights.length &&
        [for (var i = 0; i < found.length; i++) (found[i] - _heights[i]).abs()].every((d) => d < 0.5)) {
      return;
    }
    setState(() => _heights = found);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final r = widget.report;
    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Row(children: [
              RoundAction(
                size: 44,
                label: MaterialLocalizations.of(context).closeButtonLabel,
                onTap: () => Navigator.of(context).pop(),
                child: Icon(PhosphorIconsBold.x, size: 17, color: gc.textSecondary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Semantics(
                    header: true,
                    child: Text(reportName(r.period),
                        style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text, height: 1.2)),
                  ),
                  Text(reportDates(r.period),
                      style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
              ),
            ]),
          ),
          Expanded(child: LayoutBuilder(builder: _story)),
        ]),
      ),
    );
  }

  Widget _story(BuildContext context, BoxConstraints box) {
    final gc = context.gc;
    final r = widget.report;
    const foot = 92.0;
    final room = math.max(100.0, box.maxHeight - foot - 24);
    final blocks = storyBlocks(context, r, room);
    while (_keys.length < blocks.length) {
      _keys.add(GlobalKey());
    }
    _keys.length = blocks.length;
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
    final pages = _heights.length == blocks.length ? packPages(_heights, room) : const <List<int>>[];
    final at = math.min(_at, math.max(0, pages.length - 1));
    final last = at >= pages.length - 1;
    return Stack(children: [
      Positioned(
        left: 20,
        right: 20,
        top: 0,
        child: Offstage(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var i = 0; i < blocks.length; i++) KeyedSubtree(key: _keys[i], child: blocks[i]),
          ]),
        ),
      ),
      if (pages.isNotEmpty)
        Positioned.fill(
          child: Column(children: [
            Expanded(
              child: PageView(
                controller: _pages,
                onPageChanged: (i) => setState(() => _at = i),
                children: [
                  for (final page in pages)
                    SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: room),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (final (n, i) in page.indexed)
                              Padding(padding: EdgeInsets.only(top: n == 0 ? 0 : 12), child: blocks[i]),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(
              height: 12,
              child: Semantics(
                label: t.repPage(at + 1, pages.length),
                liveRegion: true,
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  if (pages.length > 1)
                    for (var i = 0; i < pages.length; i++)
                      Container(
                        width: i == at ? 18 : 6,
                        height: 6,
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                            color: i == at ? gc.text : gc.bgRaised2, borderRadius: BorderRadius.circular(3)),
                      ),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
              child: PrimaryButton(
                label: last ? t.repShare : t.repNextPage,
                height: 56,
                onTap: () {
                  if (last) {
                    showReportShare(context, r);
                  } else if (MediaQuery.disableAnimationsOf(context)) {
                    _pages.jumpToPage(at + 1);
                  } else {
                    _pages.nextPage(duration: const Duration(milliseconds: 280), curve: Curves.easeOutCubic);
                  }
                },
              ),
            ),
          ]),
        ),
    ]);
  }
}

class ReportShareCard extends StatelessWidget {
  const ReportShareCard({super.key, required this.report, required this.gc});

  final ProgressReport report;
  final GymColors gc;

  @override
  Widget build(BuildContext context) {
    final r = report;
    final p = r.period;
    final gain = r.best ?? r.lifts.firstOrNull;
    final rows = <(String, String)>[
      if (r.seconds >= 60) (t.repTime, weekTime(r.seconds)),
      if (r.runKm > 0) (t.repRuns, fit.distanceLabel(r.runKm)),
      if (r.weeksInARow >= 2) (t.repInARow, '${r.weeksInARow}'),
      if (r.muscles.isNotEmpty) (t.repMuscles, r.muscles.take(2).map((m) => t.muscle(m.$1)).join(', ')),
      if (r.workouts == 0 && r.foodDays > 0) (t.repFoodDays, '${r.foodDays}'),
    ];
    return ShareCard(
      kind: ShareKind.streak,
      gc: gc,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SizedBox(height: 22),
        Text(reportName(p),
            maxLines: 2,
            style: AppTheme.f(24, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.6, height: 1.15)),
        const SizedBox(height: 2),
        Text(reportDates(p), style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
        const Spacer(),
        if (r.workouts > 0) ...[
          Text('${r.workouts}',
              style: AppTheme.f(64, weight: FontWeight.w800, color: gc.accent, letterSpacing: -3, height: 1)),
          Text(t.repWorkouts, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.textSecondary)),
          const Spacer(),
        ],
        for (final row in rows.take(gain == null ? 3 : 2)) _row(gc, row.$1, row.$2),
        if (gain != null) _row(gc, _liftName(gain.id), _range(fit.weightLabel(gain.then), fit.weightLabel(gain.now))),
        const SizedBox(height: 12),
      ]),
    );
  }
}

Future<void> showReportShare(BuildContext context, ProgressReport report) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ShareReport(report),
    );

class _ShareReport extends StatefulWidget {
  const _ShareReport(this.report);

  final ProgressReport report;

  @override
  State<_ShareReport> createState() => _ShareReportState();
}

class _ShareReportState extends State<_ShareReport> {
  final _card = GlobalKey();
  bool _busy = false;

  Future<void> _toFeed() => _share(null, true);

  Future<void> _share([ShareApp? app, bool feed = false]) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final boundary = _card.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (data == null || !mounted) return;
      const name = 'stridelift-report.png';
      if (feed) {
        final photo = await shrinkPhoto(data.buffer.asUint8List());
        if (photo == null) throw StateError('shrink');
        if (mounted) await showPostSheet(context, photo: photo);
      } else if (app == null) {
        await shareFile(name, data.buffer.asUint8List(), mime: 'image/png', subject: 'StrideLift');
      } else {
        await shareToApp(app, await shareTempFile(name, await onShareBackdrop(data.buffer.asUint8List())));
      }
    } catch (_) {
      if (mounted) {
        showNotchToast(context, t.shareFailed, icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => AppSheet(close: true, children: [
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: RepaintBoundary(
              key: _card,
              child: MediaQuery.withNoTextScaling(child: ReportShareCard(report: widget.report, gc: context.gc)),
            ),
          ),
        ),
        const SizedBox(height: 14),
        ShareAppRow(
          onFeed: _toFeed,
          onSend: _share,
          onMore: _share,
          alone: PrimaryButton(label: sentenceCase(t.share), height: 52, onTap: _share),
        ),
      ]);
}

Widget _entry(BuildContext context, ProgressPeriod p) {
  final gc = context.gc;
  return Semantics(
    button: true,
    child: Pressable(
      scale: 0.98,
      onTap: () {
        HapticFeedback.selectionClick();
        openProgressReport(context, p);
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(reportName(p), style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                Text(reportDates(p), style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
          ),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ]),
      ),
    ),
  );
}

class MyReportsCard extends StatelessWidget {
  const MyReportsCard(this.periods, {super.key});

  final List<ProgressPeriod> periods;

  List<ProgressPeriod> get _latest => [
        for (final kind in ProgressKind.values) ?periods.where((p) => p.kind == kind).firstOrNull,
      ];

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      radius: 16,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          header: true,
          child: Text(t.repTitle.toUpperCase(),
              style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
        ),
        const SizedBox(height: 6),
        for (final p in _latest) _entry(context, p),
        Center(child: LinkButton(t.repSeeAll, onTap: () => showAllReports(context, periods))),
      ]),
    );
  }
}

Future<void> showAllReports(BuildContext context, List<ProgressPeriod> periods) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(scroll: false, close: true, children: [
        SheetTitle(t.repTitle),
        const SizedBox(height: 10),
        Flexible(
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: periods.length,
            itemBuilder: (context, i) => _entry(context, periods[i]),
          ),
        ),
        Center(child: LinkButton(t.repSetting, onTap: () => showReportSettings(sheet))),
      ]),
    );

Future<void> showReportSettings(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(
        listenable: ProgressReports.instance,
        builder: (context, _) {
          final reports = ProgressReports.instance;
          OptionItem item(ProgressKind kind, String label) => OptionItem(
                label,
                trailing: Semantics(toggled: reports.shows(kind), child: TinySwitch(on: reports.shows(kind))),
                onTap: () {
                  HapticFeedback.selectionClick();
                  reports.setShown(kind, !reports.shows(kind));
                },
              );
          return AppSheet(close: true, children: [
            SheetTitle(t.repSetting, subtitle: t.repSettingHint),
            const SizedBox(height: 16),
            OptionGroup([
              item(ProgressKind.weekly, t.repWeekly),
              item(ProgressKind.monthly, t.repMonthly),
              item(ProgressKind.milestone, t.repMilestones),
            ]),
          ]);
        },
      ),
    );
