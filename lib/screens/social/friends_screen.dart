import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../services/drive_backup.dart';
import '../../services/social/social.dart';
import '../../services/social/social_stand.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../../widgets/look/ground.dart';
import '../../widgets/look/look_icon.dart';
import '../../widgets/look/look_kit.dart';
import '../../widgets/look/race_lanes.dart';
import '../../widgets/ui_kit.dart';
import 'social_feed.dart';
import 'social_home.dart';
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

  String _account = '';
  bool _people = false;

  Future<void> _look() async {
    final found = await _s.googleEmail();
    if (mounted && found != _account) setState(() => _account = found);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_s.refresh());
      if (DriveBackup.instance.connected) unawaited(_look());
    });
  }

  Future<void> _run(Future<SocialError?> work, {String? good}) async {
    final e = await work;
    if (mounted) socialSaid(context, e, good: good);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([_s, fit, DriveBackup.instance]),
        builder: (context, _) {
          if (_s.available && !_s.joined) return const SocialJoin();
          if (!_people && _s.newPosts > 0) WidgetsBinding.instance.addPostFrameCallback((_) => _s.seenFeed());
          final open = _s.available && !_s.leaving;
          final stand = open ? friendStand() : null;
          return Ground(
            key: const PageStorageKey('friends'),
            tone: GroundTone.club,
            pinned: t.socFriends,
            onRefresh: () => _s.refresh(force: true),
            top: _top(context, stand),
            sheet: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: !_s.available
                  ? [SocialNote(t.socErrSetup)]
                  : _s.leaving
                      ? [
                          SocialNote(t.socLeavingBody),
                          const SizedBox(height: 14),
                          WorkingButton(
                              label: t.socTryAgain,
                              working: _s.busy('delete'),
                              onTap: () => _run(_s.deleteAccount(), good: t.socDeleted)),
                        ]
                      : _page(context),
            ),
            bar: open ? stand!.alone || _people
                    ? GoButton(label: stand.alone ? t.socInviteOne : t.socAdd, onTap: () => showAddFriend(context))
                    : GoButton(label: t.socPostGoNew, icon: PhosphorIconsBold.plus, onTap: () => showPostSheet(context)) : null,
          );
        },
      );

  Widget _top(BuildContext context, Stand? stand) {
    const tone = GroundTone.club;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(tone: tone, label: titleCase(t.back), icon: PhosphorIconsBold.caretLeft, onTap: fit.popRoute),
        const SizedBox(width: 12),
        Expanded(
          child: Semantics(
              header: true,
              child: Text(t.socFriends, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.25))),
        ),
        if (stand != null)
          GroundButton(
              tone: tone, label: t.socSettings, icon: PhosphorIconsRegular.gearSix, onTap: () => showSocialSettings(context)),
      ]),
      if (stand != null) ...[
        const SizedBox(height: 14),
        MergeSemantics(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            DisplayScale(
              child: FitTitle(stand.counts ? placeText(stand) : t.socRaceTitle,
                  style: AppTheme.f(stand.counts ? 38 : 26,
                      weight: FontWeight.w800, color: tone.text, letterSpacing: -0.8, height: 1.05)),
            ),
            const SizedBox(height: 4),
            Text(standText(stand), style: AppTheme.f(16, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
          ]),
        ),
        const SizedBox(height: 14),
        if (stand.alone || _people) ...[ClubMetrics(value: _s.board, onPick: _s.setBoard), const SizedBox(height: 14)],
        RaceLanes(
          tone: tone,
          racers: [...racersOf(stand, _people ? 6 : 3), if (stand.rows.length < 3) ...openLanes(3 - stand.rows.length)],
          onTap: (r) => r.me
              ? showSocialSettings(context)
              : r.open
                  ? showAddFriend(context)
                  : showFriendSheet(context, r.id),
        ),
        const SizedBox(height: 4),
      ],
    ]);
  }

  List<Widget> _page(BuildContext context) {
    final gc = context.gc;
    final heading = AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3);
    final accepted = _s.accepted;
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
      if (accepted.isNotEmpty) ...[
        _tabs(gc),
        const SizedBox(height: 14),
      ],
      if (accepted.isNotEmpty && !_people) ...[
        const FeedList(),
      ] else
        ..._peoplePart(context, gc, heading, accepted),
    ];
  }

  Widget _tabs(GymColors gc) {
    Widget tab(String label, bool people) {
      final on = _people == people;
      return Expanded(
        child: Semantics(
          button: true,
          selected: on,
          child: Pressable(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _people = people);
            },
            child: Container(
              constraints: const BoxConstraints(minHeight: 44),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: on ? gc.ember : null, borderRadius: BorderRadius.circular(22)),
              child: Text(label,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(15, weight: FontWeight.w700, color: on ? gc.onEmber : gc.text, height: 1.2)),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(26)),
      child: Row(children: [tab(t.socTabFeed, false), tab(t.socTabPeople, true)]),
    );
  }

  List<Widget> _peoplePart(BuildContext context, GymColors gc, TextStyle heading, List<Friend> accepted) {
    return [
      if (_offersBackup) ...[_backup(gc), const SizedBox(height: 18)],
      if (accepted.isNotEmpty || _s.outgoing.isNotEmpty) ...[
        Text(t.socYourFriends, style: heading),
        const SizedBox(height: 10),
        _card(gc, [
          for (final f in accepted) _friend(context, gc, f),
          for (final f in _s.outgoing) _waiting(gc, f),
        ]),
        const SizedBox(height: 24),
      ] else ...[
        CodeCard(code: _s.code, invite: friendInvite(), hint: t.socCodeHint),
        const SizedBox(height: 24),
      ],
      Text(t.socGroups, style: heading),
      const SizedBox(height: 10),
      _card(gc, [
        for (final g in _s.groups) _group(gc, g),
        _action(gc, PhosphorIconsBold.plus, t.socGroupNew, () => showNewGroup(context)),
        _action(gc, PhosphorIconsBold.signIn, t.socGroupJoin, () => showJoinGroup(context)),
      ]),
      if (_s.chat) ...[
        const SizedBox(height: 16),
        Text(t.socChatNote,
            textAlign: TextAlign.center,
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
      ],
    ];
  }

  bool get _elsewhere {
    final b = DriveBackup.instance;
    return b.connected && _account.isNotEmpty && b.email.isNotEmpty && b.email.toLowerCase() != _account.toLowerCase();
  }

  bool get _offersBackup =>
      DriveBackup.instance.supported &&
      (!DriveBackup.instance.connected || _elsewhere) &&
      !_s.backupHidden &&
      _s.active;

  Widget _backup(GymColors gc) => Container(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 10),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Expanded(
            child: Semantics(
              button: true,
              child: Pressable(
                scale: 0.98,
                onTap: () {
                  if (!DriveBackup.instance.busy) unawaited(backUpToSameAccount(context));
                },
                child: Row(children: [
                  DriveBackup.instance.busy
                      ? SizedBox.square(
                          dimension: 28,
                          child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember)))
                      : Icon(PhosphorIconsRegular.cloudArrowUp, size: 28, color: gc.accent),
                  const SizedBox(width: 12),
                  Expanded(child: _twoLines(gc, t.socBackupRow,
                      _elsewhere ? t.socBackupNow(DriveBackup.instance.email) : t.socBackupShort, wrap: true)),
                ]),
              ),
            ),
          ),
          IconSpot(icon: PhosphorIconsRegular.x, label: t.socBackupHide, onTap: _s.hideBackup),
        ]),
      );

  Widget _card(GymColors gc, List<Widget> rows) => Container(
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, w) in rows.indexed) ...[
            if (i > 0) Divider(height: 1, thickness: 1, indent: 14, endIndent: 14, color: gc.border),
            w,
          ],
        ]),
      );

  Widget _friend(BuildContext context, GymColors gc, Friend f) {
    final said = [
      for (final m in const [SocialMetric.workouts, SocialMetric.streak])
        if (f.card.value(m) case final v? when m == SocialMetric.workouts || v > 0)
          m == SocialMetric.streak ? t.socStreakOf(metricValue(m, v)) : metricValue(m, v),
    ].join(', ');
    final unread = _s.unreadFriend(f);
    final name = someName(f.name);
    return Row(children: [
      Expanded(
        child: Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: () => showFriendSheet(context, f.uid),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 4, 11),
              child: Row(children: [
                SocialAvatar(f.name, f.card.color),
                const SizedBox(width: 12),
                Expanded(child: _twoLines(gc, name, said.isEmpty ? t.socNotShared : said, wrap: true)),
              ]),
            ),
          ),
        ),
      ),
      if (_s.chat)
        IconSpot(
            icon: PhosphorIconsRegular.handsClapping, label: '${t.socCheerSend}, $name', onTap: () => showCheers(context, f)),
      IconSpot(
        icon: _s.chat
            ? (unread > 0 ? PhosphorIconsFill.chatCircle : PhosphorIconsRegular.chatCircle)
            : (unread > 0 ? PhosphorIconsFill.handsClapping : PhosphorIconsRegular.handsClapping),
        label: '${_s.chat ? t.socMessage : t.socCheers}, $name',
        count: unread,
        onTap: () => goFriendChat(f),
      ),
      const SizedBox(width: 4),
    ]);
  }

  Widget _waiting(GymColors gc, Friend f) => Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8),
        child: Row(children: [
          SocialAvatar(f.name, f.card.color),
          const SizedBox(width: 12),
          Expanded(child: _twoLines(gc, someName(f.name), t.socWaiting)),
          IconSpot(icon: PhosphorIconsRegular.x, label: t.socTakeBack, onTap: () => _run(_s.decline(f))),
        ]),
      );

  Widget _group(GymColors gc, SocialGroup g) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () => goGroup(g),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 12),
            child: Row(children: [
              const LookIcon(LookIcons.friends, size: 28),
              const SizedBox(width: 12),
              Expanded(child: _twoLines(gc, g.name, t.socGroupMembers(g.count))),
              if (_s.unreadGroup(g) > 0) CountBadge(_s.unreadGroup(g)),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textSecondary),
            ]),
          ),
        ),
      );

  Widget _action(GymColors gc, IconData icon, String label, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(children: [
              SizedBox(width: 28, child: Icon(icon, size: 18, color: gc.accent)),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.accent, height: 1.25))),
            ]),
          ),
        ),
      );

  Widget _twoLines(GymColors gc, String a, String b, {bool wrap = false}) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a,
              maxLines: wrap ? null : 1,
              overflow: wrap ? null : TextOverflow.ellipsis,
              style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          const SizedBox(height: 2),
          Text(b, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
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
