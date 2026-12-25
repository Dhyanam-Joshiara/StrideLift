import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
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

class HomeMotivationCards extends StatelessWidget {
  const HomeMotivationCards({super.key, this.updater, this.only});

  final AppUpdater? updater;
  final HomeExtraKind? only;

  @override
  Widget build(BuildContext context) {
    final u = updater ?? AppUpdater.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([fit, u, Guide.instance, OwnBackup.instance]),
      builder: (context, _) {
        final one = switch (only) {
          HomeExtraKind.backup => _backup(context),
          HomeExtraKind.cycle => _cycle(context),
          HomeExtraKind.challenge => _challenge(context),
          _ => null,
        };
        if (only != null) return one ?? const SizedBox.shrink();
        final waiting = !fit.onboarded ||
            nudgeAskDue ||
            u.offer ||
            (Guide.instance.active && Guide.instance.hintFor('home') != null);
        if (waiting) return const SizedBox.shrink();
        final card = _backup(context) ?? _cycle(context) ?? _challenge(context);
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

  Widget? _cycle(BuildContext context) => !fit.cycleOfferDue
      ? null
      : _card(context,
          icon: PhosphorIconsRegular.circleDashed,
          title: t.cycOffer,
          closeLabel: t.motAskNo,
          onClose: fit.declineCycle,
          onTap: fit.goCycle);

  Widget? _challenge(BuildContext context) {
    if (!fit.gamification || fit.challengeCardHidden || fit.missionCardDue) return null;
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
      radius: 20,
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 4, 8).resolve(Directionality.of(context)),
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
                        Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.3)),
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
              child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textSecondary),
            ),
          ),
        ),
      ]),
    );
  }
}
