import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/well_times.dart';
import '../models/wellness.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/ui_kit.dart';
import '../widgets/keep_typed.dart';

String moodWord(int v) => switch (v) {
      1 => t.wellMood1,
      2 => t.wellMood2,
      3 => t.wellMood3,
      4 => t.wellMood4,
      _ => t.wellMood5,
    };

String sleepWord(int v) => v == 2 ? t.sleepRatedBad : moodWord(v);

IconData moodIcon(int v, {bool fill = false}) => switch (v) {
      1 => fill ? PhosphorIconsFill.smileyXEyes : PhosphorIconsRegular.smileyXEyes,
      2 => fill ? PhosphorIconsFill.smileySad : PhosphorIconsRegular.smileySad,
      3 => fill ? PhosphorIconsFill.smileyMeh : PhosphorIconsRegular.smileyMeh,
      4 => fill ? PhosphorIconsFill.smiley : PhosphorIconsRegular.smiley,
      _ => fill ? PhosphorIconsFill.smileyWink : PhosphorIconsRegular.smileyWink,
    };

Color moodColor(GymColors gc, int v) => switch (v) {
      1 => gc.danger,
      2 => gc.warn,
      3 => gc.brass,
      4 => gc.info,
      _ => gc.sage,
    };

String moodTagName(String id) => switch (id) {
      'energised' => t.moodTagEnergised,
      'calm' => t.moodTagCalm,
      'focused' => t.moodTagFocused,
      'stressed' => t.moodTagStressed,
      'tired' => t.moodTagTired,
      'sore' => t.moodTagSore,
      'anxious' => t.moodTagAnxious,
      _ => t.moodTagUnwell,
    };

String sleepTagName(String id) => switch (id) {
      'woke' => t.sleepTagWoke,
      'nightmares' => t.sleepTagNightmares,
      'snoring' => t.sleepTagSnoring,
      'screen' => t.sleepTagScreen,
      'meal' => t.sleepTagMeal,
      'alcohol' => t.sleepTagAlcohol,
      _ => id,
    };

