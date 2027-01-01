import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/day_sleep.dart';
import '../models/well_times.dart';
import '../models/wellness.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/call_line.dart';
import '../widgets/day_answers.dart';
import '../widgets/day_head.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/big_face.dart';
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/log_sheet.dart' show showMoodSheet;
import '../widgets/nap_parts.dart';
import '../widgets/sleep_source.dart';
import '../widgets/ui_kit.dart';
import '../widgets/keep_typed.dart';
import 'breathing_screen.dart' show goBreathing;
import 'yoga_screen.dart' show goYoga;

export '../widgets/day_answers.dart' show MoodPicker, moodWord, sleepWord, moodTagName, sleepTagName;

IconData moodIcon(int v) => switch (v) {
      1 || 2 => PhosphorIconsRegular.smileySad,
      3 => PhosphorIconsRegular.smileyMeh,
      _ => PhosphorIconsRegular.smiley,
    };

String hoursText(double hours) {
  final m = (hours * 60).round();
  return t.wellHours(m ~/ 60, m % 60);
}

class WellnessScreen extends StatefulWidget {
  const WellnessScreen({super.key});

  @override
  State<WellnessScreen> createState() => _WellnessScreenState();
}

class _WellnessScreenState extends State<WellnessScreen> {
  final _answers = GlobalKey<DayAnswersState>();
  bool get _slept => fit.sleepOn(todayDate()) != null || fit.sleepHoursOn(todayDate()) != null;

  late bool _sleepFirst = asksSleepFirst(night: _slept, mood: fit.moodOn(todayDate()) != null, hour: DateTime.now().hour);

