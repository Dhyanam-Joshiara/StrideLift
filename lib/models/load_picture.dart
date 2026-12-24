import 'dart:math' as math;

const kAutoKg = 400.0;
const kRiceKg = 25.0;
const kAutosFromKg = 800.0;
const kLoadMost = 12;
const kLoadSteps = [1, 5, 10, 50, 100, 500, 1000, 5000, 10000];

enum LoadThing { rice, auto }

class LoadPicture {
  const LoadPicture({required this.thing, required this.count, required this.step});

  final LoadThing thing;
  final int count;
  final int step;

  double get pictures => count / step;
}

LoadPicture? loadPicture(double kg) {
  if (!kg.isFinite || kg <= 0) return null;
  final thing = kg >= kAutosFromKg ? LoadThing.auto : LoadThing.rice;
  final exact = kg / (thing == LoadThing.auto ? kAutoKg : kRiceKg);
  var count = math.max(1, exact.round());
  if (count >= 100) {
    final round = math.pow(10, count.toString().length - 2).toInt();
    count = (exact / round).round() * round;
  }
  final step = kLoadSteps.firstWhere((s) => (count / s).ceil() <= kLoadMost, orElse: () => (count / kLoadMost).ceil());
  return LoadPicture(thing: thing, count: count, step: step);
}
