import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/home_day.dart' show firstNameOf;
import '../../models/workout.dart';
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/body_map.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/glass.dart';
import '../../widgets/look/look_icon.dart';
import '../../widgets/look/look_kit.dart';
import '../../widgets/photo_source_sheet.dart';
import '../../widgets/run_plan_parts.dart' show runLength;
import '../../widgets/ui_kit.dart';
import '../split_screen.dart' show PickChip;
import 'social_parts.dart';

String postTime(DateTime at) {
  final local = at.toLocal();
  final days = daysBetween(dayOf(local), todayDate());
  if (days <= 0) return t.clockTime(local);
  return days == 1 ? t.socYesterday(t.clockTime(local)) : t.shortDate(local);
}

LookIconData postLook(PostKind kind) => switch (kind) {
      PostKind.lift => LookIcons.barbell,
      PostKind.run => LookIcons.shoe,
      PostKind.sport => LookIcons.stopwatch,
      PostKind.note => LookIcons.journal,
    };

List<(String, String)> postFacts(Post p) => [
      if (p.km case final km? when km > 0) (runLength(km).split(' ').first, fit.isMiFor('outdoor-run') ? 'mi' : 'km'),
      if (p.min case final min? when min > 0) ('$min', t.hmMinutes),
      if (p.sets case final n? when n > 0) ('$n', t.lwSets(n)),
      if (p.kg case final kg? when kg > 0) (fit.liftedLabel(kg.toDouble()), t.lwLifted),
    ];

String postLine(Post p) {
  final name = someName(Social.instance.nameOf(p.by));
  return switch (p.kind) {
    PostKind.run => t.socPostedRun(name),
    PostKind.lift || PostKind.sport => t.socPostedWorkout(name),
    PostKind.note => t.socPostedNote(name),
  };
}

class FeedList extends StatelessWidget {
  const FeedList({super.key});

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: Social.instance, builder: (context, _) => _list(context));

  Widget _list(BuildContext context) {
    final gc = context.gc;
    final posts = Social.instance.feed;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (posts.isEmpty)
        Container(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 26),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Column(children: [
            const LookIcon(LookIcons.camera, size: 38),
            const SizedBox(height: 10),
            Text(t.socFeedEmpty,
                textAlign: TextAlign.center,
                style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3)),
            const SizedBox(height: 4),
            Text(t.socFeedEmptyBody,
                textAlign: TextAlign.center,
                style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          ]),
        )
      else
        for (final p in posts) ...[PostCard(p, key: ValueKey(p.id)), const SizedBox(height: 12)],
      if (posts.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(t.socFeedEnd,
              textAlign: TextAlign.center,
              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        ),
    ]);
  }
}

class PostCard extends StatelessWidget {
  const PostCard(this.post, {super.key});

  final Post post;

  Social get _s => Social.instance;

