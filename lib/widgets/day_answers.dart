import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/wellness.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'call_line.dart';
import 'day_head.dart';
import 'dialogs.dart';
import 'liquid_notch.dart';
import 'mood_face.dart';
import 'ui_kit.dart';

String moodWord(int v) => switch (v) {
      1 => t.wellMood1,
      2 => t.wellMood2,
      3 => t.wellMood3,
      4 => t.wellMood4,
      _ => t.wellMood5,
    };

String sleepWord(int v) => v == 2 ? t.sleepRatedBad : moodWord(v);

String moodAsk(int v) => switch (v) {
      1 => t.moodAsk1,
      2 => t.moodAsk2,
      3 => t.moodAsk3,
      4 => t.moodAsk4,
      _ => t.moodAsk5,
    };

String sleepAsk(int? v) => switch (v) {
      null => t.sleepAsk0,
      1 => t.sleepAsk1,
      2 => t.sleepAsk2,
      3 => t.sleepAsk3,
      4 => t.sleepAsk4,
      _ => t.sleepAsk5,
    };

String moodTagName(String id) => switch (id) {
      'energised' => t.moodTagEnergised,
      'calm' => t.moodTagCalm,
      'focused' => t.moodTagFocused,
      'stressed' => t.moodTagStressed,
      'tired' => t.moodTagTired,
      'sore' => t.moodTagSore,
      'anxious' => t.moodTagAnxious,
      'unwell' => t.moodTagUnwell,
      'sad' => t.moodTagSad,
      'lonely' => t.moodTagLonely,
      'argument' => t.moodTagArgument,
      'pain' => t.moodTagPain,
      'money' => t.moodTagMoney,
      'badSleep' => t.moodTagBadSleep,
      'work' => t.moodTagWork,
      'gotDone' => t.moodTagGotDone,
      'company' => t.moodTagCompany,
      'busy' => t.moodTagBusy,
      'bored' => t.moodTagBored,
      'workout' => t.moodTagWorkout,
      'rested' => t.moodTagRested,
      'outside' => t.moodTagOutside,
      'proud' => t.moodTagProud,
      'relaxed' => t.moodTagRelaxed,
      'fun' => t.moodTagFun,
      'thankful' => t.moodTagThankful,
      'goodNews' => t.moodTagGoodNews,
      'angry' => t.moodTagAngry,
      _ => isOwnMoodTag(id) ? id.substring(kOwnTag.length) : id,
    };

String sleepTagName(String id) => switch (id) {
      'woke' => t.sleepTagWoke,
      'nightmares' => t.sleepTagNightmares,
      'snoring' => t.sleepTagSnoring,
      'screen' => t.sleepTagScreen,
      'meal' => t.sleepTagMeal,
      'alcohol' => t.sleepTagAlcohol,
      'slowSleep' => t.sleepTagSlow,
      'stress' => t.sleepTagStress,
      'hot' => t.sleepTagHot,
      'noise' => t.sleepTagNoise,
      'toilet' => t.sleepTagToilet,
      'mosquito' => t.sleepTagMosquito,
      'lateCoffee' => t.sleepTagLateCoffee,
      'through' => t.sleepTagThrough,
      'rested' => t.sleepTagRested,
      'quietRoom' => t.sleepTagQuiet,
      'fellAsleep' => t.sleepTagFast,
      'coolRoom' => t.sleepTagCool,
      'usualTime' => t.sleepTagUsual,
      'calmMind' => t.sleepTagCalm,
      'earlyNight' => t.sleepTagEarly,
      'activeDay' => t.sleepTagActive,
      'unwellNight' => t.sleepTagUnwell,
      'childAwake' => t.sleepTagChild,
      _ => id,
    };

class MoodPicker extends StatelessWidget {
  const MoodPicker({super.key, required this.value, required this.onPick, this.word = moodWord});

  final int? value;
  final ValueChanged<int> onPick;
  final String Function(int v) word;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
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
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 70),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  SizedBox(
                    height: 46,
                    child: Center(
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: still ? 0 : 160),
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: value == i ? gc.text : gc.text.withValues(alpha: 0), width: 2),
                        ),
                        child: MoodFace(i, size: 34, strong: value == i),
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  ExcludeSemantics(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Text(word(i),
                          maxLines: 1,
                          style: AppTheme.f(12,
                              weight: value == i ? FontWeight.w800 : FontWeight.w600,
                              color: value == i ? gc.text : gc.textSecondary)),
                      ),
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

class AnswerChip extends StatelessWidget {
  const AnswerChip(this.label, {super.key, this.on = false, this.quiet = false, required this.onTap});

