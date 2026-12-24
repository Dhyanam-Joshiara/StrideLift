part of '../nutrition_screen.dart';

enum _ScanWay { camera, type, photo, settings }

Future<String?> scanCode(BuildContext context) async {
  if (!PackScanner.supported) return _typeCode(context);
  var state = await PackScanner.state();
  if (!context.mounted) return null;
  var refusals = 0;
  _ScanWay? way = _ScanWay.camera;
  if (!state.camera) {
    way = await _scanWays(context);
  } else if (!state.allowed) {
    way = await _scanIntro(context);
  }
  while (way != null) {
    if (!context.mounted) return null;
    switch (way) {
      case _ScanWay.camera:
        if (!state.allowed) {
          final said = await PackScanner.ask();
          if (!context.mounted) return null;
          if (said != CameraAnswer.allowed) {
            refusals++;
            way = await _scanWays(context, refused: true, blocked: said == CameraAnswer.blocked || refusals > 1);
            continue;
          }
          state = (camera: true, allowed: true);
        }
        final gc = context.gc;
        final r = await PackScanner.scan({
          'title': t.scannerTitle,
          'hint': t.packFrameHint,
          'light': t.packLight,
          'type': t.packType,
          'photo': t.packPhoto,
          'close': t.recapClose,
          'noProduct': t.packQrNo,
          'accent': gc.accent.toARGB32(),
          'onAccent': gc.onEmber.toARGB32(),
        });
        if (!context.mounted) return null;
        switch (r.end) {
          case ScanEnd.closed:
            return null;
          case ScanEnd.type:
            way = _ScanWay.type;
          case ScanEnd.photo:
            way = _ScanWay.photo;
          case ScanEnd.failed:
            way = await _scanWays(context);
          case ScanEnd.code:
            final read = readBarcode(r.text, format: r.format);
            if (read.problem == null) return read.code;
            _scanToast(context, t.packBadCode);
            way = await _scanWays(context, camera: true);
        }
      case _ScanWay.type:
        return _typeCode(context);
      case _ScanWay.photo:
        final XFile? file;
        try {
          file = await ImagePicker().pickImage(source: ImageSource.gallery);
        } catch (_) {
          return null;
        }
        if (file == null || !context.mounted) return null;
        final found = await PackScanner.readPhoto(file.path);
        if (!context.mounted) return null;
        final read = found == null ? null : readBarcode(found.text, format: found.format);
        if (read != null && read.problem == null) return read.code;
        _scanToast(context, t.packPhotoNone, t.packPhotoNoneHint);
        way = await _scanWays(context, camera: state.allowed);
      case _ScanWay.settings:
        await AppSettings.openAppSettings();
        return null;
    }
  }
  return null;
}

void _scanToast(BuildContext context, String title, [String? hint]) => showNotchToast(context, title,
    subtitle: hint, icon: PhosphorIconsRegular.barcode, accent: context.gc.warn);

Widget _packMark(GymColors gc, IconData icon) => Center(
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
        child: Icon(icon, size: 30, color: gc.text),
      ),
    );

Widget _packText(GymColors gc, String text) => Text(text,
    textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45));

Future<_ScanWay?> _scanIntro(BuildContext context) => _sheet<_ScanWay>(context, (sheet) {
      final gc = sheet.gc;
      return _sheetFrame(sheet, [
        _packMark(gc, PhosphorIconsRegular.barcode),
        const SizedBox(height: 14),
        SheetTitle(t.scannerTitle, subtitle: t.scannerKicker),
        const SizedBox(height: 14),
        _packText(gc, t.scannerBody),
        const SizedBox(height: 22),
        PrimaryButton(label: t.scannerGet, onTap: () => Navigator.of(sheet).pop(_ScanWay.camera)),
        const SizedBox(height: 10),
        GhostButton(
            label: t.packType,
            icon: PhosphorIconsRegular.numpad,
            onTap: () => Navigator.of(sheet).pop(_ScanWay.type)),
      ]);
    });

