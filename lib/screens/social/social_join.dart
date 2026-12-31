import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/profile.dart' show kDefaultName;
import '../../services/drive_backup.dart';
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../theme/ground_tone.dart';
import '../../widgets/look/ground.dart';
import '../../widgets/look/look_icon.dart';
import '../../widgets/look/look_kit.dart';
import '../../widgets/look/race_lanes.dart';
import '../../widgets/ui_kit.dart';
import 'social_home.dart';
import 'social_parts.dart';

class ColorDots extends StatelessWidget {
  const ColorDots({super.key, required this.value, required this.onPick});

  final int value;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) => Wrap(children: [
        for (var i = 0; i < kSocialColors.length; i++)
          Semantics(
            button: true,
            selected: i == value,
            label: t.socColorNumber(i + 1),
            child: Pressable(
              onTap: () {
                HapticFeedback.selectionClick();
                onPick(i);
              },
              child: SizedBox(
                width: 44,
                height: 48,
                child: Center(
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(color: kSocialColors[i], shape: BoxShape.circle),
                    child: i == value ? const Icon(PhosphorIconsBold.check, size: 17, color: Colors.white) : null,
                  ),
                ),
              ),
            ),
          ),
      ]);
}

class SocialJoin extends StatefulWidget {
  const SocialJoin({super.key});

  @override
  State<SocialJoin> createState() => _SocialJoinState();
}

class _SocialJoinState extends State<SocialJoin> {
  late final _name =
      TextEditingController(text: fit.profile.name == kDefaultName ? '' : tidyName(fit.profile.name));
  int _color = 0;
  final _share = {...kSocialShares};
  bool _form = false;
  bool _age = false;
  bool _rules = false;
  bool _backup = true;
  SocialError? _fault;
  final _ticks = GlobalKey();
  bool _missed = false;

  @override
  void initState() {
    super.initState();
    fit.friendsBack = _stepBack;
  }

  @override
  void dispose() {
    if (fit.friendsBack == _stepBack) fit.friendsBack = null;
    _name.dispose();
    super.dispose();
  }

  bool get _offersBackup => DriveBackup.instance.supported && !DriveBackup.instance.connected;

  Future<void> _join() async {
    FocusScope.of(context).unfocus();
    setState(() => _fault = null);
    final root = Navigator.of(context, rootNavigator: true).context;
    final save = _backup && _offersBackup;
    final e = await Social.instance.join(as: _name.text, color: _color, share: _share);
    if (e == null && save && root.mounted) return backUpToSameAccount(root);
    if (!mounted) return;
    socialSaid(context, e);
    if (e == null || e.problem == SocialProblem.again) return;
    if (e.problem != SocialProblem.canceled) return setState(() => _fault = e);
    if (e.detail.isNotEmpty && !e.detail.contains('user')) {
      setState(() => _fault = SocialError(SocialProblem.google, e.detail));
    }
  }

  void _go() {
    if (tidyName(_name.text).isNotEmpty && _age && _rules) return unawaited(_join());
    HapticFeedback.lightImpact();
    setState(() => _missed = true);
    if (_ticks.currentContext case final at? when tidyName(_name.text).isNotEmpty) {
      unawaited(Scrollable.ensureVisible(at, alignment: 0.6, duration: const Duration(milliseconds: 300)));
    }
  }

  void _toggle(String key) => setState(() => _share.contains(key) ? _share.remove(key) : _share.add(key));

  bool _stepBack() {
    if (!_form || !mounted) return false;
    if (!Social.instance.busy('join')) setState(() => _form = false);
    return true;
  }

  void _back() {
    if (!_stepBack()) fit.popRoute();
  }

  @override
  Widget build(BuildContext context) {
    final young = !fit.lacks('age') && fit.profile.age < kSocialAge;
    return young ? _young() : (_form ? _formPage(context) : _intro(context));
  }

  Widget _head(String title) => Row(children: [
        GroundButton(
            tone: GroundTone.club, label: titleCase(t.back), icon: PhosphorIconsBold.caretLeft, onTap: _back),
        const SizedBox(width: 12),
        Expanded(
          child: Semantics(
              header: true,
              child: Text(title, style: AppTheme.f(18, weight: FontWeight.w700, color: Colors.white, height: 1.25))),
        ),
      ]);

  Widget _young() => Ground(
        tone: GroundTone.club,
        top: _head(t.socFriends),
        sheet: SocialNote(t.socAdultOnly),
      );

