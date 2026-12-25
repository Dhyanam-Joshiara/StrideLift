import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/cycle.dart';
import '../models/split.dart';
import '../services/run_tracker.dart' show RunActivity;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/cycle_calendar.dart';
import '../widgets/cycle_lap.dart';
import '../widgets/cycle_parts.dart';
import '../widgets/cycle_sheets.dart';
import '../widgets/entrance.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/mobility_sheet.dart';
import '../widgets/ui_kit.dart';
import 'run_screen.dart' show RunScreen;
import 'wellness_screen.dart' show hoursText;

class CycleScreen extends StatelessWidget {
  const CycleScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: fit, builder: (context, _) => fit.cycleOn ? const _CyclePage() : const _CycleSetup());
}

TextStyle _heading(GymColors gc) => AppTheme.f(17, weight: FontWeight.w700, color: gc.text);
TextStyle _body(GymColors gc) => AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);

Widget _page(BuildContext context, String id, {required Widget top, required List<Widget> children, List<Widget> actions = const []}) =>
    RiseScope(
      id: id,
      child: Ground(
        tone: kNightTone,
        pinned: t.cycTitle,
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            GroundButton(
                tone: kNightTone,
                label: MaterialLocalizations.of(context).backButtonTooltip,
                icon: PhosphorIconsBold.caretLeft,
                onTap: fit.popRoute),
            const SizedBox(width: 10),
            Expanded(child: Text(t.cycTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: kNightTone.text))),
            for (final a in actions) ...[const SizedBox(width: 6), a],
          ]),
          const SizedBox(height: 8),
          top,
        ]),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll(children)),
      ),
    );

Widget _card(List<Widget> children, {EdgeInsets padding = const EdgeInsets.all(16)}) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: padding,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
      ),
    );

class _CycleSetup extends StatefulWidget {
  const _CycleSetup();

  @override
  State<_CycleSetup> createState() => _CycleSetupState();
}

class _CycleSetupState extends State<_CycleSetup> {
  late CycleLife? _fits = fit.cycle.lives.isEmpty ? null : fit.cycle.life;
  late DateTime? _last = fit.cycle.periods.lastOrNull?.start;
  bool _noLast = false;
  late int? _length = fit.cycle.length;
  late int? _bleed = fit.cycle.bleed;

