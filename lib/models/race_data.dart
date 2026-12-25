enum RaceKind {
  stations(weekChoices: [8, 12, 16], dayChoices: [3, 4, 5], usualDays: 4, atLeast: 6, taper: [.72, .45], floor: .62, runKm: 8),
  sprint(
      weekChoices: [8, 12],
      dayChoices: [3, 4, 5],
      usualDays: 4,
      atLeast: 5,
      taper: [.72, .45],
      floor: .58,
      swimM: 750,
      rideKm: 20,
      runKm: 5,
      base: RaceBase(swimM: 100, rideKm: 8, runKm: 2)),
  olympic(
      weekChoices: [12, 16],
      dayChoices: [4, 5, 6],
      usualDays: 5,
      atLeast: 8,
      taper: [.72, .45],
      floor: .52,
      swimM: 1500,
      rideKm: 40,
      runKm: 10,
      adult: true,
      base: RaceBase(swimM: 400, rideKm: 15, runKm: 5)),
  halfTri(
      weekChoices: [16, 20],
      dayChoices: [5, 6],
      usualDays: 5,
      atLeast: 12,
      taper: [.72, .45],
      floor: .48,
      swimM: 1900,
      rideKm: 90,
      runKm: 21.0975,
      adult: true,
      base: RaceBase(swimM: 750, rideKm: 30, runKm: 10)),
  fullTri(
      weekChoices: [24, 27, 30],
      dayChoices: [5, 6],
      usualDays: 6,
      atLeast: 20,
      taper: [.75, .55, .35],
      floor: .45,
      swimM: 3800,
      rideKm: 180,
      runKm: 42.195,
      adult: true,
      base: RaceBase(swimM: 1500, rideKm: 60, runKm: 15));

  const RaceKind({
    required this.weekChoices,
    required this.dayChoices,
    required this.usualDays,
    required this.atLeast,
    required this.taper,
    required this.floor,
    required this.runKm,
    this.swimM = 0,
    this.rideKm = 0,
    this.adult = false,
    this.base = const RaceBase(runKm: 3),
  });

  final List<int> weekChoices;
  final List<int> dayChoices;
  final int usualDays;
  final int atLeast;
  final List<double> taper;
  final double floor;
  final int swimM;
  final double rideKm;
  final double runKm;
  final bool adult;
  final RaceBase base;

  bool get tri => this != stations;
  bool get long => this == halfTri || this == fullTri;

  RaceBase baseFor(int weeks) => this == stations && weeks < 12 ? const RaceBase(runKm: 5) : base;

  RaceKind? get shorter => switch (this) { fullTri => halfTri, halfTri => olympic, olympic => sprint, _ => null };
}

class RaceBase {
  const RaceBase({this.swimM = 0, this.rideKm = 0, required this.runKm});

  final int swimM;
  final double rideKm;
  final double runKm;

  bool met({required double swim, required double ride, required double run}) =>
      swim * 1000 >= swimM * .98 && ride >= rideKm * .98 && run >= runKm * .98;
}

enum RaceSize { gentle, normal }

class RacePeaks {
  const RacePeaks({
    this.swimSkill = 0,
    this.swimLong = 0,
    this.ride = 0,
    required this.easyRun,
    required this.longRun,
    this.longRide = 0,
    this.brickRun = 0,
    required this.strength,
  });

  final int swimSkill;
  final int swimLong;
  final int ride;
  final int easyRun;
  final int longRun;
  final int longRide;
  final int brickRun;
  final int strength;
}

const kRacePeaks = <(RaceKind, RaceSize), RacePeaks>{
  (RaceKind.stations, RaceSize.gentle): RacePeaks(easyRun: 35, longRun: 55, strength: 40),
  (RaceKind.stations, RaceSize.normal): RacePeaks(easyRun: 45, longRun: 65, strength: 50),
  (RaceKind.sprint, RaceSize.gentle):
      RacePeaks(swimSkill: 30, swimLong: 30, ride: 45, easyRun: 25, longRun: 40, longRide: 50, brickRun: 15, strength: 25),
  (RaceKind.sprint, RaceSize.normal):
      RacePeaks(swimSkill: 35, swimLong: 40, ride: 55, easyRun: 30, longRun: 50, longRide: 70, brickRun: 20, strength: 30),
  (RaceKind.olympic, RaceSize.gentle):
      RacePeaks(swimSkill: 40, swimLong: 45, ride: 55, easyRun: 30, longRun: 65, longRide: 100, brickRun: 20, strength: 30),
  (RaceKind.olympic, RaceSize.normal):
      RacePeaks(swimSkill: 45, swimLong: 60, ride: 75, easyRun: 35, longRun: 75, longRide: 130, brickRun: 30, strength: 30),
  (RaceKind.halfTri, RaceSize.gentle):
      RacePeaks(swimSkill: 45, swimLong: 55, ride: 70, easyRun: 40, longRun: 95, longRide: 165, brickRun: 25, strength: 30),
  (RaceKind.halfTri, RaceSize.normal):
      RacePeaks(swimSkill: 50, swimLong: 65, ride: 90, easyRun: 50, longRun: 110, longRide: 200, brickRun: 30, strength: 35),
  (RaceKind.fullTri, RaceSize.gentle):
      RacePeaks(swimSkill: 45, swimLong: 75, ride: 75, easyRun: 45, longRun: 130, longRide: 270, brickRun: 30, strength: 30),
  (RaceKind.fullTri, RaceSize.normal):
      RacePeaks(swimSkill: 55, swimLong: 90, ride: 100, easyRun: 60, longRun: 150, longRide: 300, brickRun: 40, strength: 35),
};

