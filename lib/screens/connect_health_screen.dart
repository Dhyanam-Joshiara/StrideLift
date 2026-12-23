import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/device_apps.dart';
import '../services/health_metrics.dart';
import '../services/health_steps.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/ui_kit.dart';

Future<void> openConnectHealth(BuildContext context) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ConnectHealthScreen()));

String healthAppWhere(HealthApp app) => switch (app) {
      HealthApp.samsung => t.connectSamsungStep,
      HealthApp.fit => t.connectFitStep,
      HealthApp.moto => t.connectMotoStep,
      _ => t.connectOtherStep(app.title),
    };

String healthArrivalText(HealthArrival got) {
  if (got.empty) return t.connectNothing;
  final parts = [
    if (got.stepDays > 0) t.connectSteps(got.stepDays),
    if (got.workouts > 0) t.connectWorkouts(got.workouts),
    if (got.heartDays > 0) t.connectHeart(got.heartDays),
    if (got.sleepNights > 0) t.connectSleep(got.sleepNights),
    if (got.weighIns > 0) t.connectWeighIns(got.weighIns),
  ];
  return [t.connectArrived(parts.join(', ')), if (got.added > 0) t.connectAdded(got.added)].join(' ');
}

class ConnectHealthScreen extends StatefulWidget {
  const ConnectHealthScreen({super.key});

  @override
  State<ConnectHealthScreen> createState() => _ConnectHealthScreenState();
}

