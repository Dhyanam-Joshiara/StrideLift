import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/run_screen.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'look/look_icon.dart';
import 'route_view.dart' show routeClock;
import 'ui_kit.dart';

class LiveRunCard extends StatelessWidget {
  const LiveRunCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: RunTracker.instance,
      builder: (context, _) {
        final run = RunTracker.instance;
        if (!run.active) return const SizedBox.shrink();
        final detail = '${run.phase == RunPhase.paused || run.autoPaused ? t.runPaused : t.runRecording} · ${run.indoor ? '' : '${runDistanceText(run.km, activity: run.activity)} · '}${routeClock(run.activeSec)}';
        return Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: fit.goRun,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SoftCard(
              radius: 20,
              borderColor: gc.accent,
              padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
              child: Row(children: [
                run.hasStations
                    ? const LookIcon(LookIcons.sled, size: 28)
                    : Icon(runActivityIcon(run.activity), size: 26, color: gc.accent),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(run.hasStations ? t.rcMixName : runActivityName(run.activity), style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 2),
                    Text(detail,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                  ]),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                  child: Icon(PhosphorIconsBold.arrowRight, size: 17, color: gc.onEmber),
                ),
              ]),
            )),
          ),
        );
      },
    );
  }
}
