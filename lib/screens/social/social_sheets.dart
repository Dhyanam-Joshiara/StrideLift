import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../services/drive_backup.dart';
import '../../services/social/social.dart';
import '../../services/social/social_stats.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/drive_backup_sheet.dart' show showDriveBackupSheet;
import '../../widgets/glass.dart';
import '../../widgets/ui_kit.dart';
import 'social_join.dart';
import 'social_parts.dart';

SocialCard ownCard() {
  final s = Social.instance;
  return SocialCard.read({'name': s.name, 'color': s.color, ...weekStats(s.source, todayDate(), {...kSocialShares})});
}

Future<T?> _sheet<T>(BuildContext context, List<Widget> Function(BuildContext sheet) build) => showAppSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(
          listenable: Listenable.merge([Social.instance, DriveBackup.instance]), builder: (sheet, _) => AppSheet(children: build(sheet))),
    );

class _TextAsk extends StatefulWidget {
  const _TextAsk({required this.hint, required this.button, required this.busyKey, required this.onSend, this.code = false, this.most = 200});

  final String hint;
  final String button;
  final String busyKey;
  final bool code;
  final int most;
  final Future<void> Function(BuildContext context, String text) onSend;

  @override
  State<_TextAsk> createState() => _TextAskState();
}

class _TextAskState extends State<_TextAsk> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _send() {
    if (_text.text.trim().isEmpty) return;
    unawaited(widget.onSend(context, _text.text));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        controller: _text,
        inputFormatters: [UnitLimit(widget.most)],
        textCapitalization: widget.code ? TextCapitalization.characters : TextCapitalization.sentences,
        autocorrect: !widget.code,
        enableSuggestions: !widget.code,
        onChanged: (_) => setState(() {}),
        onSubmitted: (_) => _send(),
        style: AppTheme.f(widget.code ? 18 : 15,
            weight: FontWeight.w700, color: gc.text, letterSpacing: widget.code ? 1.2 : 0),
        cursorColor: gc.accent,
        decoration: socialField(gc, widget.hint),
      ),
      const SizedBox(height: 12),
      WorkingButton(
          label: widget.button,
          onTap: _text.text.trim().isEmpty ? null : _send,
          working: Social.instance.busy(widget.busyKey)),
    ]);
  }
}

Future<void> showAddFriend(BuildContext context) => _sheet<void>(
      context,
      (sheet) => [
        SheetTitle(t.socAdd),
        const SizedBox(height: 18),
        InvitePanel(code: Social.instance.code, invite: friendInvite(), hint: t.socCodeHint),
        const SizedBox(height: 14),
        Divider(height: 1, color: sheet.gc.border),
        const SizedBox(height: 16),
        Text(t.socGotCode,
            textAlign: TextAlign.center,
            style: AppTheme.f(14, weight: FontWeight.w700, color: sheet.gc.textSecondary)),
        const SizedBox(height: 10),
        _TextAsk(
          hint: t.socTheirCode,
          button: t.socSendRequest,
          busyKey: 'ask',
          code: true,
          onSend: (inner, text) async {
            final before = {for (final f in Social.instance.accepted) f.uid};
            final e = await Social.instance.ask(text);
            if (!inner.mounted) return;
            final met = Social.instance.accepted.where((f) => !before.contains(f.uid)).firstOrNull;
            if (socialSaid(inner, e, good: met == null ? t.socAsked : t.socNowFriends(someName(met.name)))) {
              Navigator.of(inner).pop();
            }
          },
        ),
      ],
    );

Future<void> showNewGroup(BuildContext context) => _groupAsk(context, t.socGroupNew, t.socGroupName, t.save, false);

Future<void> showJoinGroup(BuildContext context) =>
    _groupAsk(context, t.socGroupJoin, t.socGroupCode, t.socGroupJoin, true);

Future<void> _groupAsk(BuildContext context, String title, String hint, String button, bool code) async {
  final had = {for (final g in Social.instance.groups) g.id};
  final done = await _sheet<bool>(
    context,
    (sheet) => [
      SheetTitle(title, subtitle: t.socGroupShareNote),
      const SizedBox(height: 18),
      _TextAsk(
        hint: hint,
        button: button,
        busyKey: 'newGroup',
        code: code,
        most: code ? 200 : kGroupNameMost,
        onSend: (inner, text) async {
          final e = await (code ? Social.instance.joinGroup(text) : Social.instance.createGroup(text));
          if (inner.mounted && socialSaid(inner, e)) Navigator.of(inner).pop(true);
        },
      ),
    ],
  );
  if (done != true) return;
  final g = Social.instance.groups.where((g) => !had.contains(g.id)).firstOrNull;
  if (g != null) goGroup(g);
}

List<String> get cheerLines => [t.socCheer1, t.socCheer2, t.socCheer3, t.socCheer4];

