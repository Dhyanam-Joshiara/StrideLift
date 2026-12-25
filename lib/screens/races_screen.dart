import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/run_details.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/glass.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/plan_parts.dart';
import '../widgets/race_parts.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/ui_kit.dart';
import 'race_setup.dart';

class RacesScreen extends StatelessWidget {
  const RacesScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    const tone = GroundTone.bib;
    final small = lookBig(context) || lookNarrow(context);
    final fresh = fit.runSessions.isEmpty && !fit.hasProgramme;
    return Ground(
      tone: tone,
      pinned: t.rcTitle,
      top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          GroundButton(
              tone: tone,
              label: MaterialLocalizations.of(context).backButtonTooltip,
              icon: PhosphorIconsBold.caretLeft,
              onTap: fit.popRoute),
          const SizedBox(width: 12),
          Expanded(
            child: Text(t.rcTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.2)),
          ),
          GroundButton(
              tone: tone,
              label: t.rcMyRaces,
              look: LookIcons.finish,
              text: small ? null : t.rcMyRaces,
              onTap: () => showMyRaces(context)),
        ]),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: FitTitle(t.rcAsk,
              lines: 3, style: AppTheme.f(30, weight: FontWeight.w800, color: tone.text, height: 1.1, letterSpacing: -0.5)),
        ),
        const SizedBox(height: 8),
        Text(fresh ? t.rcNew : t.rcLead,
            style: AppTheme.f(15, weight: FontWeight.w600, color: tone.text, height: 1.35)),
        const SizedBox(height: 14),
      ]),
      sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _heading(gc, t.rcRunning),
        _card(context, gc, RaceChoice.running),
        const SizedBox(height: 18),
        _heading(gc, t.rcMore),
        _card(context, gc, RaceChoice.more),
        const SizedBox(height: 14),
        Text(t.rcNotLinked, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        const SizedBox(height: 10),
        Text(t.rpCalm, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        SizedBox(height: 16 + MediaQuery.paddingOf(context).bottom),
      ]),
    );
  }

  Widget _heading(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Semantics(
            header: true, child: Text(text, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.2))),
      );

  Widget _card(BuildContext context, GymColors gc, List<RaceChoice> list) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
        child: Column(children: [
          for (final (i, c) in list.indexed) ...[
            if (i > 0) Divider(height: 1, thickness: 1, indent: 14, endIndent: 14, color: gc.border),
            _row(context, gc, c),
          ],
        ]),
      );

  Widget _row(BuildContext context, GymColors gc, RaceChoice c) {
    final mine = RaceChoice.now == c;
    final below = lookBig(context) || lookNarrow(context);
    final detail = mine ? programmePlace() : c.detail;
    final strip = Padding(padding: EdgeInsets.only(top: below ? 8 : 0), child: RaceStrip(c));
    return Semantics(
      button: true,
      label: '${c.name}, $detail',
      excludeSemantics: true,
      onTap: () => _open(c, mine),
      child: Pressable(
        scale: 0.98,
        onTap: () => _open(c, mine),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 63),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(children: [
              LookIcon(c.icon, size: 30),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(c.name, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                  const SizedBox(height: 2),
                  Text(detail,
                      style: AppTheme.f(14,
                          weight: mine ? FontWeight.w700 : FontWeight.w500,
                          color: mine ? gc.sage : gc.textSecondary,
                          height: 1.3)),
                  if (below) strip,
                ]),
              ),
              if (!below) ...[const SizedBox(width: 10), strip],
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 15, color: gc.textTertiary),
            ]),
          ),
        ),
      ),
    );
  }

  void _open(RaceChoice c, bool mine) => mine ? fit.goRunPlan() : openRaceSetup(c);
}

Future<void> showMyRaces(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(
        listenable: fit,
        builder: (_, _) => AppSheet(close: true, children: [
          SheetTitle(t.rcMyRaces),
          const SizedBox(height: 18),
          const RaceList(),
        ]),
      ),
    );

class RaceList extends StatelessWidget {
  const RaceList({super.key});

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final next = [for (final r in fit.races) if (!r.date.isBefore(today)) r];
    final past = [for (final r in fit.races.reversed) if (r.date.isBefore(today)) r];
    String when(GoalRace r) => [
          if (r.date == today) raceDayLine() else t.grIn(daysBetween(today, r.date)),
          t.shortDateYear(r.date),
          if (r.goalSec != null) t.grGoalLine(ltr(goalClock(r.goalSec!))),
        ].join(' · ');
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      OptionGroup([
        for (final r in next)
          OptionItem(raceName(r),
              icon: PhosphorIconsRegular.flagCheckered, detail: when(r), onTap: () => showRaceSheet(context, race: r)),
        OptionItem(t.grAdd,
            icon: PhosphorIconsRegular.plus,
            detail: next.isEmpty ? t.grAddHint : null,
            onTap: () => showRaceSheet(context, km: fit.runProgram?.goal.km)),
      ]),
      if (past.isNotEmpty) ...[
        const SizedBox(height: 18),
        SectionLabel(t.grPast),
        const SizedBox(height: 8),
        OptionGroup([
          for (final r in past.take(6))
            OptionItem(raceName(r),
                detail: [
                  t.shortDateYear(r.date),
                  if (fit.raceResult(r) case final s?) raceResultText(r, s) else t.grNoResult,
                ].join(' · '),
                onTap: () => switch (fit.raceResult(r)) {
                      final s? => fit.openWorkout(s),
                      _ => showRaceSheet(context, race: r),
                    }),
        ]),
      ],
    ]);
  }
}

class RaceCalm extends StatelessWidget {
  const RaceCalm({super.key, this.other = false});

  final bool other;

  @override
  Widget build(BuildContext context) {
    final style = planBody(context.gc, size: 13);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(t.rpCalm, style: style),
      const SizedBox(height: 8),
      Text(t.rcNoPromise, style: style),
      if (other) ...[const SizedBox(height: 8), Text(t.rcNotLinked, style: style)],
    ]);
  }
}
