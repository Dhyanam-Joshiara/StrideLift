import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'body_map.dart';
import 'check_in.dart' show strainWord;
import 'exercise_preview.dart';
import 'glass.dart';
import 'look/ground.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'medal.dart';
import 'workout/flow_parts.dart';
import 'ui_kit.dart';

const _tone = GroundTone.tartan;

String nthWord(int n) {
  final tail = n % 100 >= 11 && n % 100 <= 13 ? 'th' : const {1: 'st', 2: 'nd', 3: 'rd'}[n % 10] ?? 'th';
  return '$n$tail';
}

int workoutNumber(LoggedSession s) => fit.sessions.where((x) => !x.date.isAfter(s.date)).length;

({Set<String> main, Set<String> helps}) workedMuscles(Iterable<String> ids) {
  final main = <String>{}, helps = <String>{};
  for (final id in ids) {
    final ex = fit.exerciseById(id);
    if (ex == null || !fit.countsForMuscles(id)) continue;
    main.add(ex.primary);
    helps.addAll(ex.secondary);
  }
  return (main: main, helps: helps.difference(main));
}

class WorkedBody extends StatelessWidget {
  const WorkedBody(this.ids, {super.key, required this.height, this.onTap});

  final List<String> ids;
  final double height;
  final VoidCallback? onTap;

  static bool shows(List<String> ids) => workedMuscles(ids).main.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final (:main, :helps) = workedMuscles(ids);
    return Semantics(
      button: onTap != null,
      image: true,
      label: t.lwWorked([for (final m in [...main, ...helps]) muscleLabel(m).toLowerCase()].join(', ')),
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: RepaintBoundary(
          child: CustomPaint(
            size: Size(height / kBodyAspect, height),
            painter: BodyPainter(
              gc: context.gc,
              skin: _tone.deep,
              token: 'done${(main.toList()..sort()).join(',')}/${(helps.toList()..sort()).join(',')}',
              color: (id) => main.contains(id) ? kBib : (helps.contains(id) ? kTartanSoft : const Color(0xFF96391F)),
            ),
          ),
        ),
      ),
    );
  }
}

class LiftStats extends StatelessWidget {
  const LiftStats(this.stats, {super.key});

  final List<(String, String)> stats;

  @override
  Widget build(BuildContext context) => DisplayScale(
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        for (final (i, (value, label)) in stats.indexed) ...[
          if (i > 0) const SizedBox(width: 14),
          Expanded(
            flex: i == stats.length - 1 ? 5 : 4,
            child: MergeSemantics(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(value,
                      maxLines: 1,
                      style: AppTheme.d(24, weight: FontWeight.w800, color: Colors.white, height: 1.15).copyWith(fontFeatures: kTabular)),
                ),
                Text(label, style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.2)),
              ]),
            ),
          ),
        ],
      ]));
}

class LiftDoneHead extends StatelessWidget {
  const LiftDoneHead({
    super.key,
    required this.number,
    required this.manual,
    required this.ids,
    required this.stats,
    this.name,
    this.onName,
    this.onBody,
  });

  final int? number;
  final bool manual;
  final List<String> ids;
  final List<(String, String)> stats;
  final String? name;
  final VoidCallback? onName;
  final VoidCallback? onBody;

  @override
  Widget build(BuildContext context) {
    final big = lookBig(context);
    final n = number;
    final body = WorkedBody.shows(ids) ? WorkedBody(ids, height: big ? 128 : 168, onTap: onBody) : null;
    final words = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(manual ? t.lwLogYour : t.lwDoneYour, style: AppTheme.f(16, weight: FontWeight.w600, color: _tone.soft, height: 1.3)),
      if (n != null)
        FittedBox(
          fit: BoxFit.scaleDown,
          child: DisplayScale(
            child: Text(nthWord(n),
                style: AppTheme.d(n > 99 ? 46 : 58, weight: FontWeight.w800, color: Colors.white, letterSpacing: -1.6, height: 1)),
          ),
        ),
      DisplayScale(child: Text(t.lwWorkoutWord, style: AppTheme.d(24, weight: FontWeight.w700, color: Colors.white, height: 1.15))),
      if (onName != null) ...[
        const SizedBox(height: 10),
        Semantics(
          button: true,
          label: name == null ? t.nameWorkout : '${t.sessionName}, $name',
          excludeSemantics: true,
          onTap: onName,
          child: Pressable(
            onTap: onName,
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(color: _tone.deep, borderRadius: BorderRadius.circular(22)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                const Icon(PhosphorIconsBold.pencilSimple, size: 16, color: Colors.white),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(name ?? t.nameWorkout,
                      style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.2)),
                ),
              ]),
            ),
          ),
        ),
      ],
    ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (body == null || big) words else Row(crossAxisAlignment: CrossAxisAlignment.center, children: [Expanded(child: words), const SizedBox(width: 8), body]),
      const SizedBox(height: 14),
      LiftStats(stats),
      if (body != null && big) ...[const SizedBox(height: 12), Center(child: body)],
    ]);
  }
}

