import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

@visibleForTesting
bool? androidForTests;

bool get onAndroid => androidForTests ?? (!kIsWeb && Platform.isAndroid);

bool get onIOS => !kIsWeb && Platform.isIOS;

bool get onMobile => onAndroid || onIOS;
