import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderRepaintBoundary;
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/awards.dart';
import '../l10n/l10n.dart';
import '../screens/about_screen.dart';
import '../screens/ai_plan_screen.dart';
import '../screens/cycle_screen.dart';
import '../screens/evening_screen.dart';
import '../screens/compare_screen.dart';
import '../screens/exercise_detail_screen.dart';
import '../screens/exercises_screen.dart';
import '../screens/gym_pass_screen.dart';
import '../screens/energy_plan_screen.dart';
import '../screens/history_screen.dart';
import '../screens/lifestyle_screen.dart';
import '../screens/home_screen.dart';
import '../screens/measures_screen.dart';
import '../screens/note_edit_screen.dart';
import '../screens/notes_screen.dart';
import '../screens/nutrition_screen.dart';
import '../screens/places_screen.dart';
import '../screens/plan_import_sheet.dart';
import '../screens/progress_screen.dart';
import '../screens/recovery_screen.dart';
import '../screens/routes_screen.dart';
import '../screens/routine_edit_screen.dart';
import '../screens/routines_screen.dart';
import '../screens/form_screen.dart';
import '../screens/run_plan_screen.dart';
import '../screens/race_setup.dart';
import '../screens/races_screen.dart';
import '../screens/run_screen.dart';
import '../screens/session_screen.dart';
import '../screens/tips_screen.dart';
import '../screens/split_screen.dart';
import '../screens/social/friends_screen.dart';
import '../screens/social/social_chat_screen.dart';
import '../screens/social/social_group_screen.dart';
import '../screens/start_sheet.dart';
import '../widgets/log_sheet.dart';
import '../screens/awards_screen.dart';
import '../screens/challenges_screen.dart';
import '../screens/moments_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/timeline_screen.dart';
import '../screens/tool_detail_screen.dart';
import '../screens/tools_screen.dart';
import '../screens/train_screen.dart';
import '../screens/welcome_back_screen.dart';
import '../screens/wellness_screen.dart';
import '../screens/workout_view_screen.dart';
import '../widgets/timer_panel.dart' show clockLabel;
import '../services/app_updater.dart';
import '../services/guide.dart';
import '../services/progress_reports.dart';
import '../widgets/guide_host.dart';
import '../widgets/tip_cards.dart';
import '../widgets/tour_target.dart';
import '../services/auto_backup.dart';
import '../services/run_tracker.dart';
import '../services/drive_backup.dart';
import '../services/own_backup.dart';
import '../services/device_kind.dart';
import '../services/health_steps.dart';
import '../services/idle_check.dart';
import '../services/incoming_share.dart';
import '../services/meal_ai.dart';
import '../services/nutrition_widgets.dart';
import '../services/local_store.dart';
import '../services/motivation.dart';
import '../services/server/server_link.dart';
import '../services/social/social.dart';
import '../services/supplement_reminder.dart';
import '../services/evening_reminder.dart';
import '../services/well_reminders.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/nfc_sheet.dart';
import '../widgets/app_background.dart';
import '../widgets/award_celebration.dart';
import '../widgets/level_line.dart';
import '../widgets/celebration.dart';
import '../widgets/snow.dart';
import '../widgets/medal.dart' show prepareMedalSpin;
import '../widgets/dialogs.dart';
import '../widgets/rest_glow.dart';
import '../widgets/steps_card.dart';
import '../widgets/glass.dart';
import '../widgets/health_cards.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/start_countdown.dart';
import '../widgets/ui_kit.dart';
import 'desktop.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const _blurTop = {
    'home',
    'session',
    'about',
    'ai-plan',
    'exercise-detail',
    'measures',
    'routines',
    'tools',
    'tools-detail',
    'health',
    'nutrition',
  };

  static const _noParty = {'session', 'run', 'plan'};
  static const _toTheEdge = {'run', 'workout'};
  static const _pillSpace = 68.0;
  static const _firstAwardWait = Duration(milliseconds: 4000);
  static const _nextAwardWait = Duration(milliseconds: 6000);
  static const _partyRetry = Duration(milliseconds: 1500);

  String _lastRoute = fit.route;
  int _lastDepth = fit.routeDepth;
  bool _sideways = false;
  bool _forward = true;
  AwardId? _celebrating;
  List<AwardId>? _summary;
  bool _celebratedOne = false;
  Timer? _awardWait;
  Timer? _goldWait;
  String? _incoming;
  late final AnimationController _collapse;
  bool _collapsed = false;
  int _restTick = fit.restDoneTick;
  final _snap = SnapshotController();
  final _appKey = GlobalKey();
  ui.Image? _blurred;
  bool _blurQueued = false;
  bool _changedUnder = false;

  @override
  void initState() {
    super.initState();
    _collapse = AnimationController(vsync: this, duration: const Duration(milliseconds: 520));
    WidgetsBinding.instance.addObserver(this);
    glassOpen.addListener(_syncSnap);
    glassShown.addListener(_syncSnap);
    sheetRecede.addListener(_syncBlurSnap);
    fit.addListener(_fitChanged);
    fit.refreshAlarmPermission();
    fit.addListener(_queueCelebration);
    fit.addListener(_offerIncoming);
    fit.addListener(_restOver);
    _queueCelebration();
    IncomingShare.listen(_receive);
    NutritionWidgets.listenOpen(_openFromWidget);
    SupplementReminder.instance.onOpen = _openSupplements;
    SupplementReminder.instance.listenTaken(fit.takeSupplementsOn);
    Motivation.instance.onOpen = _openFromNudge;
    fit.wireWellReminders();
    WellReminders.instance.onLogSleep = _logSleep;
    EveningReminder.instance.onOpen = _openEvening;
    IdleCheck.instance.listen(fit.answerIdle);
    if (kIsWeb) {
      ServerLink.instance.onRemote = _remoteChanged;
      ServerLink.instance.start();
    }
    HealthSteps.listen(_showStepsInfo);
    fit.refreshSteps();
    fit.refreshHealth();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _resumeRecovery();
      final text = await IncomingShare.take();
      if (text != null) _receive(text);
      await NutritionWidgets.takePending();
      final open = await NutritionWidgets.takeOpen();
      if (open != null) _openFromWidget(open);
      final launched = await SupplementReminder.instance.launchIds();
      if (launched != null) _openSupplements(launched);
      await SupplementReminder.instance.takePending();
      await fit.wellRemindersOnOpen();
      if (await WellReminders.instance.launchedToLogSleep()) _logSleep();
      if (await EveningReminder.instance.launched()) _openEvening();
      await fit.checkIdle();
      final nudged = await Motivation.instance.launchPage();
      if (nudged != null) _openFromNudge(nudged);
      if (await HealthSteps.takeUsage()) _showStepsInfo();
      await fit.readDisplay();
      await _offerLiteMode();
    });
  }

  void _logSleep() {
    if (!mounted || !fit.onboarded || fit.isSessionActive) return;
    if (fit.route != 'wellness') fit.goWellness();
    showSleepSheet(context);
  }

  void _openEvening() {
    if (!mounted || !fit.onboarded || fit.isSessionActive) return;
    if (fit.route != 'evening') fit.goEvening();
  }

  void _openFromWidget(String route) {
    if (route == 'nfc/today' || route == 'today') {
      if (mounted) openTodayFromTag(context, tag: route != 'today');
      return;
    }
    if (route == 'pass') {
      if (!mounted || !fit.onboarded) return;
      final pass = fit.quickPass;
      if (pass == null) {
        if (!fit.isSessionActive) fit.goGymPasses();
      } else {
        showGymPass(context, pass);
      }
      return;
    }
    if (!mounted || !fit.onboarded || fit.isSessionActive) return;
    if (route == 'play') {
      playWorkout(context);
    } else if (route == 'nutrition' && fit.route != 'nutrition') {
      fit.goNutrition();
    }
  }

  void _remoteChanged(String text, {required bool conflict, required bool fromPhone}) {
    final data = Store.decodeState(text);
    if (data.isEmpty || fit.isSessionActive) return;
    fit.applyBackup(data);
    if (!mounted) return;
    showNotchToast(context, fromPhone ? t.webSyncedPhone : t.webSynced, icon: PhosphorIconsFill.arrowsClockwise, accent: context.gc.sage);
  }

  void _resumeRecovery() {
    final live = fit.recoveryLive;
    if (live == null || !mounted || !fit.onboarded || fit.isSessionActive) return;
    fit.goRecovery();
    showRecoverySheet(context, live.kind);
  }

  void _openSupplements(List<String> ids) {
    if (!mounted || !fit.onboarded || fit.isSessionActive) return;
    fit.openSupplements(ids);
  }

  void _openFromNudge(String page) {
    if (!mounted || !fit.onboarded || fit.isSessionActive) return;
    if (fit.isSessionComplete) fit.saveAndExit();
    switch (page) {
      case 'nutrition' when fit.nutritionBeta:
        if (fit.route != 'nutrition') fit.goNutrition();
      case 'wellness':
        if (fit.route != 'wellness') fit.goWellness();
      case 'progress':
        fit.goProgress();
      case 'awards' when fit.gamification:
        if (fit.route != 'awards') fit.goAwards();
      default:
        fit.goHome();
    }
  }

  void _showStepsInfo() {
    if (!mounted || !fit.onboarded) return;
    showStepsSheet(context);
  }

  void _receive(String text) {
    _incoming = text;
    _offerIncoming();
  }

  void _offerIncoming() {
    final text = _incoming;
    if (text == null || !mounted || !fit.onboarded || fit.isSessionActive) return;
    _incoming = null;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final food = text.contains(kFoodAiTag) ? parseFoodAi(text) : null;
      if (food != null) {
        fit.setNutritionBeta(true);
        if (fit.route != 'nutrition') fit.goNutrition();
        if (isQuickFood(text)) {
          showQuickAddSheet(context, fit.openMeal, pick: food);
        } else {
          showFoodEditor(context, pick: food);
        }
        return;
      }
      if (fit.isMealPlanText(text)) {
        final n = fit.importMealPlans(text);
        if (n > 0) {
          fit.setNutritionBeta(true);
          fit.goNutrition();
        }
        showMealPlanImportResult(context, n);
        return;
      }
      showPlanImportSheet(context, text: text);
    });
  }

  void _restOver() {
    if (fit.restDoneTick == _restTick) return;
    _restTick = fit.restDoneTick;
    final s = fit.session;
    final ex = fit.currentExercise;
    if (!mounted || s == null || ex == null) return;
    final done = ex.sets.where((st) => st.done).length;
    final next = done < ex.sets.length ? t.liveSet(done + 1, ex.sets.length) : t.liveAllDone;
    showNotchToast(
      context,
      t.restOverTitle,
      subtitle: '${t.catalogName(ex.id, ex.name)} · $next',
      icon: PhosphorIconsFill.timer,
      accent: context.gc.sage,
      sound: false,
    );
  }

  Future<void> _offerLiteMode() async {
    if (fit.lowEndAsked || !fit.blurOn || !fit.onboarded) return;
    if (!await DeviceKind.isLowEnd() || !mounted) return;
    fit.markLowEndAsked();
    final off = await askConfirm(
      context,
      title: t.lowEndTitle,
      body: t.lowEndLiteBody,
      cancelLabel: t.lowEndKeep,
      confirmLabel: t.lowEndLiteOn,
    );
    if (off) fit.setPerfLevel('lite');
  }

  bool _onScroll(ScrollNotification n) {
    if (n.depth != 0 || n.metrics.axis != Axis.vertical) return false;
    final y = n.metrics.pixels;
    final next = y > 44 ? true : (y < 16 ? false : _collapsed);
    if (next != _collapsed) {
      _collapsed = next;
      next ? _collapse.forward() : _collapse.reverse();
    }
    return false;
  }

  void _fitChanged() {
    if (_snap.allowSnapshotting) _changedUnder = true;
    _syncSnap();
    if (_blurred != null) {
      _blurAgain?.cancel();
      _blurAgain = Timer(Duration(milliseconds: fineEffects ? 160 : 350), _queueBlur);
    }
  }

  Timer? _blurAgain;

  Timer? _snapLater;

  void _syncSnap() => scheduleMicrotask(() {
        if (!mounted) return;
        final on = fit.route == 'nutrition' && (glassOpen.value > 0 || (glassShown.value > 0 && !_changedUnder));
        if (on == _snap.allowSnapshotting) {
          if (!on) _snapLater?.cancel();
          return;
        }
        if (on) {
          if (_snapLater?.isActive ?? false) return;
          _snapLater = Timer(const Duration(milliseconds: 420), () {
            if (!mounted) return;
            final still = fit.route == 'nutrition' && glassOpen.value > 0;
            if (!still || _snap.allowSnapshotting) return;
            _changedUnder = false;
            _snap.allowSnapshotting = true;
          });
          return;
        }
        _snapLater?.cancel();
        _changedUnder = false;
        _snap.allowSnapshotting = false;
      });

  void _syncBlurSnap() {
    final p = sheetRecede.value;
    if (p <= 0.001 || !blurEffects) {
      if (_blurred != null) {
        final old = _blurred;
        _blurred = null;
        WidgetsBinding.instance.addPostFrameCallback((_) => old?.dispose());
      }
      return;
    }
    if (_blurred == null) _queueBlur();
  }

  void _queueBlur() {
    if (_blurQueued) return;
    _blurQueued = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _blurQueued = false;
      final box = _appKey.currentContext?.findRenderObject();
      if (!mounted || sheetRecede.value <= 0.001 || !blurEffects || box is! RenderRepaintBoundary || !box.hasSize) {
        edgeBlurRaster.value = null;
        return;
      }
      final scale = fineEffects ? 0.5 : 0.3;
      final ratio = MediaQuery.devicePixelRatioOf(context) * scale;
      if (edgeBlurRaster.value != ratio) {
        edgeBlurRaster.value = ratio;
        _blurQueued = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _blurQueued = false;
          _queueBlur();
        });
        WidgetsBinding.instance.scheduleFrame();
        return;
      }
      try {
        final small = box.toImageSync(pixelRatio: ratio);
        final sigma = 2 * ratio;
        final recorder = ui.PictureRecorder();
        Canvas(recorder).drawImage(small, Offset.zero,
            Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma, tileMode: TileMode.mirror));
        final soft = recorder.endRecording().toImageSync(small.width, small.height);
        small.dispose();
        final old = _blurred;
        setState(() => _blurred = soft);
        old?.dispose();
      } catch (_) {
      } finally {
        edgeBlurRaster.value = null;
      }
    });
  }

  @override
  void dispose() {
    sheetRecede.removeListener(_syncBlurSnap);
    _blurAgain?.cancel();
    _snapLater?.cancel();
    _blurred?.dispose();
    glassOpen.removeListener(_syncSnap);
    glassShown.removeListener(_syncSnap);
    fit.removeListener(_fitChanged);
    _snap.dispose();
    _collapse.dispose();
    fit.removeListener(_restOver);
    fit.removeListener(_offerIncoming);
    fit.removeListener(_queueCelebration);
    _awardWait?.cancel();
    _goldWait?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool _snowing(BuildContext context) => fit.festive && fit.showNav && MediaQuery.viewInsetsOf(context).bottom < 60;

  bool _still(BuildContext context) => MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  double _navSide(BuildContext context) => MediaQuery.sizeOf(context).width < 360 ? 6 : 24;

  Rect _snowBar(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final bottom = size.height - 18 - MediaQuery.viewPaddingOf(context).bottom;
    final side = _navSide(context);
    return Rect.fromLTRB(side, bottom - _NavBarState.height, size.width - side, bottom);
  }

  void _queueCelebration() {
    if (fit.nextCelebration == null) {
      _celebratedOne = false;
      _queueGold();
      return;
    }
    if (_celebrating != null || _awardWait != null || _noParty.contains(fit.route)) return;
    _waitForMedal(_celebratedOne ? _nextAwardWait : _firstAwardWait);
  }

  bool get _partyBlocked =>
      _noParty.contains(fit.route) ||
      Guide.instance.dueOnRoute(fit.route) ||
      (fit.route == 'home' && ProgressReports.instance.due != null) ||
      Guide.instance.closeTour != null ||
      glassOpen.value > 0 ||
      sheetRecede.value > 0.01 ||
      !(ModalRoute.of(context)?.isCurrent ?? true) ||
      View.of(context).viewInsets.bottom > 0;

  void _waitForMedal(Duration wait) {
    final ready = fit.partyDue ? prepareMedalSpin(_bigMedal!) : null;
    _awardWait = Timer(wait, () async {
      if (!mounted) return;
      final big = fit.partyDue;
      if (big && !_partyBlocked) await ready?.timeout(const Duration(milliseconds: 400), onTimeout: () {});
      _awardWait = null;
      if (!mounted || fit.nextCelebration == null || _noParty.contains(fit.route)) return;
      if (_partyBlocked) return _waitForMedal(_partyRetry);
      if (!big || !fit.partyDue) return _tellMedals();
      fit.markParty();
      setState(() {
        _celebrating = _bigMedal;
        _summary = fit.pendingAwards.length > 2 ? List.of(fit.pendingAwards) : null;
      });
    });
  }

  AwardId? get _bigMedal =>
      fit.pendingAwards.where((id) => id != AwardId.firstStep && fit.wonToday(id)).firstOrNull ?? fit.nextCelebration;

  void _tellMedals() {
    final ids = List.of(fit.pendingAwards);
    if (ids.isEmpty) return;
    showNotchToast(context, ids.length == 1 ? t.medalToast : t.medalToastMany(ids.length),
        subtitle: ids.length == 1 ? awardName(ids.single) : null,
        icon: PhosphorIconsFill.medal,
        accent: context.gc.brass,
        action: t.medalToastSee,
        duration: const Duration(milliseconds: 4500),
        onTap: () {
          if (mounted && fit.route != 'awards' && !fit.isSessionActive) fit.goAwards();
        });
    fit.celebrationsShown(ids);
  }

  void _queueGold() {
    if (!fit.goldDue) return _queueLevel();
    if (_celebrating != null || _goldWait != null || _noParty.contains(fit.route)) return;
    _goldWait = Timer(_nextAwardWait, () {
      _goldWait = null;
      if (!mounted || _partyBlocked || fit.nextCelebration != null || !fit.goldDue) return;
      fit.markGold();
      final gc = context.gc;
      celebrate(context, colors: [gc.brass, gc.accent, gc.sage]);
      showNotchToast(context, t.chGold, subtitle: t.chGoldBody, icon: PhosphorIconsFill.trophy, accent: gc.brass);
    });
  }

  void _queueLevel() {
    if (_celebrating != null || _goldWait != null || _noParty.contains(fit.route) || fit.newLevel == null) return;
    _goldWait = Timer(_firstAwardWait, () {
      _goldWait = null;
      if (!mounted || _partyBlocked || fit.nextCelebration != null || fit.goldDue) return;
      final level = fit.newLevel;
      if (level == null) return;
      fit.levelTold();
      showNotchToast(context, t.lvUp(level, levelName(level)),
          subtitle: t.lvUpBody, icon: PhosphorIconsFill.steps, accent: context.gc.accent, duration: const Duration(milliseconds: 4500), onTap: () {
        if (mounted && !fit.isSessionActive) showLevelSheet(context);
      });
    });
  }

  void _closeCelebration() {
    final id = _celebrating;
    setState(() => _celebrating = null);
    _celebratedOne = true;
    if (id != null) fit.celebrationsShown([id]);
  }

  void _closeSummary() {
    final ids = _summary ?? const <AwardId>[];
    setState(() {
      _celebrating = null;
      _summary = null;
    });
    _celebratedOne = true;
    fit.celebrationsShown(ids);
  }

  @override
  void didChangePlatformBrightness() => fit.systemBrightnessChanged();

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      fit.persistNow();
    }
    if (state == AppLifecycleState.paused) {
      Motivation.instance.sync();
      AutoBackup.instance.onLeave();
      DriveBackup.instance.onLeave();
      OwnBackup.instance.onLeave();
    }
    if (state == AppLifecycleState.resumed) {
      AutoBackup.instance.onBack();
      Social.instance.onBack();
      unawaited(AppUpdater.instance.onBack());
      fit.rollNutritionDay();
      NutritionWidgets.takePending();
      SupplementReminder.instance.takePending();
      fit.wellRemindersOnOpen();
      fit.checkIdle();
      fit.refreshAlarmPermission();
      fit.syncRest();
      fit.refreshWidgets();
      fit.refreshSteps();
      fit.refreshHealth();
      Motivation.instance.sync();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: fit,
      builder: (context, _) {
        if (!fit.onboarded) {
          return const FirstPage();
        }
        final wide = DesktopScope.wideFor(MediaQuery.sizeOf(context).width);
        final parked = fit.sessionParked && fit.showNav && !wide;

        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) async {
            if (didPop) return;
            if (_celebrating != null && !_noParty.contains(fit.route)) {
              return _summary != null ? _closeSummary() : _closeCelebration();
            }
            if (Guide.instance.handleBack()) return;
            if (fit.isSessionActive && fit.sessionLocked) {
              HapticFeedback.mediumImpact();
              return;
            }
            if (fit.isSessionActive) {
              final live = fit.session?.manual != true;
              if (fit.countdownUntil != null) fit.endCountdown();
              fit.stepOutOfSession();
              showNotchToast(context, live ? t.keepsRunning : t.keepsPlace,
                  subtitle: t.keepsRunningSub, icon: PhosphorIconsFill.barbell, accent: context.gc.sage, sound: false);
              return;
            }
            if (fit.isSessionComplete) {
              fit.saveAndExit();
              return;
            }
            if (fit.handleBack()) return;
            RunTracker.instance.active ? await toBackground() : await SystemNavigator.pop();
          },
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: fit.dark ? _overlayDark : _overlayLight,
            child: ColoredBox(
              color: fit.dark ? const Color(0xFF1B273C) : const Color(0xFF0B1220),
              child: ValueListenableBuilder<double>(
              valueListenable: sheetRecede,
              child: RepaintBoundary(
              key: _appKey,
              child: BackdropGroup(
              child: Stack(
              children: [
                Positioned.fill(
                  child: SnapshotWidget(
                    controller: _snap,
                    mode: SnapshotMode.permissive,
                    autoresize: true,
                    child: Stack(children: [
                      Positioned.fill(child: ColoredBox(color: context.gc.bg)),
                      Positioned.fill(
                        child: AppBackground(
                          pattern: fit.bgPattern,
                          photo: fit.bgPhotoPath,
                          dim: fit.bgDim,
                        ),
                      ),
                      Scaffold(
                        backgroundColor: Colors.transparent,
                        body: Padding(
                          padding: EdgeInsetsDirectional.only(
                              start: wide ? DesktopScope.sidebarWidth : 0,
                              bottom: (MediaQuery.viewInsetsOf(context).bottom > 0 || _toTheEdge.contains(fit.route)
                                      ? 0
                                      : MediaQuery.viewPaddingOf(context).bottom) +
                                  (parked ? _pillSpace : 0)),
                          child: DesktopScope(
                            wide: wide,
                            child: NotificationListener<ScrollNotification>(
                              onNotification: _onScroll,
                              child: RepaintBoundary(child: _animatedScreen()),
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
                if (wide)
                  const PositionedDirectional(
                    start: 16,
                    top: 16,
                    bottom: 16,
                    width: DesktopScope.sidebarWidth - 32,
                    child: Material(type: MaterialType.transparency, child: _Sidebar()),
                  ),
                PositionedDirectional(
                  start: wide ? DesktopScope.sidebarWidth : 0,
                  end: 0,
                  top: 0,
                  child: ListenableBuilder(
                    listenable: Guide.instance,
                    builder: (context, _) => _blurTop.contains(fit.route) &&
                            !(Guide.instance.active && Guide.instance.shownHint(fit.route) != null)
                        ? _CollapsedBar(progress: _collapse, title: _compactTitle())
                        : const SizedBox.shrink(),
                  ),
                ),
                if (fit.showNav && !wide)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: EdgeBlur(
                        top: false, height: 128 + MediaQuery.viewPaddingOf(context).bottom + (parked ? _pillSpace : 0)),
                  ),
                if (!wide) Positioned.fill(child: IgnorePointer(child: SnowLayer(active: _snowing(context), still: _still(context), bar: _snowBar(context), front: false))),
                if (fit.showNav && !wide && MediaQuery.viewInsetsOf(context).bottom < 60) ...[
                  Positioned(
                    left: _navSide(context),
                    right: _navSide(context),
                    bottom: 18 + MediaQuery.viewPaddingOf(context).bottom,
                    child: RepaintBoundary(
                      child: Directionality(textDirection: TextDirection.ltr, child: _NavBar()),
                    ),
                  ),
                  Positioned.fill(child: SnowSweeper(child: IgnorePointer(child: SnowLayer(active: _snowing(context), still: _still(context), bar: _snowBar(context), front: true)))),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 18 + _NavBarState.height + 10 + MediaQuery.viewPaddingOf(context).bottom,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, a) => FadeTransition(
                        opacity: a,
                        child: SlideTransition(
                          position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(a),
                          child: child,
                        ),
                      ),
                      child: parked ? const _ParkedPill() : const SizedBox(width: double.infinity),
                    ),
                  ),
                ],
                Positioned.fill(key: const ValueKey('guide'), child: GuideHost(held: _celebrating != null)),
                if (fit.countdownUntil != null && fit.session != null)
                  Positioned.fill(
                    child: StartCountdown(key: ValueKey(fit.countdownUntil), until: fit.countdownUntil!),
                  ),
                if (!_noParty.contains(fit.route) && _celebrating != null)
                  Positioned.fill(
                    child: _summary != null
                        ? AwardSummary(
                            ids: _summary!,
                            onClose: _closeSummary,
                            onSeeAll: () {
                              _closeSummary();
                              if (fit.route != 'awards') fit.goAwards();
                            },
                          )
                        : AwardCelebration(
                            key: ValueKey(_celebrating),
                            id: _celebrating!,
                            onClose: _closeCelebration,
                          ),
                  ),
              ],
              ),
            ),
            ),
              builder: (context, p, app) => Stack(fit: StackFit.expand, children: [
                Transform.scale(
                scale: 1 - 0.08 * p,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18 * p),
                  clipBehavior: p > 0.001 ? Clip.antiAlias : Clip.none,
                  child: Stack(children: [
                    app!,
                    if (_blurred != null && blurEffects && p > 0.01)
                      Positioned.fill(
                        child: IgnorePointer(child: CustomPaint(painter: _SoftCopy(_blurred!, p))),
                      ),
                    if (p > 0.01)
                      Positioned.fill(
                        child: IgnorePointer(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18 * p),
                              border: Border.all(color: Colors.white.withValues(alpha: 0.10 * p), width: 1.2),
                            ),
                          ),
                        ),
                      ),
                  ]),
                ),
              ),
                if (p > 0.001)
                  IgnorePointer(
                    child: CustomPaint(
                      painter: _Corners(
                        scale: 1 - 0.08 * p,
                        radius: 18 * p,
                        color: fit.dark ? const Color(0xFF1B273C) : const Color(0xFF0B1220),
                      ),
                    ),
                  ),
                if (fit.restGlow) Positioned.fill(child: RestGlow(tick: fit.restDoneTick)),
              ]),
            ),
            ),
          ),
        );
      },
    );
  }

  Widget _animatedScreen() {
    final route = fit.route;
    if (route != _lastRoute) {
      _collapsed = false;
      _collapse.value = 0;
      final from = _NavBarState._routes.indexOf(_lastRoute);
      final to = _NavBarState._routes.indexOf(route);
      _sideways = from >= 0 && to >= 0;
      _forward = _sideways ? to > from : fit.routeDepth >= _lastDepth;
      _lastRoute = route;
      _lastDepth = fit.routeDepth;
    }
    final sideways = _sideways;
    final dir = _forward ? 1.0 : -1.0;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 380),
      switchInCurve: const Interval(0.3, 1, curve: Curves.easeOutCubic),
      switchOutCurve: const Interval(0.7, 1, curve: Curves.easeInCubic),
      transitionBuilder: (child, animation) {
        final incoming = (child.key as ValueKey?)?.value == fit.route;
        return AnimatedBuilder(
          animation: animation,
          child: child,
          builder: (_, inner) {
            final v = animation.value.clamp(0.0, 1.0);
            final away = 1 - v;
            final shift = sideways
                ? Offset((incoming ? 26 : -18) * dir * away, 0)
                : Offset(0, incoming ? 22 * dir * away : -8 * dir * away);
            return Opacity(
              opacity: v,
              child: Transform.translate(
                offset: shift,
                child: Transform.scale(
                  scale: incoming ? 1 + 0.03 * away : 1 - 0.04 * away,
                  child: RepaintBoundary(child: inner),
                ),
              ),
            );
          },
        );
      },
      layoutBuilder: (currentChild, previousChildren) => Stack(
        children: <Widget>[
          for (final c in previousChildren) Positioned.fill(key: c.key, child: c),
          if (currentChild != null) Positioned.fill(key: currentChild.key, child: currentChild),
        ],
      ),
      child: KeyedSubtree(key: ValueKey(fit.route), child: _DesktopPage(route: fit.route, child: PageHint(route: fit.route, child: _screen()))),
    );
  }

  String? _compactTitle() => switch (fit.route) {
        'home' => t.longDate(todayDate()),
        'progress' => t.progress,
        'exercises' => t.exercises,
        'preferences' => t.settings,
        'routines' => t.routines,
        'tools' => t.tools,
        'measures' => t.measures,
        'awards' => t.awardsTitle,
        'challenges' => t.challengesTitle,
        'about' => t.about,
        'health' => t.healthTitle,
        'nutrition' => t.navFood,
        'recovery' => t.recoveryTitle,
        'routes' => t.routesBeta,
        _ when fit.route.startsWith('preferences/') => SettingsScreen.sectionTitleOf(fit.route.substring(12)),
        _ => null,
      };

  Widget _screen() {
    switch (fit.route) {
      case 'progress':
        return ProgressScreen();
      case 'train':
        return TrainScreen();
      case 'session':
        return SessionScreen();
      case 'exercises':
        return ExercisesScreen();
      case 'exercise-detail':
        return ExerciseDetailScreen();
      case 'tools':
        return ToolsScreen();
      case 'tools-detail':
        return ToolDetailScreen();
      case 'settings':
        return ProfileScreen();
      case 'preferences':
        return SettingsScreen();
      case 'moments':
        return MomentsScreen();
      case 'awards':
        return AwardsScreen();
      case 'challenges':
        return ChallengesScreen();
      case 'passes':
        return GymPassScreen();
      case 'about':
        return AboutScreen();
      case 'routines':
        return RoutinesScreen();
      case 'ai-plan':
        return AiPlanScreen();
      case 'routine-edit':
        return RoutineEditScreen(key: ValueKey(fit.activeRoutineId));
      case 'measures':
        return MeasuresScreen();
      case 'places':
        return PlacesScreen();
      case 'timeline':
        return TimelineScreen();
      case 'compare':
        return CompareScreen();
      case 'notes':
        return NotesScreen();
      case 'history':
        return HistoryScreen();
      case 'workout':
        return const WorkoutViewScreen();
      case 'nutrition':
        return NutritionScreen();
      case 'recovery':
        return RecoveryScreen();
      case 'routes':
        return const RoutesScreen();
      case 'run':
        return const RunScreen();
      case 'run-plan':
        return const RunPlanScreen();
      case 'races':
        return const RacesScreen();
      case 'race-setup':
        return const RaceSetupScreen();
      case 'split':
        return const SplitScreen();
      case 'form':
        return const FormScreen();
      case 'plan':
        return const EnergyPlanScreen();
      case 'wellness':
        return const WellnessScreen();
      case 'evening':
        return const EveningScreen();
      case 'cycle':
        return const CycleScreen();
      case 'lifestyle' when !fit.knownUnderAge:
        return const LifestyleScreen();
      case 'health':
        return const HealthScreen();
      case 'tips':
        return const TipsScreen();
      case 'friends':
        return const FriendsScreen();
      case 'friend-chat':
        return const SocialChatScreen();
      case 'friend-group':
        return const SocialGroupScreen();
      case 'note-edit':
        return NoteEditScreen(key: ValueKey(fit.editingNoteId ?? 'new'));
      case 'home':
      default:
        if (fit.route.startsWith('preferences/')) {
          return SettingsScreen(key: ValueKey(fit.route), section: fit.route.substring(12));
        }
        return HomeScreen();
    }
  }
}

