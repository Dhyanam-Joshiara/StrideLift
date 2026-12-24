enum CodeProblem { empty, notNumbers, length, check }

typedef ReadCode = ({String code, CodeProblem? problem});

const _bad = (code: '', problem: CodeProblem.notNumbers);

int checkDigit(String body) {
  var sum = 0;
  for (var i = 0; i < body.length; i++) {
    final digit = body.codeUnitAt(body.length - 1 - i) - 48;
    sum += i.isEven ? digit * 3 : digit;
  }
  return (10 - sum % 10) % 10;
}

bool codeFits(String code) =>
    const {8, 12, 13, 14}.contains(code.length) &&
    RegExp(r'^\d+$').hasMatch(code) &&
    RegExp('[1-9]').hasMatch(code) &&
    checkDigit(code.substring(0, code.length - 1)) == code.codeUnitAt(code.length - 1) - 48;

String? wideUpcE(String code) {
  if (!RegExp(r'^[01]\d{7}$').hasMatch(code)) return null;
  final m = code.substring(1, 7), last = m[5];
  final body = switch (last) {
    '0' || '1' || '2' => '${m.substring(0, 2)}${last}0000${m.substring(2, 5)}',
    '3' => '${m.substring(0, 3)}00000${m.substring(3, 5)}',
    '4' => '${m.substring(0, 4)}00000${m[4]}',
    _ => '${m.substring(0, 5)}0000$last',
  };
  final wide = '${code[0]}$body${code[7]}';
  return codeFits(wide) ? wide : null;
}

String? gtinInQr(String text) {
  final link = RegExp(r'^https?://[^\s?#]+/(?:01|gtin)/(\d{8,14})(?:[/?#]|$)', caseSensitive: false).firstMatch(text) ??
      RegExp(r'^https?://\S+[?&](?:01|gtin)=(\d{8,14})(?:[&#]|$)', caseSensitive: false).firstMatch(text) ??
      RegExp(r'^(?:\]Q3|\]d2)?\u001d?\(?01\)?(\d{14})').firstMatch(text);
  return link?.group(1);
}

String _settled(String code) {
  if (code.length == 12) return '0$code';
  if (code.length != 14 || code[0] != '0') return code;
  return code.startsWith('000000') ? code.substring(6) : code.substring(1);
}

ReadCode readBarcode(String raw, {String format = ''}) {
  var text = raw.trim();
  if (text.isEmpty) return (code: '', problem: CodeProblem.empty);
  if (format == 'QR_CODE' || text.toLowerCase().startsWith('http')) {
    final found = gtinInQr(text);
    if (found == null) return _bad;
    text = found;
  }
  text = text.replaceAll(RegExp(r'[\s-]'), '');
  if (!RegExp(r'^\d+$').hasMatch(text)) return _bad;
  if (!const {8, 12, 13, 14}.contains(text.length)) return (code: text, problem: CodeProblem.length);
  if (text.length == 8 && (format == 'UPC_E' || (format.isEmpty && (text[0] == '0' || !codeFits(text))))) {
    final wide = wideUpcE(text);
    if (wide != null) return (code: _settled(wide), problem: null);
    if (format == 'UPC_E') return (code: text, problem: CodeProblem.check);
  }
  if (!codeFits(text)) return (code: text, problem: CodeProblem.check);
  return (code: _settled(text), problem: null);
}
