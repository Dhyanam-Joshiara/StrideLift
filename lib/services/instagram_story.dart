import 'dart:io';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

import '../share_config.dart';

const _channel = MethodChannel('gymmane/story');

@visibleForTesting
String? instagramAppIdForTests;

String get instagramAppId => instagramAppIdForTests ?? kFacebookAppId;

String _hex(Color c) => '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

Future<bool> shareInstagramStory(Uint8List? sticker, {File? background, Color? top, Color? bottom}) async {
  if (instagramAppId.isEmpty) return false;
  try {
    final dir = Directory('${(await getTemporaryDirectory()).path}/stories');
    if (dir.existsSync() && !(background?.path.startsWith(dir.path) ?? false)) dir.deleteSync(recursive: true);
    dir.createSync(recursive: true);
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final stickerFile = sticker == null ? null : (File('${dir.path}/sticker-$stamp.png')..writeAsBytesSync(sticker, flush: true));
    String? backgroundPath;
    if (background != null) {
      final lower = background.path.toLowerCase();
      final ext = lower.endsWith('.mp4') ? 'mp4' : lower.endsWith('.png') ? 'png' : 'jpg';
      backgroundPath = (await background.copy('${dir.path}/background-$stamp.$ext')).path;
    }
    return await _channel.invokeMethod<bool>('share', {
          'appId': instagramAppId,
          'sticker': stickerFile?.path,
          'background': backgroundPath,
          'top': top == null ? null : _hex(top),
          'bottom': bottom == null ? null : _hex(bottom),
        }) ??
        false;
  } catch (_) {
    return false;
  }
}
