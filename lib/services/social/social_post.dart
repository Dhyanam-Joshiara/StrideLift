import '../../models/workout.dart';
import '../../state/fit_state.dart';
import 'social_models.dart';

const kPostText = 300;
const kPostTitle = 60;
const kPostDays = 30;
const kPostsPerDay = 10;
const kPhotoMost = 200000;

enum PostKind { lift, run, sport, note }

class Post {
  Post({
    required this.id,
    required this.by,
    required this.at,
    this.kind = PostKind.note,
    this.text = '',
    this.title = '',
    this.min,
    this.sets,
    this.kg,
    this.km,
    this.muscles = const [],
    this.photo = false,
    this.ratio = 1,
    Set<String>? claps,
  }) : claps = claps ?? {};

  final String id;
  final String by;
  final DateTime at;
  final PostKind kind;
  final String text;
  final String title;
  final int? min;
  final int? sets;
  final int? kg;
  final double? km;
  final List<String> muscles;
  final bool photo;
  final double ratio;
  final Set<String> claps;

  String get path => 'users/$by/posts/$id';

  Map<String, Object?> get facts => {
        'kind': kind.name,
        'text': text,
        'title': title,
        'min': ?min,
        'sets': ?sets,
        'kg': ?kg,
        'km': ?km,
        if (muscles.isNotEmpty) 'muscles': muscles,
        'photo': photo,
        if (photo) 'ratio': ratio,
      };

  Map<String, Object?> toJson() =>
      {'id': id, 'by': by, 'at': at.toIso8601String(), 'claps': claps.toList(), ...facts};

  static Post? read(String id, String by, Map j) {
    final at = _when(j['at']);
    if (at == null || id.isEmpty || by.isEmpty) return null;
    int? whole(String k, int top) => j[k] is num ? (j[k] as num).toInt().clamp(0, top) : null;
    final shape = j['ratio'];
    return Post(
      id: id,
      by: by,
      at: at,
      kind: PostKind.values.where((k) => k.name == j['kind']).firstOrNull ?? PostKind.note,
      text: tidyText('${j['text'] ?? ''}', kPostText),
      title: tidyName('${j['title'] ?? ''}', kPostTitle),
      min: whole('min', 2880),
      sets: whole('sets', 500),
      kg: whole('kg', 1000000),
      km: j['km'] is num ? (j['km'] as num).toDouble().clamp(0, 2000).toDouble() : null,
      muscles: [if (j['muscles'] case final List l) for (final m in l.take(14)) '$m'],
      photo: j['photo'] == true,
      ratio: shape is num && shape.isFinite ? shape.toDouble().clamp(0.4, 2.5).toDouble() : 1,
      claps: {if (j['claps'] case final List l) for (final u in l) '$u'},
    );
  }

  static Post? fromJson(Map j) => read('${j['id'] ?? ''}', '${j['by'] ?? ''}', j);
}

DateTime? _when(Object? v) => v is DateTime ? v : DateTime.tryParse('$v')?.toUtc();

class PostDraft {
  const PostDraft({
    this.kind = PostKind.note,
    this.title = '',
    this.min,
    this.sets,
    this.kg,
    this.km,
    this.muscles = const [],
  });

  final PostKind kind;
  final String title;
  final int? min;
  final int? sets;
  final int? kg;
  final double? km;
  final List<String> muscles;

  static PostDraft of(LoggedSession s) {
    final run = fit.isRunSession(s);
    final cardio = run || fit.isCardioSession(s);
    final km = fit.runKmOf(s);
    final main = <String>{};
    for (final e in s.exercises) {
      if (!fit.countsForMuscles(e.id)) continue;
      final ex = fit.exerciseById(e.id);
      if (ex != null && RegExp(r'^[a-z]+$').hasMatch(ex.primary)) main.add(ex.primary);
    }
    final kg = s.volume.round();
    return PostDraft(
      kind: run ? PostKind.run : (cardio ? PostKind.sport : PostKind.lift),
      title: tidyName(fit.sessionHeading(s), kPostTitle),
      min: s.durationSec >= 60 ? (s.durationSec ~/ 60).clamp(0, 2880) : null,
      sets: cardio ? null : s.setCount.clamp(0, 500),
      kg: cardio || kg <= 0 ? null : kg.clamp(0, 1000000),
      km: km > 0 ? (km * 100).round() / 100 : null,
      muscles: cardio ? const [] : main.take(14).toList(),
    );
  }

  Post toPost(String id, String by, DateTime at, {String text = '', bool photo = false, double ratio = 1}) => Post(
        id: id,
        by: by,
        at: at,
        kind: kind,
        text: tidyText(text, kPostText),
        title: title,
        min: min,
        sets: sets,
        kg: kg,
        km: km,
        muscles: muscles,
        photo: photo,
        ratio: ratio,
      );
}
