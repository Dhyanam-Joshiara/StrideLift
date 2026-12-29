import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/interval_plan.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../models/run_details.dart' show GoalRace;
import '../models/run_line.dart';
import '../screens/interval_sheet.dart';
import '../screens/run_screen.dart';
import '../services/local_store.dart';
import '../services/media_store.dart';
import '../services/run_photos.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'auto_pause_sheet.dart';
import 'beat_line.dart' show standIcon;
import 'file_thumb.dart';
import 'look/ground.dart';
import 'look/line_track.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'rival_bar.dart';
import 'route_map.dart';
import 'route_view.dart' show routeClock, routeLineColor;
import 'run_plan_parts.dart';
import 'ui_kit.dart';

const kRideStop = 5;

int runStopEvery(RunActivity a) => a == RunActivity.ride ? kRideStop : 1;

String runStopName(int n, bool miles) => miles ? t.rlMile('$n') : t.rlKm('$n');

String runMinutes(int sec) {
  final min = math.max(1, (sec / 60).round());
  return min < 60 ? ltr('$min min') : ltr('${min ~/ 60} h${min % 60 == 0 ? '' : ' ${min % 60} min'}');
}

String runLeft(double meters, bool miles) {
  if (miles) {
    final mi = meters / 1000 / kKmPerMile;
    return ltr(mi >= 0.1 ? '${decimalText(mi.toStringAsFixed(1))} mi' : '${math.max(1, (meters / 0.9144 / 10).ceil()) * 10} yd');
  }
  if (meters > 990) {
    final km = (meters / 100).round() / 10;
    return ltr('${decimalText(km.toStringAsFixed(km % 1 == 0 ? 0 : 1))} km');
  }
  return ltr('${math.max(1, (meters / 10).ceil()) * 10} m');
}

String runPerUnit(double secPerKm, RunActivity a) {
  if (a == RunActivity.ride) return runPaceText(secPerKm, a);
  final miles = fit.isMiFor(a.exerciseId);
  final time = ltr(routeClock((miles ? secPerKm * kKmPerMile : secPerKm).round()));
  return miles ? t.rlPerMile(time) : t.rlPerKm(time);
}

GoalRace? raceNow(RunTracker run) {
  final start = run.startedAt;
  if (start == null || run.activity != RunActivity.run || run.guide != null) return null;
  final race = fit.raceOn(dayOf(start));
  if (race == null) return null;
  final result = fit.raceResult(race);
  return result != null && fit.runKmOf(result) > race.km * 0.9 ? null : race;
}

RunTarget? runTarget(RunTracker run, GoalRace? race) {
  final g = run.guide;
  if (g != null) {
    if (RunLine.stepped(g) || g.steps.isEmpty) return null;
    final only = g.steps.single;
    return only.meters > 0 ? RunTarget.distance(only.meters.toDouble()) : RunTarget.time(only.sec);
  }
  return race == null ? null : RunTarget.distance(race.km * 1000);
}

String runLiveName(RunTracker run, GoalRace? race) {
  if (race != null) return raceName(race);
  final planned = run.guide?.planned ?? false ? fit.runToday : null;
  return planned == null ? runActivityName(run.activity) : plannedRunName(planned);
}

enum RunSignal { recording, paused, resting, searching, weak }

@immutable
class RunFrame {
  const RunFrame({
    required this.state,
    required this.name,
    required this.heading,
    required this.stops,
    required this.openEnd,
    required this.banner,
    required this.next,
    required this.recovered,
    required this.askStill,
    required this.everRested,
    required this.cap,
    required this.ghost,
    required this.miles,
  });

  final RunSignal state;
  final String name;
  final String heading;
  final List<LineStop> stops;
  final bool openEnd;
  final bool banner;
  final bool next;
  final bool recovered;
  final bool askStill;
  final bool everRested;
  final double? cap;
  final LineGhost? ghost;
  final bool miles;

  bool get paused => state == RunSignal.paused;
  bool get resting => state == RunSignal.resting;

  String get status => switch (state) {
        RunSignal.paused || RunSignal.resting => t.runPaused,
        RunSignal.searching => t.runSearching,
        RunSignal.weak => t.runGpsWeak,
        RunSignal.recording => t.runRecording,
      };

  @override
  bool operator ==(Object other) =>
      other is RunFrame &&
      other.state == state &&
      other.name == name &&
      other.heading == heading &&
      listEquals(other.stops, stops) &&
      other.openEnd == openEnd &&
      other.banner == banner &&
      other.next == next &&
      other.recovered == recovered &&
      other.askStill == askStill &&
      other.everRested == everRested &&
      other.cap == cap &&
      other.ghost == ghost &&
      other.miles == miles;

  @override
  int get hashCode => Object.hash(state, name, heading, Object.hashAll(stops), openEnd, banner, next, recovered, askStill,
      everRested, cap, ghost, miles);
}

