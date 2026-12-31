import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/best_efforts.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../models/run_line.dart';
import '../models/run_rival.dart';
import '../models/workout.dart';
import '../screens/progress_screen.dart' show showDaySheet;
import '../screens/session_photos.dart';
import '../screens/sticker_screen.dart';
import '../screens/strava_sheet.dart';
import '../screens/social/social_home.dart' show FriendsAfterCard;
import '../services/route_import.dart';
import '../services/run_tracker.dart' show RunActivity;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'check_in.dart' show strainWord;
import 'entrance.dart';
import 'exercise_history_sheet.dart';
import 'goal_cards.dart' show ReachedGoals;
import 'liquid_notch.dart';
import 'look/ground.dart';
import 'look/line_track.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'medal.dart';
import 'route_view.dart';
import 'run_after_cards.dart';
import 'run_live.dart';
import 'ui_kit.dart';

class RunFacts {
  RunFacts._(this.session, this.id, this.km, this.sec, this.ride, this.miles);

  final LoggedSession session;
  final String id;
  final double km;
  final int sec;
  final bool ride;
  final bool miles;

  static final _distance = {for (final a in RunActivity.values) a.exerciseId, 'running'};

  static bool fits(LoggedSession s) => s.exercises.isNotEmpty && s.exercises.every((e) => _distance.contains(e.id));

  factory RunFacts.of(LoggedSession s) {
    final id = s.exercises.first.id;
    var km = 0.0, sec = 0;
    for (final e in s.exercises) {
      for (final x in e.sets) {
        km += x.km ?? 0;
        sec += x.sec ?? 0;
      }
    }
    return RunFacts._(s, id, km, sec > 0 ? sec : s.durationSec, id == RunActivity.ride.exerciseId, fit.isMiFor(id));
  }

  double get unit => miles ? 1000 * kKmPerMile : 1000;
  String get unitName => miles ? 'mi' : 'km';
  int get every => ride ? kRideStop : 1;
  double get shown => miles ? km / kKmPerMile : km;
  List<int> get splits => session.route?.splitsFor(miles) ?? const [];
  String get distance => ltr('${decimalText(shown.toStringAsFixed(2))} $unitName');
  double? get secPerKm => km > 0 && sec > 0 ? sec / km : null;

  String get average {
    final p = secPerKm;
    if (p == null) return '–';
    if (ride) return decimalText((3600 / p / (miles ? kKmPerMile : 1)).toStringAsFixed(1));
    return ltr(routeClock((miles ? p * kKmPerMile : p).round()));
  }
}

typedef RunBefore = ({int units, int gap, LoggedSession other});

RunBefore? runBefore(LoggedSession s) {
  final f = RunFacts.of(s);
  if (!fit.beatRun || f.km <= 0 || f.ride && f.splits.length < 5 || f.id == RunActivity.hike.exerciseId) return null;
  if (s.run?.laps.isNotEmpty ?? false) return null;
  final other = fit.sessions.reversed
      .where((o) => o.date.isBefore(s.date) && daysBetween(o.dayKey, s.dayKey) <= kRivalLastDays && RunFacts.fits(o) && o.exercises.first.id == f.id)
      .firstOrNull;
  if (other == null || (other.run?.laps.isNotEmpty ?? false)) return null;
  final o = RunFacts.of(other);
  if (o.km * 1000 < kRivalLeastMeters || o.sec <= 0) return null;
  final rival = RunRival.of(other.dayKey, o.km * 1000, o.sec, other.route);
  final mine = f.splits.isEmpty && (f.km - o.km).abs() < 0.005 && f.shown == f.shown.roundToDouble()
      ? [f.sec, for (var i = 1; i < f.shown.round(); i++) 0]
      : f.splits;
  final gap = splitGap(mine, rival.meters, rival.secAt, f.unit);
  return gap == null ? null : (units: gap.units, gap: gap.gap, other: other);
}

