import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/workout.dart';
import '../services/route_import.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../widgets/check_in.dart';
import '../theme/app_theme.dart';
import '../app/desktop.dart';
import '../widgets/entrance.dart';
import '../widgets/route_view.dart';
import '../widgets/share_looks.dart';
import '../widgets/ui_kit.dart';
import 'sticker_screen.dart';

List<LoggedSession> routeSessions() => [
      for (final s in fit.sessions.reversed)
        if (s.route != null) s,
    ];

class RoutesScreen extends StatelessWidget {
  const RoutesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final wide = DesktopScope.of(context);
    final all = routeSessions();
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'routes',
        child: SingleChildScrollView(
          clipBehavior: Clip.none,
          padding: wide ? const EdgeInsets.fromLTRB(32, 30, 32, 48) : const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ScreenHeader(
                title: t.routesBeta,
                onBack: fit.popRoute,
                titleSize: 22,
                badge: BetaTag(t.sectionBeta, small: true),
                actions: [
                  if (all.isNotEmpty) ...[
                    RoundAction(
                      label: t.stickerOpen,
                      onTap: () => showStickerEditor(context, all.first, prs: fit.recordsIn(all.first)),
                      child: Icon(PhosphorIconsRegular.imageSquare, size: 18, color: gc.text),
                    ),
                    const SizedBox(width: 8),
                  ],
                  RoundAction(
                    label: t.importRoute,
                    onTap: () => importRoutes(context),
                    child: Icon(PhosphorIconsRegular.plus, size: 18, color: gc.text),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (all.isEmpty)
                const Rise(index: 0, child: _Empty())
              else ...[
                Rise(
                  index: 0,
                  child: Pressable(
                    scale: 0.98,
                    onTap: () => fit.openWorkout(all.first),
                    child: RouteHeroCard(session: all.first),
                  ),
                ),
                const SizedBox(height: 22),
                Rise(index: 1, child: _Month(all)),
                if (_Bests.rows(all).isNotEmpty) ...[
                  const SizedBox(height: 26),
                  Rise(index: 2, child: SectionLabel(sentenceCase(t.routeBestsCaps))),
                  const SizedBox(height: 10),
                  Rise(index: 3, child: _Bests(all)),
                ],
                const SizedBox(height: 26),
                Rise(index: 4, child: SectionLabel(sentenceCase(t.recoveryRecent))),
                const SizedBox(height: 10),
                Rise(
                  index: 5,
                  child: SoftCard(
                    radius: 16,
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Column(children: [for (final s in all.take(60)) _RouteRow(s)]),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      radius: 16,
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.routesStart, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
        const SizedBox(height: 16),
        PrimaryButton(label: t.routesRecord, onTap: fit.goRun),
        const SizedBox(height: 10),
        GhostButton(
            label: t.importRoute, icon: PhosphorIconsRegular.downloadSimple, onTap: () => importRoutes(context)),
      ]),
    );
  }
}

class _Month extends StatelessWidget {
  const _Month(this.all);

  final List<LoggedSession> all;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = todayDate();
    bool inMonth(LoggedSession s, DateTime d) => s.dayKey.year == d.year && s.dayKey.month == d.month;
    final ref = all.isEmpty || all.any((s) => inMonth(s, now)) ? now : all.first.day;
    final month = [for (final s in all) if (inMonth(s, ref)) s];
    final miles = fit.distanceUnit == 'mi';
    var km = 0.0, sec = 0;
    for (final s in month) {
      final st = RouteStats.of(s);
      km += st.km;
      sec += st.sec;
    }
    final shown = miles ? km / 1.609344 : km;
    const tabular = [ui.FontFeature.tabularFigures()];
    Widget cell(String label, String value) => Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
            const SizedBox(height: 3),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(value, maxLines: 1, style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: tabular)),
            ),
          ]),
        );
    return SoftCard(
      radius: 16,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(sentenceCase(t.monthName(ref.month)) + (ref.year == now.year ? '' : ' ${ref.year}'),
            style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
        const SizedBox(height: 10),
        Row(children: [
          cell(sentenceCase(t.routeDistanceCaps), ltr('${decimalText(shown.toStringAsFixed(1))} ${miles ? 'mi' : 'km'}')),
          cell(sentenceCase(t.timeCaps), routeClock(sec)),
          cell(t.routesBeta, '${month.length}'),
        ]),
      ]),
    );
  }
}

class _Bests extends StatelessWidget {
  const _Bests(this.all);

  final List<LoggedSession> all;

  static List<(int, int, LoggedSession)> rows(List<LoggedSession> all) {
    final out = <(int, int, LoggedSession)>[];
    for (final km in const [1, 5, 10, 21]) {
      (int, LoggedSession)? best;
      for (final s in all) {
        final st = RouteStats.of(s);
        if (st.ride || st.miles) continue;
        final b = routeBestOver(s.route!.kmSplits, km);
        if (b != null && (best == null || b < best.$1)) best = (b, s);
      }
      if (best != null) out.add((km, best.$1, best.$2));
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    const tabular = [ui.FontFeature.tabularFigures()];
    return SoftCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: Column(children: [
        for (final (km, sec, s) in rows(all))
          Pressable(
            scale: 0.98,
            onTap: () => fit.openWorkout(s),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
              child: Row(children: [
                SizedBox(
                  width: 64,
                  child: Text(ltr('$km km'), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
                ),
                Expanded(
                  child: Text(routeClock(sec),
                      style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text).copyWith(fontFeatures: tabular)),
                ),
                Text(t.shortDate(s.dayKey), style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textTertiary)),
                const SizedBox(width: 6),
                Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
              ]),
            ),
          ),
      ]),
    );
  }
}

class _RouteRow extends StatelessWidget {
  const _RouteRow(this.session);

  final LoggedSession session;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final st = RouteStats.of(session);
    final title = st.exercise == null ? fit.sessionHeading(session) : t.catalogName(st.exercise!.id, st.exercise!.name);
    return Pressable(
      scale: 0.98,
      onTap: () {
        HapticFeedback.selectionClick();
        fit.openWorkout(session);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(children: [
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
            child: CustomPaint(
              painter: ShareRoutePainter(shape: RouteShape.of(session.route!), color: routeLineColor(gc), progress: 1, width: 1.6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Row(children: [
                Flexible(
                  child: Text(t.shortDate(session.dayKey),
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textTertiary)),
                ),
                if (session.stars case final stars?) ...[
                  const SizedBox(width: 8),
                  for (var i = 1; i <= 5; i++) StarIcon(starFill(stars, i), size: 10, on: gc.accent, off: gc.textTertiary),
                ],
              ]),
            ]),
          ),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(ltr('${st.distance} ${st.unit}'),
                style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.text)
                    .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
            const SizedBox(height: 2),
            Text(ltr(st.pace), style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
          ]),
        ]),
      ),
    );
  }
}
