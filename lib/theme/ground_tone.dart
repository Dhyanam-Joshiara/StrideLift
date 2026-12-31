import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'mood_scale.dart';

@immutable
class GroundTone {
  const GroundTone(this.color, this.deep, this.text, this.soft);

  final Color color;
  final Color deep;
  final Color text;
  final Color soft;

  static const track = GroundTone(kTrack, kTrackDeep, Color(0xFFFFFFFF), kTrackSoft);
  static const tartan = GroundTone(kTartan, kTartanDeep, Color(0xFFFFFFFF), kTartanSoft);
  static const leaf = GroundTone(kLeaf, kLeafDeep, Color(0xFFFFFFFF), kLeafSoft);
  static const club = GroundTone(kClub, kClubDeep, Color(0xFFFFFFFF), kClubSoft);
  static const bib = GroundTone(kBib, kBibDeep, kInk, kBibSoft);

  static GroundTone mood(int value) {
    final color = moodColor(value);
    return GroundTone(color, Color.alphaBlend(kInk.withValues(alpha: value <= 1 ? 0.09 : 0.14), color), kInk, kInk);
  }

  static List<GroundTone> get all => [track, tartan, bib, leaf, club, for (var v = 1; v <= 5; v++) mood(v)];

  @override
  bool operator ==(Object other) =>
      other is GroundTone && other.color == color && other.deep == deep && other.text == text && other.soft == soft;

  @override
  int get hashCode => Object.hash(color, deep, text, soft);
}
