import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/tips.dart';
import '../l10n/l10n.dart';
import '../services/guide.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/tip_cards.dart';
import '../widgets/ui_kit.dart';
import 'help_topics.dart' show helpPlain;

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() => _TipsScreenState();
}

class _TipsScreenState extends State<TipsScreen> {
  String _query = '';

  String _topic(TipTopic topic) => switch (topic) {
        TipTopic.start => t.tipsTopicStart,
        TipTopic.train => t.tipsTopicTrain,
        TipTopic.food => t.tipsTopicFood,
        TipTopic.body => t.tipsTopicBody,
        TipTopic.more => t.tipsTopicMore,
      };

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final words = helpPlain(_query).split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    final found = [
      for (final tip in kTips)
        if (words.every(helpPlain('${tip.title()} ${tip.body()}').contains)) tip,
    ];
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        children: [
          ScreenHeader(title: t.tipsTitle, onBack: fit.popRoute, titleSize: 22),
          const SizedBox(height: 16),
          PrimaryButton(
              label: t.tipsTourAgain,
              onTap: () {
                Guide.instance.restartTour();
                fit.goHome();
              }),
          const SizedBox(height: 14),
          TextField(
            onChanged: (v) => setState(() => _query = v),
            textInputAction: TextInputAction.search,
            style: AppTheme.f(15, weight: FontWeight.w500, color: gc.text),
            cursorColor: gc.text,
            decoration: InputDecoration(
              hintText: t.tipsSearch,
              hintStyle: AppTheme.f(15, weight: FontWeight.w500, color: gc.textTertiary),
              prefixIcon: Icon(PhosphorIconsRegular.magnifyingGlass, size: 18, color: gc.textTertiary),
              filled: true,
              fillColor: gc.bgRaised,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(100), borderSide: BorderSide.none),
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
          if (found.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 20, 4, 0),
              child: Text(t.tipsNone, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ),
          for (final topic in TipTopic.values)
            if (found.any((x) => x.topic == topic)) ...[
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 20, 4, 10),
                child: Text(_topic(topic).toUpperCase(),
                    style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
              ),
              for (final tip in found.where((x) => x.topic == topic)) ...[
                TipRow(tip, onTap: tip.route == null ? null : () => openTip(tip)),
                const SizedBox(height: 8),
              ],
            ],
        ],
      ),
    );
  }
}
