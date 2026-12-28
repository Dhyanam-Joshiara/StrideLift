import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_aliases.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/models/exercise.dart';
import 'package:gymmane/services/exercise_match.dart';

const renamed = {
  'Kettlebell High Pull': 'Barbell High Pull',
  'Triceps Dip': 'Bench Dip',
  'Bench Pull-ups': 'Inverted Row',
  'Dumbbell Standing Triceps Extension': 'Dumbbell Overhead Triceps Extension',
  'Dumbbell Incline Y-raise': 'Prone Y-Raise',
  'Rope Tricep Pushdown': 'Rope Triceps Pushdown',
  'Upright Row': 'Barbell Upright Row',
  'Hip Thrust': 'Barbell Hip Thrust',
  'Reverse Lunge': 'Dumbbell Reverse Lunge',
  'Lever Shoulder Press': 'Machine Shoulder Press',
};

Exercise named(String name) => kExercises.firstWhere((e) => e.name == name);

void main() {
  test('an old name still finds the exercise, for imports and for search', () {
    renamed.forEach((was, now) {
      expect(matchExercise(was, kExercises)?.name, now, reason: was);
      expect(kExerciseAliases[now], contains(was));
    });
  });

  test('a name never promises other equipment than the exercise has', () {
    const words = {
      'kettlebell': 'Kettlebell',
      'dumbbell': 'Dumbbell',
      'barbell': 'Barbell',
      'cable': 'Cable',
      'band': 'Band',
      'banded': 'Band',
      'machine': 'Machine',
      'smith': 'Machine',
      'ring': 'Rings',
      'weighted': 'Weighted',
    };
    final wrong = [
      for (final e in kExercises)
        for (final w in e.name.toLowerCase().split(RegExp('[^a-z]+')))
          if (words[w] != null && words[w] != e.equipment) '${e.name}: ${e.equipment}',
    ];
    expect(wrong, isEmpty);
  });

  test('the steps speak of the equipment of the exercise', () {
    final wrong = <String>[];
    for (final e in kExercises) {
      final steps = e.steps.join(' ').toLowerCase();
      for (final (word, gear) in const [('kettlebell', 'Kettlebell'), ('dumbbell', 'Dumbbell'), ('barbell', 'Barbell')]) {
        if (steps.contains(word) && e.equipment != gear && !(const {'Bodyweight', 'Other', 'Weighted'}.contains(e.equipment))) wrong.add('${e.name} (${e.equipment}): $word');
      }
    }
    expect(wrong, isEmpty);
  });

  test('exercises share a drawing only when their equipment is the same', () {
    final by = <String, Set<String>>{};
    for (final e in kExercises) {
      if (e.art.isNotEmpty) (by[e.art] ??= {}).add(e.equipment);
    }
    expect({for (final x in by.entries) if (x.value.length > 1) x.key: x.value}, isEmpty);
  });
}
