import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/levels.dart' show kPointsMission;
import '../models/missions.dart';
import '../models/ready_score.dart' show ReadyLevel;
import '../models/split.dart';
import '../screens/start_sheet.dart' show showStartSheet;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media.dart';
import 'exercise_preview.dart' show showExercisePreview;
import 'glass.dart' show showAppSheet;
import 'liquid_notch.dart' show showNotchToast;
import 'look/look_icon.dart';
import 'mission_text.dart';
import 'mobility_sheet.dart' show showMobilitySheet;
import 'ui_kit.dart';

bool get missionCardDue => fit.missionCardDue;

String missionProgress(MissionWeek w, Mission m) {
  final n = m.done != null ? m.target : fit.missionValue(w, m);
  return t.chProgress('${n.clamp(0, m.target)}', '${m.target}');
}

String newMissionsDay(MissionWeek w) => t.weekdayInline(w.end.weekday);

String get _waitText => fit.ready?.level == ReadyLevel.rest ? t.misWaits : t.misWaitsEasy;

class MissionCard extends StatelessWidget {
  const MissionCard({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final w = fit.missionWeek;
          if (w == null || !missionCardDue) return const SizedBox.shrink();
          final gc = context.gc;
          final open = [for (final (i, m) in w.items.indexed) if (m.done == null) i];
          final tight = MediaQuery.sizeOf(context).height / MediaQuery.textScalerOf(context).scale(1) < 500;
          final shown = tight ? [open.firstOrNull ?? 0] : [for (var i = 0; i < w.items.length; i++) i];
          return SoftCard(
            radius: 20,
            borderColor: Colors.transparent,
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(
                  child: Semantics(
                    button: true,
                    child: Pressable(
                      scale: 0.98,
                      onTap: fit.goChallenges,
                      child: Container(
                        constraints: const BoxConstraints(minHeight: 48),
                        padding: const EdgeInsetsDirectional.only(start: 14, top: 8, bottom: 4),
                        alignment: AlignmentDirectional.centerStart,
                        child: Wrap(spacing: 8, crossAxisAlignment: WrapCrossAlignment.center, children: [
                          Text(t.misTitle, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                          Text(t.misDone(w.doneCount, w.items.length),
                              style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
                        ]),
                      ),
                    ),
                  ),
                ),
                Semantics(
                  container: true,
                  button: true,
                  label: t.misHide,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      fit.hideMissions();
                      showNotchToast(context, t.misHidden,
                          subtitle: t.misHiddenWhere,
                          icon: PhosphorIconsRegular.eyeSlash,
                          accent: gc.textSecondary,
                          action: t.undo,
                          onTap: fit.showMissions);
                    },
                    child: SizedBox.square(
                        dimension: 48, child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textSecondary)),
                  ),
                ),
              ]),
              for (final i in shown) MissionRow(week: w, slot: i, mission: w.items[i]),
              if (shown.length < w.items.length)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 42),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: LinkButton(t.misMore(w.items.length - shown.length), onTap: fit.goChallenges),
                  ),
                ),
              if (_foot(w) case final foot?)
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 4, 14, 6),
                  child: Text(foot, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ),
            ]),
          );
        },
      );

  String? _foot(MissionWeek w) => w.allDone ? t.misAllDone(newMissionsDay(w)) : (w.eased ? t.misEased : null);
}

class MissionRow extends StatelessWidget {
  const MissionRow({super.key, required this.week, required this.slot, required this.mission, this.tier = false});

  final MissionWeek week;
  final int slot;
  final Mission mission;
  final bool tier;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final done = mission.done != null;
    final waits = fit.missionWaits(mission);
    final value = done ? 1.0 : fit.missionValue(week, mission) / mission.target;
    final line = [
      if (waits) _waitText else if (mission.target > 1) missionProgress(week, mission),
      if (tier) t.misTier(mission.tier.name),
    ].join(' · ');
    return MergeSemantics(
      child: Semantics(
        button: true,
        checked: done,
        child: Pressable(
          scale: 0.98,
          onTap: () => showMissionSheet(context, slot),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
            color: Colors.transparent,
            child: Row(children: [
              SizedBox(
                width: 28,
                child: Center(
                  child: done
                      ? Icon(PhosphorIconsFill.checkCircle, size: 25, color: gc.sage)
                      : missionLook(mission.kind) == null
                          ? Icon(missionIcon(mission.kind), size: 24, color: gc.text)
                          : LookIcon(missionLook(mission.kind)!, size: 27),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(missionTitle(mission),
                      style: AppTheme.f(16, weight: FontWeight.w700, color: done ? gc.textSecondary : gc.text, height: 1.25)),
                  if (line.isNotEmpty) const SizedBox(height: 4),
                  if (line.isNotEmpty) Row(children: [
                    if (!waits && !done && mission.target > 1) ...[
                      SizedBox(
                        width: 64,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: LinearProgressIndicator(
                            value: value.clamp(0.0, 1.0),
                            minHeight: 7,
                            backgroundColor: gc.bgRaised2,
                            valueColor: AlwaysStoppedAnimation<Color>(gc.accent),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Text(
                        line,
                        style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3),
                      ),
                    ),
                  ]),
                ]),
              ),
              if (tier && fit.showsLevel) ...[
                const SizedBox(width: 8),
                Text('+$kPointsMission',
                    semanticsLabel: t.hmPoints(kPointsMission),
                    style: AppTheme.f(15, weight: FontWeight.w700, color: done ? gc.sage : gc.textSecondary)),
              ],
            ]),
          ),
        ),
      ),
    );
  }
}

