import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../services/drive_backup.dart';
import '../services/drive_client.dart';
import '../services/social/social.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

String driveProblemText(DriveError e) => switch (e.problem) {
      DriveProblem.signedOut => t.driveSignedOut,
      DriveProblem.offline => t.driveOffline,
      DriveProblem.full => t.driveFull,
      DriveProblem.blocked => t.driveBlocked,
      DriveProblem.failed => t.driveFailed,
    };

String driveFileSize(int bytes) =>
    bytes < 1024 * 1024 ? '${(bytes / 1024).ceil()} KB' : '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';

void showDriveBackupSheet(BuildContext context, {DriveBackup? backup}) {
  final b = backup ?? DriveBackup.instance;
  final gc = context.gc;
  if (b.connected) unawaited(b.refresh());
  final friend = ValueNotifier('');
  if (!b.connected) unawaited(Social.instance.googleEmail().then((e) => friend.value = e));

  void say(BuildContext sheet, bool ok, String good) {
    if (!sheet.mounted) return;
    final bad = b.problem;
    showNotchToast(sheet, ok ? good : driveProblemText(bad ?? const DriveError(DriveProblem.failed)),
        icon: ok ? PhosphorIconsFill.checkCircle : PhosphorIconsFill.warningCircle,
        accent: ok ? sheet.gc.sage : sheet.gc.danger);
  }

  Future<void> save(BuildContext sheet) async {
    if (!fit.hasRecords) {
      showNotchToast(sheet, t.driveNothing, icon: PhosphorIconsRegular.info, accent: sheet.gc.textSecondary);
      return;
    }
    final ok = await b.run(force: true);
    if (sheet.mounted) say(sheet, ok, t.driveSaved);
  }

  Future<void> connect(BuildContext sheet, {String? account}) async {
    final ok = await b.connect(account: account);
    if (!sheet.mounted) return;
    if (!ok) return say(sheet, false, '');
    if (fit.hasRecords && (b.files ?? const []).isEmpty) await save(sheet);
  }

  Future<void> restore(BuildContext sheet, DriveFile f) async {
    if (b.busy) return;
    final ok = await askConfirm(sheet,
        title: t.driveRestoreTitle,
        body: t.driveRestoreBody('${t.shortDateYear(f.at)}, ${t.clockTime(f.at)}'),
        confirmLabel: t.driveRestore,
        danger: fit.hasRecords);
    if (!ok) return;
    final done = await b.restore(f);
    if (!sheet.mounted) return;
    say(sheet, done, t.driveRestored);
    if (done) Navigator.of(sheet).pop();
  }

  String status() {
    final bad = b.problem;
    if (bad != null) return driveProblemText(bad);
    final at = b.lastAt;
    return at == null ? t.driveNever : t.driveLast('${t.shortDate(at)}, ${t.clockTime(at)}');
  }

  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => ListenableBuilder(
      listenable: Listenable.merge([b, friend]),
      builder: (sheet, _) {
        final same = friend.value;
        final files = b.files;
        return Container(
          padding: sheetPad(sheet),
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(sheet).height * 0.9),
          decoration: sheetDecoration(gc),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 20),
              SheetTitle(t.driveTitle, subtitle: t.driveHint),
              const SizedBox(height: 18),
              if (b.connected)
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                      OptionGroup([
                        OptionItem(b.email.isEmpty ? t.driveConnected : b.email,
                            icon: b.problem == null ? PhosphorIconsRegular.cloudCheck : PhosphorIconsRegular.cloudWarning,
                            detail: status(),
                            danger: b.problem != null,
                            onTap: () => b.problem == null ? unawaited(b.refresh()) : unawaited(connect(sheet))),
                        OptionItem(t.driveDaily,
                            icon: PhosphorIconsRegular.clockCounterClockwise,
                            detail: t.driveDailyHint,
                            trailing: TinySwitch(on: b.daily),
                            onTap: () => b.setDaily(!b.daily)),
                        OptionItem(t.driveNow,
                            icon: PhosphorIconsRegular.cloudArrowUp, onTap: () => unawaited(save(sheet))),
                      ]),
                      if (files != null && files.isNotEmpty) ...[
                        const SizedBox(height: 18),
                        Padding(
                          padding: const EdgeInsetsDirectional.only(start: 4, bottom: 8),
                          child: Text(t.driveCopies,
                              style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary)),
                        ),
                        OptionGroup([
                          for (final f in files)
                            OptionItem('${t.shortDateYear(f.at)}, ${t.clockTime(f.at)}',
                                icon: PhosphorIconsRegular.fileZip,
                                detail: '${b.isOwn(f) ? t.driveThisPhone : t.driveOtherPhone} · ${driveFileSize(f.bytes)}',
                                trailing: Text(t.driveRestore,
                                    style: AppTheme.f(13, weight: FontWeight.w700, color: gc.ember)),
                                onTap: () => unawaited(restore(sheet, f))),
                        ]),
                      ],
                      const SizedBox(height: 14),
                      OptionGroup([
                        OptionItem(t.driveDisconnect,
                            icon: PhosphorIconsRegular.signOut, detail: t.driveDisconnectHint, onTap: b.disconnect),
                      ]),
                    ]),
                  ),
                ),
              const SizedBox(height: 16),
              if (b.busy)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember),
                    ),
                  ),
                )
              else if (b.connected)
                PrimaryButton(label: t.done, onTap: () => Navigator.of(sheet).pop())
              else if (same.isNotEmpty) ...[
                PrimaryButton(label: t.driveConnectAs(same), onTap: () => unawaited(connect(sheet, account: same))),
                const SizedBox(height: 6),
                Center(child: LinkButton(t.driveOther, onTap: () => unawaited(connect(sheet)))),
              ] else
                PrimaryButton(label: t.driveConnect, onTap: () => unawaited(connect(sheet))),
            ],
          ),
        );
      },
    ),
  );
}