  bool get _asksSleep => _sleepFirst && !_slept;

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  void _pick(int v) {
    if (_asksSleep) {
      showSleepSheet(context, quality: v);
    } else if (_answers.currentState case final a?) {
      a.pick(v);
    } else {
      fit.saveMood(v);
    }
  }

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final today = todayDate();
    final mood = fit.moodOn(today);
    final asksSleep = _asksSleep;
    final value = asksSleep ? null : mood?.value;
    final tone = dayTone(value);
    final heading = AppTheme.f(18, weight: FontWeight.w700, color: gc.text);
    final recent = ({
      for (final e in fit.allSleeps) e.day,
      for (final k in fit.sleepSpans.keys)
        if (fit.phoneNightTimes(DateTime.parse(k)) != null) DateTime.parse(k),
    }.toList()
          ..sort((a, b) => b.compareTo(a)))
        .take(30)
        .toList();
    final glance = fit.sleepSummary;
    final small = lookNarrow(context) || lookBig(context);
    return RiseScope(
      id: 'wellness',
      child: Ground(
        tone: tone,
        pinned: t.wellTitle,
        top: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            GroundButton(tone: tone, label: MaterialLocalizations.of(context).backButtonTooltip, icon: PhosphorIconsBold.caretLeft, onTap: fit.popRoute),
            const SizedBox(width: 10),
            Expanded(child: Text(t.wellTitle, style: AppTheme.f(18, weight: FontWeight.w700, color: tone.text))),
            const SizedBox(width: 8),
            GroundButton(tone: tone, label: t.wellMore, icon: PhosphorIconsBold.dotsThree, onTap: () => _showWellMore(context)),
          ]),
          const SizedBox(height: 8),
          DayHead(
            ask: asksSleep ? t.wellSleepAsk : t.wellMoodAsk,
            value: value,
            word: asksSleep ? sleepWord : moodWord,
            onPick: _pick,
            face: small ? 96 : 128,
          ),
        ]),
        bar: value == null ? null : GoButton(label: sentenceCase(t.done), onTap: fit.popRoute),
        sheet: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: riseAll([
          if (asksSleep) ...[
            GoButton(label: t.wellLogSleep, onTap: () => showSleepSheet(context)),
            SleepSourceLine(today),
            const SizedBox(height: 14),
            _row(gc,
                face: const LookIcon(LookIcons.mood, size: 34),
                title: t.wellMoodAsk,
                line: mood == null ? t.wellSleepSoon : answersText(mood.value, mood.tags, sleep: false),
                onTap: () => setState(() => _sleepFirst = false)),
          ] else ...[
            if (fit.heavyDays) ...[const HeavyDaysCard(), const SizedBox(height: 16)],
            DayAnswers(
              key: _answers,
              strip: false,
              sleep: false,
              value: mood?.value,
              tags: mood?.tags ?? const [],
              helpLine: !fit.heavyDays,
              onChange: (v, tags) => fit.saveMood(v!, tags: tags),
            ),
            if (mood != null) ...[
              const SizedBox(height: 14),
              _MoodNote(key: ValueKey(mood.id), entry: mood),
              Center(child: LinkButton(t.moodRemove, color: gc.textSecondary, onTap: () => removeMood(context, mood))),
            ],
            _lastNight(gc),
            SleepSourceLine(today, entry: fit.sleepOn(today)),
            if (_slept || fit.napsOn(today).isNotEmpty) ...[const SizedBox(height: 10), DayNaps(today)],
          ],
          const SizedBox(height: 16),
          _WeekFaces(today: today),
          const SizedBox(height: 16),
          OptionGroup([
            OptionItem(t.brTitle, icon: PhosphorIconsRegular.wind, detail: t.brCalmSub, onTap: goBreathing),
            OptionItem(t.ygTitle, icon: PhosphorIconsRegular.flowerLotus, detail: t.ygSub, onTap: goYoga),
          ]),
          const SizedBox(height: 16),
          SoftCard(
            radius: 20,
            borderColor: Colors.transparent,
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(t.wellLast14, style: heading),
              const SizedBox(height: 16),
              if (glance != null) ...[_Glance(glance), const SizedBox(height: 18)],
              if (recent.isEmpty && fit.moods.isEmpty && fit.sleepHoursOn(today) == null)
                Text(t.wellEmpty, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45))
              else
                const WellnessChart(),
              const SizedBox(height: 16),
              const _SleepGoal(),
            ]),
          ),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(t.wellRecent, style: heading),
            const SizedBox(height: 10),
            _list([for (final d in recent) ..._nightRows(context, gc, d)]),
          ],
          if (fit.moods.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text(t.wellRecentMoods, style: heading),
            const SizedBox(height: 10),
            _list([for (final m in fit.moods.reversed.take(30)) _mood(context, gc, m)]),
          ],
        ])),
      ),
    );
  }

  Widget _list(List<Widget> rows) => SoftCard(
        radius: 20,
        borderColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Column(children: rows),
      );

  Widget _row(GymColors gc, {required Widget face, required String title, required String line, required VoidCallback onTap}) =>
      Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: onTap,
          child: SoftCard(
            radius: 20,
            borderColor: Colors.transparent,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(children: [
              SizedBox(width: 46, height: 46, child: Center(child: face)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(line, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsBold.caretRight, size: 15, color: gc.textSecondary),
            ]),
          ),
        ),
      );

  Widget _lastNight(GymColors gc) {
    final today = todayDate();
    final sleep = fit.sleepOn(today);
    final hours = fit.sleepHoursOn(today);
    final rated = sleep?.quality;
    final parts = sleepParts(fit.daySleepOn(today));
    final said = sleep == null || (rated == null && sleep.tags.isEmpty)
        ? t.wellSayHow
        : [if (rated != null) sleepWord(rated), ...sleep.tags.map(sleepTagName)].join(' · ');
    return _row(
      gc,
      face: rated == null ? const LookIcon(LookIcons.bed, size: 34) : BigFace.disc(rated, size: 46),
      title: hours == null
          ? t.wellSleepAsk
          : parts.isEmpty
              ? t.wellLastNight(hoursText(hours))
              : t.napToday(hoursText(hours)),
      line: hours == null
          ? (parts.isEmpty ? t.wellNoSleep : parts)
          : parts.isEmpty
              ? said
              : '$parts\n$said',
      onTap: () => showSleepSheet(context, entry: sleep),
    );
  }

  Widget _mood(BuildContext context, GymColors gc, MoodEntry m) => Semantics(
        button: true,
        child: Pressable(
          scale: 0.98,
          onTap: () => showMoodSheet(context, m.day),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11),
            child: Row(children: [
              BigFace.disc(m.value, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t.shortDate(m.day), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(answersText(m.value, m.tags, sleep: false),
                      style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
                ]),
              ),
              const SizedBox(width: 8),
              Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
            ]),
          ),
        ),
      );

  List<Widget> _nightRows(BuildContext context, GymColors gc, DateTime day) {
    final main = fit.sleepOn(day);
    final naps = sleepsBeside(day, main);
    final phone = main == null ? fit.phoneNightTimes(day) : null;
    return [
      if (main != null) _night(context, gc, main),
      if (phone != null) _phoneNight(context, gc, day, phone),
      for (final (i, e) in naps.indexed) NapRow(e, dated: main == null && phone == null && i == 0),
    ];
  }

  Widget _phoneNight(BuildContext context, GymColors gc, DateTime day, SleepSpan times) {
    String at(DateTime d) => TimeOfDay.fromDateTime(d).format(context);
    return Pressable(
      scale: 0.98,
      onTap: () => showSleepSheet(context, day: day),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(children: [
          const SizedBox(width: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t.shortDate(day), style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text)),
              const SizedBox(height: 2),
              Text('${at(times.from)} – ${at(times.to)} · ${t.napPhone}',
                  style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary)),
            ]),
          ),
          const SizedBox(width: 10),
          Text(hoursText(fit.phoneSleepOn(day).nightMin / 60), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
          const SizedBox(width: 8),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ]),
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
          if (e.quality case final q?) BigFace.disc(q, size: 28) else const SizedBox(width: 28),
          const SizedBox(width: 12),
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
          const SizedBox(width: 10),
          Text(hoursText(e.hours), style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
          const SizedBox(width: 8),
          Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
        ]),
      ),
    );
  }
}

