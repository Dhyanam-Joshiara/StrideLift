import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

import 'social_post.dart';

typedef PostPhoto = ({Uint8List bytes, double ratio});

img.Image _onGround(img.Image source) {
  if (!source.hasAlpha) return source;
  final pic = source.hasPalette || source.numChannels != 4 || source.format != img.Format.uint8
      ? source.convert(format: img.Format.uint8, numChannels: 4)
      : source;
  var left = pic.width, top = pic.height, right = -1, bottom = -1, light = 0, dark = 0, clear = 0;
  for (final p in pic) {
    if (p.a < 250) clear++;
    if (p.a < 12) continue;
    left = math.min(left, p.x);
    right = math.max(right, p.x);
    top = math.min(top, p.y);
    bottom = math.max(bottom, p.y);
    if (p.a < 200) continue;
    final most = math.max(p.r, math.max(p.g, p.b)), least = math.min(p.r, math.min(p.g, p.b));
    if (least > 200) light++;
    if (most < 60) dark++;
  }
  if (clear == 0 || right < 0) return source;
  final loose = clear > pic.width * pic.height * 0.2;
  final w = loose ? right - left + 1 : pic.width, h = loose ? bottom - top + 1 : pic.height;
  final edge = loose ? (math.max(w, h) * 0.08).round() : 0;
  var wide = w + edge * 2, high = h + edge * 2;
  if (loose) {
    wide = math.max(wide, (high * 0.8).round());
    high = math.max(high, (wide * 0.7).round());
  }
  final ground = dark > light ? img.ColorRgb8(244, 246, 250) : img.ColorRgb8(17, 24, 39);
  final out = img.fill(img.Image(width: wide, height: high), color: ground);
  return img.compositeImage(out, pic,
      dstX: (wide - w) ~/ 2, dstY: (high - h) ~/ 2, dstW: w, dstH: h, srcX: loose ? left : 0, srcY: loose ? top : 0, srcW: w, srcH: h);
}

PostPhoto? _shrink(Uint8List raw) {
  final read = img.decodeImage(raw);
  if (read == null) return null;
  var pic = _onGround(img.bakeOrientation(read));
  final ratio = pic.width / pic.height;
  if (ratio < 0.4 || ratio > 2.5) {
    final w = ratio > 2.5 ? (pic.height * 2.5).floor() : pic.width;
    final h = ratio < 0.4 ? (pic.width / 0.4).floor() : pic.height;
    pic = img.copyCrop(pic, x: (pic.width - w) ~/ 2, y: (pic.height - h) ~/ 2, width: w, height: h);
  }
  for (final (side, quality) in const [(1080, 74), (1080, 60), (900, 56), (760, 50), (600, 44), (480, 36)]) {
    final wide = pic.width >= pic.height;
    final small = (wide ? pic.width : pic.height) <= side
        ? pic
        : img.copyResize(pic, width: wide ? side : null, height: wide ? null : side, interpolation: img.Interpolation.average);
    final clean = img.Image.from(small)..exif = img.ExifData();
    final out = img.encodeJpg(clean, quality: quality);
    if (out.length <= kPhotoMost) return (bytes: out, ratio: small.width / small.height);
  }
  return null;
}

bool safePhoto(Uint8List bytes) {
  try {
    final info = img.JpegDecoder().startDecode(bytes);
    return info != null && info.width > 0 && info.height > 0 && info.width <= 2000 && info.height <= 2000;
  } catch (_) {
    return false;
  }
}

Future<PostPhoto?> shrinkPhoto(Uint8List raw) async {
  try {
    return await compute(_shrink, raw);
  } catch (e) {
    debugPrint('Friends: photo not readable, $e');
    return null;
  }
}

class PhotoShelf {
  PhotoShelf([Future<Directory> Function()? home]) : _home = home ?? getTemporaryDirectory;

  final Future<Directory> Function() _home;

  Future<File> _file(String id) async => File('${(await _home()).path}/feed/$id.jpg');

  Future<Uint8List?> read(String id) async {
    try {
      final f = await _file(id);
      return await f.exists() ? await f.readAsBytes() : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> keep(String id, Uint8List bytes) async {
    try {
      final f = await _file(id);
      await f.parent.create(recursive: true);
      final part = File('${f.path}.${identityHashCode(bytes)}.part');
      await part.writeAsBytes(bytes, flush: true);
      await part.rename(f.path);
    } catch (_) {}
  }

  Future<void> keepOnly(Set<String> ids) async {
    try {
      final dir = Directory('${(await _home()).path}/feed');
      if (!await dir.exists()) return;
      await for (final f in dir.list()) {
        final id = f.uri.pathSegments.last.split('.').first;
        if (!ids.contains(id)) await f.delete();
      }
    } catch (_) {}
  }
}