typedef RunRivalLine = ({String text, int sign, bool waits});

class RunBoard {
  RunBoard(this.run) {
    read();
  }

  final RunTracker run;

  final distance = ValueNotifier('');
  final next = ValueNotifier((long: '', short: ''));
  final time = ValueNotifier('');
  final pace = ValueNotifier('');
  final average = ValueNotifier('');
  final here = ValueNotifier(const LineNow());
  final rival = ValueNotifier<RunRivalLine?>(null);
  late final frame = ValueNotifier<RunFrame>(_frame());

  double? _end;
  double? _doneAt;
  int? _doneSec;
  double _before = 0;
  int _beforeSec = 0;
  DateTime? _of;
  double? _usual;
  double? _cap;
  GoalRace? _race;
  late RunLine _line;

  bool get miles => fit.isMiFor(run.activity.exerciseId);

  void dispose() {
    for (final n in [distance, next, time, pace, average, here, rival, frame]) {
      n.dispose();
    }
  }

  void read({bool again = false}) {
    if (!run.active) return;
    if (again || _of != run.startedAt) _race = raceNow(run);
    if (_of != run.startedAt) {
      _of = run.startedAt;
      _end = null;
      _doneAt = null;
      _doneSec = null;
      _before = run.meters;
      _beforeSec = run.activeSec;
      _usual = fit.usualRunPace;
      _cap = run.activity == RunActivity.run ? fit.runCap?.cap : null;
    }
    final target = runTarget(run, _race);
    _reached(target);
    _line = RunLine.of(
      meters: run.meters,
      sec: run.activeSec,
      splits: miles ? run.miSplits : run.kmSplits,
      unit: miles ? 1000 * kKmPerMile : 1000,
      every: runStopEvery(run.activity),
      target: target,
      pace: run.meters < 500 ? _usual ?? run.secPerKm : run.secPerKm,
      endBefore: _end,
      finished: _doneAt == null ? null : (meters: _doneAt!, sec: _doneSec),
      guide: run.guide,
    );
    _end = _line.end;
    distance.value = runDistanceText(run.km, activity: run.activity);
    time.value = ltr(routeClock(run.activeSec));
    pace.value = _short(run.recentSecPerKm);
    average.value = _short(run.secPerKm);
    next.value = _next(target);
    here.value = _here();
    rival.value = _rival();
    frame.value = _frame();
    _before = run.meters;
    _beforeSec = run.activeSec;
  }

  void _reached(RunTarget? target) {
    final g = run.guide;
    if (target?.sec != null) {
      if (g != null && g.finished && g.ends.isNotEmpty) {
        _doneAt = g.ends.last.meters;
        _doneSec = g.ends.last.sec.round();
      }
      return;
    }
    final to = target?.meters;
    if (to == null || run.meters < to) {
      _doneAt = null;
      _doneSec = null;
      return;
    }
    if (_doneAt != null) return;
    _doneAt = to;
    final step = run.meters - _before;
    if (step > 0 && _before < to) {
      _doneSec = (_beforeSec + (run.activeSec - _beforeSec) * (to - _before) / step).round();
    }
  }

  String _short(double? secPerKm) {
    return runPaceText(secPerKm, run.activity).replaceFirst(RegExp(r' (/km|/mi|km/h|mph)'), '');
  }

  ({String long, String short}) _next(RunTarget? target) {
    if (RunLine.stepped(run.guide)) return (long: '', short: '');
    if (_doneAt != null) {
      final text = run.guide?.planned ?? false ? t.rpRunDone : t.rlFinished;
      return (long: text, short: text);
    }
    final stop = _line.next!;
    if (stop.kind == RunMarkKind.finish) {
      final sec = target?.sec;
      final text = t.rlFinishIn(sec == null ? runLeft(stop.meters - run.meters, miles) : ltr(routeClock(math.max(0, sec - run.activeSec))));
      return (long: text, short: text);
    }
    final name = runStopName(stop.n, miles);
    final left = runLeft(stop.meters - run.meters, miles);
    return (long: t.rlNext(name, left), short: t.rlNextShort(name, left));
  }

  LineNow _here() {
    final stand = run.rivalStand;
    final recent = run.recentSecPerKm, average = run.secPerKm;
    var gap = 0;
    if (recent != null && average != null && _line.done.isNotEmpty) {
      if (run.activity == RunActivity.ride) {
        final d = 3600 / recent - 3600 / average;
        gap = d >= 1 ? 1 : d <= -1 ? -1 : 0;
      } else {
        final d = (average - recent) * (miles ? kKmPerMile : 1);
        gap = d >= 3 ? 1 : d <= -3 ? -1 : 0;
      }
    }
    final pace = recent == null || recent > 3600 ? '' : runPerUnit(recent, run.activity);
    return LineNow(
      at: _line.at,
      time: RunLine.stepped(run.guide) ? '' : ltr(routeClock(run.unitSec(miles: miles, every: runStopEvery(run.activity)))),
      below: pace.isEmpty || gap == 0 ? pace : gap > 0 ? t.rlFaster(pace) : t.rlSlower(pace),
      good: gap > 0,
      mark: run.phase == RunPhase.paused || run.autoPaused
          ? NowMark.paused
          : _signal == RunSignal.recording
              ? NowMark.here
              : NowMark.lost,
      ghost: stand == null ? null : ghostOffset(_line, stand.mine, stand.theirs),
    );
  }

