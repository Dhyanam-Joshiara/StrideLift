import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/race_data.dart';
import '../models/race_plan.dart';
import '../models/run_plan.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/race_parts.dart';
import '../widgets/run_plan_parts.dart';
import '../widgets/ui_kit.dart';
import 'races_screen.dart' show RaceCalm;

void openRaceSetup(RaceChoice choice) {
  RaceSetupScreen.choice = choice;
  fit.pushRoute('race-setup');
}

class RaceSetupScreen extends StatefulWidget {
  const RaceSetupScreen({super.key});

  static RaceChoice choice = const RaceChoice.run(RunGoal.first5k);

  @override
  State<RaceSetupScreen> createState() => _RaceSetupScreenState();
}

class _RaceSetupScreenState extends State<RaceSetupScreen> {
  late RaceChoice _choice = RaceSetupScreen.choice;
  late List<int> _days;
  late int _weeks;
  RaceSize _size = RaceSize.gentle;
  DateTime? _race;
  bool? _base;
  bool _doctor = false;
  bool? _adult;
  StationClass _class = !fit.lacks('sex') && fit.profile.sex == 'male' ? StationClass.men : StationClass.women;
  bool _pair = false;
  final Set<Station> _missing = {};
  bool _daysPicked = false;

  RunGoal? get goal => _choice.goal;
  RaceKind? get kind => _choice.kind;
  bool get beginner => goal == RunGoal.first5k;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset({({DateTime? race, List<int> days})? keep}) {
    final k = kind;
    _base = null;
    _doctor = false;
    final next = fit.nextRace;
    final fits = next != null &&
        (k == null ? next.kind.isEmpty && (RunGoal.forKm(next.km) ?? RunGoal.faster5k) == goal : next.kind == k.name);
    _race = keep?.race ?? (fits ? next.date : null);
    final count = keep?.days.length;
    if (k == null) {
      _days = RunPlan.usualDays[count] ?? RunPlan.usualDays[goal == RunGoal.marathon ? 4 : 3]!;
      _weeks = goal!.weeks;
    } else {
      _days = RacePlan.usualDays(k, k.dayChoices.contains(count) ? count! : k.long ? k.dayChoices.first : k.usualDays);
      _weeks = k.weekChoices[k.weekChoices.length ~/ 2];
    }
  }

  void _switch(RaceChoice c) {
    HapticFeedback.selectionClick();
    setState(() {
      final keep = (race: _race, days: _daysPicked ? _days : const <int>[]);
      _choice = RaceSetupScreen.choice = c;
      _reset(keep: keep);
    });
  }

  ({PlanStart start, DateTime from, int first, int skipped, DateTime? better}) get _runFit => RunPlan.fitTo(goal!, todayDate(), race: _race, days: _days, longest: fit.longestMinutes.run);

  ({PlanStart start, DateTime from, int first, int skipped, int weeks, DateTime? better}) get _raceFit => RacePlan.fitTo(kind!, _weeks, todayDate(),
      race: _race, days: _days, size: _size, longest: fit.longestMinutes);

  RunPlan _runPlan() {
    final f = _runFit;
    return RunPlan(
        goal: goal!, days: _days, from: f.from, first: f.first, skipped: f.skipped, race: beginner ? null : _race);
  }

  RacePlan _racePlan() {
    final k = kind!;
    final f = _raceFit;
    return RacePlan(
        kind: k,
        weeks: f.weeks,
        days: _days,
        from: f.from,
        first: f.first,
        skipped: f.skipped,
        young: _young,
        race: _race,
        size: _size,
        stationClass: _class,
        doubles: k == RaceKind.stations && _pair,
        missing: k == RaceKind.stations ? {..._missing} : const {});
  }

  bool get _young => kind != null && (fit.adultForRaces == false || _adult == false);

  bool get _hard => kind != null || goal == RunGoal.half || goal == RunGoal.marathon;
  bool get _adultOnly => kind?.adult ?? (goal == RunGoal.half || goal == RunGoal.marathon);

