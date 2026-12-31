import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/exercise.dart';
import '../models/split.dart';
import '../services/run_tracker.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/easy_plan_ask.dart' show askPlanGoal;
import '../widgets/calendar_card.dart' show planTitleOn;
import '../widgets/dialogs.dart';
import '../widgets/glass.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/race_parts.dart' show programmeLine;
import '../widgets/split_names.dart';
import '../widgets/ui_kit.dart';
import 'log_sport_sheet.dart';
import 'race_setup.dart' show LegDayNote;
import 'routines_screen.dart';
import 'run_screen.dart';

void startSport(BuildContext context, String id) {
  if (id == kStationSport || (fit.raceToday?.session.parts.length ?? 0) > 1) return fit.goRunPlan();
  final gps = RunActivity.values.where((a) => a.exerciseId == id).firstOrNull;
  if (gps == null) return showLogSportSheet(context, sport: id);
  RunScreen.next = gps;
  fit.goRun();
}

void startSplitDay(BuildContext context, SplitDay day) {
  if (day.muscles.isNotEmpty) return fit.startMuscles(day.muscles);
  if (day.sports.isNotEmpty) return startSport(context, day.sports.first);
  showDayPickSheet(context);
}

void showDayPickSheet(BuildContext context, {int? weekday, DateTime? date}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _DayPickSheet(weekday: weekday, date: date),
    );

class _DayPickSheet extends StatefulWidget {
  const _DayPickSheet({this.weekday, this.date});

  final int? weekday;
  final DateTime? date;

  @override
  State<_DayPickSheet> createState() => _DayPickSheetState();
}

class _DayPickSheetState extends State<_DayPickSheet> {
  static const _common = ['outdoor-run', 'outdoor-walk', 'outdoor-cycling', 'jump-rope', 'badminton'];

  late final Set<String> _muscles;
  late final Set<String> _sports;
  late final Set<String> _groups;
  late final List<String> _short;
  bool _allSports = false;
  bool _move = false;
  late final SplitDay? _plan = _weekday == null ? fit.workPlannedOn(_date) : null;
  late final String _planTitle = _weekday == null ? planTitleOn(_date) : '';

  int? get _weekday => widget.weekday;

  DateTime get _date => widget.date ?? todayDate();

  bool get _today => _weekday == null && _date == todayDate();

  DateTime? get _moveTo {
    final plan = _plan;
    return _today && plan != null && !_day.isRest ? fit.moveTarget(plan, _day) : null;
  }

  @override
  void initState() {
    super.initState();
    final now = _weekday == null ? _plan : fit.splitWeek[_weekday];
    _muscles = {...?now?.muscles};
    _sports = {...?now?.sports};
    _short = {..._sports, ..._common}.toList();
    _groups = muscleGroupsOf(_muscles);
  }

  SplitDay get _day => SplitDay(
        muscles: [for (final m in kMuscles) if (_muscles.contains(m.id)) m.id],
        sports: _sports.toList(),
      );

  void _toggle(Set<String> set, String id) {
    HapticFeedback.selectionClick();
    setState(() => set.contains(id) ? set.remove(id) : set.add(id));
  }

  void _group(String id) {
    HapticFeedback.selectionClick();
    final all = kMuscleSets[id]!;
    setState(() {
      if (_groupOn(id)) {
        _groups.remove(id);
        final kept = {for (final g in _groups) if (_groupOn(g)) ...kMuscleSets[g]!};
        _muscles.removeWhere((m) => all.contains(m) && !kept.contains(m));
      } else {
        _groups.add(id);
        _muscles.addAll(all);
      }
    });
  }

  bool _groupOn(String id) => _groups.contains(id) && _muscles.containsAll(kMuscleSets[id]!);

  void _clear() {
    HapticFeedback.selectionClick();
    setState(() {
      _muscles.clear();
      _sports.clear();
      _groups.clear();
    });
  }