String runOtherDay(LoggedSession s, LoggedSession other) =>
    daysBetween(s.dayKey, todayDate()) < 7 && daysBetween(other.dayKey, todayDate()) < 7 && other.dayKey != s.dayKey
        ? t.weekdayInline(other.dayKey.weekday)
        : t.shortDate(other.dayKey);

({bool ahead, String text})? runVerdict(BuildContext context, LoggedSession s) {
  final before = runBefore(s);
  if (before != null && before.gap > -5) {
    final size = ltr('${before.units} ${RunFacts.of(s).unitName}');
    final day = runOtherDay(s, before.other);
    return before.gap < 5
        ? (ahead: false, text: t.rdLevel(size, day))
        : (ahead: true, text: t.rdFaster(size, ltr(routeClock(before.gap)), day));
  }
  final plan = fit.runProgram, week = planRunWeek(s);
  if (plan != null && week != null) {
    final done = plan.beginner ? fit.levelRuns : [for (final d in week.done) ?d].length;
    final of = plan.beginner ? plan.perWeek : week.runs.length;
    return (ahead: false, text: '${t.rpWeekOf(plan.shownWeek(week.index), plan.shownWeeks)}, ${t.rpDoneOf(done > of ? of : done, of)}');
  }
  if (s.date.hour == 0 && s.date.minute == 0) return null;
  return (ahead: false, text: t.rdAt(TimeOfDay.fromDateTime(s.date).format(context)));
}

typedef RunRecord = ({String title, String detail, AwardId medal});

RunRecord? runRecord(LoggedSession s) {
  final f = RunFacts.of(s);
  if (fit.isRunSession(s)) {
    for (final m in (fit.effortsOf(s).keys.toList()..sort()).reversed) {
      final mine = fit.effortIn(s, m), other = fit.runBest(m, except: s);
      if (mine == null || mine.check || other == null || mine.sec >= other.sec - 0.5) continue;
      return (
        title: t.rdBest(effortName(m), effortTime(mine)),
        detail: t.rdBestGap(ltr(routeClock((other.sec - mine.sec).round())), t.shortDate(other.session.dayKey)),
        medal: m >= kMarathonMeters.floor() ? AwardId.km42 : m >= kHalfMeters.floor() ? AwardId.km21 : m == 5000 ? AwardId.km5 : AwardId.firstRecord,
      );
    }
  }
  LoggedSession? far;
  var most = 0.0;
  for (final o in fit.sessions) {
    if (o == s || !RunFacts.fits(o) || o.exercises.first.id != f.id) continue;
    final km = RunFacts.of(o).km;
    if (km > most) {
      most = km;
      far = o;
    }
  }
  if (far == null || f.km < most + 0.1) return null;
  String size(double km) => ltr('${decimalText((f.miles ? km / kKmPerMile : km).toStringAsFixed(1))} ${f.unitName}');
  return (title: t.rdLongest(size(f.km)), detail: t.rdLongestGap(size(f.km - most), t.shortDate(far.dayKey)), medal: AwardId.firstRecord);
}

List<LineStop> runDoneStops(RunFacts f) {
  final times = RunLine.grouped(f.splits, f.every);
  final used = f.splits.take(times.length * f.every).fold(0, (a, b) => a + b);
  final rest = f.km * 1000 - times.length * f.unit * f.every, restSec = f.sec - used;
  final best = RunLine.fastest(times);
  final low = times.isEmpty ? 0 : times.reduce((a, b) => a < b ? a : b), high = times.isEmpty ? 0 : times.reduce((a, b) => a > b ? a : b);
  final part = rest >= 10 && restSec > 0;
  return [
    for (final (i, sec) in times.indexed)
      LineStop(
        id: 'u$i',
        title: runStopName((i + 1) * f.every, f.miles),
        time: ltr(routeClock(sec)),
        state: StopState.done,
        bar: times.length < 2 ? null : barShare(-sec, -high, -low),
        best: i == best,
        said: i == best ? '${t.rdFastestSaid(runStopName((i + 1) * f.every, f.miles))}, ${routeClock(sec)}' : null,
      ),
    if (part)
      LineStop(
        id: 'finish',
        title: t.rlFinishAt(runLeft(rest, f.miles)),
        time: ltr(routeClock(restSec)),
        icon: LookIcons.finish,
        state: StopState.done,
      ),
  ];
}

