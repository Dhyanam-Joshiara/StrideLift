import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/recovery.dart';
import '../services/beeper.dart';
import '../services/rest_alarm.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/ui_kit.dart';

bool get _sound => fit.alarmStyle != 'vibrate';

class RecoveryTip extends StatelessWidget {
  const RecoveryTip({super.key, this.extra});

  final String? extra;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      decoration: BoxDecoration(
        color: gc.bgRaised2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: gc.warn.withValues(alpha: 0.5)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(PhosphorIconsRegular.info, size: 16, color: gc.warn),
          const SizedBox(width: 8),
          Expanded(child: Text(t.recoveryTipTitle, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text))),
        ]),
        const SizedBox(height: 6),
        Text(extra == null ? t.recoveryTipBody : '$extra ${t.recoveryTipBody}',
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: LinkButton(t.recoveryTipOk, onTap: fit.seeRecoveryTip, color: gc.text, size: 13.5),
        ),
      ]),
    );
  }
}

class FeelPicker extends StatelessWidget {
  const FeelPicker({super.key, required this.value, required this.onChanged});

  final int? value;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.recoveryFeel, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
      const SizedBox(height: 10),
      Row(children: [
        for (var i = 1; i <= 5; i++) ...[
          if (i > 1) const SizedBox(width: 8),
          Expanded(
            child: Semantics(
              button: true,
              selected: value == i,
              label: '$i',
              child: Pressable(
                onTap: () {
                  HapticFeedback.selectionClick();
                  onChanged(value == i ? null : i);
                },
                scale: 0.94,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: value == i ? gc.text : gc.bgRaised2,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('$i',
                      style: AppTheme.f(16, weight: FontWeight.w800, color: value == i ? gc.bg : gc.textSecondary)),
                ),
              ),
            ),
          ),
        ],
      ]),
      const SizedBox(height: 6),
      Row(children: [
        Text(t.recoveryFeelLow, style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textTertiary)),
        const Spacer(),
        Text(t.recoveryFeelHigh, style: AppTheme.f(11, weight: FontWeight.w600, color: gc.textTertiary)),
      ]),
    ]);
  }
}

class _Ring extends CustomPainter {
  _Ring(this.progress, this.track, this.color);

  final double progress;
  final Color track;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final r = Rect.fromLTWH(6, 6, size.width - 12, size.height - 12);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, p..color = track);
    if (progress > 0) canvas.drawArc(r, -math.pi / 2, math.pi * 2 * progress.clamp(0.0, 1.0), false, p..color = color);
  }

  @override
  bool shouldRepaint(_Ring o) => o.progress != progress || o.color != color || o.track != track;
}

class GuidedTimer extends StatefulWidget {
  const GuidedTimer({super.key, required this.onFinish});

  final VoidCallback onFinish;

  @override
  State<GuidedTimer> createState() => _GuidedTimerState();
}

class _GuidedTimerState extends State<GuidedTimer> {
  Timer? _tick;
  late int _shownPhase = fit.recoveryLive?.clock.phase(DateTime.now()).index ?? 0;
  int _shownLeft = -1;

  bool get _visible => WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;

  @override
  void initState() {
    super.initState();
    if (fit.recoveryLive?.clock.elapsedAt(DateTime.now()) == 0) Beeper.instance.go(sound: _sound);
    _tick = Timer.periodic(const Duration(milliseconds: 200), (_) => _onTick());
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  void _onTick() {
    final clock = fit.recoveryLive?.clock;
    if (!mounted) return;
    if (clock == null) {
      _finish();
      return;
    }
    if (clock.paused) {
      setState(() {});
      return;
    }
    final now = DateTime.now();
    final at = clock.phase(now);
    if (at.index != _shownPhase) {
      final over = _shownPhase;
      _shownPhase = at.index;
      _phaseOver(over);
    } else if (at.index < clock.plan.length && at.left != _shownLeft && at.left <= 3 && at.left > 0 &&
        _visible) {
      Beeper.instance.tick(sound: _sound);
    }
    _shownLeft = at.left;
    if (clock.endedAt(now) && _visible) {
      _finish();
      return;
    }
    setState(() {});
  }

  void _phaseOver(int index) {
    if (!_visible) return;
    RestAlarm.instance.cancelRecoveryPhase(index);
    HapticFeedback.heavyImpact();
    Beeper.instance.go(sound: _sound);
  }

  void _togglePause() {
    HapticFeedback.selectionClick();
    if (fit.recoveryLive?.clock.paused ?? false) {
      fit.resumeRecoveryLive();
    } else {
      fit.pauseRecoveryLive();
    }
    setState(() {});
  }

  void _next() {
    HapticFeedback.selectionClick();
    fit.skipRecoveryPhase();
    _onTick();
  }

  void _finish() {
    _tick?.cancel();
    widget.onFinish();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final clock = fit.recoveryLive?.clock;
    if (clock == null) return const SizedBox.shrink();
    final plan = clock.plan;
    final e = clock.elapsedAt(DateTime.now());
    final at = phaseAt(plan, e);
    final over = at.index >= plan.length;
    final phase = over ? plan.last : plan[at.index];
    final progress = over ? 1.0 : at.into / math.max(1, phase.$2);
    final rounds = plan.where((p) => p.$1 == 'heat').length;
    final round = plan.take(math.min(at.index + 1, plan.length)).where((p) => p.$1 == 'heat').length;
    final tone = switch (phase.$1) {
      'heat' => gc.accent,
      'cold' => gc.info,
      _ => gc.textSecondary,
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 6),
      Center(
        child: SizedBox(
          width: 236,
          height: 236,
          child: CustomPaint(
            painter: _Ring(progress, gc.bgRaised2, gc.text),
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(over ? t.recoveryOvertime.toUpperCase() : recoveryPhaseName(phase.$1).toUpperCase(),
                    style: AppTheme.f(12, weight: FontWeight.w800, color: tone, letterSpacing: 1.6)),
                const SizedBox(height: 4),
                Ltr(
                  child: Text(over ? '+${clockOf(at.into)}' : clockOf(at.left),
                      style: AppTheme.f(50, weight: FontWeight.w800, color: gc.text, height: 1.05)),
                ),
                if (rounds > 1) ...[
                  const SizedBox(height: 6),
                  Text(t.recoveryRoundOf(math.max(1, round), rounds),
                      style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
                ],
              ]),
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Center(
        child: Ltr(
          child: Text(over ? clockOf(e) : '${clockOf(e)} / ${clockOf(clock.total)}',
              style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textTertiary)),
        ),
      ),
      const SizedBox(height: 18),
      Row(children: [
        Expanded(
          child: PrimaryButton(
            label: clock.paused ? t.recoveryResume : t.recoveryPause,
            onTap: _togglePause,
            bg: gc.bgRaised2,
            fg: gc.text,
          ),
        ),
        if (!over && at.index < plan.length - 1) ...[
          const SizedBox(width: 10),
          Expanded(child: PrimaryButton(label: t.recoveryNext, onTap: _next, bg: gc.bgRaised2, fg: gc.text)),
        ],
      ]),
      const SizedBox(height: 10),
      PrimaryButton(label: t.recoveryFinish, onTap: _finish),
    ]);
  }
}
