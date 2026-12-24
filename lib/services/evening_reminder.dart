import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

class EveningReminder {
  EveningReminder._();
  static final EveningReminder instance = EveningReminder._();

  static const _firstId = 1220;
  static const slots = 7;
  static const payload = 'evening';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  Future<void> _queue = Future.value();

  VoidCallback? onOpen;

  void tapped(NotificationResponse r) {
    if (r.payload == payload) onOpen?.call();
  }

  Future<bool> launched() async {
    try {
      final d = await _plugin.getNotificationAppLaunchDetails();
      return d != null && d.didNotificationLaunchApp && d.notificationResponse?.payload == payload;
    } catch (_) {
      return false;
    }
  }

  Future<void> schedule(List<DateTime> days) =>
      _queue = _queue.then((_) => _schedule(days)).catchError((Object e) => debugPrint('Evening reminder: $e'));

  Future<void> _schedule(List<DateTime> days) async {
    if (!enabled) return;
    for (var i = 0; i < slots; i++) {
      await _plugin.cancel(id: _firstId + i);
    }
    if (days.isEmpty) return;
    final mode = await reminderMode(_plugin);
    for (final (i, at) in days.take(slots).indexed) {
      await _plugin.zonedSchedule(
        id: _firstId + i,
        title: t.evNoteTitle,
        body: null,
        payload: payload,
        scheduledDate: atLocal(at),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf('evening', SoundGroup.other),
            t.evTitle,
            channelDescription: t.evRemindHint,
            importance: Importance.low,
            priority: Priority.low,
            playSound: false,
            timeoutAfter: const Duration(hours: 4).inMilliseconds,
          ),
          iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true, presentSound: false),
        ),
        androidScheduleMode: mode,
      );
    }
  }
}
