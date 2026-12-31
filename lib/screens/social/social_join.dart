import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/profile.dart' show kDefaultName;
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/ui_kit.dart';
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

const kSocialAge = 16;

class SocialJoin extends StatefulWidget {
  const SocialJoin({super.key});

  @override
  State<SocialJoin> createState() => _SocialJoinState();
}

class _SocialJoinState extends State<SocialJoin> {
  late final _name = TextEditingController(text: fit.profile.name == kDefaultName ? '' : tidyName(fit.profile.name));
  int _color = 0;
  final _share = {...kSocialShares};
  bool _age = false;
  bool _rules = false;
  SocialError? _fault;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    FocusScope.of(context).unfocus();
    setState(() => _fault = null);
    final e = await Social.instance.join(as: _name.text, color: _color, share: _share);
    if (!mounted) return;
    socialSaid(context, e);
    if (e == null || e.problem == SocialProblem.again) return;
    if (e.problem != SocialProblem.canceled) return setState(() => _fault = e);
    if (e.detail.isNotEmpty && !e.detail.contains('user')) {
      setState(() => _fault = SocialError(SocialProblem.google, e.detail));
    }
  }

  void _toggle(String key) => setState(() => _share.contains(key) ? _share.remove(key) : _share.add(key));

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final body = AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
    final title = AppTheme.f(16, weight: FontWeight.w800, color: gc.text);
    final ready = _age && _rules && tidyName(_name.text).isNotEmpty;
    if (!fit.lacks('age') && fit.profile.age < kSocialAge) return SocialNote(t.socAdultOnly);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (Social.instance.removedElsewhere) ...[SocialNote(t.socGone), const SizedBox(height: 14)],
      Text(t.socJoinTitle, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text, height: 1.15)),
      const SizedBox(height: 8),
      Text(t.socJoinLead, style: body.copyWith(fontSize: 15)),
      const SizedBox(height: 22),
      Text(t.socNameLabel, style: title),
      const SizedBox(height: 10),
      Row(children: [
        SocialAvatar(tidyName(_name.text), _color, size: 48),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: _name,
            onChanged: (_) => setState(() {}),
            inputFormatters: const [UnitLimit(kNameMost)],
            textCapitalization: TextCapitalization.words,
            style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text),
            cursorColor: gc.accent,
            decoration: socialField(gc, t.socNameHint, color: gc.bgRaised),
          ),
        ),
      ]),
      const SizedBox(height: 6),
      ColorDots(value: _color, onPick: (c) => setState(() => _color = c)),
      const SizedBox(height: 18),
      Text(t.socSharedTitle, style: title),
      const SizedBox(height: 4),
      Text(t.socSharedBody, style: body),
      const SizedBox(height: 10),
      ShareSwitches(shared: _share, onToggle: _toggle),
      const SizedBox(height: 22),
      Text(t.socNeverTitle, style: title),
      const SizedBox(height: 4),
      Text(t.socNeverBody, style: body),
      const SizedBox(height: 14),
      Text(t.socWhereBody, style: body),
      const SizedBox(height: 18),
      OptionGroup([
        OptionItem(t.socAge, trailing: _tick(gc, _age), onTap: () => setState(() => _age = !_age)),
        OptionItem(t.socAccept, trailing: _tick(gc, _rules), onTap: () => setState(() => _rules = !_rules)),
      ]),
      Align(
          alignment: AlignmentDirectional.centerStart,
          child: LinkButton(t.socRules, onTap: () => showRulesSheet(context))),
      const SizedBox(height: 10),
      WorkingButton(label: t.socContinue, onTap: ready ? _join : null, working: Social.instance.busy('join')),
      if (_fault case final e?) ...[
        const SizedBox(height: 14),
        SocialNote([socialProblemText(e), if (e.detail.trim().isNotEmpty) _short(e.detail)].join('\n\n'),
            icon: PhosphorIconsRegular.warningCircle),
      ],
    ]);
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