  Future<void> _clap(BuildContext context, {bool only = false}) async {
    if (post.by == _s.uid || only && post.claps.contains(_s.uid)) return;
    HapticFeedback.lightImpact();
    final e = await _s.clap(post);
    if (context.mounted) socialSaid(context, e);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final mine = post.by == _s.uid;
    final name = mine ? t.socYou : someName(_s.nameOf(post.by));
    final friend = mine ? null : _s.friend(post.by);
    final facts = postFacts(post);
    final body = post.muscles.isNotEmpty && !post.photo;
    final side = body && !lookBig(context);
    return Container(
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 8),
          child: Row(children: [
            SocialAvatar(mine ? _s.name : _s.nameOf(post.by), mine ? _s.color : (friend?.card.color ?? 0)),
            const SizedBox(width: 12),
            Expanded(
              child: MergeSemantics(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text(name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                  Text(postTime(post.at),
                      style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
            ),
            IconSpot(icon: PhosphorIconsBold.dotsThree, label: '${t.socMore}, $name', onTap: () => _menu(context, name)),
          ]),
        ),
        if (post.photo)
          GestureDetector(onDoubleTap: () => unawaited(_clap(context, only: true)), child: PostPicture(post)),
        if (post.title.isNotEmpty || facts.isNotEmpty)
          Padding(
            padding: EdgeInsets.fromLTRB(14, post.photo ? 12 : 4, 14, 0),
            child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (post.title.isNotEmpty)
                    Row(children: [
                      LookIcon(postLook(post.kind), size: 24),
                      const SizedBox(width: 8),
                      Expanded(
                          child: Text(post.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text, height: 1.2))),
                    ]),
                  if (facts.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(spacing: 20, runSpacing: 8, children: [
                      for (final (value, label) in facts)
                        MergeSemantics(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                            DisplayScale(
                                child: Text(value,
                                    style: AppTheme.d(24, weight: FontWeight.w800, color: gc.text, height: 1.1))),
                            Text(label, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
                          ]),
                        ),
                    ]),
                  ],
                ]),
              ),
              if (side) ...[const SizedBox(width: 10), PostBody(post.muscles)],
            ]),
          ),
        if (body && !side)
          Padding(padding: const EdgeInsets.only(top: 12), child: Center(child: PostBody(post.muscles))),
        if (post.text.isNotEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
            child: Text(post.text, style: AppTheme.f(16, weight: FontWeight.w500, color: gc.text, height: 1.4)),
          ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(8, 6, 8, 8),
          child: Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, children: [
            _clapButton(context, gc, mine),
            if (friend != null && _s.chat)
              LinkButton(t.socPostReply(firstNameOf(name)), size: 15, color: gc.textSecondary, onTap: () => goFriendChat(friend)),
          ]),
        ),
      ]),
    );
  }

  Widget _clapButton(BuildContext context, GymColors gc, bool mine) {
    final n = post.claps.length;
    final on = post.claps.contains(_s.uid);
    final text = mine
        ? (n == 0 ? t.socClapsNone : t.socClaps(n))
        : (n == 0 ? t.socClap : (on ? t.socClaps(n) : t.socClapToo(n)));
    final row = Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: on ? gc.ember : Colors.transparent, borderRadius: BorderRadius.circular(22)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(on || mine && n > 0 ? PhosphorIconsFill.handsClapping : PhosphorIconsRegular.handsClapping,
            size: 22, color: on ? gc.onEmber : (mine && n > 0 ? gc.brass : gc.text)),
        const SizedBox(width: 8),
        Flexible(
            child: Text(text, style: AppTheme.f(15, weight: FontWeight.w700, color: on ? gc.onEmber : gc.text, height: 1.2))),
      ]),
    );
    if (mine) return row;
    return Semantics(
        button: true,
        toggled: on,
        label: '${t.socClap}, $text',
        excludeSemantics: true,
        onTap: () => unawaited(_clap(context)),
        child: Pressable(scale: 0.92, onTap: () => unawaited(_clap(context)), child: row));
  }

  void _menu(BuildContext context, String name) {
    final mine = post.by == _s.uid;
    unawaited(showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        OptionGroup([
          if (mine)
            OptionItem(t.socPostDelete, icon: PhosphorIconsRegular.trash, danger: true, onTap: () async {
              final ok = await askConfirm(sheet,
                  title: t.socPostDelete, body: t.socPostDeleteBody, confirmLabel: t.socPostDelete, danger: true);
              if (!ok || !sheet.mounted) return;
              Navigator.of(sheet).pop();
              final e = await _s.deletePost(post);
              if (context.mounted) socialSaid(context, e);
            })
          else ...[
            OptionItem(t.socReport, icon: PhosphorIconsRegular.flag, danger: true, onTap: () async {
              Navigator.of(sheet).pop();
              await showReportSheet(context,
                  who: post.by, place: post.path, text: [post.title, post.text].where((w) => w.isNotEmpty).join(': '));
            }),
            OptionItem(t.socBlock, icon: PhosphorIconsRegular.prohibit, danger: true, onTap: () async {
              Navigator.of(sheet).pop();
              await askBlock(context, post.by, name);
            }),
          ],
        ]),
      ]),
    ));
  }
}

class PostBody extends StatelessWidget {
  const PostBody(this.muscles, {super.key});

  final List<String> muscles;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const height = 116.0;
    final on = muscles.toSet();
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: CustomPaint(
          size: const Size(height / kBodyAspect, height),
          painter: BodyPainter(
            gc: gc,
            skin: gc.bgRaised2,
            token: 'post${(muscles.toList()..sort()).join(',')}',
            color: (id) => on.contains(id) ? gc.ember : gc.border,
          ),
        ),
      ),
    );
  }
}

class WholePicture extends StatelessWidget {
  const WholePicture(this.bytes, this.ratio, {super.key});

  final Uint8List bytes;
  final double ratio;

  @override
  Widget build(BuildContext context) {
    Widget picture(BoxFit fit, int width) => Image.memory(bytes,
        fit: fit, gaplessPlayback: true, cacheWidth: width, filterQuality: FilterQuality.medium, errorBuilder: (_, _, _) => const SizedBox());
    if (ratio >= 0.75) return picture(BoxFit.cover, 1080);
    return Stack(fit: StackFit.expand, children: [
      ExcludeSemantics(child: picture(BoxFit.cover, 24)),
      const ColoredBox(color: Color(0x73000000)),
      picture(BoxFit.contain, 1080),
    ]);
  }
}

class PostPicture extends StatefulWidget {
  const PostPicture(this.post, {super.key});

  final Post post;

  @override
  State<PostPicture> createState() => _PostPictureState();
}

class _PostPictureState extends State<PostPicture> {
  late Uint8List? _bytes = Social.instance.photoNow(widget.post);
  bool _missing = false;

  @override
  void initState() {
    super.initState();
    if (_bytes == null) unawaited(_load());
  }

  Future<void> _load() async {
    if (_missing) setState(() => _missing = false);
    final b = await Social.instance.photoOf(widget.post);
    if (mounted) setState(() => b == null ? _missing = true : _bytes = b);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final bytes = _bytes;
    return Semantics(
      image: true,
      label: t.socPhoto,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: math.max(280, MediaQuery.sizeOf(context).height * 0.62)),
        child: AspectRatio(
          aspectRatio: math.max(widget.post.ratio, 0.75),
          child: ColoredBox(
            color: gc.bgRaised2,
            child: bytes != null
                ? WholePicture(bytes, widget.post.ratio)
                : Center(
                    child: _missing
                        ? LinkButton(t.socPhotoRetry, size: 15, onTap: () => unawaited(_load()))
                        : SizedBox.square(
                            dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember))),
          ),
        ),
      ),
    );
  }
}

