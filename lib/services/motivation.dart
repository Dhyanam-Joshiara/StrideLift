import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../catalog/awards.dart';
import '../l10n/l10n.dart';
import '../screens/run_screen.dart' show runDistanceText;
import '../state/fit_state.dart';
import 'local_store.dart';
import 'motivation_lines.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

export 'motivation_lines.dart';

const kNudgeHorizon = 14;
const kNudgeRepeatDays = 60;
const kNudgeDefaultMin = 9 * 60 + 30;
const _kindGapDays = 7;
const _nearTrainingMin = 120;
const kDayLineMax = 38;

class Nudge {
  const Nudge(this.at, this.lineId, this.title, this.body, this.kind, this.page);
  final DateTime at;
  final String lineId, title, body, page;
  final NudgeKind kind;
}

class MotivationSnapshot {
  MotivationSnapshot({
    required this.now,
    this.every = 'daily',
    this.minute = kNudgeDefaultMin,
    Set<NudgeTopic>? topics,
    Set<DateTime>? trained,
    DateTime? lastTrained,
    this.dayOff,
    this.restDay,
    this.trainReminders,
    DateTime Function(DateTime day)? weekStartOf,
    this.streak = 0,
    this.goalStreak = true,
    this.weekTarget = 3,
    this.record,
    this.longestRun,
    this.medal,
    this.foodWeekEnd,
    this.sleptHours,
    Map<String, DateTime>? used,
    this.delivered,
    this.fasting,
  })  : topics = topics ?? {...NudgeTopic.values},
        trained = trained ?? {},
        lastTrained = lastTrained ?? _latest(trained),
        weekStartOf = weekStartOf ?? ((d) => shiftDays(d, 1 - d.weekday)),
        used = used ?? {};

  static DateTime? _latest(Set<DateTime>? days) =>
      days == null || days.isEmpty ? null : days.reduce((a, b) => a.isAfter(b) ? a : b);

  final DateTime now;
  final String every;
  final int minute;
  final Set<NudgeTopic> topics;
  final Set<DateTime> trained;
  final DateTime? lastTrained;
  final String? Function(DateTime day)? dayOff;
  final bool Function(DateTime day)? restDay;
  final List<int> Function(DateTime day)? trainReminders;
  final DateTime Function(DateTime day) weekStartOf;
  final int streak;
  final bool goalStreak;
  final int weekTarget;
  final ({String name, DateTime day})? record;
  final ({String distance, DateTime day})? longestRun;
  final String? medal;
  final DateTime? foodWeekEnd;
  final double? sleptHours;
  final Map<String, DateTime> used;
  final DateTime? delivered;
  final bool Function(DateTime day)? fasting;
}

int dayNumber(DateTime d) => DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;

bool onNudgeGrid(DateTime d, String every) => switch (every) {
      'two' => dayNumber(d).isEven,
      'twice' => d.weekday == DateTime.tuesday || d.weekday == DateTime.friday,
      'weekly' => d.weekday == DateTime.sunday,
      _ => true,
    };

int _turn(DateTime d, String every) => switch (every) {
      'two' => dayNumber(d) ~/ 2,
      'twice' => (dayNumber(d) + 3) ~/ 7 * 2 + (d.weekday == DateTime.friday ? 1 : 0),
      'weekly' => (dayNumber(d) + 3) ~/ 7,
      _ => dayNumber(d),
    };

int defaultNudgeMinute(int? usualStart) => usualStart == null
    ? kNudgeDefaultMin
    : (usualStart - 45).clamp(MotivationState.nudgeFirstMin, MotivationState.nudgeLastMin);

int autoNudgeMinute(FitState f) {
  final wish = defaultNudgeMinute(f.usualStartMinute);
  if (f.trainReminderMin == null) return wish;
  final at = f.reminderMinute;
  final taken = [at, if (f.trainAgainMin > 0) at + f.trainAgainMin];
  for (var by = 0; by <= MotivationState.nudgeLastMin; by += 15) {
    for (final m in [wish - by, wish + by]) {
      if (m < MotivationState.nudgeFirstMin || m > MotivationState.nudgeLastMin) continue;
      if (taken.every((x) => (x - m).abs() > _nearTrainingMin)) return m;
    }
  }
  return wish;
}

int _hash(String s) {
  var h = 0x811c9dc5;
  for (final c in s.codeUnits) {
    h = ((h ^ c) * 0x01000193) & 0xffffffff;
  }
  return h;
}

