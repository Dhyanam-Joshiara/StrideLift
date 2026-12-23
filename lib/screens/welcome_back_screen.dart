import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/backup_rules.dart';
import '../services/own_backup.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/app_background.dart';
import '../widgets/own_backup_sheet.dart';
import '../widgets/ui_kit.dart';
import 'onboarding_screen.dart';

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: OwnBackup.instance,
        builder: (context, _) {
          final found = OwnBackup.instance.found;
          return found == null ? const OnboardingScreen() : WelcomeBackScreen(found);
        },
      );
}

class WelcomeBackScreen extends StatelessWidget {
  const WelcomeBackScreen(this.info, {super.key});

  final BackupInfo info;

  Future<void> _bring(BuildContext context) async {
    final host = Overlay.of(context, rootOverlay: true).context;
    final outcome = await OwnBackup.instance.bringBackFound();
    if (host.mounted) sayRestored(host, outcome);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final b = OwnBackup.instance;
    final at = info.at;
    final what = backupWhat(info);
    final small = AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
    return Scaffold(
      backgroundColor: gc.bg,
      body: Stack(children: [
        const Positioned.fill(child: AppBackground(pattern: 'dots')),
        SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 22),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, box) => SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: box.maxHeight),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(color: gc.accentSoft, borderRadius: BorderRadius.circular(16)),
                                child: Icon(PhosphorIconsRegular.clockCounterClockwise, size: 30, color: gc.accent),
                              ),
                              const SizedBox(height: 22),
                              Text(t.bkFoundTitle,
                                  style: AppTheme.f(34, weight: FontWeight.w800, color: gc.text, height: 1.1)),
                              const SizedBox(height: 12),
                              Text(at == null ? t.bkFoundWhat(what) : t.bkFoundWhen(t.dayAndMonth(at), what),
                                  style: AppTheme.f(16.5, weight: FontWeight.w600, color: gc.text, height: 1.45)),
                              const SizedBox(height: 14),
                              if (info.left > 0) ...[
                                Text(t.bkFoundPhotos(info.left), style: small),
                                const SizedBox(height: 10),
                              ],
                              Text(t.bkFoundNote, style: small),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (b.restoring)
                    SizedBox(
                      height: 52,
                      child: Center(
                        child: SizedBox(
                            width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember)),
                      ),
                    )
                  else ...[
                    PrimaryButton(label: t.bkYes, onTap: () => _bring(context)),
                    const SizedBox(height: 10),
                    GhostButton(label: t.bkFoundNew, icon: PhosphorIconsRegular.plus, onTap: b.startNew),
                    const SizedBox(height: 4),
                    LinkButton(t.bkFoundOther, color: gc.textSecondary, onTap: () => bringBackFromFile(context)),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
