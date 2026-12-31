import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../brand.dart';
import '../../l10n/l10n.dart';
import '../../services/social/social.dart';
import '../../state/fit_state.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../widgets/dialogs.dart';
import '../../widgets/glass.dart';
import '../../widgets/liquid_notch.dart';
import '../../widgets/ui_kit.dart';

const kSocialColors = [
  Color(0xFF1B49D8),
  Color(0xFF14734A),
  Color(0xFFA8500A),
  Color(0xFF8B3DAF),
  Color(0xFF0B7285),
  Color(0xFFB3264A),
  Color(0xFF5B4FC7),
  Color(0xFF475570),
];

String someName(String name) => name.isEmpty ? t.socSomeone : name;

class SocialAvatar extends StatelessWidget {
  const SocialAvatar(this.name, this.color, {super.key, this.size = 40});

  final String name;
  final int color;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: SizedBox.square(
          dimension: size,
          child: DecoratedBox(
            decoration: BoxDecoration(color: kSocialColors[color.clamp(0, 7)], shape: BoxShape.circle),
            child: Center(
              child: Text(name.isEmpty ? '?' : name.characters.first.toUpperCase(),
                  textScaler: TextScaler.noScaling,
                  style: AppTheme.f(size * 0.42, weight: FontWeight.w800, color: Colors.white, height: 1.1)),
            ),
          ),
        ),
      );
}

class CountBadge extends StatelessWidget {
  const CountBadge(this.n, {super.key});

  final int n;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      label: newCountText(n),
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 18),
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(color: gc.ember, borderRadius: BorderRadius.circular(100)),
        child: Text(n > 99 ? '99+' : '$n',
            textAlign: TextAlign.center,
            textScaler: TextScaler.noScaling,
            style: AppTheme.f(10.5, weight: FontWeight.w800, color: gc.onEmber, height: 1.2)),
      ),
    );
  }
}

String metricName(SocialMetric m) => switch (m) {
      SocialMetric.workouts => t.socMetricWorkouts,
      SocialMetric.minutes => t.socMetricMinutes,
      SocialMetric.km => t.socMetricKm,
      SocialMetric.streak => t.socMetricStreak,
    };

IconData metricIcon(SocialMetric m) => switch (m) {
      SocialMetric.workouts => PhosphorIconsRegular.barbell,
      SocialMetric.minutes => PhosphorIconsRegular.timer,
      SocialMetric.km => PhosphorIconsRegular.personSimpleRun,
      SocialMetric.streak => PhosphorIconsRegular.flame,
    };

String shareName(String key) =>
    key == 'medals' ? t.socMetricMedals : metricName(SocialMetric.values.firstWhere((m) => m.name == key));

String _short(num n) => n == n.roundToDouble() ? groupedInt(n.round()) : decimalText(n.toStringAsFixed(1));

String metricValue(SocialMetric m, num n) => switch (m) {
      SocialMetric.workouts => t.socNumWorkouts(n.round()),
      SocialMetric.minutes => t.socNumMinutes(_short(n)),
      SocialMetric.km => t.socNumKm(_short(n)),
      SocialMetric.streak => t.socNumDays(n.round()),
    };

String socialProblemText(SocialError e) => switch (e.problem) {
      SocialProblem.offline => t.socErrOffline,
      SocialProblem.busy => t.socErrBusy,
      SocialProblem.setup => t.socErrSetup,
      SocialProblem.google => t.socErrGoogle,
      SocialProblem.badCode => t.socErrCode,
      SocialProblem.ownCode => t.socErrOwnCode,
      SocialProblem.already => t.socErrAlready,
      SocialProblem.full => t.socErrFull,
      SocialProblem.tooMany => t.socErrMany,
      SocialProblem.denied || SocialProblem.missing || SocialProblem.clash => t.socErrDenied,
      SocialProblem.signedOut => t.socSignInAgain,
      SocialProblem.otherAccount => t.socErrAccount,
      _ => t.socErrFailed,
    };

void _toast(BuildContext context, String text, {bool good = true}) => unawaited(showNotchToast(context, text,
    icon: good ? PhosphorIconsFill.checkCircle : PhosphorIconsFill.warningCircle,
    accent: good ? context.gc.sage : context.gc.danger));

bool socialSaid(BuildContext context, SocialError? e, {String? good}) {
  if (e == null) {
    if (good != null && context.mounted) _toast(context, good);
    return true;
  }
  if (e.problem == SocialProblem.again || e.problem == SocialProblem.canceled) return false;
  if (context.mounted) _toast(context, socialProblemText(e), good: false);
  return false;
}

class SocialNote extends StatelessWidget {
  const SocialNote(this.text, {super.key, this.action, this.onTap, this.icon = PhosphorIconsRegular.info});

