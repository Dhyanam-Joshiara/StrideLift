part of 'fit_state.dart';

mixin MotivationState on FitCore {
  static const nudgePaces = ['daily', 'two', 'twice', 'weekly'];
  static const nudgeFirstMin = 8 * 60;
  static const nudgeLastMin = 21 * 60;

  bool nudgesOn = false;
  String nudgeEvery = 'daily';
  int? nudgeMin;
  final Set<NudgeTopic> nudgeTopics = {...NudgeTopic.values};
  bool dayLineOn = true;
  bool nudgeAsked = false;

  Map<String, dynamic> motivationJson() => {
        'on': nudgesOn,
        'every': nudgeEvery,
        if (nudgeMin != null) 'at': nudgeMin,
        'topics': [for (final x in nudgeTopics) x.name],
        'line': dayLineOn,
        'asked': nudgeAsked,
      };

  void loadMotivation(Object? raw) {
    final j = raw is Map ? raw : const {};
    nudgesOn = j['on'] == true;
    nudgeEvery = nudgePaces.contains(j['every']) ? j['every'] as String : 'daily';
    final at = j['at'];
    nudgeMin = at is num ? at.toInt().clamp(nudgeFirstMin, nudgeLastMin) : null;
    final topics = j['topics'];
    nudgeTopics
      ..clear()
      ..addAll([for (final x in NudgeTopic.values) if (topics is! List || topics.contains(x.name)) x]);
    if (nudgeTopics.isEmpty) nudgeTopics.addAll(NudgeTopic.values);
    dayLineOn = j['line'] != false;
    nudgeAsked = j['asked'] == true;
  }

  void _motivationChanged() {
    _persist();
    notifyListeners();
    Motivation.instance.sync();
  }

  void setNudges(bool on) {
    nudgesOn = on;
    nudgeAsked = true;
    _motivationChanged();
  }

  void setNudgeEvery(String every) {
    if (!nudgePaces.contains(every)) return;
    nudgeEvery = every;
    _motivationChanged();
  }

  void setNudgeTime(int? minuteOfDay) {
    nudgeMin = minuteOfDay?.clamp(nudgeFirstMin, nudgeLastMin);
    _motivationChanged();
  }

  void toggleNudgeTopic(NudgeTopic topic) {
    if (nudgeTopics.contains(topic)) {
      if (nudgeTopics.length == 1) return;
      nudgeTopics.remove(topic);
    } else {
      nudgeTopics.add(topic);
    }
    _motivationChanged();
  }

  void toggleDayLine() {
    dayLineOn = !dayLineOn;
    _motivationChanged();
  }

  void declineNudges() {
    nudgeAsked = true;
    _motivationChanged();
  }
}
