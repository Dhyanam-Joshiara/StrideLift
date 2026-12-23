part of 'fit_state.dart';

mixin MusclePartsState on FitCore {
  bool shareByMuscle = false;

  void setShareByMuscle(bool on) {
    if (shareByMuscle == on) return;
    shareByMuscle = on;
    _persist();
    notifyListeners();
  }

  Map<String, dynamic>? partsJson() {
    final out = {
      if (shareByMuscle) 'share': true,
    };
    return out.isEmpty ? null : out;
  }

  void loadParts(Object? raw) {
    final map = raw is Map ? raw : const {};
    shareByMuscle = map['share'] == true;
  }
}