Future<_ScanWay?> _scanWays(BuildContext context, {bool refused = false, bool blocked = false, bool camera = false}) =>
    _sheet<_ScanWay>(context, (sheet) {
      final gc = sheet.gc;
      void go(_ScanWay way) => Navigator.of(sheet).pop(way);
      return _sheetFrame(sheet, [
        _packMark(gc, PhosphorIconsRegular.barcode),
        const SizedBox(height: 14),
        SheetTitle(camera ? t.scannerTitle : t.packNoCamera, subtitle: camera ? null : t.packNoCameraHint),
        const SizedBox(height: 18),
        OptionGroup([
          if (camera) OptionItem(t.scannerGet, icon: PhosphorIconsRegular.camera, onTap: () => go(_ScanWay.camera)),
          OptionItem(t.packType, icon: PhosphorIconsRegular.numpad, onTap: () => go(_ScanWay.type)),
          OptionItem(t.packPhoto, icon: PhosphorIconsRegular.image, onTap: () => go(_ScanWay.photo)),
          if (refused && !blocked)
            OptionItem(t.packAllowCamera, icon: PhosphorIconsRegular.camera, onTap: () => go(_ScanWay.camera)),
          if (blocked)
            OptionItem(t.packPhoneSettings, icon: PhosphorIconsRegular.gear, onTap: () => go(_ScanWay.settings)),
        ]),
      ]);
    });

Future<String?> _typeCode(BuildContext context) => _sheet<String>(context, (_) => const _TypeCode());

class _TypeCode extends StatefulWidget {
  const _TypeCode();

  @override
  State<_TypeCode> createState() => _TypeCodeState();
}

class _TypeCodeState extends State<_TypeCode> {
  final _code = TextEditingController();
  String _problem = '';

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  void _go() {
    final read = readBarcode(_code.text);
    if (read.problem == null) return Navigator.of(context).pop(read.code);
    HapticFeedback.heavyImpact();
    setState(() => _problem = switch (read.problem!) {
          CodeProblem.empty || CodeProblem.length => t.packBadLength,
          CodeProblem.notNumbers => t.packBadCode,
          CodeProblem.check => t.packBadCheck,
        });
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return _sheetFrame(
      context,
      [
        SheetTitle(t.packType, subtitle: t.packTypeHint),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: gc.bgRaised2,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: _problem.isEmpty ? Colors.transparent : gc.warn),
          ),
          child: TextField(
            controller: _code,
            autofocus: true,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9 -]')),
              LengthLimitingTextInputFormatter(20),
            ],
            onChanged: (_) => _problem.isEmpty ? null : setState(() => _problem = ''),
            onSubmitted: (_) => _go(),
            style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, letterSpacing: 1.2),
            cursorColor: gc.accent,
            decoration: InputDecoration(
              isDense: true,
              border: InputBorder.none,
              hintText: '8901234567894',
              hintStyle: AppTheme.f(22, weight: FontWeight.w600, color: gc.textTertiary, letterSpacing: 1.2),
            ),
          ),
        ),
        if (_problem.isNotEmpty) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(_problem,
                textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.warn, height: 1.35)),
          ),
        ],
        const SizedBox(height: 6),
      ],
      footer: PrimaryButton(label: t.packTypeGo, onTap: _go),
    );
  }
}

Future<FoodItem?> packFor(BuildContext context, String code) async {
  final known = fit.foodByCode(code);
  if (known != null) {
    fit.dropWaitingCode(code);
    return known;
  }
  return _sheet<FoodItem>(context, (_) => _PackSearch(code));
}

Future<bool> openPack(BuildContext context, String code, Meal meal,
    {ValueChanged<FoodEntry>? onPick, FoodLogged? onLogged, bool cooking = false}) async {
  final food = await packFor(context, code);
  if (food == null || !context.mounted) return false;
  final done = await showLogFoodSheet(context, food, meal, onPick: onPick, onLogged: onLogged, cooking: cooking);
  return done == true;
}

