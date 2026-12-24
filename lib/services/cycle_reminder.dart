import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

class CycleReminder {
  CycleReminder._();
  static final CycleReminder instance = CycleReminder._();

  static const _id = 1460;
  static const channel = 'own_note';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  DateTime? plannedFor;
  Future<void> _queue = Future.value();

  Future<void> _serial(Future<void> Function() job) => _queue = _queue.then((_) => job()).catchError((Object _) {});

  String get title => t.cycNotif;

  Future<void> schedule(DateTime at) {
    plannedFor = at;
    return _serial(() async {
      if (!enabled || kIsWeb) return;
      await _plugin.cancel(id: _id);
      await _plugin.zonedSchedule(
        id: _id,
        title: title,
        scheduledDate: atLocal(at),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf(channel, SoundGroup.other),
            t.cycNotifChannel,
            channelDescription: t.cycNotifChannelWhy,
            importance: Importance.defaultImportance,
            priority: Priority.defaultPriority,
            playSound: NotifSound.plays(SoundGroup.other),
            sound: NotifSound.soundOf(SoundGroup.other),
          ),
          iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true, presentSound: true),
        ),
        androidScheduleMode: await reminderMode(_plugin),
      );
    });
  }

  Future<void> cancel() {
    plannedFor = null;
    return _serial(() async {
      if (enabled && !kIsWeb) await _plugin.cancel(id: _id);
    });
  }
}
