import 'day_clock.dart';

const kSleepSteps = <int, List<String>>{
  1: ['woke', 'slowSleep', 'nightmares', 'stress', 'hot', 'noise', 'toilet', 'mosquito', 'alcohol'],
  2: ['woke', 'slowSleep', 'hot', 'noise', 'stress', 'screen', 'meal', 'lateCoffee', 'alcohol'],
  3: ['through', 'rested', 'quietRoom', 'woke', 'slowSleep', 'screen', 'lateCoffee', 'stress', 'alcohol'],
  4: ['fellAsleep', 'through', 'rested', 'quietRoom', 'coolRoom', 'usualTime', 'calmMind'],
  5: ['fellAsleep', 'rested', 'through', 'quietRoom', 'coolRoom', 'calmMind', 'earlyNight', 'activeDay'],
};

const kMoodSteps = <int, List<String>>{
  1: ['sad', 'stressed', 'anxious', 'lonely', 'tired', 'argument', 'unwell', 'pain', 'money'],
  2: ['tired', 'stressed', 'anxious', 'sore', 'badSleep', 'work', 'argument', 'lonely', 'money'],
  3: ['calm', 'gotDone', 'company', 'busy', 'tired', 'stressed', 'bored', 'sore'],
  4: ['calm', 'focused', 'energised', 'gotDone', 'company', 'workout', 'rested', 'outside'],
  5: ['energised', 'proud', 'company', 'workout', 'relaxed', 'fun', 'rested', 'thankful'],
};

final List<String> kSleepTags = {
  'woke', 'nightmares', 'snoring', 'screen', 'meal', 'alcohol',
  for (final step in kSleepSteps.values) ...step,
  'unwellNight', 'childAwake',
}.toList();

final List<String> kMoodTags = {
  'energised', 'calm', 'focused', 'stressed', 'tired', 'sore', 'anxious', 'unwell',
  for (final step in kMoodSteps.values) ...step,
  'goodNews', 'angry',
}.toList();

const kBrokenSleepTags = ['woke', 'nightmares', 'mosquito', 'childAwake'];
const kTiredMoodTags = ['tired', 'sore', 'badSleep', 'pain'];
const kSickMoodTags = ['unwell'];
const kGoodMoodTags = ['energised', 'proud', 'fun', 'rested', 'relaxed'];

const kOwnTag = 'own:';
const kOwnTagLength = 24;

bool isOwnMoodTag(String tag) => tag.startsWith(kOwnTag) && tag.length > kOwnTag.length;

const _oldSleepTags = ['woke', 'nightmares', 'snoring', 'screen', 'meal', 'alcohol'];

String tagWord(String text) {
  final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
  return clean.length > kOwnTagLength ? clean.substring(0, kOwnTagLength).trim() : clean;
}

String? oldSleepTagLike(String word) => _oldSleepTags.where((x) => x == word.toLowerCase()).firstOrNull;

({List<String> kept, List<String> dropped}) tagsForStep(List<String> tags, int step, {required bool sleep}) {
  final here = (sleep ? kSleepSteps : kMoodSteps)[step] ?? const [];
  final known = sleep ? kSleepTags : kMoodTags;
  bool stays(String x) => here.contains(x) || !known.contains(x);
  return (kept: [for (final x in tags) if (stays(x)) x], dropped: [for (final x in tags) if (!stays(x)) x]);
}

const kHeavyDays = 5;

bool manyHeavyDays(List<MoodEntry> moods, DateTime today) {
  final from = DateTime(today.year, today.month, today.day - 9);
  final last = [for (final m in moods) if (!m.day.isBefore(from) && !m.day.isAfter(today)) m]
    ..sort((a, b) => a.date.compareTo(b.date));
  if (last.length < kHeavyDays) return false;
  final end = last.sublist(last.length - kHeavyDays);
  return !end.last.day.isBefore(DateTime(today.year, today.month, today.day - 1)) && end.every((m) => m.value == 1);
}

bool badNight(int? quality) => quality != null && quality <= 2;

class SleepEntry {
  const SleepEntry(
      {required this.id, required this.bed, required this.wake, this.quality, this.note = '', this.tags = const [], this.nap = false, this.timed = true});

  final String id;
  final DateTime bed;
  final DateTime wake;
  final int? quality;
  final String note;
  final List<String> tags;
  final bool nap;
  final bool timed;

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
        if (nap) 'p': true,
        if (!timed) 'u': true,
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
      nap: j['p'] == true,
      timed: j['u'] != true,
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
  bool get feltTired => tags.any(kTiredMoodTags.contains);
  bool get feltTiredAwake => tags.any((x) => x != 'badSleep' && kTiredMoodTags.contains(x));
  bool get feltSick => tags.any(kSickMoodTags.contains);
  bool get feltGood => tags.any(kGoodMoodTags.contains) && !feltTired && !feltSick;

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
          if (x is String && (kMoodTags.contains(x) || isOwnMoodTag(x))) x,
      ],
      note: j['n'] is String ? j['n'] as String : '',
    );
  }
}

bool asksSleepFirst({required bool night, required bool mood, required int hour}) => !night && (mood || hour < 12);