String hoursText(double hours) {
  final m = (hours * 60).round();
  return t.wellHours(m ~/ 60, m % 60);
}

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key, required this.value, required this.onPick, this.word = moodWord});

  final int? value;
  final ValueChanged<int> onPick;
  final String Function(int v) word;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Row(children: [
      for (var i = 1; i <= 5; i++)
        Expanded(
          child: Semantics(
            button: true,
            selected: value == i,
            label: word(i),
            child: Pressable(
              scale: 0.88,
              onTap: () {
                HapticFeedback.selectionClick();
                onPick(i);
              },
              child: SizedBox(
                height: 62,
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(moodIcon(i, fill: value == i), size: 32, color: value == i ? moodColor(gc, i) : gc.textSecondary),
                  const SizedBox(height: 4),
                  ExcludeSemantics(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(word(i),
                          maxLines: 1,
                          style: AppTheme.f(11.5,
                              weight: FontWeight.w700, color: value == i ? gc.text : gc.textSecondary)),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
    ]);
  }
}

class WellnessScreen extends StatelessWidget {
  const WellnessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final today = todayDate();
    final mood = fit.moodOn(today);
    final sleep = fit.sleepOn(today);
    final hours = fit.sleepHoursOn(today);
    final heading = AppTheme.f(17, weight: FontWeight.w800, color: gc.text);
    final recent = fit.sleepLog.reversed.take(30).toList();
    final glance = fit.sleepSummary;
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'wellness',
        child: ListView(
          key: const PageStorageKey('wellness'),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: riseAll([
            ScreenHeader(title: t.wellTitle, onBack: fit.popRoute, titleSize: 22),
            const SizedBox(height: 18),
            SoftCard(
              borderColor: Colors.transparent,
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.wellMoodAsk, style: heading),
                const SizedBox(height: 10),
                MoodPicker(value: mood?.value, onPick: (v) => fit.saveMood(v)),
                if (mood != null) ...[
                  const SizedBox(height: 12),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    for (final tag in kMoodTags) _tag(gc, mood, tag),
                  ]),
                  const SizedBox(height: 12),
                  _MoodNote(key: ValueKey(mood.id), entry: mood),
                ],
              ]),
            ),
            const SizedBox(height: 12),
            SoftCard(
              borderColor: Colors.transparent,
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.wellSleep, style: heading),
                const SizedBox(height: 8),
                Text(hours == null ? t.wellNoSleep : hoursText(hours),
                    style: hours == null
                        ? AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary)
                        : AppTheme.f(34, weight: FontWeight.w800, color: gc.text, height: 1.1)),
                const SizedBox(height: 16),
                PrimaryButton(
                    label: sleep == null ? t.wellLogSleep : t.wellEditSleep,
                    onTap: () => showSleepSheet(context, entry: sleep)),
                const SizedBox(height: 14),
                const _BedReminder(),
              ]),
            ),
            const SizedBox(height: 12),
            SoftCard(
              borderColor: Colors.transparent,
              padding: const EdgeInsets.all(18),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.wellLast14, style: heading),
                const SizedBox(height: 16),
                if (glance != null) ...[_Glance(glance), const SizedBox(height: 18)],
                if (fit.sleepLog.isEmpty && fit.moods.isEmpty && fit.sleepHoursOn(todayDate()) == null)
                  Text(t.wellEmpty,
                      style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45))
                else
                  const WellnessChart(),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                      child: Text(t.wellGoal, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text))),
                  StepperControl(
                    value: hoursText(fit.sleepGoalMin / 60),
                    onDec: () => fit.setSleepGoal(fit.sleepGoalMin - 15),
                    onInc: () => fit.setSleepGoal(fit.sleepGoalMin + 15),
                    btnSize: 44,
                    btnRadius: 14,
                    minWidth: 84,
                  ),
                ]),
              ]),
            ),
            if (recent.isNotEmpty) ...[
              const SizedBox(height: 26),
              Text(t.wellRecent, style: heading),
              const SizedBox(height: 10),
              SoftCard(
                borderColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Column(children: [for (final e in recent) _night(context, gc, e)]),
              ),
            ],
          ]),
        ),
      ),
    );
  }

  Widget _tag(GymColors gc, MoodEntry mood, String tag) {
    final on = mood.tags.contains(tag);
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          fit.saveMood(mood.value, tags: on ? [for (final x in mood.tags) if (x != tag) x] : [...mood.tags, tag]);
        },
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(color: on ? gc.accentSoft : gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(moodTagName(tag),
                style: AppTheme.f(13, weight: FontWeight.w700, color: on ? gc.accent : gc.textSecondary)),
          ]),
        ),
      ),
    );
  }

  Widget _night(BuildContext context, GymColors gc, SleepEntry e) {
    String at(DateTime d) => TimeOfDay.fromDateTime(d).format(context);
    return Pressable(
      scale: 0.98,
      onTap: () => showSleepSheet(context, entry: e),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.shortDate(e.day), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Text(
                  [
                    '${at(e.bed)} – ${at(e.wake)}',
                    if (e.quality != null) sleepWord(e.quality!),
                    ...e.tags.map(sleepTagName),
                  ].join(' · '),
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ]),
          ),
          Text(hoursText(e.hours), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
          const SizedBox(width: 8),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ]),
      ),
    );
  }
}

InputDecoration _field(GymColors gc, String hint) => InputDecoration(
      hintText: hint,
      hintStyle: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary),
      filled: true,
      fillColor: gc.bgRaised2,
      counterText: '',
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
    );

class _MoodNote extends StatefulWidget {
  const _MoodNote({super.key, required this.entry});

  final MoodEntry entry;

  @override
  State<_MoodNote> createState() => _MoodNoteState();
}

class _MoodNoteState extends State<_MoodNote> {
  late final _text = TextEditingController(text: widget.entry.note);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return TextField(
      controller: _text,
      maxLength: 280,
      minLines: 1,
      maxLines: 4,
      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
      decoration: _field(gc, t.wellNoteHint),
      onChanged: (v) {
        final now = fit.moodOn(widget.entry.date);
        if (now != null) fit.saveMood(now.value, date: now.date, note: v);
      },
    );
  }
}

class _Glance extends StatelessWidget {
  const _Glance(this.data);

  final SleepGlance data;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final bed = data.bedtime;
    Widget cell(String label, String value) => MergeSemantics(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
            const SizedBox(height: 2),
            Text(label, style: AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary)),
          ]),
        );
    final cells = [
      cell(t.glanceAverage, hoursText(data.average)),
      cell(t.glanceMissed, hoursText(data.missed)),
      if (bed != null) cell(t.glanceBedtime, TimeOfDay(hour: bed ~/ 60, minute: bed % 60).format(context)),
      if (data.regularity case final r?)
        cell(
            t.glanceRegular,
            switch (r) {
              Regularity.very => t.glanceVery,
              Regularity.fairly => t.glanceFairly,
              Regularity.varies => t.glanceVaries,
            }),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (var i = 0; i < cells.length; i += 2) ...[
        if (i > 0) const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: cells[i]),
          const SizedBox(width: 12),
          Expanded(child: cells[i + 1]),
        ]),
      ],
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => showAppSheet<void>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (_) => AppSheet(children: [
                SheetTitle(t.glanceHow),
                const SizedBox(height: 14),
                Text(t.glanceHowBody,
                    style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.5)),
              ]),
            ),
            child: SizedBox(
              height: 44,
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(PhosphorIconsRegular.info, size: 16, color: gc.textSecondary),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(t.glanceHow, style: AppTheme.f(12.5, weight: FontWeight.w700, color: gc.textSecondary)),
                ),
              ]),
            ),
          ),
        ),
      ),
    ]);
  }
}