class _WeekFaces extends StatelessWidget {
  const _WeekFaces({required this.today});

  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: t.wellWeek,
      child: Row(children: [
        for (var i = 6; i >= 0; i--)
          Expanded(
            child: Builder(builder: (context) {
              final day = shiftDays(today, -i);
              final mood = fit.moodOn(day)?.value;
              return Semantics(
                button: true,
                label: '${t.shortDate(day)}, ${mood == null ? t.wellNoMood : moodWord(mood)}',
                excludeSemantics: true,
                onTap: () => showMoodSheet(context, day),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => showMoodSheet(context, day),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 56),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      mood == null
                          ? Icon(PhosphorIconsRegular.circleDashed, size: 32, color: gc.textSecondary)
                          : Padding(padding: const EdgeInsets.all(1), child: BigFace.disc(mood, size: 30)),
                      const SizedBox(height: 5),
                      SizedBox(
                        height: MediaQuery.textScalerOf(context).scale(13) * 1.2,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(i == 0 ? sentenceCase(t.today) : t.weekdayInitial(day.weekday),
                              style: AppTheme.f(13, weight: i == 0 ? FontWeight.w700 : FontWeight.w600, color: gc.textSecondary)),
                        ),
                      ),
                    ]),
                  ),
                ),
              );
            }),
          ),
      ]),
    );
  }
}

class _SleepGoal extends StatelessWidget {
  const _SleepGoal();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) => Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 6,
          children: [
            Text(t.wellGoal, style: AppTheme.f(15, weight: FontWeight.w700, color: context.gc.text)),
            StepperControl(
              value: hoursText(fit.sleepGoalMin / 60),
              onDec: () => fit.setSleepGoal(fit.sleepGoalMin - 15),
              onInc: () => fit.setSleepGoal(fit.sleepGoalMin + 15),
              btnSize: 44,
              btnRadius: 22,
              minWidth: 84,
            ),
          ],
        ),
      );
}