  Future<void> _start() async {
    final now = RaceChoice.now;
    if (now != null) {
      final ok = await askConfirm(context,
          title: t.rcSwapTitle, body: t.rcSwapBody(now.name), confirmLabel: t.rcSwapGo, cancelLabel: t.cancel);
      if (!ok || !mounted) return;
    }
    kind == null ? fit.startRunProgram(_runPlan()) : fit.startRacePlan(_racePlan());
    HapticFeedback.mediumImpact();
    fit
      ..popRoute()
      ..pushRoute('run-plan');
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    const tone = GroundTone.bib;
    final known = fit.adultForRaces;
    final under = _adultOnly && (known == false || _adult == false);
    final askAge = _adultOnly && known == null && _adult == null;
    final care = _hard ? fit.raceCare : {if (fit.expecting) RaceCare.pregnant};
    final ready = _baseSeen || _base == true;
    final notes = under || !ready ? const <Widget>[] : _dateNotes();
    final (warn, better) = _warning();
    final canStart = !under && !askAge && ready && (care.isEmpty || _doctor);
    final shorter = _shorter;
    return Ground(
      key: ValueKey(_choice),
      tone: tone,
      pinned: _choice.name,
      top: _top(tone),
      sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (under)
          RaceNote(lines: [t.rcUnder], look: LookIcons.finish)
        else ...[
          _asks(gc),
          if (askAge) ...[const SizedBox(height: 12), _age()],
          if (care.isNotEmpty) ...[const SizedBox(height: 12), _care(care)],
          const SizedBox(height: 12),
          _choices(gc),
          if (kind == RaceKind.stations) ...[const SizedBox(height: 12), _stations(gc)],
          if (!beginner) ...[const SizedBox(height: 12), _which(gc)],
          for (final n in _clashNotes()) ...[const SizedBox(height: 12), n],
          for (final n in notes) ...[const SizedBox(height: 12), n],
          if (ready && warn != null) ...[
            const SizedBox(height: 12),
            RaceNote(lines: [warn], look: LookIcons.calendar),
          ],
          if (ready ? _safeNote() : null case final text?) ...[
            const SizedBox(height: 12),
            RaceNote(lines: [text], look: LookIcons.shoe),
          ],
          const SizedBox(height: 14),
          _preview(gc),
        ],
        const SizedBox(height: 12),
        RaceCalm(other: kind != null),
      ]),
      bar: under
          ? null
          : ready && warn != null
              ? Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (better != null && shorter == null)
                    GoButton(label: t.shortDateYear(better), onTap: () => setState(() => _race = better))
                  else if (shorter != null)
                    GoButton(label: t.rpChooseGoal(shorter.name), onTap: () => _switch(shorter)),
                  Center(child: LinkButton(t.rpStartAnyway, onTap: canStart ? _start : () => _missingStep(care))),
                ])
              : GoButton(label: t.rcStart, onTap: canStart ? _start : () => _missingStep(care)),
    );
  }

  void _missingStep(Set<RaceCare> care) => showNotchToast(
      context,
      !_baseSeen && _base == false
          ? t.rcBaseFirst
          : care.isEmpty || !_baseSeen && _base != true
              ? t.rcOpenQuestion
              : t.rcDoctorTitle,
      icon: PhosphorIconsRegular.info, accent: context.gc.warn);

  RaceChoice? get _shorter => switch ((goal?.shorter, kind?.shorter)) {
        (final g?, _) => RaceChoice.run(g),
        (_, final k?) => RaceChoice.race(k),
        _ => null,
      };

  Widget _top(GroundTone tone) {
    final style = AppTheme.f(22, weight: FontWeight.w700, color: tone.text, height: 1.15);
    final (big, unit) = switch (kind) {
      null => (decimalText(goal!.km == goal!.km.roundToDouble() ? '${goal!.km.round()}' : goal!.km.toStringAsFixed(1)), 'km'),
      RaceKind.stations => ('8 x 1', 'km'),
      final k => (decimalText((k.swimM / 1000 + k.rideKm + k.runKm).toStringAsFixed(k.long ? 0 : 1)), 'km'),
    };
    final small = lookBig(context) || lookNarrow(context);
    final weeks = Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(PhosphorIconsRegular.clock, size: 17, color: tone.text),
      const SizedBox(width: 6),
      Text(t.rcWeeksN(!_shortened ? _planWeeks : kind == null ? _runPlan().shownWeeks : _racePlan().shownWeeks), style: AppTheme.f(15, weight: FontWeight.w700, color: tone.text)),
    ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        GroundButton(
            tone: tone,
            label: MaterialLocalizations.of(context).backButtonTooltip,
            icon: PhosphorIconsBold.caretLeft,
            onTap: fit.popRoute),
        const SizedBox(width: 12),
        Expanded(
            child: Text(_choice.name, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text, height: 1.2))),
        if (!small) ...[const SizedBox(width: 8), weeks],
      ]),
      const SizedBox(height: 10),
      DisplayScale(
        child: MergeSemantics(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
              Text(ltr(big),
                  style: AppTheme.f(76, weight: FontWeight.w800, color: tone.text, height: 1, letterSpacing: -2.5)),
              const SizedBox(width: 8),
              Text(unit, style: style),
            ]),
          ),
        ),
      ),
      if (small) Padding(padding: const EdgeInsets.only(top: 4), child: weeks),
      const SizedBox(height: 6),
      Text(_choice.what, style: AppTheme.f(15, weight: FontWeight.w600, color: tone.text, height: 1.35)),
      const SizedBox(height: 16),
      _bars(),
      const SizedBox(height: 6),
    ]);
  }

  String? _safeNote() {
    final (first, top) = switch (kind) {
      null => switch (_runPlan()) {
          final p when p.skipped > 0 => _span([for (final i in p.order.take(p.order.length - 1)) p.longestIn(i)]),
          _ => (0, 0),
        },
      _ => switch (_racePlan()) {
          final p when p.skipped > 0 => _span([for (final i in p.order.take(p.order.length - 1)) p.longestIn(i)]),
          _ => (0, 0),
        },
    };
    return first == 0 ? null : top > first ? t.rcSafeStart(first, top) : t.rcSafeStay(first);
  }

  bool get _shortened => !beginner && (kind == null ? _runFit.skipped : _raceFit.skipped) > 0;

  static (int, int) _span(List<int> all) => all.isEmpty ? (0, 0) : (all.first, all.reduce(math.max));

  int get _planWeeks => kind == null ? goal!.weeks : _racePlan().weeks;

  Widget _bars() {
    if (kind != null) {
      final p = _racePlan();
      return BarsByWeek(
          title: t.rcHoursByWeek,
          values: [for (final i in p.skipped > 0 ? p.order : [for (var i = 0; i < p.weeks; i++) i]) p.weekMinutes(i) / 60],
          text: (h) => t.rcHours(hoursText(h)));
    }
    final values = [
      if (beginner)
        for (final l in kRunLadder) l.run / 60
      else if (_runPlan() case final p)
        for (final i in p.skipped > 0 ? p.order : [for (var i = 0; i < p.weeks; i++) i]) p.longestIn(i).toDouble(),
    ];
    return BarsByWeek(
        title: t.rcLongestByWeek,
        values: values,
        text: (m) => m >= 60
            ? t.wellHours(m ~/ 60, m.round() % 60)
            : ltr('${decimalText(m.toStringAsFixed(m == m.roundToDouble() ? 0 : 1))} min'));
  }

  bool get _baseSeen {
    final k = kind;
    if (k != null) return k != RaceKind.sprint && fit.raceBaseLogged(k, _planWeeks);
    return beginner || (fit.longestRunBefore(DateTime.now()) ?? 0) >= goal!.baseKm;
  }

  ({double low, double high, double usual}) get _hours {
    if (kind != null) {
      final h = _racePlan().hours;
      return (low: h.first, high: h.peak, usual: h.usual);
    }
    final p = _runPlan();
    final all = [
      for (final i in beginner
          ? [for (var i = 0; i < p.weeks; i++) i]
          : p.order.length > 1
              ? p.order.take(p.order.length - 1)
              : p.order)
        (beginner
                ? RunPlan.ladderRun(i).minutes * 3
                : RunPlan.slots[_days.length]!.fold(0, (a, s) => a + p.runFor(s, i).minutes)) /
            60,
    ];
    return (low: all.first, high: all.reduce(math.max), usual: all.reduce((a, b) => a + b) / all.length);
  }

  Widget _asks(GymColors gc) {
    final h = _hours;
    final rows = <Widget>[
      if (!beginner) _baseRow(gc),
      _need(gc, LookIcons.stopwatch, 
          hoursText(h.low) == hoursText(h.high)
              ? t.rcNeedTimeOne(hoursText(h.low))
              : t.rcNeedTime(hoursText(h.low), hoursText(h.high)),
          h.usual > h.low + .25 ? t.rcNeedTimeMore(hoursText(h.usual)) : t.rcNeedTimeFlat(hoursText(h.usual))),
      switch (kind) {
        null => _need(gc, LookIcons.shoe, t.rcNeedShoes, t.rcNeedShoesMore),
        RaceKind.stations => _need(gc, LookIcons.sled, t.rcNeedGym, t.rcNeedGymMore),
        _ => _need(gc, LookIcons.bike, t.rcNeedTri, t.rcNeedTriMore),
      },
      if (!beginner) _need(gc, LookIcons.leg, t.rcNeedLegs, t.rcNeedLegsMore),
    ];
    return _box(gc, title: t.rcAsks, children: [
      for (final (i, r) in rows.indexed) ...[
        if (i > 0) Divider(height: 1, thickness: 1, color: gc.border),
        r,
      ],
    ]);
  }

  Widget _box(GymColors gc, {String? title, required List<Widget> children}) => Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (title != null) ...[
            Semantics(
                header: true,
                child: Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.2))),
            const SizedBox(height: 6),
          ],
          ...children,
        ]),
      );

  Widget _need(GymColors gc, LookIconData look, String title, String detail, {Widget? end, List<Widget> below = const []}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            LookIcon(look, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                const SizedBox(height: 2),
                Text(detail, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
              ]),
            ),
            if (end != null) ...[const SizedBox(width: 10), end],
          ]),
          ...below,
        ]),
      );

  Widget _baseRow(GymColors gc) {
    final k = kind;
    final seen = _baseSeen;
    final title = k == null ? t.rcBaseRun(runLength(goal!.baseKm)) : baseText(k, _planWeeks);
    final longest = k == null ? fit.longestRunBefore(DateTime.now()) : null;
    if (seen || _base == true) {
      return _need(gc, k == null || k == RaceKind.stations ? LookIcons.run : LookIcons.swim, title,
          !seen ? t.rcBaseSaid : longest == null ? t.rcBaseSeen : t.rcBaseSeenMonth(runLength(longest)),
          end: Icon(PhosphorIconsFill.checkCircle, size: 24, color: gc.sage));
    }
    final shorter = _shorter;
    final first = shorter ?? const RaceChoice.run(RunGoal.first5k);
    return _need(gc, k == null || k == RaceKind.stations ? LookIcons.run : LookIcons.swim, title,
        k == null ? t.rpBaseAsk(runLength(goal!.baseKm)) : t.rcBaseAsk,
        below: [
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            ChoicePill(t.rpYes, on: false, onTap: () => setState(() => _base = true)),
            ChoicePill(t.rpNotYet, on: _base == false, onTap: () => setState(() => _base = false)),
          ]),
          if (_base == false) ...[
            const SizedBox(height: 12),
            Text(
                switch (k) {
                  null => t.rpBaseMissing(first.name),
                  RaceKind.stations => t.rcBaseNoStations,
                  RaceKind.sprint => t.rcBaseNoSprint,
                  _ => t.rcBaseNoTri(first.name),
                },
                style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.4)),
            const SizedBox(height: 10),
            QuietButton(t.rpChooseGoal(first.name), onTap: () => _switch(first)),
          ],
        ]);
  }

  Widget _age() => RaceNote(lines: [t.rcAdultAsk], look: LookIcons.finish, children: [
        Wrap(spacing: 8, runSpacing: 8, children: [
          ChoicePill(t.rpYes, on: false, onTap: () => setState(() => _adult = true)),
          ChoicePill(t.rcNo, on: false, onTap: () => setState(() => _adult = false)),
        ]),
      ]);

  Widget _care(Set<RaceCare> care) => RaceNote(
        title: t.rcDoctorTitle,
        look: LookIcons.heart,
        lines: [
          for (final c in care)
            switch (c) {
              RaceCare.age => t.rcDoctorAge,
              RaceCare.heart => t.rcDoctorHeart,
              RaceCare.pressure => t.rcDoctorPressure,
              RaceCare.pregnant => t.rcDoctorPregnant,
              RaceCare.pause => t.rcDoctorPause,
            },
        ],
        children: [
          Semantics(
            checked: _doctor,
            button: true,
            child: Pressable(
              scale: 0.98,
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _doctor = !_doctor);
              },
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 48),
                child: Row(children: [
                  Icon(_doctor ? PhosphorIconsFill.checkSquare : PhosphorIconsRegular.square,
                      size: 26, color: _doctor ? context.gc.sage : context.gc.textSecondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(t.rcDoctorOk,
                        style: AppTheme.f(15, weight: FontWeight.w700, color: context.gc.text, height: 1.3)),
                  ),
                ]),
              ),
            ),
          ),
        ],
      );

  Widget _pills<T>(GymColors gc, String title, List<(T, String)> all, bool Function(T) on, void Function(T) pick,
          {String? hint}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          if (hint != null) ...[
            const SizedBox(height: 3),
            Text(hint, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          ],
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final (v, label) in all)
              ChoicePill(label, on: on(v), onTap: () {
                HapticFeedback.selectionClick();
                setState(() => pick(v));
              }),
          ]),
        ]),
      );

  Widget _choices(GymColors gc) {
    final k = kind;
    return _box(gc, children: [
      if (k != null) ...[
        _pills(gc, k == RaceKind.stations ? t.rcWho : t.rcTime, [
          (RaceSize.gentle, k == RaceKind.stations ? t.rcFirstTime : '${t.rcTimeLow}, ${_most(RaceSize.gentle)}'),
          (RaceSize.normal, k == RaceKind.stations ? t.rcAgain : '${t.rcTimeNormal}, ${_most(RaceSize.normal)}'),
        ], (s) => s == _size, (s) => _size = s),
        _pills(gc, t.rcWeeks, [for (final w in k.weekChoices) (w, '$w')], (w) => w == _planWeeks, (w) => _weeks = w),
      ],
      if (!beginner)
        _pills(
            gc,
            k == null ? t.rpPerWeek : t.rcDaysWeek,
            [for (final n in k?.dayChoices ?? RunPlan.slots.keys) (n, '$n')],
            (n) => n == _days.length,
            (n) {
              _daysPicked = true;
              _days = k == null ? RunPlan.usualDays[n]! : RacePlan.usualDays(k, n);
            })
      else ...[
        Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 8),
          child: Text(t.rpDays, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text)),
        ),
        RunWeekdays(days: _days, onDays: (d) => setState(() => _days = d)),
      ],
      if (!beginner) _raceDay(gc),
    ]);
  }

  String _most(RaceSize size) {
    final k = kind!;
    final h = RacePlan(kind: k, weeks: _planWeeks, days: _days, from: todayDate(), size: size).hours;
    return t.rcHoursRange(hoursText(h.first), hoursText(h.peak));
  }

  Widget _raceDay(GymColors gc) {
    final race = _race;
    return Row(children: [
      Expanded(
        child: Semantics(
          button: true,
          child: Pressable(
            scale: 0.98,
            onTap: () async {
              final day = await pickRaceDate(context, race);
              if (day != null && mounted) setState(() => _race = day);
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Row(children: [
                LookIcon(LookIcons.finish, size: 26),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text(t.rcRaceDay, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                    Text(race == null ? t.rpRaceNone : t.fullDate(race),
                        style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ]),
                ),
                if (race == null) Icon(PhosphorIconsBold.caretRight, size: 15, color: gc.textTertiary),
              ]),
            ),
          ),
        ),
      ),
      if (race != null)
        Semantics(
          button: true,
          label: t.rpRaceNone,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _race = null),
            child: SizedBox(
                width: 44, height: 44, child: Icon(PhosphorIconsRegular.x, size: 17, color: gc.textTertiary)),
          ),
        ),
    ]);
  }

  Widget _stations(GymColors gc) {
    String kg(double v) => fit.weightValue(v);
    final c = _class;
    return _box(gc, children: [
      _pills(gc, t.rcStationsWord, [(false, t.rcAlone), (true, t.rcPair)], (v) => v == _pair, (v) {
        _pair = v;
        if (v && _class.pro) _class = _class == StationClass.menPro ? StationClass.men : StationClass.women;
        if (!v && _class == StationClass.mixed) _class = StationClass.women;
      }),
      if (_young)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(t.rcYoung, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.4)),
        )
      else
        _pills(
          gc,
          t.rcClass,
          [
            (StationClass.women, t.rcClassWomen),
            (StationClass.men, t.rcClassMen),
            if (_pair) (StationClass.mixed, t.rcClassMixed),
            if (!_pair) (StationClass.womenPro, t.rcClassWomenPro),
            if (!_pair) (StationClass.menPro, t.rcClassMenPro),
          ],
          (v) => v == _class,
          (v) => _class = v,
          hint: t.rcClassHint(kg(c.push), kg(c.pull), kg(c.carry), kg(c.bag), kg(c.ball))
              .replaceAll(' kg', ' ${fit.units}')),
      StationKit(missing: _missing, onChange: (m) => setState(() => _missing
        ..clear()
        ..addAll(m))),
    ]);
  }

  List<String> get _slotNames => kind == null
      ? [for (final s in RunPlan.slots[_days.length]!) runKindName(s)]
      : [for (final s in RacePlan.slotsFor(kind!, _days.length)) slotName(s)];

  Widget _which(GymColors gc) =>
      _box(gc, title: t.rcWhichDay, children: [SlotDays(names: _slotNames, days: _days, onDays: (d) => setState(() => _days = d))]);

  List<Widget> _clashNotes() {
    final k = kind;
    final close = k == null ? runClashes(_days) : RacePlan.clashesIn(k, _days);
    final big = k == null ? {if (!beginner) _days.last} : RaceState.bigDaysOf(k, _days);
    return [
      for (final (a, b) in close.take(1))
        RaceNote(lines: [t.rcClose(t.weekday(a), t.weekday(b))], look: LookIcons.leg),
      LegDayNote(big: big),
    ];
  }

  (String?, DateTime?) _warning() {
    if (beginner) return (null, null);
    final k = kind;
    if (k == null) {
      final f = _runFit, p = _runPlan();
      if (f.start == PlanStart.tooShort) return (t.rcTooShort(p.order.length, t.shortDateYear(f.better!)), f.better);
      return (_bigStep(p.longestIn(f.first)), null);
    }
    final f = _raceFit, p = _racePlan();
    if (f.start == PlanStart.tooShort) return (t.rcTooShort(p.order.length, t.shortDateYear(f.better!)), f.better);
    return (_bigStep(p.longestIn(f.first)), null);
  }

  String? _bigStep(int first) {
    final longest = fit.longestMinutes.run;
    return longest > 0 && first > longest * 1.4 ? t.rpBigStep(first) : null;
  }

  List<Widget> _dateNotes() {
    if (beginner) return const [];
    final (start, from, first, weeks) = switch (kind) {
      null => switch ((_runFit, _runPlan())) { (final f, final p) => (f.start, f.from, f.first, p.order.length) },
      _ => switch ((_raceFit, _racePlan())) { (final f, final p) => (f.start, f.from, f.first, p.order.length) },
    };
    final text = switch (start) {
      PlanStart.later => t.rcStartsOn(t.longDate(from)),
      PlanStart.late when first > 0 && !_shortened => t.rcStartsLate(weeks, first + 1),
      PlanStart.now when from.isAfter(todayDate()) => t.rcStartsMonday(t.longDate(from)),
      _ => null,
    };
    return [if (text != null) RaceNote(lines: [text], look: LookIcons.calendar)];
  }

  Widget _preview(GymColors gc) {
    final style = AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.45);
    if (beginner) return Text(t.rpPreview5k, style: style);
    if (kind != null) return const SizedBox.shrink();
    final p = _runPlan();
    final (first, top) = _span([for (final i in p.order) p.longestIn(i)]);
    return Text(t.rpPreview(_days.length, first, top), style: style);
  }
}

