import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/split.dart';
import '../models/interval_plan.dart';
import '../models/route_track.dart';
import '../models/run_plan.dart' show RunKind;
import '../models/run_rival.dart';
import '../services/host.dart';
import '../services/run_photos.dart';
import '../services/run_source.dart';
import '../services/run_tracker.dart';
import '../services/voice_coach.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/auto_pause_sheet.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/route_view.dart' show routeClock;
import '../widgets/mobility_sheet.dart';
import '../widgets/rival_bar.dart';
import '../widgets/race_parts.dart';
import '../widgets/run_done.dart';
import '../widgets/run_live.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/shoe_sheet.dart';
import '../widgets/ui_kit.dart';
import 'connect_health_screen.dart';
import 'form_screen.dart' show formZoneText;
import 'interval_sheet.dart';
import 'log_sport_sheet.dart';
import 'station_live.dart';

String runActivityName(RunActivity a) => switch (a) {
      RunActivity.run => t.runRun,
      RunActivity.walk => t.runWalk,
      RunActivity.hike => t.runHike,
      RunActivity.ride => t.runRide,
    };

IconData runActivityIcon(RunActivity a) => switch (a) {
      RunActivity.run => PhosphorIconsRegular.personSimpleRun,
      RunActivity.walk => PhosphorIconsRegular.personSimpleWalk,
      RunActivity.hike => PhosphorIconsRegular.personSimpleHike,
      RunActivity.ride => PhosphorIconsRegular.bicycle,
    };

LookIconData runActivityLook(RunActivity a) => switch (a) {
      RunActivity.run => LookIcons.run,
      RunActivity.walk => LookIcons.steps,
      RunActivity.hike => LookIcons.hill,
      RunActivity.ride => LookIcons.bike,
    };

String runDistanceText(double km, {int digits = 2, RunActivity activity = RunActivity.run}) {
  final miles = fit.isMiFor(activity.exerciseId);
  return ltr('${decimalText((miles ? km / kKmPerMile : km).toStringAsFixed(digits))} ${miles ? 'mi' : 'km'}');
}

String runPaceText(double? secPerKm, RunActivity a) {
  final miles = fit.isMiFor(a.exerciseId);
  if (secPerKm == null || secPerKm <= 0 || !secPerKm.isFinite) return '–';
  if (a == RunActivity.ride) {
    final kmh = 3600 / secPerKm;
    return ltr('${decimalText((miles ? kmh / kKmPerMile : kmh).toStringAsFixed(1))} ${miles ? 'mph' : 'km/h'}');
  }
  final per = (miles ? secPerKm * kKmPerMile : secPerKm).round();
  if (per >= 3600) return '–';
  return ltr('${per ~/ 60}:${(per % 60).toString().padLeft(2, '0')} /${miles ? 'mi' : 'km'}');
}

const _spoken = {'en', 'hi', 'es', 'de', 'fr'};

(AppLocalizations, String) get runVoice =>
    _spoken.contains(voiceCode) ? (vt, voiceLocale) : (lookupAppLocalizations(const Locale('en')), 'en');

class RunScreen extends StatefulWidget {
  const RunScreen({super.key});

  static RunActivity? next;
  static IntervalPlan? mix;

  @override
  State<RunScreen> createState() => _RunScreenState();
}

class _RunScreenState extends State<RunScreen> {
  RunTracker get run => RunTracker.instance;
  RunPhotos get photos => RunPhotos.instance;

  RunActivity _picked = RunScreen.next ?? RunActivity.run;
  RunPermission? _problem;
  final _problemKey = GlobalKey();
  bool _busy = false;
  IntervalPlan? _mix = RunScreen.mix;
  late bool _active = run.active;

