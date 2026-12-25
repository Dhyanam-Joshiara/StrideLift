import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/mobility.dart';
import '../models/split.dart';
import '../services/screen_awake.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'exercise_media.dart';
import 'exercise_preview.dart';
import 'glass.dart';
import 'route_view.dart' show routeClock;
import 'split_names.dart';
import 'svg_icon.dart';
import 'ui_kit.dart';

List<MobilityMove> movesFor(SplitDay work, {required bool warm}) => mobilityFor(
      work.muscles,
      sports: work.sports,
      warm: warm,
      allowed: (id) {
        final ex = fit.exerciseById(id);
        return ex != null && fit.fitsHere(ex) && !fit.isArchived(id);
      },
    );

int _minutesOf(List<MobilityMove> moves) => (moves.fold(0, (a, m) => a + m.seconds) / 60).ceil();

int mobilityMinutes(SplitDay work, {required bool warm}) => _minutesOf(movesFor(work, warm: warm));

void showMobilitySheet(BuildContext context, SplitDay work, {required bool warm}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MobilitySheet(work: work, warm: warm),
    );

class MobilityRow extends StatelessWidget {
  const MobilityRow(this.work, {super.key, required this.warm, this.color});

  final SplitDay work;
  final bool warm;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final moves = movesFor(work, warm: warm);
    if (moves.isEmpty) return const SizedBox.shrink();
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.98,
        onTap: () => showMobilitySheet(context, work, warm: warm),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 12, 8),
          decoration: BoxDecoration(color: color ?? gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: Row(children: [
            Icon(mobilityIcon(warm), size: 22, color: gc.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Text(warm ? t.mobWarm : t.mobCool,
                  style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            ),
            const SizedBox(width: 8),
            Text(t.mobMinutes(_minutesOf(moves)),
                style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

IconData mobilityIcon(bool warm) => warm ? PhosphorIconsRegular.fire : PhosphorIconsRegular.personSimpleTaiChi;

class MobilitySheet extends StatefulWidget {
  const MobilitySheet({super.key, required this.work, required this.warm});

  final SplitDay work;
  final bool warm;

  @override
  State<MobilitySheet> createState() => _MobilitySheetState();
}

class _MobilitySheetState extends State<MobilitySheet> {
  late final List<MobilityMove> _moves = movesFor(widget.work, warm: widget.warm);
  int _at = -1;
  int _left = 0;
  bool _paused = false;
  Timer? _timer;

  bool get _done => _at >= _moves.length;

  @override
  void dispose() {
    _timer?.cancel();
    if (_at >= 0 && !_done) unawaited(ScreenAwake.keepOn(fit.screenStaysOn));
    super.dispose();
  }

  void _start() {
    unawaited(ScreenAwake.keepOn(true));
    _go(0);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _go(int i) {
    HapticFeedback.mediumImpact();
    setState(() {
      _at = i;
      _paused = false;
      _left = _done ? 0 : _moves[i].seconds;
    });
    if (_done) {
      _timer?.cancel();
      unawaited(ScreenAwake.keepOn(fit.screenStaysOn));
      widget.warm ? fit.markWarm() : fit.markMobility();
    }
  }

  void _tick() {
    if (_paused || _done) return;
    if (_left <= 1) return _go(_at + 1);
    setState(() => _left--);
    if (_moves[_at].sides && _left == _moves[_at].seconds ~/ 2) HapticFeedback.heavyImpact();
  }

  Exercise _ex(MobilityMove m) => fit.exerciseById(m.id)!;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    if (_done) return _finished(gc);
    return _at < 0 ? _list(gc) : _playing(gc);
  }

  Widget _list(GymColors gc) => AppSheet(scroll: false, children: [
        SheetTitle(widget.warm ? t.mobWarm : t.mobCool,
            subtitle: widget.work.isRest ? null : t.mobFor(splitDayTitle(widget.work))),
        const SizedBox(height: 14),
        Flexible(
          child: SheetScroll(
            child: Column(children: [
              for (final m in _moves)
                Pressable(
                  scale: 0.98,
                  onTap: () => showExercisePreview(context, _ex(m), details: true),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(children: [
                      SizedBox(width: 58, child: ExerciseMedia(ex: _ex(m), height: 58, radius: 12, bordered: false)),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(exerciseName(_ex(m)), style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                          const SizedBox(height: 2),
                          Text(m.sides ? t.mobEachSide(m.seconds ~/ 2) : t.mobSeconds(m.seconds),
                              style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                        ]),
                      ),
                    ]),
                  ),
                ),
            ]),
          ),
        ),
        const SizedBox(height: 14),
        PrimaryButton(label: t.mobStart(_minutesOf(_moves)), icon: Ic.play, onTap: _start),
      ]);

  Widget _playing(GymColors gc) {
    final m = _moves[_at];
    final ex = _ex(m);
    final second = m.sides && _left <= m.seconds ~/ 2;
    return AppSheet(maxHeight: 0.92, children: [
      Text(t.mobStep(_at + 1, _moves.length),
          textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
      const SizedBox(height: 12),
      ExerciseMedia(ex: ex, height: 220, live: true),
      const SizedBox(height: 16),
      Text(exerciseName(ex),
          textAlign: TextAlign.center, style: AppTheme.f(21, weight: FontWeight.w800, color: gc.text)),
      if (m.sides) ...[
        const SizedBox(height: 4),
        Text(second ? t.mobSideTwo : t.mobSideOne,
            textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
      ],
      const SizedBox(height: 8),
      Text(routeClock(_left),
          textAlign: TextAlign.center, style: AppTheme.f(52, weight: FontWeight.w800, color: gc.text, height: 1.1)),
      const SizedBox(height: 12),
      ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
            value: 1 - _left / m.seconds, minHeight: 6, color: gc.ember, backgroundColor: gc.bgRaised2),
      ),
      const SizedBox(height: 18),
      Row(children: [
        Expanded(
          child: PrimaryButton(
              label: _paused ? t.mobResume : t.mobPause,
              bg: gc.bgRaised2,
              fg: gc.text,
              onTap: () => setState(() => _paused = !_paused)),
        ),
        const SizedBox(width: 10),
        Expanded(child: PrimaryButton(label: _at + 1 == _moves.length ? t.mobFinish : t.mobNext, onTap: () => _go(_at + 1))),
      ]),
    ]);
  }

  Widget _finished(GymColors gc) => AppSheet(children: [
        const SizedBox(height: 12),
        Icon(PhosphorIconsFill.checkCircle, size: 56, color: gc.sage),
        const SizedBox(height: 14),
        SheetTitle(widget.warm ? t.mobWarmDone : t.mobCoolDone, subtitle: widget.warm ? t.mobWarmDoneHint : t.mobCoolDoneHint),
        const SizedBox(height: 20),
        PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop()),
      ]);
}
