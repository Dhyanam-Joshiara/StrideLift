import 'dart:async';

import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../brand.dart';
import '../l10n/l10n.dart';
import '../services/app_updater.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart';
import 'ui_kit.dart';

String updateProblemText(UpdateProblem p) => switch (p) {
      UpdateProblem.offline => t.updateOffline,
      UpdateProblem.damaged => t.updateDamaged,
      UpdateProblem.noFile => t.updateNoFile,
      UpdateProblem.busy => t.updateBusy,
      UpdateProblem.blocked => t.updateAllow,
    };

String updateSize(int bytes) => '${(bytes / (1024 * 1024)).round()} MB';

void showUpdateSheet(BuildContext context, {AppUpdater? updater}) {
  final u = updater ?? AppUpdater.instance;
  u.update == null ? unawaited(u.check()) : u.markOffered();
  showAppSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheet) => ListenableBuilder(listenable: u, builder: (sheet, _) => _UpdateSheet(u)),
  );
}

class _UpdateSheet extends StatelessWidget {
  const _UpdateSheet(this.u);

  final AppUpdater u;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final found = u.update;
    final problem = u.problem;
    final title = found != null
        ? t.updateFound(found.version)
        : switch (u.stage) {
            UpdateStage.failed => t.updateTitle,
            UpdateStage.current => t.updateCurrent,
            _ => t.updateChecking,
          };
    return AppSheet(children: [
      SheetTitle(title,
          subtitle: found == null
              ? t.updateYouHave(u.installed)
              : '${t.updateYouHave(u.installed)} · ${updateSize(found.bytes)}'),
      if (found != null && found.notes.isNotEmpty) ...[
        const SizedBox(height: 18),
        Text(t.updateNew, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
        const SizedBox(height: 8),
        Text(found.notes, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.5)),
      ],
      if (problem != null) ...[
        const SizedBox(height: 18),
        Semantics(
          liveRegion: true,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(PhosphorIconsFill.info, size: 18, color: gc.warn),
            const SizedBox(width: 10),
            Expanded(
                child: Text(updateProblemText(problem),
                    style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text, height: 1.4))),
          ]),
        ),
      ],
      if (u.stage == UpdateStage.ready) ...[
        const SizedBox(height: 18),
        Text(t.updateReady, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
      ],
      const SizedBox(height: 22),
      switch (u.stage) {
        UpdateStage.downloading => _progress(gc),
        UpdateStage.checking => Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember)),
            ),
          ),
        UpdateStage.ready => PrimaryButton(label: t.updateInstall, onTap: () => unawaited(u.install())),
        _ => found == null
            ? PrimaryButton(
                label: u.stage == UpdateStage.failed ? t.updateRetry : t.done,
                onTap: () => u.stage == UpdateStage.failed ? unawaited(u.check()) : Navigator.of(context).pop())
            : PrimaryButton(
                label: u.stage == UpdateStage.failed ? t.updateRetry : t.updateNow, onTap: () => unawaited(u.start())),
      },
      if (found != null && !u.working) ...[
        const SizedBox(height: 10),
        GhostButton(
            label: t.updateNotNow,
            icon: PhosphorIconsRegular.clock,
            onTap: () {
              u.markOffered();
              Navigator.of(context).pop();
            }),
      ],
      const SizedBox(height: 14),
      Text(t.updateSafe,
          textAlign: TextAlign.center,
          style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
    ]);
  }

  Widget _progress(GymColors gc) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.updateDownloading((u.progress * 100).floor()),
            style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(5),
          child: LinearProgressIndicator(
              value: u.progress, minHeight: 10, color: gc.ember, backgroundColor: gc.bgRaised2),
        ),
        const SizedBox(height: 14),
        GhostButton(label: t.updateStop, icon: PhosphorIconsRegular.x, onTap: u.cancel),
      ]);
}

class UpdateCard extends StatelessWidget {
  const UpdateCard({super.key, this.updater, this.gap = 14});

  final AppUpdater? updater;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final u = updater ?? AppUpdater.instance;
    return ListenableBuilder(
      listenable: u,
      builder: (context, _) {
        if (!u.offer) return const SizedBox.shrink();
        final gc = context.gc;
        final loading = u.stage == UpdateStage.downloading;
        return Padding(
          padding: EdgeInsets.only(bottom: gap),
          child: Semantics(
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: () => showUpdateSheet(context, updater: u),
              child: SoftCard(
                radius: 20,
                borderColor: gc.ember,
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                child: Row(children: [
                  Icon(PhosphorIconsFill.downloadSimple, size: 22, color: gc.ember),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(t.updateFound(u.update!.version),
                          style: AppTheme.f(15.5, weight: FontWeight.w800, color: gc.text)),
                      const SizedBox(height: 2),
                      Text(
                          loading
                              ? t.updateDownloading((u.progress * 100).floor())
                              : u.stage == UpdateStage.ready
                                  ? t.updateReady
                                  : t.updateTap,
                          style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
                    ]),
                  ),
                  if (u.stage == UpdateStage.available || u.stage == UpdateStage.failed)
                    Semantics(
                      container: true,
                      button: true,
                      label: t.updateHide,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: u.skip,
                        child: SizedBox.square(
                          dimension: 48,
                          child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary),
                        ),
                      ),
                    )
                  else
                    SizedBox.square(
                        dimension: 48,
                        child: Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textTertiary)),
                ]),
              ),
            ),
          ),
        );
      },
    );
  }
}

class UpdateSettings extends StatelessWidget {
  const UpdateSettings({super.key, this.updater});

  final AppUpdater? updater;

  @override
  Widget build(BuildContext context) {
    final u = updater ?? AppUpdater.instance;
    return ListenableBuilder(
      listenable: u,
      builder: (context, _) => !u.supported
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: OptionGroup([
                OptionItem(u.update == null ? t.updateCheck : t.updateFound(u.update!.version),
                    icon: PhosphorIconsRegular.downloadSimple,
                    detail: t.updateYouHave(kAppVersion),
                    onTap: () => showUpdateSheet(context, updater: u)),
                OptionItem(t.updateAutoOpen,
                    icon: PhosphorIconsRegular.arrowsClockwise,
                    detail: t.updateAutoHint,
                    trailing: TinySwitch(on: u.automatic),
                    onTap: () => u.setAutomatic(!u.automatic)),
              ]),
            ),
    );
  }
}