const _overlayBase = SystemUiOverlayStyle(
  statusBarColor: Colors.transparent,
  systemNavigationBarColor: Colors.transparent,
  systemNavigationBarDividerColor: Colors.transparent,
  systemNavigationBarContrastEnforced: false,
  systemStatusBarContrastEnforced: false,
);

final _overlayDark = _overlayBase.copyWith(
  statusBarIconBrightness: Brightness.light,
  statusBarBrightness: Brightness.dark,
  systemNavigationBarIconBrightness: Brightness.light,
);

final _overlayLight = _overlayBase.copyWith(
  statusBarIconBrightness: Brightness.dark,
  statusBarBrightness: Brightness.light,
  systemNavigationBarIconBrightness: Brightness.dark,
);

class _CollapsedBar extends StatelessWidget {
  const _CollapsedBar({required this.progress, required this.title});

  final Animation<double> progress;
  final String? title;

  static const _ease = Cubic(0.22, 1, 0.36, 1);

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.viewPaddingOf(context).top;
    final height = top + 88;
    final bg = context.gc.bg;
    final blur = Stack(children: [
      EdgeBlur(height: height, sigma: 14),
      SizedBox(
        height: height,
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                bg.withValues(alpha: blurEffects ? 0.9 : 1),
                bg.withValues(alpha: blurEffects ? 0.82 : 0.98),
                bg.withValues(alpha: 0),
              ],
              stops: [0, (top + 50) / height, 1],
            ),
          ),
        ),
      ),
    ]);
    return AnimatedBuilder(
      animation: progress,
      builder: (context, _) {
        final p = _ease.transform(progress.value.clamp(0.0, 1.0));
        if (p <= 0.001) return const SizedBox.shrink();
        final soft = math.sin(p * math.pi) * 7;
        return IgnorePointer(
          child: Stack(
            children: [
              p >= 0.999 ? blur : Opacity(opacity: p, child: blur),
              if (title != null)
                Positioned(
                  left: 72,
                  right: 72,
                  top: top + 14,
                  child: Opacity(
                    opacity: p,
                    child: Transform.translate(
                      offset: Offset(0, 10 * (1 - p)),
                      child: Transform.scale(
                        scale: 1.22 - 0.22 * p,
                        child: ImageFiltered(
                          enabled: soft > 0.3,
                          imageFilter: ui.ImageFilter.blur(sigmaX: soft, sigmaY: soft),
                          child: Text(
                            titleCase(title!),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(15.5, weight: FontWeight.w800, color: context.gc.text, letterSpacing: -0.2)
                                .copyWith(decoration: TextDecoration.none),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _ParkedPill extends StatelessWidget {
  const _ParkedPill();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ex = fit.currentExercise;
    return Pressable(
      onTap: fit.stepBackIntoSession,
      scale: 0.97,
      child: Semantics(
        button: true,
        label: t.resumeWorkout,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [BoxShadow(color: Color(0x40000000), blurRadius: 24, offset: Offset(0, 10))],
          ),
          child: GlassSurface(
            radius: 16,
            blur: 16,
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            child: Material(
              type: MaterialType.transparency,
              child: Row(children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ValueListenableBuilder<int>(
                      valueListenable: fit.clock,
                      builder: (_, _, _) {
                        final resting = !fit.sessionPaused && fit.session?.restRemaining != null;
                        return Text(
                            fit.sessionPaused ? t.paused : resting ? t.liveResting.toUpperCase() : t.inProgress,
                            style: AppTheme.f(10.5,
                                weight: FontWeight.w700,
                                color: resting ? gc.accent : gc.textTertiary,
                                letterSpacing: 1.2));
                      },
                    ),
                    const SizedBox(height: 2),
                    Text(ex == null ? '' : t.catalogName(ex.id, ex.name),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              ValueListenableBuilder<int>(
                valueListenable: fit.clock,
                builder: (_, _, _) {
                  final left = fit.sessionPaused ? null : fit.session?.restRemaining;
                  return Text(left == null ? fit.elapsedLabel : clockLabel(left),
                      style: AppTheme.f(14, weight: FontWeight.w700, color: left == null ? gc.textSecondary : gc.text));
                },
              ),
              const SizedBox(width: 12),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: gc.ember, shape: BoxShape.circle),
                child: Icon(PhosphorIconsFill.play, size: 16, color: gc.onEmber),
              ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}

void playWorkout(BuildContext context) {
  if (fit.sessionParked) {
    fit.stepBackIntoSession();
    return;
  }
  final pick = fit.dayPick;
  if (pick != null) {
    startSplitDay(context, pick);
    return;
  }
  final planned = fit.todayRoutine;
  if (planned != null && planned.exerciseIds.isNotEmpty) {
    fit.startRoutine(planned);
    return;
  }
  final split = fit.activeSplit;
  if (split != null && !split.isRest) {
    startSplitDay(context, split);
    return;
  }
  showStartSheet(context);
}

class _NavBar extends StatefulWidget {
  const _NavBar();

  @override
  State<_NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<_NavBar> {
  static const height = 68.0;
  static const _iw = 58.0;
  static const _fabW = 48.0;
  static List<String> get _routes => ['home', fit.nutritionBeta ? 'nutrition' : 'exercises', 'progress', 'settings'];

  double? _dragX;
  int? _hover;
  int? _pressed;
  double _slotW = 0;
  double _gap = 0;

  int get _selectedIndex {
    if (_hover != null) return _hover!;
    return math.max(0, _routes.indexOf(fit.route));
  }

  double _slotX(int i) => switch (i) {
        0 => 0,
        1 => _iw + _gap,
        2 => 2 * _iw + 3 * _gap + _fabW,
        _ => 3 * _iw + 4 * _gap + _fabW,
      };

  void _go(int i) => [fit.goHome, _second, fit.goProgress, fit.goSettings][i]();

  void _second() => fit.nutritionBeta ? fit.goNutritionTab() : fit.goExercises();

  int _nearest(double x) {
    var best = 0;
    for (var i = 1; i < 4; i++) {
      if ((_slotX(i) + _iw / 2 - x).abs() < (_slotX(best) + _iw / 2 - x).abs()) best = i;
    }
    return best;
  }

  void _dragTo(double x) {
    final near = _nearest(x);
    if (near != _hover) HapticFeedback.selectionClick();
    setState(() {
      _dragX = x.clamp(_iw / 2, _slotW - _iw / 2);
      _hover = near;
    });
  }

  void _dragEnd() {
    final target = _hover;
    setState(() {
      _dragX = null;
      _hover = null;
    });
    if (target != null && target != _routes.indexOf(fit.route)) _go(target);
  }

  @override
  Widget build(BuildContext context) {

    return SizedBox(height: height, child: _bar(context, height));
  }

  Widget _bar(BuildContext context, double h) {
    final gc = context.gc;
    return LayoutBuilder(
        builder: (context, c) {
          _slotW = c.maxWidth - 28;
          _gap = ((_slotW - 4 * _iw - _fabW) / 4).clamp(0.0, 40.0);
          final drag = _dragX;

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(color: const Color(0x66000000), blurRadius: 28, offset: const Offset(0, 10)),
                    ],
                  ),
                  child: GlassSurface(
                    radius: 18,
                    blur: 30,
                    tint: fit.dark ? const Color(0xFF111A2B).withValues(alpha: 0.86) : null,
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                top: 0,
                bottom: 0,
                child: _LiquidPill(
                  left: _slotX(_selectedIndex) - _gap * 0.2,
                  dragLeft: drag == null ? null : drag - _iw / 2 - _gap * 0.2,
                  width: _iw + _gap * 0.4,
                  color: gc.text.withValues(alpha: fit.dark ? 0.13 : 0.08),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                top: 0,
                bottom: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onHorizontalDragStart: (d) {
                    final fab = 2 * _iw + 2 * _gap + _fabW / 2;
                    if ((d.localPosition.dx - fab).abs() < _fabW / 2 + 4) return;
                    HapticFeedback.selectionClick();
                    _dragTo(d.localPosition.dx);
                  },
                  onHorizontalDragUpdate: (d) {
                    if (_dragX != null) _dragTo(d.localPosition.dx);
                  },
                  onHorizontalDragEnd: (_) {
                    if (_dragX != null) _dragEnd();
                  },
                  onHorizontalDragCancel: () {
                    if (_dragX != null) _dragEnd();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _item(context, 0, LookIcons.home, t.home, fit.goHome),
                      fit.nutritionBeta
                          ? TourTarget('food',
                              child: _item(context, 1, LookIcons.bowl, t.navFood, _second))
                          : _item(context, 1, LookIcons.barbell, t.exercises, _second),
                      TourTarget('add', child: _fab(context)),
                      _item(context, 2, LookIcons.progress, t.progress,
                          fit.goProgress),
                      _item(context, 3, null, t.profile.toUpperCase(),
                          fit.goSettings,
                          photo: fit.profilePhoto),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      );
  }

  Widget _item(BuildContext context, int index, LookIconData? look, String label, VoidCallback onTap,
      {Uint8List? photo}) {
    final gc = context.gc;
    final selected = _selectedIndex == index;
    final lifted = selected && _dragX != null;
    final pressed = _pressed == index && _dragX == null;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onTapDown: (_) => setState(() => _pressed = index),
        onTapUp: (_) => setState(() => _pressed = null),
        onTapCancel: () => setState(() => _pressed = null),
        onLongPressStart: (d) {
          HapticFeedback.mediumImpact();
          _dragTo(_slotX(index) + d.localPosition.dx);
        },
        onLongPressMoveUpdate: (d) => _dragTo(_slotX(index) + d.localPosition.dx),
        onLongPressEnd: (_) => _dragEnd(),
        onLongPressCancel: () {
          if (_dragX != null) _dragEnd();
        },
        child: AnimatedScale(
          scale: pressed ? 0.85 : (lifted ? 1.08 : 1),
          duration: Duration(milliseconds: pressed ? 110 : 340),
          curve: pressed ? Curves.easeOut : Curves.easeOutBack,
          child: SizedBox(
            width: _iw,
            height: height,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: selected ? 1 : 0, end: selected ? 1 : 0),
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              builder: (context, v, _) => Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (photo != null)
                    _TabPhoto(bytes: photo, on: v)
                  else if (look != null)
                    LookIcon(look,
                        size: 23,
                        color: Color.lerp(gc.textSecondary, gc.text, v),
                        accent: Color.lerp(gc.textSecondary, gc.ember, v))
                  else
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Opacity(opacity: 0.7 * (1 - v), child: Icon(PhosphorIconsRegular.userCircle, size: 23, color: gc.text)),
                        Opacity(opacity: v, child: Icon(PhosphorIconsFill.userCircle, size: 23, color: gc.text)),
                      ],
                    ),
                  const SizedBox(height: 3),
                  ExcludeSemantics(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(titleCase(label),
                          maxLines: 1,
                          style: AppTheme.f(11,
                                  weight: selected ? FontWeight.w800 : FontWeight.w600,
                                  color: selected ? gc.text : gc.textSecondary)
                              .copyWith(decoration: TextDecoration.none)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _fab(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      label: fit.sessionParked ? t.keepTraining : t.addTitle,
      child: GestureDetector(
      onTap: () => fit.sessionParked ? playWorkout(context) : showAddSheet(context),
      onLongPress: () => playWorkout(context),
      child: Container(
        width: _fabW,
        height: _fabW,
        decoration: BoxDecoration(
          color: gc.ember,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(fit.sessionParked ? PhosphorIconsFill.play : PhosphorIconsBold.plus, size: 22, color: gc.onEmber),
      ),
    ));
  }
}

class _TabPhoto extends StatelessWidget {
  const _TabPhoto({required this.bytes, required this.on});

  final Uint8List bytes;
  final double on;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SizedBox(
      width: 28,
      height: 23,
      child: OverflowBox(
        maxWidth: 28,
        maxHeight: 28,
        child: Container(
          key: const ValueKey('tab-photo'),
          width: 28,
          height: 28,
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 1.5, color: Color.lerp(gc.textSecondary.withValues(alpha: 0.45), gc.ember, on)!),
          ),
          child: ClipOval(
            child: Image(
              image: ResizeImage(MemoryImage(bytes), width: 96, policy: ResizeImagePolicy.fit),
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) => Icon(PhosphorIconsFill.userCircle, size: 21, color: gc.text),
            ),
          ),
        ),
      ),
    );
  }
}

class _LiquidPill extends StatefulWidget {
  const _LiquidPill({required this.left, required this.width, required this.color, this.dragLeft});

  final double left;
  final double? dragLeft;
  final double width;
  final Color color;

  @override
  State<_LiquidPill> createState() => _LiquidPillState();
}

class _LiquidPillState extends State<_LiquidPill> with TickerProviderStateMixin {
  late final AnimationController _move =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 460), value: 1);
  late final AnimationController _lift = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 260),
    reverseDuration: const Duration(milliseconds: 380),
  );
  late double _from = widget.left;
  late double _shown = widget.left;

  @override
  void didUpdateWidget(_LiquidPill old) {
    super.didUpdateWidget(old);
    final dragging = widget.dragLeft != null;
    if (dragging != (old.dragLeft != null)) {
      dragging ? _lift.forward() : _lift.reverse();
    }
    if (dragging) return;
    if (old.left == widget.left && old.dragLeft == null) return;
    _from = _shown;
    _move.forward(from: 0);
  }

  static double _lerp(double a, double b, double t) => a + (b - a) * t;

  static const _liftCurve = Cubic(0.3, 1.25, 0.5, 1);

  @override
  void dispose() {
    _move.dispose();
    _lift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_move, _lift]),
      builder: (context, _) {
        final lift = _liftCurve.transform(_lift.value.clamp(0.0, 1.0));
        final double l, r;
        var squash = 1.0;
        final drag = widget.dragLeft;
        if (drag != null) {
          l = drag;
          r = drag + widget.width;
        } else {
          final t = _move.value;
          final to = widget.left;
          final right = to >= _from;
          final lead = const Cubic(0.2, 1.35, 0.35, 1).transform(t);
          final trail = const Cubic(0.45, 0, 0.2, 1).transform(t);
          l = _lerp(_from, to, right ? trail : lead);
          r = _lerp(_from + widget.width, to + widget.width, right ? lead : trail);
          squash = 1 - 0.14 * (1 - (2 * t - 1).abs()) * (to == _from ? 0 : 1);
        }
        _shown = l;
        final base = Color.lerp(widget.color, widget.color.withValues(alpha: (widget.color.a * 2.4).clamp(0.0, 1.0)), lift)!;
        final grow = 6 * lift;
        final inset = 10 + 8 * (1 - squash) - 5 * lift;
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: l - grow,
              width: r - l + 2 * grow,
              top: inset,
              bottom: inset,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.16 * lift), width: 1),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color.alphaBlend(Colors.white.withValues(alpha: 0.12 * lift), base),
                      base,
                    ],
                  ),
                  boxShadow: lift <= 0
                      ? null
                      : [BoxShadow(color: Colors.black.withValues(alpha: 0.28 * lift), blurRadius: 22, offset: const Offset(0, 8))],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Corners extends CustomPainter {
  const _Corners({required this.scale, required this.radius, required this.color});

  final double scale;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final page = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: size.width * scale,
      height: size.height * scale,
    );
    final r = radius * scale;
    final path = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect((Offset.zero & size).inflate(1))
      ..addRRect(RRect.fromRectAndRadius(page.deflate(0.5), Radius.circular(r)));
    canvas.drawPath(path, Paint()..color = color..isAntiAlias = true);
  }

  @override
  bool shouldRepaint(_Corners old) => old.scale != scale || old.radius != radius || old.color != color;
}

class _SoftCopy extends CustomPainter {
  const _SoftCopy(this.image, this.amount);

  final ui.Image image;
  final double amount;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Offset.zero & size,
      Paint()
        ..filterQuality = FilterQuality.medium
        ..color = Color.fromRGBO(0, 0, 0, amount.clamp(0.0, 1.0)),
    );
  }

  @override
  bool shouldRepaint(_SoftCopy old) => old.image != image || old.amount != amount;
}

class _Sidebar extends StatelessWidget {
  const _Sidebar();

  static const _main = [
    ('home', PhosphorIconsRegular.house, PhosphorIconsFill.house),
    ('progress', PhosphorIconsRegular.chartLineUp, PhosphorIconsFill.chartLineUp),
    ('exercises', PhosphorIconsRegular.barbell, PhosphorIconsFill.barbell),
    ('settings', PhosphorIconsRegular.userCircle, PhosphorIconsFill.userCircle),
  ];

  String _label(String id) => switch (id) {
        'home' => sentenceCase(t.home),
        'progress' => titleCase(t.progress),
        'exercises' => titleCase(t.exercises),
        'settings' => sentenceCase(t.profile),
        'routines' => titleCase(t.routines),
        'notes' => titleCase(t.journal),
        'tools' => titleCase(t.tools),
        'nutrition' => t.navFood,
        'recovery' => sentenceCase(t.recoveryTitle),
        'routes' => sentenceCase(t.routesBeta),
        _ => titleCase(t.settings),
      };

  void _go(String id) {
    switch (id) {
      case 'home':
        fit.goHome();
      case 'progress':
        fit.goProgress();
      case 'exercises':
        fit.goExercises();
      case 'settings':
        fit.goSettings();
      case 'routines':
        fit.goHome();
        fit.goRoutines();
      case 'notes':
        fit.goHome();
        fit.goNotes(all: true);
      case 'tools':
        fit.goHome();
        fit.goTools();
      case 'nutrition':
        fit.goHome();
        fit.goNutrition();
      case 'recovery':
        fit.goHome();
        fit.goRecovery();
      case 'routes':
        fit.goHome();
        fit.goRoutes();
      default:
        fit.goSettings();
        fit.goPreferences();
    }
  }

  String get _active {
    final r = fit.route;
    if (r.startsWith('preferences')) return 'preferences';
    if (r == 'routine-edit' || r == 'ai-plan') return 'routines';
    if (r == 'note-edit') return 'notes';
    if (r == 'tools-detail') return 'tools';
    if (r == 'exercise-detail') return 'exercises';
    if (const ['history', 'workout', 'measures', 'timeline', 'compare', 'health'].contains(r)) return 'progress';
    if (const ['awards', 'moments', 'passes', 'about', 'places'].contains(r)) return 'settings';
    return r;
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _panel(context));

  Widget _panel(BuildContext context) {
    final gc = context.gc;
    final active = _active;
    final live = fit.isSessionActive;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 20, 14, 16),
      decoration: BoxDecoration(
        color: gc.bgRaised.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 6),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/img/app_icon.png', width: 34, height: 34, filterQuality: FilterQuality.medium),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Text('StrideLift',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.4)),
            ),
          ]),
        ),
        const SizedBox(height: 24),
        _StartButton(live: live),
        const SizedBox(height: 22),
        for (final (id, icon, fill) in _main) ...[
          _SideItem(
            label: _label(id),
            icon: icon,
            iconFill: fill,
            selected: active == id,
            photo: id == 'settings' ? fit.profilePhoto : null,
            onTap: () => _go(id),
          ),
          const SizedBox(height: 4),
        ],
        const SizedBox(height: 18),
        for (final (id, icon, fill) in [
          ('routines', PhosphorIconsRegular.listChecks, PhosphorIconsFill.listChecks),
          ('notes', PhosphorIconsRegular.notebook, PhosphorIconsFill.notebook),
          ('tools', PhosphorIconsRegular.calculator, PhosphorIconsFill.calculator),
          if (fit.nutritionBeta) ('nutrition', PhosphorIconsRegular.forkKnife, PhosphorIconsFill.forkKnife),
          if (fit.recoveryOn) ('recovery', PhosphorIconsRegular.thermometerSimple, PhosphorIconsFill.thermometerSimple),
          if (fit.routesOn) ('routes', PhosphorIconsRegular.mapTrifold, PhosphorIconsFill.mapTrifold),
        ]) ...[
          _SideItem(
            label: _label(id),
            icon: icon,
            iconFill: fill,
            selected: active == id,
            small: true,
            onTap: () => _go(id),
          ),
          const SizedBox(height: 2),
        ],
        const Spacer(),
        _SideItem(
          label: _label('preferences'),
          icon: PhosphorIconsRegular.gearSix,
          iconFill: PhosphorIconsFill.gearSix,
          selected: active == 'preferences',
          small: true,
          onTap: () => _go('preferences'),
        ),
        const SizedBox(height: 10),
        const _ServerStatus(),
      ]),
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({required this.live});

  final bool live;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Pressable(
      onTap: () => live ? fit.stepBackIntoSession() : playWorkout(context),
      scale: 0.97,
      child: Semantics(
        button: true,
        child: Container(
          height: 48,
          decoration: BoxDecoration(color: gc.ember, borderRadius: BorderRadius.circular(100)),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(PhosphorIconsFill.play, size: 15, color: gc.onEmber),
            const SizedBox(width: 9),
            Flexible(
              child: FitText(live ? t.keepTraining : sentenceCase(t.startWorkout),
                  style: AppTheme.f(14.5, weight: FontWeight.w800, color: gc.onEmber)),
            ),
          ]),
        ),
      ),
    );
  }
}