  RunSignal get _signal => run.samples.isEmpty
      ? RunSignal.searching
      : run.signalLost || (run.accuracy ?? 0) > RunTracker.maxAccuracy
          ? RunSignal.weak
          : RunSignal.recording;

  RunRivalLine? _rival() {
    final race = run.race, stand = run.rivalStand;
    if (race == null || stand == null) return null;
    final waits = run.rivalWaits;
    return (text: waits ? t.rivalWait : rivalText(race.rival, stand, miles: miles), sign: waits ? 0 : stand.sign, waits: waits);
  }

  LineGhost? get _ghost {
    final rival = run.race?.rival;
    if (rival == null) return null;
    return rival.best ? const LineGhost.best() : LineGhost(t.weekdayInitial(rival.date.weekday).toUpperCase());
  }

  RunFrame _frame() {
    final stepped = RunLine.stepped(run.guide);
    final every = runStopEvery(run.activity);
    final cap = _cap;
    final next = !stepped || run.autoPaused;
    return RunFrame(
      state: run.phase == RunPhase.paused
          ? RunSignal.paused
          : run.autoPaused
              ? RunSignal.resting
              : _signal,
      name: runLiveName(run, _race),
      heading: stepped
          ? t.rlSteps
          : every > 1
              ? t.rlEveryFew(ltr('$every ${miles ? 'mi' : 'km'}'))
              : miles
                  ? t.rlEveryMile
                  : t.rlEveryKm,
      stops: [
        for (final m in _line.done) _stop(m),
        LineStop(id: 'now', title: t.rlHere, state: StopState.now),
        for (final m in _line.ahead) _stop(m),
      ],
      openEnd: _line.open,
      banner: stepped,
      next: next,
      recovered: run.recovered,
      askStill: run.askStill,
      everRested: run.everAutoPaused,
      cap: cap != null && run.km > cap ? cap : null,
      ghost: _ghost,
      miles: miles,
    );
  }

  LineStop _stop(RunMark m) => switch (m.kind) {
        RunMarkKind.unit => LineStop(
            id: 'u${m.n}',
            title: runStopName(m.n, miles),
            time: m.done ? ltr(routeClock(m.sec ?? 0)) : '',
            tag: m.best ? t.rlFastest : '',
            state: m.done ? StopState.done : StopState.open,
          ),
        RunMarkKind.step => _step(m),
        RunMarkKind.finish => _finish(m),
      };

  LineStop _step(RunMark m) {
    final g = run.guide!, s = m.step!;
    final size = s.meters > 0 ? intervalMeters(s.meters) : ltr(routeClock(s.sec));
    return LineStop(
      id: 's${m.n}',
      title: s.kind == RunStepKind.work
          ? (g.walks ? t.rpRunRep(s.rep, g.reps) : t.intRep(s.rep, g.reps))
          : runStepName(s.kind, walks: g.walks),
      time: !m.done
          ? size
          : m.sec == null
              ? ''
              : s.meters > 0 || m.meters < 10
                  ? ltr(routeClock(m.sec!))
                  : runLeft((m.meters / 10).round() * 10, miles),
      state: m.done ? StopState.done : StopState.open,
    );
  }

  LineStop _finish(RunMark m) {
    final target = runTarget(run, _race);
    final meters = target?.meters, sec = target?.sec;
    final steps = run.guide?.steps ?? const <RunStep>[];
    final total = steps.isNotEmpty && steps.every((s) => s.meters == 0) ? steps.fold(0, (a, s) => a + s.sec) : null;
    final size = meters != null
        ? runLength(meters / 1000)
        : sec != null
            ? runMinutes(sec)
            : total == null
                ? null
                : runMinutes(total);
    final pace = run.secPerKm;
    final about = m.done
        ? (m.sec == null ? '' : ltr(routeClock(m.sec!)))
        : run.meters < 1000 || pace == null
            ? ''
            : meters != null
                ? t.rlAbout(runMinutes((pace * meters / 1000).round()))
                : sec != null && _line.end != null
                    ? t.rlAbout(runLength((_line.end! / 100).round() / 10))
                    : '';
    return LineStop(
      id: 'finish',
      title: size == null ? t.rlFinish : t.rlFinishAt(size),
      time: about,
      icon: LookIcons.finish,
      state: m.done ? StopState.done : StopState.open,
    );
  }
}

