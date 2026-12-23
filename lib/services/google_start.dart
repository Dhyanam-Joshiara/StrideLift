import 'package:google_sign_in/google_sign_in.dart';

import '../social_config.dart';

Future<void>? _ready;

Future<void> startGoogle() => _ready ??= _start();

Future<void> _start() async {
  try {
    await GoogleSignIn.instance.initialize(serverClientId: kSocialWebClient.isEmpty ? null : kSocialWebClient);
  } catch (_) {
    _ready = null;
    rethrow;
  }
}