Future<void> scanAndLog(BuildContext context, {Meal? meal}) async {
  final to = meal ?? fit.openMeal;
  while (true) {
    if (!context.mounted) return;
    final code = await scanCode(context);
    if (code == null || !context.mounted) return;
    (FoodEntry, String)? added;
    await openPack(context, code, to, onLogged: (e, amount) => added = (e, amount));
    final now = added;
    if (now == null || !context.mounted) return;
    HapticFeedback.lightImpact();
    final again = await _sheet<bool>(context, (_) => _PackAdded(entry: now.$1, amount: now.$2));
    if (again != true) return;
  }
}

class _PackAdded extends StatelessWidget {
  const _PackAdded({required this.entry, required this.amount});

  final FoodEntry entry;
  final String amount;

  @override
  Widget build(BuildContext context) => _sheetFrame(context, [
        _packMark(context.gc, PhosphorIconsRegular.checkCircle),
        const SizedBox(height: 14),
        SheetTitle(t.loggedToast(mealInSentence(entry.meal)), subtitle: '${entry.name}\n$amount'),
        const SizedBox(height: 20),
        PrimaryButton(label: t.done, onTap: () => Navigator.of(context).pop(false)),
        const SizedBox(height: 10),
        GhostButton(
            label: t.packAnother, icon: PhosphorIconsRegular.barcode, onTap: () => Navigator.of(context).pop(true)),
        LinkButton(t.undo, color: context.gc.textSecondary, onTap: () {
          fit.removeEntry(entry.id);
          Navigator.of(context).pop(false);
        }),
      ]);
}

class _PackSearch extends StatefulWidget {
  const _PackSearch(this.code);

  final String code;

  @override
  State<_PackSearch> createState() => _PackSearchState();
}

class _PackSearchState extends State<_PackSearch> {
  bool _busy = false;
  PackResult? _result;

  @override
  void initState() {
    super.initState();
    if (fit.packLookup && fit.packLookupAsked) WidgetsBinding.instance.addPostFrameCallback((_) => _look());
  }

  Future<void> _look() async {
    if (_busy || !mounted) return;
    setState(() => _busy = true);
    final r = await PackLookup.instance.find(widget.code);
    if (!mounted) return;
    if (r.find == PackFind.found) return Navigator.of(context).pop(r.food);
    setState(() {
      _busy = false;
      _result = r;
    });
  }

  void _allow(bool on) {
    fit.setPackLookup(on);
    if (on) {
      _look();
    } else {
      setState(() {});
    }
  }

  Future<void> _own() async {
    final food = await showPackForm(context, widget.code, from: _result?.food);
    if (food != null && mounted) Navigator.of(context).pop(food);
  }

