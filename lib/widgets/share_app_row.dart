import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/share_apps.dart';
import '../services/social/social.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'ui_kit.dart';

IconData shareAppIcon(ShareApp app) => switch (app) {
      ShareApp.instagram => PhosphorIconsRegular.instagramLogo,
      ShareApp.whatsapp => PhosphorIconsRegular.whatsappLogo,
      ShareApp.snapchat => PhosphorIconsRegular.ghost,
      ShareApp.reddit => PhosphorIconsRegular.chatCircleDots,
    };

class ShareAppRow extends StatefulWidget {
  const ShareAppRow({super.key, required this.onSend, this.onMore, this.onFeed, this.alone = const SizedBox.shrink()});

  static bool get hasFeed => Social.instance.active;

  final void Function(ShareApp app) onSend;
  final VoidCallback? onMore;
  final VoidCallback? onFeed;
  final Widget alone;

  @override
  State<ShareAppRow> createState() => _ShareAppRowState();
}

class _ShareAppRowState extends State<ShareAppRow> {
  List<ShareApp> _apps = const [];

  @override
  void initState() {
    super.initState();
    installedShareApps().then((apps) {
      if (mounted && apps.isNotEmpty) setState(() => _apps = apps);
    });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final feed = ShareAppRow.hasFeed ? widget.onFeed : null;
    if (_apps.isEmpty && feed == null) return widget.alone;
    Widget button(String label, IconData icon, VoidCallback onTap, {bool own = false}) => Expanded(
          child: Semantics(
            button: true,
            label: t.shareTo(label),
            child: Pressable(
              scale: 0.94,
              onTap: () {
                HapticFeedback.selectionClick();
                onTap();
              },
              child: Container(
                height: 58,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                padding: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(color: own ? kClub : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
                child: ExcludeSemantics(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(icon, size: 22, color: own ? Colors.white : gc.text),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(label, maxLines: 1, style: AppTheme.f(11, weight: FontWeight.w700, color: own ? Colors.white : gc.textSecondary)),
                    ),
                  ]),
                ),
              ),
            ),
          ),
        );
    return Row(children: [
      if (feed != null) button(t.shareFeed, PhosphorIconsRegular.usersThree, feed, own: true),
      for (final app in _apps) button(app.title, shareAppIcon(app), () => widget.onSend(app)),
      if (widget.onMore != null) button(t.shareMore, PhosphorIconsRegular.dotsThree, widget.onMore!),
    ]);
  }
}
