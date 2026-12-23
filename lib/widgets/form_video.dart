import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

Uri formVideoSearch(Exercise ex) =>
    Uri.https('www.youtube.com', '/results', {'search_query': '${ex.name} form'});

Future<void> openFormVideo(BuildContext context, Exercise ex) async {
  var ok = false;
  try {
    ok = await launchUrl(formVideoSearch(ex), mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!ok && context.mounted) {
    showNotchToast(context, t.cantOpenLink, icon: PhosphorIconsFill.warningCircle, accent: context.gc.danger);
  }
}

class FormVideoRow extends StatelessWidget {
  const FormVideoRow(this.ex, {super.key, this.color});

  final Exercise ex;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: () => openFormVideo(context, ex),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(color: color ?? gc.bgRaised, borderRadius: BorderRadius.circular(14)),
          child: Row(children: [
            Icon(PhosphorIconsRegular.youtubeLogo, size: 20, color: gc.accent),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(t.youtubeForm, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                const SizedBox(height: 3),
                Text(t.youtubeFormHint, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
            const SizedBox(width: 12),
            Icon(PhosphorIconsRegular.arrowSquareOut, size: 16, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}
