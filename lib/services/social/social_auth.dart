import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart'
    show AuthorizationRequestDetails, ClientAuthorizationTokensForScopesParameters, GoogleSignInPlatform;
import 'package:http/http.dart' as http;

import '../google_start.dart';
import 'social_error.dart';

class SocialHosts {
  const SocialHosts({
    this.auth = 'https://identitytoolkit.googleapis.com/v1',
    this.token = 'https://securetoken.googleapis.com/v1',
    this.store = 'https://firestore.googleapis.com/v1',
  });

  final String auth;
  final String token;
  final String store;
}

typedef GoogleProof = ({String token, bool access});

abstract class SocialKeys {
  Future<GoogleProof?> googleToken();
  Future<void> leave();
}

class GoogleSilent implements Exception {
  const GoogleSilent();
}

Future<T> answered<T>(Future<T> Function() ask,
    {Duration first = const Duration(seconds: 20), Duration back = const Duration(seconds: 8)}) {
  final done = Completer<T>();
  Timer? timer;
  void wait(Duration time) {
    timer?.cancel();
    timer = Timer(time, () {
      if (!done.isCompleted) done.completeError(const GoogleSilent());
    });
  }

  final life = AppLifecycleListener(
      onStateChange: (s) => s == AppLifecycleState.resumed ? (done.isCompleted ? null : wait(back)) : timer?.cancel());
  wait(first);
  Future.sync(ask).then((v) {
    if (!done.isCompleted) done.complete(v);
  }, onError: (Object e, StackTrace s) {
    if (!done.isCompleted) done.completeError(e, s);
  });
  return done.future.whenComplete(() {
    timer?.cancel();
    life.dispose();
  });
}

class GoogleSocialKeys implements SocialKeys {
  GoogleSocialKeys({Future<String?> Function()? account, Future<String?> Function()? access})
      : _account = account ?? _askAccount,
        _access = access ?? _askAccess;

  final Future<String?> Function() _account;
  final Future<String?> Function() _access;

  static Future<String?> _askAccount() async {
    await startGoogle();
    return (await GoogleSignIn.instance.authenticate()).authentication.idToken;
  }

  static Future<String?> _askAccess() async {
    await startGoogle();
    final data = await GoogleSignInPlatform.instance.clientAuthorizationTokensForScopes(
      const ClientAuthorizationTokensForScopesParameters(
        request: AuthorizationRequestDetails(
          scopes: ['openid', 'email', 'profile'],
          userId: null,
          email: null,
          promptIfUnauthorized: true,
        ),
      ),
    );
    return data?.accessToken;
  }

  @override
  Future<GoogleProof?> googleToken() async {
    String first;
    try {
      final token = await answered(_account);
      if (token != null && token.isNotEmpty) return (token: token, access: false);
      first = 'empty';
    } on GoogleSignInException catch (e) {
      final text = e.description ?? '';
      if (e.code == GoogleSignInExceptionCode.canceled && !text.contains('reauth')) {
        throw SocialError(SocialProblem.canceled, text);
      }
      first = '${e.code.name} $text';
    } on GoogleSilent {
      first = 'no answer';
    }
    try {
      final token = await answered(_access);
      if (token != null && token.isNotEmpty) return (token: token, access: true);
      throw SocialError(SocialProblem.google, '$first / empty');
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) throw SocialError(SocialProblem.canceled, e.description ?? '');
      throw SocialError(SocialProblem.google, '$first / ${e.code.name} ${e.description ?? ''}');
    } on GoogleSilent {
      throw SocialError(SocialProblem.google, '$first / no answer');
    }
  }

  @override
  Future<void> leave() async {
    try {
      await startGoogle();
      await GoogleSignIn.instance.signOut().timeout(const Duration(seconds: 10));
    } catch (_) {}
  }
}

const kSocialWait = Duration(seconds: 20);

Future<http.Response> socialSend(Future<http.Response> Function() send) async {
  try {
    return await send().timeout(kSocialWait);
  } on TimeoutException {
    throw const SocialError(SocialProblem.offline, 'timeout');
  } on http.ClientException catch (e) {
    throw SocialError(SocialProblem.offline, e.message);
  } on SocialError {
    rethrow;
  } catch (e) {
    throw SocialError(SocialProblem.offline, '$e');
  }
}

final _secret = RegExp(r'eyJ[\w-]+(\.[\w-]+)*');

(String, String) socialFault(http.Response r) {
  final (status, text) = _socialFault(r);
  return (status, text.replaceAll(_secret, '***'));
}

(String, String) _socialFault(http.Response r) {
  try {
    var body = jsonDecode(utf8.decode(r.bodyBytes));
    if (body is List && body.isNotEmpty) body = body.first;
    final e = (body as Map)['error'];
    if (e is Map) return ('${e['status'] ?? ''}', '${e['message'] ?? ''} ${e['details'] ?? ''}');
    return ('', '$e');
  } catch (_) {
    return ('', 'HTTP ${r.statusCode}');
  }
}

