import 'package:flutter/foundation.dart';

import '../../l10n/l10n.dart';
import '../../models/live_session.dart';
import '../../models/workout.dart';
import '../../state/fit_state.dart';
import '../weight_hint.dart' show hintWeight;

int setNo(SessionExercise ex, int j) => ex.sets.take(j + 1).where((s) => s.counts).length;

String setName(SessionExercise ex, int j) => ex.sets[j].counts ? t.setNumber(setNo(ex, j)) : t.lwWarm;

String noteLine(int no, String note) => no == 0 ? '${t.lwWarm} · $note' : t.setNoteLine(no, note);

String setNoteText(LoggedExercise e, int i) => noteLine(e.sets[i].counts ? e.setNo(i) : 0, e.sets[i].note);

String foldedSets(SessionExercise ex, int n) {
  final work = setNo(ex, n - 1);
  return work == 0
      ? t.lwWarmDone
      : work == n
          ? t.lwSetsDone(work)
          : t.lwWarmAndSets(work);
}

String setWords(String id, LoggedSet s, {bool short = false}) {
  final weight = s.weight > 0 ? hintWeight(id, s.weight) : null;
  final km = s.km ?? 0;
  final sec = s.sec;
  if (km > 0) {
    final far = fit.distanceLabelFor(id, km);
    return sec == null || sec <= 0 ? far : t.lwIn(far, durationLabel(sec));
  }
  final what = sec != null && s.reps <= 0
      ? durationLabel(sec)
      : s.sided
          ? t.lwSides(s.left!, s.right!)
          : short && weight != null
              ? '${s.reps}'
              : t.lwReps(s.reps);
  if (weight == null) return what;
  return short ? '$what × $weight' : t.lwWith(what, weight);
}

String lighterInSet(SessionExercise ex, int j) =>
    fit.isAssisted(ex.id) ? t.moreHelpInSet(setNo(ex, j)) : t.wentLighterInSet(setNo(ex, j));

String lighterAsk(int exIdx, int j) {
  final e = fit.session!.exercises[exIdx];
  final n = setNo(e, j);
  final ask = fit.isAssisted(e.id) ? t.helpAsk(n) : (e.sets[j].parts.isEmpty ? t.lighterAsk(n) : t.lighterAskAgain(n));
  return exIdx == fit.session!.currentIndex ? ask : '${t.catalogName(e.id, e.name)}: $ask';
}

class LanePick extends ChangeNotifier {
  LanePick._();

  static final instance = LanePick._();

  SessionSet? _next;
  SessionSet? _open;
  bool _touched = false;
  final _spread = <SessionExercise>{};
  final _shut = <SessionExercise>{};
  Object? _of;

  void _fresh() {
    if (identical(_of, fit.session)) return;
    _of = fit.session;
    _next = null;
    _open = null;
    _touched = false;
    _spread.clear();
    _shut.clear();
  }

  int pending(SessionExercise ex) {
    _fresh();
    final at = _next == null ? -1 : ex.sets.indexWhere((s) => identical(s, _next) && !s.done);
    return at >= 0 ? at : ex.sets.indexWhere((s) => !s.done);
  }

  bool isOpen(int exIdx, int j) {
    _fresh();
    final s = fit.session;
    if (s == null) return false;
    final ex = s.exercises[exIdx];
    if (_open != null && ex.sets.any((x) => identical(x, _open))) return identical(ex.sets[j], _open);
    if (!s.manual || j > 0 || _shut.contains(ex)) return false;
    return fit.listLayout ? exIdx == 0 && !_touched : exIdx == s.currentIndex;
  }

  bool spread(SessionExercise ex) {
    _fresh();
    return _spread.contains(ex);
  }

  void unfold(SessionExercise ex) {
    _fresh();
    _spread.add(ex);
    notifyListeners();
  }

  void pick(SessionSet st) {
    _fresh();
    _next = st;
    _open = null;
    _touched = true;
    notifyListeners();
  }

  void open(SessionSet st) {
    _fresh();
    _open = st;
    _touched = true;
    notifyListeners();
  }

  void close(SessionExercise ex) {
    _fresh();
    _shut.add(ex);
    _open = null;
    _touched = true;
    notifyListeners();
  }
}
