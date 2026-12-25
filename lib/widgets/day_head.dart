import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import 'look/big_face.dart';
import 'look/look_kit.dart';
import 'ui_kit.dart' show Pressable;

GroundTone dayTone(int? value) => value == null ? GroundTone.track : GroundTone.mood(value);

class FacePicker extends StatelessWidget {
  const FacePicker({super.key, required this.value, required this.word, required this.onPick, required this.tone, this.size = 50});

  final int? value;
  final String Function(int v) word;
  final ValueChanged<int> onPick;
  final GroundTone tone;
  final double size;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, box) {
        final most = math.min(size, box.maxWidth / 5 - 10);
        return MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.2,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var i = 1; i <= 5; i++)
            Expanded(
              child: Semantics(
                button: true,
                selected: value == i,
                label: word(i),
                child: Pressable(
                  scale: 0.92,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onPick(i);
                  },
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 72),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                      BigFace.disc(i, size: value == i ? most + 6 : most, chosen: value == i),
                      const SizedBox(height: 5),
                      ExcludeSemantics(
                        child: SizedBox(
                          height: 20.5,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2),
                              child: Text(word(i),
                                  maxLines: 1,
                                  style: AppTheme.f(14,
                                      weight: value == i ? FontWeight.w800 : FontWeight.w600, color: tone.text, height: 1.1)),
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            ),
          ]),
        );
      });
}

class DayHead extends StatelessWidget {
  const DayHead({super.key, required this.ask, required this.value, required this.word, required this.onPick, this.face = 128});

  final String ask;
  final int? value;
  final String Function(int v) word;
  final ValueChanged<int> onPick;
  final double face;

  @override
  Widget build(BuildContext context) {
    final tone = dayTone(value);
    final v = value;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      DisplayScale(
        child: FitTitle(ask,
            align: TextAlign.center, lines: lookBig(context) ? 2 : 1, least: 0.86, style: AppTheme.f(27, weight: FontWeight.w800, color: tone.text, height: 1.1)),
      ),
      const SizedBox(height: 6),
      Center(child: BigFace(v, size: face, color: tone.text)),
      const SizedBox(height: 4),
      if (v != null) ...[
        ExcludeSemantics(
          child: DisplayScale(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(word(v), style: AppTheme.f(42, weight: FontWeight.w800, color: tone.text, height: 1.05)),
            ),
          ),
        ),
        const SizedBox(height: 10),
      ] else
        const SizedBox(height: 12),
      FacePicker(value: v, word: word, onPick: onPick, tone: tone),
    ]);
  }
}

class DayStrip extends StatelessWidget {
  const DayStrip({super.key, required this.value, required this.word, required this.onPick});

  final int? value;
  final String Function(int v) word;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final tone = dayTone(value);
    final v = value;
    return AnimatedContainer(
      duration: Duration(milliseconds: lookStill(context) ? 0 : 220),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      decoration: BoxDecoration(color: tone.color, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        ExcludeSemantics(
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            BigFace(v, size: 72, color: tone.text),
            if (v != null) ...[
              const SizedBox(width: 10),
              Flexible(
                child: DisplayScale(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(word(v), style: AppTheme.f(30, weight: FontWeight.w800, color: tone.text, height: 1.1)),
                  ),
                ),
              ),
            ],
          ]),
        ),
        const SizedBox(height: 4),
        FacePicker(value: v, word: word, onPick: onPick, tone: tone, size: 42),
      ]),
    );
  }
}