bool _sick(String? reason) => const {'sick', 'injury', 'travel'}.contains(reason);

List<Nudge> planNudges(MotivationSnapshot s) {
  final today = dayOf(s.now);
  final minute = s.minute.clamp(MotivationState.nudgeFirstMin, MotivationState.nudgeLastMin);
  final used = {...s.used};
  final out = <Nudge>[];

  DateTime at(DateTime d) => DateTime(d.year, d.month, d.day, minute ~/ 60, minute % 60);

  bool blocked(DateTime d) =>
      _sick(s.dayOff?.call(d)) ||
      (s.trainReminders?.call(d) ?? const []).any((m) => (m - minute).abs() <= _nearTrainingMin);

  int since(DateTime from, DateTime to) => dayNumber(to) - dayNumber(from);

  Nudge? line(DateTime d, NudgeKind kind, List<NudgeLine> pool, String page, [String arg = '']) {
    final free = [
      for (final l in pool)
        if (used[l.id] case final last? when since(last, d).abs() < kNudgeRepeatDays) ...[] else l,
    ]..sort((a, b) => _hash('${a.id}/${dayNumber(d)}').compareTo(_hash('${b.id}/${dayNumber(d)}')));
    for (final l in free) {
      final title = l.title(), body = l.body(arg);
      if (title.length >= 40 || body.length > 110) continue;
      used[l.id] = d;
      return Nudge(at(d), l.id, title, body, kind, page);
    }
    return null;
  }

  bool cooling(NudgeKind kind, DateTime d) => used.entries.any(
      (e) => e.key.replaceAll(RegExp(r'\d'), '') == kind.name && since(e.value, d).abs() < _kindGapDays);

  Nudge? situation(DateTime d, NudgeKind kind, String page, [String arg = '']) =>
      cooling(kind, d) ? null : line(d, kind, kSituationNudges[kind]!, page, arg);

  int trainedIn(DateTime start) => [for (var i = 0; i < 7; i++) shiftDays(start, i)].where(s.trained.contains).length;

  bool recent(DateTime? day, DateTime d) => day != null && since(day, d) >= 0 && since(day, d) <= 7;

  Nudge? pick(DateTime d) {
    final fasts = s.fasting?.call(d) ?? false;
    bool has(NudgeTopic x) => s.topics.contains(x) && !(fasts && x == NudgeTopic.food);
    if (s.trained.contains(d)) {
      return has(NudgeTopic.wins) ? line(d, NudgeKind.didToday, kSituationNudges[NudgeKind.didToday]!, 'progress') : null;
    }
    final rest = s.dayOff?.call(d) == 'rest' || (s.restDay?.call(d) ?? false);
    final week = s.weekStartOf(d);
    final thisWeek = week == s.weekStartOf(today);
    final last = s.lastTrained;
    final done = trainedIn(week);
    final lastWeek = trainedIn(shiftDays(week, -7));
    final alive = s.goalStreak ? thisWeek && done > 0 : last != null && since(last, d) == 1;

    final tries = <Nudge? Function()>[
      if (has(NudgeTopic.sleep) && rest) () => situation(d, NudgeKind.restDay, 'home'),
      if (has(NudgeTopic.train) && !rest && last != null && since(last, d) >= 7)
        () => situation(d, NudgeKind.back, 'home'),
      if (has(NudgeTopic.sleep) && d == today && (s.sleptHours ?? 24) < 6)
        () => situation(d, NudgeKind.shortSleep, 'wellness'),
      if (has(NudgeTopic.train) && !rest && s.streak >= 3 && alive)
        () => situation(d, NudgeKind.streak, 'home', '${s.streak}'),
      if (has(NudgeTopic.train) && !rest && thisWeek && s.weekTarget > 1 && s.weekTarget - done == 1)
        () => situation(d, NudgeKind.oneLeft, 'home'),
      if (has(NudgeTopic.wins) && recent(s.record?.day, d))
        () => situation(d, NudgeKind.record, 'progress', s.record!.name),
      if (has(NudgeTopic.wins) && recent(s.longestRun?.day, d))
        () => situation(d, NudgeKind.run, 'progress', s.longestRun!.distance),
      if (has(NudgeTopic.wins) && s.medal != null) () => situation(d, NudgeKind.medal, 'awards', s.medal!),
      if (has(NudgeTopic.food) && recent(s.foodWeekEnd, d)) () => situation(d, NudgeKind.foodWeek, 'nutrition'),
      if (has(NudgeTopic.train) && !rest && since(week, d) < 3 && lastWeek >= 2 && since(week, today) >= 0)
        () => situation(d, NudgeKind.lastWeek, 'home', '$lastWeek'),
    ];
    for (final attempt in tries) {
      final n = attempt();
      if (n != null) return n;
    }

    final topics = [for (final x in NudgeTopic.values) if (has(x) && !(rest && x == NudgeTopic.train)) x];
    for (var i = 0; i < topics.length; i++) {
      final topic = topics[(_turn(d, s.every) + i) % topics.length];
      final page = switch (topic) {
        NudgeTopic.train => 'home',
        NudgeTopic.food => 'nutrition',
        NudgeTopic.sleep => 'wellness',
        NudgeTopic.wins => 'progress',
      };
      final n = line(d, NudgeKind.general, kGeneralNudges[topic]!, page);
      if (n != null) return n;
    }
    return null;
  }

  for (var i = 0; i < kNudgeHorizon; i++) {
    final d = shiftDays(today, i);
    if (!onNudgeGrid(d, s.every) || d == s.delivered || !at(d).isAfter(s.now) || blocked(d)) continue;
    final n = pick(d);
    if (n != null) out.add(n);
  }
  for (var i = kNudgeHorizon; i < kNudgeHorizon * 2; i++) {
    final d = shiftDays(today, i);
    if (blocked(d)) continue;
    used.removeWhere((k, _) => k.startsWith(NudgeKind.farewell.name));
    final bye = line(d, NudgeKind.farewell, kSituationNudges[NudgeKind.farewell]!, 'home');
    if (bye != null) out.add(bye);
    break;
  }
  return out;
}

