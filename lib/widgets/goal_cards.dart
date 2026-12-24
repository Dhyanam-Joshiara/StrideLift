import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/goal_date.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../models/workout.dart';
import '../screens/split_screen.dart' show PickChip;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'route_view.dart' show routeClock;
import 'run_plan_parts.dart' show distanceName, runLength;
import 'ui_kit.dart';

String goalTitle(GoalView g) => switch (g.kind) {
      AimKind.lift when fit.goalKind(g.id) == PrKind.reps => t.repCount(g.target.round()),
      AimKind.lift => _liftTitle(g.id, g.target, g.reps),
      AimKind.run => g.run!.sec == null ? t.gdRunFar(distanceName(g.run!.km)) : t.gdUnder(distanceName(g.run!.km), routeClock(g.run!.sec!)),
      AimKind.weight => fit.weightLabel(g.target),
    };

String _liftTitle(String id, double kg, int reps) {
  final weight = ltr('${fit.weightValueFor(id, kg)} ${fit.unitsFor(id)}');
  return reps == 0 ? t.gdMaxLabel(weight) : reps == 1 ? weight : ltr('$weight × $reps');
}

String goalName(GoalView g) => switch (g.kind) {
      AimKind.lift => t.catalogName(g.id, fit.exerciseById(g.id)?.name ?? ''),
      AimKind.run => t.gdRun,
      AimKind.weight => t.gdBody,
    };

IconData goalIcon(AimKind kind) => switch (kind) {
      AimKind.lift => PhosphorIconsRegular.barbell,
      AimKind.run => PhosphorIconsRegular.personSimpleRun,
      AimKind.weight => PhosphorIconsRegular.scales,
    };

String goalSentence(GoalView g) {
  if (g.reached != null) return t.gdReached;
  if (g.refused) return t.gdRefused;
  final a = g.answer;
  if (g.resting || a == null) return t.gdRest;
  return switch (a.answer) {
    GoalAnswer.range => t.gdRange(a.low, a.high),
    GoalAnswer.open => t.gdOpen(a.low),
    GoalAnswer.close => t.gdClose,
    GoalAnswer.later => t.gdLater,
    GoalAnswer.away => t.gdAway,
    GoalAnswer.tooFast => t.gdTooFast,
    GoalAnswer.stale => g.kind == AimKind.weight ? t.gdStaleWeight(a.days ~/ 7) : t.gdStale(a.days ~/ 7),
    GoalAnswer.tooFew => switch (g.kind) {
        AimKind.lift => t.gdFewLift(a.missing),
        AimKind.run => t.gdFewRun(a.missing),
        AimKind.weight => t.gdFewWeight(a.missing),
      },
  };
}

String? goalHelp(GoalView g) {
  final a = g.answer;
  if (g.reached != null || g.resting || a == null) return null;
  if (a.answer == GoalAnswer.away) {
    final often = g.kind != AimKind.weight && fit.trainsOften(g);
    return switch (g.kind) {
      AimKind.lift when !often => t.gdStepTwice,
      AimKind.lift => fit.goalKind(g.id) == PrKind.reps ? t.gdStepPush : t.gdStepRep,
      AimKind.run => often ? t.gdStepRunFast : t.gdStepRunMore,
      AimKind.weight => t.gdStepWeigh,
    };
  }
  if (!a.dated) return null;
  if (g.guessed) return t.gdGuessed(distanceName(g.run!.km));
  return a.afterBreak ? t.gdAfterBreak : null;
}

void openGoalSheet(BuildContext context, GoalView g, {bool next = false}) =>
    showGoalSheet(context, g.kind, id: g.id, next: next);

class GoalCard extends StatelessWidget {
  const GoalCard(this.goal, {super.key, this.named = false, this.footer});

