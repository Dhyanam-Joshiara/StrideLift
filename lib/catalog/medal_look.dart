import 'package:flutter/widgets.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../state/fit_state.dart';

class MedalMetal {
  const MedalMetal(this.base, this.lip, this.plateTop, this.plateLow, this.ink);

  final int base;
  final int lip;
  final int plateTop;
  final int plateLow;
  final int ink;
}

const _bronze = MedalMetal(0xa96a38, 0xe3a878, 0xf1b585, 0xab6635, 0x40251a);
const _silver = MedalMetal(0xa3abb6, 0xe2e9f0, 0xf7fafd, 0xa9b4c1, 0x272e37);
const _gold = MedalMetal(0xc6982c, 0xf6d97b, 0xf8e296, 0xbf8f1c, 0x43300c);
const _diamond = MedalMetal(0xb2c9dc, 0xeaf5fd, 0xffffff, 0xc1d6e6, 0x1f3646);
const _obsidian = MedalMetal(0x1b1d22, 0xe4b84e, 0x3d424b, 0x0e1013, 0xe8bd55);

const _ruby = 0xc02347;
const _sapphire = 0x2f63c4;
const _emerald = 0x1f9f74;
const _amber = 0xd98b22;
const _violet = 0x7549bd;

enum MedalShape { hex, round, shield, octagon, scallop, squircle, pentagon, diamond, burst }

class MedalLook {
  const MedalLook(this.icon, this.metal, {this.shape = MedalShape.hex, this.gem, this.label = ''});

  final IconData icon;
  final MedalMetal metal;
  final MedalShape shape;
  final int? gem;
  final String label;
}