class LiftSeen extends StatelessWidget {
  const LiftSeen({super.key, required this.session, required this.records, required this.onCopy, required this.onPhoto, required this.onEdit, required this.children});

  final LoggedSession session;
  final int records;
  final VoidCallback onCopy;
  final VoidCallback onPhoto;
  final VoidCallback onEdit;
  final List<Widget> children;

  static bool fits(LoggedSession s) =>
      s.route == null && !fit.isRunSession(s) && s.exercises.any((e) => fit.countsForMuscles(e.id) && !fit.isCardio(e.id));

  @override
  Widget build(BuildContext context) {
    final s = session;
    final ids = [for (final e in s.exercises) e.id];
    final big = lookBig(context);
    final minutes = (s.durationSec / 60).round();
    final heading = fit.sessionHeading(s);
    final body = WorkedBody.shows(ids) ? WorkedBody(ids, height: big ? 120 : 132) : null;
    final words = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(t.longDate(s.dayKey), style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.3)),
      const SizedBox(height: 3),
      DisplayScale(child: FitTitle(heading, lines: 3, style: AppTheme.d(27, weight: FontWeight.w800, color: Colors.white, height: 1.1))),
      if (records > 0) ...[
        const SizedBox(height: 8),
        Row(mainAxisSize: MainAxisSize.min, children: [
          const LookIcon(LookIcons.medal, size: 22, color: Colors.white, accent: kBib),
          const SizedBox(width: 6),
          Flexible(child: Text(t.prCount(records), style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white))),
        ]),
      ],
    ]);
    return Ground(
      tone: _tone,
      pinned: heading,
      top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          GroundButton(tone: _tone, label: MaterialLocalizations.of(context).backButtonTooltip, icon: PhosphorIconsBold.caretLeft, onTap: fit.popRoute),
          const Spacer(),
          GroundButton(tone: _tone, label: t.copyWorkout, icon: PhosphorIconsRegular.copy, onTap: onCopy),
          const SizedBox(width: 6),
          GroundButton(tone: _tone, label: t.stickerOpen, icon: PhosphorIconsRegular.imageSquare, onTap: onPhoto),
          const SizedBox(width: 6),
          GroundButton(tone: _tone, label: t.editEntry, icon: PhosphorIconsRegular.pencilSimple, onTap: onEdit),
        ]),
        const SizedBox(height: 10),
        if (body == null || big) words else Row(children: [Expanded(child: words), const SizedBox(width: 10), body]),
        const SizedBox(height: 12),
        LiftStats([
          if (minutes > 0) ('$minutes min', t.lwTime),
          ('${s.shownSetCount}', t.lwSets(s.shownSetCount)),
          if (s.volume > 0) (fit.volumeLabel(s.volume), t.lwLifted) else ('${ids.length}', t.lwExercises(ids.length)),
        ]),
        if (body != null && big) ...[const SizedBox(height: 10), Center(child: body)],
      ]),
      sheetPadding: EdgeInsets.fromLTRB(lookSide(context), 18, lookSide(context), 24 + MediaQuery.viewPaddingOf(context).bottom),
      sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (s.hrAvg != null) ...[
          DoneCard([DoneLine(icon: PhosphorIconsRegular.heart, title: '${s.hrAvg} ${t.healthBpm}')]),
          const SizedBox(height: 12),
        ],
        if (FlowResult.shows(s)) ...[FlowResult(s), const SizedBox(height: 12)],
        ...children,
      ]),
    );
  }
}

class BarIncluded extends StatelessWidget {
  const BarIncluded(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) => session.exercises.any((e) => e.bar != null)
      ? Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(t.barIncludedAll,
              textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: context.gc.textSecondary, height: 1.35)),
        )
      : const SizedBox.shrink();
}

class DoneCard extends StatelessWidget {
  const DoneCard(this.rows, {super.key});

  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, row) in rows.indexed) ...[
          if (i > 0) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: ColoredBox(color: gc.border, child: const SizedBox(height: 1))),
          row,
        ],
      ]),
    );
  }
}

class DoneLine extends StatelessWidget {
  const DoneLine({super.key, required this.icon, required this.title, this.body, this.color});

  final IconData icon;
  final String title;
  final String? body;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(children: [
      SizedBox(width: 40, child: Icon(icon, size: 24, color: color ?? gc.accent)),
      const SizedBox(width: 8),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          if (body case final body?)
            Text(body, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
        ]),
      ),
    ]);
  }
}

String _glued(String s) => s
    .replaceAll(' × ', '\u00a0×\u00a0')
    .replaceAllMapped(RegExp(r'(\d) (kg|lb|reps?)\b'), (m) => '${m[1]}\u00a0${m[2]}');

class RecordRow extends StatelessWidget {
  const RecordRow(this.records, {super.key});

  final List<(LoggedExercise, LoggedSet)> records;

  static String words((LoggedExercise, LoggedSet) r) =>
      '${t.catalogName(r.$1.id, r.$1.name)}, ${amount(r)}';