  void _save() {
    final day = _day;
    final to = _moveTo;
    if (_weekday != null) {
      if (fit.planIdsOn(_weekday!).isNotEmpty) fit.assignRoutineToDay(_weekday!, null);
      fit.setSplitDay(_weekday!, day);
    } else if (_move && to != null) {
      fit.swapToday(day, planTo: to);
    } else {
      fit.pickDay(_date, day);
    }
    Navigator.of(context).pop();
  }

  void _leave(VoidCallback then) {
    Navigator.of(context).pop();
    then();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final day = _day;
    final today = _today;
    final moveTo = _moveTo;
    return AppSheet(scroll: false, maxHeight: 0.92, children: [
      SheetTitle(today ? t.pickTitle : _weekday != null ? t.weekday(_weekday!) : t.longDate(_date), subtitle: t.pickHint),
      const SizedBox(height: 14),
      Flexible(
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(child: _head(gc, t.pickQuick)),
              if (!day.isRest)
                Padding(
                  padding: const EdgeInsets.only(top: 7),
                  child: LinkButton(t.plateClear, size: 14, color: gc.textSecondary, onTap: _clear),
                ),
            ]),
            _wrap([
              for (final id in kMuscleSets.keys)
                PickChip(
                    label: id == 'push' ? t.pickPush : id == 'pull' ? t.pickPull : muscleSetName(id),
                    on: _groupOn(id),
                    onTap: () => _group(id)),
            ]),
            _head(gc, t.pickSports),
            _wrap([
              for (final id in _allSports ? kLoggableSports : _short)
                PickChip(
                    label: sportName(id),
                    icon: loggableSportIcon(id),
                    look: sportLook(id),
                    on: _sports.contains(id),
                    onTap: () => _toggle(_sports, id)),
              if (!_allSports)
                PickChip(
                    label: t.pickMoreSports,
                    icon: PhosphorIconsRegular.plus,
                    on: false,
                    onTap: () => setState(() => _allSports = true)),
            ]),
            if (today) ...[
              const SizedBox(height: 10),
              OptionGroup([
                OptionItem(t.pickGymCardio,
                    icon: PhosphorIconsRegular.heartbeat,
                    detail: t.pickGymCardioHint,
                    onTap: () => _leave(fit.startCardio)),
              ]),
            ],
            _head(gc, t.pickMuscles),
            _wrap([
              for (final m in kMuscles)
                PickChip(label: t.muscle(m.id), look: muscleLook(m.id), on: _muscles.contains(m.id), onTap: () => _toggle(_muscles, m.id)),
            ]),
            if (today) ...[
              const SizedBox(height: 18),
              OptionGroup([
                OptionItem(t.pickOwnExercises,
                    icon: PhosphorIconsRegular.listPlus,
                    detail: t.pickOwnExercisesHint,
                    onTap: () => _leave(() => fit.startPicking())),
                OptionItem(t.splitTitle,
                    icon: PhosphorIconsRegular.calendarDots,
                    detail: splitName(fit.splitId),
                    onTap: () => _leave(fit.goSplit)),
              ]),
            ],
            if (_weekday == null && fit.dayPickOn(_date) != null) ...[
              const SizedBox(height: 10),
              OptionGroup([
                OptionItem(t.pickBack,
                    icon: PhosphorIconsRegular.arrowCounterClockwise, onTap: () => _leave(() => fit.pickDay(_date, null))),
              ]),
            ],
            const SizedBox(height: 12),
          ]),
        ),
      ),
      const SizedBox(height: 10),
      Semantics(
        liveRegion: true,
        child: Text(splitDayTitle(day),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
      ),
      if (moveTo != null) ...[
        const SizedBox(height: 10),
        Semantics(
          toggled: _move,
          child: Pressable(
            scale: 0.98,
            onTap: () => setState(() => _move = !_move),
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 10, 8),
              decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
              child: Row(children: [
                Expanded(
                  child: Text(t.heroMove(_planTitle, t.weekday(moveTo.weekday)),
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                ),
                const SizedBox(width: 10),
                TinySwitch(on: _move),
              ]),
            ),
          ),
        ),
      ],
      const SizedBox(height: 10),
      PrimaryButton(
          label: day.isRest
              ? t.pickRest
              : today
                  ? t.pickUse
                  : t.pickSaveDay,
          onTap: _save),
    ]);
  }

  Widget _wrap(List<Widget> chips) => Wrap(spacing: 8, runSpacing: 8, children: chips);

  Widget _head(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.only(top: 16, bottom: 9),
        child: Text(text, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
      );
}

