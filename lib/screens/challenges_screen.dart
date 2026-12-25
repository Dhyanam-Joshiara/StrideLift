import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../l10n/l10n.dart';
import '../models/challenge.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/challenge_text.dart';
import '../widgets/glass.dart' show showAppSheet;
import '../widgets/ui_kit.dart';
import '../widgets/level_line.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/mission_card.dart' show MissionSection;
import 'split_screen.dart' show PickChip;

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    fit.settleChallenges();
    final plan = fit.currentPlan;
    final running = fit.runningChallenges;
    final side = lookSide(context);
    return KeyedSubtree(
      key: const PageStorageKey('challenges'),
      child: Ground(
        tone: GroundTone.track,
        pinned: t.challengesTitle,
        sheetPadding: EdgeInsets.fromLTRB(side, 18, side, 24),
        top: _top(context),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (fit.gamification) ...[const MissionSection(), const SizedBox(height: 14)],
          if (plan == null)
            _card(gc, t.chMonth, null, [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(t.chFirstWorkout,
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
              ),
            ])
          else ...[
            if (fit.goalsDone(plan) == plan.goals.length) _gold(gc),
            _card(gc, t.chMonth, t.hmGoals(fit.goalsDone(plan), plan.goals.length), [
              for (final (i, g) in plan.goals.indexed) ...[
                if (i > 0) Divider(height: 1, thickness: 1, color: gc.border),
                _goal(gc, plan, g),
              ],
            ]),
            if (fit.missionWeek != null) _note(gc, t.misBoth, top: 8),
          ],
          const SizedBox(height: 14),
          _heading(gc, t.chOwn),
          if (running.isEmpty) _note(gc, t.chEmpty),
          for (final c in running) _Running(c),
          if (!fit.canAddChallenge) _note(gc, t.chFull),
          if (fit.pastChallenges.isNotEmpty) ...[
            const SizedBox(height: 14),
            _heading(gc, t.chPast),
            for (final c in fit.pastChallenges) _past(context, gc, c),
          ],
        ]),
        bar: fit.canAddChallenge ? GoButton(label: t.chNew, onTap: () => showNewChallengeSheet(context)) : null,
      ),
    );
  }

  Widget _top(BuildContext context) {
    const tone = GroundTone.track;
    final v = fit.level;
    final words = Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      DisplayScale(
        child: FitTitle(levelName(v.level),
            style: AppTheme.f(24, weight: FontWeight.w800, color: tone.text, letterSpacing: -0.4, height: 1.15)),
      ),
      const SizedBox(height: 3),
      Text([levelLeft(v), if (!v.top) levelName(v.level + 1)].join(', '),
          style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
      const SizedBox(height: 10),
      LevelBar(share: v.share, height: 12, track: tone.deep),
    ]);
    final number = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Text(t.hmLevel, style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.2)),
      DisplayScale(
        child: Text('${v.level}',
            style: AppTheme.d(v.level > 9 ? 62 : 76, weight: FontWeight.w800, color: tone.text, letterSpacing: -2, height: 0.95)
                .copyWith(fontFeatures: kTabular)),
      ),
    ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(tone: tone, label: titleCase(t.back), icon: PhosphorIconsBold.caretLeft, onTap: () => fit.popRoute()),
        const SizedBox(width: 12),
        Expanded(
          child: Semantics(
              header: true,
              child: Text(t.challengesTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.25))),
        ),
      ]),
      if (fit.showsLevel)
        MergeSemantics(
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: () => showLevelSheet(context),
              child: Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(children: [number, const SizedBox(width: 18), Expanded(child: words)]),
              ),
            ),
          ),
        ),
    ]);
  }

  Widget _card(GymColors gc, String title, String? right, List<Widget> children) => Container(
        padding: const EdgeInsets.fromLTRB(14, 13, 14, 5),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
            Semantics(
                header: true, child: Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
            if (right != null)
              Text(right, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
          ]),
          const SizedBox(height: 4),
          ...children,
        ]),
      );

  Widget _heading(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
        child: Semantics(
            header: true, child: Text(text, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
      );

  Widget _note(GymColors gc, String text, {double top = 0}) => Padding(
        padding: EdgeInsets.fromLTRB(4, top, 4, 10),
        child: Text(text, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      );

  Widget _gold(GymColors gc) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: SoftCard(
          radius: 20,
          borderColor: gc.brass,
          padding: const EdgeInsets.all(14),
          child: Row(children: [
            Icon(PhosphorIconsFill.trophy, size: 24, color: gc.brass),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.chGold, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                Text(t.chGoldBody, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
          ]),
        ),
      );

  Widget _goal(GymColors gc, MonthPlan plan, MonthGoal g) {
    final done = fit.goalDone(plan, g);
    return MergeSemantics(
      child: Semantics(
        checked: done,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
              Text(goalTitle(g), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.3)),
              Row(mainAxisSize: MainAxisSize.min, children: [
                Flexible(
                  child: Text(goalProgress(plan, g),
                      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                ),
                if (done) ...[const SizedBox(width: 6), Icon(PhosphorIconsBold.check, size: 15, color: gc.sage)],
              ]),
            ]),
            const SizedBox(height: 7),
            _bar(gc, fit.goalValue(plan, g.kind) / g.target, done: done),
          ]),
        ),
      ),
    );
  }

  Widget _past(BuildContext context, GymColors gc, OwnChallenge c) {
    final result = fit.ownReached(c) ? t.chDone : t.chEnded;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(challengeName(c), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Text('$result · ${challengeProgress(c)}',
                  style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)),
            ]),
          ),
          _iconAction(gc, PhosphorIconsRegular.shareNetwork, t.chShare,
              () => unawaited(SharePlus.instance.share(ShareParams(text: t.chShareText(challengeName(c), result))))),
          _iconAction(gc, PhosphorIconsRegular.x, t.chRemove, () => _remove(context, c)),
        ]),
      ),
    );
  }
}

