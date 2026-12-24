import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

enum ScanEnd { code, type, photo, closed, failed }

enum CameraAnswer { allowed, refused, blocked }

typedef ScanAnswer = ({ScanEnd end, String text, String format});

class PackScanner {
  PackScanner._();

  static const channel = MethodChannel('gymmane/scan');

  static bool get supported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<({bool camera, bool allowed})> state() async {
    if (!supported) return (camera: false, allowed: false);
    try {
      final m = await channel.invokeMapMethod<String, dynamic>('state');
      return (camera: m?['camera'] == true, allowed: m?['granted'] == true);
    } catch (_) {
      return (camera: false, allowed: false);
    }
  }

  static Future<CameraAnswer> ask() async {
    try {
      return switch (await channel.invokeMethod<String>('ask')) {
        'granted' => CameraAnswer.allowed,
        'blocked' => CameraAnswer.blocked,
        _ => CameraAnswer.refused,
      };
    } catch (_) {
      return CameraAnswer.refused;
    }
  }

  static Future<ScanAnswer> scan(Map<String, Object> look) async {
    const failed = (end: ScanEnd.failed, text: '', format: '');
    try {
      final m = await channel.invokeMapMethod<String, dynamic>('scan', look);
      if (m == null) return (end: ScanEnd.closed, text: '', format: '');
      final end = switch (m['end']) {
        'code' => ScanEnd.code,
        'type' => ScanEnd.type,
        'photo' => ScanEnd.photo,
        _ => ScanEnd.failed,
      };
      return (end: end, text: m['text'] as String? ?? '', format: m['format'] as String? ?? '');
    } catch (_) {
      return failed;
    }
  }

  static Future<({String text, String format})?> readPhoto(String path) async {
    if (!supported) return null;
    try {
      final m = await channel.invokeMapMethod<String, dynamic>('read', {'path': path});
      final text = m?['text'] as String? ?? '';
      return text.isEmpty ? null : (text: text, format: m?['format'] as String? ?? '');
    } catch (_) {
      return null;
    }
  }
}
