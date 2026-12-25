import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/interval_plan.dart';
import '../models/race_data.dart';
import '../services/run_tracker.dart';
import '../services/screen_awake.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/line_track.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/race_parts.dart';
import '../widgets/route_view.dart' show routeClock;
import '../widgets/ui_kit.dart';
import 'interval_sheet.dart' show runStepName;

const kStationOthers = [('burpee', 25), ('kettlebell-swing', 40), ('reverse-lunge', 40)];

typedef StationRoundView = ({int n, int? run, int? station, int runMeters});

List<StationRoundView> stationRounds(List<RunStep> steps) {
  final out = <StationRoundView>[];
  int? run;
  var meters = 0;
  for (final (i, s) in steps.indexed) {
    if (s.kind == RunStepKind.work) {
      run = i;
      meters = s.meters;
    } else if (s.kind == RunStepKind.station) {
      out.add((n: out.length + 1, run: run, station: i, runMeters: meters));
      run = null;
      meters = 0;
    }
  }
  return out;
}

String stationSpoken(IntervalGuide g, AppLocalizations text) {
  final s = g.step;
  if (s == null) return text.rcSaidEnd;
  if (g.stationOf(s) case final target?) return text.rcSaidStation(stationName(target.id).toLowerCase(), stationAmount(target));
  if (s.kind == RunStepKind.work) return text.rcSaidRun(stationMeters(s.meters));
  return '${runStepName(s.kind, text: text)}.';
}

class StationLive extends StatefulWidget {
  const StationLive({
    super.key,
    required this.run,
    required this.onPause,
    required this.onResume,
    required this.onFinish,
    required this.onThrow,
  });

  final RunTracker run;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onFinish;
  final VoidCallback onThrow;

  @override
  State<StationLive> createState() => _StationLiveState();
}

class _StationLiveState extends State<StationLive> {
  static const _tapPause = Duration(seconds: 2);
  static const _undoFor = Duration(seconds: 10);

  final Map<int, StationTarget> _planned = {};
  DateTime? _tapped;
  bool _all = false;

  RunTracker get run => widget.run;
  IntervalGuide get g => run.guide!;

  @override
  void initState() {
    super.initState();
    unawaited(ScreenAwake.keepOn(true));
  }

  @override
  void dispose() {
    if (!fit.keepScreenOn || !fit.isSessionActive) unawaited(ScreenAwake.keepOn(false));
    super.dispose();
  }

  bool get _paused => run.phase == RunPhase.paused;

  bool get _mayUndo =>
      _tapped != null && g.ends.isNotEmpty && DateTime.now().difference(_tapped!) < _undoFor;

  void _next() {
    if (g.finished) return widget.onFinish();
    final last = _tapped;
    if (last != null && DateTime.now().difference(last) < _tapPause) return;
    _tapped = DateTime.now();
    HapticFeedback.heavyImpact();
    run.skipStep();
  }

  void _undo() {
    HapticFeedback.selectionClick();
    setState(() => _tapped = null);
    run.backStep();
  }

  String get _doneLabel {
    final s = g.step, next = g.next;
    if (s == null) return t.runFinish;
    if (next == null) return t.rcLastDone;
    if (g.stationOf(next) case final target?) {
      final name = stationName(target.id).toLowerCase();
      return s.kind == RunStepKind.work ? t.rcRunDone(name) : t.rcPartDoneNext(name);
    }
    if (next.kind == RunStepKind.work) {
      final far = stationMeters(next.meters);
      return s.kind == RunStepKind.station ? t.rcStationDoneRun(far) : t.rcPartDoneNext('${t.rcRun} $far');
    }
    return t.rcPartDoneNext(runStepName(next.kind));
  }

  double _took(int? step) {
    if (step == null) return 0;
    final at = g.ends.indexWhere((e) => e.step == step + 1);
    if (at < 0) return 0;
    return g.ends[at].sec - (at == 0 ? 0 : g.ends[at - 1].sec);
  }