class RunLive extends StatefulWidget {
  const RunLive({
    super.key,
    required this.run,
    required this.photos,
    required this.busy,
    required this.onBack,
    required this.onPause,
    required this.onResume,
    required this.onFinish,
    required this.onDiscard,
    required this.onPhoto,
    this.problem,
  });

  final RunTracker run;
  final RunPhotos photos;
  final bool busy;
  final VoidCallback onBack;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onFinish;
  final VoidCallback onDiscard;
  final VoidCallback onPhoto;
  final Widget? problem;

  static const viewNote = 'run_view';

  @override
  State<RunLive> createState() => _RunLiveState();
}

class _RunLiveState extends State<RunLive> {
  static const _tone = GroundTone.bib;

  late final _board = RunBoard(widget.run);
  late bool _route = switch (Store.instance.note(RunLive.viewNote)) {
    null || '' => fit.mapOn == true,
    final view => view == 'route',
  };
  bool _locked = false;

  RunTracker get run => widget.run;

  @override
  void initState() {
    super.initState();
    run.addListener(_read);
    fit.addListener(_changed);
  }

  @override
  void dispose() {
    run.removeListener(_read);
    fit.removeListener(_changed);
    _board.dispose();
    super.dispose();
  }

  void _read() {
    if (mounted) _board.read();
  }

  void _changed() {
    if (mounted) _board.read(again: true);
  }

  void _swap() {
    HapticFeedback.selectionClick();
    setState(() => _route = !_route);
    Store.instance.setNote(RunLive.viewNote, _route ? 'route' : 'line');
  }

  void _lock(bool on) {
    HapticFeedback.mediumImpact();
    setState(() => _locked = on);
  }

  @override
  Widget build(BuildContext context) {
    final small = lookNarrow(context) || lookBig(context);
    final height = MediaQuery.sizeOf(context).height;
    final flat = small || height < 700;
    final scrolls = height < 500;
    return ValueListenableBuilder<RunFrame>(
      valueListenable: _board.frame,
      builder: (context, frame, _) => Ground(
        tone: _tone,
        scrolls: scrolls,
        sheetPadding: EdgeInsets.fromLTRB(lookSide(context) - 4, 14, lookSide(context) - 4, 0),
        top: AbsorbPointer(absorbing: _locked, child: _head(context, frame, small)),
        sheet: AbsorbPointer(absorbing: _locked, child: scrolls ? _short(context, frame) : _sheet(context, frame, small, height)),
        bar: RepaintBoundary(child: _locked ? _unlock() : _bar(context, frame, flat)),
      ),
    );
  }

