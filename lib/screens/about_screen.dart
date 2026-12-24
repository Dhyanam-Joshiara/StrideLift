import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../brand.dart';
import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/track_lanes.dart';
import '../widgets/ui_kit.dart';
import '../widgets/update_sheet.dart';

const _kLicenceUrl = 'https://www.gnu.org/licenses/gpl-3.0.html';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    if (embedded) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll(_content(gc)));
    }
    return RiseScope(
      id: 'about',
      once: false,
      child: SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        clipBehavior: Clip.none,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 36),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: riseAll([
            ScreenHeader(
              title: t.about,
              onBack: fit.backFromAbout,
              titleSize: 18,
              titleSpacing: 1,
            ),
            const SizedBox(height: 18),
            ..._content(gc),
          ]),
        ),
      ),
      ),
    );
  }

  List<Widget> _content(GymColors gc) => [
        Builder(builder: (context) => _hero(gc, MediaQuery.textScalerOf(context).scale(1))),
        const SizedBox(height: 12),
        const UpdateSettings(),
        OptionGroup([
          OptionItem(t.tipsTitle, icon: PhosphorIconsRegular.lightbulb, onTap: () => fit.pushRoute('tips')),
        ]),
        const SizedBox(height: 22),
        for (final (icon, title, why) in [
          (PhosphorIconsRegular.gift, t.freeForever, t.freeForeverWhy),
          kIsWeb
              ? (PhosphorIconsRegular.hardDrives, t.webOwnServer, t.webOwnServerWhy)
              : (PhosphorIconsRegular.shieldCheck, t.fullyOffline, t.fullyOfflineWhy),
          (PhosphorIconsRegular.export, t.yoursToTake, t.yoursToTakeWhy),
        ]) ...[
          _promise(gc, icon, title, why),
          const SizedBox(height: 10),
        ],
        const SizedBox(height: 12),
        _sectionLabel(gc, t.whatsInside),
        const SizedBox(height: 10),
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(
                child: _inside(gc, PhosphorIconsRegular.barbell, t.exercisesInside(kExercises.length),
                    t.exercisesInsideWhy)),
            const SizedBox(width: 10),
            Expanded(child: _inside(gc, PhosphorIconsRegular.calculator, t.aboutToolsTitle, t.aboutToolsWhy)),
          ]),
        ),
        const SizedBox(height: 10),
        _promise(gc, PhosphorIconsRegular.chartLineUp, t.mathInside, t.mathInsideWhy),
        const SizedBox(height: 26),
        _sectionLabel(gc, t.aboutContact),
        const SizedBox(height: 10),
        _link(gc, PhosphorIconsRegular.heart, t.basedOn, t.basedOnLine, kUpstreamUrl),
        const SizedBox(height: 10),
        if (kRepoUrl.isNotEmpty) ...[
          _link(gc, PhosphorIconsRegular.githubLogo, t.sourceCode, kAppName, kRepoUrl),
          const SizedBox(height: 10),
        ],
        _link(gc, PhosphorIconsRegular.scroll, t.licenceTitle, t.licenceLine, _kLicenceUrl),
      ];

  Widget _sectionLabel(GymColors gc, String label) => Padding(
        padding: const EdgeInsetsDirectional.only(start: 4),
        child: Text(label.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  Widget _circle(GymColors gc, IconData icon, {Color? tint, double size = 40}) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            color: (tint ?? gc.text).withValues(alpha: tint == null ? 0.09 : 0.16), shape: BoxShape.circle),
        child: Icon(icon, size: size * 0.48, color: tint ?? gc.text),
      );

  Widget _hero(GymColors gc, double scale) => TrackCard(
        height: 168 + 110 * (scale - 1).clamp(0.0, 1.0),
        progress: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/img/mark.png', height: 38, color: Colors.white, colorBlendMode: BlendMode.srcIn),
            const SizedBox(height: 12),
            FittedBox(fit: BoxFit.scaleDown, child: Text(kAppName, style: AppTheme.f(31, weight: FontWeight.w800, color: Colors.white))),
            const SizedBox(height: 4),
            Text(t.version(kAppVersion),
                style: AppTheme.f(12.5, weight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.85))),
          ],
        ),
      );

  Widget _promise(GymColors gc, IconData icon, String title, String why) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 16, 14),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          _circle(gc, icon),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                const SizedBox(height: 3),
                Text(why, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _inside(GymColors gc, IconData icon, String title, String why) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _circle(gc, icon, size: 36),
          const SizedBox(height: 12),
          Text(title, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          const SizedBox(height: 4),
          Text(why, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        ],
      ),
    );
  }

  Widget _link(GymColors gc, IconData icon, String label, String value, String url, {Color? tint}) {
    return Semantics(
      button: true,
      link: true,
      child: Pressable(
        onTap: () => _open(url),
        scale: 0.975,
        child: Container(
          height: 68,
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 16, 0),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              _circle(gc, icon, tint: tint),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.3)),
                    const SizedBox(height: 3),
                    Text(value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text)),
                  ],
                ),
              ),
              Icon(PhosphorIconsRegular.arrowUpRight, size: 15, color: gc.textTertiary),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _open(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }
}
