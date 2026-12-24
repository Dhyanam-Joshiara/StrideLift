part of 'fit_state.dart';

const kAutoPauseDefaults = {'run': true, 'walk': false, 'hike': false, 'ride': true};

mixin AutoPauseState on FitCore {
  final Map<String, bool> _autoPause = {};
  bool autoPauseHintSeen = false;

  bool autoPauses(String activity) => _autoPause[activity] ?? kAutoPauseDefaults[activity] ?? false;

  void setAutoPause(String activity, bool on) {
    if (!kAutoPauseDefaults.containsKey(activity) || autoPauses(activity) == on) return;
    _autoPause[activity] = on;
    _persist();
    notifyListeners();
  }

  void seeAutoPauseHint() {
    if (autoPauseHintSeen) return;
    autoPauseHintSeen = true;
    _persist();
    notifyListeners();
  }

  void _loadAutoPause(Map<String, dynamic> data) {
    _autoPause.clear();
    final raw = data['autoPause'];
    if (raw is Map) {
      for (final a in kAutoPauseDefaults.keys) {
        if (raw[a] case final bool on) _autoPause[a] = on;
      }
    }
    autoPauseHintSeen = data['autoPauseHint'] == true;
  }

  Map<String, dynamic> _autoPauseJson() => {
        if (_autoPause.isNotEmpty) 'autoPause': Map.of(_autoPause),
        if (autoPauseHintSeen) 'autoPauseHint': true,
      };
}
