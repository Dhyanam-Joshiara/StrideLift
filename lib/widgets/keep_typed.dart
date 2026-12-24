import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart' show showAppDialog;

enum KeepChoice { save, drop }

Future<KeepChoice?> askKeep(BuildContext context, {bool canSave = true}) {
  final gc = context.gc;
  return showAppDialog<KeepChoice>(
    context: context,
    builder: (dctx) => appDialog(
      gc,
      title: Text(t.keepTitle, style: AppTheme.f(19, weight: FontWeight.w800, color: gc.text)),
      content: Text(t.keepBody, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
      actions: [
        dialogAction(t.keepWriting, gc.textSecondary, () => Navigator.of(dctx).pop(), strong: false),
        dialogAction(t.keepDrop, gc.danger, () => Navigator.of(dctx).pop(KeepChoice.drop)),
        if (canSave) dialogAction(t.save, gc.accent, () => Navigator.of(dctx).pop(KeepChoice.save)),
      ],
    ),
  );
}

class KeepTyped extends StatefulWidget {
  const KeepTyped({super.key, required this.watch, required this.read, required this.child, this.onSave, this.canSave});

  final bool Function()? canSave;

  final List<Listenable> watch;
  final String Function() read;
  final VoidCallback? onSave;
  final Widget child;

  @override
  State<KeepTyped> createState() => _KeepTypedState();
}

class _KeepTypedState extends State<KeepTyped> {
  late final String _start;
  bool _asking = false;

  @override
  void initState() {
    super.initState();
    _start = widget.read();
  }

  bool get _changed => widget.read() != _start;

  Future<void> _ask() async {
    if (_asking) return;
    _asking = true;
    FocusManager.instance.primaryFocus?.unfocus();
    final choice = await askKeep(context, canSave: widget.onSave != null && (widget.canSave?.call() ?? true));
    _asking = false;
    if (!mounted) return;
    if (choice == KeepChoice.drop) Navigator.of(context).pop();
    if (choice == KeepChoice.save) widget.onSave!();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge(widget.watch),
        child: widget.child,
        builder: (context, child) => PopScope(
          canPop: !_changed,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _ask();
          },
          child: child!,
        ),
      );
}
