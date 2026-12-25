import 'dart:async';

import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../models/nutrition.dart' show Tracker;
import '../models/workout.dart';
import '../services/progress_reports.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'calendar_card.dart' show planTitleOn;
import 'glass.dart' show showAppSheet;
import 'ui_kit.dart';

class WeekSummary {
  const WeekSummary({
    required this.from,
    required this.workouts,
    required this.seconds,
    required this.secondsBefore,
    required this.volumeKg,
    required this.records,
    required this.muscles,
    required this.runs,
    required this.runKm,
    required this.longestSec,
    required this.sleepHours,
    this.foodDays = 0,
    this.waterDays = 0,
    this.moodDays = 0,
    this.weights = const [],
  });

  final DateTime from;
  final int workouts;
  final int seconds;
  final int? secondsBefore;
  final double volumeKg;
  final int records;
  final List<String> muscles;
  final int runs;
  final double runKm;
  final int longestSec;
  final double? sleepHours;
  final int foodDays;
  final int waterDays;
  final int moodDays;
  final List<double> weights;
}

const _runIds = {'outdoor-run', 'running'};

WeekSummary weekSummary(DateTime from) {
  final to = shiftDays(from, 7);
  List<LoggedSession> between(DateTime a, DateTime b) =>
      [for (final s in fit.sessions) if (!s.dayKey.isBefore(a) && s.dayKey.isBefore(b)) s];
  final list = between(from, to);
  final before = between(shiftDays(from, -7), from);
  var runs = 0;
  var km = 0.0;
  for (final s in list) {
    final run = s.exercises.where((e) => _runIds.contains(e.id)).toList();
    if (run.isEmpty) continue;
    runs++;
    for (final e in run) {
      for (final x in e.sets) {
        km += x.km ?? 0;
      }
    }
  }
  final muscles = fit.muscleSetsBetween(from, shiftDays(from, 6)).entries.where((e) => e.value > 0).toList()
    ..sort((a, b) => b.value.compareTo(a.value));
  final days = [for (var i = 0; i < 7; i++) shiftDays(from, i)];
  final food = ProgressReports.mayShowFood;
  final weights = ProgressReports.mayShowWeight
      ? ([for (final b in fit.bodyweight) if (!dayOf(b.date).isBefore(from) && dayOf(b.date).isBefore(to)) b]
        ..sort((a, b) => a.date.compareTo(b.date)))
      : const <BodyweightEntry>[];
  final nights = [for (final d in days) ?fit.sleepHoursOn(d)];
  return WeekSummary(
    from: from,
    workouts: list.length,
    seconds: list.fold(0, (a, s) => a + s.durationSec),
    secondsBefore: before.isEmpty ? null : before.fold<int>(0, (a, s) => a + s.durationSec),
    volumeKg: list.fold(0.0, (a, s) => a + s.volume),
    records: fit.recordsBetween(from, to),
    muscles: [for (final e in muscles.take(3)) t.muscle(e.key)],
    runs: runs,
    runKm: km,
    longestSec: list.fold(0, (a, s) => s.durationSec > a ? s.durationSec : a),
    sleepHours: nights.isEmpty ? null : nights.reduce((a, b) => a + b) / nights.length,
    foodDays: food ? days.where((d) => fit.entriesOn(d).isNotEmpty).length : 0,
    waterDays: food && fit.trackerOn(Tracker.water) ? days.where((d) => fit.waterOn(d) > 0).length : 0,
    moodDays: days.where((d) => fit.moodOn(d) != null).length,
    weights: [for (final b in weights) b.kg],
  );
}

String weekLine(WeekSummary w) => [
      t.wkWorkouts(w.workouts),
      if (w.volumeKg > 0) fit.volumeLabel(w.volumeKg),
      if (w.records > 0) t.wkRecords(w.records),
    ].join(', ');

