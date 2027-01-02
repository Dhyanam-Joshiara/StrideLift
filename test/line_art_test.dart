import 'dart:io';
import 'dart:ui';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/exercise_art.dart';
import 'package:gymmane/widgets/line_art.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
  });

  test('the list of new drawings matches the files, a man and a woman each', () {
    final files = Directory('assets/lines').listSync().map((f) => f.uri.pathSegments.last).toSet();
    expect(files, {for (final s in kLineArt) ...['$s.m.bin', '$s.f.bin']});
    final used = {for (final e in kExercises) e.art};
    expect(kLineArt.difference(used), isEmpty);
  });

  test('every new drawing opens, stays in its picture and shows a muscle', () async {
    const atRest = {'prayer-pose', 'corpse-pose'};
    final helped = {
      for (final e in kExercises)
        if (fit.shownShares(e) case final v when v.isNotEmpty && !v.values.any((x) => x >= kMainShare)) e.art,
    };
    for (final s in kLineArt) {
      for (final f in ['m', 'f']) {
        final art = LineArt.parse(await rootBundle.load('assets/lines/$s.$f.bin'));
        expect(art.frames.length, art.round ? inInclusiveRange(36, 72) : inInclusiveRange(25, 61), reason: '$s $f');
        expect(art.bounds.width > 150 && art.bounds.height > 200, isTrue, reason: '$s $f ${art.bounds}');
        final half = art.frames.length ~/ 2;
        var muscle = 0, fine = 0;
        for (final x in art.frames) {
          if (!(helped.contains(s) ? x.helpers : x.main).getBounds().isEmpty) muscle++;
          if (!x.detail.getBounds().isEmpty) fine++;
        }
        if (!atRest.contains(s)) expect(muscle, greaterThan(half), reason: '$s $f shows its muscle');
        expect(fine, greaterThan(half), reason: '$s $f has fine lines');
        for (final (i, x) in art.frames.indexed.skip(1)) {
          final a = art.frames[i - 1].outline.getBounds(), b = x.outline.getBounds();
          expect((a.center - b.center).distance, lessThan(art.round ? 140 : 80), reason: '$s $f jumps at $i');
        }
      }
    }
  });

  test('one repetition goes there and back without a jump', () async {
    for (final s in kLineArt) {
      final art = LineArt.parse(await rootBundle.load('assets/lines/$s.m.bin'));
      if (art.round) continue;
      var last = art.at(0).frame;
      final seen = <int>{};
      for (var i = 0; i <= 1000; i++) {
        final now = art.at(i / 1000);
        expect((now.frame - last).abs(), lessThanOrEqualTo(1), reason: '$s at $i');
        expect(now.arrow, inInclusiveRange(0, 1));
        if (now.arrow > 0) expect(now.effort, isTrue);
        last = now.frame;
        seen.add(last);
      }
      expect(seen, hasLength(art.frames.length));
      expect(art.stillFrame, inInclusiveRange(0, art.frames.length - 1));
    }
  });

  test('straight lines stay straight, curves pass through their points', () {
    final straight = LineArt.addRound(Path(), const [Offset(0, 0), Offset(100, 0), Offset(200, 0)]).getBounds();
    expect(straight.height, lessThan(0.01));
    final bend = LineArt.addRound(Path(), const [Offset(0, 0), Offset(300, 0), Offset(310, 30), Offset(300, 60)]).getBounds();
    expect(bend.top, greaterThan(-0.6));
  });

  test('men and women get their own drawing', () {
    final s = kLineArt.first;
    expect(artFor(s, 'male'), '$s@m');
    expect(artFor(s, 'female'), '$s@f');
    expect(artFor('not-drawn-yet', 'female'), 'not-drawn-yet');
  });

  test('every exercise has a new drawing, only ball sports and the like keep an icon', () {
    final bare = [for (final e in kExercises) if (!kLineArt.contains(e.art) && !kSportIcons.containsKey(e.id)) e.name];
    expect(bare, isEmpty);
  });
}
