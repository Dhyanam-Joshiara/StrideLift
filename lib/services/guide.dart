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
    } catch (_) {}
  }

  void _save() => Store.instance.setNote(
      _note,
      jsonEncode({
        if (seen != null) 'seen': seen,
        if (tourDue) 'tour': true,
        if (closed.isNotEmpty) 'closed': closed.toList(),
      }));

  void welcome() {
    seen = current;
    tourDue = true;
    closed.clear();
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

  void restartTour() {
    tourDue = true;
    _save();
    notifyListeners();
  }

  void finishTour() {
    tourDue = false;
    _save();
    notifyListeners();
  }

  Tip? hintFor(String route) {
    if (!active) return null;
    for (final tip in kTips) {
      if (tip.kind == TipKind.page && tip.route == route) return closed.contains(tip.id) ? null : tip;
    }
    return null;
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
