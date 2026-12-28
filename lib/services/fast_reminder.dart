import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'notif_sound.dart';
import 'train_reminder.dart';

typedef FastNote = ({DateTime at, String title, String body});

class FastReminder {
  FastReminder._();
  static final FastReminder instance = FastReminder._();

  static const _firstId = 1470;
  static const slots = 6;

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  Future<void> _queue = Future.value();

  List<FastNote> planned = const [];

  Future<void> schedule(List<FastNote> notes) {
    planned = notes;
    return _queue = _queue.then((_) => _schedule(notes)).catchError((Object _) {});
  }

  Future<void> _schedule(List<FastNote> notes) async {
    if (!enabled || kIsWeb) return;
    for (var i = 0; i < slots; i++) {
      await _plugin.cancel(id: _firstId + i);
    }
    if (notes.isEmpty) return;
    final mode = await reminderMode(_plugin);
    for (final (i, note) in notes.take(slots).indexed) {
      await _plugin.zonedSchedule(
        id: _firstId + i,
        title: note.title,
        body: note.body.isEmpty ? null : note.body,
        scheduledDate: atLocal(note.at),
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            NotifSound.channelOf('fast_day', SoundGroup.food),
            t.fdTitle,
            channelDescription: t.fdRemindHint,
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