class _ConnectHealthScreenState extends State<ConnectHealthScreen> with WidgetsBindingObserver {
  HealthAccess? _access;
  Set<String> _granted = {};
  Set<String> _installed = {};
  String _maker = '';
  int _sdk = 0;
  HealthApp? _open;
  bool _picked = false;
  bool _checking = false;
  HealthArrival? _arrived;
  final _asking = <String>{};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    final phone = await phoneInfo();
    final access = await HealthSteps.access();
    final granted = await HealthMetrics.grantedKeys();
    final installed = await installedPackages([for (final a in HealthApp.values) a.package]);
    if (!mounted) return;
    setState(() {
      _maker = phone.maker;
      _sdk = phone.sdk;
      _access = access;
      _granted = granted;
      _installed = installed;
      if (!_picked) _open = healthAppsFor(phone.maker, installed).firstOrNull;
    });
  }

  Future<void> _check() async {
    if (_checking) return;
    HapticFeedback.selectionClick();
    setState(() {
      _checking = true;
      _arrived = null;
    });
    await fit.refreshSteps();
    final got = await fit.checkHealth();
    await _load();
    if (mounted) {
      setState(() {
        _checking = false;
        _arrived = got;
      });
    }
  }

  Future<void> _settings() async {
    if (await HealthSteps.openSettings() || !mounted) return;
    showNotchToast(context, t.connectNoSettings, icon: PhosphorIconsFill.warningCircle, accent: context.gc.warn);
  }

  Future<void> _switch(String key, bool on, Future<bool> Function(bool) set) async {
    if (!_asking.add(key)) return;
    HapticFeedback.selectionClick();
    setState(() {});
    final ok = await set(on);
    _asking.remove(key);
    await _load();
    if (!mounted) return;
    setState(() {});
    if (!ok && on) {
      showNotchToast(context, health(t.healthLinkDenied),
          icon: PhosphorIconsFill.warningCircle,
          accent: context.gc.warn,
          action: t.healthOpenSettings,
          onTap: _settings);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ready = _access != null && _access != HealthAccess.unsupported;
    final apps = healthAppsFor(_maker, _installed);
    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: ListenableBuilder(
          listenable: fit,
          builder: (context, _) => ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              ScreenHeader(title: t.connectHealthTitle, titleSize: 18, onBack: () => Navigator.of(context).pop()),
              const SizedBox(height: 14),
              Text(t.connectIntro,
                  style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
              const SizedBox(height: 16),
              if (_access != null) _status(gc, ready),
              if (ready) ...[
                _label(gc, t.connectApps),
                if (apps.isEmpty)
                  Text(t.connectNoApps,
                      style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                for (final app in apps) Padding(padding: const EdgeInsets.only(bottom: 10), child: _app(gc, app)),
                _label(gc, t.connectWhat),
                _switches(gc),
                const SizedBox(height: 16),
                PrimaryButton(label: _checking ? t.connectChecking : t.connectCheck, onTap: _checking ? null : _check),
                if (_arrived case final got?) ...[
                  const SizedBox(height: 12),
                  Semantics(
                    liveRegion: true,
                    child: Text(healthArrivalText(got),
                        textAlign: TextAlign.center,
                        style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text, height: 1.45)),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.fromLTRB(2, 22, 2, 10),
        child: Text(text.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  Widget _status(GymColors gc, bool ready) {
    final names = {
      if (_granted.contains('steps')) t.connectWhatSteps,
      if (_granted.contains('heartRate') || _granted.contains('workoutHr')) t.connectWhatHeart,
      if (_granted.contains('sleep')) t.connectWhatSleep,
      if (_granted.contains('weight')) t.connectWhatWeight,
      if (_granted.contains('workouts')) t.connectWhatImport,
      if (_granted.contains('writeWorkouts')) t.connectWhatSend,
    };
    final (title, body) = ready
        ? (t.connectReady, names.isEmpty ? t.connectNoneAllowed : t.connectAllowed(names.join(', ')))
        : _sdk > 0 && _sdk < 34
            ? (t.connectOldTitle, t.connectOldBody)
            : (t.connectMissingTitle, t.connectMissingBody);
    return SoftCard(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(ready ? PhosphorIconsFill.checkCircle : PhosphorIconsFill.warningCircle,
              size: 20, color: ready ? gc.sage : gc.warn),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 4),
              Text(body, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            ]),
          ),
        ]),
        if (ready) ...[
          const SizedBox(height: 12),
          GhostButton(label: t.connectSettings, icon: PhosphorIconsRegular.gear, onTap: _settings),
        ],
      ]),
    );
  }

  Widget _app(GymColors gc, HealthApp app) {
    final here = _installed.contains(app.package);
    final open = _open == app;
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
          button: true,
          expanded: open,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() {
              _picked = true;
              _open = open ? null : app;
            }),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(children: [
                Expanded(child: Text(app.title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text))),
                const SizedBox(width: 8),
                Text(here ? t.connectInstalled : t.connectNotInstalled,
                    style: AppTheme.f(12, weight: FontWeight.w600, color: here ? gc.sage : gc.textTertiary)),
                const SizedBox(width: 8),
                Icon(open ? PhosphorIconsRegular.caretUp : PhosphorIconsRegular.caretDown,
                    size: 16, color: gc.textTertiary),
              ]),
            ),
          ),
        ),
        if (open) ...[
          for (final (i, line)
              in [t.connectOpenStep(app.title), healthAppWhere(app), t.connectAllowStep].indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                    width: 22,
                    child: Text('${i + 1}.', style: AppTheme.f(13, weight: FontWeight.w800, color: gc.accent))),
                Expanded(
                    child: Text(line, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.text, height: 1.4))),
              ]),
            ),
          if (app == HealthApp.samsung)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(t.connectSamsungNote,
                  style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            ),
          if (here)
            Padding(
              padding: const EdgeInsets.only(top: 4, bottom: 10),
              child: GhostButton(
                  label: t.connectOpen(app.title),
                  icon: PhosphorIconsRegular.arrowSquareOut,
                  onTap: () => openPackage(app.package)),
            )
          else
            const SizedBox(height: 6),
        ],
      ]),
    );
  }

  Widget _switches(GymColors gc) {
    Widget row(String key, IconData icon, String title, String hint, bool on, Future<bool> Function(bool) set) =>
        Semantics(
          toggled: on,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _switch(key, !on, set),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 11),
              child: Row(children: [
                Icon(icon, size: 19, color: on ? gc.accent : gc.textSecondary),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                    const SizedBox(height: 2),
                    Text(hint, style: AppTheme.f(11.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ]),
                ),
                const SizedBox(width: 10),
                TinySwitch(on: _asking.contains(key) ? !on : on),
              ]),
            ),
          ),
        );
    return SoftCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(children: [
        row('steps', PhosphorIconsRegular.footprints, t.connectWhatSteps, t.connectStepsHint, fit.stepsOn,
            fit.setStepsOn),
        row('heart', PhosphorIconsRegular.heartbeat, t.connectWhatHeart, t.connectHeartHint,
            fit.hcHeart || fit.healthShown.contains(HealthMetric.heartRate), (on) async {
          final shown = await fit.setHealthMetric(HealthMetric.heartRate, on);
          final workout = await fit.setHcHeart(on);
          return shown && workout;
        }),
        row('sleep', PhosphorIconsRegular.moon, t.connectWhatSleep, t.connectSleepHint,
            fit.healthShown.contains(HealthMetric.sleep), (on) => fit.setHealthMetric(HealthMetric.sleep, on)),
        row('weight', PhosphorIconsRegular.scales, t.connectWhatWeight, t.connectWeightHint, fit.hcWeights,
            fit.setHcWeights),
        row('import', PhosphorIconsRegular.watch, t.connectWhatImport, t.connectImportHint, fit.hcWorkouts,
            fit.setHcWorkouts),
        row('send', PhosphorIconsRegular.barbell, t.connectWhatSend, t.connectSendHint, fit.hcWrite, fit.setHcWrite),
      ]),
    );
  }
}