String dayLineFor(DateTime day) {
  final pool = [
    for (final topic in NudgeTopic.values)
      if (topic != NudgeTopic.food || !(fit.ramadanOn || fit.fastQuiet(day)))
        for (final l in kGeneralNudges[topic]!)
        if (l.body('').length <= kDayLineMax) l,
  ];
  return pool.isEmpty ? '' : pool[dayNumber(day) * 7 % pool.length].body('');
}

MotivationSnapshot snapshotOf(FitState f, DateTime now, {Map<String, DateTime>? used, DateTime? delivered}) {
  final today = dayOf(now);
  final trained = <DateTime>{};
  DateTime? lastTrained;
  for (final s in f.sessions) {
    final d = s.dayKey;
    if (d.isAfter(today)) continue;
    trained.add(d);
    if (lastTrained == null || d.isAfter(lastTrained)) lastTrained = d;
  }
  for (var i = 0; i < 30; i++) {
    final d = shiftDays(today, -i);
    if (!f.isCheckedIn(d)) continue;
    trained.add(d);
    if (lastTrained == null || d.isAfter(lastTrained)) lastTrained = d;
  }

  List<int> reminders(DateTime day) {
    if (f.trainReminderMin == null) return const [];
    final weekdays = f.reminderWeekdays;
    final forced = (f.dayPickOn(day) != null || f.movedOn(day)) && f.trainsOn(day);
    if (weekdays.isNotEmpty && !weekdays.contains(day.weekday) && !forced) return const [];
    final off = f.dayOffOn(day) != null ||
        (f.rotating && f.rotationRestOn(day)) ||
        (f.dayPickOn(day)?.isRest ?? false) ||
        (f.movedOn(day) && !f.trainsOn(day));
    if (off) return const [];
    final at = f.reminderMinute;
    return [at, if (f.trainAgainMin > 0) at + f.trainAgainMin];
  }

  return MotivationSnapshot(
    now: now,
    every: f.nudgeEvery,
    minute: f.nudgeMin ?? autoNudgeMinute(f),
    topics: {for (final x in f.nudgeTopics) if (x != NudgeTopic.food || !f.ramadanOn) x},
    trained: trained,
    lastTrained: lastTrained,
    dayOff: f.dayOffOn,
    restDay: (d) =>
        f.dayPickOn(d)?.isRest ?? (f.restOn(d) || (!f.trainsOn(d) && (f.splitOn(d)?.isRest ?? false))),
    trainReminders: reminders,
    weekStartOf: f.weekStartOf,
    streak: f.streakWeeks ? 0 : f.currentStreak,
    goalStreak: f.streakByGoal,
    weekTarget: f.hasWeeklyGoal ? f.weeklyTarget : 0,
    record: _recentRecord(f, today),
    longestRun: _longestRun(f, today),
    medal: _closeMedal(f),
    foodWeekEnd: _foodWeekEnd(f, today),
    sleptHours: f.sleepHoursOn(today),
    used: used,
    delivered: delivered,
    fasting: f.fastQuiet,
  );
}