  final String text;
  final String? action;
  final VoidCallback? onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 19, color: gc.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.text, height: 1.4)),
          ),
          const SizedBox(width: 8),
        ]),
        if (action != null)
          Align(alignment: AlignmentDirectional.centerEnd, child: LinkButton(action!, onTap: onTap ?? () {})),
      ]),
    );
  }
}

class MetricChips extends StatelessWidget {
  const MetricChips({super.key, required this.value, required this.onPick, this.options = SocialMetric.values});

  final SocialMetric value;
  final ValueChanged<SocialMetric> onPick;
  final List<SocialMetric> options;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(children: [
      for (final m in options) ...[
        if (m != options.first) const SizedBox(width: 8),
        Expanded(
          child: Semantics(
            button: true,
            selected: m == value,
            label: metricName(m),
            excludeSemantics: true,
            child: Pressable(
              onTap: () {
                HapticFeedback.selectionClick();
                onPick(m);
              },
              child: Container(
                constraints: const BoxConstraints(minHeight: 58),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                decoration: BoxDecoration(
                    color: m == value ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(metricIcon(m), size: 19, color: m == value ? gc.onEmber : gc.textSecondary),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(metricName(m),
                        maxLines: 1,
                        style: AppTheme.f(12,
                            weight: FontWeight.w700, color: m == value ? gc.onEmber : gc.text)),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ],
    ]);
  }
}

typedef BoardRow = ({String uid, String name, int color, num? value, int unread, bool me});

List<BoardRow> ranked(List<BoardRow> rows) => [...rows]..sort((a, b) {
    final byValue = (b.value ?? -1).compareTo(a.value ?? -1);
    return byValue != 0 ? byValue : a.name.toLowerCase().compareTo(b.name.toLowerCase());
  });

class Leaderboard extends StatelessWidget {
  const Leaderboard({super.key, required this.rows, required this.text, required this.onTap, this.onChat});

  final List<BoardRow> rows;
  final String Function(num n) text;
  final ValueChanged<BoardRow> onTap;
  final ValueChanged<BoardRow>? onChat;

  @override
  Widget build(BuildContext context) {
    final order = ranked(rows);
    return Column(children: [
      for (final r in order) _row(context, r, 1 + order.indexWhere((x) => x.value == r.value)),
    ]);
  }

  Widget _row(BuildContext context, BoardRow r, int place) {
    final gc = context.gc;
    final counts = r.value != null && r.value! > 0;
    final name = r.me ? t.socYou : someName(r.name);
    final value = r.value == null ? t.socNotShared : text(r.value!);
    return Row(children: [
      Expanded(
        child: Semantics(
          button: true,
          label: '${counts ? '$place, ' : ''}$name, $value',
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onTap(r),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 60),
              child: Row(children: [
                SizedBox(
                  width: 24,
                  child: Text(counts ? '$place' : '',
                      style: AppTheme.f(15,
                          weight: FontWeight.w800, color: place == 1 ? gc.brass : gc.textTertiary)),
                ),
                SocialAvatar(r.name, r.color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(15, weight: r.me ? FontWeight.w800 : FontWeight.w700, color: gc.text)),
                      const SizedBox(height: 2),
                      Text(value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTheme.f(13, weight: FontWeight.w600, color: counts ? gc.accent : gc.textSecondary)),
                    ],
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
      if (onChat != null && !r.me)
        IconSpot(
          icon: Social.instance.chat
              ? (r.unread > 0 ? PhosphorIconsFill.chatCircle : PhosphorIconsRegular.chatCircle)
              : (r.unread > 0 ? PhosphorIconsFill.handsClapping : PhosphorIconsRegular.handsClapping),
          label: '${Social.instance.chat ? t.socMessage : t.socCheers}, $name',
          count: r.unread,
          onTap: () => onChat!(r),
        ),
    ]);
  }
}

String newCountText(int n) => Social.instance.chat ? t.socMessagesNew(n) : t.socCheersNew(n);

class IconSpot extends StatelessWidget {
  const IconSpot({super.key, required this.icon, required this.label, required this.onTap, this.count = 0, this.color});

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final int count;
  final Color? color;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: count > 0 ? '$label, ${newCountText(count)}' : label,
        excludeSemantics: true,
        child: Pressable(
          onTap: onTap,
          scale: 0.9,
          child: SizedBox(
            width: 48,
            height: 48,
            child: Stack(alignment: Alignment.center, children: [
              Icon(icon, size: 23, color: color ?? (count > 0 ? context.gc.ember : context.gc.textSecondary)),
              if (count > 0) PositionedDirectional(top: 4, end: 2, child: CountBadge(count)),
            ]),
          ),
        ),
      );
}

class CodeCard extends StatelessWidget {
  const CodeCard({super.key, required this.code, required this.invite, this.hint});

  final String code;
  final String invite;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          label: code.split('').join(' '),
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Ltr(
              child: Text(showCode(code),
                  style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, letterSpacing: 2)),
            ),
          ),
        ),
        if (hint != null) ...[
          const SizedBox(height: 6),
          Text(hint!,
              textAlign: TextAlign.center,
              style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        ],
        const SizedBox(height: 6),
        Wrap(alignment: WrapAlignment.center, children: [
          LinkButton(t.socCopy, onTap: () {
            unawaited(Clipboard.setData(ClipboardData(text: showCode(code))));
            _toast(context, t.socCopied);
          }),
          LinkButton(t.socShare, onTap: () => unawaited(SharePlus.instance.share(ShareParams(text: invite)))),
        ]),
      ]),
    );
  }
}