  static String amount((LoggedExercise, LoggedSet) r) {
    final said = fit.loggedSetLabel(fit.bestPiece(r.$1.id, r.$2), id: r.$1.id, unit: true);
    return r.$1.machine == null ? said : t.machineOn(said, fit.machineName(r.$1.machine));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final first = records.first;
    final more = records.length - 1;
    void open() {
      if (more > 0) {
        _showRecords(context, records);
        return;
      }
      final ex = fit.exerciseById(first.$1.id);
      if (ex != null) showExercisePreview(context, ex);
    }

    return Semantics(
      button: true,
      label: ['${t.lwRecordNew}, ${words(first)}', if (more > 0) t.lwAndMore(more)].join(', '),
      excludeSemantics: true,
      onTap: open,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: open,
        child: Row(children: [
          const Medal(id: AwardId.firstRecord, size: 44),
          const SizedBox(width: 8),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.lwRecordNew, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.25)),
              Text(_glued(words(first)), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
              if (more > 0) Text(t.lwAndMore(more), style: AppTheme.f(14, weight: FontWeight.w600, color: gc.accent, height: 1.3)),
            ]),
          ),
          const SizedBox(width: 6),
          Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textSecondary),
        ]),
      ),
    );
  }
}

void _showRecords(BuildContext context, List<(LoggedExercise, LoggedSet)> records) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => AppSheet(maxHeight: 0.85, children: [
        SheetTitle(t.reportRecords),
        const SizedBox(height: 10),
        OptionGroup([
          for (final r in records)
            OptionItem(t.catalogName(r.$1.id, r.$1.name),
                icon: PhosphorIconsRegular.medal,
                detail: RecordRow.amount(r), onTap: () {
              final ex = fit.exerciseById(r.$1.id);
              if (ex != null) showExercisePreview(sheet, ex);
            }),
        ]),
      ]),
    );

class HardCard extends StatelessWidget {
  const HardCard(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final value = session.strain;
          Widget chip(int v) {
            final on = value == v;
            void pick() {
              HapticFeedback.selectionClick();
              fit.feelSession(session, stars: false, value: on ? null : v.toDouble());
            }

            return Semantics(
              button: true,
              selected: on,
              label: '${t.lwHard} ${strainWord(v)}',
              excludeSemantics: true,
              onTap: pick,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: pick,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                  decoration: BoxDecoration(color: on ? gc.text : gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
                  child: Center(
                    widthFactor: 1,
                    heightFactor: 1,
                    child: Text(strainWord(v), style: AppTheme.f(14.5, weight: FontWeight.w700, color: on ? gc.bg : gc.text)),
                  ),
                ),
              ),
            );
          }

          return DoneCard([
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(t.lwHard, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 10),
              if (lookBig(context) || lookNarrow(context))
                Wrap(spacing: 6, runSpacing: 6, children: [for (var v = 1; v <= 5; v++) chip(v)])
              else
                LayoutBuilder(
                  builder: (context, box) => FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minWidth: box.maxWidth),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        for (var v = 1; v <= 5; v++) ...[if (v > 1) const SizedBox(width: 6), chip(v)],
                      ]),
                    ),
                  ),
                ),
            ]),
          ]);
        },
      );
}

class DoneTiles extends StatelessWidget {
  const DoneTiles(this.tiles, {super.key});

  final List<(LookIconData, String, VoidCallback)> tiles;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget tile((LookIconData, String, VoidCallback) x) => Semantics(
          button: true,
          label: x.$2,
          excludeSemantics: true,
          onTap: x.$3,
          child: Pressable(
            onTap: x.$3,
            child: Container(
              constraints: const BoxConstraints(minHeight: 72),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 9),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(18)),
              child: Column(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
                LookIcon(x.$1, size: 26),
                const SizedBox(height: 5),
                Text(x.$2,
                    textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text, height: 1.15)),
              ]),
            ),
          ),
        );
    final per = lookBig(context) ? 2 : tiles.length;
    return Column(children: [
      for (var i = 0; i < tiles.length; i += per) ...[
        if (i > 0) const SizedBox(height: 8),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (var k = i; k < i + per; k++) ...[
              if (k > i) const SizedBox(width: 8),
              Expanded(child: k < tiles.length ? tile(tiles[k]) : const SizedBox.shrink()),
            ],
          ]),
        ),
      ],
    ]);
  }
}

class DoneBar extends StatelessWidget {
  const DoneBar({super.key, required this.onDone, required this.onShare, this.onPhoto});

  final VoidCallback onDone;
  final VoidCallback onShare;
  final VoidCallback? onPhoto;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget round(IconData icon, String label, VoidCallback onTap) => Semantics(
          button: true,
          label: label,
          excludeSemantics: true,
          onTap: onTap,
          child: Pressable(
            onTap: onTap,
            child: Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
              child: Icon(icon, size: 22, color: gc.text),
            ),
          ),
        );
    return Row(children: [
      Expanded(child: GoButton(label: sentenceCase(t.done), height: 56, onTap: onDone)),
      if (onPhoto != null) ...[const SizedBox(width: 8), round(PhosphorIconsRegular.imageSquare, t.stickerOpen, onPhoto!)],
      const SizedBox(width: 8),
      round(PhosphorIconsRegular.shareNetwork, sentenceCase(t.share), onShare),
    ]);
  }
}
