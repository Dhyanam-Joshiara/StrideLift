import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/day_sleep.dart';
import '../models/wellness.dart';
import '../screens/wellness_screen.dart' show hoursText;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'day_answers.dart';
import 'dialogs.dart';
import 'glass.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

String napText(int minutes) => minutes < 60 ? t.rcMin(minutes) : hoursText(minutes / 60);

String sleepTimes(SleepSpan s) => '${t.clockTime(s.from)} – ${t.clockTime(s.to)}';

String sleepKind(SleepEntry e) => e.nap || e.minutes < kLongSleepMin ? t.napWord : t.napSecond;

String sleepParts(DaySleep d) {
  final night = d.nightMin;
  if (night == null) return d.napMin == 0 ? '' : t.napNoNight(napText(d.napMin));
  if (d.napMin == 0) return '';
  final second = d.others.any((e) => sleepKind(e) == t.napSecond);
  return second ? t.napSumMore(hoursText(night / 60), napText(d.napMin)) : t.napSum(hoursText(night / 60), napText(d.napMin));
}

Future<bool> askJoinSleep(BuildContext context, DateTime bed, DateTime wake, List<SleepEntry> clash) => askConfirm(
      context,
      title: t.napClashTitle,
      body: t.napClashBody([for (final e in clash) sleepTimes(spanOf(e))].join(', ')),
      cancelLabel: t.napClashChange,
      confirmLabel: t.napClashJoin(sleepTimes(joinedSpan([(from: bed, to: wake), for (final e in clash) spanOf(e)]))),
    );

void _undoable(BuildContext page, String text, List<SleepEntry> before) =>
    showNotchToast(page, text, icon: PhosphorIconsFill.moon, accent: page.gc.info, action: t.undo, onTap: () => fit.putSleepsBack(before));

void joinAndTell(BuildContext page, List<SleepEntry> before, SleepEntry keep, List<SleepEntry> parts) {
  if (!fit.joinSleeps(keep, parts)) {
    fit.putSleepsBack(before);
    showNotchToast(page, t.napTooLong, icon: PhosphorIconsRegular.warningCircle, accent: page.gc.warn);
    return;
  }
  final whole = joinedSpan([for (final e in [keep, ...parts]) spanOf(e)]);
  _undoable(page, t.napJoined(sleepTimes(whole)), before);
}

String _added(int minutes) => (minutes < 180 ? t.napAdded : t.sleepAdded)(napText(minutes));

void addNapAndTell(BuildContext page, DateTime day, int minutes, {SleepEntry? replacing}) {
  final before = fit.allSleeps;
  HapticFeedback.mediumImpact();
  fit.addNap(day, minutes, replacing: replacing);
  _undoable(page, replacing == null ? t.napAdded(napText(minutes)) : t.napSaved, before);
}

void removeSleepPart(BuildContext page, SleepEntry e) {
  final before = fit.allSleeps;
  fit.deleteSleep(e);
  _undoable(page, sleepKind(e) == t.napWord ? t.napRemoved : t.napSecondRemoved, before);
}

class NapChoices extends StatelessWidget {
  const NapChoices({super.key, required this.onMinutes, required this.onOwn, this.minutes, this.own = false});

  final ValueChanged<int> onMinutes;
  final VoidCallback onOwn;
  final int? minutes;
  final bool own;

  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: [
        for (final m in kNapChoices) AnswerChip(napText(m), on: !own && m == minutes, onTap: () => onMinutes(m)),
        AnswerChip(t.napOwn, on: own, onTap: onOwn),
      ]);
}

class NapRow extends StatelessWidget {
  const NapRow(this.entry, {super.key, this.indent = 0, this.dated = false});

