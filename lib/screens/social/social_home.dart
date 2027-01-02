import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/home_day.dart';
import '../../models/profile.dart' show kDefaultName;
import '../../models/workout.dart';
import '../../services/drive_backup.dart';
import '../../services/drive_client.dart' show DriveProblem;
import '../../services/social/social.dart';
import '../../services/social/social_stand.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../../widgets/drive_backup_sheet.dart' show driveProblemText;
import '../../widgets/liquid_notch.dart';
import '../../widgets/look/ground.dart';
import '../../widgets/look/look_icon.dart';
import '../../widgets/look/look_kit.dart';
import '../../widgets/look/race_lanes.dart';
import '../../widgets/tour_target.dart';
import '../../widgets/ui_kit.dart';
import 'social_feed.dart';
import 'social_parts.dart';
import 'social_sheets.dart';

Stand friendStand([SocialMetric? metric]) {
  final s = Social.instance;
  final m = metric ?? s.board;
  return standOf(m, [
    (uid: s.uid, name: s.name, color: s.color, value: s.shared.contains(m.name) ? ownCard().value(m) : null, me: true),
    for (final f in s.accepted) (uid: f.uid, name: f.name, color: f.card.color, value: f.card.value(m), me: false),
  ]);
}

String placeText(Stand s) => t.socPlace(ordinal(s.place), s.of);

String standText(Stand s) {
  if (Social.instance.needsSignIn) return t.socSignInAgain;
  if (s.alone) return t.socHookAlone;
  if (s.rows.any((r) => r.me && r.value == null)) return t.socHookHidden;
  if (s.of < 2) return t.socHookOnly;
  if (s.fresh) return t.socHookFresh;
  if (s.gap > 0) return t.socHookGap(metricValue(s.metric, s.gap), someName(s.next));
  return s.tied ? t.socHookTie(someName(s.next)) : t.socHookLead;
}

List<Racer> racersOf(Stand s, int count) => [
      for (final r in s.shown(count))
        Racer(
          id: r.uid,
          name: r.me ? t.socYou : someName(r.name),
          mark: r.name.isEmpty ? null : r.name.characters.first.toUpperCase(),
          detail: r.value == null ? t.socNotShared : metricValue(s.metric, r.value!),
          color: kSocialColors[r.color.clamp(0, 7)],
          share: s.share(r),
          me: r.me,
        ),
    ];

String get _ownMark {
  final name = fit.profile.name == kDefaultName ? t.socYou : tidyName(fit.profile.name);
  return (name.isEmpty ? t.socYou : name).characters.first.toUpperCase();
}

List<Racer> get exampleRacers => [
      Racer(id: '1', name: 'Asha', detail: metricValue(SocialMetric.workouts, 4), color: kSocialColors[4], share: 1),
      Racer(id: '2', name: t.socYou, mark: _ownMark, detail: metricValue(SocialMetric.workouts, 3), color: kSocialColors[0], share: 0.75, me: true),
      Racer(id: '3', name: 'Rohan', detail: metricValue(SocialMetric.workouts, 2), color: kSocialColors[1], share: 0.45),
    ];

List<Racer> openLanes(int count) => [
      for (var i = 0; i < count; i++)
        Racer(id: 'open$i', name: t.socLaneFree, detail: '', color: Colors.transparent, open: true),
    ];

class PlacePill extends StatelessWidget {
  const PlacePill(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(color: kClubDeep, borderRadius: BorderRadius.circular(20)),
        child: Text(text, style: AppTheme.f(14, weight: FontWeight.w700, color: Colors.white, height: 1.2)),
      );
}