  (IconData, String, String) get _words {
    final r = _result;
    if (r == null) {
      return fit.packLookupAsked
          ? (PhosphorIconsRegular.package, t.packOff, t.packOffBody)
          : (PhosphorIconsRegular.globeSimple, t.packAskTitle, t.packAskBody);
    }
    return switch (r.find) {
      PackFind.noNumbers => (
          PhosphorIconsRegular.package,
          t.packNoNumbers,
          t.packNoNumbersBody((r.food?.name ?? '').isEmpty ? t.packNoName(widget.code) : r.food!.name)
        ),
      PackFind.offline => (PhosphorIconsRegular.wifiSlash, t.packOffline, t.packLaterBody),
      PackFind.slow => (PhosphorIconsRegular.hourglassMedium, t.packSlow, t.packLaterBody),
      PackFind.busy => (PhosphorIconsRegular.hourglassMedium, t.packBusy, t.packLaterBody),
      PackFind.many => (PhosphorIconsRegular.hourglassMedium, t.packMany, t.packLaterBody),
      PackFind.damaged => (PhosphorIconsRegular.warningCircle, t.packDamaged, t.packLaterBody),
      _ => (PhosphorIconsRegular.package, t.packUnknown, t.packUnknownBody),
    };
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final code = Text(t.packCode(widget.code),
        textAlign: TextAlign.center, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary));
    final waiting = _busy || (_result == null && fit.packLookup && fit.packLookupAsked);
    if (waiting) {
      return _sheetFrame(context, [
        const SizedBox(height: 14),
        Center(
          child: SizedBox(
              width: 34, height: 34, child: CircularProgressIndicator(strokeWidth: 2.6, color: gc.accent)),
        ),
        const SizedBox(height: 18),
        Semantics(liveRegion: true, child: SheetTitle(t.packLooking)),
        const SizedBox(height: 6),
        code,
        const SizedBox(height: 18),
        Center(child: LinkButton(t.cancel, color: gc.textSecondary, onTap: () => Navigator.of(context).pop())),
      ]);
    }
    final (icon, title, body) = _words;
    final asking = _result == null && !fit.packLookupAsked;
    final again = const {PackFind.offline, PackFind.slow, PackFind.busy, PackFind.many, PackFind.damaged}.contains(_result?.find);
    return _sheetFrame(context, [
      _packMark(gc, icon),
      const SizedBox(height: 14),
      Semantics(liveRegion: true, child: SheetTitle(title)),
      const SizedBox(height: 8),
      _packText(gc, body),
      const SizedBox(height: 8),
      code,
      const SizedBox(height: 20),
      if (asking) ...[
        PrimaryButton(label: t.packAskYes, onTap: () => _allow(true)),
        const SizedBox(height: 10),
        GhostButton(label: t.packAskNo, icon: PhosphorIconsRegular.prohibit, onTap: () => _allow(false)),
      ] else ...[
        PrimaryButton(label: t.packAddOwn, onTap: _own),
        const SizedBox(height: 10),
        if (again)
          GhostButton(label: t.socTryAgain, icon: PhosphorIconsRegular.arrowClockwise, onTap: _look)
        else if (_result == null)
          GhostButton(label: t.packSwitchOn, icon: PhosphorIconsRegular.globeSimple, onTap: () => _allow(true)),
      ],
    ]);
  }
}

String _waitText(String why) => switch (why) {
      WaitingCode.unknownWhy => t.packWaitUnknown,
      'offline' => t.packWaitOffline,
      'slow' => t.packWaitSlow,
      'busy' => t.packWaitBusy,
      'many' => t.packWaitMany,
      'damaged' => t.packWaitDamaged,
      _ => t.packWaiting,
    };

String _waitDay(DateTime at) {
  final day = dayOf(at), today = todayDate();
  if (day == today) return t.nutritionToday;
  return day == shiftDays(today, -1) ? t.nutritionYesterday : t.shortDate(day);
}

class _WaitingPacks extends StatelessWidget {
  const _WaitingPacks({required this.onOpen});

  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 18),
      _kicker(gc, t.packWaitTitle.toUpperCase()),
      const SizedBox(height: 6),
      for (final w in fit.waitingCodes.take(5))
        Row(children: [
          Expanded(
            child: Semantics(
              button: true,
              child: Pressable(
                scale: 0.98,
                onTap: () => onOpen(w.code),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 48),
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(children: [
                    Icon(PhosphorIconsRegular.barcode, size: 20, color: gc.textSecondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                        Text(fit.foodByCode(w.code)?.name ?? w.code,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                        Text(
                            _detailOf([
                              if (w.at case final at?) _waitDay(at),
                              fit.foodByCode(w.code) != null ? t.packWaitFound : _waitText(w.why),
                            ]),
                            style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          ),
          Semantics(
            button: true,
            label: t.packForget(w.code),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => fit.dropWaitingCode(w.code),
              child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 14, color: gc.textTertiary)),
            ),
          ),
        ]),
    ]);
  }
}

