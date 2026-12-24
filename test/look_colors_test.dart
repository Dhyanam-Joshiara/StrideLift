import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/ground_tone.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance(), y = b.computeLuminance();
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}

void main() {
  test('text is readable on every ground and on its round buttons', () {
    for (final tone in GroundTone.all) {
      expect(contrast(tone.text, tone.color), greaterThanOrEqualTo(4.5), reason: '${tone.color}');
      expect(contrast(tone.soft, tone.color), greaterThanOrEqualTo(4.5), reason: '${tone.color}');
      expect(contrast(tone.text, tone.deep), greaterThanOrEqualTo(4.5), reason: '${tone.color}');
    }
  });

  test('yellow may stand on deep red as text, on red only as a sign', () {
    expect(contrast(kBib, kTartanDeep), greaterThanOrEqualTo(4.5));
    expect(contrast(kBib, kTartan), greaterThanOrEqualTo(3));
  });

  test('lines, main button and bar work in dark, black and light', () {
    for (final gc in [GymColors.dark, GymColors.amoled, GymColors.light]) {
      expect(contrast(gc.go, gc.onGo), greaterThan(7));
      expect(contrast(gc.text, gc.barBg), greaterThan(7));
      expect(contrast(gc.textSecondary, gc.barBg), greaterThanOrEqualTo(4.5));
      for (final surface in [gc.bg, gc.bgRaised]) {
        expect(contrast(gc.liftLine, surface), greaterThanOrEqualTo(3));
        expect(contrast(gc.runEdge ?? gc.runLine, surface), greaterThanOrEqualTo(3));
        expect(contrast(gc.iconSolid, surface), greaterThanOrEqualTo(3));
      }
    }
    expect(GymColors.light.bright, isTrue);
    expect(GymColors.dark.bright || GymColors.amoled.bright, isFalse);
  });
}
