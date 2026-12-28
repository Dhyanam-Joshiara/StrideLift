import 'dart:math' as math;

import 'wellness.dart';

const kNapChoices = [20, 30, 60, 90];
const kLongSleepMin = 180;
const kSameNightGapMin = 60;

typedef SleepSpan = ({DateTime from, DateTime to});

class PhoneSleep {
  const PhoneSleep({this.night = const [], this.naps = const []});

  final List<SleepSpan> night;
  final List<List<SleepSpan>> naps;

  int get nightMin => coveredMinutes(night);
}

class DaySleep {
  const DaySleep({this.main, this.others = const [], this.nightMin, this.napMin = 0, this.phoneNap = false});

  final SleepEntry? main;
  final List<SleepEntry> others;
  final int? nightMin;
  final int napMin;
  final bool phoneNap;

  int? get totalMin => nightMin == null ? null : nightMin! + napMin;
  double? get hours => totalMin == null ? null : totalMin! / 60;
  bool get napOnly => nightMin == null && napMin > 0;
}

int _minute(DateTime d) => d.millisecondsSinceEpoch ~/ 60000;

int coveredMinutes(Iterable<SleepSpan> spans) {
  final rows = [for (final s in spans) (_minute(s.from), _minute(s.to))]..sort((a, b) => a.$1.compareTo(b.$1));
  var total = 0;
  int? until;
  for (final (from, to) in rows) {
    final start = until == null ? from : math.max(from, until);
    if (to > start) total += to - start;
    until = until == null ? to : math.max(until, to);
  }
  return total;
}

bool overlaps(SleepSpan a, SleepSpan b) => a.from.isBefore(b.to) && b.from.isBefore(a.to);

SleepSpan spanOf(SleepEntry e) => (from: e.bed, to: e.wake);

List<SleepEntry> sleepClashes(Iterable<SleepEntry> all, DateTime bed, DateTime wake, {String? except}) => [
      for (final e in all)
        if (e.timed && e.id != except && overlaps(spanOf(e), (from: bed, to: wake))) e,
    ];

SleepSpan joinedSpan(Iterable<SleepSpan> spans) => (
      from: spans.map((s) => s.from).reduce((a, b) => a.isBefore(b) ? a : b),
      to: spans.map((s) => s.to).reduce((a, b) => a.isAfter(b) ? a : b),
    );

({List<SleepEntry> mains, List<SleepEntry> others}) settleSleeps(Iterable<SleepEntry> all) {
  final ids = <String>{};
  final days = <DateTime, List<SleepEntry>>{};
  for (final e in all) {
    if (ids.add(e.id)) (days[e.day] ??= []).add(e);
  }
  final mains = <SleepEntry>[];
  final others = <SleepEntry>[];
  for (final list in days.values) {
    list.sort((a, b) => a.wake.compareTo(b.wake));
    SleepEntry? main;
    for (final e in list) {
      if (!e.nap && (main == null || e.minutes > main.minutes)) main = e;
    }
    if (main != null) mains.add(main);
    others.addAll(list.where((e) => !identical(e, main)));
  }
  int byWake(SleepEntry a, SleepEntry b) => a.wake.compareTo(b.wake);
  return (mains: mains..sort(byWake), others: others..sort(byWake));
}

List<List<SleepSpan>> sleepBlocks(Iterable<SleepSpan> spans) {
  final rows = [...spans]..sort((a, b) => a.from.compareTo(b.from));
  final blocks = <List<SleepSpan>>[];
  DateTime? until;
  for (final s in rows) {
    if (until == null || s.from.difference(until).inMinutes >= kSameNightGapMin) {
      blocks.add([s]);
      until = s.to;
    } else {
      blocks.last.add(s);
      if (s.to.isAfter(until)) until = s.to;
    }
  }
  return blocks;
}

PhoneSleep phoneSleep(Iterable<SleepSpan> spans) {
  final blocks = sleepBlocks(spans);
  List<SleepSpan>? night;
  for (final b in blocks) {
    final long = coveredMinutes(b);
    if (long >= kLongSleepMin && (night == null || long > coveredMinutes(night))) night = b;
  }
  return PhoneSleep(
      night: night ?? const [], naps: [for (final b in blocks) if (!identical(b, night)) b]);
}

DaySleep daySleep({SleepEntry? main, List<SleepEntry> others = const [], PhoneSleep phone = const PhoneSleep()}) {
  final typed = [if (main != null) spanOf(main), for (final e in others) if (e.timed) spanOf(e)];
  final night = main != null
      ? main.minutes
      : phone.night.isEmpty
          ? null
          : phone.nightMin;
  final spans = main != null ? typed : [...phone.night, ...typed];
  final naps = others.isNotEmpty
      ? const <SleepSpan>[]
      : [
          for (final n in phone.naps)
            if (!n.any((x) => typed.any((s) => overlaps(s, x))) && (main == null || coveredMinutes(n) < kLongSleepMin)) ...n,
        ];
  final all = coveredMinutes([...spans, ...naps]);
  final loose = others.where((e) => !e.timed).fold(0, (n, e) => n + e.minutes);
  return DaySleep(
    main: main,
    others: others,
    nightMin: night,
    napMin: math.max(0, all - (night ?? 0)) + loose,
    phoneNap: naps.isNotEmpty,
  );
}