String packUnitText(FoodPortion portion, double n, {bool liquid = false}) {
  final unit = portion.name, count = quarterText(n), many = n > 1;
  if (unit == kPackUnit) {
    if (n == 0.5) return t.packHalf;
    return n == 1 ? t.packWhole : '$count ${t.packUnitPack.toLowerCase()}${many ? 's' : ''}';
  }
  if (unit == kSingleUnit) return '$count ${t.packUnitSingle.toLowerCase()}${many ? 's' : ''}';
  if (unit == kServingUnit) {
    if (portion.grams > 0) return _amount(portion.grams * n, liquid);
    return '$count ${t.packUnitPortion.toLowerCase()}${many ? 's' : ''}';
  }
  final piece = piecesOf(unit, n);
  if (piece != null) return '$count $piece';
  return n == 1 ? (RegExp(r'\d').hasMatch(unit) ? unit : '1 $unit') : t.packTimes(count, unit);
}

String packUnitName(String unit) => switch (unit) {
      kPackUnit => t.packUnitPack,
      kSingleUnit => t.packUnitSingle,
      kServingUnit => t.packUnitPortion,
      _ => _capital(unit),
    };

String _capital(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

List<String> missingNames(Set<String> missing) => [
      if (fit.showEnergy && missing.contains('k')) t.kcalLabel.toLowerCase(),
      if (missing.contains('p')) t.macroProtein.toLowerCase(),
      if (missing.contains('c')) t.macroCarbs.toLowerCase(),
      if (missing.contains('f')) t.macroFat.toLowerCase(),
      if (missing.contains('fi')) t.fiberLabel.toLowerCase(),
      if (missing.contains('su')) t.sugarLabel.toLowerCase(),
      if (missing.contains('na')) t.sodiumLabel.toLowerCase(),
      if (missing.contains('sa')) t.fatSaturated.toLowerCase(),
    ];

typedef NumbersFilled = void Function(Set<String> ids, FoodItem now, List<FoodItem> before);

Future<void> offerNumbers(BuildContext context, FoodItem now, List<FoodItem> before) async {
  final ids = {now.id, for (final f in before) f.id};
  final count = fit.useNumbers(ids, now, before: before, dry: true);
  if (count == 0 || !context.mounted) return;
  final yes = await askConfirm(context,
      title: t.packUpdateTitle, body: t.packUpdateBody(count), confirmLabel: t.packUpdateYes, cancelLabel: t.packUpdateNo);
  if (!yes) return;
  final back = fit.rememberNumbers();
  fit.useNumbers(ids, now, before: before);
  if (!context.mounted) return;
  showNotchToast(context, t.packUpdated,
      subtitle: now.name, icon: PhosphorIconsFill.checkCircle, accent: context.gc.sage, action: t.undo, onTap: back);
}

List<FoodEntry> _gapFoods(Iterable<FoodEntry> entries, Set<String> keys) {
  final seen = <String>{};
  return [
    for (final e in entries)
      for (final l in e.leaves)
        if (l.per.missing.any(keys.contains) && seen.add(l.foodId.isEmpty ? l.name : l.foodId)) l,
  ];
}

class _GapNote extends StatelessWidget {
  const _GapNote(this.entries, {this.keys = const {'k', 'p', 'c', 'f'}, this.onFilled, this.center = false});

  final List<FoodEntry> entries;
  final Set<String> keys;
  final NumbersFilled? onFilled;
  final bool center;

  @override
  Widget build(BuildContext context) {
    final shown = {...keys}..removeWhere((k) => k == 'k' && !fit.showEnergy);
    final foods = shown.isEmpty ? const <FoodEntry>[] : _gapFoods(entries, shown);
    if (foods.isEmpty) return const SizedBox.shrink();
    final gc = context.gc;
    final alone = entries.length == 1 && !entries.single.isDish;
    final names = missingNames({for (final f in foods) ...f.per.missing.intersection(shown)});
    return Semantics(
      button: true,
      hint: t.gapFill,
      child: Pressable(
        scale: 0.98,
        onTap: () => _sheet<void>(context, (_) => _GapSheet(entries, shown, onFilled)),
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: EdgeInsets.fromLTRB(center ? 8 : 4, 12, center ? 8 : 4, 0),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(PhosphorIconsBold.question, size: 15, color: gc.textSecondary)),
            const SizedBox(width: 8),
            Expanded(
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: '${alone ? t.packMissing(names.join(', ')) : t.gapNote(foods.length, names.join(', '))} '),
                  TextSpan(text: t.gapFill.replaceAll(' ', '\u00a0'), style: TextStyle(color: gc.accent, fontWeight: FontWeight.w800)),
                ]),
                style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.35),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _GapSheet extends StatefulWidget {
  const _GapSheet(this.entries, this.keys, this.onFilled);

  final List<FoodEntry> entries;
  final Set<String> keys;
  final NumbersFilled? onFilled;

  @override
  State<_GapSheet> createState() => _GapSheetState();
}

class _GapSheetState extends State<_GapSheet> {
  late final List<FoodEntry> _foods = _gapFoods(widget.entries, widget.keys);

  void _done(FoodEntry e) {
    if (!mounted) return;
    setState(() => _foods.remove(e));
    if (_foods.isEmpty && (ModalRoute.isCurrentOf(context) ?? false)) Navigator.of(context).pop();
  }

  Future<void> _fill(FoodEntry e) async {
    final food = fit.currentFood(e.foodId);
    final code = food?.code ?? (e.foodId.startsWith(kPackPrefix) ? e.foodId.substring(kPackPrefix.length) : '');
    final start = food ?? FoodItem(id: e.foodId, name: e.name, grams: e.grams, liquid: e.liquid, macros: e.per, code: code);
    if (food == null && code.isEmpty) {
      await showEntryValuesSheet(context, e, onSave: (per) {
        final now = FoodItem(id: e.foodId, name: e.name, grams: e.grams, liquid: e.liquid, macros: per);
        if (e.foodId.isEmpty) {
          fit.editEntryValues(e.id, name: e.name, per: per);
        } else {
          fit.useNumbers({e.foodId}, now, before: [start]);
        }
        widget.onFilled?.call({e.foodId}, now, [start]);
        _done(e);
      });
      return;
    }
    final before = [start, ...fit.numbersBefore(code)];
    final FoodItem? now;
    if (code.isEmpty) {
      now = await showFoodEditor(context, food: food);
    } else {
      now = await showPackForm(context, code, from: start, fix: true);
    }
    if (now == null) return;
    final ids = {now.id, for (final f in before) f.id};
    widget.onFilled?.call(ids, now, before);
    if (mounted) await offerNumbers(context, now, before);
    _done(e);
  }

  @override
  Widget build(BuildContext context) => _sheetFrame(context, [
        SheetTitle(t.gapTitle, subtitle: t.gapHint),
        const SizedBox(height: 16),
        OptionGroup([
          for (final e in _foods)
            OptionItem(
              e.name.isEmpty ? t.quickAdd : e.name,
              icon: PhosphorIconsRegular.pencilSimple,
              detail: t.gapRow(missingNames(e.per.missing.intersection(widget.keys)).join(', ')),
              onTap: () => _fill(e),
            ),
        ]),
      ]);
}

class _PackNotes extends StatelessWidget {
  const _PackNotes({required this.food, required this.onFix});

  final FoodItem food;
  final VoidCallback onFix;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final gaps = missingNames(food.missing.intersection(kPackNumbers.toSet()));
    Widget note(IconData icon, Color color, String text) => Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Padding(padding: const EdgeInsets.only(top: 1), child: Icon(icon, size: 15, color: color)),
            const SizedBox(width: 8),
            Expanded(child: Text(text, style: AppTheme.f(12.5, weight: FontWeight.w600, color: color, height: 1.35))),
          ]),
        );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (food.odd) note(PhosphorIconsBold.warningCircle, gc.warn, t.packOdd),
      if (gaps.isNotEmpty) note(PhosphorIconsBold.question, gc.textSecondary, t.packMissing(gaps.join(', '))),
      Wrap(alignment: WrapAlignment.center, crossAxisAlignment: WrapCrossAlignment.center, children: [
        if (food.isPack)
          LinkButton(t.packSource, size: 12, color: gc.textTertiary, onTap: () async {
            try {
              await launchUrl(Uri.parse(PackLookup.pageOf(food.code)), mode: LaunchMode.externalApplication);
            } catch (_) {}
          })
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(t.packSourceOwn, style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textTertiary)),
          ),
        LinkButton(t.packWrong, onTap: onFix),
      ]),
    ]);
  }
}