List<(int, int)> runClashes(List<int> days) {
  final slots = RunPlan.slots[days.length] ?? const <RunKind>[];
  final heavy = {
    for (final (i, d) in days.indexed)
      if (i < slots.length && const {RunKind.quality, RunKind.steady, RunKind.long}.contains(slots[i])) d,
  };
  return [for (var d = 1; d <= 7; d++) if (heavy.contains(d) && heavy.contains(d % 7 + 1)) (d, d % 7 + 1)];
}

class StationKit extends StatelessWidget {
  const StationKit({super.key, required this.missing, required this.onChange});

  final Set<Station> missing;
  final ValueChanged<Set<Station>> onChange;

  static List<(Set<Station>, String)> get _kit => [
        ({Station.sledPush, Station.sledPull}, t.rcGymSled),
        ({Station.ski}, t.rcGymSki),
        ({Station.row}, t.rcGymRow),
        ({Station.lunge}, t.rcGymBag),
        ({Station.wallBall}, t.rcGymBall),
      ];

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.rcGym, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
        const SizedBox(height: 3),
        Text(t.rcGymHint, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (all, label) in _kit)
            ChoicePill(label, on: missing.containsAll(all), onTap: () {
              HapticFeedback.selectionClick();
              onChange(missing.containsAll(all) ? missing.difference(all) : {...missing, ...all});
            }),
        ]),
      ]),
    );
  }
}