  final GoalView goal;
  final bool named;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final g = goal;
    final done = g.reached != null;
    final due = g.kind == AimKind.lift ? fit.exerciseGoals[g.id]?.due : null;
    final days = due == null ? null : daysBetween(todayDate(), dayOf(due));
    final help = goalHelp(g);
    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    final body = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Icon(done ? PhosphorIconsFill.checkCircle : PhosphorIconsRegular.target, size: 15, color: done ? gc.sage : gc.textTertiary),
        const SizedBox(width: 7),
        Expanded(
          child: Text(done ? t.gdReached : [t.goal, if (named) goalName(g)].join(' · '),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(11, weight: FontWeight.w700, color: done ? gc.sage : gc.textTertiary, letterSpacing: 0.8)),
        ),
        if (!done) Icon(PhosphorIconsRegular.pencilSimple, size: 14, color: gc.textTertiary),
      ]),
      const SizedBox(height: 8),
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(goalTitle(g), maxLines: 1, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.1)),
      ),
      if (done) ...[
        const SizedBox(height: 4),
        Text(
            [if (named) goalName(g), t.shortDate(g.reached!), if (g.kind == AimKind.weight) t.gdReachedWeight].join(' · '),
            style: small),
      ],
      if (!done && !g.refused) ...[
        const SizedBox(height: 12),
        ExcludeSemantics(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(value: g.share, minHeight: 6, backgroundColor: gc.bgRaised2, color: gc.accent),
          ),
        ),
      ],
      if (!done) ...[
        const SizedBox(height: 10),
        Text(goalSentence(g), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.3)),
      ],
      if (help != null) ...[const SizedBox(height: 3), Text(help, style: small)],
      if (days != null && !done) ...[
        const SizedBox(height: 6),
        Text(days < 0 ? t.goalOverdue : '${t.goalDaysLeft(days)} · ${t.shortDate(due!)}',
            style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
      ],
    ]);
    return SoftCard(
      padding: EdgeInsets.zero,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: !done,
          child: Pressable(
            scale: 0.98,
            onTap: done ? null : () => openGoalSheet(context, g),
            child: Padding(padding: EdgeInsets.fromLTRB(18, 16, 18, done || footer != null ? 4 : 16), child: body),
          ),
        ),
        if (done)
          Padding(
            padding: EdgeInsets.fromLTRB(6, 0, 6, footer == null ? 6 : 0),
            child: Wrap(spacing: 4, children: [
              if (g.kind == AimKind.weight)
                LinkButton(t.gdHold, size: 14, onTap: fit.holdWeight)
              else ...[
                LinkButton(t.gdNext, size: 14, onTap: () => openGoalSheet(context, g, next: true)),
                LinkButton(t.gdEnough, size: 14, color: gc.textSecondary, onTap: () => fit.clearGoal(g)),
              ],
            ]),
          ),
        ?footer,
      ]),
    );
  }
}

class GoalSetRow extends StatelessWidget {
  const GoalSetRow(this.kind, {super.key, this.id = ''});

