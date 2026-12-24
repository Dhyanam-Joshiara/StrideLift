const _pain = r'(?:pain(?:s|ful|fully|ed|ing)?|hurts?|hurting|aches?|aching|injur\w*|sprain\w*|twinge\w*)';
const _nahi = r'(?:nahi+n?|nahee?n?|nai|nhi+n?)';
const _nahin = '(?:नहीं|नही|नहि)';
const _dard = r'(?:dard|dukh\w*|chot|moch|tak+l[ie]+f)';
const _dardin = '(?:दर्द|दुख|दुःख|चोट|मोच|तकलीफ|तकलीफ़)';

final _fine = [
  RegExp('\\b(?:no|without|zero)\\s+(?:\\w+\\s+)?$_pain\\b'),
  RegExp('\\b(?:not|never|\\w+n\'?t|stopped)\\s+(?:any|in|really|feel|have|even)?\\s*(?:any\\s+)?$_pain\\b'),
  RegExp('\\b$_pain[\\s-]*(?:free|(?:is\\s+|has\\s+)?gone)\\b'),
  RegExp('\\b(?:bina|bagair)\\s+(?:kisi\\s+)?$_dard\\b'),
  RegExp('\\b$_dard\\s+(?:bilkul\\s+|abhi\\s+|ab\\s+)?$_nahi\\b(?!\\s+(?:ja|gay|gya))'),
  RegExp('\\b$_nahi\\s+$_dard\\b'),
  RegExp('बिना\\s+(?:किसी\\s+)?$_dardin'),
  RegExp('$_dardin\\S*\\s+(?:बिल्कुल\\s+|बिलकुल\\s+|अभी\\s+|अब\\s+)?$_nahin(?!\\S)(?!\\s+(?:जा|गय))'),
  RegExp('$_nahin\\s+$_dardin'),
];

final _hurts = RegExp('\\b(?:$_pain|$_dard)\\b|$_dardin');

bool mentionsPain(String note) {
  if (note.trim().isEmpty) return false;
  var text = note.toLowerCase().replaceAll('’', "'");
  for (final fine in _fine) {
    text = text.replaceAll(fine, ' ');
  }
  return _hurts.hasMatch(text);
}
