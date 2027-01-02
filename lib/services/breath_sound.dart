import 'dart:io';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import '../models/breathing.dart';

class BreathSound {
  AudioPlayer? _cue;
  AudioPlayer? _drum;
  String? _in;
  String? _out;
  bool _gone = false;

  static final _context = AudioContext(
    android: const AudioContextAndroid(
      contentType: AndroidContentType.sonification,
      usageType: AndroidUsageType.media,
      audioFocus: AndroidAudioFocus.none,
    ),
    iOS: AudioContextIOS(category: AVAudioSessionCategory.ambient, options: const {}),
  );

  Future<void> ready({bool drum = false}) async {
    if (kIsWeb) return;
    try {
      final dir = await getTemporaryDirectory();
      _in ??= await _file(dir, 'sl_breath_in1.wav', () => compute(_tone, true));
      _out ??= await _file(dir, 'sl_breath_out1.wav', () => compute(_tone, false));
      final beat = drum ? await _file(dir, 'sl_drum1.wav', () => compute(_beat, kDrumPerMinute)) : null;
      if (_gone) return;
      _cue ??= await _player();
      if (beat != null && !_gone) {
        final p = _drum ??= await _player();
        await p.setReleaseMode(ReleaseMode.loop);
        await p.play(DeviceFileSource(beat), volume: 0.7);
      }
      if (_gone) dispose();
    } catch (_) {}
  }

  Future<AudioPlayer> _player() async {
    final p = AudioPlayer();
    await p.setReleaseMode(ReleaseMode.stop);
    await p.setAudioContext(_context);
    return p;
  }

  Future<void> say(BreathMove move) async {
    final path = move.opens ? _in : move.closes ? _out : null;
    final p = _cue;
    if (path == null || p == null) return;
    try {
      await p.stop();
      await p.play(DeviceFileSource(path), volume: 0.35);
    } catch (_) {}
  }

  void quietDrum() {
    _drum?.stop().catchError((_) {});
  }

  void dispose() {
    _gone = true;
    for (final p in [_cue, _drum]) {
      p?.dispose().catchError((_) {});
    }
    _cue = _drum = null;
  }

  static Future<String> _file(Directory dir, String name, Future<Uint8List> Function() make) async {
    final file = File('${dir.path}/$name');
    if (!await file.exists() || await file.length() < 1000) await file.writeAsBytes(await make(), flush: true);
    return file.path;
  }
}

const _rate = 22050;

Uint8List _tone(bool up) {
  const secs = 0.9;
  final n = (_rate * secs).round();
  final s = List<double>.filled(n, 0);
  var phase = 0.0;
  for (var i = 0; i < n; i++) {
    final x = i / n;
    final hz = up ? 220 + 110 * x : 330 - 110 * x;
    phase += 2 * math.pi * hz / _rate;
    final shape = math.sin(math.pi * x);
    s[i] = (math.sin(phase) + 0.25 * math.sin(2 * phase)) * shape * shape * 0.6;
  }
  return wavOf(s);
}

@visibleForTesting
Uint8List drumWav() => _beat(kDrumPerMinute);

Uint8List _beat(int perMinute) {
  const beats = 64;
  final gap = (_rate * 60 / perMinute).round();
  final n = gap * beats;
  final s = List<double>.filled(n, 0);
  final noise = math.Random(4);
  for (var b = 0; b < beats; b++) {
    final strong = b % 4 == 0 ? 1.0 : 0.72;
    var phase = 0.0;
    for (var i = 0; i < _rate ~/ 2; i++) {
      final t = i / _rate;
      phase += 2 * math.pi * (118 + 52 * math.exp(-t * 30)) / _rate;
      final skin = math.exp(-t * 12) * math.sin(phase) +
          math.exp(-t * 17) * math.sin(phase * 1.59) * 0.62 +
          math.exp(-t * 24) * math.sin(phase * 2.14) * 0.44 +
          math.exp(-t * 34) * math.sin(phase * 2.92) * 0.26 +
          math.exp(-t * 95) * (noise.nextDouble() * 2 - 1) * 0.2;
      s[(b * gap + i) % n] += skin * strong * 0.42 * math.min(1, i / 40);
    }
  }
  return wavOf(s);
}

Uint8List wavOf(List<double> samples) {
  final n = samples.length;
  final data = ByteData(44 + n * 2);
  void text(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      data.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  text(0, 'RIFF');
  data.setUint32(4, 36 + n * 2, Endian.little);
  text(8, 'WAVEfmt ');
  data.setUint32(16, 16, Endian.little);
  data.setUint16(20, 1, Endian.little);
  data.setUint16(22, 1, Endian.little);
  data.setUint32(24, _rate, Endian.little);
  data.setUint32(28, _rate * 2, Endian.little);
  data.setUint16(32, 2, Endian.little);
  data.setUint16(34, 16, Endian.little);
  text(36, 'data');
  data.setUint32(40, n * 2, Endian.little);
  for (var i = 0; i < n; i++) {
    data.setInt16(44 + i * 2, (samples[i].clamp(-1.0, 1.0) * 32767).round(), Endian.little);
  }
  return data.buffer.asUint8List();
}
