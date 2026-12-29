import 'package:gymmane/catalog/exercise_catalog.dart';

const kPendingExercises = {'sled-push', 'sled-pull', 'burpee-broad-jump', 'sandbag-lunge', 'wall-ball', 'machine-seated-calf-raise', 'chest-supported-t-bar-row', 'machine-seated-dip', 'cable-high-to-low-fly', 'cable-low-to-high-fly', 'cable-chest-press', 'cable-high-to-low-press', 'cable-low-to-high-press', 'single-arm-cable-fly', 'seated-cable-fly', 'cable-squat', 'cable-romanian-deadlift', 'cable-y-raise', 'cable-shoulder-press', 'cable-external-rotation', 'cable-cross-body-triceps-extension', 'cable-triceps-kickback', 'high-cable-curl', 'low-to-high-cable-woodchop', 'half-kneeling-cable-pulldown', 'cable-side-bend', 'sit-up', 'machine-crunch', 'machine-hip-thrust', 'barbell-front-raise', 'barbell-floor-press', 'dumbbell-wrist-curl', 'dumbbell-farmer-carry', 'box-jump'};

final translatable = [for (final e in kExercises) if (!kPendingExercises.contains(e.id)) e];