class SlotDays extends StatelessWidget {
  const SlotDays({super.key, required this.names, required this.days, required this.onDays});

  final List<String> names;
  final List<int> days;
  final ValueChanged<List<int>> onDays;

  Future<void> _pick(BuildContext context, int slot) async {
    final day = await showAppSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => AppSheet(children: [
        SheetTitle(names[slot], subtitle: t.rcMoveTitle),
        const SizedBox(height: 16),
        OptionGroup([
          for (var i = 0; i < 7; i++)
            if (fit.weekdayAt(i) case final d)
              OptionItem(t.weekday(d),
                  selected: d == days[slot],
                  detail: d == days[slot]
                      ? null
                      : days.contains(d)
                          ? t.rcTrades(names[days.indexOf(d)])
                          : t.rcFree,
                  onTap: () => Navigator.of(sheet).pop(d)),
        ]),
      ]),
    );
    if (day == null || day == days[slot]) return;
    HapticFeedback.selectionClick();
    final next = [...days];
    final other = next.indexOf(day);
    if (other >= 0) next[other] = next[slot];
    next[slot] = day;
    onDays(next);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final order = [for (var i = 0; i < 7; i++) if (days.contains(fit.weekdayAt(i))) days.indexOf(fit.weekdayAt(i))];
    return Column(children: [
      for (final (n, slot) in order.indexed) ...[
        if (n > 0) Divider(height: 1, thickness: 1, color: gc.border),
        Semantics(
          button: true,
          label: '${t.weekday(days[slot])}, ${names[slot]}',
          excludeSemantics: true,
          onTap: () => _pick(context, slot),
          child: Pressable(
            scale: 0.98,
            onTap: () => _pick(context, slot),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(children: [
                SizedBox(
                  width: 56,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(t.weekdayShort(days[slot]),
                        style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(names[slot],
                      style: AppTheme.f(15.5, weight: FontWeight.w600, color: gc.text, height: 1.3)),
                ),
                const SizedBox(width: 8),
                Icon(PhosphorIconsBold.caretRight, size: 14, color: gc.textTertiary),
              ]),
            ),
          ),
        ),
      ],
    ]);
  }
}

class LegDayNote extends StatelessWidget {
  const LegDayNote({super.key, this.big});

  final Set<int>? big;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final close = big == null ? fit.legsBeforeRace : null;
          if (close != null) return RaceNote(look: LookIcons.leg, lines: [t.rcLegsRace(t.weekday(close.weekday))]);
          final clash = fit.legClashes(big).firstOrNull;
          if (clash == null) return const SizedBox.shrink();
          final to = fit.betterLegDay(clash.legs, big);
          return RaceNote(
            look: LookIcons.leg,
            lines: [t.rcLegs(t.weekday(clash.legs), t.weekday(clash.big))],
            children: [
              if (to != null)
                QuietButton(
                  t.rcLegsMove(t.weekday(to)),
                  onTap: () {
                    HapticFeedback.lightImpact();
                    fit.swapSplitDays(clash.legs, to);
                    showNotchToast(context, t.rcLegsMoved(t.weekday(to)),
                        icon: PhosphorIconsRegular.check,
                        accent: context.gc.sage,
                        action: t.rcUndo,
                        onTap: () => fit.swapSplitDays(clash.legs, to));
                  },
                )
              else
                QuietButton(t.rcLegsOpen, onTap: fit.goSplit),
            ],
          );
        },
      );
}
