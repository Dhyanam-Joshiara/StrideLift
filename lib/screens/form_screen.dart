import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/run_after_cards.dart' show PacesCard;
import '../widgets/track_lanes.dart';
import '../widgets/ui_kit.dart';
import 'run_screen.dart' show runDistanceText;

(String, String) formZoneText(FormZone z) => switch (z) {
      FormZone.learning => (t.formLearning, t.formLearningBody),
      FormZone.easy => (t.formEasy, t.formEasyBody),
      FormZone.steady => (t.formSteady, t.formSteadyBody),
      FormZone.hard => (t.formHard, t.formHardBody),
      FormZone.tooHard => (t.formTooHard, t.formTooHardBody),
    };

class FormScreen extends StatelessWidget {
  const FormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) {
        final form = fit.trainingForm;
        final zone = form?.zone ?? FormZone.learning;
        final (title, body) = formZoneText(zone);
        final weeks = fit.runWeeks();
        final ran = weeks.any((w) => w.km > 0);
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              ScreenHeader(title: t.formTitle, onBack: fit.popRoute, titleSize: 22),
              const SizedBox(height: 18),
              TrackCard(
                progress: zone == FormZone.learning
                    ? (form?.history ?? 0) / TrainingForm.learnDays
                    : form!.days.last.fatigue / math.max(1, form.days.last.fitness) / 2,
                child: Padding(
                  padding: const EdgeInsets.only(right: 56),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: AppTheme.f(24, weight: FontWeight.w800, color: Colors.white, height: 1.15)),
                    const SizedBox(height: 8),
                    Text(body,
                        style: AppTheme.f(14, weight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.9), height: 1.45)),
                  ]),
                ),
              ),
              if (form != null && form.days.length > 6) ...[
                const SizedBox(height: 14),
                SoftCard(
                  borderColor: Colors.transparent,
                  padding: const EdgeInsets.all(18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Wrap(spacing: 18, runSpacing: 6, children: [
                      _key(gc, gc.accent, t.formFitness, form.days.last.fitness, false),
                      _key(gc, gc.warn, t.formFatigue, form.days.last.fatigue, true),
                    ]),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 150,
                      child: Semantics(
                        label:
                            '${t.formFitness} ${form.days.last.fitness.round()}, ${t.formFatigue} ${form.days.last.fatigue.round()}',
                        child: CustomPaint(
                          painter: _FormPainter(
                              form.days.length > 90 ? form.days.sublist(form.days.length - 90) : form.days,
                              gc.accent,
                              gc.warn,
                              gc.border),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text(t.shortDate(form.days[math.max(0, form.days.length - 90)].day),
                          style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                      Text(t.shortDate(form.days.last.day),
                          style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                    ]),
                  ]),
                ),
              ],
              if (fit.runFitness != null) ...[const SizedBox(height: 14), const PacesCard()],
              if (ran) ...[
                const SizedBox(height: 14),
                SoftCard(
                  borderColor: Colors.transparent,
                  padding: const EdgeInsets.all(18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(t.formWeeks, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 4),
                    Text(t.formThisWeek(runDistanceText(weeks.last.km, digits: 1)),
                        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                    const SizedBox(height: 16),
                    _weekBars(gc, weeks),
                  ]),
                ),
              ],
              const SizedBox(height: 14),
              SoftCard(
                borderColor: Colors.transparent,
                padding: const EdgeInsets.all(18),
                child: Text(t.formHow,
                    style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.5)),
              ),
              if (fit.routesOn && fit.sessions.any((s) => s.route != null)) ...[
                const SizedBox(height: 14),
                GhostButton(label: t.formBests, icon: PhosphorIconsRegular.trophy, onTap: fit.goRoutes),
              ],
            ]),
          ),
        );
      },
    );
  }

  Widget _key(GymColors gc, Color color, String label, double value, bool dashed) =>
      Row(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          width: 18,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            for (var i = 0; i < (dashed ? 2 : 1); i++)
              Container(
                  width: dashed ? 7 : 18,
                  height: 4,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
          ]),
        ),
        const SizedBox(width: 8),
        Text(label, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
        const SizedBox(width: 6),
        Text('${value.round()}', style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
      ]);

  Widget _weekBars(GymColors gc, List<({DateTime start, double km})> weeks) {
    final top = weeks.fold(0.0, (m, w) => math.max(m, w.km));
    const height = 100.0;
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      for (final (i, w) in weeks.indexed)
        Expanded(
          child: Semantics(
            label: '${t.shortDate(w.start)}, ${runDistanceText(w.km, digits: 1)}',
            child: ExcludeSemantics(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Container(
                  height: w.km <= 0 ? 3 : math.max(6, height * w.km / top),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: w.km <= 0
                        ? gc.bgRaised2
                        : i == weeks.length - 1
                            ? gc.ember
                            : gc.accent.withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                const SizedBox(height: 6),
                Text(i.isOdd ? '${w.start.day}/${w.start.month}' : '',
                    softWrap: false,
                    overflow: TextOverflow.visible,
                    textScaler: TextScaler.noScaling,
                    style: AppTheme.f(10.5, weight: FontWeight.w500, color: gc.textSecondary)),
              ]),
            ),
          ),
        ),
    ]);
  }
}

class _FormPainter extends CustomPainter {
  const _FormPainter(this.days, this.fitness, this.fatigue, this.grid);

  final List<FormDay> days;
  final Color fitness;
  final Color fatigue;
  final Color grid;

  @override
  void paint(Canvas canvas, Size size) {
    if (days.length < 2) return;
    final top = days.fold(1.0, (m, d) => math.max(m, math.max(d.fitness, d.fatigue))) * 1.08;
    final rule = Paint()
      ..color = grid.withValues(alpha: 0.6)
      ..strokeWidth = 1;
    for (final f in const [0.0, 0.5, 1.0]) {
      canvas.drawLine(Offset(0, size.height * f), Offset(size.width, size.height * f), rule);
    }
    Path line(double Function(FormDay) of) {
      final p = Path();
      for (final (i, d) in days.indexed) {
        final x = size.width * i / (days.length - 1), y = size.height * (1 - of(d) / top);
        i == 0 ? p.moveTo(x, y) : p.lineTo(x, y);
      }
      return p;
    }

    final pen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final m in line((d) => d.fatigue).computeMetrics()) {
      for (var at = 0.0; at < m.length; at += 11) {
        canvas.drawPath(m.extractPath(at, math.min(at + 6, m.length)), pen..color = fatigue);
      }
    }
    canvas.drawPath(line((d) => d.fitness), pen..color = fitness);
  }

  @override
  bool shouldRepaint(_FormPainter old) => old.days != days || old.fitness != fitness || old.fatigue != fatigue || old.grid != grid;
}