  Widget _head(BuildContext context, RunFrame frame, bool small) {
    final big = lookBig(context);
    final tight = lookNarrow(context) && big;
    final unit = frame.miles ? 'mph' : 'km/h';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(
            tone: _tone,
            label: MaterialLocalizations.of(context).backButtonTooltip,
            icon: PhosphorIconsBold.caretLeft,
            onTap: widget.onBack),
        const SizedBox(width: 10),
        Expanded(
          flex: small ? 1 : 5,
          child: small
              ? const SizedBox()
              : FitTitle(frame.name,
                  least: 0.75, style: AppTheme.f(18, weight: FontWeight.w700, color: _tone.text, height: 1.15)),
        ),
        const SizedBox(width: 8),
        Flexible(flex: small ? 9 : 4, child: _status(frame)),
        const SizedBox(width: 10),
        if (frame.paused)
          GroundButton(tone: _tone, label: t.runDiscard, icon: PhosphorIconsRegular.trash, onTap: widget.onDiscard)
        else if (!_locked)
          GroundButton(tone: _tone, label: t.lockWorkout, icon: PhosphorIconsRegular.lockSimpleOpen, onTap: () => _lock(true))
        else
          SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsFill.lockSimple, size: 21, color: _tone.text)),
      ]),
      SizedBox(height: tight ? 6 : 9),
      _distance(tight),
      SizedBox(height: tight ? 2 : 3),
      if (frame.resting)
        Semantics(liveRegion: true, child: Text(t.apPaused, style: _nextStyle))
      else if (frame.next)
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(17) * 1.3,
          child: RepaintBoundary(
            child: ValueListenableBuilder(
              valueListenable: _board.next,
              builder: (context, next, _) => FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Text(tight ? next.short : next.long, maxLines: 1, style: _nextStyle),
              ),
            ),
          ),
        ),
      SizedBox(height: tight ? 6 : 9),
      RunStatRow([
        (_board.time, t.runTime),
        if (run.activity == RunActivity.ride) ...[
          (_board.pace, t.rlUnitNow(unit)),
          (_board.average, big ? t.rlUnitAverageShort(unit) : t.rlUnitAverage(unit)),
        ] else ...[
          (_board.pace, big ? t.rlNow : t.runPaceNow),
          (_board.average, big ? t.rlAverageShort : t.rlAverage),
        ],
      ]),
    ]);
  }

  TextStyle get _nextStyle =>
      AppTheme.f(17, weight: FontWeight.w700, color: _tone.text, height: 1.3).copyWith(fontFeatures: kTabular);

  Widget _status(RunFrame frame) => Semantics(
        liveRegion: true,
        container: true,
        label: frame.status,
        excludeSemantics: true,
        child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
          _dot(frame.state),
          const SizedBox(width: 7),
          Flexible(
            child: Text(frame.status, style: AppTheme.f(15, weight: FontWeight.w700, color: _tone.text, height: 1.15)),
          ),
        ]),
      );

  Widget _dot(RunSignal state) => switch (state) {
        RunSignal.recording => Container(
            width: 15,
            height: 15,
            decoration: BoxDecoration(color: kLeaf, shape: BoxShape.circle, border: Border.all(color: kInk, width: 2))),
        RunSignal.paused || RunSignal.resting => const Icon(PhosphorIconsFill.pause, size: 16, color: kInk),
        _ => Container(
            width: 15, height: 15, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: kInk, width: 3))),
      };

  Widget _distance(bool tight) => DisplayScale(
        child: Builder(builder: (context) {
          final size = tight ? 78.0 : 96.0;
          return SizedBox(
            height: MediaQuery.textScalerOf(context).scale(size) * 0.9,
            child: RepaintBoundary(
              child: ValueListenableBuilder(
                valueListenable: _board.distance,
                builder: (context, text, _) => RunDistance(text, size: size),
              ),
            ),
          );
        }),
      );

  List<Widget> _cards(BuildContext context, RunFrame frame) {
    final gc = context.gc;
    final quiet = AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35);
    return [
      ?widget.problem,
      if (frame.recovered)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(PhosphorIconsRegular.clockCounterClockwise, size: 20, color: gc.accent),
          const SizedBox(width: 10),
          Expanded(child: Text(t.runRecovered, style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text, height: 1.35))),
        ]),
      if (frame.askStill)
        SoftCard(
          padding: const EdgeInsets.all(14),
          radius: 20,
          borderColor: Colors.transparent,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(t.apStillTitle, style: AppTheme.f(19, weight: FontWeight.w700, color: gc.text)),
            const SizedBox(height: 4),
            Text(t.apStillBody, style: quiet),
            const SizedBox(height: 12),
            _pill(gc, t.apGoOn, PhosphorIconsFill.play, run.goNow, main: true),
            const SizedBox(height: 8),
            _pill(gc, t.apFinish, PhosphorIconsFill.stop, widget.onFinish),
          ]),
        )
      else ...[
        if (frame.everRested && !fit.autoPauseHintSeen)
          SoftCard(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 2),
            radius: 20,
            borderColor: Colors.transparent,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(t.apFirst, style: quiet),
              Wrap(alignment: WrapAlignment.end, spacing: 4, children: [
                if (frame.resting) _hintAction(gc, t.apGoOn, run.goNow),
                _hintAction(gc, t.apChange, () {
                  fit.seeAutoPauseHint();
                  setState(() {});
                  showAutoPauseSheet(context, runActivityName);
                }),
                _hintAction(gc, t.apGotIt, () {
                  fit.seeAutoPauseHint();
                  setState(() {});
                }),
              ]),
            ]),
          )
        else if (frame.resting)
          _pill(gc, t.apGoOn, PhosphorIconsFill.play, run.goNow),
        if (frame.banner)
          RepaintBoundary(child: ListenableBuilder(listenable: run, builder: (_, _) => run.guide == null ? const SizedBox() : IntervalBanner(run: run))),
      ],
    ];
  }

  Widget _pill(GymColors gc, String label, IconData icon, VoidCallback onTap, {bool main = false}) =>
      GoButton(label: label, icon: icon, onTap: onTap, height: 48, color: main ? null : gc.bgRaised2, onColor: main ? null : gc.text);

  Widget _hintAction(GymColors gc, String label, VoidCallback onTap) => TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(minimumSize: const Size(48, 44)),
        child: Text(label, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent)),
      );

  Widget _title(BuildContext context, RunFrame frame, bool small) {
    final gc = context.gc;
    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(children: [
        Expanded(
          child: frame.ghost == null
              ? Text(_route ? t.rlRoute : frame.heading,
                  style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.2))
              : SizedBox(
                  height: math.max(44, MediaQuery.textScalerOf(context).scale(16) * 2.4 + 1),
                  child: RepaintBoundary(
                    child: ValueListenableBuilder<RunRivalLine?>(
                      valueListenable: _board.rival,
                      builder: (context, rival, _) => rival == null ? const SizedBox() : _against(gc, rival),
                    ),
                  ),
                ),
        ),
        const SizedBox(width: 8),
        RunViewButton(
          route: _route,
          words: !small,
          back: frame.banner ? t.rlShowSteps : (frame.miles ? t.rlShowMiles : t.rlShowKm),
          onTap: _swap,
        ),
      ]),
    );
  }

  Widget _against(GymColors gc, RunRivalLine rival) => Row(children: [
        Icon(rival.waits ? PhosphorIconsRegular.gps : standIcon(rival.sign),
            size: 18, color: rival.sign > 0 ? gc.sage : gc.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(rival.text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(16, weight: FontWeight.w700, color: rival.waits ? gc.textSecondary : gc.text, height: 1.2)
                  .copyWith(fontFeatures: kTabular)),
        ),
      ]);

  Widget _capLine(GymColors gc, double cap) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 4, 2),
        child: Text(t.rpCapPassed(runLength(cap)),
            style: AppTheme.f(15, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
      );

  Widget _sheet(BuildContext context, RunFrame frame, bool small, double height) {
    final cards = _cards(context, frame);
    final padded = [for (final c in cards) Padding(padding: const EdgeInsets.fromLTRB(4, 0, 4, 10), child: c)];
    if (frame.askStill) {
      return SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: padded));
    }
    final steady = cards.length == 1 && frame.banner;
    if (cards.isNotEmpty && (height < 700 || !steady && (cards.length > 1 || lookBig(context)))) {
      return SingleChildScrollView(child: _short(context, frame, folded: true));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ...padded,
      _title(context, frame, small),
      if (frame.cap case final cap?) _capLine(context.gc, cap),
      Expanded(
        child: _route
            ? Padding(padding: const EdgeInsets.fromLTRB(4, 6, 4, 12), child: _map(context))
            : LineTrackView(
                stops: frame.stops,
                now: _board.here,
                ghost: frame.ghost,
                openEnd: frame.openEnd,
                keep: small ? 1 : 3,
                folded: _fold,
                label: t.rlLabel,
                padding: const EdgeInsets.fromLTRB(4, 6, 4, 14),
              ),
      ),
    ]);
  }

  Widget _short(BuildContext context, RunFrame frame, {bool folded = false}) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final c in _cards(context, frame)) Padding(padding: const EdgeInsets.fromLTRB(4, 0, 4, 10), child: c),
        _title(context, frame, false),
        if (frame.cap case final cap?) _capLine(context.gc, cap),
        const SizedBox(height: 6),
        if (_route)
          SizedBox(height: 240, child: _map(context))
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: LineTrack(
                stops: folded ? _few(frame.stops) : frame.stops,
                now: _board.here,
                ghost: frame.ghost,
                openEnd: frame.openEnd,
                label: t.rlLabel),
          ),
        const SizedBox(height: 20),
      ]);

  List<LineStop> _few(List<LineStop> stops) {
    final older = stops.indexWhere((s) => s.state == StopState.now) - 1;
    return older < 2 ? stops : [_fold(stops.sublist(0, older)), ...stops.skip(older)];
  }

  LineStop _fold(List<LineStop> older) {
    final miles = _board.miles, every = runStopEvery(run.activity);
    final splits = miles ? run.miSplits : run.kmSplits;
    final steps = older.last.id.startsWith('s');
    final g = run.guide;
    final n = older.length;
    final units = older.where((s) => s.id.startsWith('u')).length * every;
    final sec = steps
        ? (g?.ends.where((e) => e.step == n).firstOrNull?.sec.round() ?? 0)
        : splits.take(units).fold(0, (a, b) => a + b);
    return LineStop(
      id: 'older',
      title: steps ? t.rlStepsRange(1, n) : t.rlRange(runStopName(1, miles), '$units'),
      time: sec == 0 ? '' : ltr(routeClock(sec)),
      state: StopState.done,
    );
  }

  List<List<Offset>> _lines() {
    final all = run.samples;
    final step = math.max(1, all.length ~/ 1500);
    return mapLines([
      for (var i = 0; i < all.length; i += step) (all[i].lat, all[i].lon, all[i].seg),
      if (all.isNotEmpty) (all.last.lat, all.last.lon, all.last.seg),
    ]);
  }

  Widget _map(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      image: true,
      container: true,
      label: t.rlRoute,
      child: RepaintBoundary(
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
          child: ListenableBuilder(
            listenable: Listenable.merge([run, fit]),
            builder: (context, _) {
              if (fit.mapOn == null) {
                return const SingleChildScrollView(padding: EdgeInsets.all(16), child: MapAsk());
              }
              if (run.samples.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(t.rlRouteEmpty,
                        textAlign: TextAlign.center,
                        style: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ),
                );
              }
              final line = CustomPaint(
                painter: LiveRoutePainter(run.samples, count: run.samples.length, color: routeLineColor(gc), head: kBib),
                child: const SizedBox.expand(),
              );
              if (fit.mapOn != true) return line;
              return RouteMap(
                lines: _lines(),
                color: routeLineColor(gc),
                head: kBib,
                under: line,
                onTap: () => openLargeMap(context, lines: _lines, color: routeLineColor, head: kBib, changes: run),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _unlock() => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: HoldButton(
              label: t.holdToUnlock, icon: PhosphorIconsFill.lockSimpleOpen, look: HoldLook.main, onDone: () => _lock(false)),
        ),
      );

  Widget _bar(BuildContext context, RunFrame frame, bool flat) {
    final paused = frame.paused;
    final icon = paused ? PhosphorIconsFill.play : PhosphorIconsFill.pause;
    final word = paused ? t.runResume : t.runPause;
    final press = widget.busy ? null : (paused ? widget.onResume : widget.onPause);
    final camera = widget.photos.supported ? _RunCamera(run: run, photos: widget.photos, onTap: widget.onPhoto, word: !flat) : null;
    if (flat) {
      return Row(children: [
        Expanded(child: _RunPill(label: word, icon: icon, onTap: press)),
        const SizedBox(width: 8),
        if (camera != null) ...[camera, const SizedBox(width: 8)],
        Expanded(child: HoldButton(label: t.runFinish, short: t.rlHold, look: HoldLook.pill, onDone: widget.onFinish)),
      ]);
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      Expanded(
        child: Semantics(
          button: true,
          label: word,
          excludeSemantics: true,
          onTap: press,
          child: Pressable(
            scale: 0.94,
            onTap: press,
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                width: 78,
                height: 78,
                decoration: const BoxDecoration(color: kBib, shape: BoxShape.circle),
                child: Icon(icon, size: 32, color: kInk),
              ),
              const SizedBox(height: 6),
              Text(word, textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: context.gc.text)),
            ]),
          ),
        ),
      ),
      if (camera != null) Expanded(child: camera),
      Expanded(child: HoldButton(label: t.runFinish, onDone: widget.onFinish)),
    ]);
  }
}

