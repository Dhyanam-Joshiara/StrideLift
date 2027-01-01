import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/guides.dart';
import '../l10n/l10n.dart';
import '../services/guide.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

class GuideList extends StatelessWidget {
  const GuideList(this.guides, {super.key});

  final List<HowTo> guides;

  @override
  Widget build(BuildContext context) => OptionGroup([
        for (final g in guides)
          OptionItem(g.title, icon: g.icon, detail: t.stpSteps(g.steps.length), onTap: () => showGuide(context, g)),
      ]);
}

Future<void> showGuide(BuildContext context, HowTo guide) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        return AppSheet(
          footer: PrimaryButton(
              label: t.stpGo,
              onTap: () {
                Navigator.of(sheet).pop();
                guide.go();
              }),
          children: [
            SheetTitle(guide.title),
            const SizedBox(height: 18),
            for (final (i, step) in guide.steps.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: MergeSemantics(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                      child: Text('${i + 1}',
                          textScaler: TextScaler.noScaling, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.onEmber)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(step, style: AppTheme.f(15.5, weight: FontWeight.w500, color: gc.text, height: 1.4)),
                      ),
                    ),
                  ]),
                ),
              ),
          ],
        );
      },
    );

class GuidesCard extends StatelessWidget {
  const GuidesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 2, 6),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Row(children: [
        Expanded(
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: () => fit.pushRoute('tips'),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(children: [
                  Icon(PhosphorIconsRegular.bookOpen, size: 22, color: gc.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t.stpCardTitle, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                      Text(t.stpCardBody(howTos().length),
                          style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                    ]),
                  ),
                ]),
              ),
            ),
          ),
        ),
        IconButton(
          tooltip: t.tipsClose,
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          onPressed: Guide.instance.closeGuides,
          icon: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textSecondary),
        ),
      ]),
    );
  }
}
