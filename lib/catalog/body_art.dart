import 'dart:ui';

import 'body_svg.dart';
import 'body_svg_female.dart';

class BodyArt {
  const BodyArt(this.id, this.lite, this.fills, this.hits, {this.head = const [], this.headInner = const [], this.headCut = 0});

  final String id;
  final List<String> lite;
  final Map<String, List<String>> fills;
  final Map<String, List<String>> hits;
  final List<String> head;
  final List<String> headInner;
  final double headCut;
}

const maleBody = BodyArt('m', bodyBaseLite, muscleFills, muscleHits);
const femaleBody =
    BodyArt('f', femaleBaseLite, femaleFills, femaleHits, head: femaleHead, headInner: femaleHeadInner, headCut: femaleHeadCut);

const Rect kBodyBoth = Rect.fromLTWH(0, 0, bodyViewW, bodyViewH);
const Rect kBodyFront = Rect.fromLTWH(bodyFrontX - bodySideW / 2, 0, bodySideW, bodyViewH);
const Rect kBodyBack = Rect.fromLTWH(bodyBackX - bodySideW / 2, 0, bodySideW, bodyViewH);

BodyArt bodyArtFor(String sex) => sex == 'female' ? femaleBody : maleBody;
