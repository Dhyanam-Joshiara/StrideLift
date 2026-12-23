import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/awards.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/medal.dart';
import '../widgets/medal_shelf.dart';
import '../widgets/sheet_page.dart';
import '../widgets/ui_kit.dart';

class AwardsScreen extends StatefulWidget {
  const AwardsScreen({super.key});

  @override
  State<AwardsScreen> createState() => _AwardsScreenState();
}

class _AwardsScreenState extends State<AwardsScreen> {
  bool _picking = false;
  AwardCategory? _only;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final groups = {
      for (final MapEntry(:key, :value) in kAwardGroups.entries)
        key: [
          if (key == AwardCategory.special && fit.winterSeason) AwardId.winter,
          for (final id in value)
            if (fit.awardShown(id) && !(fit.winterSeason && id == AwardId.winter)) id,
        ],
    };
    final shown = groups.values.expand((ids) => ids).toList();
    final won = shown.where(fit.hasAward).length;
    final next = _only == null && !_picking ? fit.closestAwards() : const <AwardId>[];

    return RiseScope(
      id: 'awards',
      once: false,
      child: SheetPage(
        title: t.awardsTitle,
        eyebrow: _picking ? t.awardsPickHint : t.profile,
        onBack: fit.backFromAwards,
        actions: [
          RoundAction(
            label: t.challengesTitle,
            onTap: fit.goChallenges,
            child: Icon(PhosphorIconsRegular.flagBanner, size: 17, color: gc.text),
          ),
          if (won > 0) const SizedBox(width: 8),
          if (won > 0)
            RoundAction(
              label: t.awardsPick,
              filled: _picking,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _picking = !_picking);
              },
              child: Icon(_picking ? PhosphorIconsBold.check : PhosphorIconsRegular.pushPin,
                  size: 17, color: _picking ? gc.onEmber : gc.text),
            ),
        ],
        slivers: [
          SliverToBoxAdapter(child: Rise(index: 0, child: _summary(gc, won, shown.length))),
          if (next.isNotEmpty) ...[
            const SliverToBoxAdapter(child: SizedBox(height: 26)),
            SliverToBoxAdapter(child: Rise(index: 1, child: _next(context, next))),
          ],
          const SliverToBoxAdapter(child: SizedBox(height: 18)),
          SliverToBoxAdapter(child: Rise(index: 2, child: _filters(gc))),
          for (final MapEntry(:key, value: ids) in groups.entries)
            if (ids.isNotEmpty && (_only == null || _only == key)) ...[
              const SliverToBoxAdapter(child: SizedBox(height: 18)),
              SliverToBoxAdapter(
                child: _section(gc, awardCategoryName(key),
                    t.medalsOf(ids.where(fit.hasAward).length, ids.length)),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 10)),
              _grid(context, ids),
            ],
        ],
      ),
    );
  }

  Widget _filters(GymColors gc) {
    Widget chip(AwardCategory? c, String label) {
      final on = _only == c;
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: Semantics(
          button: true,
          selected: on,
          child: Pressable(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _only = c);
            },
            child: Container(
              constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? gc.text : gc.bgRaised,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(label,
                  style: AppTheme.f(12.5, weight: FontWeight.w700, color: on ? gc.bg : gc.textSecondary)),
            ),
          ),
        ),
      );
    }

    return SingleChildScrollView(
      key: const PageStorageKey('h-awards_filter'),
      scrollDirection: Axis.horizontal,
      child: IntrinsicHeight(
        child: Row(children: [
          chip(null, t.medalsAll),
          for (final c in AwardCategory.values) chip(c, awardCategoryName(c)),
        ]),
      ),
    );
  }

  Widget _next(BuildContext context, List<AwardId> ids) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _section(gc, t.medalsNext, ''),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          for (final id in ids)
            Pressable(
              onTap: () => showMedalSheet(context, id),
              scale: 0.98,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(children: [
                  Medal(id: id, size: 48, locked: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(awardName(id), style: AppTheme.f(13.5, color: gc.text)),
                      const SizedBox(height: 2),
                      Text(medalMissing(id),
                          style: AppTheme.f(11.5,
                              weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                      const SizedBox(height: 7),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: LinearProgressIndicator(
                          value: fit.awardProgress(id),
                          minHeight: 4,
                          backgroundColor: gc.text.withValues(alpha: 0.07),
                          valueColor: AlwaysStoppedAnimation<Color>(gc.accent),
                        ),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),
        ]),
      ),
    ]);
  }

  Widget _summary(GymColors gc, int won, int total) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 18, 18),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(color: gc.text.withValues(alpha: 0.09), shape: BoxShape.circle),
              child: Icon(PhosphorIconsRegular.medal, size: 22, color: gc.text),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Ltr(child: FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    RollIn('$won',
                        style: AppTheme.f(32, weight: FontWeight.w900, color: gc.text, letterSpacing: -1, height: 1)),
                    const SizedBox(width: 5),
                    Text('/ $total', style: AppTheme.f(16, weight: FontWeight.w800, color: gc.textTertiary)),
                  ],
                ))),
                const SizedBox(height: 3),
                Text(t.awardsEarned.toUpperCase(),
                    style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
              ]),
            ),
            Text('${total == 0 ? 0 : (won * 100 / total).round()} %',
                style: AppTheme.f(15, weight: FontWeight.w800, color: gc.accent)),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 8,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: total == 0 ? 0 : won / total),
            duration: const Duration(milliseconds: 1200),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => LayoutBuilder(
              builder: (context, box) => Stack(children: [
                Container(
                  width: box.maxWidth,
                  decoration: BoxDecoration(
                    color: gc.text.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                Container(
                  width: box.maxWidth * v.clamp(0.02, 1.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [gc.accent, gc.brass]),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _section(GymColors gc, String label, String count) {
    final style = AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4);
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 4, end: 4),
      child: Row(
        children: [
          Expanded(child: Text(label.toUpperCase(), style: style)),
          const SizedBox(width: 8),
          Text(count, style: style.copyWith(color: gc.textSecondary, letterSpacing: 0.4)),
        ],
      ),
    );
  }

  Widget _grid(BuildContext context, List<AwardId> ids) {
    return SliverGrid.builder(
      itemCount: ids.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 150,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        mainAxisExtent: 98 + 48 * MediaQuery.textScalerOf(context).scale(10) / 10,
      ),
      itemBuilder: (_, i) => _card(context, ids[i]),
    );
  }

  Widget _card(BuildContext context, AwardId id) {
    final gc = context.gc;
    final won = fit.hasAward(id);
    final at = fit.awardWonAt(id);
    final shown = fit.isProfileMedal(id);
    final pickable = _picking && won;
    return Listener(
      onPointerDown: (_) {
        if (!pickable) prepareMedalSpin(id);
      },
      child: Pressable(
      onTap: pickable
          ? () {
              HapticFeedback.selectionClick();
              fit.toggleProfileMedal(id);
            }
          : () => showMedalSheet(context, id),
      scale: 0.97,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _picking && !won ? 0.35 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: pickable && shown ? gc.text.withValues(alpha: 0.6) : Colors.transparent, width: 1.5),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Medal(id: id, size: 68, locked: !won),
                  const SizedBox(height: 8),
                  Text(
                    awardName(id),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(12.5, color: won ? gc.text : gc.textSecondary, height: 1.15),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    won && at != null
                        ? t.shortDateYear(at)
                        : '${medalShort(fit.awardValue(id))} / ${medalShort(fit.awardGoal(id))}',
                    maxLines: 1,
                    style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textTertiary),
                  ),
                ],
              ),
              ),
              if (pickable)
                Positioned(
                  right: 0,
                  top: 0,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: shown ? gc.text : Colors.transparent,
                      border: Border.all(color: shown ? gc.text : gc.textTertiary, width: 1.5),
                    ),
                    child: shown ? Icon(PhosphorIconsBold.check, size: 12, color: gc.bg) : null,
                  ),
                ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}