  final SleepEntry entry;
  final double indent;
  final bool dated;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final kind = sleepKind(entry);
    final times = entry.timed ? sleepTimes(spanOf(entry)) : null;
    return Semantics(
      button: true,
      label: [if (dated) t.shortDate(entry.day), kind, ?times, napText(entry.minutes)].join(', '),
      excludeSemantics: true,
      onTap: () => showNapSheet(context, entry.day, entry: entry),
      child: Pressable(
        scale: 0.98,
        onTap: () => showNapSheet(context, entry.day, entry: entry),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            SizedBox(width: indent),
            SizedBox(width: 28, child: Icon(PhosphorIconsFill.moon, size: 16, color: gc.info.withValues(alpha: 0.6))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (dated) Text(t.shortDate(entry.day), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                    Text([kind, ?times].join(' · '),
                        style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
                  ]),
            ),
            const SizedBox(width: 10),
            Text(napText(entry.minutes), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.textSecondary)),
            const SizedBox(width: 8),
            Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}

class DayNaps extends StatefulWidget {
  const DayNaps(this.day, {super.key, this.except});

  final DateTime day;
  final SleepEntry? except;

  @override
  State<DayNaps> createState() => _DayNapsState();
}

class _DayNapsState extends State<DayNaps> {
  bool _open = false;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final rows = sleepsBeside(widget.day, widget.except);
    final slept = fit.daySleepOn(widget.day);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final e in rows) NapRow(e),
      if (slept.phoneNap)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text('${t.napShort(napText(slept.napMin))} · ${t.napPhone}',
              style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary)),
        ),
      if (rows.isNotEmpty) const SizedBox(height: 6),
      if (_open) ...[
        Text(t.napAdd, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
        const SizedBox(height: 8),
        NapChoices(
          onMinutes: (m) {
            setState(() => _open = false);
            addNapAndTell(context, widget.day, m);
          },
          onOwn: () {
            setState(() => _open = false);
            showNapSheet(context, widget.day, own: true);
          },
        ),
        const SizedBox(height: 8),
        Text(t.napTwice, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
      ] else
        GhostButton(label: t.napAdd, icon: PhosphorIconsBold.moon, onTap: () => setState(() => _open = true)),
    ]);
  }
}

List<SleepEntry> sleepsBeside(DateTime day, SleepEntry? except) {
  final main = except ?? fit.sleepOn(day);
  final key = DateTime(day.year, day.month, day.day);
  return [for (final e in fit.allSleeps) if (e.day == key && e.id != main?.id) e]..sort((a, b) => a.wake.compareTo(b.wake));
}

class SleepTimeBox extends StatelessWidget {
  const SleepTimeBox({super.key, required this.icon, required this.label, required this.value, required this.onTap});

  final IconData icon;
  final String label;
  final TimeOfDay value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: Pressable(
        scale: 0.97,
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(icon, size: 19, color: gc.accent),
            const SizedBox(height: 10),
            Text(label, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(value.format(context), style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text)),
            ),
          ]),
        ),
      ),
    );
  }
}

({DateTime bed, DateTime wake}) sleepClock(DateTime day, TimeOfDay bed, TimeOfDay wake) {
  final up = DateTime(day.year, day.month, day.day, wake.hour, wake.minute);
  final same = DateTime(day.year, day.month, day.day, bed.hour, bed.minute);
  return (bed: same.isBefore(up) ? same : DateTime(day.year, day.month, day.day - 1, bed.hour, bed.minute), wake: up);
}

void showNapSheet(BuildContext context, DateTime day, {SleepEntry? entry, bool own = false}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => NapSheet(day: day, entry: entry, own: own),
    );

class NapSheet extends StatefulWidget {
  const NapSheet({super.key, required this.day, this.entry, this.own = false});

  final DateTime day;
  final SleepEntry? entry;
  final bool own;

  @override
  State<NapSheet> createState() => _NapSheetState();
}

