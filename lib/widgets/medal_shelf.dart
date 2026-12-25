import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../screens/share_sheet.dart';
import '../catalog/awards.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'medal.dart';
import 'ui_kit.dart';

class MedalShelf extends StatelessWidget {
  const MedalShelf({super.key, this.size = 66});

  final double size;

  static double heightOf(BuildContext context, double size) =>
      size + 9 + (MediaQuery.textScalerOf(context).scale(13) * 1.2 * _lines(context)).ceilToDouble();

  static int _lines(BuildContext context) => MediaQuery.textScalerOf(context).scale(10) >= 13 ? 3 : 2;

  @override
  Widget build(BuildContext context) {
    final day = fit.awards;
    final order = [...fit.profileMedals]
      ..sort((a, b) => (day[b.name] ?? DateTime(0)).compareTo(day[a.name] ?? DateTime(0)));
    warmMedalSpins(order);
    return SizedBox(
      height: heightOf(context, size),
      child: LayoutBuilder(builder: (context, box) {
        final wide = order.length * (size + 20) + (order.length - 1) * 4;
        if (wide <= box.maxWidth) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (final id in order) _slot(context, id)],
          );
        }
        return ListView.separated(
          key: const PageStorageKey('h-medal_shelf-32'),
          scrollDirection: Axis.horizontal,
          itemCount: order.length,
          separatorBuilder: (_, _) => const SizedBox(width: 4),
          itemBuilder: (_, i) => _slot(context, order[i]),
        );
      }),
    );
  }

  Widget _slot(BuildContext context, AwardId id) {
    final won = fit.hasAward(id);
    final fresh = fit.unseenAwards.contains(id);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => prepareMedalSpin(id),
      onTap: () => showMedalSheet(context, id),
      child: Semantics(
        button: true,
        label: won ? awardName(id) : t.medalNotYetOf(awardName(id)),
        excludeSemantics: true,
        onTap: () => showMedalSheet(context, id),
        child: SizedBox(
          width: size + 20,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: size,
                height: size,
                child: Stack(
                  children: [
                    Medal(id: id, size: size, locked: !won),
                    if (fresh)
                      Positioned(
                        right: 2,
                        top: 2,
                        child: Container(
                          width: 9,
                          height: 9,
                          decoration:
                              BoxDecoration(color: context.gc.accent, shape: BoxShape.circle),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 7),
              Flexible(
                child: Text(
                  won ? awardName(id) : t.medalNotYet,
                  maxLines: _lines(context),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(13,
                      weight: FontWeight.w600, color: won ? context.gc.text : context.gc.textSecondary, height: 1.2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<void> showMedalSheet(BuildContext context, AwardId id) {
  prepareMedalSpin(id);
  fit.markAwardsSeen();
  return showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _MedalSheet(id: id),
  );
}

class _MedalSheet extends StatelessWidget {
  const _MedalSheet({required this.id});

  final AwardId id;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final won = fit.hasAward(id);
    final at = fit.awardWonAt(id);

    return Container(
      padding: sheetPad(context),
      decoration: sheetDecoration(gc),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.9),
      child: SingleChildScrollView(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SheetHandle(margin: EdgeInsets.only(bottom: 22)),
          MedalSpin(id: id, size: math.min(236, MediaQuery.sizeOf(context).height * 0.3), locked: !won),
          const SizedBox(height: 8),
          Text(t.awardSpinHint,
              style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textTertiary)),
          const SizedBox(height: 22),
          Text(awardName(id), textAlign: TextAlign.center, style: AppTheme.f(21, color: gc.text)),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Text(awardLine(id),
                textAlign: TextAlign.center,
                style: AppTheme.f(13,
                    weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
          ),
          const SizedBox(height: 18),
          if (won && at != null) ...[
            Text(t.awardWonOn(t.shortDateYear(at)),
                style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary)),
            const SizedBox(height: 14),
            GhostButton(
                label: t.share,
                icon: PhosphorIconsRegular.shareNetwork,
                onTap: () => showShareSheet(context, medal: id)),
          ] else
            _progress(gc),
        ],
        ),
      ),
    );
  }

  Widget _progress(GymColors gc) {
    final value = fit.awardValue(id);
    final goal = fit.awardGoal(id);
    return Column(
      children: [
        SizedBox(
          width: 190,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: LinearProgressIndicator(
              value: fit.awardProgress(id),
              minHeight: 5,
              backgroundColor: gc.bgRaised2,
              valueColor: AlwaysStoppedAnimation<Color>(gc.textSecondary),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text('${medalShort(value)} / ${medalShort(goal)}',
            style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary)),
      ],
    );
  }
}

String medalShort(int v) =>
    v >= 1000 ? '${decimalText((v / 1000).toStringAsFixed(v % 1000 == 0 ? 0 : 1))}k' : '$v';
