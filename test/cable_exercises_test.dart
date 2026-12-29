import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/models/muscle_parts.dart';
import 'package:gymmane/services/exercise_match.dart';

List<String> found(String query) => [for (final e in kExercises.where(exerciseSearch(query))) e.name];

Exercise named(String name) => kExercises.firstWhere((e) => e.name == name);

void main() {
  test('the words people type find the cable exercise', () {
    const wanted = {
      'high to low chest press': 'High-to-Low Cable Chest Press',
      'High-to-low chest press': 'High-to-Low Cable Chest Press',
      'low to high chest press': 'Low-to-High Cable Chest Press',
      'high to low cable fly': 'High-to-Low Cable Fly',
      'high-to-low cable fly': 'High-to-Low Cable Fly',
      'decline cable fly': 'High-to-Low Cable Fly',
      'low to high cable fly': 'Low-to-High Cable Fly',
      'cable chest press': 'Standing Cable Chest Press',
      'single arm cable fly': 'Single-Arm Cable Fly',
      'seated cable fly': 'Seated Cable Fly',
      'cable squat': 'Cable Squat',
      'cable rdl': 'Cable Romanian Deadlift',
      'cable kickback': 'Cable Standing Hip Extension',
      'cable triceps kickback': 'Cable Triceps Kickback',
      'cable y raise': 'Cable Y-Raise',
      'standing cable crunch': 'Cable Kneeling Crunch',
      'cable lift': 'Low-to-High Cable Woodchop',
      'half kneeling pulldown': 'Half-Kneeling Cable Pulldown',
      'cross body tricep extension': 'Cross-Body Cable Triceps Extension',
      'high cable curl': 'High Cable Curl',
    };
    for (final entry in wanted.entries) {
      expect(found(entry.key), contains(entry.value), reason: entry.key);
      expect(matchExercise(entry.key, kExercises), isNotNull, reason: entry.key);
    }
    expect(matchExercise('high to low chest press', kExercises)?.name, 'High-to-Low Cable Chest Press');
    expect(matchExercise('low to high chest press', kExercises)?.name, 'Low-to-High Cable Chest Press');
    expect(found('high to low chest press'), isNot(contains('Low-to-High Cable Chest Press')));
    expect(found('low to high cable fly'), isNot(contains('High-to-Low Cable Fly')));
    expect(matchExercise('decline cable fly', kExercises)?.name, 'High-to-Low Cable Fly');
  });

  test('high to low works the lower chest, low to high the upper chest', () {
    for (final kind in ['Fly', 'Chest Press']) {
      expect(mainPart(partShares(named('High-to-Low Cable $kind'))), MusclePart.chestLower, reason: kind);
      expect(mainPart(partShares(named('Low-to-High Cable $kind'))), MusclePart.chestUpper, reason: kind);
    }
    expect(mainPart(partShares(named('Cable Y-Raise'))), MusclePart.shoulderSide);
    expect(partShares(named('Cable External Rotation')), isEmpty);
  });
}