class _NapSheetState extends State<NapSheet> {
  late bool _own = widget.own || (widget.entry?.timed ?? false);
  late TimeOfDay _bed;
  late TimeOfDay _wake;

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    final now = DateTime.now();
    final day = widget.day;
    final isToday = DateTime(now.year, now.month, now.day) == DateTime(day.year, day.month, day.day) && now.hour > 0;
    final up = e != null && e.timed
        ? e.wake
        : isToday
            ? now.subtract(Duration(minutes: now.minute % 5))
            : DateTime(day.year, day.month, day.day, 14, 30);
    _wake = TimeOfDay.fromDateTime(up);
    _bed = TimeOfDay.fromDateTime(e != null && e.timed ? e.bed : up.subtract(Duration(minutes: e?.minutes ?? 30)));
  }

  BuildContext get _page => Navigator.of(context).context;

  void _preset(int minutes) {
    final page = _page;
    addNapAndTell(page, widget.day, minutes, replacing: widget.entry);
    Navigator.of(context).pop();
  }

  Future<void> _pick(bool bed) async {
    final picked = await showTimePicker(
        context: context, initialTime: bed ? _bed : _wake, helpText: bed ? t.wellBed : t.wellWake);
    if (picked == null || !mounted) return;
    setState(() => bed ? _bed = picked : _wake = picked);
  }

  Future<void> _save() async {
    final at = sleepClock(widget.day, _bed, _wake);
    final page = _page;
    final before = fit.allSleeps;
    final clash = fit.clashesWith(at.bed, at.wake, except: widget.entry);
    if (clash.isNotEmpty && !await askJoinSleep(context, at.bed, at.wake, clash)) return;
    if (!mounted || !page.mounted) return;
    HapticFeedback.mediumImpact();
    if (clash.isEmpty) {
      fit.saveSecondSleep(bed: at.bed, wake: at.wake, replacing: widget.entry);
      _undoable(page, widget.entry == null ? _added(at.wake.difference(at.bed).inMinutes) : t.napSaved, before);
    } else {
      final keep = clash.where((e) => !e.nap).firstOrNull ?? clash.first;
      final here = SleepEntry(id: widget.entry?.id ?? '', bed: at.bed, wake: at.wake);
      joinAndTell(page, before, keep, [for (final e in clash) if (e.id != keep.id) e, here]);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final entry = widget.entry;
    final at = sleepClock(widget.day, _bed, _wake);
    return AppSheet(children: [
      SheetTitle(
          entry == null
              ? (_own ? t.napTitle : t.napAdd)
              : sleepKind(entry) == t.napWord
                  ? t.napEdit
                  : t.napEditSecond,
          subtitle: t.longDate(widget.day)),
      const SizedBox(height: 16),
      if (entry == null || !entry.timed || entry.nap) ...[
        NapChoices(
          minutes: entry == null || entry.timed ? null : entry.minutes,
          own: _own,
          onMinutes: _preset,
          onOwn: () => setState(() => _own = true),
        ),
        const SizedBox(height: 14),
      ],
      if (_own) ...[
        Row(children: [
          Expanded(child: SleepTimeBox(icon: PhosphorIconsRegular.moon, label: t.wellBed, value: _bed, onTap: () => _pick(true))),
          const SizedBox(width: 10),
          Expanded(child: SleepTimeBox(icon: PhosphorIconsRegular.sun, label: t.wellWake, value: _wake, onTap: () => _pick(false))),
        ]),
        const SizedBox(height: 14),
        Center(
          child: Text(napText(at.wake.difference(at.bed).inMinutes),
              style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text)),
        ),
        const SizedBox(height: 4),
        Text(t.napHint,
            textAlign: TextAlign.center,
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        const SizedBox(height: 16),
        PrimaryButton(label: t.wellSave, onTap: _save),
      ],
      if (entry != null) ...[
        const SizedBox(height: 8),
        PrimaryButton(
          label: t.wellDelete,
          bg: gc.bgRaised2,
          fg: gc.danger,
          onTap: () {
            removeSleepPart(_page, entry);
            Navigator.of(context).pop();
          },
        ),
      ],
    ]);
  }
}
