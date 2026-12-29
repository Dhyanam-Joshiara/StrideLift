import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/catalog/exercise_catalog.dart';
import 'package:gymmane/services/exercise_match.dart';

void main() {
  List<String> found(String q) => [for (final e in kExercises.where(exerciseSearch(q))) e.name];

  test('a search for equipment does not bring other equipment', () {
    expect(found('cable').where((n) => n.contains('Barbell')), isEmpty);
    expect(found('cable'), containsAll(['Cable Crossover', 'Standing Cable Chest Press']));
    expect(found('cable incline').where((n) => n.contains('Barbell')), isEmpty);
    expect(found('dumbbell bench').where((n) => n.startsWith('Barbell')), isEmpty);
  });

  test('other names still lead to the exercise', () {
    expect(found('bench press'), contains('Barbell Bench Press'));
    expect(found('deadlift'), contains('Barbell Deadlift'));
    expect(found('cable deadlift'), isNotEmpty);
  });
}