  final AimKind kind;
  final String id;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: () => showGoalSheet(context, kind, id: id),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(border: Border.all(color: gc.border), borderRadius: BorderRadius.circular(12)),
          child: Row(children: [
            Icon(PhosphorIconsRegular.target, size: 18, color: gc.textSecondary),
            const SizedBox(width: 12),
            Expanded(child: Text(t.goalSet, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text))),
            Icon(PhosphorIconsRegular.plus, size: 15, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

class ExerciseGoal extends StatelessWidget {
  const ExerciseGoal(this.id, {super.key});

  final String id;

  static bool fits(String id) => fit.goalFits(id) || kRunIds.contains(id);

  @override
  Widget build(BuildContext context) {
    if (kRunIds.contains(id)) {
      final run = fit.runView();
      return run == null ? const GoalSetRow(AimKind.run) : GoalCard(run);
    }
    return fit.exerciseGoals.containsKey(id) ? GoalCard(fit.liftView(id)) : GoalSetRow(AimKind.lift, id: id);
  }
}

Widget? progressGoal(BuildContext context) {
  final all = fit.goalViews;
  if (all.isNotEmpty) {
    final more = all.length - 1;
    return GoalCard(all.first,
        named: true,
        footer: Padding(
          padding: const EdgeInsets.fromLTRB(6, 0, 6, 6),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: LinkButton(more > 0 ? t.gdMore(more) : t.gdAdd, onTap: () => showGoalsSheet(context)),
          ),
        ));
  }
  final offer = fit.goalOffer;
  return offer == null ? null : _OfferCard(offer);
}

class _OfferCard extends StatelessWidget {
  const _OfferCard(this.goal);

  final GoalView goal;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget pad(Widget child) => Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: child);
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(6, 16, 6, 6),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        pad(Text(t.gdOffer, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary))),
        const SizedBox(height: 6),
        pad(Text('${goalName(goal)}: ${goalTitle(goal)}', style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text, height: 1.2))),
        const SizedBox(height: 4),
        pad(Text(goalSentence(goal), style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35))),
        const SizedBox(height: 4),
        Wrap(spacing: 4, children: [
          LinkButton(t.gdSet, size: 14, onTap: () {
            HapticFeedback.selectionClick();
            saveGoal(goal);
          }),
          LinkButton(t.gdOther, size: 14, onTap: () => openGoalSheet(context, goal)),
          LinkButton(t.gdEnough, size: 14, color: gc.textSecondary, onTap: fit.hideGoalOffer),
        ]),
      ]),
    );
  }
}

void saveGoal(GoalView g, {DateTime? due}) => switch (g.kind) {
      AimKind.lift => fit.setExerciseGoal(g.id, g.target, due, reps: g.reps),
      AimKind.run => fit.setRunAim(RunAim(g.run!.km, sec: g.run!.sec, at: todayDate())),
      AimKind.weight => fit.setWeightGoal(g.target),
    };

class ReachedGoals extends StatelessWidget {
  const ReachedGoals(this.session, {super.key});

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final all = fit.goalsReachedIn(session);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final g in all) Padding(padding: const EdgeInsets.only(top: 10), child: GoalCard(g, named: true)),
    ]);
  }
}

Future<void> showGoalsSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) {
          final gc = sheet.gc;
          final all = fit.goalViews;
          final taken = {for (final g in all) g.key};
          final lifts = [
            for (final e in [...fit.trackedExercises]..sort((a, b) => b.sessions.compareTo(a.sessions)))
              if (!taken.contains(e.id) && fit.goalFits(e.id) && fit.liftSpot(e.id) != null) e.id,
          ].take(4);
          final run = fit.runAim == null ? fit.runSpot : null;
          final adds = [
            for (final id in lifts)
              OptionItem(t.catalogName(id, fit.exerciseById(id)?.name ?? ''),
                  icon: goalIcon(AimKind.lift),
                  detail: goalTitle(fit.liftView(id, target: fit.liftSpot(id)!.target, reps: fit.liftSpot(id)!.reps)),
                  onTap: () => showGoalSheet(sheet, AimKind.lift, id: id)),
            if (run != null)
              OptionItem(t.gdRun,
                  icon: goalIcon(AimKind.run),
                  detail: goalTitle(GoalView(AimKind.run, target: 0, run: run)),
                  onTap: () => showGoalSheet(sheet, AimKind.run)),
            if (fit.weightAimAllowed && fit.weightGoalKg <= 0)
              OptionItem(t.gdBody, icon: goalIcon(AimKind.weight), onTap: () => showGoalSheet(sheet, AimKind.weight)),
          ];
          return AppSheet(children: [
            SheetTitle(all.isEmpty ? t.gdAdd : t.gdAll),
            const SizedBox(height: 16),
            if (all.isNotEmpty)
              OptionGroup([
                for (final g in all)
                  OptionItem('${goalName(g)}: ${goalTitle(g)}',
                      icon: g.reached != null ? PhosphorIconsFill.checkCircle : goalIcon(g.kind),
                      detail: goalSentence(g),
                      onTap: () => openGoalSheet(sheet, g, next: g.reached != null)),
              ]),
            if (adds.isNotEmpty) ...[
              const SizedBox(height: 18),
              Text(t.gdAdd, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
              const SizedBox(height: 2),
              Text(t.gdAddSub, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              const SizedBox(height: 10),
              OptionGroup(adds),
            ] else if (all.isEmpty)
              Text(t.gdNoSpot, textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary)),
          ]);
        },
      ),
    );

