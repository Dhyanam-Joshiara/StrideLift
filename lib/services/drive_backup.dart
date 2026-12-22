import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:sync/sync.dart';

import '../state/fit_state.dart';
import 'auto_backup.dart';
import 'backup_zip.dart';
import 'drive_client.dart';
import 'local_store.dart';

abstract class DriveKeys {
  Future<String?> token({required bool ask, String? email});
  Future<void> drop(String token);
}

class GoogleDriveKeys implements DriveKeys {
  Future<void>? _ready;

  Future<void> _init() => _ready ??= GoogleSignIn.instance.initialize();

  @override
  Future<String?> token({required bool ask, String? email}) async {
    await _init();
    final data = await GoogleSignInPlatform.instance.clientAuthorizationTokensForScopes(
      ClientAuthorizationTokensForScopesParameters(
        request: AuthorizationRequestDetails(
          scopes: const [DriveClient.scope],
          userId: null,
          email: email,
          promptIfUnauthorized: ask,
        ),
      ),
    );
    return data?.accessToken;
  }

  @override
  Future<void> drop(String token) async {
    await _init();
    await GoogleSignIn.instance.authorizationClient.clearAuthorizationToken(accessToken: token);
  }
}

class DriveBackup extends ChangeNotifier {
  DriveBackup._() : _keys = GoogleDriveKeys();

  @visibleForTesting
  DriveBackup.withKeys(this._keys, {this.client, this.testing = true});

  static final DriveBackup instance = DriveBackup._();

  static const _note = 'driveBackup';
  static const keep = 7;

  final DriveKeys _keys;
  DriveClient? client;
  bool testing = false;

  String email = '';
  bool connected = false;
  bool daily = true;
  DateTime? lastAt;
  int _lastCrc = 0;
  DriveError? problem;
  bool busy = false;
  List<DriveFile>? files;

  bool get supported => testing || (!kIsWeb && defaultTargetPlatform == TargetPlatform.android);

  DriveClient get _drive => client ??= DriveClient(
        token: () => _keys.token(ask: false, email: email.isEmpty ? null : email),
        dropToken: _keys.drop,
      );

  void init() {
    load();
    if (!supported || !connected) return;
    Timer(const Duration(seconds: 12), () {
      if (due(slack: const Duration(hours: 36))) unawaited(run());
    });
  }

  void load() {
    final raw = Store.instance.note(_note);
    if (raw == null || raw.isEmpty) return;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      connected = j['on'] as bool? ?? false;
      email = j['email'] as String? ?? '';
      daily = j['daily'] as bool? ?? true;
      final at = (j['at'] as num?)?.toInt();
      lastAt = at == null ? null : DateTime.fromMillisecondsSinceEpoch(at);
      _lastCrc = (j['crc'] as num?)?.toInt() ?? 0;
    } catch (_) {}
  }

  void _save() {
    Store.instance.setNote(
        _note,
        jsonEncode({
          'on': connected,
          'email': email,
          'daily': daily,
          if (lastAt != null) 'at': lastAt!.millisecondsSinceEpoch,
          'crc': _lastCrc,
        }));
    notifyListeners();
  }

  void setDaily(bool on) {
    daily = on;
    _save();
  }

  bool due({Duration slack = Duration.zero}) {
    if (!connected || !daily || busy || !fit.hasRecords) return false;
    final last = lastAt;
    if (last == null) return true;
    final now = DateTime.now();
    if (slack > Duration.zero) return now.difference(last) >= slack;
    return DateTime(last.year, last.month, last.day) != DateTime(now.year, now.month, now.day);
  }

  void onLeave() {
    if (supported && due()) unawaited(run());
  }

  Future<bool> connect() => _guard(() async {
        try {
          if (await _keys.token(ask: true) == null) throw const DriveError(DriveProblem.signedOut);
        } on GoogleSignInException catch (e) {
          throw DriveError(
              e.code == GoogleSignInExceptionCode.canceled ? DriveProblem.signedOut : DriveProblem.blocked,
              e.description ?? e.code.name);
        }
        email = '';
        final who = await _drive.account();
        final found = await _drive.list();
        email = who;
        connected = true;
        files = found;
        _lastCrc = 0;
      });

  void disconnect() {
    connected = false;
    email = '';
    lastAt = null;
    _lastCrc = 0;
    files = null;
    problem = null;
    _save();
  }

  Future<bool> refresh() => _guard(() async => files = await _drive.list());

  Future<bool> run({bool force = false}) async {
    if (!supported || !connected || busy || !fit.hasRecords) return false;
    return _guard(() async {
      fit.persistNow();
      final crc = stateCrc(localSyncState());
      if (!force && crc == _lastCrc && lastAt != null) {
        lastAt = DateTime.now();
        return;
      }
      final zip = await buildBackupZip();
      if (!isValidBackupZip(zip)) throw const DriveError(DriveProblem.failed, 'backup file is damaged');
      final now = DateTime.now();
      final device = AutoBackup.instance.device;
      await _drive.upload(syncName(device, now), zip);
      lastAt = now;
      _lastCrc = crc;
      try {
        await _prune(device);
      } on DriveError catch (e) {
        debugPrint('Old Drive backups kept: $e');
      }
    });
  }

  Future<void> _prune(String device) async {
    final all = await _drive.list();
    final own = all.where((f) => f.name.startsWith('$syncPrefix$device-')).skip(keep).toList();
    for (final f in own) {
      await _drive.delete(f.id);
      all.remove(f);
    }
    files = all;
  }

  Future<bool> restore(DriveFile file) async {
    var done = false;
    final ok = await _guard(() async {
      final bytes = await _drive.download(file.id);
      if (!isValidBackupZip(bytes)) throw const DriveError(DriveProblem.failed, 'backup file is damaged');
      done = await restoreBackupZip(bytes);
      if (!done) throw const DriveError(DriveProblem.failed, 'backup could not be read');
      _lastCrc = stateCrc(localSyncState());
      lastAt = DateTime.now();
      AutoBackup.instance.forgetHistory();
    });
    return ok && done;
  }

  bool isOwn(DriveFile f) => f.name.startsWith('$syncPrefix${AutoBackup.instance.device}-');

  Future<bool> _guard(Future<void> Function() work) async {
    if (busy) return false;
    busy = true;
    problem = null;
    notifyListeners();
    try {
      await work();
    } on DriveError catch (e) {
      problem = e;
    } on GoogleSignInException catch (e) {
      problem = DriveError(DriveProblem.signedOut, e.description ?? e.code.name);
    } catch (e) {
      problem = DriveError(DriveProblem.failed, '$e');
    }
    if (problem != null) debugPrint('Drive backup: $problem');
    busy = false;
    _save();
    return problem == null;
  }
}
