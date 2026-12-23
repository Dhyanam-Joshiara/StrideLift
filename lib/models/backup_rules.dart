import 'day_clock.dart';

const kBackupFormat = 1;
const kBackupPrefix = 'StrideLift-';
const kPhotoPrefix = 'StrideLift-photos-';
const kBackupsKept = 5;
const kBackupMonths = 6;
const kPhotoBackupsKept = 2;
const kPhotoBackupDays = 7;
const kStaleBackupDays = 7;
const kSmallMediaBytes = 8 * 1024 * 1024;
const kPhotoBackupBytes = 300 * 1024 * 1024;
const kAndroidCopyBytes = 10 * 1024 * 1024;

String _two(int n) => n.toString().padLeft(2, '0');

String _stamp(DateTime d) =>
    '${d.year}-${_two(d.month)}-${_two(d.day)}-${_two(d.hour)}${_two(d.minute)}${_two(d.second)}';

String backupName(DateTime at, {bool photos = false}) => '${photos ? kPhotoPrefix : kBackupPrefix}${_stamp(at)}.zip';

final _name = RegExp(r'^StrideLift-(photos-)?(\d{4})-(\d{2})-(\d{2})-(\d{2})(\d{2})(\d{2})\.zip$');

class BackupFile {
  const BackupFile(this.name, this.at, {this.photos = false, this.size = 0});

  final String name;
  final DateTime at;
  final bool photos;
  final int size;

  static BackupFile? parse(String name, {int size = 0}) {
    final m = _name.firstMatch(name);
    if (m == null) return null;
    int g(int i) => int.parse(m.group(i)!);
    return BackupFile(name, DateTime(g(2), g(3), g(4), g(5), g(6), g(7)), photos: m.group(1) != null, size: size);
  }
}

List<BackupFile> parseBackups(Iterable<(String, int)> files) =>
    [for (final (name, size) in files) ?BackupFile.parse(name, size: size)]..sort((a, b) => b.at.compareTo(a.at));

List<String> backupsToDrop(Iterable<BackupFile> files, {required DateTime now, required DateTime since}) {
  final own = [for (final f in files) if (!f.at.isBefore(since)) f]..sort((a, b) => b.at.compareTo(a.at));
  final photos = [for (final f in own) if (f.photos) f];
  final data = [for (final f in own) if (!f.photos) f];
  final keep = {for (final f in data.take(kBackupsKept)) f.name};
  final oldest = DateTime(now.year, now.month - kBackupMonths);
  final months = <(int, int)>{};
  for (final f in data) {
    if (f.at.isBefore(oldest)) break;
    if (months.add((f.at.year, f.at.month))) keep.add(f.name);
  }
  return [
    for (final f in data) if (!keep.contains(f.name)) f.name,
    for (final f in photos.skip(kPhotoBackupsKept)) f.name,
  ];
}

bool backupDue({required DateTime now, required DateTime? last}) => last == null || dayOf(last) != dayOf(now);

bool photosDue({required DateTime now, required DateTime? last}) =>
    last == null || last.isAfter(now) || now.difference(last).inDays >= kPhotoBackupDays;

bool backupStale({required DateTime now, required DateTime? last, required DateTime since, required bool failed}) =>
    failed && now.difference(last ?? since).inDays >= kStaleBackupDays;

enum BackupHealth { ok, damaged, foreign, newer }

class BackupInfo {
  const BackupInfo(
    this.health, {
    this.at,
    this.app = '',
    this.workouts = 0,
    this.meals = 0,
    this.weights = 0,
    this.nights = 0,
    this.left = 0,
    this.media = 0,
  });

  final BackupHealth health;
  final DateTime? at;
  final String app;
  final int workouts;
  final int meals;
  final int weights;
  final int nights;
  final int left;
  final int media;

  bool get ok => health == BackupHealth.ok;

  static BackupInfo of(Map<String, dynamic> data, Map<String, dynamic> about) {
    if (data['profile'] is! Map && data['sessions'] is! List) return const BackupInfo(BackupHealth.foreign);
    if ((data['sessions'] ?? const []) is! List) return const BackupInfo(BackupHealth.damaged);
    final needs = about['v'];
    if (needs is num && needs > kBackupFormat) {
      return BackupInfo(BackupHealth.newer, app: '${about['app'] ?? ''}');
    }
    List<Object?> list(Object? v) => v is List ? v : const [];
    Map<Object?, Object?> map(Object? v) => v is Map ? v : const {};
    final sessions = list(data['sessions']);
    final meals = <String>{};
    for (final e in list(map(data['nutrition'])['log'])) {
      if (e is! Map) continue;
      final at = '${e['at']}';
      meals.add('${at.length >= 10 ? at.substring(0, 10) : at}|${e['ml']}');
    }
    final at = about['at'];
    return BackupInfo(
      BackupHealth.ok,
      at: at is num ? DateTime.fromMillisecondsSinceEpoch(at.toInt()) : _latest(sessions),
      app: '${about['app'] ?? ''}',
      workouts: sessions.length,
      meals: meals.length,
      weights: list(data['bodyweight']).length,
      nights: list(map(data['wellness'])['sleep']).length,
      left: map(about['left']).length,
      media: (about['media'] as num?)?.toInt() ?? 0,
    );
  }

  static DateTime? _latest(List<Object?> sessions) {
    DateTime? best;
    for (final s in sessions) {
      final at = s is Map ? DateTime.tryParse('${s['d']}') : null;
      if (at != null && (best == null || at.isAfter(best))) best = at;
    }
    return best;
  }
}