Future<void> showGoalSheet(BuildContext context, AimKind kind, {String id = '', bool next = false}) => showAppSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => switch (kind) {
        AimKind.lift => _LiftGoalSheet(id, next: next),
        AimKind.run => _RunGoalSheet(next: next),
        AimKind.weight => const _WeightGoalSheet(),
      },
    );

class _GoalFrame extends StatelessWidget {
  const _GoalFrame({required this.title, required this.view, required this.children, required this.onSave, this.onRemove, this.note});

  final String title;
  final GoalView? view;
  final List<Widget> children;
  final VoidCallback? onSave;
  final VoidCallback? onRemove;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final v = view;
    final help = v == null ? null : goalHelp(v);
    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    return AppSheet(children: [
      SheetTitle(titleCase(t.goal), subtitle: title),
      const SizedBox(height: 16),
      ...children,
      const SizedBox(height: 16),
      if (note != null)
        Text(note!, textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text, height: 1.35))
      else if (v != null) ...[
        Semantics(
          liveRegion: true,
          child: Text(goalSentence(v),
              textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.3)),
        ),
        const SizedBox(height: 4),
        Text(help ?? t.gdFoot, textAlign: TextAlign.center, style: small),
      ],
      const SizedBox(height: 16),
      if (onSave != null)
        PrimaryButton(
            label: t.save,
            onTap: () {
              HapticFeedback.selectionClick();
              Navigator.pop(context);
              onSave!();
            }),
      if (onRemove != null)
        Center(
          child: LinkButton(t.goalRemove, color: gc.textSecondary, onTap: () {
            Navigator.pop(context);
            onRemove!();
          }),
        ),
    ]);
  }
}

Widget _twoWays(String a, String b, bool first, ValueChanged<bool> pick) => Center(
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: SegToggle([SegOption(a, first, () => pick(true)), SegOption(b, !first, () => pick(false))]),
      ),
    );

class _LiftGoalSheet extends StatefulWidget {
  const _LiftGoalSheet(this.id, {required this.next});

  final String id;
  final bool next;

  @override
  State<_LiftGoalSheet> createState() => _LiftGoalSheetState();
}

class _LiftGoalSheetState extends State<_LiftGoalSheet> {
  late final String id = widget.id;
  late final _byReps = fit.goalKind(id) == PrKind.reps;
  late double _target;
  late int _reps;
  DateTime? _due;

  @override
  void initState() {
    super.initState();
    final now = fit.exerciseGoals[id];
    final spot = fit.liftSpot(id);
    if (now != null && !widget.next) {
      _target = now.target;
      _reps = now.reps;
      _due = now.due;
    } else if (spot != null) {
      _target = spot.target;
      _reps = spot.reps;
    } else {
      final best = fit.goalBest(id);
      _target = _byReps ? math.max(best + 2, 10) : fit.stepsFor(id).up(best > 0 ? best : fit.fromShownFor(id, 20));
      _reps = _byReps ? 1 : 8;
    }
  }

  void _bump(int dir) => setState(() {
        final steps = fit.stepsFor(id);
        _target = _byReps ? math.max(1, _target + dir) : math.max(0.5, dir > 0 ? steps.up(_target) : fit.fromShownFor(id, fit.toShownFor(id, _target) - fit.weightStepFor(id)));
      });

