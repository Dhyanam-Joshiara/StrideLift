import 'dart:convert';
import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import '../l10n/l10n.dart';
import '../models/well_times.dart';
import 'notif_sound.dart';
import 'supplement_reminder.dart';
import 'train_reminder.dart';

const kWaterAdd = 'water_add';
const kWaterLater = 'water_later';
const kBedLater = 'bed_later';
const kBedLog = 'bed_log';
const kWaterStep = 250;

@pragma('vm:entry-point')
Future<void> reminderActionInBackground(NotificationResponse r) async {
  await supplementActionInBackground(r);
  final action = r.actionId, payload = r.payload;
  if (payload == null || (action != kWaterAdd && action != kWaterLater && action != kBedLater)) return;
  final port = IsolateNameServer.lookupPortByName(WellReminders._portName);
  if (port != null) {
    port.send('$action|$payload');
    return;
  }
  await WellReminders.instance.actAlone(action!, payload, DateTime.now());
}

typedef WaterNote = ({DateTime at, String title, String body, String amount, int ml, int goal});

class WellReminders {
  WellReminders._();
  static final WellReminders instance = WellReminders._();

  static const waterFirstId = 1400;
  static const waterSlots = 31;
  static const waterSnoozeId = 1430;
  static const bedFirstId = 1440;
  static const bedSlots = 7;
  static const bedSnoozeId = 1450;

  static const _portName = 'stridelift_well';
  static const _pendingKey = 'sl_water_pending';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  Future<void> _queue = Future.value();
  ReceivePort? _port;

  void Function(DateTime at)? onWaterAdd;
  void Function()? onWaterLater;
  void Function()? onLogSleep;

  Future<void> _serial(Future<void> Function() job) =>
      _queue = _queue.then((_) => job()).catchError((Object e) => debugPrint('Well reminders: $e'));

  static Map<String, dynamic>? read(String? payload) {
    if (payload == null || !payload.startsWith('{')) return null;
    try {
      final j = jsonDecode(payload);
      return j is Map<String, dynamic> && (j['k'] == 'water' || j['k'] == 'bed') ? j : null;
    } catch (_) {
      return null;
    }
  }

  void tapped(NotificationResponse r) {
    if (read(r.payload)?['k'] == 'bed' && r.actionId == kBedLog) onLogSleep?.call();
  }

  Future<bool> launchedToLogSleep() async {
    try {
      final d = await _plugin.getNotificationAppLaunchDetails();
      final r = d?.notificationResponse;
      return d != null && d.didNotificationLaunchApp && r?.actionId == kBedLog && read(r?.payload)?['k'] == 'bed';
    } catch (_) {
      return false;
    }
  }

  void listen() {
    if (kIsWeb || _port != null) return;
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(_portName);
    IsolateNameServer.registerPortWithName(port.sendPort, _portName);
    port.listen((m) {
      if (m is! String) return;
      final action = m.split('|').first;
      if (action == kWaterAdd) {
        onWaterAdd?.call(DateTime.now());
      } else if (action == kWaterLater) {
        onWaterLater?.call();
      } else if (action == kBedLater) {
        actAlone(action, m.substring(action.length + 1), DateTime.now());
      }
    });
    _port = port;
  }

