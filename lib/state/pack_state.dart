part of 'fit_state.dart';

mixin PackState on FitCore {
  final List<FoodItem> packs = [];
  final List<WaitingCode> waitingCodes = [];
  bool packLookup = true;
  bool packLookupAsked = false;

  static const maxWaiting = 20;

  FoodItem? packById(String id) {
    for (final p in packs) {
      if (p.id == id) return p;
    }
    return null;
  }

  FoodItem? packByCode(String code) => packById('$kPackPrefix$code');

  void keepPack(FoodItem food) {
    final i = packs.indexWhere((p) => p.id == food.id);
    i < 0 ? packs.add(food) : packs[i] = food;
    _persist();
    notifyListeners();
  }

  void waitForCode(String code, {bool unknown = false}) {
    final i = waitingCodes.indexWhere((w) => w.code == code);
    final next = WaitingCode(code, unknown: unknown);
    if (i >= 0) {
      if (waitingCodes[i].unknown == unknown) return;
      waitingCodes[i] = next;
    } else {
      waitingCodes.insert(0, next);
      if (waitingCodes.length > maxWaiting) waitingCodes.removeLast();
    }
    _persist();
    notifyListeners();
  }

  void dropWaitingCode(String code) {
    final before = waitingCodes.length;
    waitingCodes.removeWhere((w) => w.code == code);
    if (waitingCodes.length == before) return;
    _persist();
    notifyListeners();
  }

  void setPackLookup(bool on) {
    packLookup = on;
    packLookupAsked = true;
    _persist();
    notifyListeners();
  }

  Map<String, dynamic>? packsJson() {
    final j = {
      if (packs.isNotEmpty) 'items': [for (final p in packs) p.toJson()],
      if (waitingCodes.isNotEmpty) 'wait': [for (final w in waitingCodes) w.toJson()],
      if (!packLookup) 'off': true,
      if (packLookupAsked) 'asked': true,
    };
    return j.isEmpty ? null : j;
  }

  void loadPacks(Object? raw) {
    final j = raw is Map ? raw.cast<String, dynamic>() : const <String, dynamic>{};
    List<Map<String, dynamic>> list(String k) => [
          for (final e in j[k] is List ? j[k] as List : const [])
            if (e is Map) e.cast<String, dynamic>(),
        ];
    packs
      ..clear()
      ..addAll(list('items').map(FoodItem.fromJson).where((f) => f.isPack && f.code.isNotEmpty));
    waitingCodes
      ..clear()
      ..addAll(list('wait').map(WaitingCode.fromJson).nonNulls.take(maxWaiting));
    packLookup = j['off'] != true;
    packLookupAsked = j['asked'] == true;
  }
}