class MissionSection extends StatelessWidget {
  const MissionSection({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final w = fit.missionWeek;
    if (w == null) return _note(gc, t.misEmpty);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.only(top: 13, bottom: 5),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
              Semantics(
                  header: true,
                  child: Text(t.misTitle, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
              Text(t.misDone(w.doneCount, w.items.length),
                  style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
            ]),
          ),
          for (final (i, m) in w.items.indexed) ...[
            if (i > 0) Divider(height: 1, thickness: 1, indent: 14, endIndent: 14, color: gc.border),
            MissionRow(week: w, slot: i, mission: m, tier: true),
          ],
        ]),
      ),
      const SizedBox(height: 8),
      _note(gc, w.allDone ? t.misAllDone(newMissionsDay(w)) : (w.eased ? t.misEased : t.misNew(newMissionsDay(w)))),
      if (fit.missionsHidden)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: LinkButton(t.misShow, onTap: fit.showMissions),
        ),
    ]);
  }

  Widget _note(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
        child: Text(text, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      );
}

Future<void> showMissionSheet(BuildContext context, int slot) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MissionSheet(slot: slot),
    );

class MissionSheet extends StatelessWidget {
  const MissionSheet({super.key, required this.slot});

  final int slot;

  Exercise? _pick(Mission m) => m.part == null ? null : fit.partChoices(m.part!, n: 1).firstOrNull;

  ({String label, void Function(BuildContext host) run})? _go(Mission m, Exercise? pick) => switch (m.kind) {
        MissionKind.part when pick != null => (
            label: t.misGoPart,
            run: (host) {
              fit.keepPartForNext(pick.id, m.part!);
              showNotchToast(host, t.misGoPartDone(exerciseName(pick)),
                  icon: PhosphorIconsRegular.checkCircle, accent: host.gc.sage);
            }
          ),
        MissionKind.part || MissionKind.rep || MissionKind.back => (label: t.misGoTrain, run: showStartSheet),
        MissionKind.fresh => (label: t.misGoFresh, run: (_) => fit.goExercises()),
        MissionKind.run || MissionKind.walk => (label: t.misGoRun, run: (_) => fit.goRun()),
        MissionKind.mobility => (
            label: t.misGoMobility,
            run: (host) => showMobilitySheet(host, fit.todaySplit ?? SplitDay.rest, warm: false)
          ),
        MissionKind.sleep || MissionKind.sleepLog || MissionKind.mood => (label: t.misGoWell, run: (_) => fit.goWellness()),
        MissionKind.note => (label: t.misGoNote, run: (_) => fit.goNotes()),
        MissionKind.protein || MissionKind.breakfast || MissionKind.meals || MissionKind.water => (
            label: t.misGoFood,
            run: (_) => fit.goNutritionTab()
          ),
        MissionKind.sore || MissionKind.rest => null,
      };

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final w = fit.missionWeek;
          if (w == null || slot >= w.items.length) return const AppSheet(children: []);
          final m = w.items[slot];
          final done = m.done != null;
          final waits = fit.missionWaits(m);
          final pick = done || waits ? null : _pick(m);
          final go = done || waits ? null : _go(m, pick);
          return AppSheet(children: [
            Icon(done ? PhosphorIconsFill.checkCircle : missionIcon(m.kind), size: 34, color: done ? gc.sage : gc.accent),
            const SizedBox(height: 12),
            SheetTitle(missionTitle(m), subtitle: waits ? _waitText : (done ? t.chDone : missionWhy(w, m))),
            if (!done && !waits) ...[
              if (m.target > 1) ...[
                const SizedBox(height: 14),
                Text(missionProgress(w, m),
                    textAlign: TextAlign.center,
                    style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text)
                        .copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
              ],
              const SizedBox(height: 6),
              Text(t.misTicks,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            ],
            if (pick != null) ...[
              const SizedBox(height: 16),
              Pressable(
                scale: 0.98,
                onTap: () => showExercisePreview(context, pick, details: true),
                child: Row(children: [
                  SizedBox(width: 58, child: ExerciseMedia(ex: pick, height: 58, radius: 12, bordered: false)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(exerciseName(pick), style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                  ),
                  Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textSecondary),
                ]),
              ),
            ],
            const SizedBox(height: 18),
            if (go != null)
              PrimaryButton(
                label: go.label,
                onTap: () {
                  final host = Navigator.of(context).context;
                  Navigator.of(context).pop();
                  go.run(host);
                },
              ),
            if (!done && fit.canSwapMission(slot))
              Center(
                child: LinkButton(t.misSwap, onTap: () {
                  HapticFeedback.selectionClick();
                  fit.swapMissionAt(slot);
                }),
              )
            else if (!done && m.swapped)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(t.misSwapped,
                    textAlign: TextAlign.center, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ),
          ]);
        },
      );
}