Future<FoodItem?> showPackForm(BuildContext context, String code, {FoodItem? from, bool fix = false}) =>
    _sheet<FoodItem>(context, (_) => _PackForm(code: code, from: from, fix: fix), keep: true);

class _PackForm extends StatefulWidget {
  const _PackForm({required this.code, this.from, this.fix = false});

  final String code;
  final FoodItem? from;
  final bool fix;

  @override
  State<_PackForm> createState() => _PackFormState();
}

class _PackFormState extends State<_PackForm> {
  FoodItem? get _from => widget.from;

  late final Macros _old = switch (_from) {
    final f? when f.byWeight => f.macros * (100 / f.grams),
    final f? => f.macros,
    _ => Macros.zero,
  };
  late bool _portion = _from?.byWeight == false;
  late bool _liquid = _from?.liquid ?? false;
  late final _name = TextEditingController(text: _from?.name ?? '');
  late final _kcal = TextEditingController(text: _known('k', fit.energyOf(_old.kcal).toDouble()));
  late final _p = TextEditingController(text: _known('p', _old.protein));
  late final _c = TextEditingController(text: _known('c', _old.carbs));
  late final _f = TextEditingController(text: _known('f', _old.fat));
  late final _size = TextEditingController(text: _seed(_ownPortion?.grams ?? 0));
  String _problem = '';

