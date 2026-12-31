import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'device_apps.dart';
import 'instagram_story.dart';

const _channel = MethodChannel('gymmane/story');

enum ShareApp {
  instagram('com.instagram.android', 'Instagram'),
  whatsapp('com.whatsapp', 'WhatsApp'),
  snapchat('com.snapchat.android', 'Snapchat'),
  reddit('com.reddit.frontpage', 'Reddit');

  const ShareApp(this.package, this.title);

  final String package;
  final String title;
}

Future<List<ShareApp>> installedShareApps() async {
  final have = await installedPackages([for (final a in ShareApp.values) a.package]);
  return [for (final a in ShareApp.values) if (have.contains(a.package)) a];
}

Future<File> shareTempFile(String name, Uint8List bytes) async {
  final dir = Directory('${(await getTemporaryDirectory()).path}/stories/send');
  await dir.create(recursive: true);
  final file = File('${dir.path}/$name');
  await file.writeAsBytes(bytes, flush: true);
  return file;
}

Future<File> _sendable(File file) async {
  final dir = Directory('${(await getTemporaryDirectory()).path}/stories/send');
  if (file.parent.path == dir.path) return file;
  await dir.create(recursive: true);
  return file.copy('${dir.path}/${file.uri.pathSegments.last}');
}

Future<bool> _direct(ShareApp app, String path, String mime) async {
  try {
    return await _channel.invokeMethod<bool>('shareTo', {'package': app.package, 'path': path, 'mime': mime}) ?? false;
  } on PlatformException {
    return false;
  } on MissingPluginException {
    return false;
  }
}

Future<void> sendText(String text, {ShareApp? app}) async {
  if (app != null) {
    try {
      if (await _channel.invokeMethod<bool>('textTo', {'package': app.package, 'text': text}) ?? false) return;
    } on PlatformException catch (_) {
    } on MissingPluginException catch (_) {}
  }
  await SharePlus.instance.share(ShareParams(text: text));
}

Future<void> shareToApp(ShareApp app, File file, {String mime = 'image/png', Future<bool> Function()? story}) async {
  if (app == ShareApp.instagram && instagramAppId.isNotEmpty) {
    if (await (story?.call() ?? shareInstagramStory(null, background: file))) return;
  }
  final ready = await _sendable(file);
  if (await _direct(app, ready.path, mime)) return;
  await SharePlus.instance.share(ShareParams(files: [XFile(ready.path, mimeType: mime)], subject: 'StrideLift'));
}

Future<Uint8List> onShareBackdrop(Uint8List png) async {
  const size = ui.Size(1080, 1920);
  final codec = await ui.instantiateImageCodec(png);
  final image = (await codec.getNextFrame()).image;
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  canvas.drawRect(
      ui.Offset.zero & size,
      ui.Paint()
        ..shader = ui.Gradient.linear(
            ui.Offset.zero, ui.Offset(0, size.height), const [ui.Color(0xFF1C1A19), ui.Color(0xFF0E0E0E)]));
  final src = ui.Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
  final fit = (size.width * 0.86 / image.width).clamp(0.0, size.height * 0.8 / image.height);
  final dst = ui.Rect.fromCenter(center: size.center(ui.Offset.zero), width: image.width * fit, height: image.height * fit);
  canvas.drawImageRect(image, src, dst, ui.Paint()..filterQuality = ui.FilterQuality.high);
  final out = await recorder.endRecording().toImage(size.width.round(), size.height.round());
  image.dispose();
  final data = await out.toByteData(format: ui.ImageByteFormat.png);
  out.dispose();
  return data!.buffer.asUint8List();
}
