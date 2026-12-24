import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../l10n/l10n.dart';
import 'host.dart';

enum RunNoticeKind { paused, going, stillRunning, gone }

class RunNotice {
  RunNotice._();

  static const id = 75415;
  static const _channel = 'run_state';

  static final _plugin = FlutterLocalNotificationsPlugin();
  static Future<void> _queue = Future.value();
  static bool _shown = false;

  static void show(RunNoticeKind kind, String title) {
    if (!onAndroid) return;
    _queue = _queue.then<void>((_) async {
      if (kind == RunNoticeKind.gone) {
        if (_shown) await _plugin.cancel(id: id);
        _shown = false;
        return;
      }
      _shown = true;
      await _plugin.show(
        id: id,
        title: title,
        body: switch (kind) {
          RunNoticeKind.paused => t.apPaused,
          RunNoticeKind.stillRunning => t.apStillTitle,
          _ => t.runNotifText,
        },
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            _channel,
            t.apChannel,
            channelDescription: t.apChannelWhy,
            importance: Importance.low,
            priority: Priority.low,
            playSound: false,
            enableVibration: false,
            ongoing: true,
            autoCancel: false,
            onlyAlertOnce: true,
            showWhen: false,
          ),
        ),
      );
    }).catchError((Object e) => debugPrint('RunNotice: $e'));
  }
}