class _BedReminder extends StatelessWidget {
  const _BedReminder();

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    String clock(int m) => TimeOfDay(hour: m ~/ 60, minute: m % 60).format(context);
    final at = fit.bedMinute;
    final suggested = suggestedBedMinute(fit.usualWake, fit.sleepGoalMin);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
        button: true,
        toggled: fit.bedReminderOn,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => fit.setBedReminder(!fit.bedReminderOn),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(children: [
              Expanded(child: Text(t.bedRemRow, style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text))),
              TinySwitch(on: fit.bedReminderOn),
            ]),
          ),
        ),
      ),
      if (fit.bedReminderOn) ...[
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () async {
              final picked =
                  await showTimePicker(context: context, initialTime: TimeOfDay(hour: at ~/ 60, minute: at % 60));
              if (picked != null) fit.setBedReminderTime(picked.hour * 60 + picked.minute);
            },
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(children: [
                Expanded(
                    child: Text(t.bedRemAt, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary))),
                Text(clock(at), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.accent)),
              ]),
            ),
          ),
        ),
        Text(t.bedRemWhy(clock(suggested)),
            style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
        if (fit.bedReminderMin != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: LinkButton(t.bedRemSuggested, onTap: () => fit.setBedReminderTime(null)),
            ),
          ),
      ],
    ]);
  }
}

class WellnessChart extends StatelessWidget {
  const WellnessChart({super.key, this.days = 14});

  final int days;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final now = todayDate();
    final all = [for (var i = days - 1; i >= 0; i--) shiftDays(now, -i)];
    final hours = [for (final d in all) fit.sleepHoursOn(d)];
    final goal = fit.sleepGoalMin / 60;
    final top = math.max(goal + 1, hours.nonNulls.fold(0.0, math.max));
    const height = 96.0;
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      for (final (i, d) in all.indexed)
        Expanded(
          child: Builder(builder: (context) {
            final h = hours[i];
            final mood = fit.moodOn(d)?.value;
            return Semantics(
              label: [
                t.shortDate(d),
                if (h != null) hoursText(h),
                if (mood != null) moodWord(mood),
              ].join(', '),
              child: ExcludeSemantics(
                child: Column(children: [
                  SizedBox(
                    height: height,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        height: h == null ? 4 : math.max(6, height * h / top),
                        decoration: BoxDecoration(
                          color: h == null ? gc.bgRaised2 : (h >= goal ? gc.sage : gc.info),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 18,
                    child: mood == null
                        ? null
                        : FittedBox(child: Icon(moodIcon(mood, fill: true), size: 17, color: moodColor(gc, mood))),
                  ),
                  const SizedBox(height: 4),
                  Text('${d.day}', style: AppTheme.f(10.5, weight: FontWeight.w600, color: gc.textSecondary)),
                ]),
              ),
            );
          }),
        ),
    ]);
  }
}

void showSleepSheet(BuildContext context, {SleepEntry? entry, DateTime? day}) => showAppSheet<void>(
      context: context,
      keep: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SleepSheet(entry: entry, day: day),
    );

class SleepSheet extends StatefulWidget {
  const SleepSheet({super.key, this.entry, this.day});

  final SleepEntry? entry;
  final DateTime? day;

  @override
  State<SleepSheet> createState() => _SleepSheetState();
}

class _SleepSheetState extends State<SleepSheet> {
  late final DateTime _day;
  late TimeOfDay _bed;
  late TimeOfDay _wake;
  late int? _quality = widget.entry?.quality;
  late final _note = TextEditingController(text: widget.entry?.note ?? '');
  late final Set<String> _tags = {...?widget.entry?.tags};

  Future<void> _addTag() async {
    final name = await askText(context, title: t.sleepTagAdd);
    if (name == null || !mounted) return;
    final tag = fit.addSleepTag(name);
    if (tag.isNotEmpty) setState(() => _tags.add(tag));
  }