enum RaceSlot {
  swimSkill,
  swimLong,
  swimStrength,
  swimRun,
  ride(hard: true),
  run(hard: true),
  easyRun,
  runStrength,
  longRun(big: true),
  brick(big: true),
  gym(hard: true),
  skill,
  mix(big: true);

  const RaceSlot({this.hard = false, this.big = false});

  final bool hard;
  final bool big;

  bool get heavy => hard || big;
}

const kTriSlots = <int, List<RaceSlot>>{
  3: [RaceSlot.swimStrength, RaceSlot.run, RaceSlot.brick],
  4: [RaceSlot.swimSkill, RaceSlot.run, RaceSlot.swimStrength, RaceSlot.brick],
  5: [RaceSlot.swimRun, RaceSlot.ride, RaceSlot.swimStrength, RaceSlot.longRun, RaceSlot.brick],
  6: [RaceSlot.swimLong, RaceSlot.ride, RaceSlot.runStrength, RaceSlot.swimSkill, RaceSlot.longRun, RaceSlot.brick],
};

const kStationSlots = <int, List<RaceSlot>>{
  3: [RaceSlot.run, RaceSlot.gym, RaceSlot.mix],
  4: [RaceSlot.gym, RaceSlot.run, RaceSlot.easyRun, RaceSlot.mix],
  5: [RaceSlot.gym, RaceSlot.easyRun, RaceSlot.run, RaceSlot.skill, RaceSlot.mix],
};

const kTriDays = <int, List<int>>{
  3: [2, 4, 7],
  4: [2, 3, 5, 7],
  5: [1, 2, 3, 5, 7],
  6: [1, 2, 3, 4, 5, 7],
};

const kStationDays = <int, List<int>>{
  3: [2, 4, 7],
  4: [2, 4, 5, 7],
  5: [2, 3, 4, 5, 7],
};

enum StationClass {
  women(102, 78, 16, 10, 4),
  men(152, 103, 24, 20, 6),
  womenPro(152, 103, 24, 20, 6),
  menPro(202, 153, 32, 30, 9),
  mixed(152, 103, 24, 20, 6);

  const StationClass(this.push, this.pull, this.carry, this.bag, this.ball);

  final double push;
  final double pull;
  final double carry;
  final double bag;
  final double ball;

  bool get pro => this == womenPro || this == menPro;
}

enum Station {
  ski('skierg', meters: 1000, sec: 300, swap: 'straight-arm-pulldown', swapReps: 60),
  sledPush('sled-push', meters: 50, sec: 180, swap: 'gFyFj9z', swapReps: 40),
  sledPull('sled-pull', meters: 50, sec: 270, swap: 'BJ0Hz5L', swapReps: 40),
  burpeeJump('burpee-broad-jump', meters: 80, sec: 330, swap: 'burpee', swapReps: 40),
  row('rowing', meters: 1000, sec: 300, swap: 'cycling', swapSec: 300),
  carry('kettlebell-farmer-carry', meters: 200, sec: 150, swap: 'wall-sit', swapSec: 90),
  lunge('sandbag-lunge', meters: 100, sec: 300, swap: 'RRWFUcw', swapReps: 80),
  wallBall('wall-ball', reps: 100, sec: 330, swap: 'yn8yg1r', swapReps: 50);

  const Station(this.id,
      {this.meters = 0, this.reps = 0, required this.sec, required this.swap, this.swapReps = 0, this.swapSec = 0});

  final String id;
  final int meters;
  final int reps;
  final int sec;
  final String swap;
  final int swapReps;
  final int swapSec;

  double kg(StationClass c) => switch (this) {
        sledPush => c.push,
        sledPull => c.pull,
        carry => c.carry,
        lunge => c.bag,
        wallBall => c.ball,
        _ => 0,
      };
}

const kStationStrength = <List<List<String>>>[
  [
    ['qXTaZnJ', 'yn8yg1r', 'kettlebell-goblet-squat', '9E25EOx'],
    ['BJ0Hz5L', '7I6LNUG', 'eZyBC3j', 'kettlebell-single-arm-row', 'mExgrF9'],
    ['RRWFUcw', 'kettlebell-reverse-lunge', 'reverse-lunge'],
    ['kettlebell-farmer-carry', 'plank-hold'],
    ['wall-ball', 'kettlebell-swing', 'burpee'],
  ],
  [
    ['wQ2c4XD', 'nUwVh7b', 'kettlebell-romanian-deadlift', 'bodyweight-romanian-deadlift'],
    ['SGY8Zui', 'kettlebell-push-press', 'pike-push-up'],
    ['gFyFj9z', 'barbell-step-up', '9E25EOx'],
    ['fUBheHs', '7I6LNUG', 'BJ0Hz5L', 'kettlebell-single-arm-row', 'mExgrF9'],
    ['kettlebell-farmer-carry', 'side-plank-hold'],
  ],
];

const kTriStrength = <List<List<String>>>[
  [
    ['yn8yg1r', 'kettlebell-goblet-squat', '9E25EOx'],
    ['fUBheHs', '7I6LNUG', 'BJ0Hz5L', 'kettlebell-single-arm-row', 'mExgrF9'],
    ['nUwVh7b', 'wQ2c4XD', 'kettlebell-romanian-deadlift', 'bodyweight-romanian-deadlift'],
    ['plank-hold'],
  ],
  [
    ['gFyFj9z', 'reverse-lunge', '9E25EOx'],
    ['I4hDWkc'],
    ['straight-arm-pulldown', 'banded-lat-pulldown', 'mExgrF9'],
    ['side-plank-hold'],
  ],
];