class PickChip extends StatelessWidget {
  const PickChip({super.key, required this.label, required this.on, required this.onTap, this.icon, this.look});

  final String label;
  final bool on;
  final LookIconData? look;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final fg = on ? gc.onEmber : gc.text;
    final lead = on ? PhosphorIconsBold.check : icon;
    final own = on ? null : look;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(color: on ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (own != null) ...[LookIcon(own, size: 20), const SizedBox(width: 8)]
            else if (lead != null) ...[Icon(lead, size: 16, color: fg), const SizedBox(width: 8)],
            Flexible(child: Text(label, style: AppTheme.f(14, weight: FontWeight.w700, color: fg))),
          ]),
        ),
      ),
    );
  }
}

Future<bool> confirmNewWeek(BuildContext context) => askConfirm(context,
    title: t.weekUseNewTitle, body: t.weekUseNewBody, confirmLabel: t.weekUseNew, cancelLabel: t.weekKeepOld);

class SplitScreen extends StatelessWidget {
  const SplitScreen({super.key});

  Future<void> _use(BuildContext context, String id) async {
    if (fit.routinesRunWeek) {
      if (!await confirmNewWeek(context)) return;
      fit.clearHandDates();
      fit.stopRoutineWeek();
    }
    if (!context.mounted || id == fit.splitId) return;
    if (fit.splitId == 'custom') {
      final ok = await askConfirm(context,
          title: t.splitReplaceTitle, body: t.splitReplaceBody, confirmLabel: t.splitReplace, danger: true);
      if (!ok) return;
    }
    fit.useSplit(id);
    if (context.mounted) await askPlanGoal(context);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) => SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            ScreenHeader(title: t.splitTitle, onBack: fit.popRoute, titleSize: 22),
            const SizedBox(height: 14),
            Text(t.splitHint, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
            const SizedBox(height: 16),
            ...const RoutinesScreen().planner(context, gc),
            if (fit.routinesRunWeek && fit.splitId.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(t.splitRoutineNote,
                  style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
            ],
            const SizedBox(height: 14),
            GhostButton(label: t.routines, icon: PhosphorIconsRegular.listChecks, onTap: fit.goRoutines),
            const SizedBox(height: 10),
            OptionGroup([
              OptionItem(t.rcTitle,
                  icon: PhosphorIconsRegular.flagCheckered,
                  detail: programmeLine(),
                  onTap: fit.hasProgramme ? fit.goRunPlan : fit.goRaces),
            ]),
            const LegDayNote(),
            const SizedBox(height: 24),
            Text(t.weekStartFrom, style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 12),
            OptionGroup([
              OptionItem(t.splitAuto,
                  detail: t.splitAutoHint,
                  selected: fit.splitId.isEmpty && !fit.routinesRunWeek,
                  onTap: () => unawaited(_use(context, ''))),
              for (final e in kSplitPresets.entries)
                OptionItem(splitName(e.key),
                    detail: t.perWeek(e.value.length),
                    selected: fit.splitId == e.key && !fit.routinesRunWeek,
                    onTap: () => unawaited(_use(context, e.key))),
              if (fit.splitId == 'custom' && !fit.routinesRunWeek)
                OptionItem(t.splitCustom, detail: t.perWeek(fit.splitWeek.length), selected: true, onTap: () {}),
            ]),
          ]),
        ),
      ),
    );
  }
}