  @override
  void initState() {
    super.initState();
    RunScreen.next = null;
    RunScreen.mix = null;
    if (_mix != null && !run.active) WidgetsBinding.instance.addPostFrameCallback((_) => mounted ? _start() : null);
    run.addListener(_ran);
    if (run.active) unawaited(photos.restore(run));
    if (run.recovered) _race(run.activity);
    run.onSplit = (count, sec, miles) {
      if (miles != fit.isMiFor(run.activity.exerciseId)) return;
      HapticFeedback.mediumImpact();
      final (text, lang) = runVoice;
      if (fit.voiceCoach) {
        final stand = run.rivalStand;
        final also = stand == null ? '' : ' ${rivalSaid(run.race!.rival, stand, text, miles: miles)}';
        unawaited(VoiceCoach.say(
            '${miles ? text.runMileSpoken(count, routeClock(sec)) : text.runKmSpoken(count, routeClock(sec))}$also'.trimRight(), lang));
      }
    };
    run.onStep = (guide) {
      HapticFeedback.vibrate();
      final (text, lang) = runVoice;
      unawaited(VoiceCoach.say(runStepSpoken(guide, text), lang));
    };
    run.onAuto = (paused) {
      HapticFeedback.vibrate();
      final (text, lang) = runVoice;
      if (fit.voiceCoach) unawaited(VoiceCoach.say(paused ? text.apSaidPaused : text.apSaidGoing, lang));
    };
    run.onStill = HapticFeedback.vibrate;
  }