class FriendsTopButton extends StatelessWidget {
  const FriendsTopButton({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Social.instance,
        builder: (context, _) {
          final s = Social.instance;
          if (!s.offered) return const SizedBox.shrink();
          final n = s.joined ? s.unread : 0;
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: Stack(key: const ValueKey('friends-top'), clipBehavior: Clip.none, children: [
              TourTarget(
                'friends-top',
                child: GroundButton(
                  tone: GroundTone.track,
                  label: n > 0 ? '${t.socFriends}, ${t.socNews(n)}' : t.socFriends,
                  look: LookIcons.friends,
                  onTap: goFriends,
                ),
              ),
              if (n > 0)
                PositionedDirectional(
                  top: -4,
                  end: -4,
                  child: IgnorePointer(
                    child: ExcludeSemantics(
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 21, minHeight: 21),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                            color: kBib, borderRadius: BorderRadius.circular(11), border: Border.all(color: kTrack, width: 2)),
                        child: Text(n > 99 ? '99+' : '$n',
                            textScaler: TextScaler.noScaling,
                            style: AppTheme.f(11, weight: FontWeight.w800, color: kInk, height: 1.1)),
                      ),
                    ),
                  ),
                ),
            ]),
          );
        },
      );
}

class FriendsHomeCard extends StatelessWidget {
  const FriendsHomeCard({super.key});

  static bool get shown =>
      Social.instance.offered && fit.friendsCard && (Social.instance.joined || fit.sessions.isNotEmpty);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([fit, Social.instance]),
        builder: (context, _) => Social.instance.joined && !Social.instance.leaving ? _race(context) : _promo(context),
      );

  Widget _shell({required List<Widget> children, VoidCallback? onTap, String? said, String? name}) {
    final body = Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
      decoration: BoxDecoration(color: kClub, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
    if (onTap == null) return body;
    return Semantics(
      button: true,
      label: said ?? name,
      excludeSemantics: said != null,
      onTap: onTap,
      child: Pressable(scale: 0.985, onTap: onTap, child: body),
    );
  }

  Widget _title(String text, {Widget? end}) => Row(children: [
        const LookIcon(LookIcons.friends, size: 24, color: Colors.white, accent: kBib),
        const SizedBox(width: 9),
        Expanded(
            child: Text(text, style: AppTheme.f(17, weight: FontWeight.w700, color: Colors.white, height: 1.25))),
        if (end != null) ...[const SizedBox(width: 8), end],
      ]);

  Widget _race(BuildContext context) {
    final s = Social.instance;
    final stand = friendStand();
    final asking = s.incoming;
    final fresh = s.newPosts > 0 ? s.newestPost : null;
    final call = asking.isEmpty
        ? (fresh == null ? null : postLine(fresh))
        : asking.length == 1
            ? t.socWantsYou(someName(asking.first.name))
            : t.socWantMany(asking.length);
    final line = standText(stand);
    if (stand.alone) {
      return _shell(children: [
        _title(t.socRaceTitle),
        const SizedBox(height: 11),
        RaceLanes(tone: GroundTone.club, racers: [...racersOf(stand, 1), ...openLanes(1)]),
        const SizedBox(height: 11),
        Text(call ?? line, style: AppTheme.f(15, weight: FontWeight.w600, color: kClubSoft, height: 1.3)),
        const SizedBox(height: 11),
        asking.isEmpty
            ? GoButton(label: t.socInviteOne, height: 48, onTap: () => showAddFriend(context))
            : GoButton(label: t.socFriends, height: 48, onTap: goFriends),
      ], onTap: goFriends);
    }
    return _shell(
      onTap: goFriends,
      said: [t.socRaceTitle, if (stand.counts) placeText(stand), line, ?call].join(', '),
      children: [
        _title(t.socRaceTitle, end: stand.counts ? PlacePill(placeText(stand)) : null),
        const SizedBox(height: 11),
        RaceLanes(tone: GroundTone.club, racers: racersOf(stand, 3)),
        const SizedBox(height: 11),
        Row(children: [
          Expanded(
              child: Text(call ?? line,
                  style: AppTheme.f(15,
                      weight: call == null ? FontWeight.w600 : FontWeight.w700,
                      color: call == null ? kClubSoft : kBib,
                      height: 1.3))),
          const SizedBox(width: 8),
          const Icon(PhosphorIconsBold.caretRight, size: 14, color: Colors.white),
        ]),
      ],
    );
  }

  Widget _promo(BuildContext context) => _shell(onTap: goFriends, name: t.socJoinTitle, children: [
        _title(t.socJoinTitle, end: PlacePill(t.socExample)),
        const SizedBox(height: 11),
        ExcludeSemantics(child: RaceLanes(tone: GroundTone.club, racers: exampleRacers.take(2).toList())),
        const SizedBox(height: 11),
        Text(t.socPromoBody, style: AppTheme.f(15, weight: FontWeight.w600, color: kClubSoft, height: 1.3)),
        const SizedBox(height: 11),
        Row(children: [
          Expanded(child: GoButton(label: t.socStart, height: 48, onTap: goFriends)),
          const SizedBox(width: 6),
          Semantics(
            button: true,
            child: Pressable(
              onTap: () {
                fit.toggleFriendsCard();
                unawaited(showNotchToast(context, t.socHidden, icon: PhosphorIconsRegular.usersThree, accent: context.gc.accent));
              },
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(t.partNotNow, style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white)),
              ),
            ),
          ),
        ]),
      ]);
}