  List<TextEditingController> get _numbers => [_kcal, _p, _c, _f];

  List<TextEditingController> get _all => [_name, ..._numbers, _size];

  FoodPortion? get _ownPortion {
    for (final p in _from?.portions ?? const <FoodPortion>[]) {
      if (p.name != kPackUnit && p.name != kSingleUnit) return p;
    }
    return null;
  }

  bool _knew(String key) => _from?.missing.contains(key) == false;

  String _known(String key, double v) => _knew(key) ? fmt((v * 10).round() / 10) : '';

  @override
  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
    super.dispose();
  }

  void _setPortion(bool on) {
    if (on == _portion) return;
    HapticFeedback.selectionClick();
    final size = _read(_size);
    if (size > 0) {
      for (final c in _numbers) {
        if (c.text.trim().isNotEmpty) c.text = fmt((_read(c) * (on ? size / 100 : 100 / size) * 10).round() / 10);
      }
    }
    setState(() => _portion = on);
  }

  bool _filled(TextEditingController c) => c.text.trim().isNotEmpty;

  void _save() {
    final name = _name.text.trim();
    final some = [if (fit.showEnergy) _kcal, _p, _c, _f].any(_filled);
    if (name.isEmpty || !some) {
      HapticFeedback.heavyImpact();
      setState(() => _problem = name.isEmpty ? t.packNeedName : t.packNeedNumber);
      return;
    }
    final size = _read(_size).clamp(0, 5000).toDouble();
    final weighed = !_portion || size > 0;
    final k = _portion && size > 0 ? 100 / size : 1.0;
    final protein = _read(_p) * k, carbs = _read(_c) * k, fat = _read(_f) * k;
    final same = _knew('k') &&
        (protein - _old.protein).abs() < 0.06 &&
        (carbs - _old.carbs).abs() < 0.06 &&
        (fat - _old.fat).abs() < 0.06;
    final whole = _filled(_p) && _filled(_c) && _filled(_f);
    final typed = fit.showEnergy && _filled(_kcal);
    final kcal = typed
        ? fit.kcalFromShown(_read(_kcal)) * k
        : !fit.showEnergy && same
            ? _old.kcal
            : whole
                ? protein * 4 + carbs * 4 + fat * 9
                : 0.0;
    final keep = _from?.byWeight == weighed;
    final missing = {
      if (!typed && !whole && !(!fit.showEnergy && same)) 'k',
      if (!_filled(_p)) 'p',
      if (!_filled(_c)) 'c',
      if (!_filled(_f)) 'f',
      for (final d in kPackDetails) if (!keep || !_knew(d)) d,
    };
    final mine = _ownPortion;
    final own = fit.ownByCode(widget.code);
    final saved = fit.saveFood(
      id: own?.id,
      name: name,
      code: widget.code,
      photo: own?.photo ?? '',
      cat: own?.cat,
      water: own?.water ?? 0,
      group: own?.group ?? '',
      grams: weighed ? 100 : 0,
      liquid: _liquid,
      macros: Macros(
        kcal: kcal,
        protein: protein,
        carbs: carbs,
        fat: fat,
        fiber: keep ? _old.fiber : 0,
        sugar: keep ? _old.sugar : 0,
        sodium: keep ? _old.sodium : 0,
        chol: keep ? _old.chol : 0,
        sat: keep ? _old.sat : 0,
        trans: keep ? _old.trans : 0,
        mono: keep ? _old.mono : 0,
        poly: keep ? _old.poly : 0,
        iron: keep ? _old.iron : 0,
        potassium: keep ? _old.potassium : 0,
      ),
      missing: missing,
      portions: [
        if (weighed && size > 0) FoodPortion(mine?.name ?? kServingUnit, size),
        if (weighed)
          for (final p in _from?.portions ?? const <FoodPortion>[])
            if (p.name == kPackUnit || p.name == kSingleUnit) p,
      ],
    );
    fit.dropWaitingCode(widget.code);
    Navigator.of(context).pop(saved);
  }

  @override
  Widget build(BuildContext context) => KeepTyped(
      watch: _all,
      read: () => ['$_portion$_liquid', for (final c in _all) c.text].join('|'),
      onSave: _save,
      canSave: () => _name.text.trim().isNotEmpty,
      child: _form(context));

  Widget _form(BuildContext context) {
    final gc = context.gc;
    final unit = _unitOf(_liquid);
    return _sheetFrame(
      context,
      [
        SheetTitle(widget.fix ? t.packFixTitle : t.packFormTitle, subtitle: t.packFormHint),
        const SizedBox(height: 16),
        _TextInput(controller: _name, hint: t.foodNameHint, label: t.nameLabel),
        const SizedBox(height: 12),
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SegToggle([
              SegOption(t.packKindFood, !_liquid, () => setState(() => _liquid = false)),
              SegOption(t.packKindDrink, _liquid, () => setState(() => _liquid = true)),
            ]),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SegToggle([
              SegOption(_capital(t.per100(unit)), !_portion, () => _setPortion(false)),
              SegOption(t.packPerPortion, _portion, () => _setPortion(true)),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        _MacroInputs(kcal: _kcal, protein: _p, carbs: _c, fat: _f, hint: '–'),
        const SizedBox(height: 8),
        _NumberField(label: t.packPortionSize, controller: _size, color: gc.textTertiary, suffix: unit, hint: '–'),
        if (_problem.isNotEmpty) ...[
          const SizedBox(height: 10),
          Semantics(
            liveRegion: true,
            child: Text(_problem,
                textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.warn)),
          ),
        ],
        const SizedBox(height: 10),
        Text(t.packCode(widget.code),
            textAlign: TextAlign.center, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textTertiary)),
        const SizedBox(height: 4),
      ],
      footer: PrimaryButton(label: t.save, onTap: _save),
    );
  }
}