  Future<void> _go(Future<RunPermission> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    RunPermission result;
    try {
      result = await action();
    } catch (_) {
      result = RunPermission.serviceOff;
    }
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    setState(() {
      _busy = false;
      _problem = result == RunPermission.granted ? null : result;
    });
    if (_problem == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final card = _problemKey.currentContext;
      if (card == null) return;
      Scrollable.ensureVisible(card,
          alignment: 0.3, duration: Duration(milliseconds: lookStill(context) ? 0 : 260), curve: Curves.easeOutCubic);
    });
  }

  IntervalPlan? get _plan => _mix ?? (_picked != RunActivity.run
      ? null
      : fit.followsRunPlan
          ? fit.runToday?.guide
          : fit.runPlan);

  void _start() => _go(() async {
        final result =
            await run.start(_picked, title: runActivityName(_picked), text: t.runNotifText, plan: _plan);
        if (result == RunPermission.granted) _race(_picked);
        final guide = run.guide;
        if (guide != null && result == RunPermission.granted) run.onStep?.call(guide);
        return result;
      });

  void _race(RunActivity a) {
    final rival = run.guide != null || run.race != null ? null : fit.rivalFor(a.exerciseId);
    if (rival != null) run.race = RivalRace(rival);
  }

  void _resume() => _go(() => run.resume(title: runActivityName(run.activity), text: t.runNotifText));

  Future<void> _finish() async {
    if (_busy) return;
    run.pause();
    final planned = run.guide?.planned ?? false ? fit.runToday : null;
    final name = planned == null || run.hasStations || planned.kind == RunKind.race ? null : plannedRunName(planned);
    final result = run.result();
    if (result == null) {
      showNotchToast(context, t.runTooShort, icon: PhosphorIconsRegular.timer, accent: context.gc.textSecondary);
      return;
    }
    setState(() => _busy = true);
    final saved = fit.saveRun(result, name: name);
    photos.attach(result.start, saved, (m) => runDistanceText(m / 1000, digits: 1, activity: result.activity));
    await run.discard();
    HapticFeedback.heavyImpact();
    if (mounted) setState(() => _busy = false);
    fit.popRoute();
    RunDone.fresh = saved;
    fit.openWorkout(saved);
  }

  Future<void> _discard() async {
    final started = run.startedAt;
    final count = photos.of(started).length;
    if (count == 0) {
      final ok = await askConfirm(context,
          title: t.runDiscardTitle, body: t.runDiscardBody, confirmLabel: t.runDiscard, danger: true);
      if (ok) await run.discard();
      return;
    }
    final keep = await showAppSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheet) => Container(
        padding: sheetPad(sheet),
        decoration: sheetDecoration(sheet.gc),
        child: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const SheetHandle(),
            const SizedBox(height: 16),
            SheetTitle(t.runDiscardTitle),
            const SizedBox(height: 6),
            Text(t.runDiscardPhotos(count),
                style: AppTheme.f(13.5, weight: FontWeight.w500, color: sheet.gc.textSecondary, height: 1.4)),
            const SizedBox(height: 16),
            OptionGroup([
              OptionItem(t.runKeepPhotos,
                  icon: PhosphorIconsRegular.image, onTap: () => Navigator.of(sheet).pop(true)),
              OptionItem(t.runDeletePhotos,
                  icon: PhosphorIconsRegular.trash, danger: true, onTap: () => Navigator.of(sheet).pop(false)),
              OptionItem(t.cancel, icon: PhosphorIconsRegular.x, onTap: () => Navigator.of(sheet).pop()),
            ]),
          ]),
        ),
      ),
    );
    if (keep == null) return;
    final activity = run.activity;
    photos.discard(started,
        keep: keep, note: (m) => runDistanceText(m / 1000, digits: 1, activity: activity));
    await run.discard();
  }

  Future<void> _photo() async {
    if (photos.busy) return;
    HapticFeedback.selectionClick();
    final ok = await photos.take(run);
    if (!ok && mounted) {
      showNotchToast(context, t.runPhotoFailed, icon: PhosphorIconsRegular.camera, accent: context.gc.warn);
    }
  }

  void _ran() {
    if (mounted && run.active != _active) setState(() => _active = run.active);
  }

  @override
  void dispose() {
    run.removeListener(_ran);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _active && run.active && run.hasStations
      ? ListenableBuilder(
          listenable: run,
          builder: (context, _) => run.active
              ? StationLive(
                  run: run,
                  onPause: () {
                    HapticFeedback.mediumImpact();
                    run.pause();
                  },
                  onResume: _resume,
                  onFinish: _finish,
                  onThrow: () {
                    _mix = null;
                    unawaited(run.discard());
                    fit.popRoute();
                  })
              : const SizedBox())
      : _active && run.active
            ? RunLive(
                key: ValueKey(run.startedAt),
                run: run,
                photos: photos,
                busy: _busy,
                problem: _problem == null ? null : _problemCard(context.gc, _problem!),
                onBack: fit.popRoute,
                onPause: () {
                  HapticFeedback.mediumImpact();
                  run.pause();
                },
                onResume: _resume,
                onFinish: _finish,
                onDiscard: _discard,
                onPhoto: _photo,
              )
            : ListenableBuilder(listenable: fit, builder: (context, _) => _ready(context, context.gc));

  Widget _ready(BuildContext context, GymColors gc) {
    const tone = GroundTone.bib;
    final run = _picked == RunActivity.run;
    final id = _picked.exerciseId;
    final note = run ? runCapText() ?? (fit.ranFarLately ? t.rpJumped : null) : null;
    final small = lookNarrow(context) && lookBig(context);
    final start = GoButton(label: t.runStart, icon: PhosphorIconsFill.play, height: small ? 60 : 72, onTap: _busy ? null : _start);
    return Ground(
      tone: tone,
      pinned: t.runTitle,
      top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          GroundButton(
              tone: tone,
              label: MaterialLocalizations.of(context).backButtonTooltip,
              icon: PhosphorIconsBold.caretLeft,
              onTap: fit.popRoute),
          const SizedBox(width: 10),
          Expanded(
              child: Text(t.runTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.15))),
        ]),
        const SizedBox(height: 13),
        Row(children: [
          for (final (i, a) in RunActivity.values.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(child: _choice(tone, a)),
          ],
        ]),
        const SizedBox(height: 14),
        ..._intro(tone),
      ]),
      sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (_problem != null) ...[_problemCard(gc, _problem!), const SizedBox(height: 12)],
        if (note != null) ...[
          _group([Padding(padding: const EdgeInsets.symmetric(vertical: 12), child: InfoLine(note))]),
          const SizedBox(height: 12),
        ],
        _group([
          if (_plan == null && fit.rivalsFor(id) != null)
            _link(gc, LookIcons.friends, t.rivalTitle, switch (fit.rivalFor(id)) {
              final r? => rivalLine(r),
              _ => t.rivalNone,
            }, () => showRivalSheet(context, id)),
          if (run)
            _link(
                gc,
                LookIcons.stopwatch,
                t.intTitle,
                _plan == null
                    ? t.intFree
                    : _plan!.isGuided
                        ? intervalName(_plan!)
                        : '${intervalName(_plan!)}, ${intervalSummary(_plan!)}',
                () => showIntervalSheet(context)),
          _link(gc, LookIcons.yogaMat, t.mobWarm, t.mobFor(runActivityName(_picked)),
              () => showMobilitySheet(context, SplitDay(sports: [id]), warm: true)),
          if (_picked != RunActivity.ride)
            _link(gc, LookIcons.shoe, t.shTitle, switch (fit.shoeFor(id)) {
              final shoe? => wornShoeText(shoe) ?? shoeLine(shoe),
              _ => t.shHint,
            }, () => showShoesSheet(context)),
        ]),
        const SizedBox(height: 12),
        _group([
          AutoPauseRow(activity: _picked, title: t.apTitle, detail: t.apHint, look: LookIcons.heart),
          _voice(gc),
          _link(gc, LookIcons.progress, t.formTitle, formZoneText(fit.trainingForm?.zone ?? FormZone.learning).$1, fit.goForm),
          _link(gc, LookIcons.cricket, t.runLogSport, t.runLogHint, () => showLogSportSheet(context)),
        ]),
        const SizedBox(height: 12),
        _group([
          if (run) _link(gc, LookIcons.finish, t.rcTitle, programmeLine(), fit.hasProgramme ? fit.goRunPlan : fit.goRaces),
          if (onAndroid)
            _link(gc, LookIcons.track, t.connectHealthTitle, t.connectHealthHint, () => openConnectHealth(context)),
        ]),
        if (lookBig(context)) ...[
          const SizedBox(height: 14),
          Text(t.runIntro, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        ],
      ]),
      bar: Row(children: [
        if (!small) ...[
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.rbScreen, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.2)),
              if (!lookBig(context)) const SizedBox(height: 2),
              if (!lookBig(context)) Text(t.rbStays, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
            ]),
          ),
          const SizedBox(width: 12),
        ],
        small ? Expanded(child: start) : SizedBox(width: lookBig(context) ? 176 : 153, child: start),
      ]),
    );
  }

  Widget _group(List<Widget> rows) => rows.isEmpty
      ? const SizedBox()
      : SoftCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
          radius: 20,
          borderColor: Colors.transparent,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final (i, r) in rows.indexed) ...[
              if (i > 0) Container(height: 1, color: context.gc.border),
              r,
            ],
          ]),
        );

  Widget _voice(GymColors gc) {
    final on = fit.voiceCoach;
    final hint = fit.isMiFor(_picked.exerciseId) ? t.rbVoiceHintMi : t.rbVoiceHint;
    void flip() {
      HapticFeedback.selectionClick();
      fit.toggleVoiceCoach();
    }

    return Semantics(
      toggled: on,
      label: '${t.voiceSetting}. $hint',
      excludeSemantics: true,
      onTap: flip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: flip,
        child: _row(gc, null, t.voiceSetting, hint, TinySwitch(on: on), icon: PhosphorIconsRegular.speakerHigh),
      ),
    );
  }

  List<Widget> _intro(GroundTone tone) {
    final own = _picked == RunActivity.run;
    final today = own ? fit.runToday : null;
    final race = own ? fit.raceOn(todayDate()) : null;
    final plan = _plan;
    final place = runPlanPlace();
    final (title, body) = race != null
        ? (t.grTodayTitle(raceName(race)), raceDayLine())
        : today != null && fit.followsRunPlan
            ? (plannedRunTitle(today), [if (place.isNotEmpty) '$place.', plannedRunDetail(today)].join(' '))
            : plan != null
                ? (intervalName(plan), intervalSummary(plan))
                : own
                    ? (t.rbFree, t.rbFreeBody)
                    : (runActivityName(_picked), t.rbWalkBody);
    return [
      DisplayScale(child: FitTitle(title, style: AppTheme.d(30, weight: FontWeight.w800, color: tone.text, height: 1.12))),
      const SizedBox(height: 4),
      Text(body, style: AppTheme.f(15, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
    ];
  }

  Widget _row(GymColors gc, LookIconData? look, String title, String detail, Widget end, {IconData? icon}) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9),
          child: Row(children: [
            if (look != null) LookIcon(look, size: 28) else Icon(icon, size: 28, color: gc.text),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.2)),
                const SizedBox(height: 1),
                Text(detail, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
              ]),
            ),
            const SizedBox(width: 10),
            end,
          ]),
        ),
      );

  Widget _link(GymColors gc, LookIconData look, String title, String detail, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: _row(gc, look, title, detail, Icon(PhosphorIconsBold.caretRight, size: 16, color: gc.textSecondary)),
        ),
      );

  Widget _choice(GroundTone tone, RunActivity a) {
    final on = a == _picked;
    final color = on ? kBib : tone.text;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _picked = a);
        },
        child: AnimatedContainer(
          duration: Duration(milliseconds: lookStill(context) ? 0 : 180),
          height: 70,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(color: on ? kInk : tone.deep, borderRadius: BorderRadius.circular(16)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            LookIcon(runActivityLook(a), size: 26, color: color, accent: color),
            const SizedBox(height: 4),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(runActivityName(a), maxLines: 1, style: AppTheme.f(14, weight: FontWeight.w700, color: color)),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _problemCard(GymColors gc, RunPermission p) => SoftCard(
        key: _problemKey,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Icon(PhosphorIconsRegular.mapPin, size: 20, color: gc.warn),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                switch (p) {
                  RunPermission.blocked => t.runBlocked,
                  RunPermission.serviceOff => t.runServiceOff,
                  RunPermission.approximate => t.runApproximate,
                  _ => t.runDenied,
                },
                style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text, height: 1.4),
              ),
            ),
          ]),
          if (p != RunPermission.denied) ...[
            const SizedBox(height: 12),
            GhostButton(
              label: t.runOpenSettings,
              icon: PhosphorIconsRegular.gear,
              onTap: () => unawaited(
                  p == RunPermission.serviceOff ? Geolocator.openLocationSettings() : Geolocator.openAppSettings()),
            ),
          ],
        ]),
      );
}