class FriendsAfterCard extends StatefulWidget {
  const FriendsAfterCard(this.session, {super.key});

  final LoggedSession session;

  static bool shows(DateTime day) {
    final s = Social.instance;
    return s.available && s.active && s.accepted.isNotEmpty && isoWeek(day) == isoWeek(todayDate());
  }

  @override
  State<FriendsAfterCard> createState() => _FriendsAfterCardState();
}

class _FriendsAfterCardState extends State<FriendsAfterCard> {
  bool _sent = false;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([fit, Social.instance]),
        builder: (context, _) {
          final stand = friendStand(SocialMetric.workouts);
          final mine = stand.rows.where((r) => r.me).firstOrNull?.value;
          return Semantics(
            container: true,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
              decoration: BoxDecoration(color: kClub, borderRadius: BorderRadius.circular(20)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  const LookIcon(LookIcons.friends, size: 24, color: Colors.white, accent: kBib),
                  const SizedBox(width: 9),
                  Expanded(
                      child: Text(t.socRaceTitle,
                          style: AppTheme.f(17, weight: FontWeight.w700, color: Colors.white, height: 1.25))),
                ]),
                const SizedBox(height: 11),
                RaceLanes(tone: GroundTone.club, racers: racersOf(stand, 3)),
                const SizedBox(height: 11),
                Text(mine == null || mine == 0 ? t.socPromoBody : t.socAfterLine(metricValue(SocialMetric.workouts, mine)),
                    style: AppTheme.f(15, weight: FontWeight.w600, color: kClubSoft, height: 1.3)),
                const SizedBox(height: 11),
                _sent
                    ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const Icon(PhosphorIconsFill.checkCircle, size: 20, color: kBib),
                        const SizedBox(width: 8),
                        Flexible(
                            child: Text(t.socPosted,
                                style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white, height: 1.3))),
                      ])
                    : GoButton(
                        label: t.socShareWorkout,
                        height: 48,
                        onTap: () async {
                          final ok = await showPostSheet(context, session: widget.session);
                          if (ok && mounted) setState(() => _sent = true);
                        }),
              ]),
            ),
          );
        },
      );
}

Future<void> backUpToSameAccount(BuildContext context) async {
  final drive = DriveBackup.instance;
  final account = await Social.instance.googleEmail();
  var ok = await drive.connect(account: account.isEmpty ? null : account);
  if (ok && fit.hasRecords && (drive.files ?? const []).isEmpty) ok = await drive.run(force: true);
  if (!context.mounted) return;
  final bad = drive.problem;
  final refused = bad?.problem == DriveProblem.signedOut;
  unawaited(showNotchToast(context, ok || bad == null ? t.driveConnected : (refused ? t.socBackupNo : driveProblemText(bad)),
      icon: ok ? PhosphorIconsFill.checkCircle : (refused ? PhosphorIconsRegular.info : PhosphorIconsFill.warningCircle),
      accent: ok ? context.gc.sage : (refused ? context.gc.accent : context.gc.danger)));
}
