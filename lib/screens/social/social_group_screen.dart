import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../services/social/social.dart';
import '../../services/social/social_stand.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/glass.dart';
import '../../widgets/look/ground.dart';
import '../../widgets/look/look_kit.dart';
import '../../widgets/look/race_lanes.dart';
import '../../widgets/ui_kit.dart';
import '../split_screen.dart' show PickChip;
import 'social_home.dart';
import 'social_parts.dart';
import 'social_sheets.dart';

class SocialGroupScreen extends StatefulWidget {
  const SocialGroupScreen({super.key});

  @override
  State<SocialGroupScreen> createState() => _SocialGroupScreenState();
}

class _SocialGroupScreenState extends State<SocialGroupScreen> {
  final _id = openGroupId ?? '';

  Social get _s => Social.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_load()));
  }

  Future<void> _load() async {
    final e = await _s.openGroup(_id);
    if (!mounted) return;
    if (_s.group(_id) == null) {
      if (e != null) socialSaid(context, e);
      return fit.popRoute(fallback: 'friends');
    }
    if (e != null && _s.problem == null) socialSaid(context, e);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _s,
        builder: (context, _) {
          final g = _s.group(_id);
          final gc = context.gc;
          final trouble = _s.problem;
          return Ground(
            tone: GroundTone.club,
            pinned: g?.name,
            onRefresh: _load,
            top: _top(context, g),
            sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (trouble != null) ...[
                SocialNote(socialProblemText(trouble), icon: PhosphorIconsRegular.cloudSlash),
                const SizedBox(height: 14),
              ],
              if (g != null) ..._body(context, gc, g),
            ]),
          );
        },
      );

  Stand _stand(SocialGroup g) {
    final own = ownCard();
    return standOf(_s.board, [
      for (final m in g.members)
        (
          uid: m.uid,
          name: m.uid == _s.uid ? _s.name : m.card.name,
          color: m.uid == _s.uid ? _s.color : m.card.color,
          value: m.uid == _s.uid
              ? (_s.shared.contains(_s.board.name) ? own.value(_s.board) : null)
              : m.card.value(_s.board),
          me: m.uid == _s.uid,
        ),
    ]);
  }

  Widget _top(BuildContext context, SocialGroup? g) {
    const tone = GroundTone.club;
    final stand = g == null || g.members.isEmpty ? null : _stand(g);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(tone: tone, label: titleCase(t.back), icon: PhosphorIconsBold.caretLeft, onTap: fit.popRoute),
        const SizedBox(width: 12),
        Expanded(
          child: g == null
              ? const SizedBox.shrink()
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Semantics(
                      header: true,
                      child: Text(g.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.25))),
                  Text(t.socGroupMembers(g.count),
                      style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
                ]),
        ),
        if (g != null)
          GroundButton(tone: tone, label: t.socMore, icon: PhosphorIconsBold.dotsThree, onTap: () => _menu(context, g)),
      ]),
      if (g != null && stand != null) ...[
        const SizedBox(height: 14),
        if (!stand.alone) ...[
          MergeSemantics(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              DisplayScale(
                child: FitTitle(stand.counts ? placeText(stand) : t.socThisWeek,
                    style: AppTheme.f(stand.counts ? 34 : 26,
                        weight: FontWeight.w800, color: tone.text, letterSpacing: -0.8, height: 1.05)),
              ),
              const SizedBox(height: 4),
              Text(standText(stand), style: AppTheme.f(16, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
            ]),
          ),
          const SizedBox(height: 14),
        ],
        ClubMetrics(value: _s.board, onPick: _s.setBoard),
        const SizedBox(height: 14),
        RaceLanes(
          tone: tone,
          racers: [...racersOf(stand, g.members.length), if (stand.rows.length < 3) ...openLanes(3 - stand.rows.length)],
          onTap: (r) => r.open ? unawaited(_invite(context, g)) : _person(context, g, r.id, r.name),
        ),
        const SizedBox(height: 4),
      ],
    ]);
  }

  Future<void> _invite(BuildContext context, SocialGroup g) => showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => AppSheet(children: [
          SheetTitle(t.socGroupCode, subtitle: t.socGroupShareNote),
          const SizedBox(height: 18),
          InvitePanel(code: g.code, invite: groupInvite(g)),
        ]),
      );

  List<Widget> _body(BuildContext context, GymColors gc, SocialGroup g) {
    final heading = AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3);
    final unread = _s.unreadGroup(g);
    return [
      if (_s.chat) ...[
        Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: () => goGroupChat(g),
            child: Container(
              constraints: const BoxConstraints(minHeight: 58),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
              child: Row(children: [
                Icon(PhosphorIconsRegular.chatsCircle, size: 26, color: gc.accent),
                const SizedBox(width: 12),
                Expanded(child: Text(t.socGroupChat, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text))),
                if (unread > 0) CountBadge(unread),
                const SizedBox(width: 8),
                Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
              ]),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
      ..._challenge(context, g),
      const SizedBox(height: 12),
      Text(t.socGroupCode, style: heading),
      const SizedBox(height: 10),
      CodeCard(code: g.code, invite: groupInvite(g)),
    ];
  }

  void _person(BuildContext context, SocialGroup g, String who, String name) {
    if (who == _s.uid) return;
    if (_s.friend(who)?.on == true && g.owner != _s.uid) return showFriendSheet(context, who);
    unawaited(showPersonMenu(context, who, name, inside: g, canKick: g.owner == _s.uid));
  }

  List<Widget> _challenge(BuildContext context, SocialGroup g) {
    final gc = context.gc;
    final c = g.challenge;
    final owner = g.owner == _s.uid;
    final heading = AppTheme.f(17, weight: FontWeight.w800, color: gc.text);
    if (c == null) {
      if (!owner) return const [];
      return [
        Row(children: [
          Expanded(
            child: GhostButton(
                label: t.socChallengeNew,
                icon: PhosphorIconsRegular.flagCheckered,
                onTap: () => showChallengeSheet(context, g)),
          ),
        ]),
        const SizedBox(height: 12),
      ];
    }
    final over = c.over(todayDate());
    final rows = ranked([
      for (final m in g.members)
        (
          uid: m.uid,
          name: m.uid == _s.uid ? _s.name : m.card.name,
          color: m.uid == _s.uid ? _s.color : m.card.color,
          value: m.challenge == c.id ? m.score : (_shares(m, c.metric) ? 0 : null),
          unread: 0,
          me: m.uid == _s.uid
        ),
    ]);
    final top = rows.isEmpty ? 0 : (rows.first.value ?? 0);
    final goal = c.race ? top : c.target;
    return [
      SoftCard(
        borderColor: Colors.transparent,
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(
              c.race ? t.socChallengeMost(metricName(c.metric)) : t.socChallengeReach(metricValue(c.metric, c.target)),
              style: heading),
          const SizedBox(height: 2),
          Text(over ? t.socChallengeOver(t.shortDate(c.end)) : t.socChallengeUntil(t.shortDate(c.end)),
              style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
          for (final r in rows) ...[
            const SizedBox(height: 14),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Text(r.me ? t.socYou : someName(r.name),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
              ),
              const SizedBox(width: 10),
              if (!c.race && r.value != null && r.value! >= c.target)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 5, top: 1),
                  child: Icon(PhosphorIconsFill.checkCircle, size: 16, color: gc.sage),
                ),
              Text(r.value == null ? t.socNotShared : metricValue(c.metric, r.value!),
                  style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
            ]),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: ExcludeSemantics(
                child: LinearProgressIndicator(
                  value: goal <= 0 || r.value == null ? 0 : (r.value! / goal).clamp(0.0, 1.0).toDouble(),
                  minHeight: 7,
                  color: r.me ? gc.ember : gc.accent,
                  backgroundColor: gc.bgRaised2,
                ),
              ),
            ),
          ],
          if (owner) ...[
            const SizedBox(height: 8),
            Center(
              child: over
                  ? LinkButton(t.socChallengeReplace, onTap: () => showChallengeSheet(context, g))
                  : LinkButton(t.socChallengeEnd, onTap: () async {
                      final ok = await askConfirm(context,
                          title: t.socChallengeEnd, body: t.socChallengeEndBody, confirmLabel: t.socChallengeEnd, danger: true);
                      if (!ok) return;
                      final e = await _s.setChallenge(g, null);
                      if (context.mounted) socialSaid(context, e);
                    }),
            ),
          ],
        ]),
      ),
      const SizedBox(height: 12),
    ];
  }

  bool _shares(GroupMember m, SocialMetric metric) => m.card.value(metric) != null;

  void _menu(BuildContext context, SocialGroup g) {
    final owner = g.owner == _s.uid;
    unawaited(showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        Future<void> run(Future<SocialError?> work) async {
          Navigator.of(sheet).pop();
          final e = await work;
          if (!context.mounted) return;
          if (socialSaid(context, e) && _s.group(g.id) == null) fit.popRoute(fallback: 'friends');
        }

        return AppSheet(children: [
          SheetTitle(g.name),
          const SizedBox(height: 18),
          OptionGroup([
            if (owner)
              OptionItem(t.socGroupRename, icon: PhosphorIconsRegular.pencilSimple, onTap: () async {
                final name = await askText(sheet, title: t.socGroupRename, initial: g.name);
                if (name != null && sheet.mounted) await run(_s.renameGroup(g, name));
              })
            else
              OptionItem(t.socReport, icon: PhosphorIconsRegular.flag, onTap: () async {
                Navigator.of(sheet).pop();
                await showReportSheet(context, who: g.owner, place: 'groups/${g.id}', text: g.name);
              }),
            OptionItem(t.socGroupLeave, icon: PhosphorIconsRegular.signOut, onTap: () async {
              final ok = await askConfirm(sheet,
                  title: t.socGroupLeaveTitle(g.name),
                  body: owner && g.count > 1 ? t.socGroupLeaveOwner : (owner ? t.socGroupDeleteBody : t.socGroupLeaveBody),
                  confirmLabel: t.socGroupLeave,
                  danger: true);
              if (ok && sheet.mounted) await run(_s.leaveGroup(g));
            }),
            if (owner)
              OptionItem(t.socGroupDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
                final ok = await askConfirm(sheet,
                    title: t.socGroupDeleteTitle(g.name),
                    body: t.socGroupDeleteBody,
                    confirmLabel: t.socGroupDelete,
                    danger: true);
                if (ok && sheet.mounted) await run(_s.closeGroup(g));
              }),
          ]),
        ]);
      },
    ));
  }
}

