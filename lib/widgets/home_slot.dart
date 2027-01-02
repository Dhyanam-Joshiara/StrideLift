import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/app_updater.dart';
import '../services/guide.dart';
import '../services/own_backup.dart';
import '../state/fit_state.dart';
import 'evening_row.dart';
import 'guide_steps.dart';
import 'home_bib.dart';
import 'home_row.dart';
import 'look/look_icon.dart';
import 'mission_card.dart' show MissionCard;
import 'motivation_cards.dart';
import 'motivation_sheet.dart' show NudgeAskCard;
import 'run_plan_parts.dart' show RaceCard;
import 'soreness_card.dart';
import 'update_sheet.dart' show UpdateCard;

HomeExtraKind? homeExtraShown() {
  final backup = OwnBackup.instance;
  return fit
      .homeExtra(
        fit.soreClock(),
        update: AppUpdater.instance.offer,
        backup: backup.askDue || backup.staleDue,
        guides: Guide.instance.guidesDue,
        hint: Guide.instance.active && Guide.instance.hintFor('home') != null,
      )
      ?.kind;
}

class HomeSlot extends StatelessWidget {
  const HomeSlot({super.key, this.gap = 12});

  final double gap;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([fit, AppUpdater.instance, OwnBackup.instance, Guide.instance]),
        builder: (context, _) {
          final card = _card(context, homeExtraShown());
          return card == null ? const SizedBox.shrink() : Padding(padding: EdgeInsets.only(bottom: gap), child: card);
        },
      );

  Widget? _card(BuildContext context, HomeExtraKind? kind) => switch (kind) {
        HomeExtraKind.raceDay => HomeBib.shown ? null : const RaceCard(),
        HomeExtraKind.race => const RaceCard(),
        HomeExtraKind.reminders => const NudgeAskCard(),
        HomeExtraKind.recovery => const SorenessCard(),
        HomeExtraKind.evening => EveningRow(),
        HomeExtraKind.update => const UpdateCard(gap: 0),
        HomeExtraKind.photo => _photo(context),
        HomeExtraKind.guides => const GuidesCard(),
        HomeExtraKind.missions => const MissionCard(),
        HomeExtraKind.backup || HomeExtraKind.cycle || HomeExtraKind.challenge => HomeMotivationCards(only: kind),
        null => null,
      };

  Widget _photo(BuildContext context) => HomeRow(
        look: LookIcons.camera,
        title: t.photoDueNow,
        detail: t.photoInterval(fit.photoIntervalDays),
        onTap: fit.goMoments,
      );
}
