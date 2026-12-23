import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/recap_screen.dart' show openRecap;
import '../services/app_updater.dart';
import '../services/guide.dart';
import '../services/own_backup.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'challenge_text.dart';
import 'liquid_notch.dart' show showNotchToast;
import 'motivation_sheet.dart' show nudgeAskDue;
import 'ui_kit.dart';
import 'week_sheet.dart';

class HomeMotivationCards extends StatelessWidget {
  const HomeMotivationCards({super.key, this.updater});

  final AppUpdater? updater;

  @override
  Widget build(BuildContext context) {
    final u = updater ?? AppUpdater.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([fit, u, Guide.instance, OwnBackup.instance]),
      builder: (context, _) {
        final waiting = !fit.onboarded ||
            nudgeAskDue ||
            u.offer ||
            (Guide.instance.active && Guide.instance.hintFor('home') != null);
        if (waiting) return const SizedBox.shrink();
        final card = _backup(context) ?? _week(context) ?? _challenge(context);
        return card == null ? const SizedBox.shrink() : Padding(padding: const EdgeInsets.only(bottom: 14), child: card);
      },
    );
  }

  Widget? _backup(BuildContext context) {
    final b = OwnBackup.instance;
    if (b.askDue) {
      return _card(context,
          icon: PhosphorIconsRegular.shieldCheck,
          title: t.bkAskHome,
          closeLabel: t.motAskNo,
          onClose: b.declineAsk,
          onTap: () async {
            final host = Navigator.of(context).context;
            if (!await b.askAccess() && host.mounted) showNotchToast(host, t.bkDenied, subtitle: t.bkDeniedHint);
          });
    }
    if (!b.staleDue) return null;
    return _card(context,
        icon: PhosphorIconsRegular.shieldCheck,
        title: b.lastAt == null ? t.bkStaleHomeNever : t.bkStaleHome(t.dayAndMonth(b.lastAt!)),
        closeLabel: t.tipsClose,
        onClose: b.closeStale,
        onTap: () {
          b.closeStale();
          fit.pushRoute('preferences/data');
        });
  }

  Widget? _week(BuildContext context) {
    final today = todayDate();
    if (today != fit.weekStartDate || !fit.weekUnseen) return null;
    final host = Navigator.of(context).context;
    if (today.day == 1) {
      final last = DateTime(today.year, today.month - 1);
      if (fit.sessions.any((s) => s.dayKey.year == last.year && s.dayKey.month == last.month)) {
        return _card(context,
            icon: PhosphorIconsRegular.calendarStar,
            title: t.wkMonthCard(t.monthInline(last.month)),
            closeLabel: t.tipsClose,
            onClose: fit.markWeekSeen,
            onTap: () {
              openRecap(host);
              fit.markWeekSeen();
            });
      }
    }
    final week = weekSummary(shiftDays(fit.weekStartDate, -7));
    if (week.workouts == 0) return null;
    return _card(context,
        icon: PhosphorIconsRegular.chartBar,
        title: t.wkCard(weekLine(week)),
        closeLabel: t.tipsClose,
        onClose: fit.markWeekSeen,
        onTap: () {
          showWeekSheet(host);
          fit.markWeekSeen();
        });
  }

  Widget? _challenge(BuildContext context) {
    if (!fit.gamification || fit.challengeCardHidden) return null;
    final plan = fit.currentPlan;
    if (plan != null && fit.goalsDone(plan) < plan.goals.length) {
      final share = plan.goals.fold(0.0, (a, g) => a + (fit.goalValue(plan, g.kind) / g.target).clamp(0.0, 1.0)) /
          plan.goals.length;
      return _card(context,
          icon: PhosphorIconsRegular.flagBanner,
          title: '${t.chMonth}: ${t.chGoalsDone(fit.goalsDone(plan))}',
          progress: share,
          closeLabel: t.chHide,
          onClose: fit.hideChallengeCard,
          onTap: fit.goChallenges);
    }
    final own = fit.runningChallenges.where((c) => !fit.ownReached(c)).firstOrNull;
    if (own == null) return null;
    return _card(context,
        icon: PhosphorIconsRegular.flagBanner,
        title: '${challengeName(own)}: ${challengeProgress(own)}',
        progress: (fit.ownValue(own) / own.target).clamp(0.0, 1.0),
        closeLabel: t.chHide,
        onClose: fit.hideChallengeCard,
        onTap: fit.goChallenges);
  }

  Widget _card(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String closeLabel,
    required VoidCallback onClose,
    required VoidCallback onTap,
    double? progress,
  }) {
    final gc = context.gc;
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 4, 6).resolve(Directionality.of(context)),
      child: Row(children: [
        Expanded(
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: onTap,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(children: [
                  Icon(icon, size: 20, color: gc.accent),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                        if (progress != null) ...[
                          const SizedBox(height: 7),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 4,
                              backgroundColor: gc.text.withValues(alpha: 0.07),
                              valueColor: AlwaysStoppedAnimation<Color>(gc.accent),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
        Semantics(
          container: true,
          button: true,
          label: closeLabel,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onClose,
            child: SizedBox.square(
              dimension: 44,
              child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary),
            ),
          ),
        ),
      ]),
    );
  }
}