void _remove(BuildContext context, OwnChallenge c) {
  final back = fit.removeChallenge(c);
  showNotchToast(context, t.chRemoved,
      icon: PhosphorIconsRegular.x, accent: context.gc.textSecondary, action: t.undo, onTap: back);
}

Widget _bar(GymColors gc, double value, {bool done = false}) => ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: LinearProgressIndicator(
        value: value.clamp(0.0, 1.0),
        minHeight: 8,
        backgroundColor: gc.bgRaised2,
        valueColor: AlwaysStoppedAnimation<Color>(done ? gc.sage : gc.accent),
      ),
    );

Widget _iconAction(GymColors gc, IconData icon, String label, VoidCallback onTap) => Semantics(
      container: true,
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(dimension: 44, child: Icon(icon, size: 17, color: gc.textSecondary)),
      ),
    );

class _Running extends StatelessWidget {
  const _Running(this.c);

  final OwnChallenge c;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final reached = fit.ownReached(c);
    final today = todayDate();
    final left =
        DateTime.utc(c.end.year, c.end.month, c.end.day).difference(DateTime.utc(today.year, today.month, today.day)).inDays + 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(14, 6, 6, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: Text(challengeName(c), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text))),
            _iconAction(gc, PhosphorIconsRegular.x, t.chRemove, () => _remove(context, c)),
          ]),
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text('${challengeProgress(c)} · ${reached ? t.chDone : t.chDaysLeft(left)}',
                  style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
              const SizedBox(height: 7),
              _bar(gc, fit.ownValue(c) / c.target),
              if (c.metric == OwnMetric.habit) ...[
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(
                    child: GhostButton(
                      label: t.chUndoOne,
                      icon: PhosphorIconsRegular.arrowCounterClockwise,
                      onTap: () => fit.countHabit(c, -1),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GhostButton(
                      label: t.chPlusOne,
                      icon: PhosphorIconsBold.plus,
                      highlight: true,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        fit.countHabit(c, 1);
                      },
                    ),
                  ),
                ]),
              ],
              if (reached) ...[
                const SizedBox(height: 12),
                GhostButton(label: t.chMoveDone, icon: PhosphorIconsBold.check, onTap: () => fit.finishChallenge(c)),
              ],
            ]),
          ),
        ]),
      ),
    );
  }
}

Future<void> showNewChallengeSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const NewChallengeSheet(),
    );

class NewChallengeSheet extends StatefulWidget {
  const NewChallengeSheet({super.key});

  @override
  State<NewChallengeSheet> createState() => _NewChallengeSheetState();
}

class _NewChallengeSheetState extends State<NewChallengeSheet> {
  final _name = TextEditingController();
  bool _own = false;
  OwnMetric _metric = OwnMetric.workouts;
  int _days = 7;
  late int _target = ownDefaultTarget(_metric, _days);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _set({OwnMetric? metric, int? days}) => setState(() {
        _metric = metric ?? _metric;
        _days = days ?? _days;
        _target = ownDefaultTarget(_metric, _days).clamp(1, ownMaxTarget(_metric, _days));
      });

  void _bump(int dir) => setState(() {
        final step = ownStep(_metric);
        _target = (_target + dir * step).clamp(step == 1 ? 1 : step, ownMaxTarget(_metric, _days));
      });

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return AppSheet(children: [
      SheetTitle(t.chNew),
      const SizedBox(height: 14),
      Center(
        child: FittedBox(
          child: SegToggle([
            SegOption(t.chPick, !_own, () => setState(() => _own = false)),
            SegOption(t.chMakeOwn, _own, () => setState(() => _own = true)),
          ]),
        ),
      ),
      const SizedBox(height: 16),
      if (!_own)
        OptionGroup([
          for (final (i, idea) in kChallengeIdeas.indexed)
            if (fit.metricOffered(idea.metric))
              OptionItem(
                ideaName(i),
                detail: t.chDaysN(idea.days),
                onTap: () {
                  fit.addChallenge(idea.metric, target: idea.target, days: idea.days, idea: i);
                  Navigator.of(context).pop();
                },
              ),
        ])
      else ...[
        TextField(
          controller: _name,
          maxLength: 40,
          style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text),
          cursorColor: gc.accent,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(
            counterText: '',
            hintText: t.chName,
            hintStyle: AppTheme.f(15, weight: FontWeight.w500, color: gc.textTertiary),
            filled: true,
            fillColor: gc.bgRaised2,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
          ),
        ),
        const SizedBox(height: 14),
        _label(gc, t.chWhat),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final m in OwnMetric.values)
            if (fit.metricOffered(m)) PickChip(label: metricName(m), on: m == _metric, onTap: () => _set(metric: m)),
        ]),
        const SizedBox(height: 14),
        _label(gc, t.chLength),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final d in kChallengeDays) PickChip(label: t.chDaysN(d), on: d == _days, onTap: () => _set(days: d)),
        ]),
        const SizedBox(height: 14),
        _label(gc, t.chTarget),
        Center(
          child: StepperControl(
            value: metricAmount(_metric, _target),
            minWidth: 120,
            btnSize: 44,
            onDec: () => _bump(-1),
            onInc: () => _bump(1),
          ),
        ),
        const SizedBox(height: 18),
        GoButton(
          label: t.chStart,
          onTap: () {
            fit.addChallenge(_metric, target: _target, days: _days, name: _name.text);
            Navigator.of(context).pop();
          },
        ),
      ],
    ]);
  }

  Widget _label(GymColors gc, String text) => Padding(
        padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
        child: Text(text, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
      );
}
