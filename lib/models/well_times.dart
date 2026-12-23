const kWaterFrom = 8;
const kWaterUntil = 22;

List<DateTime> waterTimes(DateTime now, {DateTime? lastSip, bool goalMet = false, DateTime? snoozedUntil, int days = 3}) {
  final out = <DateTime>[];
  const gap = Duration(hours: 2);
  final today = DateTime(now.year, now.month, now.day);
  for (var i = 0; i < days; i++) {
    final from = DateTime(today.year, today.month, today.day + i, kWaterFrom);
    final until = DateTime(today.year, today.month, today.day + i, kWaterUntil);
    var at = from.add(gap);
    if (i == 0) {
      if (goalMet) continue;
      if (snoozedUntil != null && snoozedUntil.isAfter(now)) {
        at = snoozedUntil;
      } else if (lastSip != null) {
        at = lastSip.add(gap);
      }
      while (!at.isAfter(now)) {
        at = at.add(gap);
      }
    }
    if (at.isBefore(from)) at = from;
    while (at.isBefore(until)) {
      out.add(at);
      at = at.add(gap);
    }
  }
  return out;
}

int fromNoon(DateTime d) => (d.hour * 60 + d.minute - 12 * 60) % (24 * 60);

int clockOfNoon(int m) => (m + 12 * 60) % (24 * 60);

enum Regularity { very, fairly, varies }

class SleepGlance {
  const SleepGlance({required this.average, required this.missed, required this.nights, this.bedtime, this.regularity, this.spread});

  final double average;
  final double missed;
  final int nights;
  final int? bedtime;
  final Regularity? regularity;
  final int? spread;
}

SleepGlance? sleepGlance({required List<double> hours, required List<DateTime> beds, required int goalMin}) {
  if (hours.isEmpty) return null;
  final goal = goalMin / 60;
  final average = hours.reduce((a, b) => a + b) / hours.length;
  final missed = hours.fold(0.0, (s, h) => s + (h < goal ? goal - h : 0));
  if (beds.length < 3) return SleepGlance(average: average, missed: missed, nights: hours.length);
  final marks = [for (final b in beds) fromNoon(b)];
  final usual = (marks.reduce((a, b) => a + b) / marks.length).round();
  final spread = marks.map((m) => (m - usual).abs()).reduce((a, b) => a > b ? a : b);
  return SleepGlance(
    average: average,
    missed: missed,
    nights: hours.length,
    bedtime: clockOfNoon(usual),
    spread: spread,
    regularity: spread <= 30 ? Regularity.very : (spread <= 75 ? Regularity.fairly : Regularity.varies),
  );
}

int usualWakeMinute(List<DateTime> wakes, {int fallback = 7 * 60}) {
  if (wakes.isEmpty) return fallback;
  final marks = [for (final w in wakes) fromNoon(w)];
  return clockOfNoon((marks.reduce((a, b) => a + b) / marks.length).round());
}

int suggestedBedMinute(int wakeMinute, int goalMin) => (wakeMinute - goalMin - 15) % (24 * 60);

List<DateTime> bedTimes(DateTime now, int minute, {int days = 7}) => [
      for (var i = 0; i <= days; i++)
        if (DateTime(now.year, now.month, now.day + i, minute ~/ 60, minute % 60) case final at
            when at.isAfter(now))
          at,
    ].take(days).toList();
