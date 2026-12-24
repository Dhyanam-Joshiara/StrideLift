import 'package:flutter/material.dart';

import 'app_colors.dart';

const kMoodScale = [
  Color(0xFFEF5B5B),
  Color(0xFFFF9340),
  Color(0xFFFFD338),
  Color(0xFFA6D854),
  Color(0xFF34B870),
];

const kMoodSoft = 0.4;

Color moodColor(int v) => kMoodScale[v.clamp(1, 5) - 1];

Color moodSoftColor(GymColors gc, int v) => Color.alphaBlend(moodColor(v).withValues(alpha: kMoodSoft), gc.bgRaised);