class _SideItem extends StatefulWidget {
  const _SideItem({
    required this.label,
    required this.icon,
    required this.iconFill,
    required this.selected,
    required this.onTap,
    this.photo,
    this.small = false,
  });

  final String label;
  final IconData icon;
  final IconData iconFill;
  final bool selected;
  final bool small;
  final VoidCallback onTap;
  final Uint8List? photo;

  @override
  State<_SideItem> createState() => _SideItemState();
}

class _SideItemState extends State<_SideItem> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final on = widget.selected;
    final h = widget.small ? 40.0 : 46.0;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Semantics(
        button: true,
        selected: on,
        label: widget.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            height: h,
            padding: const EdgeInsetsDirectional.only(start: 14, end: 10),
            decoration: BoxDecoration(
              color: on ? gc.bgRaised2 : (_hover ? gc.bgRaised2.withValues(alpha: 0.5) : Colors.transparent),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(children: [
              if (widget.photo case final photo?)
                _TabPhoto(bytes: photo, on: on ? 1 : 0)
              else
                Icon(on ? widget.iconFill : widget.icon,
                  size: widget.small ? 17 : 19, color: on ? gc.text : gc.textSecondary),
              const SizedBox(width: 13),
              Expanded(
                child: Text(widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(widget.small ? 13.5 : 14.5,
                        weight: on ? FontWeight.w800 : FontWeight.w600, color: on ? gc.text : gc.textSecondary)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _ServerStatus extends StatelessWidget {
  const _ServerStatus();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: ServerLink.instance,
      builder: (context, _) {
        final link = ServerLink.instance;
        final ok = !link.available || link.online;
        final text = !link.available ? t.webServerLocal : (link.online ? t.webServerSaved : t.webServerOffline);
        return Padding(
          padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
          child: Row(children: [
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: ok ? gc.sage : gc.warn, shape: BoxShape.circle),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(text,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
            ),
          ]),
        );
      },
    );
  }
}

class _DesktopPage extends StatelessWidget {
  const _DesktopPage({required this.route, required this.child});

  final String route;
  final Widget child;

  static const _sheets = {'history', 'awards'};

  static const _flow = {'home', 'progress', 'settings', 'tools', 'nutrition', 'preferences', 'notes', 'routines', 'exercises', 'history', 'workout', 'awards', 'exercise-detail', 'recovery', 'routes'};

  @override
  Widget build(BuildContext context) {
    if (!DesktopScope.of(context)) return child;
    final max = _flow.contains(route) ? DesktopScope.flowWidth : DesktopScope.readingWidth;
    return LayoutBuilder(builder: (context, box) {
      final inset = _sheets.contains(route) ? 24.0 : 0.0;
      final width = (box.maxWidth - inset * 2) < max ? box.maxWidth - inset * 2 : max;
      final media = MediaQuery.of(context);
      return Center(
        child: SizedBox(
          width: width,
          height: box.maxHeight,
          child: MediaQuery(
            data: media.copyWith(size: Size(width, media.size.height)),
            child: child,
          ),
        ),
      );
    });
  }
}