void _showWellMore(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AppSheet(children: [
        SheetTitle(t.wellMore),
        const SizedBox(height: 16),
        const _BedReminder(),
        const SizedBox(height: 14),
        const _SleepGoal(),
        const SizedBox(height: 8),
      ]),
    );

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
    final slept = [for (final d in all) fit.daySleepOn(d)];
    final goal = fit.sleepGoalMin / 60;
    final top = slept.fold(goal + 1, (m, s) => math.max(m, ((s.nightMin ?? 0) + s.napMin) / 60));
    const height = 96.0;
    return LayoutBuilder(builder: (context, box) {
    final style = AppTheme.f(12, weight: FontWeight.w600, color: gc.textSecondary);
    final say = TextPainter(
        text: TextSpan(text: '30', style: DefaultTextStyle.of(context).style.merge(style)),
        textDirection: TextDirection.ltr,
        textScaler: MediaQuery.textScalerOf(context))
      ..layout();
    final every = math.max(1, ((say.width + 4) * days / box.maxWidth).ceil());
    final tall = say.height;
    say.dispose();
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
      for (final (i, d) in all.indexed)
        Expanded(
          child: Builder(builder: (context) {
            final h = slept[i].hours;
            final nap = slept[i].napMin / 60;
            final night = (slept[i].nightMin ?? 0) / 60;
            final color = h != null && h >= goal ? gc.sage : gc.info;
            final mood = fit.moodOn(d)?.value;
            return Semantics(
              label: [
                t.shortDate(d),
                if (h != null) hoursText(h),
                if (nap > 0) sleepParts(slept[i]),
                if (mood != null) moodWord(mood),
              ].join(', '),
              child: ExcludeSemantics(
                child: Column(children: [
                  SizedBox(
                    height: height,
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        if (nap > 0) ...[
                          _bar(math.max(6, height * nap / top - (h == null ? 0 : 2)), color.withValues(alpha: 0.45)),
                          if (h != null) const SizedBox(height: 2),
                        ],
                        if (h != null)
                          _bar(math.max(6, height * night / top - (nap > 0 ? 4 : 0)), color)
                        else if (nap == 0)
                          _bar(4, gc.bgRaised2),
                      ]),
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 18,
                    child: mood == null
                        ? null
                        : FittedBox(child: BigFace.disc(mood, size: 20)),
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    height: tall,
                    child: (days - 1 - i) % every != 0
                        ? null
                        : OverflowBox(maxWidth: double.infinity, child: Text('${d.day}', maxLines: 1, style: style)),
                  ),
                ]),
              ),
            );
          }),
        ),
    ]);
    });
  }
}

Widget _bar(double height, Color color) => Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
    );

class HeavyDaysCard extends StatelessWidget {
  const HeavyDaysCard({super.key});

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 6, 6, 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Icon(PhosphorIconsRegular.handHeart, size: 20, color: gc.accent),
          const SizedBox(width: 10),
          Expanded(child: Text(t.moodHeavyTitle, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text))),
          Semantics(
            button: true,
            label: t.moodHeavyClose,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: fit.closeHeavyDays,
              child: SizedBox.square(dimension: 44, child: Icon(PhosphorIconsRegular.x, size: 16, color: gc.textTertiary)),
            ),
          ),
        ]),
        Padding(
          padding: const EdgeInsets.only(right: 10),
          child: Text(t.moodHeavyBody,
              style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
        ),
        const SizedBox(height: 6),
        const CallLine(HelpNumber.teleManas),
      ]),
    );
  }
}

void showSleepSheet(BuildContext context, {SleepEntry? entry, DateTime? day, int? quality}) => showAppSheet<void>(
      context: context,
      keep: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => SleepSheet(entry: entry ?? fit.sleepOn(day ?? todayDate()), day: day, quality: quality),
    );

class SleepSheet extends StatefulWidget {
  const SleepSheet({super.key, this.entry, this.day, this.quality});

  final SleepEntry? entry;
  final DateTime? day;
  final int? quality;

  @override
  State<SleepSheet> createState() => _SleepSheetState();
}

class _SleepSheetState extends State<SleepSheet> {
  late final DateTime _day;
  TimeOfDay? _bedSet;
  TimeOfDay? _wakeSet;
  late int? _quality = widget.entry?.quality ?? widget.quality;
  late final _note = TextEditingController(text: widget.entry?.note ?? '');
  late List<String> _tags = [
    ...?widget.entry?.tags,
    if (widget.entry == null && fit.drankBefore(widget.day ?? todayDate())) 'alcohol',
  ];

  @override
  void initState() {
    super.initState();
    _day = widget.entry?.day ?? widget.day ?? todayDate();
    if (_day == todayDate()) fit.refreshHealth();
  }

  TimeOfDay _start(DateTime? Function(SleepSpan? phone, SleepEntry? last) pick, int hour) {
    final at = pick(widget.entry == null ? fit.phoneNightTimes(_day) : null, widget.entry ?? fit.sleepLog.lastOrNull);
    return at == null ? TimeOfDay(hour: hour, minute: 0) : TimeOfDay.fromDateTime(at);
  }

  TimeOfDay get _bed => _bedSet ?? _start((phone, last) => phone?.from ?? last?.bed, 23);
  TimeOfDay get _wake => _wakeSet ?? _start((phone, last) => phone?.to ?? last?.wake, 7);

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  DateTime get _wakeAt => sleepClock(_day, _bed, _wake).wake;
  DateTime get _bedAt => sleepClock(_day, _bed, _wake).bed;