  Future<void> _pick() async {
    final day = await pickCycleDay(context, from: _last);
    if (day != null && mounted) {
      setState(() {
        _last = day;
        _noLast = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final life = _fits;
    final today = fit.cycleToday;
    return _page(
      context,
      'cycle-setup',
      top: Text(t.cycIntro, style: AppTheme.f(15, weight: FontWeight.w600, color: kNightTone.soft, height: 1.45)),
      children: [
      Text(t.cycSetupLife, style: _heading(gc)),
      const SizedBox(height: 10),
      CycleLifePick(value: life, onPick: (l) => setState(() => _fits = l)),
      if (life != null) ...[
        const SizedBox(height: 22),
        Text(life.predicts ? t.cycSetupLast : t.cycSetupLastBleed, style: _heading(gc)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          CycleChip(sentenceCase(t.today), on: _last == today, onTap: () => setState(() {
                _last = today;
                _noLast = false;
              })),
          CycleChip(_last == null || _last == today ? t.cycPickDay : t.shortDate(_last!),
              icon: PhosphorIconsRegular.calendarBlank, on: _last != null && _last != today, onTap: _pick),
          CycleChip(t.cycDontKnow, on: _noLast && _last == null, onTap: () => setState(() {
                _last = null;
                _noLast = true;
              })),
        ]),
        if (life.predicts) ...[
          const SizedBox(height: 22),
          CycleLengthRow(
            label: t.cycUsualCycle,
            value: _length,
            start: 28,
            low: kShortestCycle,
            high: kLongestCycle,
            onChanged: (v) => setState(() => _length = v),
          ),
          const SizedBox(height: 18),
          CycleLengthRow(
            label: t.cycUsualPeriod,
            value: _bleed,
            start: kUsualBleed,
            low: 1,
            high: kLongestBleed,
            onChanged: (v) => setState(() => _bleed = v),
          ),
        ],
        const SizedBox(height: 24),
        GoButton(
          label: t.cycSwitchOn,
          onTap: () {
            HapticFeedback.mediumImpact();
            fit.switchCycleOn(life: life, lastStart: _last, length: _length, bleed: _bleed);
          },
        ),
      ],
      const SizedBox(height: 14),
      Text('${t.cycPrivacy} ${t.cycNotPlan}',
          style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
    ]);
  }
}

class _CyclePage extends StatefulWidget {
  const _CyclePage();

  @override
  State<_CyclePage> createState() => _CyclePageState();
}

class _CyclePageState extends State<_CyclePage> {
  final _calendar = GlobalKey();

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  void _toCalendar() {
    final at = _calendar.currentContext;
    if (at == null) return;
    Scrollable.ensureVisible(at,
        alignment: 0.15, duration: Duration(milliseconds: lookStill(context) ? 0 : 320), curve: Curves.easeOutCubic);
  }

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final log = fit.cycle;
    final today = fit.cycleToday;
    final predicts = log.life.predicts;
    final alert = fit.cycleAlert;
    return _page(
      context,
      'cycle',
      actions: [
        GroundButton(tone: kNightTone, label: t.cycCalendar, icon: PhosphorIconsRegular.calendarBlank, onTap: _toCalendar),
        GroundButton(
            tone: kNightTone, label: t.cycSettings, icon: PhosphorIconsRegular.gearSix, onTap: () => showCycleSettings(context)),
      ],
      top: _head(),
      children: [
        ..._now(context, gc),
        if (alert != null) _alert(gc, alert),
        _card([
          Text(t.cycToday, style: _heading(gc)),
          const SizedBox(height: 12),
          CycleDayFields(day: today, askStart: true),
        ]),
        if (fit.cycleWantsEasy) _easy(context, gc),
        _card([CycleCalendar(key: _calendar)], padding: const EdgeInsets.fromLTRB(14, 12, 14, 16)),
        if (predicts) _patterns(gc),
        if (predicts)
          _card([
            Semantics(
              button: true,
              child: Pressable(
                scale: 0.98,
                onTap: () => showCyclePhasesSheet(context),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Row(children: [
                    Icon(PhosphorIconsRegular.info, size: 22, color: gc.accent),
                    const SizedBox(width: 12),
                    Expanded(child: Text(t.cycPhases, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text))),
                    Icon(PhosphorIconsBold.caretRight, size: 15, color: gc.textSecondary),
                  ]),
                ),
              ),
            ),
          ], padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5)),
        const SizedBox(height: 4),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          LookIcon(LookIcons.heart, size: 20, color: gc.textSecondary),
          const SizedBox(width: 8),
          Flexible(
            child: Text(t.cycOnly, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ),
        ]),
      ],
    );
  }

  Widget _head() {
    final log = fit.cycle;
    final today = fit.cycleToday;
    if (!log.life.predicts) {
      return Row(children: [
        Icon(log.periodOn(today) == null ? PhosphorIconsRegular.drop : PhosphorIconsFill.drop,
            size: 30, color: cycleLapColor(CyclePhase.period)),
        const SizedBox(width: 12),
        Expanded(
          child: DisplayScale(
            child: FitTitle(cycleHeadline(), style: AppTheme.f(27, weight: FontWeight.w800, color: kNightTone.text, height: 1.15)),
          ),
        ),
      ]);
    }
    final p = log.startedBy(today);
    final guess = log.guess(today).$1;
    final phase = log.phaseOn(today, today: today);
    final late = log.lateBy(today) > 0;
    final day = p == null ? null : cycleDays(p.start, today) + 1;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
        container: true,
        label: [
          day == null ? t.cycLastAsk : t.cycRingLabel(day),
          if (phase != null) cyclePhaseName(phase),
          if (phase != null && phase != CyclePhase.period) t.cycEstimated,
          if (!late)
            if (guess?.ovulation case (final from, final to) when !today.isAfter(to))
              '${t.cycOvulationRow}, ${t.cycOvulationRange(cycleRangeText(from, to))}',
        ].join(', '),
        excludeSemantics: true,
        child: CycleLap(
          child: DisplayScale(
            child: day == null
                ? FitTitle(t.cycLastAsk,
                    align: TextAlign.center,
                    lines: 3,
                    style: AppTheme.f(24, weight: FontWeight.w800, color: kNightTone.text, height: 1.15))
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      Text(t.cycDay(day), style: AppTheme.f(38, weight: FontWeight.w800, color: kNightTone.text, height: 1.05)),
                      if (phase != null) ...[
                        const SizedBox(height: 5),
                        Text(phase == CyclePhase.period ? cyclePhaseName(phase) : '${cyclePhaseName(phase)}, ${t.cycEstimated}',
                            style: AppTheme.f(16, weight: FontWeight.w600, color: kNightTone.text)),
                      ],
                    ]),
                  ),
          ),
        ),
      ),
      if (guess != null) ...[const SizedBox(height: 10), const CycleLegend()],
    ]);
  }

  List<Widget> _now(BuildContext context, GymColors gc) {
    final log = fit.cycle;
    final today = fit.cycleToday;
    final (guess, why) = log.guess(today);
    final phase = log.phaseOn(today, today: today);
    final predicts = log.life.predicts;
    final late = log.lateBy(today) > 0;
    final open = log.openOn(today);
    final asking = log.endAskDue(today);
    final ending = open != null && !asking;
    final line = switch (phase) {
      _ when !predicts => null,
      CyclePhase.period => t.cycPeriodLine,
      CyclePhase.follicular => t.cycFollicularLine,
      CyclePhase.ovulation => t.cycOvulationLine,
      CyclePhase.luteal => log.pmsOn(today, today: today) ? t.cycPmsLine : t.cycLutealLine,
      null => null,
    };
    final silence = cycleSilenceText(why);
    final said = <Widget>[
      if (line != null) Text(line, style: AppTheme.f(15, weight: FontWeight.w500, color: gc.text, height: 1.4)),
      if (guess != null) ...[
        if (late)
          Padding(
            padding: EdgeInsets.only(top: line == null ? 0 : 12),
            child: Text(t.cycLate(cycleRangeText(guess.early, guess.late)),
                style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text, height: 1.4)),
          )
        else ...[
          const SizedBox(height: 12),
          _fact(gc, CyclePhase.period, t.cycNext, t.cycExpected(cycleRangeText(guess.early, guess.late))),
          if (guess.ovulation case (final from, final to) when !today.isAfter(to)) ...[
            const SizedBox(height: 10),
            _fact(gc, CyclePhase.ovulation, t.cycOvulationRow, t.cycOvulationRange(cycleRangeText(from, to))),
          ],
        ],
        const SizedBox(height: 12),
        Text('${guess.cycles == 0 ? t.cycBasisSetup : t.cycBasis(guess.cycles)} ${t.cycNotPlan}',
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ] else if (silence != null) ...[
        if (line != null) const SizedBox(height: 10),
        Text(silence, style: _body(gc)),
      ],
    ];
    final go = GoButton(
      label: ending ? (predicts ? t.cycEnded : t.cycBleedEnded) : (predicts ? t.cycStarted : t.cycBleedStarted),
      onTap: () => ending ? endCyclePeriod(context, today) : startCyclePeriod(context, today),
    );
    final other = GoButton(
      label: t.cycOtherDay,
      color: gc.bgRaised2,
      onColor: gc.text,
      onTap: () async {
        final day = await pickCycleDay(context);
        if (day != null && context.mounted) showCycleDaySheet(context, day);
      },
    );
    return [
      if (said.isNotEmpty) _card(said),
      if (asking) ...[_endAsk(context, gc, open!), const SizedBox(height: 12)],
      if (lookBig(context)) ...[go, const SizedBox(height: 8), other] else
        Row(children: [Expanded(flex: 5, child: go), const SizedBox(width: 8), Expanded(flex: 3, child: other)]),
      const SizedBox(height: 12),
    ];
  }

  Widget _fact(GymColors gc, CyclePhase phase, String label, String value) => MergeSemantics(
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(cyclePhaseIcon(phase), size: 18, color: cyclePhaseColor(gc, phase)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Wrap(alignment: WrapAlignment.spaceBetween, spacing: 10, children: [
              Text(label, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.4)),
              Text(value, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.4)),
            ]),
          ),
        ]),
      );

  Widget _endAsk(BuildContext context, GymColors gc, CyclePeriod open) {
    final guess = fit.cycle.assumedEnd(open);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.cycEndAsk, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
        const SizedBox(height: 3),
        Text(t.cycEndAskBody(t.shortDate(open.start)), style: _body(gc)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          CycleChip(t.cycEndYes(t.shortDate(guess)), on: false, onTap: () => endCyclePeriod(context, guess)),
          CycleChip(t.cycOtherDay, on: false, onTap: () async {
            final day = await pickCycleDay(context, from: guess);
            if (day != null && context.mounted) endCyclePeriod(context, day);
          }),
          CycleChip(t.cycEndStill, on: false, onTap: () => fit.changeCycle((c) => c.stillGoing(fit.cycleToday))),
        ]),
      ]),
    );
  }

  Widget _alert(GymColors gc, CycleAlert a) {
    final text = switch (a) {
      CycleAlert.pregnantBleeding => t.cycAlertPregnant,
      CycleAlert.afterMenopause => t.cycAlertMenopause,
      CycleAlert.strongPain => t.cycAlertPain,
      CycleAlert.veryHeavy => t.cycAlertHeavy,
      CycleAlert.longBleeding => t.cycAlertLong,
      CycleAlert.noPeriod => t.cycAlertNone,
      CycleAlert.between => t.cycAlertBetween,
      CycleAlert.shortCycles => t.cycAlertShort,
      CycleAlert.longCycles => t.cycAlertOften(fit.cycleLongLimit),
    };
    return _card(padding: const EdgeInsets.fromLTRB(16, 4, 4, 16), [
      Row(children: [
        Icon(PhosphorIconsRegular.stethoscope, size: 20, color: gc.accent),
        const SizedBox(width: 10),
        Expanded(child: Text(t.cycDoctor, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text))),
        Semantics(
          button: true,
          label: t.tipsClose,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => fit.closeCycleAlert(a),
            child: SizedBox(width: 44, height: 44, child: Icon(PhosphorIconsBold.x, size: 14, color: gc.textSecondary)),
          ),
        ),
      ]),
      Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(text, style: _body(gc)),
          const SizedBox(height: 6),
          Text(t.cycDoctorFoot, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
        ]),
      ),
    ]);
  }

  Widget _easy(BuildContext context, GymColors gc) => _card([
        Text(t.cycEasy, style: _heading(gc)),
        const SizedBox(height: 4),
        Text(t.cycEasyBody, style: _body(gc)),
        const SizedBox(height: 14),
        Wrap(spacing: 8, runSpacing: 8, children: [
          CycleChip(t.cycEasyMove,
              icon: PhosphorIconsRegular.personSimpleTaiChi,
              on: false,
              onTap: () => showMobilitySheet(context, const SplitDay(muscles: ['lowerback', 'glutes', 'hamstrings']), warm: false)),
          CycleChip(t.cycEasyWalk, icon: PhosphorIconsRegular.personSimpleWalk, on: false, onTap: () {
            RunScreen.next = RunActivity.walk;
            fit.goRun();
          }),
        ]),
      ]);

  Widget _patterns(GymColors gc) {
    final found = fit.cyclePatterns;
    final name = AppTheme.f(14, weight: FontWeight.w700, color: gc.text);
    final small = AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    Widget phase(CyclePhase p, [String value = '']) => Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(cyclePhaseIcon(p), size: 14, color: cyclePhaseColor(gc, p)),
          const SizedBox(width: 5),
          Flexible(child: Text('${cyclePhaseName(p)} $value'.trim(), style: small)),
        ]);
    Widget row(Widget icon, String title, List<Widget> text) => Padding(
          padding: const EdgeInsets.only(top: 14),
          child: MergeSemantics(
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              SizedBox(width: 20, height: 20, child: Center(child: icon)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: name),
                  const SizedBox(height: 2),
                  Wrap(spacing: 12, runSpacing: 2, children: text),
                ]),
              ),
            ]),
          ),
        );
    return _card([
      Text(t.cycPatterns, style: _heading(gc)),
      if (found == null) ...[
        const SizedBox(height: 6),
        Text(t.cycPatWait(fit.cycle.spans.length), style: _body(gc)),
      ] else ...[
        if (found.isEmpty) ...[
          const SizedBox(height: 6),
          Text(t.cycPatNone, style: _body(gc)),
        ],
        for (final m in found.metrics)
          row(
            Icon(switch (m.metric) {
              CycleMetric.energy => PhosphorIconsRegular.lightning,
              CycleMetric.sleep => PhosphorIconsRegular.moon,
              CycleMetric.mood => PhosphorIconsRegular.smiley,
              CycleMetric.workouts => PhosphorIconsRegular.barbell,
            }, size: 20, color: gc.accent),
            switch (m.metric) {
              CycleMetric.energy => t.cycPatEnergy,
              CycleMetric.sleep => t.wellSleep,
              CycleMetric.mood => t.wellMood,
              CycleMetric.workouts => t.cycPatWorkouts,
            },
            m.same
                ? [Text(t.cycPatSame, style: small)]
                : [phase(m.high!, _amount(m.metric, m.highValue)), phase(m.low!, _amount(m.metric, m.lowValue))],
          ),
        for (final s in found.signs.take(4))
          row(
            Container(width: 8, height: 8, decoration: BoxDecoration(color: gc.accent, shape: BoxShape.circle)),
            cycleSignName(s.sign),
            s.phase == null ? [Text(t.cycPatAny, style: small)] : [Text(t.cycPatMostly, style: small), phase(s.phase!)],
          ),
        const SizedBox(height: 14),
        Text(t.cycPatFoot(found.cycles), style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ],
    ]);
  }

  static String _amount(CycleMetric m, double v) => switch (m) {
        CycleMetric.sleep => hoursText(v),
        CycleMetric.workouts => decimalText(v.toStringAsFixed(1)),
        _ => t.cycOutOf5(decimalText(v.toStringAsFixed(1))),
      };
}
