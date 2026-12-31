import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/glass.dart';
import '../../widgets/ui_kit.dart';
import 'social_parts.dart';
import 'social_sheets.dart';

class SocialChatScreen extends StatefulWidget {
  const SocialChatScreen({super.key});

  @override
  State<SocialChatScreen> createState() => _SocialChatScreenState();
}

class _SocialChatScreenState extends State<SocialChatScreen> with WidgetsBindingObserver {
  final _text = TextEditingController();
  final _scroll = ScrollController();
  final bool _isGroup = openChatIsGroup;
  ChatRoom? _room;

  Social get _s => Social.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final id = openChatId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (id == null || !_s.joined) return fit.popRoute(fallback: 'friends');
      setState(() => _room = _s.room(id, isGroup: _isGroup));
      unawaited(_s.openChat(_room!));
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_room case final r?) _s.closeChat(r);
    _text.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) =>
      state == AppLifecycleState.resumed ? _s.resumeChat() : _s.pauseChat();

  Friend? get _friend => _s.friends.where((f) => f.link == _room?.id).firstOrNull;

  SocialGroup? get _group => _isGroup && _room != null ? _s.group(_room!.id) : null;

  void _send() {
    final r = _room;
    if (r == null || _s.say(r, _text.text) == null) return;
    _text.clear();
    setState(() {});
    if (_scroll.hasClients) _scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: _s, builder: (context, _) => _page(context));

  Widget _page(BuildContext context) {
    final gc = context.gc;
    final r = _room;
    final f = _friend;
    final g = _group;
    final title = _isGroup ? (g?.name ?? '') : someName(f?.name ?? '');
    final list = r == null ? const <ChatMessage>[] : _s.visible(r).reversed.toList();
    final trouble = _s.problem;
    final ended = r != null && (r.ended || !_s.active || (_isGroup ? g == null : f == null));
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 14, 8),
            child: ScreenHeader(title: title, subtitle: _s.chat ? null : t.socCheers, onBack: fit.popRoute, actions: [
              if (f != null && !_isGroup)
                IconSpot(
                    icon: PhosphorIconsRegular.dotsThree,
                    label: t.socMore,
                    onTap: () => unawaited(showPersonMenu(context, f.uid, f.name))),
            ]),
          ),
          if (trouble != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 6),
              child: Text(socialProblemText(trouble),
                  textAlign: TextAlign.center,
                  style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.warn)),
            ),
          Expanded(
            child: list.isEmpty
                ? Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(28),
                      child: r != null && !r.loaded && !ended && trouble == null
                          ? SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember))
                          : Text(_s.chat ? '${t.socChatEmpty}\n\n${t.socChatNote}' : t.socCheersEmpty,
                              textAlign: TextAlign.center,
                              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                    ),
                  )
                : ListView.builder(
                    controller: _scroll,
                    reverse: true,
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    itemCount: list.length + (r!.earlier ? 1 : 0),
                    itemBuilder: (context, i) => i == list.length
                        ? Center(
                            child: LinkButton(t.socChatEarlier,
                                onTap: () async {
                                  final e = await _s.loadEarlier(r);
                                  if (context.mounted) socialSaid(context, e);
                                }))
                        : _line(context, r, list, i, g),
                  ),
          ),
          if (ended)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Text(_s.needsSignIn ? t.socSignInAgain : t.socChatEnded,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
            )
          else if (_s.chat)
            _input(gc)
          else if (f != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 14),
              child: PrimaryButton(label: t.socCheerSend, onTap: () => showCheers(context, f)),
            ),
        ]),
      ),
    );
  }

  Widget _input(GymColors gc) {
    final ready = _text.text.trim().isNotEmpty;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 12, 10),
      child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
        Expanded(
          child: TextField(
            controller: _text,
            minLines: 1,
            maxLines: 4,
            inputFormatters: const [UnitLimit(kTextMost)],
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) => setState(() {}),
            style: AppTheme.f(15, weight: FontWeight.w500, color: gc.text, height: 1.35),
            cursorColor: gc.accent,
            decoration: socialField(gc, t.socChatHint, color: gc.bgRaised),
          ),
        ),
        const SizedBox(width: 8),
        RoundAction(
          label: t.socSend,
          size: 48,
          bg: ready ? gc.ember : gc.bgRaised2,
          onTap: _send,
          child: Icon(PhosphorIconsFill.paperPlaneRight, size: 20, color: ready ? gc.onEmber : gc.textSecondary),
        ),
      ]),
    );
  }

  Widget _line(BuildContext context, ChatRoom r, List<ChatMessage> list, int i, SocialGroup? g) {
    final gc = context.gc;
    final m = list[i];
    final before = i + 1 < list.length ? list[i + 1] : null;
    final day = dayText(m.at.toLocal());
    final newDay = before == null || dayText(before.at.toLocal()) != day;
    final mine = m.from == _s.uid;
    final showName = _isGroup && !mine && (newDay || before.from != m.from);
    final name = _s.nameOf(m.from, inside: g);
    final fg = mine ? gc.onEmber : gc.text;
    final failed = m.state == SendState.failed;
    final time = failed
        ? t.socChatFailed
        : m.state == SendState.sending
            ? t.socChatSending
            : t.clockTime(m.at.toLocal());
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (newDay)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Text(t.shortDate(m.at.toLocal()),
              textAlign: TextAlign.center,
              style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary)),
        ),
      if (showName)
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 3),
          child: Text(name.isEmpty ? t.socFormer : name,
              style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)),
        ),
      Align(
        alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
        child: Semantics(
          button: true,
          child: GestureDetector(
            onTap: failed ? () => _s.retry(r, m) : null,
            onLongPress: () {
              HapticFeedback.mediumImpact();
              _menu(context, r, m, name);
            },
            child: Container(
              constraints: BoxConstraints(maxWidth: (MediaQuery.sizeOf(context).width * 0.78).clamp(0, 460)),
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
              decoration: BoxDecoration(
                color: mine ? gc.ember : gc.bgRaised,
                borderRadius: BorderRadiusDirectional.only(
                  topStart: const Radius.circular(18),
                  topEnd: const Radius.circular(18),
                  bottomStart: Radius.circular(mine ? 18 : 5),
                  bottomEnd: Radius.circular(mine ? 5 : 18),
                ),
              ),
              child: Column(
                crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  if (m.cheer) ...[
                    Icon(PhosphorIconsFill.handsClapping, size: 20, color: mine ? gc.onEmber : gc.brass),
                    const SizedBox(height: 4),
                  ],
                  Text(_words(m), style: AppTheme.f(15, weight: FontWeight.w500, color: fg, height: 1.35)),
                  const SizedBox(height: 3),
                  Text(time,
                      style: AppTheme.f(11.5,
                          weight: failed ? FontWeight.w700 : FontWeight.w500, color: fg.withValues(alpha: 0.78))),
                ],
              ),
            ),
          ),
        ),
      ),
    ]);
  }

  String _words(ChatMessage m) => _s.chat || cheerLines.contains(m.text) ? m.text : t.socCheer;

  void _menu(BuildContext context, ChatRoom r, ChatMessage m, String name) {
    final mine = m.from == _s.uid;
    unawaited(showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        OptionGroup([
          if (_s.chat)
            OptionItem(t.socChatCopy, icon: PhosphorIconsRegular.copy, onTap: () {
              unawaited(Clipboard.setData(ClipboardData(text: m.text)));
              Navigator.of(sheet).pop();
            }),
          if (mine && m.state != SendState.sending)
            OptionItem(_s.chat ? t.socChatDelete : t.socCheerDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
              Navigator.of(sheet).pop();
              final e = await _s.deleteMessage(r, m);
              if (context.mounted) socialSaid(context, e);
            }),
          if (!mine) ...[
            OptionItem(t.socReport, icon: PhosphorIconsRegular.flag, danger: true, onTap: () async {
              Navigator.of(sheet).pop();
              await showReportSheet(context, who: m.from, place: '${r.path}/${m.id}', text: m.text);
            }),
            OptionItem(t.socBlock, icon: PhosphorIconsRegular.prohibit, danger: true, onTap: () async {
              Navigator.of(sheet).pop();
              await askBlock(context, m.from, name);
            }),
          ],
        ]),
      ]),
    ));
  }
}