class LiveRoutePainter extends CustomPainter {
  LiveRoutePainter(this.samples, {required this.count, required this.color, required this.head});

  final List<RouteSample> samples;
  final int count;
  final Color color;
  final Color head;

  static const _minSpanMeters = 120.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (samples.isEmpty) return;
    final lat0 = samples.first.lat;
    final kx = 111320 * math.cos(lat0 * math.pi / 180);
    const ky = 110540.0;
    final step = math.max(1, samples.length ~/ 1500);
    final pts = <(Offset, int)>[
      for (var i = 0; i < samples.length; i += step)
        (Offset((samples[i].lon - samples.first.lon) * kx, (lat0 - samples[i].lat) * ky), samples[i].seg),
      (Offset((samples.last.lon - samples.first.lon) * kx, (lat0 - samples.last.lat) * ky), samples.last.seg),
    ];
    var box = Rect.fromCenter(center: pts.first.$1, width: 0, height: 0);
    for (final (p, _) in pts) {
      box = Rect.fromLTRB(math.min(box.left, p.dx), math.min(box.top, p.dy), math.max(box.right, p.dx), math.max(box.bottom, p.dy));
    }
    const pad = 26.0;
    final scale = math.min((size.width - 2 * pad) / math.max(box.width, _minSpanMeters),
        (size.height - 2 * pad) / math.max(box.height, _minSpanMeters));
    if (scale <= 0) return;
    Offset at(Offset p) => size.center(Offset.zero) + (p - box.center) * scale;
    final path = Path();
    int? seg;
    for (final (p, s) in pts) {
      final o = at(p);
      s == seg ? path.lineTo(o.dx, o.dy) : path.moveTo(o.dx, o.dy);
      seg = s;
    }
    canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = color);
    canvas.drawCircle(at(pts.first.$1), 5, Paint()..color = color);
    canvas.drawCircle(at(pts.last.$1), 11, Paint()..color = color);
    canvas.drawCircle(at(pts.last.$1), 7.5, Paint()..color = head);
  }

  @override
  bool shouldRepaint(LiveRoutePainter old) => old.count != count || old.color != color || old.head != head;
}
