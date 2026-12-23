import 'dart:async';

import 'package:flutter/material.dart';

import '../catalog/tips.dart';
import '../models/nutrition.dart' show Tracker;
import '../services/app_updater.dart';
import '../services/guide.dart';
import '../services/progress_reports.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import 'glass.dart';
import 'progress_report_view.dart';
import 'tip_cards.dart';
import 'tour_layer.dart';
import 'tour_target.dart';
import 'update_sheet.dart';

class GuideHost extends StatefulWidget {
  const GuideHost({super.key, this.held = false});

  final bool held;

  static const settle = Duration(milliseconds: 1200);
  static const retry = Duration(milliseconds: 1500);
  static const between = Duration(seconds: 2);
  static Duration away = const Duration(minutes: 1);

  @override
  State<GuideHost> createState() => _GuideHostState();
}

class _GuideHostState extends State<GuideHost> with WidgetsBindingObserver {
  final _guide = Guide.instance;
  final _updater = AppUpdater.instance;
  final _reports = ProgressReports.instance;
  Timer? _wait;
  Timer? _rest;
  DateTime? _left;
  bool _armed = true;
  bool _popArmed = true;
  List<Tip> _steps = const [];
  String? _section;
  bool _offerAll = false;
  Route<void>? _over;
  String? _was;

  bool get _touring => _section != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    fit.addListener(_changed);
    _guide.addListener(_changed);
    _updater.addListener(_changed);
    _reports.addListener(_changed);
    RunTracker.instance.addListener(_changed);
    glassShown.addListener(_later);
    glassOpen.addListener(_later);
    _changed();
  }

  @override
  void dispose() {
    _wait?.cancel();
    _rest?.cancel();
    if (_touring) _guide.closeTour = null;
    WidgetsBinding.instance.removeObserver(this);
    fit.removeListener(_changed);
    _guide.removeListener(_changed);
    _updater.removeListener(_changed);
    _reports.removeListener(_changed);
    RunTracker.instance.removeListener(_changed);
    glassShown.removeListener(_later);
    glassOpen.removeListener(_later);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) _left ??= DateTime.now();
    if (state != AppLifecycleState.resumed) return;
    final left = _left;
    _left = null;
    if (left != null && DateTime.now().difference(left) >= GuideHost.away) _armed = _popArmed = true;
    _changed();
  }

  void _later() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _changed();
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  BuildContext? get _addSheet {
    final target = TourTarget.find('add-day');
    if (target == null || !target.mounted || !(ModalRoute.of(target)?.isCurrent ?? false)) return null;
    return target;
  }

  String? get _place {
    if (glassOpen.value > 0) return _addSheet == null ? null : 'add';
    return sectionOfRoute(fit.route);
  }

  bool get _busy =>
      !fit.onboarded ||
      (fit.session != null && !fit.session!.complete) ||
      fit.recoveryLive != null ||
      RunTracker.instance.active;

  bool get _popDue => _popArmed && _updater.popDue;

  bool get _popHere => _popDue && (fit.route == 'home' || fit.showNav);

  bool _tourHere(String? place) => place != null && _guide.due(place);

  bool _reportHere(String? place) => place == 'home' && _reports.due != null;

  bool get _pending {
    final place = _place;
    return _tourHere(place) ||
        (place != 'add' && _popHere) ||
        (place == 'home' && _armed && _guide.newsDue) ||
        _reportHere(place);
  }

  bool get _blocked {
    final life = WidgetsBinding.instance.lifecycleState;
    final sheet = _place == 'add';
    return _busy ||
        widget.held ||
        _rest != null ||
        (life != null && life != AppLifecycleState.resumed) ||
        (fit.partyDue && !_tourHere(_place) && !_reportHere(_place)) ||
        (!sheet && (glassOpen.value > 0 || sheetRecede.value > 0.01 || !(ModalRoute.of(context)?.isCurrent ?? true))) ||
        View.of(context).viewInsets.bottom > 0;
  }

  void _changed() {
    if (!mounted) return;
    _guide.sync();
    if (_touring) {
      final here = _section == 'add' ? TourTarget.find('add-day') != null : sectionOfRoute(fit.route) == _section;
      if (_busy || !here) {
        _end();
      } else if (_over == null) {
        setState(() {});
      }
      return;
    }
    final place = _place;
    if (place != _was) {
      _was = place;
      _wait?.cancel();
      _wait = null;
    }
    if (_wait == null && _pending) _wait = Timer(GuideHost.settle, _try);
  }

  void _try() {
    _wait = null;
    if (!mounted || _touring || !_pending) return;
    if (_blocked) {
      _wait = Timer(GuideHost.retry, _try);
      return;
    }
    final place = _place;
    if (place == 'home' && _guide.active && _guide.tourDue) {
      _popArmed = false;
      _startTour('home');
    } else if (place != 'add' && _popHere) {
      _popArmed = _armed = false;
      showUpdateSheet(context, updater: _updater);
    } else if (_tourHere(place)) {
      _startTour(place!);
    } else if (place == 'home' && _armed && _guide.newsDue) {
      final news = _guide.news;
      _armed = false;
      _guide.markNews();
      unawaited(showNewsSheet(context, news).then((_) => _changed()));
    } else if (_reportHere(place)) {
      final period = _reports.take();
      if (period != null) unawaited(openProgressReport(context, period).then((_) => _changed()));
    }
  }

  bool _present(String id) => switch (id) {
        'food-water' => fit.trackerOn(Tracker.water),
        'progress-records' => fit.personalRecords.isNotEmpty,
        'progress-reports' => _reports.periods().isNotEmpty,
        'profile-medals' => fit.gamification,
        _ => true,
      };

  void _startTour(String section) {
    final steps = [
      for (final tip in kTips)
        if (tip.kind == TipKind.tour && tip.tour == section && _present(tip.id)) tip,
    ];
    if (section == 'home') {
      steps.removeWhere((x) => TourTarget.find(x.id) == null);
      _armed = false;
    }
    if (!steps.any((x) => TourTarget.find(x.id) != null)) {
      _wait = Timer(GuideHost.retry, _try);
      return;
    }
    _offerAll = _guide.firstTour(section);
    setState(() {
      _steps = steps;
      _section = section;
    });
    _guide.closeTour = () => _end(done: true);
    if (section == 'add') _cover();
  }

  void _cover() {
    final target = _addSheet;
    if (target == null) return _end();
    final route = PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: Duration.zero,
      reverseTransitionDuration: Duration.zero,
      pageBuilder: (_, _, _) => _layer(),
    );
    _over = route;
    unawaited(Navigator.of(target).push(route).then((_) {
      if (mounted && _over == route) {
        _over = null;
        _end(done: true);
      }
    }));
  }

  void _end({bool done = false, bool all = false}) {
    final section = _section;
    if (section == null) return;
    final over = _over;
    _over = null;
    _guide.closeTour = null;
    setState(() {
      _steps = const [];
      _section = null;
    });
    if (over != null && over.isActive) over.navigator?.removeRoute(over);
    _rest?.cancel();
    _rest = Timer(GuideHost.between, () => _rest = null);
    if (all) {
      _guide.skipAllTours();
    } else if (done) {
      _guide.finishTour(section);
    } else {
      _later();
    }
  }

  Widget _layer() => TourLayer(
        key: ValueKey(_section),
        steps: _steps,
        onDone: () => _end(done: true),
        onSkipAll: _offerAll ? () => _end(done: true, all: true) : null,
      );

  @override
  Widget build(BuildContext context) =>
      !_touring || _section == 'add' ? const SizedBox.shrink() : _layer();
}