class SocialAuth {
  SocialAuth({
    required this.apiKey,
    required this.http_,
    this.hosts = const SocialHosts(),
    this.onChange,
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final String apiKey;
  final http.Client http_;
  final SocialHosts hosts;
  final void Function()? onChange;
  final DateTime Function() _clock;

  String uid = '';
  String refresh = '';
  DateTime? signedAt;
  String? _id;
  DateTime? _until;
  Future<String>? _pending;

  bool get signedIn => uid.isNotEmpty && refresh.isNotEmpty;

  bool get fresh {
    final at = signedAt;
    if (at == null) return false;
    final age = _clock().difference(at);
    return !age.isNegative && age < const Duration(minutes: 4);
  }

  Future<bool> signIn(GoogleProof google, {String? expect}) async {
    final r = await socialSend(() => http_.post(
          Uri.parse('${hosts.auth}/accounts:signInWithIdp?key=$apiKey'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode({
            'postBody':
                '${google.access ? 'access_token' : 'id_token'}=${Uri.encodeQueryComponent(google.token)}&providerId=google.com',
            'requestUri': 'http://localhost',
            'returnSecureToken': true,
          }),
        ));
    if (r.statusCode != 200) throw _fault(r);
    final j = jsonDecode(utf8.decode(r.bodyBytes)) as Map;
    final who = j['localId'];
    final id = j['idToken'];
    final again = j['refreshToken'];
    if (who is! String || id is! String || again is! String) throw const SocialError(SocialProblem.failed, 'no account');
    if (expect != null && who != expect) {
      if (j['isNewUser'] == true) await _remove(id);
      throw const SocialError(SocialProblem.otherAccount);
    }
    uid = who;
    refresh = again;
    signedAt = _clock();
    _keep(id, j['expiresIn']);
    onChange?.call();
    return j['isNewUser'] == true;
  }

  void _keep(String id, Object? seconds) {
    _id = id;
    _until = _clock().add(Duration(seconds: (int.tryParse('$seconds') ?? 3600) - 300));
  }

  Future<String> token({bool renew = false}) async {
    if (!signedIn) throw const SocialError(SocialProblem.signedOut);
    final id = _id;
    final until = _until;
    if (!renew && id != null && until != null) {
      final left = until.difference(_clock());
      if (!left.isNegative && left < const Duration(hours: 2)) return id;
    }
    return _pending ??= _renew().whenComplete(() => _pending = null);
  }

  Future<String> _renew() async {
    final used = refresh;
    final r = await socialSend(() => http_.post(
          Uri.parse('${hosts.token}/token?key=$apiKey'),
          headers: const {'Content-Type': 'application/x-www-form-urlencoded'},
          body: 'grant_type=refresh_token&refresh_token=${Uri.encodeQueryComponent(used)}',
        ));
    if (r.statusCode != 200) throw _fault(r);
    final j = jsonDecode(utf8.decode(r.bodyBytes)) as Map;
    final id = j['id_token'];
    if (id is! String) throw const SocialError(SocialProblem.failed, 'no token');
    if (refresh != used) throw const SocialError(SocialProblem.signedOut);
    final next = j['refresh_token'];
    if (next is String && next.isNotEmpty) refresh = next;
    _keep(id, j['expires_in']);
    onChange?.call();
    return id;
  }

  Future<String> email() async {
    try {
      final body = (await token()).split('.')[1];
      return '${(jsonDecode(utf8.decode(base64Url.decode(base64Url.normalize(body)))) as Map)['email'] ?? ''}';
    } catch (_) {
      return '';
    }
  }

  Future<void> deleteAccount() async => _remove(await token());

  Future<void> _remove(String id) async {
    final r = await socialSend(() => http_.post(
          Uri.parse('${hosts.auth}/accounts:delete?key=$apiKey'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode({'idToken': id}),
        ));
    if (r.statusCode == 200) return;
    final (_, text) = socialFault(r);
    if (text.contains('USER_NOT_FOUND')) return;
    throw _fault(r);
  }

  void forget() {
    uid = '';
    refresh = '';
    signedAt = null;
    _id = null;
    _until = null;
  }

  static const _over = [
    'TOKEN_EXPIRED',
    'USER_DISABLED',
    'USER_NOT_FOUND',
    'INVALID_REFRESH_TOKEN',
    'INVALID_ID_TOKEN',
    'CREDENTIAL_TOO_OLD_LOGIN_AGAIN',
  ];

  SocialError _fault(http.Response r) {
    final (status, text) = socialFault(r);
    if (r.statusCode == 429 || text.contains('QUOTA_EXCEEDED') || text.contains('TOO_MANY_ATTEMPTS')) {
      return SocialError(SocialProblem.busy, text);
    }
    if (_over.any(text.contains)) return SocialError(SocialProblem.signedOut, text);
    if (r.statusCode >= 500) return SocialError(SocialProblem.offline, text);
    if (r.statusCode == 400 || r.statusCode == 403) return SocialError(SocialProblem.setup, '$status $text');
    return SocialError(SocialProblem.failed, '$status $text');
  }
}
