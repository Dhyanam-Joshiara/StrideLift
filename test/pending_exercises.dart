import 'package:gymmane/catalog/exercise_catalog.dart';

const kPendingExercises = {'sled-push', 'sled-pull', 'burpee-broad-jump', 'sandbag-lunge', 'wall-ball'};

final translatable = [for (final e in kExercises) if (!kPendingExercises.contains(e.id)) e];