  Widget _chip(GymColors gc, String label, bool on, VoidCallback onTap) => Semantics(
        button: true,
        selected: on,
        child: Pressable(
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(color: on ? gc.accentSoft : gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Flexible(
                child: Text(label,
                    style: AppTheme.f(13, weight: FontWeight.w700, color: on ? gc.accent : gc.textSecondary)),
              ),
            ]),
          ),
        ),
      );

  @override
  void initState() {
    super.initState();
    final last = widget.entry ?? fit.sleepLog.lastOrNull;
    _day = widget.entry?.day ?? widget.day ?? todayDate();
    _bed = last == null ? const TimeOfDay(hour: 23, minute: 0) : TimeOfDay.fromDateTime(last.bed);
    _wake = last == null ? const TimeOfDay(hour: 7, minute: 0) : TimeOfDay.fromDateTime(last.wake);
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  DateTime get _wakeAt => DateTime(_day.year, _day.month, _day.day, _wake.hour, _wake.minute);

  DateTime get _bedAt {
    final same = DateTime(_day.year, _day.month, _day.day, _bed.hour, _bed.minute);
    return same.isBefore(_wakeAt) ? same : shiftDays(_day, -1).add(Duration(hours: _bed.hour, minutes: _bed.minute));
  }

  Future<void> _pick(bool bed) async {
    final picked = await showTimePicker(
        context: context, initialTime: bed ? _bed : _wake, helpText: bed ? t.wellBed : t.wellWake);
    if (picked == null || !mounted) return;
    setState(() => bed ? _bed = picked : _wake = picked);
  }

  void _save() {
    final ok = fit.saveSleep(
        bed: _bedAt, wake: _wakeAt, quality: _quality, note: _note.text, tags: [..._tags], replacing: widget.entry);
    if (!ok) {
      showNotchToast(context, t.wellSleepBad, icon: PhosphorIconsRegular.warningCircle, accent: context.gc.warn);
      return;
    }
    HapticFeedback.mediumImpact();
    Navigator.of(context).pop();
  }

  Widget _time(GymColors gc, IconData icon, String label, TimeOfDay value, VoidCallback onTap) => Expanded(
        child: Semantics(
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
        ),
      );

  @override
  Widget build(BuildContext context) => KeepTyped(watch: [_note], read: () => _note.text, onSave: _save, child: _form(context));

  Widget _form(BuildContext context) {
    final gc = context.gc;
    final entry = widget.entry;
    return AppSheet(children: [
      SheetTitle(entry == null ? t.wellLogSleep : t.wellEditSleep, subtitle: t.longDate(_day)),
      const SizedBox(height: 16),
      Row(children: [
        _time(gc, PhosphorIconsRegular.moon, t.wellBed, _bed, () => _pick(true)),
        const SizedBox(width: 10),
        _time(gc, PhosphorIconsRegular.sun, t.wellWake, _wake, () => _pick(false)),
      ]),
      const SizedBox(height: 14),
      Center(
        child: Text(hoursText(_wakeAt.difference(_bedAt).inMinutes / 60),
            style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text)),
      ),
      const SizedBox(height: 14),
      Text(t.wellQuality, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.text)),
      const SizedBox(height: 8),
      MoodPicker(word: sleepWord, value: _quality, onPick: (v) => setState(() => _quality = v == _quality ? null : v)),
      const SizedBox(height: 14),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final tag in {...kSleepTags, ...fit.ownSleepTags, ..._tags})
          _chip(gc, sleepTagName(tag), _tags.contains(tag),
              () => setState(() => _tags.contains(tag) ? _tags.remove(tag) : _tags.add(tag))),
        _chip(gc, '+ ${t.sleepTagAdd}', false, _addTag),
      ]),
      const SizedBox(height: 14),
      TextField(
        controller: _note,
        maxLength: 280,
        minLines: 1,
        maxLines: 3,
        style: AppTheme.f(14, weight: FontWeight.w600, color: gc.text),
        decoration: _field(gc, t.wellNoteHint),
      ),
      const SizedBox(height: 18),
      PrimaryButton(label: t.wellSave, onTap: _save),
      if (entry != null) ...[
        const SizedBox(height: 8),
        PrimaryButton(
          label: t.wellDelete,
          bg: gc.bgRaised2,
          fg: gc.danger,
          onTap: () {
            fit.deleteSleep(entry);
            Navigator.of(context).pop();
          },
        ),
      ],
    ]);
  }
}