  Future<void> takePending() async {
    if (kIsWeb) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final list = prefs.getStringList(_pendingKey);
      if (list == null || list.isEmpty) return;
      await prefs.remove(_pendingKey);
      for (final s in list) {
        final ms = int.tryParse(s);
        if (ms != null) onWaterAdd?.call(DateTime.fromMillisecondsSinceEpoch(ms));
      }
    } catch (e) {
      debugPrint('Well reminders (pending): $e');
    }
  }

  Future<void> actAlone(String action, String payload, DateTime now) async {
    final j = read(payload);
    if (j == null) return;
    try {
      tzdata.initializeTimeZones();
      if (action == kBedLater) {
        await _one(bedSnoozeId, now.add(const Duration(minutes: 15)), j);
        return;
      }
      if (action == kWaterLater) {
        await _one(waterSnoozeId, now.add(const Duration(hours: 1)), {...j, 'b': j['a']});
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      await prefs.setStringList(_pendingKey, [...?prefs.getStringList(_pendingKey), '${now.millisecondsSinceEpoch}']);
      await _cancel(waterFirstId, waterSlots);
      final ml = ((j['ml'] as num?)?.toInt() ?? 0) + kWaterStep, goal = (j['goal'] as num?)?.toInt() ?? 0;
      final at = now.add(const Duration(hours: 2));
      if (ml >= goal || at.hour < kWaterFrom || at.hour >= kWaterUntil) return;
      final oz = j['oz'] == true;
      String shown(int v) => grouped(oz ? (v / 29.5735).round() : v);
      final amount = '${j['tpl']}'.replaceFirst('{a}', shown(ml)).replaceFirst('{b}', shown(goal));
      await _one(waterSnoozeId, at, {...j, 'ml': ml, 'b': amount, 'a': amount});
    } catch (e) {
      debugPrint('Well reminders (action): $e');
    }
  }

  static String grouped(int n) => '$n'.replaceAllMapped(RegExp(r'(?<=\d)(?=(\d{3})+$)'), (_) => ',');

  NotificationDetails _details(Map<String, dynamic> j) => NotificationDetails(
        android: AndroidNotificationDetails(
          '${j['ch']}',
          '${j['cn']}',
          channelDescription: '${j['cd']}',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
          playSound: NotifSound.plays(j['k'] == 'water' ? SoundGroup.food : SoundGroup.other),
          sound: NotifSound.soundOf(j['k'] == 'water' ? SoundGroup.food : SoundGroup.other),
          timeoutAfter: const Duration(hours: 2).inMilliseconds,
          actions: j['k'] == 'water'
              ? [AndroidNotificationAction(kWaterAdd, '${j['add']}'), AndroidNotificationAction(kWaterLater, '${j['later']}')]
              : [
                  AndroidNotificationAction(kBedLater, '${j['later']}'),
                  AndroidNotificationAction(kBedLog, '${j['log']}', showsUserInterface: true),
                ],
        ),
        iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true, presentSound: true),
      );

  Future<void> _one(int id, DateTime at, Map<String, dynamic> j) async => _plugin.zonedSchedule(
        id: id,
        title: '${j['t']}',
        body: '${j['b']}',
        payload: jsonEncode(j),
        scheduledDate: atLocal(at),
        notificationDetails: _details(j),
        androidScheduleMode: await reminderMode(_plugin),
      );

  Future<void> _cancel(int first, int count) async {
    for (var i = 0; i < count; i++) {
      try {
        await _plugin.cancel(id: first + i);
      } catch (_) {}
    }
  }

  Future<void> scheduleWater(List<WaterNote> notes, {String add = '', String tpl = '', bool oz = false}) => _serial(() async {
        if (!enabled) return;
        await _cancel(waterFirstId, waterSlots);
        var slot = 0;
        for (final n in notes.take(waterSlots - 1)) {
          await _one(waterFirstId + slot++, n.at, {
            'k': 'water',
            't': n.title,
            'b': n.body,
            'a': n.amount,
            'ml': n.ml,
            'goal': n.goal,
            'tpl': tpl,
            'oz': oz,
            'add': add,
            'later': t.waterRemLater,
            'ch': NotifSound.channelOf('water_reminder', SoundGroup.food),
            'cn': t.waterRemChannel,
            'cd': t.waterRemChannelWhy,
          });
        }
      });

  Future<void> scheduleBed(List<({DateTime at, String title, String body})> notes) => _serial(() async {
        if (!enabled) return;
        await _cancel(bedFirstId, bedSlots);
        var slot = 0;
        for (final n in notes.take(bedSlots)) {
          await _one(bedFirstId + slot++, n.at, {
            'k': 'bed',
            't': n.title,
            'b': n.body,
            'later': t.bedRemLater,
            'log': t.wellLogSleep,
            'ch': NotifSound.channelOf('bed_reminder', SoundGroup.other),
            'cn': t.bedRemChannel,
            'cd': t.bedRemChannelWhy,
          });
        }
      });

  Future<void> cancelBedSnooze() => _serial(() async {
        if (enabled) await _cancel(bedSnoozeId, 1);
      });
}