  void _max(bool off) => setState(() {
        if (off == (_reps != 0)) return;
        final need = off ? _target / (1 + 8 / 30) : _target * (_reps == 1 ? 1 : 1 + _reps / 30);
        final step = fit.weightStepFor(id);
        _target = fit.fromShownFor(id, (fit.toShownFor(id, need) / step).round() * step);
        _reps = off ? 8 : 0;
      });

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final view = fit.liftView(id, target: _target, reps: _reps);
    final did = fit.liftReached(id, _target, _reps, since: shiftDays(todayDate(), -90));
    return _GoalFrame(
      title: t.catalogName(id, fit.exerciseById(id)?.name ?? ''),
      view: view,
      note: did == null ? null : t.gdDid(t.shortDate(did)),
      onSave: () => saveGoal(view, due: _due),
      onRemove: fit.exerciseGoals.containsKey(id) ? () => fit.clearExerciseGoal(id) : null,
      children: [
        if (!_byReps) ...[
          _twoWays(t.gdWeightReps, t.gdMaxShort, _reps != 0, _max),
          const SizedBox(height: 14),
        ],
        ToolGroup([
          ToolRow(
            label: _byReps ? t.goalTargetReps : t.targetWeight,
            control: StepperControl(
              btnSize: 40,
              value: _byReps ? '${_target.round()}' : ltr('${fit.weightValueFor(id, _target)} ${fit.unitsFor(id)}'),
              onDec: () => _bump(-1),
              onInc: () => _bump(1),
              onEdit: () async {
                final v = await askNumber(context,
                    title: _byReps ? t.goalTargetReps : t.targetWeight,
                    initial: _byReps ? '${_target.round()}' : fit.weightValueFor(id, _target),
                    decimal: !_byReps);
                if (v != null && v > 0 && mounted) setState(() => _target = _byReps ? v.roundToDouble() : math.min(1000, fit.fromShownFor(id, v)));
              },
            ),
          ),
          if (!_byReps && _reps != 0)
            ToolRow(
              label: t.gdReps,
              control: StepperControl(
                btnSize: 40,
                value: '$_reps',
                onDec: () => setState(() => _reps = math.max(1, _reps - 1)),
                onInc: () => setState(() => _reps = math.min(30, _reps + 1)),
              ),
            ),
          ToolRow(
            label: t.goalDeadline,
            control: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () async {
                final now = DateTime.now();
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _due != null && _due!.isAfter(now) ? _due! : now.add(const Duration(days: 90)),
                  firstDate: now,
                  lastDate: now.add(const Duration(days: 365 * 3)),
                );
                if (picked != null && mounted) setState(() => _due = picked);
              },
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 40),
                  child: Center(
                    widthFactor: 1,
                    child: Text(_due == null ? t.goalNoDeadline : t.shortDateYear(_due!),
                        style: AppTheme.f(14, weight: FontWeight.w700, color: _due == null ? gc.textTertiary : gc.text)),
                  ),
                ),
                if (_due != null)
                  Semantics(
                    button: true,
                    label: t.goalNoDeadline,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => setState(() => _due = null),
                      child: SizedBox(width: 40, height: 40, child: Icon(PhosphorIconsRegular.x, size: 14, color: gc.textTertiary)),
                    ),
                  ),
              ]),
            ),
          ),
        ]),
      ],
    );
  }
}

class _RunGoalSheet extends StatefulWidget {
  const _RunGoalSheet({required this.next});

  final bool next;

  @override
  State<_RunGoalSheet> createState() => _RunGoalSheetState();
}

class _RunGoalSheetState extends State<_RunGoalSheet> {
  late double _km;
  int? _sec;
  late final _miles = fit.isMiFor('outdoor-run');

  @override
  void initState() {
    super.initState();
    final aim = (widget.next ? null : fit.runAim) ?? fit.runSpot ?? const RunAim(5);
    _km = aim.km;
    _sec = aim.sec;
  }

  int _guess(double km) => fit.runSecSpot(km) ?? (km * 420 / 60).round() * 60;