String friendInvite() => t.socInvite(showCode(Social.instance.code), '$kRepoUrl/releases/latest');

String groupInvite(SocialGroup g) => t.socGroupInvite(g.name, showCode(g.code), '$kRepoUrl/releases/latest');

InputDecoration socialField(GymColors gc, String hint, {Color? color}) => InputDecoration(
      hintText: hint,
      hintStyle: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary),
      filled: true,
      fillColor: color ?? gc.bgRaised2,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none),
    );

class UnitLimit extends TextInputFormatter {
  const UnitLimit(this.most);

  final int most;

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.length <= most) return newValue;
    if (oldValue.text.length >= most) return oldValue;
    final text = clipText(newValue.text, most);
    return TextEditingValue(text: text, selection: TextSelection.collapsed(offset: text.length));
  }
}

class WorkingButton extends StatelessWidget {
  const WorkingButton({super.key, required this.label, required this.onTap, required this.working});

  final String label;
  final VoidCallback? onTap;
  final bool working;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    if (!working) {
      return PrimaryButton(
          label: label, onTap: onTap, bg: onTap == null ? gc.bgRaised2 : null, fg: onTap == null ? gc.textSecondary : null);
    }
    return SizedBox(
      height: 52,
      child: Center(
        child: SizedBox(
            width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember)),
      ),
    );
  }
}

String? openChatId;
bool openChatIsGroup = false;
String? openGroupId;

void goFriends() => fit.pushRoute('friends');

void goFriendChat(Friend f) {
  openChatId = f.link;
  openChatIsGroup = false;
  fit.pushRoute('friend-chat');
}

void goGroupChat(SocialGroup g) {
  openChatId = g.id;
  openChatIsGroup = true;
  fit.pushRoute('friend-chat');
}

void goGroup(SocialGroup g) {
  openGroupId = g.id;
  fit.pushRoute('friend-group');
}

Future<bool> askBlock(BuildContext context, String who, String name) async {
  final ok = await askConfirm(context,
      title: t.socBlockTitle(someName(name)), body: t.socBlockBody, confirmLabel: t.socBlock, danger: true);
  if (!ok || !context.mounted) return false;
  final e = await Social.instance.block(who, name);
  return context.mounted && socialSaid(context, e, good: t.socBlockDone);
}

const _reasons = ['mean', 'spam', 'name', 'unsafe', 'other'];

Future<void> showReportSheet(BuildContext context,
    {required String who, String place = '', String text = ''}) async {
  final reason = await showAppSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => AppSheet(children: [
      SheetTitle(t.socReportTitle, subtitle: t.socReportBody),
      const SizedBox(height: 18),
      OptionGroup([
        for (final r in _reasons)
          OptionItem(
              switch (r) {
                'mean' => t.socReportMean,
                'spam' => t.socReportSpam,
                'name' => t.socReportName,
                'unsafe' => t.socReportUnsafe,
                _ => t.socReportOther,
              },
              onTap: () => Navigator.of(sheet).pop(r)),
      ]),
    ]),
  );
  if (reason == null || !context.mounted) return;
  final e = await Social.instance.report(who: who, reason: reason, place: place, text: text);
  if (!context.mounted) return;
  if (e?.problem == SocialProblem.denied) {
    _toast(context, t.socReportKnown, good: false);
  } else {
    socialSaid(context, e, good: t.socReportSent);
  }
}

void showRulesSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        return AppSheet(children: [
          SheetTitle(t.socRules),
          const SizedBox(height: 18),
          for (final line in [t.socRule1, t.socRule2, t.socRule3, t.socRule4, t.socRule5])
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(PhosphorIconsRegular.check, size: 18, color: gc.accent),
                const SizedBox(width: 12),
                Expanded(
                    child: Text(line,
                        style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.4))),
              ]),
            ),
          const SizedBox(height: 8),
          PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop()),
        ]);
      },
    );
