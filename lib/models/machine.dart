import 'dart:math' as math;

const kMostPulleys = 2;
const kFarFromUsual = 1.6;

class Machine {
  const Machine({required this.id, required this.name, required this.equipment, this.place = '', this.pulleys, this.gone = false});

  final String id;
  final String name;
  final String equipment;
  final String place;
  final int? pulleys;
  final bool gone;

  Machine copyWith({String? name, int? pulleys, bool clearPulleys = false, bool? gone}) => Machine(
        id: id,
        name: name ?? this.name,
        equipment: equipment,
        place: place,
        pulleys: clearPulleys ? null : (pulleys ?? this.pulleys),
        gone: gone ?? this.gone,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'n': name,
        'e': equipment,
        if (place.isNotEmpty) 'pl': place,
        if (pulleys != null) 'pu': pulleys,
        if (gone) 'x': true,
      };

  static Machine? fromJson(Object? j) {
    if (j is! Map || j['id'] is! String || j['n'] is! String) return null;
    final id = j['id'] as String;
    if (id.isEmpty) return null;
    return Machine(
      id: id,
      name: j['n'] as String,
      equipment: j['e'] is String ? j['e'] as String : 'Cable',
      place: j['pl'] is String ? j['pl'] as String : '',
      pulleys: pulleysFrom(j['pu']),
      gone: j['x'] == true,
    );
  }
}

int? pulleysFrom(Object? raw) => raw is num && raw.isFinite && raw >= 0 && raw <= kMostPulleys ? raw.toInt() : null;

double? sameFeel(double kg, {required int? from, required int? to}) =>
    from == null || to == null ? null : kg * math.pow(2, to - from);

double feltShare({required int? usual, required int? here}) =>
    usual == null || here == null ? 1 : math.pow(2, usual - here).toDouble();

bool farFrom(double typed, double usual) =>
    typed > 0 && usual > 0 && (typed / usual >= kFarFromUsual - 1e-9 || usual / typed >= kFarFromUsual - 1e-9);

bool quarterSteps(double shown) => (shown * 4 - (shown * 4).round()).abs() < 0.02;

double? stepUsed(Iterable<double> shown, double usualStep) {
  final seen = ({for (final v in shown) if (v > 0 && quarterSteps(v)) (v * 4).round() / 4}.toList()..sort());
  if (seen.length < 2) return null;
  var least = double.infinity;
  for (var i = 1; i < seen.length; i++) {
    least = math.min(least, seen[i] - seen[i - 1]);
  }
  if (least < 0.5 || least > usualStep * 4) return null;
  return seen.length >= 3 || least < usualStep ? least : null;
}
