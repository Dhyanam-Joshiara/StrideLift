import 'package:flutter/foundation.dart' show visibleForTesting;

const bool kEnglishOnly = true;

@visibleForTesting
bool? englishOnlyForTests;

bool get englishOnly => englishOnlyForTests ?? kEnglishOnly;
