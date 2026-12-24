import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';

import '../models/backup_rules.dart';
import 'backup_zip.dart';

class PackPiece {
  const PackPiece(this.group, this.key, this.file, this.path, this.source, this.size);

  final String group;
  final String key;
  final String file;
  final String path;
  final String source;
  final int size;

  bool get exists => size > 0;
}

class PackJob {
  const PackJob({
    required this.text,
    required this.folder,
    required this.app,
    required this.at,
    this.lastCrc = 0,
    this.pieces = const [],
    this.whole = false,
    this.photos = false,
    this.alarm,
    this.budget = kPhotoBackupBytes,
  });

  final String text;
  final String folder;
  final String app;
  final int at;
  final int lastCrc;
  final List<PackPiece> pieces;
  final bool whole;
  final bool photos;
  final (String, String)? alarm;
  final int budget;
}

class Packed {
  const Packed(this.crc, {this.data, this.whole, this.photos, this.left = 0});

  final int crc;
  final String? data;
  final String? whole;
  final String? photos;
  final int left;

  bool get unchanged => data == null;
}

Future<Packed> packBackup(PackJob job) async {
  final state = jsonDecode(job.text) as Map<String, dynamic>;
  final crc = stateCrc(state);
  if (crc == job.lastCrc && !job.photos) return Packed(crc);
  final data = '${job.folder}/data.zip';
  await _write(job, state, data, const []);
  String? whole;
  if (job.whole) {
    whole = '${job.folder}/whole.zip';
    await _write(job, state, whole, [for (final p in job.pieces) if (p.exists) p]);
  }
  String? photos;
  var left = 0;
  if (job.photos) {
    photos = '${job.folder}/photos.zip';
    final order = [for (final p in job.pieces) if (p.exists) p]..sort((a, b) => a.size.compareTo(b.size));
    final taken = <PackPiece>[];
    var total = 0;
    for (final p in order) {
      if (total + p.size > job.budget) break;
      total += p.size;
      taken.add(p);
    }
    left = order.length - taken.length;
    await _write(job, state, photos, taken);
  }
  return Packed(crc, data: data, whole: whole, photos: photos, left: left);
}

Future<void> _write(PackJob job, Map<String, dynamic> state, String target, List<PackPiece> pieces) async {
  final taken = {for (final p in pieces) p.path};
  final maps = <String, Map<String, String>>{for (final p in job.pieces) p.group: {}};
  final left = <String, String>{};
  for (final p in job.pieces) {
    if (taken.contains(p.path)) {
      maps[p.group]![p.key] = p.path;
    } else {
      left[p.group == kExerciseMediaGroup ? '$kExerciseLeft${p.key}' : p.file] = p.file;
    }
  }
  final zip = ZipFileEncoder()..create(target);
  zip.addArchiveFile(ArchiveFile.string(
      kBackupAboutEntry,
      jsonEncode({
        'v': kBackupFormat,
        'app': job.app,
        'at': job.at,
        if (pieces.isNotEmpty) 'media': pieces.length,
        if (left.isNotEmpty) 'left': left,
      })));
  zip.addArchiveFile(ArchiveFile.string(kBackupJsonEntry, jsonEncode({...state, ...maps})));
  final alarm = job.alarm;
  if (alarm != null) await zip.addFile(File(alarm.$2), 'alarm/${alarm.$1}', ZipFileEncoder.store);
  for (final p in pieces) {
    await zip.addFile(File(p.source), p.path, ZipFileEncoder.store);
  }
  await zip.close();
  final check = readBackupInfo(target);
  if (!check.ok) throw StateError('backup check failed: ${check.health.name}');
}

Archive openBackup(String path) => ZipDecoder().decodeStream(InputFileStream(path));

BackupInfo readBackupInfo(String path) {
  try {
    final file = File(path);
    final head = file.openSync();
    final start = head.readSync(5);
    head.closeSync();
    return looksLikeZip(start) ? _infoOfArchive(openBackup(path)) : _infoOfJson(file.readAsBytesSync());
  } catch (_) {
    return const BackupInfo(BackupHealth.damaged);
  }
}

BackupInfo inspectBackupBytes(Uint8List bytes) {
  try {
    return looksLikeZip(bytes) ? _infoOfArchive(ZipDecoder().decodeBytes(bytes)) : _infoOfJson(bytes);
  } catch (_) {
    return const BackupInfo(BackupHealth.damaged);
  }
}

BackupInfo _infoOfJson(Uint8List bytes) {
  final text = utf8.decode(bytes, allowMalformed: true).trimLeft();
  try {
    final json = jsonDecode(text);
    return json is Map<String, dynamic> ? BackupInfo.of(json, const {}) : const BackupInfo(BackupHealth.foreign);
  } catch (_) {
    return BackupInfo(text.isEmpty || text.startsWith('{') ? BackupHealth.damaged : BackupHealth.foreign);
  }
}

BackupInfo _infoOfArchive(Archive archive) {
  Map<String, dynamic>? data;
  Map<String, dynamic> about = const {};
  final named = archive.findFile(kBackupJsonEntry) != null;
  for (final f in archive.files) {
    if (!f.isFile) continue;
    final bytes = f.readBytes();
    if (bytes == null || getCrc32(bytes) != f.crc32) return const BackupInfo(BackupHealth.damaged);
    if (f.name == kBackupAboutEntry) {
      about = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    } else if (named ? f.name == kBackupJsonEntry : data == null && f.name.toLowerCase().endsWith('.json')) {
      data = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
    }
    f.clear();
  }
  if (data == null) return BackupInfo(archive.files.isEmpty ? BackupHealth.damaged : BackupHealth.foreign);
  return BackupInfo.of(data, about);
}
