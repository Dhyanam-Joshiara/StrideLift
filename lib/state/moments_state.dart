part of 'fit_state.dart';

class Moment {
  const Moment(this.date, this.file, {this.note = '', this.run = false});

  final DateTime date;
  final String file;
  final String note;
  final bool run;

  Moment copy({DateTime? date, String? file, String? note}) =>
      Moment(date ?? this.date, file ?? this.file, note: note ?? this.note, run: run);

  Map<String, dynamic> toJson() =>
      {'d': date.toIso8601String(), 'f': file, if (note.isNotEmpty) 'n': note, if (run) 'r': true};

  factory Moment.fromJson(Map<String, dynamic> j) => Moment(
        DateTime.tryParse((j['d'] as String?) ?? '') ?? DateTime.now(),
        (j['f'] as String?) ?? '',
        note: (j['n'] as String?) ?? '',
        run: j['r'] == true,
      );
}

mixin MomentsState on FitCore {
  final List<Moment> moments = [];
  final Set<String> momentPicks = {};

  List<Moment> get momentsNewest {
    final out = [...moments]..sort((a, b) => b.date.compareTo(a.date));
    return out;
  }

  int get momentCount => moments.length;

  Future<bool> addMoment(String srcPath, {String note = '', DateTime? date}) async {
    final saved = await MediaStore.importFor('moment', srcPath);
    if (saved == null) return false;
    moments.add(Moment(date ?? DateTime.now(), saved, note: note));
    _persist();
    notifyListeners();
    return true;
  }

  static const _runIds = {'outdoor-run', 'running', 'outdoor-walk', 'outdoor-hike', 'outdoor-cycling'};

  Set<String> runPhotoFiles() {
    final runs = {
      for (final s in sessions)
        if (s.route != null || s.exercises.any((e) => _runIds.contains(e.id))) s.date.microsecondsSinceEpoch,
    };
    return {for (final m in moments) if (m.run || runs.contains(m.date.microsecondsSinceEpoch)) m.file};
  }

  void addRunMoments(List<Moment> list) {
    final have = {for (final m in moments) m.file};
    moments.addAll(list.where((m) => !have.contains(m.file)));
    persistNow();
    notifyListeners();
  }

  List<Moment> momentsOf(LoggedSession s) => [for (final m in moments) if (m.date.isAtSameMomentAs(s.date)) m];

  void _moveMoments(DateTime from, DateTime to) {
    if (from.isAtSameMomentAs(to)) return;
    for (var i = 0; i < moments.length; i++) {
      final m = moments[i];
      if (m.date.isAtSameMomentAs(from)) moments[i] = m.copy(date: to);
    }
  }

  String noteOf(String file) {
    for (final m in moments) {
      if (m.file == file) return m.note;
    }
    return '';
  }

  void setMomentNote(String file, String note) {
    final i = moments.indexWhere((m) => m.file == file);
    if (i < 0) return;
    final clean = note.trim();
    if (moments[i].note == clean) return;
    moments[i] = moments[i].copy(note: clean);
    _persist();
    notifyListeners();
  }

  void deleteMoment(Moment moment) {
    moments.removeWhere((m) => m.file == moment.file);
    MediaStore.delete(moment.file);
    _persist();
    notifyListeners();
  }

  void deleteMoments(Iterable<String> files) {
    final gone = files.toSet();
    moments.removeWhere((m) => gone.contains(m.file));
    gone.forEach(MediaStore.delete);
    momentPicks.removeAll(gone);
    _persist();
    notifyListeners();
  }

  void toggleMomentPick(String file) {
    if (!momentPicks.remove(file)) momentPicks.add(file);
    notifyListeners();
  }

  void clearMomentPicks() {
    if (momentPicks.isEmpty) return;
    momentPicks.clear();
    notifyListeners();
  }

  void goMoments() {
    momentPicks.clear();
    pushRoute('moments');
  }

  void backFromMoments() {
    if (momentPicks.isNotEmpty) return clearMomentPicks();
    popRoute(fallback: 'settings');
  }
}