class RunDistance extends StatelessWidget {
  const RunDistance(this.text, {super.key, this.size = 96});

  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    final cut = text.lastIndexOf(' ');
    final number = cut < 0 ? text : text.substring(0, cut), unit = cut < 0 ? '' : text.substring(cut + 1);
    return Semantics(
      label: text,
      excludeSemantics: true,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Ltr(
            child: Text.rich(
              TextSpan(children: [
                TextSpan(text: number),
                WidgetSpan(child: SizedBox(width: size * 0.08)),
                TextSpan(text: unit, style: AppTheme.f(size * 0.27, weight: FontWeight.w700, color: kInk, letterSpacing: 0)),
              ]),
              maxLines: 1,
              style: AppTheme.d(size, weight: FontWeight.w800, color: kInk, letterSpacing: -0.04 * size, height: 0.9)
                  .copyWith(fontFeatures: kTabular),
            ),
          ),
        ),
      ),
    );
  }
}

class RunStatRow extends StatelessWidget {
  const RunStatRow(this.items, {super.key});

  final List<(ValueListenable<String> value, String label)> items;

  @override
  Widget build(BuildContext context) {
    final most = lookNarrow(context) ? 1.1 : 1.3;
    final tall = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: most).scale(23) * 1.15;
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, (value, label)) in items.indexed) ...[
          if (i > 0) ...[Container(width: 2, color: kInk.withValues(alpha: 0.22)), const SizedBox(width: 12)],
          Expanded(
            flex: i == 0 ? 6 : 5,
            child: MergeSemantics(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                SizedBox(
                  height: tall,
                  child: RepaintBoundary(
                    child: MediaQuery.withClampedTextScaling(
                      maxScaleFactor: most,
                      child: ValueListenableBuilder<String>(
                        valueListenable: value,
                        builder: (context, text, _) => FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(text,
                              maxLines: 1,
                              style: AppTheme.f(23, weight: FontWeight.w700, color: kInk, height: 1.1)
                                  .copyWith(fontFeatures: kTabular)),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(label, maxLines: 1, style: AppTheme.f(14, weight: FontWeight.w600, color: kBibSoft, height: 1.2)),
                  ),
                ),
              ]),
            ),
          ),
          if (i < items.length - 1) const SizedBox(width: 8),
        ],
      ]),
    );
  }
}

