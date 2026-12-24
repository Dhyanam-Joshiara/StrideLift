import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

enum HelpNumber {
  teleManas('14416'),
  quitline('1800112356'),
  deaddiction('14446');

  const HelpNumber(this.number);

  final String number;

  String get label => switch (this) {
        HelpNumber.teleManas => t.callTeleManas,
        HelpNumber.quitline => t.callQuitline,
        HelpNumber.deaddiction => t.callDeaddiction,
      };
}

class CallLine extends StatelessWidget {
  const CallLine(this.help, {super.key});

  final HelpNumber help;

  Future<void> _open(BuildContext context) async {
    var ok = false;
    try {
      ok = await launchUrl(Uri(scheme: 'tel', path: help.number));
    } catch (_) {}
    if (!ok && context.mounted) showNotchToast(context, t.callFailed(help.number), icon: PhosphorIconsRegular.phone);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      hint: t.callHint,
      child: Pressable(
        onTap: () => _open(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            Icon(PhosphorIconsRegular.phone, size: 17, color: gc.accent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(help.label, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent, height: 1.35)),
            ),
          ]),
        ),
      ),
    );
  }
}