  Future<void> _pick(bool bed) async {
    final picked = await showTimePicker(
        context: context, initialTime: bed ? _bed : _wake, helpText: bed ? t.wellBed : t.wellWake);
    if (picked == null || !mounted) return;
    setState(() => bed ? _bedSet = picked : _wakeSet = picked);
  }

  Future<void> _save() async {
    final (:bed, :wake) = sleepClock(_day, _bed, _wake);
    final page = Navigator.of(context).context;
    final before = fit.allSleeps;
    final clash = fit.clashesWith(bed, wake, except: widget.entry);
    if (clash.isNotEmpty && !await askJoinSleep(context, bed, wake, clash)) return;
    if (!mounted || !page.mounted) return;
    final ok = fit.saveSleep(
        bed: bed, wake: wake, quality: _quality, note: _note.text, tags: [..._tags], replacing: widget.entry);
    if (!ok) {
      showNotchToast(context, t.wellSleepBad, icon: PhosphorIconsRegular.warningCircle, accent: context.gc.warn);
      return;
    }
    HapticFeedback.mediumImpact();
    if (clash.isNotEmpty) {
      final mine = fit.allSleeps.where((e) => e.timed && e.bed == bed && e.wake == wake).first;
      joinAndTell(page, before, mine, clash);
    }
    Navigator.of(context).pop();
  }

  Widget _sum(GymColors gc) {
    final now = daySleep(
        main: SleepEntry(id: '', bed: _bedAt, wake: _wakeAt),
        others: sleepsBeside(_day, widget.entry),
        phone: fit.phoneSleepOn(_day));
    final parts = sleepParts(now);
    return Column(children: [
      Text(hoursText(now.hours!), textAlign: TextAlign.center, style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text)),
      if (parts.isNotEmpty) ...[
        const SizedBox(height: 2),
        Text(parts, textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary, height: 1.35)),
      ],
    ]);
  }

  @override
  Widget build(BuildContext context) => KeepTyped(watch: [_note], read: () => _note.text, onSave: _save, child: _form(context));

  Widget _form(BuildContext context) {
    final gc = context.gc;
    final entry = widget.entry;
    return AppSheet(children: [
      SheetTitle(entry == null ? t.wellLogSleep : t.wellEditSleep, subtitle: t.longDate(_day)),
      const SizedBox(height: 16),
      ListenableBuilder(
        listenable: fit,
        builder: (context, _) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(child: SleepTimeBox(icon: PhosphorIconsRegular.moon, label: t.wellBed, value: _bed, onTap: () => _pick(true))),
            const SizedBox(width: 10),
            Expanded(child: SleepTimeBox(icon: PhosphorIconsRegular.sun, label: t.wellWake, value: _wake, onTap: () => _pick(false))),
          ]),
          SleepSourceLine(
            _day,
            entry: entry,
            onUse: (times) => setState(() {
              _bedSet = TimeOfDay.fromDateTime(times.from);
              _wakeSet = TimeOfDay.fromDateTime(times.to);
            }),
          ),
          const SizedBox(height: 14),
          _sum(context.gc),
        ]),
      ),
      const SizedBox(height: 14),
      if (entry != null || fit.sleepHoursOn(_day) != null) ...[DayNaps(_day, except: entry), const SizedBox(height: 18)],
      Text(t.wellQuality, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text)),
      const SizedBox(height: 8),
      DayAnswers(
        sleep: true,
        value: _quality,
        tags: _tags,
        onChange: (v, tags) => setState(() {
          _quality = v;
          _tags = tags;
        }),
      ),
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
      if (entry == null && fit.sleepHoursOn(_day) == null)
        Center(
          child: LinkButton(t.napOnly, color: gc.textSecondary, onTap: () {
            final page = Navigator.of(context).context;
            Navigator.of(context).pop();
            showNapSheet(page, _day);
          }),
        ),
      if (entry != null) ...[
        const SizedBox(height: 8),
        PrimaryButton(
          label: t.wellDelete,
          bg: gc.bgRaised2,
          fg: gc.danger,
          onTap: () {
            final page = Navigator.of(context).context;
            fit.deleteSleep(entry);
            Navigator.of(context).pop();
            showNotchToast(page, t.sleepRemoved, action: t.undo, onTap: () => fit.restoreSleep(entry));
          },
        ),
      ],
    ]);
  }
}