String weekTime(int sec) {
  final m = sec ~/ 60;
  return m < 60 ? '$m min' : '${m ~/ 60} h ${m % 60} min';
}

String? weekChange(WeekSummary w) {
  final before = w.secondsBefore;
  if (before == null || before < 60) return null;
  final diff = w.seconds ~/ 60 - before ~/ 60;
  if (diff == 0) return t.wkSame;
  final amount = weekTime(diff.abs() * 60);
  return t.wkVsBefore(diff > 0 ? t.wkMore(amount) : t.wkLess(amount));
}

List<(String, String)> weekPlanned() => [
      for (var i = 0; i < 7; i++)
        if (shiftDays(fit.weekStartDate, i) case final day when fit.trainsOn(day))
          if ((fit.routinesOn(day).isEmpty ? planTitleOn(day) : fit.routinesOn(day).map(fit.routineTitle).join(', '))
              case final title when title.isNotEmpty)
            (t.weekdayShort(day.weekday), title),
    ];

String _weightSpan(List<double> kg) {
  final a = fit.weightLabel(kg.first), b = fit.weightLabel(kg.last);
  return a == b ? a : t.repFromTo(a, b);
}

List<(String, String, String?)> weekRows(WeekSummary w, {bool share = false}) => [
      if (w.workouts > 0) (t.wkStatWorkouts, '${w.workouts}', null),
      if (w.seconds >= 60) (t.wkTime, weekTime(w.seconds), weekChange(w)),
      if (w.muscles.isNotEmpty) (t.wkMuscles, w.muscles.join(', '), null),
      if (w.runs > 0) (t.wkRuns, w.runKm > 0 ? '${w.runs} · ${fit.distanceLabel(w.runKm)}' : '${w.runs}', null),
      if (w.longestSec >= 60) (t.wkLongest, weekTime(w.longestSec), null),
      if (w.records > 0) (t.wkRecordsLabel, '${w.records}', null),
      if (w.foodDays > 0) (t.repFoodDays, '${w.foodDays}', null),
      if (w.waterDays > 0) (t.wkWater, '${w.waterDays}', null),
      if (w.weights.isNotEmpty && !share) (t.repWeight, _weightSpan(w.weights), null),
      if (w.sleepHours case final h?) (t.wkSleep, weekTime((h * 60).round() * 60), null),
      if (w.moodDays > 0 && !share) (t.wkMood, '${w.moodDays}', null),
    ];

String weekShareText(WeekSummary w) => [
      '${t.wkTitle} · StrideLift',
      for (final r in weekRows(w, share: true)) '${r.$1}: ${r.$2}',
    ].join('\n');

Future<void> showWeekSheet(BuildContext context, {DateTime? from, VoidCallback? onShare}) {
  final last = shiftDays(fit.weekStartDate, -7);
  final week = weekSummary(from ?? last);
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) {
      final gc = sheet.gc;
      final rows = weekRows(week);
      final planned = week.from == last ? weekPlanned() : const <(String, String)>[];
      return AppSheet(close: true, children: [
        SheetTitle(t.wkTitle, subtitle: '${t.shortDate(week.from)} - ${t.shortDate(shiftDays(week.from, 6))}'),
        const SizedBox(height: 18),
        if (rows.isEmpty) Text(t.nothingLogged, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
        for (final row in rows) _row(gc, row.$1, row.$2, row.$3),
        if (planned.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(t.wkPlanned, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textTertiary)),
          const SizedBox(height: 6),
          for (final p in planned) _row(gc, p.$1, p.$2, null),
        ],
        const SizedBox(height: 18),
        if (week.workouts > 0 || week.foodDays > 0) PrimaryButton(
          label: t.chShare,
          onTap: onShare ?? () => unawaited(SharePlus.instance.share(ShareParams(text: weekShareText(week)))),
        ),
      ]);
    },
  );
}

Widget _row(GymColors gc, String label, String value, String? note) => MergeSemantics(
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
