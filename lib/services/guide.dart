import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../brand.dart';
import '../catalog/tips.dart';
import '../state/fit_state.dart';
import 'app_updater.dart';
import 'local_store.dart';

class Guide extends ChangeNotifier {
  Guide({this.current = kAppVersion});

  static Guide instance = Guide();

  static const _note = 'guide';
  static const beforeTips = '1.4.0';

  final String current;

  bool active = false;
  bool tourDue = false;
  final Set<String> toured = {};
  String? asked;
  String? seen;
  final Set<String> closed = {};
  VoidCallback? closeTour;

  void init() {
    active = true;
    _load();
    if (seen == null && fit.onboarded) {
      seen = beforeTips;
      _knowsPages();
      _save();
    }
  }

  void _load() {
    try {
      final j = jsonDecode(Store.instance.note(_note) ?? '{}') as Map<String, dynamic>;
      seen = j['seen'] as String?;
      tourDue = j['tour'] as bool? ?? false;
      closed
        ..clear()
        ..addAll(((j['closed'] as List?) ?? const []).whereType<String>());
      toured
        ..clear()
        ..addAll(((j['toured'] as List?) ?? const []).whereType<String>());
    } catch (_) {}
  }

  void _save() => Store.instance.setNote(
      _note,
      jsonEncode({
        if (seen != null) 'seen': seen,
        if (tourDue) 'tour': true,
        if (closed.isNotEmpty) 'closed': closed.toList(),
        if (toured.isNotEmpty) 'toured': toured.toList(),
      }));

  void welcome() {
    seen = current;
    tourDue = true;
    closed.clear();
    toured.clear();
    _save();
  }

  void sync() {
    if (!active || seen != null || !fit.onboarded) return;
    seen = current;
    _knowsPages();
    _save();
  }

  void _knowsPages() {
    if (fit.sessions.isEmpty) return;
    closed.addAll([for (final tip in kTips) if (tip.kind == TipKind.page) tip.id]);
  }

  void reset() {
    seen = null;
    tourDue = false;
    closed.clear();
    toured.clear();
    asked = null;
    Store.instance.setNote(_note, '');
    notifyListeners();
  }

  List<Tip> get news {
    final from = seen;
    if (from == null) return const [];
    final found = [
      for (final tip in kTips)
        if (tip.kind != TipKind.tour && isNewer(tip.since, from) && !isNewer(tip.since, current)) tip,
    ];
    found.sort((a, b) => isNewer(a.since, b.since) ? -1 : (isNewer(b.since, a.since) ? 1 : 0));
    return found.take(5).toList();
  }

  bool get newsDue => active && news.isNotEmpty;

  void markNews() {
    seen = current;
    _save();
  }

  bool due(String section) =>
      active && (asked == section || (section == 'home' ? tourDue : !toured.contains(section)));

  bool dueOnRoute(String route) {
    final section = sectionOfRoute(route);
    return section != null && due(section);
  }

  bool firstTour(String section) => asked != section && toured.isEmpty;

  void replay(String section) {
    if (section == 'home') {
      tourDue = true;
      _save();
    } else {
      asked = section;
    }
    notifyListeners();
  }

  void finishTour([String section = 'home']) {
    if (section == 'home') tourDue = false;
    if (asked == section) asked = null;
    toured.add(section);
    _closePageHint(section);
    _save();
    notifyListeners();
  }

  void skipAllTours() {
    tourDue = false;
    asked = null;
    toured.addAll(kTourSections);
    kTourSections.forEach(_closePageHint);
    _save();
    notifyListeners();
  }

  void _closePageHint(String section) => closed.addAll([
        for (final tip in kTips)
          if (tip.kind == TipKind.page && sectionOfRoute(tip.route!) == section) tip.id,
      ]);

  Tip? shownHint(String route) => dueOnRoute(route) ? null : hintFor(route);

  Tip? hintFor(String route) {
    if (!active || route == 'routines' && fit.routines.isNotEmpty) return null;
    for (final tip in kTips) {
      if (tip.kind == TipKind.page && tip.route == route) return closed.contains(tip.id) ? null : tip;
    }
    return null;
  }

  static const _card = 'guides-card';
  static const _newFor = 14;

  bool get guidesDue {
    final since = fit.profile.since;
    return active &&
        fit.onboarded &&
        !closed.contains(_card) &&
        !due('home') &&
        since != null &&
        daysBetween(dayOf(since), todayDate()) < _newFor;
  }

  void closeGuides() {
    closed.add(_card);
    _save();
    notifyListeners();
  }

  void closeHint(Tip tip) {
    closed.add(tip.id);
    _save();
    notifyListeners();
  }

  bool handleBack() {
    final close = closeTour;
    if (close == null) return false;
    close();
    return true;
  }
}
