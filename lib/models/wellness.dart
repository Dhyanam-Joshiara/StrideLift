import 'day_clock.dart';

const kSleepTags = ['woke', 'nightmares', 'snoring', 'screen', 'meal', 'alcohol'];

const kBrokenSleepTags = ['woke', 'nightmares'];

bool badNight(int? quality) => quality != null && quality <= 2;

const kMoodTags = ['energised', 'calm', 'focused', 'stressed', 'tired', 'sore', 'anxious', 'unwell'];

class SleepEntry {
  const SleepEntry({required this.id, required this.bed, required this.wake, this.quality, this.note = '', this.tags = const []});

  final String id;
  final DateTime bed;
  final DateTime wake;
  final int? quality;
  final String note;
  final List<String> tags;

  int get minutes => wake.difference(bed).inMinutes;
  double get hours => minutes / 60;
  bool get rough => badNight(quality);
  bool get calm => !rough && !tags.any(kBrokenSleepTags.contains);
  bool get praised => quality != null && quality! >= 3 && calm;
  DateTime get day => DateTime(wake.year, wake.month, wake.day);

  Map<String, dynamic> toJson() => {
        'id': id,
        'b': bed.toIso8601String(),
        'w': wake.toIso8601String(),
        if (quality != null) 'q': quality,
        if (note.isNotEmpty) 'n': note,
        if (tags.isNotEmpty) 't': tags,
      };

  static SleepEntry? fromJson(Map<String, dynamic> j) {
    final bed = DateTime.tryParse('${j['b']}');
    final wake = DateTime.tryParse('${j['w']}');
    if (bed == null || wake == null || j['id'] is! String) return null;
    final minutes = wake.difference(bed).inMinutes;
    if (minutes <= 0 || minutes > 24 * 60) return null;
    return SleepEntry(
      id: j['id'] as String,
      bed: bed,
      wake: wake,
      quality: (j['q'] as num?)?.toInt().clamp(1, 5),
      note: j['n'] is String ? j['n'] as String : '',
      tags: [...(j['t'] is List ? j['t'] as List : const []).whereType<String>()],
    );
  }
}

class MoodEntry {
  const MoodEntry({required this.id, required this.date, required this.value, this.tags = const [], this.note = ''});

  final String id;
  final DateTime date;
  final int value;
  final List<String> tags;
  final String note;

  DateTime get day => dayOf(date);

  Map<String, dynamic> toJson() => {
        'id': id,
        'd': date.toIso8601String(),
        'v': value,
        if (tags.isNotEmpty) 't': tags,
        if (note.isNotEmpty) 'n': note,
      };

  static MoodEntry? fromJson(Map<String, dynamic> j) {
    final date = DateTime.tryParse('${j['d']}');
    final value = j['v'];
    if (date == null || value is! num || j['id'] is! String) return null;
    return MoodEntry(
      id: j['id'] as String,
      date: date,
      value: value.toInt().clamp(1, 5),
      tags: [
        for (final x in (j['t'] is List ? j['t'] as List : const []))
          if (kMoodTags.contains(x)) x as String,
      ],
      note: j['n'] is String ? j['n'] as String : '',
    );
  }
}