void showFriendSheet(BuildContext context, String who) => _sheet<void>(context, (sheet) {
      final s = Social.instance;
      final gc = sheet.gc;
      final f = s.friend(who);
      if (f == null) return [SheetTitle(t.socErrDenied)];
      final card = f.card;
      Future<void> more() async {
        await showPersonMenu(sheet, who, f.name);
        if (sheet.mounted && Social.instance.friend(who) == null) Navigator.of(sheet).pop();
      }

      final medals = card.medals;
      Widget tile(double width, String value, String label) => Container(
            width: width,
            padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(value, maxLines: 1, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text))),
              const SizedBox(height: 2),
              Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
            ]),
          );
      return [
        Stack(alignment: Alignment.topCenter, children: [
          Align(child: SocialAvatar(f.name, card.color, size: 64)),
          PositionedDirectional(
            end: 0,
            top: 0,
            child: IconSpot(icon: PhosphorIconsBold.dotsThree, label: t.socMore, onTap: more),
          ),
        ]),
        const SizedBox(height: 10),
        SheetTitle(someName(f.name), subtitle: t.socThisWeek),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, box) {
          final width = ((box.maxWidth - 10) / 2).floorToDouble();
          return Wrap(spacing: 10, runSpacing: 10, children: [
            for (final m in SocialMetric.values)
              if (card.value(m) case final v?)
                tile(width, m == SocialMetric.workouts ? groupedInt(v.round()) : metricValue(m, v), metricName(m)),
            if (medals != null) tile(width, groupedInt(medals), t.socMetricMedals),
          ]);
        }),
        const SizedBox(height: 16),
        if (s.chat) ...[
          PrimaryButton(
              label: t.socMessage,
              onTap: () {
                Navigator.of(sheet).pop();
                goFriendChat(f);
              }),
          const SizedBox(height: 16),
        ],
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(t.socCheer, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
        ),
        CheerList(friend: f),
        const SizedBox(height: 6),
      ];
    });

void showCheers(BuildContext context, Friend f) => _sheet<void>(context, (sheet) => [
      SheetTitle(t.socCheerSend, subtitle: t.socCheerTap(someName(f.name))),
      const SizedBox(height: 18),
      CheerList(friend: f),
    ]);

class CheerList extends StatefulWidget {
  const CheerList({super.key, required this.friend});

  final Friend friend;

  @override
  State<CheerList> createState() => _CheerListState();
}

class _CheerListState extends State<CheerList> {
  int? _sending;
  final _sent = <int>{};

  Future<void> _cheer(int i) async {
    if (_sending != null || _sent.contains(i)) return;
    HapticFeedback.lightImpact();
    setState(() => _sending = i);
    final s = Social.instance;
    final e = await s.cheer(s.room(widget.friend.link, isGroup: false), cheerLines[i]);
    if (!mounted) return;
    setState(() {
      _sending = null;
      if (e == null) _sent.add(i);
    });
    socialSaid(context, e, good: t.socCheerSent);
  }

  @override
  Widget build(BuildContext context) => OptionGroup([
        for (final (i, line) in cheerLines.indexed)
          OptionItem(line,
              icon: PhosphorIconsRegular.handsClapping,
              selected: _sent.contains(i),
              onTap: () => unawaited(_cheer(i))),
      ]);
}

Future<void> showPersonMenu(BuildContext context, String who, String name, {SocialGroup? inside, bool canKick = false}) =>
    _sheet<void>(context, (sheet) {
      final s = Social.instance;
      final f = s.friend(who);
      return [
        SheetTitle(someName(name)),
        const SizedBox(height: 18),
        OptionGroup([
          if (f != null && f.on)
            OptionItem(t.socRemove, icon: PhosphorIconsRegular.userMinus, onTap: () async {
              final ok = await askConfirm(sheet,
                  title: t.socRemoveTitle(someName(name)),
                  body: t.socRemoveBody,
                  confirmLabel: t.socRemove,
                  danger: true);
              if (!ok) return;
              final e = await s.remove(f);
              if (sheet.mounted && socialSaid(sheet, e)) Navigator.of(sheet).pop();
            }),
          if (canKick && inside != null)
            OptionItem(t.socGroupKick, icon: PhosphorIconsRegular.userMinus, onTap: () async {
              final ok = await askConfirm(sheet,
                  title: t.socRemoveTitle(someName(name)),
                  body: t.socGroupKickBody,
                  confirmLabel: t.socGroupKick,
                  danger: true);
              if (!ok) return;
              final e = await s.kick(inside, who);
              if (sheet.mounted && socialSaid(sheet, e)) Navigator.of(sheet).pop();
            }),
          if (s.isBlocked(who))
            OptionItem(t.socUnblock, icon: PhosphorIconsRegular.prohibit, onTap: () async {
              final e = await s.unblock(who);
              if (sheet.mounted && socialSaid(sheet, e)) Navigator.of(sheet).pop();
            })
          else
            OptionItem(t.socBlock, icon: PhosphorIconsRegular.prohibit, onTap: () async {
              if (await askBlock(sheet, who, name) && sheet.mounted) Navigator.of(sheet).pop();
            }),
          OptionItem(t.socReport,
              icon: PhosphorIconsRegular.flag,
              danger: true,
              onTap: () => unawaited(showReportSheet(sheet,
                  who: who,
                  place: inside == null ? (f == null ? '' : 'links/${f.link}') : 'groups/${inside.id}',
                  text: name))),
        ]),
      ];
    });