({String name, DateTime day})? _recentRecord(FitState f, DateTime today) {
  final from = shiftDays(today, -7);
  final seen = <String>{};
  ({String name, DateTime day})? best;
  for (final s in f.sessions) {
    if (s.dayKey.isBefore(from)) continue;
    for (final e in s.exercises) {
      if (!seen.add(e.id) || f.isAssisted(e.id)) continue;
      var before = 0.0, lately = 0.0;
      DateTime? day;
      for (final h in f.exerciseHistory(e.id)) {
        final d = dayOf(h.date);
        for (final set in h.ex.workingSets) {
          final score = set.weight > 0 ? set.oneRm : set.reps.toDouble();
          if (d.isBefore(from)) {
            if (score > before) before = score;
          } else if (score > lately) {
            lately = score;
            day = d;
          }
        }
      }
      if (before <= 0 || lately <= before || day == null) continue;
      if (best == null || day.isAfter(best.day)) best = (name: t.catalogName(e.id, e.name), day: day);
    }
  }
  return best;
}

({String distance, DateTime day})? _longestRun(FitState f, DateTime today) {
  var top = 0.0, count = 0;
  DateTime? day;
  for (final s in f.sessions) {
    var km = 0.0;
    for (final e in s.exercises) {
      if (e.id != 'outdoor-run' && e.id != 'running') continue;
      for (final set in e.workingSets) {
        km += set.km ?? 0;
      }
    }
    if (km <= 0) continue;
    count++;
    if (km > top) {
      top = km;
      day = s.dayKey;
    }
  }
  if (count < 2 || day == null || day.isBefore(shiftDays(today, -7))) return null;
  return (distance: runDistanceText(top), day: day);
}

String? _closeMedal(FitState f) {
  if (!f.gamification) return null;
  AwardId? best;
  var progress = 0.8;
  for (final id in AwardId.values) {
    if (id == AwardId.winter || id == AwardId.firstStep || id.name.startsWith('streak')) continue;
    if (f.hasAward(id) || !f.awardShown(id)) continue;
    final p = f.awardProgress(id);
    if (p >= progress && p < 1) {
      best = id;
      progress = p;
    }
  }
  return best == null ? null : awardName(best);
}

DateTime? _foodWeekEnd(FitState f, DateTime today) {
  if (!f.nutritionBeta || f.foodLog.isEmpty) return null;
  final days = {for (final e in f.foodLog) dayOf(e.at)};
  var run = 0;
  for (var i = 13; i >= 0; i--) {
    run = days.contains(shiftDays(today, -i)) ? run + 1 : 0;
    if (run >= 7 && (i == 0 || !days.contains(shiftDays(today, 1 - i)))) return shiftDays(today, -i);
  }
  return null;
}

class Motivation {
  Motivation._();
  static final Motivation instance = Motivation._();

  static const _firstId = 1300;
  static const _slots = 20;
  static const _nowId = 1350;
  static const _noteKey = 'motivation';
  static const payloadPrefix = 'mot:';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  DateTime Function() clock = DateTime.now;
  Future<bool> Function()? askPermission;
  void Function(String page)? onOpen;
  Future<void> _queue = Future.value();
  bool _queued = false;

  Future<void> get settled => _queue;

  void tapped(String? payload) {
    final page = pageOf(payload);
    if (page != null) onOpen?.call(page);
  }

  static String? pageOf(String? payload) =>
      payload == null || !payload.startsWith(payloadPrefix) ? null : payload.substring(payloadPrefix.length);

  Future<String?> launchPage() async {
    try {
      final d = await _plugin.getNotificationAppLaunchDetails();
      if (d == null || !d.didNotificationLaunchApp) return null;
      return pageOf(d.notificationResponse?.payload);
    } catch (_) {
      return null;
    }
  }

