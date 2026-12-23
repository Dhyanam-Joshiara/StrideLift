final _breaks = RegExp(r'[^\p{L}\p{N}\p{M}]+', unicode: true);

List<String> splitWords(String folded) => [for (final w in folded.split(_breaks)) if (w.isNotEmpty) w];

bool oneSlip(String a, String b) {
  final gap = a.length - b.length;
  if (a.length < 4 || b.length < 4 || gap.abs() > 1) return false;
  var i = 0;
  final least = gap > 0 ? b.length : a.length;
  while (i < least && a.codeUnitAt(i) == b.codeUnitAt(i)) {
    i++;
  }
  if (gap > 0) return a.substring(i + 1) == b.substring(i);
  if (gap < 0) return a.substring(i) == b.substring(i + 1);
  if (i >= a.length - 1) return true;
  if (a.substring(i + 1) == b.substring(i + 1)) return true;
  return a[i] == b[i + 1] && a[i + 1] == b[i] && a.substring(i + 2) == b.substring(i + 2);
}

const wholeWord = 0;
const wordStart = 1;
const insideWord = 2;
const slipWord = 3;

int? nearness(String typed, List<String> words, {bool slips = false}) {
  int? best;
  for (final w in words) {
    if (w == typed) return wholeWord;
    if (w.startsWith(typed)) {
      best = wordStart;
    } else if (best != wordStart && w.contains(typed)) {
      best = insideWord;
    } else if (slips && best == null && oneSlip(typed, w)) {
      best = slipWord;
    }
  }
  return best;
}