  final String label;
  final bool on;
  final bool quiet;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final fg = on ? gc.bg : gc.text;
    return Semantics(
      button: true,
      selected: quiet ? null : on,
      child: Pressable(
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: on ? gc.text : gc.bgRaised2,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (on) ...[Icon(PhosphorIconsBold.check, size: 15, color: fg), const SizedBox(width: 7)],
            Flexible(child: Text(label, style: AppTheme.f(15, weight: FontWeight.w600, color: fg))),
          ]),
        ),
      ),
    );
  }
}

class DayAnswers extends StatefulWidget {
  const DayAnswers({super.key, required this.sleep, required this.value, required this.tags, required this.onChange, this.helpLine = true, this.strip = true});

  final bool helpLine;
  final bool strip;
  final bool sleep;
  final int? value;
  final List<String> tags;
  final void Function(int? value, List<String> tags) onChange;

  @override
  State<DayAnswers> createState() => DayAnswersState();
}

class DayAnswersState extends State<DayAnswers> {
  bool _more = false;
  ({int? value, List<String> tags, int count})? _before;

  String _name(String id) => widget.sleep ? sleepTagName(id) : moodTagName(id);

  void pick(int v) {
    final old = widget.value;
    if (old == v) {
      if (widget.sleep) {
        setState(() => _before = null);
        widget.onChange(null, widget.tags);
      }
      return;
    }
    final (:kept, :dropped) = tagsForStep(widget.tags, v, sleep: widget.sleep);
    setState(() => _before = dropped.isEmpty ? null : (value: old, tags: widget.tags, count: dropped.length));
    widget.onChange(v, kept);
  }

  void _toggle(String tag) {
    setState(() => _before = null);
    widget.onChange(
        widget.value, widget.tags.contains(tag) ? [for (final x in widget.tags) if (x != tag) x] : [...widget.tags, tag]);
  }

  Future<void> _own() async {
    final raw = await askText(context, title: widget.sleep ? t.sleepTagAdd : t.dayAskOwn);
    if (raw == null || !mounted) return;
    final word = tagWord(raw);
    final known = widget.sleep ? kSleepTags : kMoodTags;
    final tag = known.where((x) => _name(x).toLowerCase() == word.toLowerCase()).firstOrNull ??
        (widget.sleep ? fit.addSleepTag(word) : fit.addMoodTag(word));
    if (tag.isEmpty || widget.tags.contains(tag)) return;
    setState(() => _before = null);
    widget.onChange(widget.value, [...widget.tags, tag]);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final v = widget.value;
    final steps = widget.sleep ? kSleepSteps : kMoodSteps;
    final main = steps[v ?? 3]!;
    final shown = {...main, ...widget.tags};
    final young = fit.knownUnderAge;
    final rest = {
      ...(widget.sleep ? kSleepTags : kMoodTags),
      ...(widget.sleep ? fit.ownSleepTags : fit.ownMoodTags),
    }.where((x) => !shown.contains(x)).where((x) => x != 'alcohol' || !young);
    final before = _before;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (widget.strip) DayStrip(value: v, word: widget.sleep ? sleepWord : moodWord, onPick: pick),
      if (before != null)
        Row(children: [
          Expanded(
            child: Text(t.dayAskDropped(before.count),
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ),
          LinkButton(t.undo, onTap: () {
            setState(() => _before = null);
            widget.onChange(before.value, before.tags);
          }),
        ]),
      if (widget.sleep || v != null) ...[
        if (widget.strip) const SizedBox(height: 14),
        Text(widget.sleep ? sleepAsk(v) : moodAsk(v!),
            style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text, height: 1.25)),
        const SizedBox(height: 2),
        Text(t.dayAskPick, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final tag in shown)
            if (tag != 'alcohol' || !young || widget.tags.contains(tag))
              AnswerChip(_name(tag), on: widget.tags.contains(tag), onTap: () => _toggle(tag)),
          if (_more) ...[
            for (final tag in rest) AnswerChip(_name(tag), onTap: () => _toggle(tag)),
            AnswerChip('+ ${widget.sleep ? t.sleepTagAdd : t.dayAskOwn}', quiet: true, onTap: _own),
          ],
          AnswerChip(_more ? t.dayAskLess : t.dayAskMore, quiet: true, onTap: () => setState(() => _more = !_more)),
        ]),
        if (!widget.sleep && v == 1) ...[
          const SizedBox(height: 12),
          Text(t.moodKindLine, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          if (widget.helpLine) const CallLine(HelpNumber.teleManas),
        ],
      ],
    ]);
  }
}

void removeMood(BuildContext context, MoodEntry mood) {
  fit.deleteMood(mood);
  showNotchToast(context, t.moodRemoved, action: t.undo, onTap: () => fit.restoreMood(mood));
}

String answersText(int value, List<String> tags, {required bool sleep}) => [
      sleep ? sleepWord(value) : moodWord(value),
      ...tags.map(sleep ? sleepTagName : moodTagName),
    ].join(' · ');