class RunViewButton extends StatelessWidget {
  const RunViewButton({super.key, required this.route, required this.back, required this.onTap, this.words = true});

  final bool route;
  final String back;
  final bool words;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: route ? t.rlShowLine : t.rlShowRoute,
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 54),
          padding: const EdgeInsets.symmetric(horizontal: 13),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
          child: Row(mainAxisSize: MainAxisSize.min, mainAxisAlignment: MainAxisAlignment.center, children: [
            LookIcon(route ? LookIcons.track : LookIcons.route, size: 22),
            if (words) ...[
              const SizedBox(width: 8),
              Text(route ? back : t.rlRoute, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            ],
          ]),
        ),
      ),
    );
  }
}

class _RunCamera extends StatelessWidget {
  const _RunCamera({required this.run, required this.photos, required this.onTap, required this.word});

  final RunTracker run;
  final RunPhotos photos;
  final VoidCallback onTap;
  final bool word;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: photos,
        builder: (context, _) {
          final gc = context.gc;
          final mine = photos.of(run.startedAt);
          final path = mine.isEmpty ? null : MediaStore.pathFor(mine.last.file);
          return Semantics(
            button: true,
            label: mine.isEmpty ? t.runPhotoTake : t.runPhotoCount(mine.length),
            child: Pressable(
              scale: 0.94,
              onTap: onTap,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox.square(
                  dimension: 56,
                  child: Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
                    DecoratedBox(
                      decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                      child: Icon(PhosphorIconsRegular.camera, size: 24, color: gc.text),
                    ),
                    if (path != null) ClipOval(child: FileThumb(path, width: 56, height: 56, errorBuilder: (_, _, _) => const SizedBox())),
                    if (mine.isNotEmpty)
                      PositionedDirectional(
                        end: -4,
                        top: -4,
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 24),
                          height: 24,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: kBib, borderRadius: BorderRadius.circular(12)),
                          child: ExcludeSemantics(
                            child: Text('${mine.length}',
                                textScaler: TextScaler.noScaling, style: AppTheme.f(13, weight: FontWeight.w700, color: kInk)),
                          ),
                        ),
                      ),
                  ]),
                ),
                if (word) ...[
                  const SizedBox(height: 6),
                  ExcludeSemantics(child: Text(t.runPhoto, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text))),
                ],
              ]),
            ),
          );
        },
      );
}