const kFoodSpellings = <String, List<String>>{
  'dal': ['daal', 'dahl', 'dhal', 'dhall', 'dall', 'daalu'],
  'sabzi': ['sabji', 'subzi', 'subji', 'sabjee', 'sabzee', 'sabjhi'],
  'chapati': ['chapathi', 'chappati', 'chapatti', 'chappathi', 'chapathy', 'chapaathi'],
  'roti': ['rotti', 'rotli', 'rotis'],
  'phulka': ['fulka', 'pulka', 'phulke', 'fulke'],
  'paneer': ['panner', 'panir', 'paner', 'pannir', 'panneer'],
  'chawal': ['chaval', 'chaawal', 'chawl', 'bhat', 'bhaat'],
  'dahi': ['dahee', 'dhahi', 'curd', 'curds', 'thayir', 'perugu'],
  'yogurt': ['yoghurt', 'yoghourt', 'yogourt', 'yoghurts'],
  'idli': ['idly', 'idlee', 'iddli', 'iddly', 'idlis', 'idlies'],
  'dosa': ['dosai', 'dosha', 'dhosa', 'thosai', 'dosas'],
  'sambar': ['sambhar', 'sambaar', 'saambar', 'sambhaar'],
  'rasam': ['rasum', 'saaru', 'chaaru'],
  'poha': ['pohe', 'pohay', 'pauha', 'aval', 'avalakki', 'chivda'],
  'paratha': ['parantha', 'parotta', 'pratha', 'parathas', 'paranthas', 'prantha'],
  'puri': ['poori', 'pooris', 'puris', 'poorie'],
  'bhatura': ['bhature', 'bhatoora', 'bhatoore', 'batura'],
  'chole': ['chhole', 'cholay', 'chholay', 'chola'],
  'chana': ['channa', 'chanaa', 'chhana'],
  'rajma': ['rajmah', 'razma', 'rajmaa'],
  'khichdi': ['khichri', 'kichdi', 'kichadi', 'khichadi', 'kitchari', 'khichuri'],
  'biryani': ['biriyani', 'briyani', 'biriani', 'biryanis'],
  'pulao': ['pulav', 'pilaf', 'pulaav', 'pilau', 'pallav'],
  'halwa': ['halva', 'haluwa', 'halua', 'sheera'],
  'sooji': ['suji', 'soojee'],
  'rava': ['rawa'],
  'jamun': ['jamoon', 'jamuns'],
  'samosa': ['samoosa', 'samosas', 'singara'],
  'pakora': ['pakoda', 'pakodi', 'pakode', 'pakore', 'pakoras', 'bhajiya', 'bhajji'],
  'vada': ['wada', 'vadai', 'bada', 'wadas'],
  'bhaji': ['bhajee'],
  'pav': ['pao', 'paav'],
  'golgappa': ['golgappe', 'golgappas', 'panipuri', 'puchka', 'phuchka', 'gupchup'],
  'lassi': ['lassie', 'lasi'],
  'chaas': ['chaach', 'chhaas', 'chhachh', 'chaachh', 'mattha', 'buttermilk'],
  'chai': ['chay', 'chaye', 'chaai', 'tea'],
  'coffee': ['cofee', 'kaapi', 'kapi'],
  'kheer': ['khir', 'payasam', 'payesh'],
  'bhindi': ['bhendi', 'okra', 'vendakkai', 'ladyfinger'],
  'aloo': ['alu', 'aaloo', 'aalu', 'allu'],
  'gobi': ['gobhi', 'ghobi', 'gobee'],
  'palak': ['paalak', 'palakh'],
  'matar': ['mutter', 'mattar', 'muttar', 'mater', 'mutar'],
  'baingan': ['baigan', 'bengan', 'brinjal', 'began'],
  'bharta': ['bhartha', 'bartha', 'barta'],
  'kadhi': ['kadi', 'karhi', 'kadhee'],
  'kadai': ['kadhai', 'karahi', 'kadahi'],
  'keema': ['kheema', 'qeema', 'kima'],
  'mutton': ['gosht', 'mutten'],
  'chicken': ['murg', 'murgh', 'chiken', 'chikan', 'murgi'],
  'egg': ['anda', 'ande', 'eggs', 'mutta'],
  'fish': ['machli', 'machhli', 'macchi', 'meen'],
  'prawn': ['jhinga', 'prawns', 'jheenga'],
  'thepla': ['tepla', 'thepala'],
  'dhokla': ['dokla', 'khaman'],
  'chilla': ['cheela', 'chila', 'chilas', 'puda'],
  'upma': ['uppma', 'upuma', 'uppuma', 'upama'],
  'uttapam': ['uthappam', 'uttappam', 'oothappam', 'uttapa'],
  'raita': ['rayta', 'raitha', 'rayata'],
  'papad': ['papadam', 'pappad', 'appalam', 'poppadom', 'pappadam'],
  'ladoo': ['laddu', 'laddoo', 'ladu', 'laddus', 'ladoos'],
  'barfi': ['burfi', 'burfee', 'barfee'],
  'jalebi': ['jilebi', 'jalebee', 'jilapi'],
  'rasgulla': ['rosogolla', 'rasagola', 'rasogolla', 'rasagulla'],
  'makhani': ['makhni', 'makkhani'],
  'tadka': ['tarka', 'tadaka'],
  'besan': ['bessan'],
  'moong': ['mung', 'mong'],
  'masoor': ['masur', 'massoor'],
  'pongal': ['pongali'],
  'ramen': ['maggi', 'maggie', 'yippee'],
  'ghee': ['ghi'],
  'milk': ['doodh', 'dudh'],
  'banana': ['kela'],
  'apple': ['seb'],
  'mango': ['aam'],
  'grapes': ['angoor'],
  'papaya': ['papita'],
  'guava': ['amrood', 'amrud', 'peru'],
  'pomegranate': ['anar'],
  'almonds': ['badam', 'badaam'],
  'cashew': ['kaju', 'kaaju'],
  'walnuts': ['akhrot'],
  'peanuts': ['moongphali', 'mungfali', 'groundnut', 'groundnuts'],
  'raisins': ['kishmish'],
  'dates': ['khajur', 'khajoor'],
  'cucumber': ['kheera', 'khira'],
  'tomato': ['tamatar'],
  'onion': ['pyaz', 'pyaaz', 'kanda'],
  'carrot': ['gajar'],
};

final Map<String, List<String>> _spellings = () {
  final out = <String, List<String>>{};
  for (final e in kFoodSpellings.entries) {
    for (final v in e.value) {
      (out[v] ??= []).add(e.key);
    }
  }
  return out;
}();

List<String> spellingsOf(String typed) {
  final exact = _spellings[typed];
  if (exact != null) return [typed, ...exact];
  if (typed.length < 4) return [typed];
  return {
    typed,
    for (final e in _spellings.entries)
      if (e.key.startsWith(typed)) ...e.value,
  }.toList();
}