class RunDone extends StatefulWidget {
  const RunDone({super.key, required this.session, this.records = 0});

  final LoggedSession session;
  final int records;

  static LoggedSession? fresh;

  static bool fits(LoggedSession s) => RunFacts.fits(s);

  @override
  State<RunDone> createState() => _RunDoneState();
}

class _RunDoneState extends State<RunDone> {
  static const _tone = GroundTone.bib;
  static const _few = 5;

  late final bool _fresh = identical(RunDone.fresh, widget.session);
  bool _route = fit.mapOn == true;
  bool _all = false;

  LoggedSession get s => widget.session;

  @override
  void dispose() {
    if (_fresh) RunDone.fresh = null;
    super.dispose();
  }

  void _copy() {
    Clipboard.setData(ClipboardData(text: fit.workoutText(s)));
    showNotchToast(context, t.copiedDone, icon: PhosphorIconsRegular.copy, accent: context.gc.accent);
  }

  void _photo() => showStickerEditor(context, s, prs: widget.records);

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final f = RunFacts.of(s);
    final record = runRecord(s);
    final routed = fit.routesOn && s.route != null;
    final run = fit.isRunSession(s);
    final bottom = _fresh ? 24.0 : 24 + MediaQuery.paddingOf(context).bottom;
    final kcal = fit.showEnergy ? fit.cardioKcal(s, s.exercises.first) : null;
    final moving = movingAndTotal(s);
    final cards = <Widget>[
      if (routed || f.splits.isNotEmpty) _line(gc, f, routed),
      if (f.km <= 0) Text(t.rdNoDistance, style: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      if (record != null) _best(gc, record),
      ReachedGoals(s),
      if (run) _hard(gc),
      if (_fresh && FriendsAfterCard.shows(s.dayKey)) const FriendsAfterCard(),
      SessionPhotos(s, key: ValueKey(s.date)),
      ...runCards(s, rate: false),
      if (canAddRoute(s)) RouteAddCard(onTap: () => addRouteTo(context, s)),
      if (!run && RouteBestsCard.shows(s)) RouteBestsCard(session: s),
      _more(gc, f, [?moving, if (kcal != null) '${kcal.own ? '' : '≈ '}${fit.energyCount(kcal.active)} ${fit.energyUnit} ${t.kcalActive}']),
    ];
    return RiseScope(
      id: 'workout-view',
      once: false,
      child: Ground(
        tone: _tone,
        pinned: fit.sessionHeading(s),
        sheetPadding: EdgeInsets.fromLTRB(lookSide(context), 16, lookSide(context), bottom),
        top: _head(context, f),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (i, c) in cards.indexed)
            Rise(index: i > 5 ? 5 : i, child: Padding(padding: EdgeInsets.only(bottom: c is ReachedGoals ? 0 : 12), child: c)),
        ]),
        bar: !_fresh
            ? null
            : Row(children: [
                Expanded(child: GoButton(label: sentenceCase(t.done), onTap: fit.popRoute)),
                const SizedBox(width: 10),
                _round(gc, t.stickerOpen, PhosphorIconsRegular.shareNetwork, _photo),
              ]),
      ),
    );
  }

  Widget _round(GymColors gc, String label, IconData icon, VoidCallback onTap) => Semantics(
        button: true,
        label: label,
        excludeSemantics: true,
        onTap: onTap,
        child: Pressable(
          onTap: onTap,
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
            child: Icon(icon, size: 22, color: gc.text),
          ),
        ),
      );

  Widget _head(BuildContext context, RunFacts f) {
    final small = lookNarrow(context) || lookBig(context);
    final verdict = runVerdict(context, s);
    final climb = s.route?.climb ?? 0;
    final hr = s.hrAvg;
    final name = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      FitTitle(fit.sessionHeading(s), style: AppTheme.f(18, weight: FontWeight.w700, color: _tone.text, height: 1.15)),
      Text(t.longDate(s.dayKey), style: AppTheme.f(14, weight: FontWeight.w600, color: _tone.soft, height: 1.25)),
    ]);
    final items = [
      if (f.km > 0) (ltr(routeClock(f.sec)), t.runTime),
      if (f.km > 0)
        (
          f.average,
          f.ride
              ? (lookBig(context) ? t.rlUnitAverageShort : t.rlUnitAverage)(f.miles ? 'mph' : 'km/h')
              : (lookBig(context) ? t.rlAverageShort : t.rlAverage)
        ),
      if (climb > 0) (ltr('$climb m'), t.rdClimbed),
      if (hr != null) (ltr('$hr ${t.routeBpm}'), t.rdHeart),
    ];
    final first = items.take(small ? 3 : 4).toList();
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(
            tone: _tone,
            label: MaterialLocalizations.of(context).backButtonTooltip,
            icon: PhosphorIconsBold.caretLeft,
            onTap: fit.popRoute),
        const SizedBox(width: 10),
        Expanded(child: small ? const SizedBox() : name),
        for (final (label, icon, tap) in [
          (t.copyWorkout, PhosphorIconsRegular.copy, _copy),
          (t.stickerOpen, PhosphorIconsRegular.imageSquare, _photo),
          (t.editEntry, PhosphorIconsRegular.pencilSimple, () => showDaySheet(context, s.day)),
        ]) ...[
          const SizedBox(width: 6),
          GroundButton(tone: _tone, label: label, icon: icon, onTap: tap),
        ],
      ]),
      if (small) ...[const SizedBox(height: 8), name],
      const SizedBox(height: 9),
      DisplayScale(
        child: Builder(builder: (context) {
          final size = small && lookNarrow(context) ? 78.0 : 96.0;
          return SizedBox(
            height: MediaQuery.textScalerOf(context).scale(size) * 0.9,
            child: RunDistance(f.km > 0 ? f.distance : ltr(routeClock(f.sec)), size: size),
          );
        }),
      ),
      const SizedBox(height: 3),
      if (verdict != null)
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (verdict.ahead) ...[
            Padding(padding: const EdgeInsets.only(top: 2), child: Icon(PhosphorIconsBold.arrowUp, size: 18, color: _tone.text)),
            const SizedBox(width: 6),
          ],
          Expanded(child: Text(verdict.text, style: AppTheme.f(17, weight: FontWeight.w700, color: _tone.text, height: 1.25))),
        ]),
      if (first.isNotEmpty) ...[
        const SizedBox(height: 10),
        RunStatRow([for (final (v, l) in first) (AlwaysStoppedAnimation(v), l)]),
      ],
      if (items.length > first.length) ...[
        const SizedBox(height: 8),
        Text('${items.last.$2}: ${items.last.$1}', style: AppTheme.f(15, weight: FontWeight.w600, color: _tone.soft)),
      ],
    ]);
  }

  Widget _line(GymColors gc, RunFacts f, bool routed) {
    final stops = runDoneStops(f);
    final units = stops.where((x) => x.id != 'finish').length;
    final folds = units > 10 && !_all;
    final shown = folds ? stops.take(_few).toList() : stops;
    final route = routed && (_route || units == 0);
    final bars = stops.any((x) => x.bar != null);
    final title = f.every > 1 ? t.rlEveryFew(ltr('${f.every} ${f.unitName}')) : (f.miles ? t.rlEveryMile : t.rlEveryKm);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(route ? t.rlRoute : title, style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text, height: 1.2)),
            if (!route && bars)
              Text(f.every > 1 ? t.rdBarsPart : (f.miles ? t.rdBarsMile : t.rdBars),
                  style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
          ]),
        ),
        if (routed && units > 0) ...[
          const SizedBox(width: 8),
          RunViewButton(
            route: route,
            words: !(lookNarrow(context) && lookBig(context)),
            back: f.miles ? t.rlShowMiles : t.rlShowKm,
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() => _route = !_route);
            },
          ),
        ],
      ]),
      const SizedBox(height: 8),
      if (route)
        RouteHeroCard(session: s, bare: true)
      else ...[
        LineTrack(stops: shown, rowHeight: 33, openEnd: folds, label: t.rlLabel),
        if (folds)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: LinkButton(
                f.every > 1 ? t.rdAll(units) : (f.miles ? t.rdAllMiles(units) : t.rdAllKm(units)),
                size: 15,
                onTap: () => setState(() => _all = true)),
          ),
      ],
    ]);
  }

  Widget _card(Widget child, {EdgeInsets padding = const EdgeInsets.fromLTRB(14, 13, 14, 13)}) =>
      SoftCard(padding: padding, radius: 20, borderColor: Colors.transparent, child: child);

  Widget _best(GymColors gc, RunRecord r) => Semantics(
        button: fit.routesOn,
        child: Pressable(
          scale: 0.98,
          onTap: fit.routesOn ? fit.goRoutes : null,
          child: _card(
            Row(children: [
              if (fit.gamification)
                ExcludeSemantics(child: Medal(id: r.medal, size: 54))
              else
                const LookIcon(LookIcons.medal, size: 34),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(r.title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.2)),
                  const SizedBox(height: 1),
                  Text(r.detail, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
              if (fit.routesOn) Icon(PhosphorIconsBold.caretRight, size: 16, color: gc.textSecondary),
            ]),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          ),
        ),
      );

  Widget _hard(GymColors gc) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.rfHard, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        if (s.strain == null) Text(t.rfHardHint, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
        const SizedBox(height: 8),
        FiveAnswers(value: s.strain, label: t.rfHard, words: strainWord, onPick: (v) => fit.feelSession(s, stars: false, value: v)),
      ]);

  Widget _more(GymColors gc, RunFacts f, List<String> facts) {
    Widget row(LookIconData? look, IconData? icon, String text, VoidCallback onTap) => Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: Row(children: [
                look != null ? LookIcon(look, size: 26) : Icon(icon, size: 24, color: gc.text),
                const SizedBox(width: 12),
                Expanded(child: Text(text, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.2))),
                Icon(PhosphorIconsBold.caretRight, size: 16, color: gc.textSecondary),
              ]),
            ),
          ),
        );
    final line = Container(height: 1, color: gc.border);
    return _card(
      Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final x in facts)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(x, style: AppTheme.f(15, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3)),
          ),
        if (facts.isNotEmpty) line,
        row(LookIcons.history, null, t.rdEarlier, () => showExerciseHistorySheet(context, f.id)),
        line,
        row(null, PhosphorIconsRegular.export, t.stravaRow, () => showStravaSheet(context, on: s.day)),
      ]),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
    );
  }
}

class FiveAnswers extends StatelessWidget {
  const FiveAnswers({super.key, required this.value, required this.label, required this.words, required this.onPick});

  final int? value;
  final String label;
  final String Function(int) words;
  final ValueChanged<int?> onPick;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget chip(int i) {
      final on = value == i;
      void tap() {
        HapticFeedback.selectionClick();
        onPick(on ? null : i);
      }

      return Semantics(
        button: true,
        selected: on,
        label: '$label ${words(i)}',
        excludeSemantics: true,
        onTap: tap,
        child: Pressable(
          onTap: tap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 46, minWidth: 44),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: on ? gc.text : gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(words(i),
                  maxLines: 1,
                  style: AppTheme.f(14, weight: FontWeight.w700, color: on ? gc.bg : gc.text)),
            ),
          ),
        ),
      );
    }

    if (lookBig(context) || lookNarrow(context)) {
      return Wrap(spacing: 6, runSpacing: 6, children: [for (var i = 1; i <= 5; i++) chip(i)]);
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(children: [
        for (var i = 1; i <= 5; i++) ...[if (i > 1) const SizedBox(width: 6), chip(i)],
      ]),
    );
  }
}
