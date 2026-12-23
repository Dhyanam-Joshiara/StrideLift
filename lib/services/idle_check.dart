import 'dart:isolate';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/l10n.dart';
import 'host.dart';
import 'supplement_reminder.dart';
import 'train_reminder.dart';

@pragma('vm:entry-point')
Future<void> notificationActionInBackground(NotificationResponse r) async {
  if (r.payload != IdleCheck.payload) return supplementActionInBackground(r);
  if (r.actionId != IdleCheck.keepAction) return;
  final port = IsolateNameServer.lookupPortByName(IdleCheck._portName);
  if (port != null) {
    port.send(true);
    return;
  }
  try {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(IdleCheck._pendingKey, DateTime.now().millisecondsSinceEpoch);
  } catch (e) {
    debugPrint('IdleCheck (answer): $e');
  }
}

class IdleCheck {
  IdleCheck._();
  static final IdleCheck instance = IdleCheck._();

  static const _id = 1006;
  static const payload = 'idle';
  static const keepAction = 'idle_keep';
  static const finishAction = 'idle_finish';
  static const _portName = 'stridelift_idle_keep';
  static const _pendingKey = 'sl_idle_keep';
  static const _dueKey = 'sl_idle_due';

  final _plugin = FlutterLocalNotificationsPlugin();
  bool enabled = true;
  void Function(bool finish, DateTime at)? onAnswer;
  ReceivePort? _port;
  Future<void> _queue = Future.value();
  DateTime? _at;

  @visibleForTesting
  Future<bool> Function()? wasShownForTest;

  static bool get _works => !kIsWeb && (onAndroid || onIOS);

  Future<void> _serial(Future<void> Function() job) =>
      _queue = _queue.then((_) => job()).catchError((Object e) => debugPrint('IdleCheck: $e'));

  void listen(void Function(bool finish, DateTime at) handler) {
    onAnswer = handler;
    if (!_works || _port != null) return;
    final port = ReceivePort();
    IsolateNameServer.removePortNameMapping(_portName);
    IsolateNameServer.registerPortWithName(port.sendPort, _portName);
    port.listen((_) => onAnswer?.call(false, DateTime.now()));
    _port = port;
  }

  void tapped(NotificationResponse r) {
    if (r.payload != payload) return;
    if (r.actionId == finishAction) onAnswer?.call(true, DateTime.now());
    if (r.actionId == keepAction) onAnswer?.call(false, DateTime.now());
  }

  Future<void> takePending() async {
    if (!_works) return;
    try {
      final launch = await _plugin.getNotificationAppLaunchDetails();
      final r = launch?.notificationResponse;
      if (launch?.didNotificationLaunchApp == true && r != null && !_launchTaken) {
        _launchTaken = true;
        tapped(r);
      }
    } catch (_) {}
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.reload();
      final ms = prefs.getInt(_pendingKey);
      if (ms == null) return;
      await prefs.remove(_pendingKey);
      onAnswer?.call(false, DateTime.fromMillisecondsSinceEpoch(ms));
    } catch (e) {
      debugPrint('IdleCheck (pending): $e');
    }
  }

  bool _launchTaken = false;

  NotificationDetails _details({bool ask = true}) => NotificationDetails(
        android: AndroidNotificationDetails(
          ask ? 'still_training' : 'workout_saved',
          ask ? t.idleChannel : t.idleSavedTitle,
          channelDescription: ask ? t.idleChannelWhy : null,
          importance: ask ? Importance.high : Importance.low,
          priority: ask ? Priority.high : Priority.low,
          category: AndroidNotificationCategory.reminder,
          actions: ask
              ? [
                  AndroidNotificationAction(keepAction, t.idleKeep),
                  AndroidNotificationAction(finishAction, t.idleFinish, showsUserInterface: true),
                ]
              : null,
        ),
        iOS: const DarwinNotificationDetails(presentAlert: true, presentBanner: true, presentList: true, presentSound: false),
      );

  void sync(DateTime? at, int minutes) {
    if (!_works || at == _at) return;
    _at = at;
    if (at != null && !at.isAfter(DateTime.now())) return;
    _serial(() async {
      if (at != _at) return;
      final prefs = await SharedPreferences.getInstance();
      await _plugin.cancel(id: _id);
      await prefs.remove(_dueKey);
      if (at == null) return;
      await _plugin.zonedSchedule(
        id: _id,
        title: t.idleTitle,
        body: t.idleBody(minutes),
        payload: payload,
        scheduledDate: atLocal(at),
        notificationDetails: _details(),
        androidScheduleMode: await reminderMode(_plugin),
      );
      await prefs.setInt(_dueKey, at.millisecondsSinceEpoch);
    });
  }

  Future<DateTime?> shownSince(DateTime due) async {
    final test = wasShownForTest;
    if (test != null) return await test() ? due : null;
    if (!_works) return null;
    try {
      await _queue;
      if ((await SharedPreferences.getInstance()).getInt(_dueKey) != due.millisecondsSinceEpoch) return null;
      final android = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      if (android != null && !(await android.areNotificationsEnabled() ?? false)) return null;
      final waiting = await _plugin.pendingNotificationRequests();
      if (waiting.any((p) => p.id == _id)) return null;
      final exact = await reminderMode(_plugin) == AndroidScheduleMode.exactAllowWhileIdle;
      return exact ? due : due.add(const Duration(minutes: 15));
    } catch (_) {
      return null;
    }
  }

  void saved(String body) {
    if (!_works) return;
    _at = null;
    _serial(() async {
      await _plugin.cancel(id: _id);
      await _plugin.show(id: _id, title: t.idleSavedTitle, body: body, notificationDetails: _details(ask: false));
    });
  }
}