  Future<bool> requestPermission() async {
    final ask = askPermission;
    if (ask != null) return ask();
    if (kIsWeb) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) return await android.requestNotificationsPermission() ?? true;
      final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
      return await ios?.requestPermissions(alert: true, sound: true) ?? true;
    } catch (e) {
      debugPrint('Motivation permission: $e');
      return false;
    }
  }

  ({Map<String, DateTime> used, List<(DateTime, String)> planned, DateTime? delivered}) _history() {
    final used = <String, DateTime>{};
    final planned = <(DateTime, String)>[];
    DateTime? delivered;
    try {
      final j = jsonDecode(Store.instance.note(_noteKey) ?? '{}') as Map<String, dynamic>;
      for (final e in ((j['used'] as Map?) ?? const {}).entries) {
        used['${e.key}'] = DateTime.parse(e.value as String);
      }
      for (final p in (j['planned'] as List?) ?? const []) {
        planned.add((DateTime.parse((p as List)[0] as String), p[1] as String));
      }
      final d = j['delivered'];
      if (d is String) delivered = DateTime.parse(d);
    } catch (_) {}
    final now = clock();
    for (final (at, id) in planned) {
      if (at.isAfter(now)) continue;
      used[id] = dayOf(at);
      if (delivered == null || dayOf(at).isAfter(delivered)) delivered = dayOf(at);
    }
    planned.removeWhere((p) => !p.$1.isAfter(now));
    used.removeWhere((_, d) => dayNumber(now) - dayNumber(d) >= kNudgeRepeatDays);
    return (used: used, planned: planned, delivered: delivered);
  }

  void _save(Map<String, DateTime> used, List<(DateTime, String)> planned, DateTime? delivered) =>
      Store.instance.setNote(
          _noteKey,
          jsonEncode({
            'used': {for (final e in used.entries) e.key: e.value.toIso8601String()},
            'planned': [for (final (at, id) in planned) [at.toIso8601String(), id]],
            if (delivered != null) 'delivered': delivered.toIso8601String(),
          }));

  List<Nudge> plan() {
    final h = _history();
    return planNudges(snapshotOf(fit, clock(), used: h.used, delivered: h.delivered));
  }

  void forget() {
    Store.instance.setNote(_noteKey, '{}');
    _queue = _queue.then((_) => _cancel());
  }

  void sync() {
    if (!enabled || kIsWeb || _queued) return;
    _queued = true;
    _queue = _queue.then<void>((_) async {
      _queued = false;
      await _sync();
    }).catchError((Object e) {
      _queued = false;
      debugPrint('Motivation: $e');
    });
  }

  Future<void> _sync() async {
    final h = _history();
    final next = fit.nudgesOn && fit.onboarded
        ? planNudges(snapshotOf(fit, clock(), used: h.used, delivered: h.delivered))
        : const <Nudge>[];
    _save(h.used, [for (final n in next) (n.at, n.lineId)], h.delivered);
    await _cancel();
    if (next.isEmpty) return;
    final mode = await reminderMode(_plugin);
    var slot = 0;
    for (final n in next.take(_slots)) {
      try {
        await _plugin.zonedSchedule(
          id: _firstId + slot++,
          title: n.title,
          body: n.body,
          payload: '$payloadPrefix${n.page}',
          scheduledDate: atLocal(n.at),
          notificationDetails: _details,
          androidScheduleMode: mode,
        );
      } catch (e) {
        debugPrint('Motivation schedule: $e');
        return;
      }
    }
  }

  Future<void> _cancel() async {
    for (var i = 0; i < _slots; i++) {
      try {
        await _plugin.cancel(id: _firstId + i);
      } catch (_) {
        return;
      }
    }
  }

  Future<bool> showNow() async {
    if (!await requestPermission()) return false;
    final n = plan().firstOrNull;
    if (n == null) return false;
    try {
      await _plugin.show(
          id: _nowId, title: n.title, body: n.body, payload: '$payloadPrefix${n.page}', notificationDetails: _details);
      final h = _history();
      _save({...h.used, n.lineId: dayOf(clock())}, h.planned, h.delivered);
      sync();
      return true;
    } catch (e) {
      debugPrint('Motivation show: $e');
      return false;
    }
  }

  NotificationDetails get _details => NotificationDetails(
        android: AndroidNotificationDetails(
          NotifSound.channelOf('motivation', SoundGroup.other),
          t.motChannel,
          channelDescription: t.motChannelWhy,
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          playSound: NotifSound.plays(SoundGroup.other),
          sound: NotifSound.soundOf(SoundGroup.other),
          styleInformation: const BigTextStyleInformation(''),
        ),
        iOS: const DarwinNotificationDetails(presentBanner: true, presentList: true),
      );
}
