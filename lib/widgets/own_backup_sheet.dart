import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../brand.dart';
import '../l10n/l10n.dart';
import '../models/backup_rules.dart';
import '../services/app_updater.dart' show isNewer;
import '../services/auto_backup.dart';
import '../services/own_backup.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'drive_backup_sheet.dart' show driveFileSize;
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

String backupWhat(BackupInfo info) {
  final parts = [
    if (info.workouts > 0) t.bkWorkouts(info.workouts),
    if (info.meals > 0) t.bkMeals(info.meals),
    if (info.weights > 0) t.bkWeights(info.weights),
    if (info.nights > 0) t.bkNights(info.nights),
  ];
  return parts.isEmpty ? t.bkSettings : parts.take(3).join(', ');
}

String backupWhen(DateTime at) => '${t.shortDateYear(at)}, ${t.clockTime(at)}';

void _say(BuildContext context, String title, {String? sub, bool ok = true}) {
  if (!context.mounted) return;
  showNotchToast(context, title,
      subtitle: sub,
      icon: ok ? PhosphorIconsFill.checkCircle : PhosphorIconsFill.warningCircle,
      accent: ok ? context.gc.sage : context.gc.danger);
}

void sayRestored(BuildContext context, RestoreOutcome outcome) => switch (outcome) {
      RestoreOutcome.done => _say(context, t.bkDone),
      RestoreOutcome.damaged => _say(context, t.bkDamaged, sub: t.bkUnchanged, ok: false),
      RestoreOutcome.foreign => _say(context, t.bkForeign, sub: t.bkForeignHint, ok: false),
      RestoreOutcome.newer => _say(context, t.bkNewer, sub: t.bkNewerHint, ok: false),
      RestoreOutcome.busy => _say(context, t.bkBusy, sub: t.bkBusyHint, ok: false),
      RestoreOutcome.failed => _say(context, t.bkFailed, sub: t.bkUnchanged, ok: false),
      RestoreOutcome.full => _say(context, t.bkNoSpace, sub: t.bkNoSpaceHint, ok: false),
    };

Future<bool> bringBackFrom(BuildContext context, String? path) async {
  final b = OwnBackup.instance;
  if (path == null) return false;
  final info = path.isEmpty ? const BackupInfo(BackupHealth.damaged) : await b.inspect(path);
  if (!context.mounted) return false;
  if (!info.ok) {
    sayRestored(context, RestoreOutcome.values.byName(info.health.name));
    return false;
  }
  final at = info.at;
  final host = Overlay.of(context, rootOverlay: true).context;
  final ok = await askConfirm(context,
      title: t.bkConfirm,
      body: [
        at == null ? t.bkWhat(backupWhat(info)) : t.bkFrom(t.dayAndMonth(at), backupWhat(info)),
        if (info.app.isNotEmpty && isNewer(info.app, kAppVersion)) t.bkNewerApp(info.app),
        if (fit.hasRecords) t.bkReplaces,
      ].join('\n\n'),
      confirmLabel: t.bkYes);
  if (!ok) return false;
  final outcome = await b.restore(path);
  if (host.mounted) sayRestored(host, outcome);
  return outcome == RestoreOutcome.done;
}

Future<bool> bringBackFromFile(BuildContext context) async {
  final path = await OwnBackup.instance.pick();
  return context.mounted && await bringBackFrom(context, path);
}

Widget _sheet(BuildContext sheet, List<Widget> top, List<Widget> body, List<Widget> bottom) => Container(
      padding: sheetPad(sheet),
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.9),
      decoration: sheetDecoration(sheet.gc),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SheetHandle(),
          const SizedBox(height: 20),
          ...top,
          const SizedBox(height: 18),
          Flexible(
            child: SheetScroll(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
          ),
          const SizedBox(height: 16),
          ...bottom,
        ],
      ),
    );

