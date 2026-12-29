part of 'fit_state.dart';

const kMachineGear = {'Cable', 'Machine'};

mixin MachineState on FitCore, LibraryState {
  int _machineSeq = 0;

  String get activePlaceId;

  Machine? machineById(String? id) => id == null || id.isEmpty ? null : machines.where((m) => m.id == id).firstOrNull;

  String machineName(String? id) => machineById(id)?.name ?? t.machineUsual;

  bool usesMachines(String id) {
    final ex = exerciseById(id);
    return ex != null && kMachineGear.contains(ex.equipment) && modeOf(id).isEmpty && !isRepsOnly(id);
  }

  List<Machine> machinesFor(String id) {
    final ex = exerciseById(id);
    if (ex == null) return const [];
    final used = <String>[];
    for (final h in allHistory(id)) {
      final m = h.ex.machine;
      if (m != null && !used.contains(m)) used.add(m);
    }
    final out = [
      for (final m in machines)
        if (!m.gone && m.equipment == ex.equipment && (used.contains(m.id) || _here(m))) m,
    ];
    int rank(Machine m) => used.contains(m.id) ? used.indexOf(m.id) : used.length;
    final seat = {for (final (i, m) in out.indexed) m.id: i};
    out.sort((a, b) {
      final by = rank(a).compareTo(rank(b));
      return by != 0 ? by : seat[a.id]!.compareTo(seat[b.id]!);
    });
    return out;
  }

  bool _here(Machine m) => m.place.isEmpty || activePlaceId.isEmpty || m.place == activePlaceId;

  List<({DateTime date, LoggedExercise ex})> allHistory(String id);

  @override
  bool ownMachineNow(String id) => machines.isNotEmpty && machineNow(id).isNotEmpty;

  String baseMachine(String id) {
    final all = allHistory(id);
    return all.isEmpty || all.any((h) => h.ex.machine == null) ? '' : all.last.ex.machine!;
  }

  bool baseEntry(LoggedExercise e) => (e.machine ?? '') == baseMachine(e.id);

  String defaultMachine(String id) {
    for (final h in allHistory(id)) {
      final mc = h.ex.machine;
      if (mc == null) return '';
      final m = machineById(mc);
      if (m != null && !m.gone && _here(m)) return mc;
    }
    return baseMachine(id);
  }

  String? sessionMachine(String id) => null;

  String machineNow(String id) => _pinnedMachine?.$1 == id ? _pinnedMachine!.$2 : sessionMachine(id) ?? defaultMachine(id);

  (String, String)? _pinnedMachine;

  T onMachine<T>(String id, String machine, T Function() run) {
    final was = _pinnedMachine;
    _pinnedMachine = (id, machine);
    try {
      return run();
    } finally {
      _pinnedMachine = was;
    }
  }

  List<({DateTime date, LoggedExercise ex})> machineHistory(String id, String machine) =>
      [for (final h in allHistory(id)) if ((h.ex.machine ?? '') == machine) h];

  int? pulleysOf(String id, String machine) => machine.isEmpty ? usualPulleys[id] : machineById(machine)?.pulleys;

  double? estimateHere(String id, String machine, double kg) {
    final base = baseMachine(id);
    if (machine == base || isAssisted(id) || kg <= 0 || machineHistory(id, machine).isNotEmpty) return null;
    return sameFeel(kg, from: pulleysOf(id, base), to: pulleysOf(id, machine));
  }

  double? usualTop(String id) {
    for (final h in machineHistory(id, baseMachine(id))) {
      final w = h.ex.topWeight;
      if (w > 0) return w;
    }
    return null;
  }

  double? estimateFor(String id, String machine) {
    final usual = usualTop(id);
    final there = usual == null ? null : estimateHere(id, machine, usual);
    if (there == null) return null;
    final step = weightStepFor(id);
    return fromShownFor(id, (toShownFor(id, there) / step).round() * step);
  }

  double shareOfMachine(String id, String? machine) {
    if (usualPulleys.isEmpty && machines.every((m) => m.pulleys == null)) return 1;
    final base = baseMachine(id);
    if ((machine ?? '') == base) return 1;
    return feltShare(usual: pulleysOf(id, base), here: pulleysOf(id, machine ?? ''));
  }

  String addMachine(String name, {required String equipment, int? pulleys}) {
    final id = 'm${DateTime.now().microsecondsSinceEpoch}-${_machineSeq++}';
    final clean = name.trim();
    machines.add(Machine(
      id: id,
      name: clean.isEmpty ? nextMachineName() : clean,
      equipment: equipment,
      place: activePlaceId,
      pulleys: pulleys,
    ));
    persistNow();
    notifyListeners();
    return id;
  }

  String nextMachineName() {
    final taken = {for (final m in machines) m.name};
    var n = 1;
    while (taken.contains(t.machineNumbered(n))) {
      n++;
    }
    return t.machineNumbered(n);
  }

  void editMachine(String id, {required String name, int? pulleys}) {
    final i = machines.indexWhere((m) => m.id == id);
    if (i < 0) return;
    final clean = name.trim();
    machines[i] = machines[i].copyWith(name: clean.isEmpty ? null : clean, pulleys: pulleys, clearPulleys: pulleys == null);
    persistNow();
    notifyListeners();
  }

  void setUsualPulleys(String id, int? pulleys) {
    if (pulleys == null) {
      usualPulleys.remove(id);
    } else {
      usualPulleys[id] = pulleys;
    }
    persistNow();
    notifyListeners();
  }

  VoidCallback? deleteMachine(String id) {
    final i = machines.indexWhere((m) => m.id == id);
    if (i < 0) return null;
    final was = machines[i];
    machines[i] = was.copyWith(gone: true);
    persistNow();
    notifyListeners();
    return () {
      final at = machines.indexWhere((m) => m.id == id);
      if (at < 0) return;
      machines[at] = was;
      persistNow();
      notifyListeners();
    };
  }

  void moveToMachine(LoggedExercise e, String machine) {
    e.machine = machine.isEmpty ? null : machine;
    persistNow();
    _refreshWidgets();
    notifyListeners();
  }

  void _loadMachines(Map<String, dynamic> data) {
    machines
      ..clear()
      ..addAll([for (final m in (data['machines'] as List?) ?? const []) ?Machine.fromJson(m)]);
    usualPulleys.clear();
    final usual = data['usualPulleys'];
    if (usual is Map) {
      for (final e in usual.entries) {
        final n = pulleysFrom(e.value);
        if (n != null) usualPulleys['${e.key}'] = n;
      }
    }
  }
}