MedalLook medalLook(AwardId id) => switch (id) {
      AwardId.firstStep => const MedalLook(PhosphorIconsFill.flag, _bronze),
      AwardId.firstWorkout => const MedalLook(PhosphorIconsFill.barbell, _bronze, shape: MedalShape.round),
      AwardId.firstRoutine => const MedalLook(PhosphorIconsFill.calendarCheck, _bronze),
      AwardId.firstRecord => const MedalLook(PhosphorIconsFill.trendUp, _bronze, shape: MedalShape.round),
      AwardId.streak3 => const MedalLook(PhosphorIconsFill.fire, _bronze),
      AwardId.tonne1 => const MedalLook(PhosphorIconsFill.scales, _bronze, shape: MedalShape.round),
      AwardId.sets100 => const MedalLook(PhosphorIconsFill.repeat, _bronze),
      AwardId.streak7 => const MedalLook(PhosphorIconsFill.fire, _silver),
      AwardId.workouts10 => const MedalLook(PhosphorIconsFill.barbell, _silver, shape: MedalShape.round),
      AwardId.hours10 => const MedalLook(PhosphorIconsFill.hourglassHigh, _silver),
      AwardId.workouts50 => const MedalLook(PhosphorIconsFill.sneakerMove, _silver, shape: MedalShape.round),
      AwardId.tonnes10 => const MedalLook(PhosphorIconsFill.scales, _silver),
      AwardId.sets1000 => const MedalLook(PhosphorIconsFill.repeat, _silver, shape: MedalShape.round),
      AwardId.streak30 => const MedalLook(PhosphorIconsFill.fire, _gold),
      AwardId.hours50 => const MedalLook(PhosphorIconsFill.hourglassHigh, _gold, shape: MedalShape.round),
      AwardId.workouts100 => const MedalLook(PhosphorIconsFill.crown, _gold),
      AwardId.hours100 => const MedalLook(PhosphorIconsFill.clock, _gold, shape: MedalShape.round),
      AwardId.streak100 => const MedalLook(PhosphorIconsFill.fire, _diamond, gem: _ruby),
      AwardId.tonnes100 => const MedalLook(PhosphorIconsFill.stack, _diamond, gem: _sapphire),
      AwardId.workouts365 =>
        const MedalLook(PhosphorIconsFill.trophy, _diamond, shape: MedalShape.round, gem: _emerald),
      AwardId.food1 => const MedalLook(PhosphorIconsFill.forkKnife, _bronze),
      AwardId.food7 => const MedalLook(PhosphorIconsFill.bowlFood, _silver),
      AwardId.water30 => const MedalLook(PhosphorIconsFill.drop, _silver, shape: MedalShape.round),
      AwardId.food30 => const MedalLook(PhosphorIconsFill.carrot, _gold),
      AwardId.food100 => const MedalLook(PhosphorIconsFill.bowlFood, _diamond, gem: _emerald),
      AwardId.km5 => const MedalLook(PhosphorIconsFill.personSimpleRun, _bronze, shape: MedalShape.round),
      AwardId.km21 => const MedalLook(PhosphorIconsFill.sneakerMove, _silver, shape: MedalShape.round),
      AwardId.km42 => const MedalLook(PhosphorIconsFill.mountains, _gold, shape: MedalShape.round),
      AwardId.km100 => const MedalLook(PhosphorIconsFill.mountains, _diamond, shape: MedalShape.round),
      AwardId.km250 => const MedalLook(PhosphorIconsFill.personSimpleRun, _diamond, shape: MedalShape.round, gem: _sapphire),
      AwardId.streak365 => const MedalLook(PhosphorIconsFill.fire, _obsidian, gem: _ruby),
      AwardId.workouts500 => const MedalLook(PhosphorIconsFill.barbell, _obsidian),
      AwardId.workouts1000 => const MedalLook(PhosphorIconsFill.trophy, _obsidian, shape: MedalShape.round),
      AwardId.tonnes1000 => const MedalLook(PhosphorIconsFill.stack, _obsidian, gem: _sapphire),
      AwardId.hours500 => const MedalLook(PhosphorIconsFill.hourglassHigh, _obsidian),
      AwardId.records100 => const MedalLook(PhosphorIconsFill.trophy, _obsidian),
      AwardId.heavyDay => const MedalLook(PhosphorIconsFill.lightning, _obsidian, gem: _amber),
      AwardId.earlyBird => const MedalLook(PhosphorIconsFill.sunHorizon, _obsidian, shape: MedalShape.round, gem: _violet),
      AwardId.exercises75 => const MedalLook(PhosphorIconsFill.compassRose, _obsidian, gem: _emerald),
      AwardId.sets10000 => const MedalLook(PhosphorIconsFill.star, _obsidian),
      AwardId.winter => const MedalLook(PhosphorIconsBold.snowflake, _diamond),
      AwardId.firstRun => const MedalLook(PhosphorIconsFill.personSimpleRun, _bronze, shape: MedalShape.hex),
      AwardId.firstSport => const MedalLook(PhosphorIconsFill.soccerBall, _bronze, shape: MedalShape.hex),
      AwardId.weekGoal1 => const MedalLook(PhosphorIconsFill.target, _bronze, shape: MedalShape.scallop, label: '1W'),
      AwardId.weekGoal4 => const MedalLook(PhosphorIconsFill.target, _silver, shape: MedalShape.scallop, label: '4W'),
      AwardId.weekGoal12 => const MedalLook(PhosphorIconsFill.target, _gold, shape: MedalShape.scallop, label: '12W'),
      AwardId.weekGoal52 => const MedalLook(PhosphorIconsFill.target, _obsidian, shape: MedalShape.scallop, label: '52W', gem: _emerald),
      AwardId.restWeek1 => const MedalLook(PhosphorIconsFill.couch, _bronze, shape: MedalShape.scallop),
      AwardId.restWeek12 => const MedalLook(PhosphorIconsFill.couch, _gold, shape: MedalShape.scallop, label: '12'),
      AwardId.records10 => const MedalLook(PhosphorIconsFill.trendUp, _silver, shape: MedalShape.octagon, label: '10'),
      AwardId.records50 => const MedalLook(PhosphorIconsFill.trendUp, _gold, shape: MedalShape.octagon, label: '50'),
      AwardId.runs10 => const MedalLook(PhosphorIconsFill.sneakerMove, _silver, shape: MedalShape.round, label: '10'),
      AwardId.runs50 => const MedalLook(PhosphorIconsFill.sneakerMove, _gold, shape: MedalShape.round, label: '50'),
      AwardId.cardio10h => const MedalLook(PhosphorIconsFill.heartbeat, _silver, shape: MedalShape.round, label: '10H'),
      AwardId.badminton10 => const MedalLook(PhosphorIconsFill.racquet, _silver, shape: MedalShape.shield, label: '10'),
      AwardId.football10 => const MedalLook(PhosphorIconsFill.soccerBall, _silver, shape: MedalShape.shield, label: '10'),
      AwardId.swim10 => const MedalLook(PhosphorIconsFill.personSimpleSwim, _silver, shape: MedalShape.shield, label: '10'),
      AwardId.ride10 => const MedalLook(PhosphorIconsFill.bicycle, _silver, shape: MedalShape.shield, label: '10'),
      AwardId.walk10 => const MedalLook(PhosphorIconsFill.personSimpleWalk, _bronze, shape: MedalShape.shield, label: '10'),
      AwardId.sports3 => const MedalLook(PhosphorIconsFill.basketball, _bronze, shape: MedalShape.shield, label: '3'),
      AwardId.sports5 => const MedalLook(PhosphorIconsFill.basketball, _gold, shape: MedalShape.shield, label: '5'),
      AwardId.sports10 => const MedalLook(PhosphorIconsFill.medalMilitary, _diamond, shape: MedalShape.shield, label: '10', gem: _amber),
      AwardId.water7 => const MedalLook(PhosphorIconsFill.drop, _bronze, shape: MedalShape.squircle, label: '7'),
      AwardId.protein7 => const MedalLook(PhosphorIconsFill.egg, _silver, shape: MedalShape.squircle, label: '7'),
      AwardId.protein30 => const MedalLook(PhosphorIconsFill.egg, _gold, shape: MedalShape.squircle, label: '30'),
      AwardId.food365 => const MedalLook(PhosphorIconsFill.bowlFood, _obsidian, shape: MedalShape.squircle, label: '365', gem: _emerald),
      AwardId.sleep7 => const MedalLook(PhosphorIconsFill.moon, _bronze, shape: MedalShape.pentagon, label: '7'),
      AwardId.sleep30 => const MedalLook(PhosphorIconsFill.moon, _silver, shape: MedalShape.pentagon, label: '30'),
      AwardId.rested7 => const MedalLook(PhosphorIconsFill.bed, _silver, shape: MedalShape.pentagon, label: '7'),
      AwardId.rested30 => const MedalLook(PhosphorIconsFill.bed, _gold, shape: MedalShape.pentagon, label: '30'),
      AwardId.mood1 => const MedalLook(PhosphorIconsFill.smiley, _bronze, shape: MedalShape.diamond),
      AwardId.mood7 => const MedalLook(PhosphorIconsFill.smiley, _silver, shape: MedalShape.diamond, label: '7'),
      AwardId.mood30 => const MedalLook(PhosphorIconsFill.brain, _gold, shape: MedalShape.diamond, label: '30'),
      AwardId.recovery1 => const MedalLook(PhosphorIconsFill.wind, _bronze, shape: MedalShape.octagon),
      AwardId.recovery25 => const MedalLook(PhosphorIconsFill.flowerLotus, _gold, shape: MedalShape.octagon, label: '25'),
      AwardId.sauna10 => const MedalLook(PhosphorIconsFill.thermometerHot, _silver, shape: MedalShape.octagon, label: '10'),
      AwardId.cold10 => const MedalLook(PhosphorIconsFill.snowflake, _silver, shape: MedalShape.octagon, label: '10'),
      AwardId.breath10 => const MedalLook(PhosphorIconsFill.wind, _silver, shape: MedalShape.octagon, label: '10'),
      AwardId.weigh1 => const MedalLook(PhosphorIconsFill.scales, _bronze, shape: MedalShape.squircle),
      AwardId.weighWeeks12 => const MedalLook(PhosphorIconsFill.chartLineUp, _silver, shape: MedalShape.squircle, label: '12W'),
      AwardId.measure5 => const MedalLook(PhosphorIconsFill.ruler, _silver, shape: MedalShape.squircle, label: '5'),
      AwardId.photo1 => const MedalLook(PhosphorIconsFill.camera, _bronze, shape: MedalShape.squircle),
      AwardId.photo6 => const MedalLook(PhosphorIconsFill.camera, _gold, shape: MedalShape.squircle, label: '6'),
      AwardId.exercises25 => const MedalLook(PhosphorIconsFill.compass, _bronze, shape: MedalShape.diamond, label: '25'),
      AwardId.muscles8 => const MedalLook(PhosphorIconsFill.personArmsSpread, _silver, shape: MedalShape.diamond, label: '8'),
      AwardId.musclesAll => const MedalLook(PhosphorIconsFill.personArmsSpread, _diamond, shape: MedalShape.diamond, label: '14', gem: _violet),
      AwardId.splitWeek => const MedalLook(PhosphorIconsFill.calendarDots, _silver, shape: MedalShape.diamond, label: '1W'),
      AwardId.splitMonth => const MedalLook(PhosphorIconsFill.calendarStar, _gold, shape: MedalShape.diamond, label: '4W'),
      AwardId.places2 => const MedalLook(PhosphorIconsFill.mapPin, _bronze, shape: MedalShape.diamond, label: '2'),
      AwardId.newYear => const MedalLook(PhosphorIconsFill.confetti, _gold, shape: MedalShape.burst),
      AwardId.birthday => const MedalLook(PhosphorIconsFill.cake, _gold, shape: MedalShape.burst),
      AwardId.weekend10 => const MedalLook(PhosphorIconsFill.sun, _silver, shape: MedalShape.burst, label: '10'),
      AwardId.comeback => const MedalLook(PhosphorIconsFill.arrowUUpLeft, _silver, shape: MedalShape.burst),
      AwardId.nightOwl => const MedalLook(PhosphorIconsFill.moonStars, _silver, shape: MedalShape.burst, label: '10'),
      AwardId.five40 => const MedalLook(PhosphorIconsFill.timer, _bronze, shape: MedalShape.burst, label: '<40'),
      AwardId.five35 => const MedalLook(PhosphorIconsFill.timer, _silver, shape: MedalShape.burst, label: '<35'),
      AwardId.five30 => const MedalLook(PhosphorIconsFill.timer, _gold, shape: MedalShape.burst, label: '<30'),
      AwardId.five25 => const MedalLook(PhosphorIconsFill.lightning, _diamond, shape: MedalShape.burst, label: '<25', gem: _sapphire),
      AwardId.long5 => const MedalLook(PhosphorIconsFill.path, _bronze, shape: MedalShape.burst, label: '5K'),
      AwardId.long10 => const MedalLook(PhosphorIconsFill.path, _silver, shape: MedalShape.burst, label: '10K'),
      AwardId.long15 => const MedalLook(PhosphorIconsFill.path, _gold, shape: MedalShape.burst, label: '15K'),
    };