void showOwnBackupSheet(BuildContext context, {required Future<void> Function() onShare}) {
  final b = OwnBackup.instance;
  unawaited(b.refreshAccess());
  b.countMissing();

  Future<void> now(BuildContext sheet) async {
    final ok = await b.run(force: true);
    if (!sheet.mounted) return;
    b.training
        ? _say(sheet, t.bkBusy, ok: false)
        : _say(sheet, ok ? t.bkSaved : t.bkFailedNow, ok: ok);
  }

  Future<void> bring(BuildContext sheet) async {
    final done = await showAppSheet<bool>(
      context: sheet,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const BackupCopiesSheet(),
    );
    if (done == true && sheet.mounted) Navigator.of(sheet).pop();
  }

  Future<void> photos(BuildContext sheet) async {
    final path = await b.pick();
    if (path == null) return;
    final n = await b.addPhotos(path);
    if (sheet.mounted) _say(sheet, n > 0 ? t.bkPhotosAdded(n) : t.bkPhotosNone, ok: n > 0);
  }

  Future<void> allow(BuildContext sheet) async {
    final ok = await b.askAccess();
    if (!ok && sheet.mounted) _say(sheet, t.bkDenied, sub: t.bkDeniedHint, ok: false);
  }

  String status() {
    if (!b.on) return t.bkOff;
    final at = b.lastAt;
    if (b.stale) return at == null ? t.bkStaleNever : t.bkStale(t.dayAndMonth(at));
    if (at != null) return t.bkLast(backupWhen(at));
    return fit.hasRecords ? t.bkNever : t.bkNothing;
  }

  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => ListenableBuilder(
      listenable: Listenable.merge([b, AutoBackup.instance]),
      builder: (sheet, _) {
        final gc = sheet.gc;
        final folder = AutoBackup.instance;
        Widget note(String text) => Padding(
              padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
              child: Text(text, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            );
        final busy = b.running || b.restoring;
        return _sheet(
          sheet,
          [SheetTitle(t.bkTitle, subtitle: t.bkHint)],
          [
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(start: 4, top: 1, end: 12),
                child: Icon(PhosphorIconsRegular.shieldCheck, size: 20, color: b.on ? gc.accent : gc.textTertiary),
              ),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(status(), style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                  if (b.on) ...[
                    const SizedBox(height: 3),
                    Text(t.bkWherePath,
                        style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                  ],
                ]),
              ),
            ]),
            const SizedBox(height: 16),
            OptionGroup([
              if (b.needsOk)
                OptionItem(t.bkNeedsOk,
                    icon: PhosphorIconsRegular.lockOpen, detail: t.bkNeedsOkHint, onTap: () => unawaited(allow(sheet))),
              OptionItem(t.bkNow,
                  icon: PhosphorIconsRegular.arrowsClockwise,
                  trailing: busy
                      ? SizedBox(
                          width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.2, color: gc.ember))
                      : null,
                  onTap: () => busy ? null : unawaited(now(sheet))),
              OptionItem(t.bkBring,
                  icon: PhosphorIconsRegular.downloadSimple,
                  detail: t.bkBringHint,
                  onTap: () => busy ? null : unawaited(bring(sheet))),
              if (b.missing > 0)
                OptionItem(t.bkMissing(b.missing),
                    icon: PhosphorIconsRegular.images,
                    detail: t.bkMissingHint,
                    onTap: () => unawaited(photos(sheet))),
              OptionItem(t.bkShare,
                  icon: PhosphorIconsRegular.export, detail: t.bkShareHint, onTap: () => unawaited(onShare())),
            ]),
            const SizedBox(height: 14),
            OptionGroup([
              OptionItem(t.bkAuto,
                  icon: PhosphorIconsRegular.clockCounterClockwise,
                  detail: t.bkAutoHint,
                  trailing: TinySwitch(on: b.on),
                  onTap: () => unawaited(b.setOn(!b.on))),
              if (b.on)
                OptionItem(t.bkPhotos,
                    icon: PhosphorIconsRegular.image,
                    detail: t.bkPhotosHint,
                    trailing: TinySwitch(on: b.withPhotos),
                    onTap: () => b.setPhotos(!b.withPhotos)),
            ]),
            if (b.on) ...[
              if (b.photosLeft > 0) note(t.bkPhotosLeft(b.photosLeft)),
              if (folder.keepsInSync && !folder.failed) note(t.bkInFolder(folder.folderName)),
              note(t.bkAndroid),
            ],
          ],
          [PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop())],
        );
      },
    ),
  );
}

class BackupCopiesSheet extends StatefulWidget {
  const BackupCopiesSheet({super.key});

  @override
  State<BackupCopiesSheet> createState() => _BackupCopiesSheetState();
}

class _BackupCopiesSheetState extends State<BackupCopiesSheet> {
  List<BackupCopy>? _copies;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    OwnBackup.instance.copies().then((list) {
      if (mounted) setState(() => _copies = list);
    });
  }

  Future<void> _use(Future<String?> Function() path) async {
    if (_busy) return;
    setState(() => _busy = true);
    var done = false;
    final file = await path();
    if (mounted) done = await bringBackFrom(context, file);
    if (!mounted) return;
    setState(() => _busy = false);
    if (done) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final b = OwnBackup.instance;
    final copies = _copies;
    Widget spinner() => Center(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember)),
          ),
        );
    return _sheet(
      context,
      [SheetTitle(t.bkChoose, subtitle: t.bkChooseHint)],
      [
        if (_busy || copies == null)
          spinner()
        else ...[
          if (copies.isNotEmpty) ...[
            OptionGroup([
              for (final c in copies)
                OptionItem(backupWhen(c.at),
                    icon: PhosphorIconsRegular.fileZip,
                    detail: [
                      if (c.kept) t.bkKept,
                      if (c.photos) t.bkWithPhotos,
                      driveFileSize(c.size),
                    ].join(' · '),
                    onTap: () => unawaited(_use(() async => await b.fetch(c) ?? ''))),
            ]),
            const SizedBox(height: 14),
          ],
          OptionGroup([
            OptionItem(t.bkOther,
                icon: PhosphorIconsRegular.folderOpen, detail: t.bkOtherHint, onTap: () => unawaited(_use(b.pick))),
          ]),
        ],
      ],
      [GhostButton(label: t.cancel, icon: PhosphorIconsRegular.x, onTap: () => Navigator.of(context).pop(false))],
    );
  }
}
