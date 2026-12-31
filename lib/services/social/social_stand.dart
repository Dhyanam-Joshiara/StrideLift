import 'social.dart';

typedef StandRow = ({String uid, String name, int color, num? value, bool me});

class Stand {
  const Stand(this.metric, this.rows, {required this.place, this.gap = 0, this.next = ''});

  final SocialMetric metric;
  final List<StandRow> rows;
  final int place;
  final num gap;
  final String next;

  int get of => rows.where((r) => r.value != null).length;

  bool get counts => of > 1 && !fresh && rows.any((r) => r.me && r.value != null);

  bool get alone => rows.length < 2;

  num get most => rows.isEmpty ? 0 : (rows.first.value ?? 0);

  bool get fresh => most <= 0;

  bool get tied => gap == 0 && next.isNotEmpty;

  bool get leads => place == 1 && !tied;

  double share(StandRow r) => most <= 0 || r.value == null ? 0 : r.value! / most;

  List<StandRow> shown(int count) {
    final lanes = [for (final r in rows) if (r.me || r.value != null) r];
    if (lanes.length <= count) return lanes;
    final at = lanes.indexWhere((r) => r.me);
    if (at < count) return lanes.take(count).toList();
    return [...lanes.take(count - 2), lanes[at - 1], lanes[at]];
  }
}

Stand standOf(SocialMetric metric, List<StandRow> people) {
  final rows = [...people]..sort((a, b) {
      final byValue = (b.value ?? -1).compareTo(a.value ?? -1);
      if (byValue != 0) return byValue;
      if (a.me != b.me) return a.me ? -1 : 1;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
  final mine = rows.where((r) => r.me).firstOrNull;
  final value = mine?.value;
  if (mine == null || value == null) return Stand(metric, rows, place: rows.length);
  final place = 1 + rows.where((r) => (r.value ?? -1) > value).length;
  final same = rows.where((r) => !r.me && r.value == value).firstOrNull;
  final ahead = rows.lastWhere((r) => (r.value ?? -1) > value, orElse: () => mine);
  if (!ahead.me) return Stand(metric, rows, place: place, gap: ahead.value! - value, next: ahead.name);
  return Stand(metric, rows, place: place, next: same?.name ?? '');
}