void showSocialSettings(BuildContext context) => _sheet<void>(context, (sheet) {
      final s = Social.instance;
      Future<void> run(Future<SocialError?> work, {String? good}) async {
        final e = await work;
        if (sheet.mounted) socialSaid(sheet, e, good: good);
      }

      return [
        SheetTitle(t.socSettings),
        const SizedBox(height: 18),
        OptionGroup([
          OptionItem(s.name,
              leading: SocialAvatar(s.name, s.color, size: 32),
              detail: t.socProfile,
              onTap: () => showCardEdit(sheet)),
          OptionItem(showCode(s.code), icon: PhosphorIconsRegular.arrowsClockwise, detail: t.socCodeNew, onTap: () async {
            final ok = await askConfirm(sheet,
                title: t.socCodeNew, body: t.socCodeNewBody, confirmLabel: t.socCodeNew);
            if (ok) await run(s.replaceCode());
          }),
        ]),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
          child: Text(t.socShareWith,
              style: AppTheme.f(13, weight: FontWeight.w700, color: sheet.gc.textSecondary)),
        ),
        ShareSwitches(shared: s.shared, onToggle: (k) => unawaited(run(s.setShared(k, !s.shared.contains(k))))),
        const SizedBox(height: 18),
        OptionGroup([
          if (s.blocked.isNotEmpty)
            OptionItem(t.socBlockedPeople,
                icon: PhosphorIconsRegular.prohibit, onTap: () => showBlocked(sheet)),
          if (DriveBackup.instance.supported)
            OptionItem(t.driveTitle,
                icon: PhosphorIconsRegular.cloudArrowUp,
                detail: !DriveBackup.instance.connected
                    ? t.socBackupOff
                    : DriveBackup.instance.email.isEmpty
                        ? t.driveConnected
                        : DriveBackup.instance.email,
                onTap: () => showDriveBackupSheet(sheet)),
          OptionItem(t.socRules, icon: PhosphorIconsRegular.info, onTap: () => showRulesSheet(sheet)),
          OptionItem(t.socSignOut, icon: PhosphorIconsRegular.signOut, detail: t.socSignOutBody, onTap: () {
            Navigator.of(sheet).pop();
            unawaited(s.signOut());
          }),
          OptionItem(t.socDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
            final ok = await askConfirm(sheet,
                title: t.socDeleteTitle, body: t.socDeleteBody, confirmLabel: t.socDelete, danger: true);
            if (!ok || !sheet.mounted) return;
            final e = await s.deleteAccount();
            if (!sheet.mounted) return;
            socialSaid(sheet, e, good: t.socDeleted);
            if (e == null || s.leaving) Navigator.of(sheet).pop();
          }),
        ]),
        if (s.busy('delete')) ...[
          const SizedBox(height: 12),
          WorkingButton(label: t.socDelete, onTap: null, working: true),
        ],
      ];
    });

void showBlocked(BuildContext context) => _sheet<void>(context, (sheet) => [
      SheetTitle(t.socBlockedPeople),
      const SizedBox(height: 18),
      OptionGroup([
        for (final b in Social.instance.blocked)
          OptionItem(someName(b.name),
              trailing: Text(t.socUnblock, style: AppTheme.f(13, weight: FontWeight.w700, color: sheet.gc.ember)),
              onTap: () async {
                final e = await Social.instance.unblock(b.uid);
                if (sheet.mounted) socialSaid(sheet, e);
              }),
      ]),
    ]);

void showCardEdit(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _CardEdit(),
    );

class _CardEdit extends StatefulWidget {
  const _CardEdit();

  @override
  State<_CardEdit> createState() => _CardEditState();
}

class _CardEditState extends State<_CardEdit> {
  late final _name = TextEditingController(text: Social.instance.name);
  int _color = Social.instance.color;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final e = await Social.instance.setCard(as: _name.text, tone: _color);
    if (mounted && socialSaid(context, e)) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ok = tidyName(_name.text).isNotEmpty;
    return ListenableBuilder(
      listenable: Social.instance,
      builder: (context, _) => AppSheet(children: [
        SheetTitle(t.socProfile),
        const SizedBox(height: 18),
        TextField(
          controller: _name,
          onChanged: (_) => setState(() {}),
          inputFormatters: const [UnitLimit(kNameMost)],
          textCapitalization: TextCapitalization.words,
          style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text),
          cursorColor: gc.accent,
          decoration: socialField(gc, t.socNameHint),
        ),
        const SizedBox(height: 10),
        ColorDots(value: _color, onPick: (c) => setState(() => _color = c)),
        const SizedBox(height: 14),
        WorkingButton(label: t.save, onTap: ok ? _save : null, working: Social.instance.busy('card')),
      ]),
    );
  }
}