  double _sum(RunStepKind kind) {
    var all = 0.0;
    for (final (i, s) in g.steps.indexed) {
      if (s.kind == kind) all += _took(i);
    }
    return all + (g.step?.kind == kind ? run.activeSec - g.fromSec : 0);
  }

  @override
  Widget build(BuildContext context) {
    final step = g.step;
    final target = g.stationOf(step);
    final tone = step?.kind == RunStepKind.station ? GroundTone.tartan : GroundTone.bib;
    final label = _paused ? t.runResume : _doneLabel;
    return Ground(
      tone: tone,
      top: _top(tone, step, target),
      sheet: _rounds(context, target),
      bar: GoButton(label: label, height: 58, onTap: _paused ? widget.onResume : _next),
    );
  }

  Widget _top(GroundTone tone, RunStep? step, StationTarget? target) {
    final word = AppTheme.f(15, weight: FontWeight.w600, color: tone.text, height: 1.3);
    final stations = g.stations.length;
    final (kicker, name, amount, look) = switch (step) {
      null => ('', t.rcSaidEnd, '', LookIcons.medal),
      _ when target != null => (
          t.rcStationOf(step.rep, stations),
          stationName(target.id),
          stationAmount(target),
          stationLook(target.id)
        ),
      _ when step.kind == RunStepKind.work => (
          t.rcRunOf(step.rep, g.reps),
          t.rcRun,
          _left(step),
          LookIcons.run
        ),
      _ => ('', runStepName(step.kind), ltr(routeClock(step.sec)), LookIcons.shoe),
    };
    final clock = step == null ? run.activeSec : (run.activeSec - g.fromSec).round().clamp(0, 1 << 30);
    final wide = !lookBig(context) && !lookNarrow(context);
    final numbers = [
      (t.rcTotal, run.activeSec),
      if (wide) (t.rcRunning, _sum(RunStepKind.work).round()),
      if (wide) (t.rcStationsWord, _sum(RunStepKind.station).round()),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(
            tone: tone,
            label: MaterialLocalizations.of(context).backButtonTooltip,
            icon: PhosphorIconsBold.caretDown,
            onTap: fit.popRoute),
        const SizedBox(width: 12),
        Expanded(
          child: Text(_paused ? t.runPaused : t.rcMixName,
              style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.2)),
        ),
        GroundButton(
            tone: tone,
            label: _paused ? t.runResume : t.runPause,
            icon: _paused ? PhosphorIconsFill.play : PhosphorIconsFill.pause,
            onTap: _paused ? widget.onResume : widget.onPause),
        const SizedBox(width: 8),
        GroundButton(tone: tone, label: t.rcMenu, icon: PhosphorIconsBold.dotsThree, onTap: _menu),
      ]),
      const SizedBox(height: 14),
      Semantics(
        liveRegion: true,
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (kicker.isNotEmpty) Text(kicker, style: word),
              FitTitle(name,
                  style: AppTheme.f(34, weight: FontWeight.w800, color: tone.text, height: 1.08, letterSpacing: -0.6)),
              if (amount.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(amount, style: AppTheme.f(17, weight: FontWeight.w700, color: tone.text, height: 1.25)),
              ],
            ]),
          ),
          const SizedBox(width: 10),
          LookIcon(look, size: wide ? 74 : 52, color: tone.text, accent: tone.text == kInk ? kInk : kBib),
        ]),
      ),
      const SizedBox(height: 8),
      DisplayScale(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(ltr(routeClock(clock)),
              maxLines: 1,
              style: AppTheme.f(76, weight: FontWeight.w800, color: tone.text, height: 1, letterSpacing: -2.5)
                  .copyWith(fontFeatures: kTabular)),
        ),
      ),
      const SizedBox(height: 10),
      Row(children: [
        for (final (label, sec) in numbers)
          Expanded(
            child: MergeSemantics(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(ltr(routeClock(sec)),
                    style: AppTheme.f(21, weight: FontWeight.w700, color: tone.text, height: 1.1)
                        .copyWith(fontFeatures: kTabular)),
                Text(label, style: AppTheme.f(14, weight: FontWeight.w600, color: tone.text, height: 1.3)),
              ]),
            ),
          ),
      ]),
      if (!run.indoor && !_paused && step?.kind == RunStepKind.work && (run.samples.isEmpty || run.signalLost)) ...[
        const SizedBox(height: 8),
        Text(run.samples.isEmpty ? t.runSearching : t.runGpsWeak, style: word),
      ],
      const SizedBox(height: 6),
    ]);
  }

  String _left(RunStep step) {
    final far = stationMeters(step.meters);
    if (run.indoor) return far;
    final left = (g.leftMeters(run.meters) / 10).ceil() * 10;
    return '$far, ${t.rcLeftMetres(groupedInt(left))}';
  }

  Widget _rounds(BuildContext context, StationTarget? target) {
    final gc = context.gc;
    final all = stationRounds(g.steps);
    final small = lookBig(context) || lookNarrow(context);
    final at = g.index;
    final here = all.indexWhere((r) => at <= (r.station ?? 0));
    final shown = small && !_all
        ? [for (final (i, r) in all.indexed) if (here >= 0 && (i == here || i == here + 1)) r]
        : all;
    final link = target == null || stationById(target.id) == null
        ? null
        : LinkButton(t.rcNotHere(stationName(target.id).toLowerCase()), onTap: _swap);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 12, children: [
        if (!small)
          Text('${t.rcRun}, ${t.rcThenStation}',
              style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
        if (_mayUndo && !_paused) LinkButton(t.rcUndo, onTap: _undo) else ?link,
      ]),
      LineTrack(
        rowHeight: 45,
        leadWidth: small ? 56 : 48,
        highlight: true,
        stops: [for (final r in shown) _round(gc, r, at)],
      ),
      if (small) Center(child: LinkButton(_all ? t.rcFewRounds : t.rcAllRounds, onTap: () => setState(() => _all = !_all))),
    ]);
  }

  LineStop _round(GymColors gc, StationRoundView r, int at) {
    final target = g.stations[g.steps[r.station!].rep - 1];
    final empty = target.meters == 0 && target.reps == 0 && target.sec == 0;
    final name = empty ? stationName(target.id) : '${stationName(target.id)}, ${stationAmount(target)}';
    final ran = _took(r.run), stood = _took(r.station);
    final now = r.run == at || r.station == at;
    final lead = ran > 0 ? routeClock(ran.round()) : r.run == null ? '' : stationMeters(r.runMeters);
    return LineStop(
      id: 's${r.n}',
      title: name,
      lead: ltr(lead),
      time: stood <= 0 ? '' : empty ? '–' : ltr(routeClock(stood.round())),
      look: stationLook(target.id),
      state: now ? StopState.now : at > r.station! ? StopState.done : StopState.open,
      into: LineKind.run,
      line: LineKind.lift,
      body: !now
          ? null
          : Padding(
              padding: const EdgeInsetsDirectional.only(end: 8, top: 4, bottom: 4),
              child: Row(children: [
                LookIcon(stationLook(target.id), size: 24),
                const SizedBox(width: 10),
                Expanded(
                    child: Text(name, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.2))),
                const SizedBox(width: 8),
                Text(r.run == at ? t.rcRun : t.rcNow,
                    style: AppTheme.f(15, weight: FontWeight.w700, color: gc.sage)),
              ]),
            ),
    );
  }

  int? get _station => g.step?.kind == RunStepKind.station ? g.step!.rep - 1 : null;

  Future<void> _swap() async {
    final index = _station;
    if (index == null) return;
    final now = g.stations[index];
    final planned = _planned[index] ?? now;
    final station = stationById(planned.id);
    final share = station == null
        ? 1.0
        : station.reps > 0
            ? planned.reps / station.reps
            : planned.meters / station.meters;
    int near(int v, int step) => ((v * share / step).round() * step).clamp(step, v);
    final options = [
      if (station != null)
        StationTarget(station.swap,
            reps: station.swapReps == 0 ? 0 : near(station.swapReps, 5),
            sec: station.swapSec == 0 ? 0 : near(station.swapSec, 30)),
      for (final (id, reps) in kStationOthers)
        if (station?.swap != id) StationTarget(id, reps: near(reps, 5)),
    ];
    final picked = await showAppSheet<StationTarget>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(t.rcNotHereTitle, subtitle: t.rcNotHereBody),
        const SizedBox(height: 16),
        OptionGroup([
          if (now.id != planned.id)
            OptionItem('${t.rcAsPlanned}: ${stationName(planned.id)}',
                detail: stationAmount(planned), onTap: () => Navigator.of(sheet).pop(planned)),
          for (final o in options)
            OptionItem(stationName(o.id), detail: stationAmount(o), onTap: () => Navigator.of(sheet).pop(o)),
        ]),
      ]),
    );
    if (picked == null) return;
    _planned.putIfAbsent(index, () => now);
    run.changeStation(index, picked);
  }

  static bool _weighted(StationTarget s) {
    final station = stationById(s.id), ex = fit.exerciseById(s.id);
    if (s.kg > 0) return true;
    if (station != null) return station.kg(StationClass.women) > 0;
    return ex != null && !fit.isCardio(s.id) && fit.modeOf(s.id) != 'time' && !fit.isRepsOnly(s.id);
  }

  Future<void> _weight() async {
    final index = _station;
    if (index == null) return;
    final now = g.stations[index];
    final typed = await askNumber(context,
        title: '${stationName(now.id)} (${fit.units})', initial: fit.weightValue(now.kg), decimal: true);
    if (typed == null || typed < 0) return;
    run.changeStation(index,
        StationTarget(now.id, meters: now.meters, reps: now.reps, sec: now.sec, kg: fit.fromDisplayWeight(typed)));
  }

  Future<void> _finishNow() async {
    final ok = await askConfirm(context,
        title: t.rcFinishNow, body: t.rcFinishNowBody, confirmLabel: t.rcFinishNow, cancelLabel: t.cancel);
    if (ok) widget.onFinish();
  }

  Future<void> _throw() async {
    final ok = await askConfirm(context,
        title: t.rcThrowTitle, body: t.rcThrowBody, confirmLabel: t.rcThrow, cancelLabel: t.cancel, danger: true);
    if (ok) widget.onThrow();
  }

  void _menu() => showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (sheet) {
          void go(VoidCallback act) {
            Navigator.of(sheet).pop();
            act();
          }

          return AppSheet(children: [
            SheetTitle(t.rcMixName),
            const SizedBox(height: 16),
            OptionGroup([
              if (g.ends.isNotEmpty)
                OptionItem(t.rcUndo, icon: PhosphorIconsRegular.arrowUUpLeft, onTap: () => go(_undo)),
              if (!g.finished) OptionItem(t.rcSkip, icon: PhosphorIconsRegular.skipForward, onTap: () => go(run.skipPart)),
              if (_station != null) ...[
                OptionItem(t.rcNotHereTitle, icon: PhosphorIconsRegular.swap, onTap: () => go(_swap)),
                if (_weighted(g.stations[_station!]))
                  OptionItem(t.rcWeight, icon: PhosphorIconsRegular.barbell, onTap: () => go(_weight)),
              ],
              OptionItem(t.rcFinishNow,
                  icon: PhosphorIconsRegular.flagCheckered, detail: t.rcFinishNowBody, onTap: () => go(_finishNow)),
              OptionItem(t.rcThrow, icon: PhosphorIconsRegular.trash, danger: true, onTap: () => go(_throw)),
            ]),
          ]);
        },
      );
}