class _PillWords extends StatelessWidget {
  const _PillWords({required this.icon, required this.tint, required this.text, required this.color});

  final IconData icon;
  final Color tint;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 56,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(icon, size: 20, color: tint),
                const SizedBox(width: 8),
                Text(text, maxLines: 1, style: AppTheme.f(18, weight: FontWeight.w700, color: color)),
              ]),
            ),
          ),
        ),
      );
}

class _RunPill extends StatelessWidget {
  const _RunPill({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        scale: 0.96,
        onTap: onTap,
        child: DecoratedBox(
          decoration: BoxDecoration(color: gc.go, borderRadius: BorderRadius.circular(28)),
          child: _PillWords(icon: icon, tint: gc.onGo, text: label, color: gc.onGo),
        ),
      ),
    );
  }
}

enum HoldLook { round, pill, main }

class HoldButton extends StatefulWidget {
  const HoldButton({super.key, required this.label, required this.onDone, this.short, this.icon, this.look = HoldLook.round});

  final String label;
  final String? short;
  final IconData? icon;
  final HoldLook look;
  final VoidCallback onDone;

  @override
  State<HoldButton> createState() => _HoldButtonState();
}

class _HoldButtonState extends State<HoldButton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..addStatusListener((s) {
      if (s != AnimationStatus.completed) return;
      _c.value = 0;
      widget.onDone();
    });

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _release() {
    if (_c.isAnimating) _c.reverse();
  }

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        label: widget.label,
        onTap: widget.onDone,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) {
            HapticFeedback.selectionClick();
            _c.forward(from: 0);
          },
          onTapUp: (_) => _release(),
          onTapCancel: _release,
          child: ExcludeSemantics(child: widget.look == HoldLook.round ? _round(context.gc) : _pill(context.gc)),
        ),
      );

  Widget _round(GymColors gc) => Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox.square(
          dimension: 78,
          child: Stack(fit: StackFit.expand, children: [
            DecoratedBox(
              decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
              child: Icon(widget.icon ?? PhosphorIconsFill.stop, size: 30, color: gc.danger),
            ),
            AnimatedBuilder(
              animation: _c,
              builder: (_, _) =>
                  CircularProgressIndicator(value: _c.value, strokeWidth: 5, color: gc.danger, backgroundColor: Colors.transparent),
            ),
          ]),
        ),
        const SizedBox(height: 6),
        Text(widget.label, textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
      ]);

  Widget _pill(GymColors gc) {
    final main = widget.look == HoldLook.main;
    final fg = main ? gc.onGo : gc.text;
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: Stack(children: [
        Positioned.fill(child: ColoredBox(color: main ? gc.go : gc.bgRaised2)),
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _c,
            builder: (_, _) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: _c.value,
              child: ColoredBox(color: main ? kBibDeep : gc.danger.withValues(alpha: 0.4)),
            ),
          ),
        ),
        _PillWords(icon: widget.icon ?? PhosphorIconsFill.stop, tint: main ? fg : gc.danger, text: widget.short ?? widget.label, color: fg),
      ]),
    );
  }
}
