part of '../nutrition_screen.dart';

InputDecoration _memoField(GymColors gc, String hint) => InputDecoration(
      hintText: hint,
      hintStyle: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary),
      filled: true,
      fillColor: gc.bgRaised2,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    );

String _memoClock(BuildContext context, int minute) => TimeOfDay(hour: minute ~/ 60, minute: minute % 60).format(context);

Widget? _memoImage(String photo, double size) {
  if (photo.isEmpty) return null;
  final path = MediaStore.pathFor(photo);
  if (path == null) return null;
  return ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image(
      image: ResizeImage(localImage(path), width: (size * 3).round()),
      width: size,
      height: size,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => SizedBox(width: size, height: size),
    ),
  );
}

class _MemoRow extends StatelessWidget {
  const _MemoRow(this.memo, {this.photo = true});

  final MealMemo memo;
  final bool photo;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final image = photo ? _memoImage(memo.photo, 56) : null;
    final at = memo.minute;
    return Semantics(
      button: true,
      label: t.memoTitle,
      child: Pressable(
        scale: 0.98,
        onTap: () => showMemoSheet(context, memo.meal),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            if (image != null) ...[Semantics(label: t.memoPhotoLabel, image: true, child: image), const SizedBox(width: 12)],
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                if (at != null)
                  Text(_memoClock(context, at), style: AppTheme.f(12, weight: FontWeight.w700, color: gc.textSecondary)),
                if (memo.note.isNotEmpty)
                  Text(memo.note,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTheme.f(13, weight: FontWeight.w600, color: gc.text)),
              ]),
            ),
            Icon(PhosphorIconsBold.pencilSimple, size: 14, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

Future<void> showMemoSheet(BuildContext context, Meal meal) => showAppSheet<void>(
      context: context,
      keep: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => MemoSheet(meal: meal, day: fit.nutritionDay),
    );

class MemoSheet extends StatefulWidget {
  const MemoSheet({super.key, required this.meal, required this.day});

  final Meal meal;
  final DateTime day;

  @override
  State<MemoSheet> createState() => _MemoSheetState();
}

class _MemoSheetState extends State<MemoSheet> {
  late final MealMemo? _old = fit.memoOn(widget.day, widget.meal);
  late String _photo = _old?.photo ?? '';
  late int? _minute = _old?.minute;
  late final _note = TextEditingController(text: _old?.note ?? '');
  bool _saved = false;

  @override
  void dispose() {
    if (!_saved) _drop(_photo);
    _note.dispose();
    super.dispose();
  }

  void _drop(String photo) {
    if (photo.isNotEmpty && photo != _old?.photo) MediaStore.delete(photo);
  }

  Future<void> _pick(ImageSource source) async {
    try {
      final shot = await ImagePicker().pickImage(source: source, maxWidth: 1080, maxHeight: 1080, imageQuality: 70);
      if (shot == null) return;
      final name = await MediaStore.saveBytes('meal', 'jpg', await shot.readAsBytes());
      if (name == null) return;
      if (!mounted) {
        await MediaStore.delete(name);
        return;
      }
      _drop(_photo);
      setState(() {
        _photo = name;
        final now = TimeOfDay.now();
        if (widget.day == todayDate()) _minute ??= now.hour * 60 + now.minute;
      });
    } catch (e) {
      debugPrint('Meal photo: $e');
    }
  }

  Future<void> _time() async {
    final at = _minute;
    final picked = await showTimePicker(
        context: context, initialTime: at == null ? TimeOfDay.now() : TimeOfDay(hour: at ~/ 60, minute: at % 60));
    if (picked != null && mounted) setState(() => _minute = picked.hour * 60 + picked.minute);
  }

  void _save() {
    _saved = true;
    fit.saveMemo(widget.day, widget.meal, photo: _photo, note: _note.text, minute: _minute);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) => KeepTyped(watch: [_note], read: () => '$_photo|${_note.text}', onSave: _save, child: _form(context));

  Widget _form(BuildContext context) {
    final gc = context.gc;
    final image = _memoImage(_photo, 160);
    return AppSheet(children: [
      SheetTitle(t.memoTitle, subtitle: mealName(widget.meal)),
      const SizedBox(height: 16),
      if (image != null) ...[
        Center(child: Semantics(label: t.memoPhotoLabel, image: true, child: image)),
        Center(
          child: LinkButton(t.memoRemovePhoto, color: gc.textSecondary, onTap: () {
            _drop(_photo);
            setState(() => _photo = '');
          }),
        ),
        const SizedBox(height: 8),
      ],
      Row(children: [
        Expanded(
          child: GhostButton(
              label: t.memoCamera, icon: PhosphorIconsBold.camera, onTap: () => _pick(ImageSource.camera)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: GhostButton(
              label: t.memoGallery, icon: PhosphorIconsBold.image, onTap: () => _pick(ImageSource.gallery)),
        ),
      ]),
      const SizedBox(height: 12),
      TextField(
        controller: _note,
        maxLength: 200,
        minLines: 1,
        maxLines: 3,
        textCapitalization: TextCapitalization.sentences,
        style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
        decoration: _memoField(gc, t.memoNoteHint),
      ),
      const SizedBox(height: 10),
      Semantics(
        button: true,
        child: Pressable(
          onTap: _time,
          scale: 0.98,
          child: ToolRow(
            label: t.memoTime,
            control: Text(_minute == null ? t.memoNoTime : _memoClock(context, _minute!),
                style: AppTheme.f(14, weight: FontWeight.w800, color: gc.accent)),
          ),
        ),
      ),
      const SizedBox(height: 16),
      PrimaryButton(label: t.save, onTap: _save),
      if (_old != null)
        Center(
          child: LinkButton(t.memoDelete, color: gc.danger, onTap: () async {
            final navigator = Navigator.of(context);
            final host = navigator.context;
            navigator.pop();
            final gone = await fit.removeMemo(widget.day, widget.meal);
            if (gone == null || !host.mounted) return;
            showNotchToast(host, t.memoRemoved,
                icon: PhosphorIconsRegular.trash,
                accent: gc.danger,
                action: t.undo,
                onTap: () => fit.restoreMemo(gone));
          }),
        ),
    ]);
  }
}
