part of 'fit_state.dart';

enum LifeOutcome { sleep, mood }

mixin LifestyleState on FitCore, WellnessState {
  final Map<LifeKind, Map<String, LifeNote>> _life = {};
  final Set<LifeKind> _lifeKinds = {};
  final Map<LifeKind, LifeAim> _lifeAims = {};
  bool _lifeHome = true;
  bool _lifeCounts = true;

  bool get knownUnderAge => !lacks('age') && profile.age < kLifeAge;

  bool get lifeNeedsAge => lacks('age');

  bool get lifeAllowed => !lifeNeedsAge && !knownUnderAge;

  bool get lifeOn => lifeAllowed && _lifeKinds.isNotEmpty;

  bool get lifeOnHome => lifeOn && _lifeHome;

  bool get hasLifeData => _lifeKinds.isNotEmpty || _lifeAims.isNotEmpty || _life.values.any((m) => m.isNotEmpty);

  List<LifeKind> get lifeKinds => lifeAllowed ? [for (final k in LifeKind.values) if (_lifeKinds.contains(k)) k] : const [];

  LifeAim? lifeAim(LifeKind kind) => _lifeAims[kind];

  void goLifestyle() {
    if (knownUnderAge) return;
    pushRoute('lifestyle');
  }

  void _lifeChanged() {
    _persist();
    notifyListeners();
  }

  void setLifeKind(LifeKind kind, bool on) {
    if (!lifeAllowed) return;
    on ? _lifeKinds.add(kind) : _lifeKinds.remove(kind);
    _lifeChanged();
  }

  void setLifeOnHome(bool on) {
    _lifeHome = on;
    _lifeChanged();
  }

  bool get lifeCounts => _lifeCounts;

  void setLifeCounts(bool on) {
    _lifeCounts = on;
    _lifeChanged();
  }

  LifeLoad get lifeLoad => !_lifeCounts || lifeKinds.isEmpty ? kNoLifeLoad : _remember('lifeLoad', _lifeLoad, todayDate());

  LifeLoad _lifeLoad() {
    final today = todayDate();
    return lifeSum([
      for (final k in lifeKinds)
        [
          for (final back in const [0, 1])
            lifeDayLoad(k, lifeNote(k, shiftDays(today, -back)),
                today: back == 0, ownWorse: k == LifeKind.masturbation && back == 1 && _ownWorse(k)),
        ].reduce((a, b) => b.off > a.off ? b : a),
    ]);
  }

  bool _ownWorse(LifeKind k) => LifeOutcome.values.any((o) => lifeCompare(k, o)?.gap == LifeGap.less);

  void setLifeAim(LifeKind kind, LifeAim? aim) {
    if (!kind.hasAim) return;
    aim == null ? _lifeAims.remove(kind) : _lifeAims[kind] = aim;
    _lifeChanged();
  }

  bool lifeFromSleep(LifeKind kind, DateTime day) =>
      kind == LifeKind.alcohol &&
      _life[kind]?[HealthMetrics.dayKey(day)] == null &&
      (sleepOn(shiftDays(day, 1))?.tags.contains('alcohol') ?? false);

  LifeNote? lifeNote(LifeKind kind, DateTime day) =>
      _life[kind]?[HealthMetrics.dayKey(day)] ?? (lifeFromSleep(kind, day) ? const LifeNote.yes() : null);

  void setLifeNote(LifeKind kind, DateTime day, LifeNote? note) {
    if (!lifeAllowed || dayOf(day).isAfter(todayDate())) return;
    final key = HealthMetrics.dayKey(day);
    note == null ? _life[kind]?.remove(key) : (_life[kind] ??= {})[key] = note;
    if (kind == LifeKind.alcohol && !(note?.yes ?? false)) _forgetSleepAlcohol(shiftDays(dayOf(day), 1));
    _lifeChanged();
  }

  void _forgetSleepAlcohol(DateTime night) {
    final at = sleepLog.lastIndexWhere((e) => e.day == night && e.tags.contains('alcohol'));
    if (at < 0) return;
    final e = sleepLog[at];
    sleepLog[at] = SleepEntry(
        id: e.id, bed: e.bed, wake: e.wake, quality: e.quality, note: e.note, tags: [for (final x in e.tags) if (x != 'alcohol') x]);
  }

  bool drankBefore(DateTime night) =>
      lifeKinds.contains(LifeKind.alcohol) && (lifeNote(LifeKind.alcohol, shiftDays(night, -1))?.yes ?? false);

  bool lifeAnswered(DateTime day) => lifeKinds.every((k) => lifeNote(k, day) != null);

  LifeWeek lifeWeekOf(LifeKind kind) {
    final today = todayDate();
    final back = (today.weekday - weekStartDay + 7) % 7;
    return lifeWeek([for (var i = back; i >= 0; i--) lifeNote(kind, shiftDays(today, -i))]);
  }

  LifeCompare? lifeCompare(LifeKind kind, LifeOutcome outcome) {
    final today = todayDate();
    final on = <double>[];
    final off = <double>[];
    for (var i = 1; i <= kLifeBackDays; i++) {
      final day = shiftDays(today, -i);
      final note = lifeNote(kind, day);
      if (note == null) continue;
      final next = shiftDays(day, 1);
      final double? v;
      if (outcome == LifeOutcome.sleep) {
        final h = sleepHoursOn(next);
        v = h == null || h < 1 || h > 16 ? null : h * 60;
      } else {
        v = moodOn(next)?.value.toDouble();
      }
      if (v != null) (note.yes ? on : off).add(v);
    }
    return compareLife(on, off, smallest: outcome == LifeOutcome.sleep ? kSleepGapMin : kMoodGap);
  }

  bool lifeHelpDue(LifeKind kind) {
    if (kind == LifeKind.masturbation) return false;
    if (kind != LifeKind.alcohol) return lifeAim(kind) != null;
    final today = todayDate();
    return oftenMuch([for (var i = 0; i < 14; i++) lifeNote(kind, shiftDays(today, -i))]);
  }

  void forgetLifestyle() {
    loadLifestyle(null);
    _lifeChanged();
  }

  void loadLifestyle(Object? raw) {
    final j = raw is Map ? raw : const {};
    Map map(String key) => j[key] is Map ? j[key] as Map : const {};
    _life.clear();
    for (final e in map('log').entries) {
      final kind = LifeKind.byName(e.key);
      if (kind == null || e.value is! Map) continue;
      _life[kind] = {
        for (final d in (e.value as Map).entries)
          if (_lifeDay.hasMatch('${d.key}')) '${d.key}': ?LifeNote.fromJson(d.value, kind.cap),
      };
    }
    _lifeKinds
      ..clear()
      ..addAll([for (final k in j['on'] is List ? j['on'] as List : const []) ?LifeKind.byName(k)]);
    _lifeAims.clear();
    for (final e in map('aims').entries) {
      final kind = LifeKind.byName(e.key);
      final aim = LifeAim.fromJson(e.value);
      if (kind != null && kind.hasAim && aim != null) _lifeAims[kind] = aim;
    }
    _lifeHome = j['home'] != false;
    _lifeCounts = j['score'] != false;
  }

  static final _lifeDay = RegExp(r'^\d{4}-\d{2}-\d{2}$');

  Map<String, dynamic>? lifestyleJson() => !hasLifeData
      ? null
      : {
          if (_lifeKinds.isNotEmpty) 'on': [for (final k in LifeKind.values) if (_lifeKinds.contains(k)) k.name],
          if (_life.values.any((m) => m.isNotEmpty))
            'log': {
              for (final e in _life.entries)
                if (e.value.isNotEmpty) e.key.name: {for (final d in e.value.entries) d.key: d.value.toJson()},
            },
          if (_lifeAims.isNotEmpty) 'aims': {for (final e in _lifeAims.entries) e.key.name: e.value.toJson()},
          if (!_lifeHome) 'home': false,
          if (!_lifeCounts) 'score': false,
        };
}