  void _time(bool on) => setState(() {
        if (on == (_sec != null)) return;
        if (on) _km = GoalState.runMarks.reduce((a, b) => (a - _km).abs() <= (b - _km).abs() ? a : b);
        _sec = on ? _guess(_km) : null;
      });

  @override
  Widget build(BuildContext context) {
    final sec = _sec;
    final view = fit.runView(RunAim(_km, sec: sec))!;
    final step = sec == null ? 0 : sec < 900 ? 15 : sec < 5400 ? 30 : 60;
    final unit = _miles ? kKmPerMile : 1.0;
    return _GoalFrame(
      title: t.gdRun,
      view: view,
      onSave: () => saveGoal(view),
      onRemove: fit.runAim == null ? null : () => fit.setRunAim(null),
      children: [
        _twoWays(t.gdTime, t.gdDistance, sec != null, _time),
        const SizedBox(height: 14),
        if (sec != null) ...[
          Wrap(alignment: WrapAlignment.center, spacing: 8, runSpacing: 8, children: [
            for (final k in GoalState.runMarks)
              PickChip(
                  label: distanceName(k),
                  on: (k - _km).abs() < 0.01,
                  onTap: () => setState(() {
                        _km = k;
                        _sec = _guess(k);
                      })),
          ]),
          const SizedBox(height: 14),
        ],
        ToolGroup([
          if (sec != null)
            ToolRow(
              label: t.gdTime,
              control: StepperControl(
                btnSize: 40,
                repeat: true,
                value: ltr(routeClock(sec)),
                onDec: () => setState(() => _sec = math.max((_km * 130).round(), sec - step)),
                onInc: () => setState(() => _sec = math.min(86400, sec + step)),
              ),
            )
          else
            ToolRow(
              label: t.gdDistance,
              control: StepperControl(
                btnSize: 40,
                repeat: true,
                value: runLength(_km),
                onDec: () => setState(() => _km = math.max(0.5 * unit, _km - 0.5 * unit)),
                onInc: () => setState(() => _km = math.min(100, _km + 0.5 * unit)),
              ),
            ),
        ]),
      ],
    );
  }
}

class _WeightGoalSheet extends StatefulWidget {
  const _WeightGoalSheet();

  @override
  State<_WeightGoalSheet> createState() => _WeightGoalSheetState();
}

class _WeightGoalSheetState extends State<_WeightGoalSheet> {
  late double _kg = fit.weightGoalKg > 0 ? fit.weightGoalKg : fit.weightSpot;

  void _bump(int dir) => setState(() => _kg = fit.fromDisplayWeight((fit.toDisplayWeight(_kg) * 2 + dir).round() / 2).clamp(25.0, 350.0));

  @override
  Widget build(BuildContext context) {
    final low = fit.lowestWeightAim;
    final safe = fit.weightAimSafe(_kg);
    return _GoalFrame(
      title: t.gdBody,
      view: safe ? fit.weightView(_kg) : null,
      note: safe
          ? null
          : low != null && fit.mayCutCalories
              ? t.gdTooLow(fit.weightLabel(low))
              : t.gdNoLoss,
      onSave: safe ? () => fit.setWeightGoal(_kg) : null,
      onRemove: fit.weightGoalKg > 0 ? () => fit.setWeightGoal(0) : null,
      children: [
        ToolGroup([
          ToolRow(
            label: t.weightGoalLabel,
            control: StepperControl(
              btnSize: 40,
              repeat: true,
              value: ltr(fit.weightLabel(_kg)),
              onDec: () => _bump(-1),
              onInc: () => _bump(1),
              onEdit: () async {
                final v = await askNumber(context, title: t.weightGoalTitle(fit.units), initial: fit.weightValue(_kg), decimal: true);
                if (v != null && v > 0 && mounted) setState(() => _kg = fit.fromDisplayWeight(v));
              },
            ),
          ),
        ]),
      ],
    );
  }
}
