import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

import 'social_post.dart';

typedef PostPhoto = ({Uint8List bytes, double ratio});

PostPhoto? _shrink(Uint8List raw) {
  final read = img.decodeImage(raw);
  if (read == null) return null;
  var pic = img.bakeOrientation(read);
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
      await f.writeAsBytes(bytes, flush: true);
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
