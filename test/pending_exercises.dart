import 'package:gymmane/catalog/exercise_catalog.dart';

const kPendingExercises = {'sled-push', 'sled-pull', 'burpee-broad-jump', 'sandbag-lunge', 'wall-ball', 'machine-seated-calf-raise', 'chest-supported-t-bar-row', 'machine-seated-dip'};

final translatable = [for (final e in kExercises) if (!kPendingExercises.contains(e.id)) e];
