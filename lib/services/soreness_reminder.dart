import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

class SorenessReminder {
  SorenessReminder._();
  static final SorenessReminder instance = SorenessReminder._();

  static const _firstId = 1210;
  static const _slots = 3;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  Future<void> _queue = Future.value();

  Future<void> schedule(List<DateTime> days) =>
      _queue = _queue.then((_) => _schedule(days)).catchError((Object e) => debugPrint('Soreness reminder: $e'));

  Future<void> _schedule(List<DateTime> days) async {
    if (!enabled) return;
    for (var i = 0; i < _slots; i++) {
      await _plugin.cancel(id: _firstId + i);
    }
    if (days.isEmpty) return;
    final mode = await reminderMode(_plugin);
    for (final (i, at) in days.take(_slots).indexed) {
      await _plugin.zonedSchedule(
        id: _firstId + i,
        title: t.soreNoteTitle,
        body: t.soreNoteBody,
        scheduledDate: atLocal(at),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf('soreness', SoundGroup.other),
            t.soreNoteTitle,
            channelDescription: t.soreRemindHint,
            importance: Importance.low,
            priority: Priority.low,
            playSound: false,
            timeoutAfter: const Duration(hours: 10).inMilliseconds,
          ),
          iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true, presentSound: false),
        ),
        androidScheduleMode: mode,
      );
    }
  }
}
