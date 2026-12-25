import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/split.dart';
import '../models/interval_plan.dart';
import '../models/route_track.dart';
import '../models/run_rival.dart';
import '../services/host.dart';
import '../services/media_store.dart';
import '../services/run_photos.dart';
import '../services/run_source.dart';
import '../services/run_tracker.dart';
import '../services/voice_coach.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/auto_pause_sheet.dart';
import '../widgets/dialogs.dart';
import '../widgets/file_thumb.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/route_view.dart' show routeClock, routeLineColor;
import '../widgets/mobility_sheet.dart';
import '../widgets/rival_bar.dart';
import '../widgets/race_parts.dart';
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
  bool _busy = false;
  IntervalPlan? _mix = RunScreen.mix;

  @override
  void initState() {
    super.initState();
    RunScreen.next = null;
    RunScreen.mix = null;
    if (_mix != null && !run.active) WidgetsBinding.instance.addPostFrameCallback((_) => mounted ? _start() : null);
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
    final result = run.result();
    if (result == null) {
      showNotchToast(context, t.runTooShort, icon: PhosphorIconsRegular.timer, accent: context.gc.textSecondary);
      return;
    }
    setState(() => _busy = true);
    final saved = fit.saveRun(result);
    photos.attach(result.start, saved, (m) => runDistanceText(m / 1000, digits: 1, activity: result.activity));
    await run.discard();
    HapticFeedback.heavyImpact();
    if (mounted) setState(() => _busy = false);
    fit.popRoute();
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

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: run,
      builder: (context, _) => run.active && run.hasStations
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
          : _page(context));

  Widget _page(BuildContext context) {
    final gc = context.gc;
    return SafeArea(
      child: ListenableBuilder(
        listenable: run,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ScreenHeader(title: run.active ? runActivityName(run.activity) : t.runTitle, onBack: fit.popRoute, titleSize: 22, actions: [
              if (run.phase == RunPhase.paused)
                RoundAction(
                  label: t.runDiscard,
                  size: 36,
                  onTap: _discard,
                  child: Icon(PhosphorIconsRegular.trash, size: 18, color: gc.danger),
                ),
            ]),
            const SizedBox(height: 16),
            Expanded(child: run.active ? _live(gc) : _ready(gc)),
          ]),
        ),
      ),
    );
  }

  Widget _ready(GymColors gc) => LayoutBuilder(
        builder: (context, box) {
          final small = box.maxHeight < 620;
          return Column(children: [
            Expanded(
              child: ScrollFade(
                child: SingleChildScrollView(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(children: [
                      for (final (i, a) in RunActivity.values.indexed) ...[
                        if (i > 0) const SizedBox(width: 10),
                        Expanded(child: _choice(gc, a)),
                      ],
                    ]),
                    const SizedBox(height: 16),
                    ListenableBuilder(listenable: fit, builder: (context, _) => _intro(gc)),
                    const SizedBox(height: 18),
                    SoftCard(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      borderColor: Colors.transparent,
                      child: ListenableBuilder(
                        listenable: fit,
                        builder: (context, _) => Column(children: [
                          if (_picked == RunActivity.run)
                            _link(gc, PhosphorIconsRegular.timer, t.intTitle,
                                _plan == null
                                    ? t.intFree
                                    : _plan!.isGuided
                                        ? intervalName(_plan!)
                                        : '${intervalName(_plan!)}, ${intervalSummary(_plan!)}',
                                () => showIntervalSheet(context)),
                          if (_picked == RunActivity.run)
                            _link(gc, PhosphorIconsRegular.flagCheckered, t.rcTitle, programmeLine(),
                                fit.hasProgramme ? fit.goRunPlan : fit.goRaces),
                          if (_plan == null && fit.rivalsFor(_picked.exerciseId) != null)
                            _link(gc, PhosphorIconsRegular.users, t.rivalTitle, switch (fit.rivalFor(_picked.exerciseId)) {
                              final r? => rivalLine(r),
                              _ => t.rivalNone,
                            }, () => showRivalSheet(context, _picked.exerciseId)),
                          AutoPauseRow(
                              activity: _picked,
                              title: t.apTitle,
                              detail: t.apHint,
                              icon: PhosphorIconsRegular.pauseCircle),
                          _link(gc, mobilityIcon(true), t.mobWarm, t.mobFor(runActivityName(_picked)),
                              () => showMobilitySheet(context, SplitDay(sports: [_picked.exerciseId]), warm: true)),
                          _link(gc, PhosphorIconsRegular.chartLineUp, t.formTitle, formZoneText(fit.trainingForm?.zone ?? FormZone.learning).$1,
                              fit.goForm),
                          if (_picked != RunActivity.ride)
                            _link(gc, PhosphorIconsRegular.sneaker, t.shTitle, switch (fit.shoeFor(_picked.exerciseId)) {
                              final shoe? => wornShoeText(shoe) ?? shoeLine(shoe),
                              _ => t.shHint,
                            }, () => showShoesSheet(context)),
                          _link(gc, PhosphorIconsRegular.soccerBall, t.runLogSport, t.runLogHint,
                              () => showLogSportSheet(context)),
                          if (onAndroid)
                            _link(gc, PhosphorIconsRegular.plugsConnected, t.connectHealthTitle, t.connectHealthHint,
                                () => openConnectHealth(context)),
                        ]),
                      ),
                    ),
                  ]),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: small ? 10 : 20, bottom: small ? 0 : 16),
              child: Column(children: [
                if (_problem != null) ...[_problemCard(gc, _problem!), const SizedBox(height: 14)],
                _round(gc, label: t.runStart, icon: PhosphorIconsFill.play, size: small ? 80 : 104, onTap: _start),
              ]),
            ),
          ]);
        },
      );

  Widget _intro(GymColors gc) {
    final today = _picked == RunActivity.run ? fit.runToday : null;
    final race = _picked == RunActivity.run ? fit.raceOn(todayDate()) : null;
    final cap = _picked == RunActivity.run ? runCapText() : null;
    final body = AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
    if (race == null && (today == null || !fit.followsRunPlan)) return Text(t.runIntro, style: body);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(race != null ? t.grTodayTitle(raceName(race)) : plannedRunTitle(today!),
          style: AppTheme.f(20, weight: FontWeight.w800, color: gc.text, height: 1.2)),
      const SizedBox(height: 4),
      Text(race != null ? t.grToday : plannedRunDetail(today!), style: body),
      if (cap != null && race == null) ...[const SizedBox(height: 12), InfoLine(cap)],
    ]);
  }

  Widget _link(GymColors gc, IconData icon, String title, String detail, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Row(children: [
              Icon(icon, size: 22, color: gc.accent),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(detail, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                ]),
              ),
              Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textTertiary),
            ]),
          ),
        ),
      );

  Widget _choice(GymColors gc, RunActivity a) {
    final on = a == _picked;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _picked = a);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 84,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(color: on ? gc.ember : gc.bgRaised, borderRadius: BorderRadius.circular(14)),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(runActivityIcon(a), size: 26, color: on ? gc.onEmber : gc.text),
            const SizedBox(height: 7),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(runActivityName(a),
                  maxLines: 1, style: AppTheme.f(13, weight: FontWeight.w700, color: on ? gc.onEmber : gc.textSecondary)),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _problemCard(GymColors gc, RunPermission p) => SoftCard(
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

  Widget _live(GymColors gc) {
    final ride = run.activity == RunActivity.ride;
    final paused = run.phase == RunPhase.paused;
    final auto = run.autoPaused;
    final waiting = run.samples.isEmpty;
    final (status, tint) = paused
        ? (t.runPaused, gc.warn)
        : auto
            ? (t.apPaused, gc.warn)
            : waiting
                ? (t.runSearching, gc.warn)
                : run.signalLost || (run.accuracy ?? 0) > RunTracker.maxAccuracy
                    ? (t.runGpsWeak, gc.warn)
                    : (t.runRecording, gc.sage);
    final top = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        Container(width: 9, height: 9, decoration: BoxDecoration(color: tint, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Expanded(
          child: Semantics(
            liveRegion: true,
            child: Text(status,
                style: AppTheme.f(13, weight: FontWeight.w700, color: auto ? gc.text : gc.textSecondary, height: 1.3)),
          ),
        ),
      ]),
      if (_problem != null) ...[const SizedBox(height: 12), _problemCard(gc, _problem!)],
      if (run.recovered) ...[
        const SizedBox(height: 10),
        Text(t.runRecovered, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.accent, height: 1.4)),
      ],
      const SizedBox(height: 10),
      FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(runDistanceText(run.km, activity: run.activity),
            maxLines: 1,
            style: AppTheme.f(64, weight: FontWeight.w800, color: gc.text, height: 1.05, letterSpacing: -2)
                .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
      ),
      const SizedBox(height: 14),
      Row(children: [
        _stat(gc, auto ? t.runPaused : t.runTime, routeClock(run.activeSec), color: auto ? gc.warn : null),
        const SizedBox(width: 10),
        _stat(gc, ride ? t.runSpeedNow : t.runPaceNow, runPaceText(run.recentSecPerKm, run.activity)),
        const SizedBox(width: 10),
        _stat(gc, ride ? t.runSpeedAvg : t.runPaceAvg, runPaceText(run.secPerKm, run.activity)),
      ]),
      const SizedBox(height: 14),
      if (run.rivalStand != null) ...[RivalBar(run), const SizedBox(height: 14)],
      ..._autoCards(gc),
      if (run.guide != null) ...[IntervalBanner(run: run), const SizedBox(height: 14)],
      if (_past case final cap?) ...[
        Text(t.rpCapPassed(runLength(cap)),
            style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 14),
      ],
    ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Expanded(
        child: CustomScrollView(slivers: [
          SliverToBoxAdapter(child: top),
          SliverFillRemaining(
            hasScrollBody: false,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 110),
              child: RepaintBoundary(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
                  child: CustomPaint(
                    painter:
                        LiveRoutePainter(run.samples, count: run.samples.length, color: routeLineColor(gc), head: gc.text),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
      const SizedBox(height: 20),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: paused
              ? _round(gc, label: t.runResume, icon: PhosphorIconsFill.play, size: 84, onTap: _resume)
              : _round(gc, label: t.runPause, icon: PhosphorIconsFill.pause, size: 84, onTap: () {
                  HapticFeedback.mediumImpact();
                  run.pause();
                }),
        ),
        if (photos.supported) Expanded(child: Padding(padding: const EdgeInsets.only(top: 12), child: _camera(gc))),
        Expanded(child: HoldButton(label: t.runFinish, onDone: _finish)),
      ]),
    ]);
  }

  List<Widget> _autoCards(GymColors gc) {
    if (!run.autoPaused && !run.everAutoPaused) return const [];
    final text = AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    if (run.askStill) {
      return [
        SoftCard(
          padding: const EdgeInsets.all(14),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(t.apStillTitle, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 4),
            Text(t.apStillBody, style: text),
            const SizedBox(height: 12),
            GhostButton(label: t.apFinish, icon: PhosphorIconsRegular.stop, onTap: _finish),
            const SizedBox(height: 8),
            GhostButton(label: t.apGoOn, icon: PhosphorIconsRegular.play, onTap: run.goNow),
          ]),
        ),
        const SizedBox(height: 14),
      ];
    }
    return [
      if (run.autoPaused) ...[
        GhostButton(label: t.apGoOn, icon: PhosphorIconsRegular.play, onTap: run.goNow),
        const SizedBox(height: 14),
      ],
      ListenableBuilder(
        listenable: fit,
        builder: (context, _) => fit.autoPauseHintSeen
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: SoftCard(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(t.apFirst, style: text),
                    Wrap(alignment: WrapAlignment.end, spacing: 4, children: [
                      _hintAction(gc, t.apChange, () {
                        fit.seeAutoPauseHint();
                        showAutoPauseSheet(context, runActivityName);
                      }),
                      _hintAction(gc, t.apGotIt, fit.seeAutoPauseHint),
                    ]),
                  ]),
                ),
              ),
      ),
    ];
  }

  Widget _hintAction(GymColors gc, String label, VoidCallback onTap) => TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(minimumSize: const Size(48, 44)),
        child: Text(label, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
      );

  double? get _past {
    final cap = run.activity == RunActivity.run ? fit.runCap?.cap : null;
    return cap != null && run.km > cap ? cap : null;
  }

  Widget _camera(GymColors gc) => ListenableBuilder(
        listenable: photos,
        builder: (context, _) {
          final mine = photos.of(run.startedAt);
          final path = mine.isEmpty ? null : MediaStore.pathFor(mine.last.file);
          return Semantics(
            button: true,
            label: mine.isEmpty ? t.runPhotoTake : t.runPhotoCount(mine.length),
            child: Pressable(
              scale: 0.94,
              onTap: _photo,
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox.square(
                  dimension: 60,
                  child: Stack(clipBehavior: Clip.none, fit: StackFit.expand, children: [
                    DecoratedBox(
                      decoration: BoxDecoration(color: gc.bgRaised, shape: BoxShape.circle, border: Border.all(color: gc.border)),
                      child: Icon(PhosphorIconsRegular.camera, size: 24, color: gc.text),
                    ),
                    if (path != null)
                      ClipOval(
                        child: FileThumb(path, width: 60, height: 60, errorBuilder: (_, _, _) => const SizedBox()),
                      ),
                    if (mine.isNotEmpty)
                      PositionedDirectional(
                        end: -4,
                        top: -4,
                        child: Container(
                          constraints: const BoxConstraints(minWidth: 22),
                          height: 22,
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: gc.ember, borderRadius: BorderRadius.circular(11)),
                          child: ExcludeSemantics(
                            child: Text('${mine.length}',
                                textScaler: TextScaler.noScaling,
                                style: AppTheme.f(11.5, weight: FontWeight.w800, color: gc.onEmber)),
                          ),
                        ),
                      ),
                  ]),
                ),
                const SizedBox(height: 8),
                ExcludeSemantics(child: Text(t.runPhoto, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text))),
              ]),
            ),
          );
        },
      );

  Widget _stat(GymColors gc, String label, String value, {Color? color}) => Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(value,
                maxLines: 1,
                style: AppTheme.f(21, weight: FontWeight.w800, color: color ?? gc.text)
                    .copyWith(fontFeatures: const [ui.FontFeature.tabularFigures()])),
          ),
        ]),
      );

  Widget _round(GymColors gc, {required String label, required IconData icon, required double size, required VoidCallback onTap}) =>
      Semantics(
        button: true,
        label: label,
        child: Pressable(
          scale: 0.94,
          onTap: _busy ? null : onTap,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
              child: Icon(icon, size: size * 0.36, color: gc.onEmber),
            ),
            const SizedBox(height: 8),
            ExcludeSemantics(
                child: Text(label, textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text))),
          ]),
        ),
      );
}

class HoldButton extends StatefulWidget {
  const HoldButton({super.key, required this.label, required this.onDone, this.size = 84});

  final String label;
  final VoidCallback onDone;
  final double size;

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
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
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
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          SizedBox.square(
            dimension: widget.size,
            child: Stack(fit: StackFit.expand, children: [
              DecoratedBox(
                decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                child: Icon(PhosphorIconsFill.stop, size: widget.size * 0.34, color: gc.danger),
              ),
              AnimatedBuilder(
                animation: _c,
                builder: (_, _) => CircularProgressIndicator(
                    value: _c.value, strokeWidth: 5, color: gc.danger, backgroundColor: Colors.transparent),
              ),
            ]),
          ),
          const SizedBox(height: 8),
          ExcludeSemantics(
              child: Text(widget.label,
                  textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.text))),
        ]),
      ),
    );
  }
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
    canvas.drawCircle(at(pts.last.$1), 8, Paint()..color = head);
  }

  @override
  bool shouldRepaint(LiveRoutePainter old) => old.count != count || old.color != color || old.head != head;
}