  Widget _intro(BuildContext context) => Ground(
        key: const ValueKey('friends-intro'),
        tone: GroundTone.club,
        pinned: t.socFriends,
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _head(t.socFriends),
          const SizedBox(height: 16),
          DisplayScale(
            child: FitTitle(t.socJoinTitle,
                style: AppTheme.f(30, weight: FontWeight.w800, color: Colors.white, letterSpacing: -0.6, height: 1.1)),
          ),
          const SizedBox(height: 6),
          Text(t.socPromoBody, style: AppTheme.f(16, weight: FontWeight.w600, color: kClubSoft, height: 1.35)),
          const SizedBox(height: 16),
          Semantics(
              label: t.socExample, excludeSemantics: true, child: RaceLanes(tone: GroundTone.club, racers: exampleRacers)),
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: ExcludeSemantics(
                child: Text(t.socExample, style: AppTheme.f(13, weight: FontWeight.w600, color: kClubSoft))),
          ),
        ]),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (Social.instance.removedElsewhere) ...[SocialNote(t.socGone), const SizedBox(height: 14)],
          for (final (i, (look, title, body)) in [
            (LookIcons.track, t.socPointWeek, t.socPointWeekBody),
            (LookIcons.heart, t.socPointTalk, t.socPointTalkBody),
            (LookIcons.finish, t.socPointGroup, t.socPointGroupBody),
            (LookIcons.leaf, t.socPointOwn, t.socPointOwnBody),
          ].indexed) ...[
            if (i > 0) const SizedBox(height: 10),
            _point(context.gc, look, title, body),
          ],
        ]),
        bar: GoButton(label: t.socJoinGo, onTap: () => setState(() => _form = true)),
      );

  Widget _point(GymColors gc, LookIconData look, String title, String body) => MergeSemantics(
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            LookIcon(look, size: 30),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                const SizedBox(height: 2),
                Text(body, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
          ]),
        ),
      );

  Widget _formPage(BuildContext context) {
    final gc = context.gc;
    final body = AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    final title = AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3);
    final ready = _age && _rules && tidyName(_name.text).isNotEmpty;
    final busy = Social.instance.busy('join');
    final name = tidyName(_name.text);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Ground(
        key: const ValueKey('friends-form'),
        tone: GroundTone.club,
        pinned: t.socRunner,
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          _head(t.socRunner),
          const SizedBox(height: 14),
          ExcludeSemantics(
            child: RaceLanes(tone: GroundTone.club, racers: [
              Racer(
                  id: 'me',
                  name: name.isEmpty ? t.socYou : name,
                  detail: '',
                  color: kSocialColors[_color],
                  share: 0.12,
                  me: true),
            ]),
          ),
        ]),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(t.socNameLabel, style: title),
          const SizedBox(height: 10),
          TextField(
            controller: _name,
            onChanged: (_) => setState(() {}),
            inputFormatters: const [UnitLimit(kNameMost)],
            textCapitalization: TextCapitalization.words,
            style: AppTheme.f(16, weight: FontWeight.w600, color: gc.text),
            cursorColor: gc.accent,
            decoration: socialField(gc, t.socNameHint, color: gc.bgRaised),
          ),
          const SizedBox(height: 6),
          ColorDots(value: _color, onPick: (c) => setState(() => _color = c)),
          const SizedBox(height: 20),
          Text(t.socSharedTitle, style: title),
          const SizedBox(height: 4),
          Text(t.socSharedBody, style: body),
          const SizedBox(height: 10),
          ShareSwitches(shared: _share, onToggle: _toggle),
          const SizedBox(height: 14),
          Text.rich(TextSpan(children: [
            TextSpan(text: '${t.socNeverTitle}: ', style: body.copyWith(color: gc.text, fontWeight: FontWeight.w700)),
            TextSpan(text: t.socNeverBody),
          ]), style: body),
          if (DriveBackup.instance.connected && DriveBackup.instance.email.isNotEmpty) ...[
            const SizedBox(height: 14),
            Text(t.socBackupNow(DriveBackup.instance.email), style: body),
          ],
          if (_offersBackup) ...[
            const SizedBox(height: 20),
            OptionGroup([
              OptionItem(t.socBackupToo,
                  detail: t.socBackupTooHint,
                  trailing: Semantics(toggled: _backup, child: TinySwitch(on: _backup)),
                  onTap: () => setState(() => _backup = !_backup)),
            ]),
          ],
          const SizedBox(height: 20),
          Text(t.socWhereBody, style: body),
          const SizedBox(height: 14),
          OptionGroup(key: _ticks, [
            OptionItem(t.socAge, trailing: _tick(gc, _age), onTap: () => setState(() => _age = !_age)),
            OptionItem(t.socAccept, trailing: _tick(gc, _rules), onTap: () => setState(() => _rules = !_rules)),
          ]),
          Align(
              alignment: AlignmentDirectional.centerStart,
              child: LinkButton(t.socRules, onTap: () => showRulesSheet(context))),
          if (_fault case final e?) ...[
            const SizedBox(height: 14),
            SocialNote([socialProblemText(e), if (e.detail.trim().isNotEmpty) _short(e.detail)].join('\n\n'),
                icon: PhosphorIconsRegular.warningCircle),
          ],
        ]),
        bar: busy
            ? SizedBox(
                height: 56,
                child: Center(
                    child: SizedBox.square(
                        dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember))))
            : Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (!ready)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(name.isEmpty ? t.socNeedName : t.socNeedTicks,
                        textAlign: TextAlign.center,
                        style: AppTheme.f(14,
                            weight: _missed ? FontWeight.w700 : FontWeight.w600,
                            color: _missed ? gc.warn : gc.textSecondary,
                            height: 1.3)),
                  ),
                GoButton(label: t.socContinue, onTap: _go),
              ]),
      ),
    );
  }

  String _short(String detail) {
    final text = detail.replaceAll(RegExp(r'\s+'), ' ').trim();
    return text.length > 220 ? '${text.substring(0, 220)}...' : text;
  }

  Widget _tick(GymColors gc, bool on) => Semantics(
      checked: on,
      child: Icon(on ? PhosphorIconsFill.checkSquare : PhosphorIconsRegular.square,
          size: 26, color: on ? gc.ember : gc.textSecondary));
}

class ShareSwitches extends StatelessWidget {
  const ShareSwitches({super.key, required this.shared, required this.onToggle});

  final Set<String> shared;
  final ValueChanged<String> onToggle;

  @override
  Widget build(BuildContext context) => OptionGroup([
        for (final key in kSocialShares)
          OptionItem(shareName(key),
              trailing: Semantics(toggled: shared.contains(key), child: TinySwitch(on: shared.contains(key))),
              onTap: () => onToggle(key)),
      ]);
}