void showChallengeSheet(BuildContext context, SocialGroup g) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ChallengeSheet(g),
    );

class _ChallengeSheet extends StatefulWidget {
  const _ChallengeSheet(this.group);

  final SocialGroup group;

  @override
  State<_ChallengeSheet> createState() => _ChallengeSheetState();
}

class _ChallengeSheetState extends State<_ChallengeSheet> {
  static const _metrics = [SocialMetric.workouts, SocialMetric.minutes, SocialMetric.km];

  SocialMetric _metric = SocialMetric.workouts;
  bool _race = false;
  int _weeks = 2;
  late int _target = _usual;

  int get _step => switch (_metric) { SocialMetric.minutes => 30, SocialMetric.km => 5, _ => 1 };

  int get _usual => _weeks * switch (_metric) { SocialMetric.minutes => 120, SocialMetric.km => 10, _ => 3 };

  Future<void> _start() async {
    final from = todayDate();
    final e = await Social.instance.setChallenge(
        widget.group,
        GroupChallenge(
            id: newId(), metric: _metric, race: _race, target: _target, start: from, end: shiftDays(from, _weeks * 7 - 1)));
    if (mounted && socialSaid(context, e)) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final label = AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary);
    return ListenableBuilder(
      listenable: Social.instance,
      builder: (context, _) => AppSheet(children: [
        SheetTitle(t.socChallengeNew),
        const SizedBox(height: 18),
        MetricChips(
            value: _metric,
            options: _metrics,
            onPick: (m) => setState(() {
                  _metric = m;
                  _target = _usual;
                })),
        const SizedBox(height: 16),
        Wrap(spacing: 8, runSpacing: 8, children: [
          PickChip(label: t.socChallengeKindReach, on: !_race, onTap: () => setState(() => _race = false)),
          PickChip(label: t.socChallengeKindMost, on: _race, onTap: () => setState(() => _race = true)),
        ]),
        if (!_race) ...[
          const SizedBox(height: 18),
          Text(t.socChallengeTarget, style: label),
          const SizedBox(height: 10),
          Center(
            child: FittedBox(
              child: StepperControl(
                value: metricValue(_metric, _target),
                minWidth: 120,
                btnSize: 48,
                btnRadius: 14,
                fontSize: 20,
                onDec: () => setState(() => _target = (_target - _step).clamp(_step, 100000)),
                onInc: () => setState(() => _target = (_target + _step).clamp(_step, 100000)),
              ),
            ),
          ),
        ],
        const SizedBox(height: 18),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final n in const [1, 2, 4])
            PickChip(
                label: t.socChallengeWeeks(n),
                on: _weeks == n,
                onTap: () => setState(() {
                      _weeks = n;
                      _target = _usual;
                    })),
        ]),
        const SizedBox(height: 20),
        WorkingButton(
            label: t.socChallengeStart, onTap: _start, working: Social.instance.busy('group/${widget.group.id}')),
      ]),
    );
  }
}
