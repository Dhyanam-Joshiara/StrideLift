import 'dart:ui';

import '../models/body_areas.dart';
import 'body_areas_svg.dart';
import 'body_svg.dart';
import 'body_svg_female.dart';

class BodyArt {
  const BodyArt(this.id, this.lite, this.fills, this.hits, this.areas, {this.hair = const []});

  final String id;
  final List<String> lite;
  final Map<String, List<String>> fills;
  final Map<String, List<String>> hits;
  final Map<String, List<String>> areas;
  final List<String> hair;

  List<String> areaPaths(BodyArea area) => areas[area.name] ?? fills[area.muscle] ?? const [];
}

const maleBody = BodyArt('m', bodyBaseLite, muscleFills, muscleHits, maleAreas);
const femaleBody = BodyArt('f', femaleBaseLite, femaleFills, femaleHits, femaleAreas, hair: femaleHair);

const Rect kBodyBoth = Rect.fromLTWH(0, 0, bodyViewW, bodyViewH);
const Rect kBodyFront = Rect.fromLTWH(bodyFrontX - bodySideW / 2, 0, bodySideW, bodyViewH);
const Rect kBodyBack = Rect.fromLTWH(bodyBackX - bodySideW / 2, 0, bodySideW, bodyViewH);

BodyArt bodyArtFor(String sex) => sex == 'female' ? femaleBody : maleBody;
