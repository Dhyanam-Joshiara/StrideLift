import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/ui_kit.dart';
import 'social_join.dart';
import 'social_parts.dart';
import 'social_sheets.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  Social get _s => Social.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => unawaited(_s.refresh()));
  }

  Future<void> _run(Future<SocialError?> work, {String? good}) async {
    final e = await work;
    if (mounted) socialSaid(context, e, good: good);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: _s,
        builder: (context, _) => SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: () => _s.refresh(force: true),
            child: ListView(
              key: const PageStorageKey('friends'),
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.fromLTRB(20, 12, 20, 40 + MediaQuery.paddingOf(context).bottom),
              children: [
                ScreenHeader(title: t.socFriends, onBack: fit.popRoute, titleSize: 22, actions: [
                  if (_s.joined && !_s.leaving)
                    RoundAction(
                      label: t.socSettings,
                      onTap: () => showSocialSettings(context),
                      child: Icon(PhosphorIconsRegular.gearSix, size: 19, color: context.gc.text),
                    ),
                ]),
                const SizedBox(height: 20),
                if (!_s.available)
                  SocialNote(t.socErrSetup)
                else if (!_s.joined)
                  const SocialJoin()
                else if (_s.leaving) ...[
                  SocialNote(t.socLeavingBody),
                  const SizedBox(height: 14),
                  WorkingButton(
                      label: t.socTryAgain,
                      working: _s.busy('delete'),
                      onTap: () => _run(_s.deleteAccount(), good: t.socDeleted)),
                ] else
                  ..._page(context),
              ],
            ),
          ),
        ),
      );

  List<Widget> _page(BuildContext context) {
    final gc = context.gc;
    final heading = AppTheme.f(17, weight: FontWeight.w800, color: gc.text);
    final accepted = _s.accepted;
    final mine = ownCard();
    final trouble = _s.problem;
    return [
      if (_s.needsSignIn) ...[
        SocialNote(t.socSignInAgain, action: t.socSignIn, onTap: () => _run(_s.signInAgain())),
        const SizedBox(height: 14),
      ] else if (trouble != null) ...[
        SocialNote(socialProblemText(trouble), icon: PhosphorIconsRegular.cloudSlash),
        const SizedBox(height: 14),
      ],
      for (final f in _s.incoming) ...[_request(context, f), const SizedBox(height: 12)],
      if (accepted.isEmpty)
        SoftCard(
          borderColor: Colors.transparent,
          child: Column(children: [
            Icon(PhosphorIconsRegular.usersThree, size: 38, color: gc.accent),
            const SizedBox(height: 12),
            Text(t.socEmptyTitle, textAlign: TextAlign.center, style: heading),
            const SizedBox(height: 6),
            Text(t.socEmptyBody,
                textAlign: TextAlign.center,
                style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          ]),
        )
      else
        SoftCard(
          borderColor: Colors.transparent,
          padding: const EdgeInsets.fromLTRB(16, 16, 10, 8),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Wrap(crossAxisAlignment: WrapCrossAlignment.end, spacing: 8, children: [
              Text(t.socThisWeek, style: heading),
              Text(t.socWeekHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ]),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: MetricChips(value: _s.board, onPick: _s.setBoard),
            ),
            const SizedBox(height: 8),
            Leaderboard(
              rows: [
                (uid: _s.uid, name: _s.name, color: _s.color, value: mine.value(_s.board), unread: 0, me: true),
                for (final f in accepted)
                  (
                    uid: f.uid,
                    name: f.name,
                    color: f.card.color,
                    value: f.card.value(_s.board),
                    unread: _s.unreadFriend(f),
                    me: false
                  ),
              ],
              text: (n) => metricValue(_s.board, n),
              onTap: (r) => r.me ? showSocialSettings(context) : showFriendSheet(context, r.uid),
              onChat: (r) {
                final f = _s.friend(r.uid);
                if (f != null) goFriendChat(f);
              },
            ),
          ]),
        ),
      const SizedBox(height: 12),
      PrimaryButton(label: t.socAdd, onTap: () => showAddFriend(context)),
      for (final f in _s.outgoing) ...[
        const SizedBox(height: 12),
        SoftCard(
          padding: const EdgeInsets.fromLTRB(16, 8, 4, 8),
          child: Row(children: [
            SocialAvatar(f.name, f.card.color),
            const SizedBox(width: 12),
            Expanded(child: _twoLines(gc, someName(f.name), t.socWaiting)),
            IconSpot(icon: PhosphorIconsRegular.x, label: t.socTakeBack, onTap: () => _run(_s.decline(f))),
          ]),
        ),
      ],
      const SizedBox(height: 28),
      Text(t.socGroups, style: heading),
      const SizedBox(height: 12),
      if (_s.groups.isNotEmpty) ...[
        OptionGroupCard(children: [
          for (final g in _s.groups)
            Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => goGroup(g),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
                  child: Row(children: [
                    Icon(PhosphorIconsRegular.usersThree, size: 22, color: gc.accent),
                    const SizedBox(width: 14),
                    Expanded(child: _twoLines(gc, g.name, t.socGroupMembers(g.count))),
                    if (_s.unreadGroup(g) > 0) CountBadge(_s.unreadGroup(g)),
                    const SizedBox(width: 8),
                    Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textTertiary),
                  ]),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 12),
      ],
      Row(children: [
        Expanded(
            child: GhostButton(
                label: t.socGroupNew, icon: PhosphorIconsRegular.plus, onTap: () => showNewGroup(context))),
      ]),
      const SizedBox(height: 8),
      Row(children: [
        Expanded(
            child: GhostButton(
                label: t.socGroupJoin, icon: PhosphorIconsRegular.signIn, onTap: () => showJoinGroup(context))),
      ]),
      if (_s.chat) ...[
        const SizedBox(height: 18),
        Text(t.socChatNote,
            textAlign: TextAlign.center,
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
      ],
    ];
  }

  Widget _twoLines(GymColors gc, String a, String b) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
          const SizedBox(height: 2),
          Text(b, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
        ],
      );

  Widget _request(BuildContext context, Friend f) {
    final gc = context.gc;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 14),
      child: Column(children: [
        Row(children: [
          SocialAvatar(f.name, f.card.color),
          const SizedBox(width: 12),
          Expanded(child: _twoLines(gc, someName(f.name), t.socWantsIn)),
          IconSpot(
              icon: PhosphorIconsRegular.dotsThree,
              label: '${t.socMore}, ${someName(f.name)}',
              onTap: () => showPersonMenu(context, f.uid, f.name)),
        ]),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: Row(children: [
            Expanded(
                child: PrimaryButton(
                    label: t.socDecline,
                    height: 46,
                    bg: gc.bgRaised2,
                    fg: gc.text,
                    onTap: () => _run(_s.decline(f)))),
            const SizedBox(width: 8),
            Expanded(
                child: PrimaryButton(
                    label: t.socAcceptYes,
                    height: 46,
                    onTap: () => _run(_s.accept(f), good: t.socNowFriends(someName(f.name))))),
          ]),
        ),
      ]),
    );
  }
}

class OptionGroupCard extends StatelessWidget {
  const OptionGroupCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SoftCard(
        padding: EdgeInsets.zero,
        borderColor: Colors.transparent,
        child: Column(children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: context.gc.border),
            children[i],
          ],
        ]),
      );
}