Future<bool> showPostSheet(BuildContext context, {LoggedSession? session, PostPhoto? photo}) async =>
    await showAppSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _PostSheet(session, photo),
    ) ??
    false;

class _PostSheet extends StatefulWidget {
  const _PostSheet(this.session, this.photo);

  final LoggedSession? session;
  final PostPhoto? photo;

  @override
  State<_PostSheet> createState() => _PostSheetState();
}

class _PostSheetState extends State<_PostSheet> {
  final _text = TextEditingController();
  late final List<LoggedSession> _recent = [
    if (widget.session case final s?)
      s
    else
      ...fit.sessions.reversed.where((s) => daysBetween(s.dayKey, todayDate()) <= 6).take(4),
  ];
  late LoggedSession? _picked = widget.photo == null ? _recent.firstOrNull : null;
  late PostPhoto? _photo = widget.photo;
  final _id = newId();
  bool _reading = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _addPhoto() async {
    final source = await pickPhotoSource(context);
    if (source == null) return;
    try {
      final shot = await ImagePicker().pickImage(source: source, maxWidth: 1600, maxHeight: 1600);
      if (shot == null || !mounted) return;
      setState(() => _reading = true);
      final small = await shrinkPhoto(await shot.readAsBytes());
      if (!mounted) return;
      setState(() {
        _reading = false;
        if (small != null) _photo = small;
      });
      if (small == null) socialSaid(context, const SocialError(SocialProblem.failed));
    } catch (_) {
      if (mounted) setState(() => _reading = false);
    }
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    final s = _picked;
    final e = await Social.instance
        .post(s == null ? const PostDraft() : PostDraft.of(s), text: _text.text, photo: _photo, id: _id);
    if (!mounted) return;
    if (socialSaid(context, e, good: t.socPosted)) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final s = _picked;
    final draft = s == null ? null : PostDraft.of(s);
    final photo = _photo;
    final ready = !_reading && (draft != null || photo != null || tidyText(_text.text, kPostText).isNotEmpty);
    return ListenableBuilder(
      listenable: Social.instance,
      builder: (context, _) => AppSheet(footer: Social.instance.busy('post')
            ? SizedBox(
                height: 56,
                child: Center(
                    child: SizedBox.square(
                        dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember))))
            : GoButton(label: t.socPostGo, onTap: ready ? () => unawaited(_send()) : null), children: [
        SheetTitle(t.socPostTitle, subtitle: t.socPostWho(kPostDays)),
        const SizedBox(height: 16),
        if ((widget.session == null || widget.photo != null) && _recent.isNotEmpty) ...[
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final r in _recent)
              PickChip(
                  label: '${fit.sessionHeading(r)}, ${daysBetween(r.dayKey, todayDate()) == 0 ? sentenceCase(t.today) : t.shortDate(r.dayKey)}',
                  on: identical(r, s),
                  onTap: () => setState(() => _picked = r)),
            PickChip(label: t.socPostOnlyText, on: s == null, onTap: () => setState(() => _picked = null)),
          ]),
          const SizedBox(height: 14),
        ],
        if (draft != null) ...[_facts(gc, draft), const SizedBox(height: 12)],
        TextField(
          controller: _text,
          minLines: draft == null ? 3 : 2,
          maxLines: 6,
          inputFormatters: const [UnitLimit(kPostText)],
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          style: AppTheme.f(16, weight: FontWeight.w500, color: gc.text, height: 1.4),
          cursorColor: gc.accent,
          decoration: socialField(gc, draft == null ? t.socPostHintNote : t.socPostHint),
        ),
        const SizedBox(height: 12),
        if (photo != null)
          Stack(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: AspectRatio(aspectRatio: math.max(photo.ratio, 0.75), child: WholePicture(photo.bytes, photo.ratio)),
              ),
            ),
            PositionedDirectional(
              top: 6,
              end: 6,
              child: RoundAction(
                  label: t.socPhotoRemove,
                  onTap: () => setState(() => _photo = null),
                  child: Icon(PhosphorIconsBold.x, size: 17, color: gc.text)),
            ),
          ])
        else
          GhostButton(
              label: _reading ? t.socPhotoReading : t.socPhotoAdd,
              icon: PhosphorIconsRegular.camera,
              onTap: () {
                if (!_reading) unawaited(_addPhoto());
              }),
      ]),
    );
  }

  Widget _facts(GymColors gc, PostDraft draft) {
    final p = draft.toPost('draft', Social.instance.uid, DateTime.now());
    final said = [for (final (v, l) in postFacts(p)) '$v $l'].join(', ');
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        LookIcon(postLook(draft.kind), size: 26),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(draft.title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
            if (said.isNotEmpty)
              Text(said, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      ]),
    );
  }
}
