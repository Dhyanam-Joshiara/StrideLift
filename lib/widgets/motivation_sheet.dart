import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../screens/split_screen.dart' show PickChip;
import '../services/motivation.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'glass.dart' show showAppSheet;
import 'liquid_notch.dart' show showNotchToast;
import 'ui_kit.dart';

String nudgePaceLabel(String every) => switch (every) {
      'two' => t.motTwo,
      'twice' => t.motTwice,
      'weekly' => t.motWeekly,
      _ => t.motDaily,
    };

String nudgeNextLabel(DateTime at) {
  final time = t.clockTime(at);
  final day = dayOf(at);
  if (day == todayDate()) return t.motNextToday(time);
  if (day == shiftDays(todayDate(), 1)) return t.motNextTomorrow(time);
  return t.motNextOn(t.shortDate(day), time);
}

bool get nudgeAskDue {
  if (fit.nudgeAsked || fit.nudgesOn || !fit.onboarded) return false;
  if (fit.sessions.isNotEmpty) return true;
  final since = fit.profile.since;
  return since != null && dayNumber(todayDate()) - dayNumber(since) >= 2;
}

Future<bool> turnNudgesOn(String every) async {
  final ok = await Motivation.instance.requestPermission();
  fit.setNudgeEvery(every);
  fit.setNudges(ok);
  return ok;
}

Future<void> showMotivationSheet(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const MotivationSheet(),
    );

class DayLine extends StatelessWidget {
  const DayLine({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          if (!fit.dayLineOn) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(dayLineFor(todayDate()),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTheme.f(12.5, weight: FontWeight.w500, color: context.gc.textSecondary, height: 1.3)),
          );
        },
      );
}

class NudgeAskCard extends StatelessWidget {
  const NudgeAskCard({super.key});

  Future<void> _yes(BuildContext context, String every) async {
    final ok = await Motivation.instance.requestPermission();
    if (!ok && context.mounted) showNotchToast(context, t.motBlockedShort);
    fit.setNudgeEvery(every);
    fit.setNudges(ok);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    return SoftCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(t.motAskTitle, style: AppTheme.f(15, weight: FontWeight.w800, color: gc.text)),
        const SizedBox(height: 3),
        Text(t.motAskBody, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          PickChip(label: t.motDaily, on: false, onTap: () => _yes(context, 'daily')),
          PickChip(label: t.motTwice, on: false, onTap: () => _yes(context, 'twice')),
          PickChip(label: t.motAskNo, on: false, onTap: fit.declineNudges),
        ]),
      ]),
    );
  }
}

class MotivationSheet extends StatefulWidget {
  const MotivationSheet({super.key});

  @override
  State<MotivationSheet> createState() => _MotivationSheetState();
}

class _MotivationSheetState extends State<MotivationSheet> {
  String? _notice;

  Future<void> _toggle() async {
    if (fit.nudgesOn) {
      fit.setNudges(false);
      setState(() => _notice = null);
      return;
    }
    final ok = await turnNudgesOn(fit.nudgeEvery);
    if (mounted) setState(() => _notice = ok ? null : t.motBlocked);
  }

  Future<void> _showNow() async {
    if (Motivation.instance.plan().isEmpty) return setState(() => _notice = t.motNextNone);
    final ok = await Motivation.instance.showNow();
    if (mounted) setState(() => _notice = ok ? t.motShown : t.motBlocked);
  }

  Future<void> _pickTime() async {
    final minute = fit.nudgeMin ?? autoNudgeMinute(fit);
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: minute ~/ 60, minute: minute % 60),
      initialEntryMode: TimePickerEntryMode.inputOnly,
      helpText: t.motTime,
    );
    if (picked != null) fit.setNudgeTime(picked.hour * 60 + picked.minute);
  }

  Widget _switch(GymColors gc, String label, String hint, bool on, VoidCallback onTap) => Semantics(
        toggled: on,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
                  const SizedBox(height: 2),
                  Text(hint, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                ]),
              ),
              const SizedBox(width: 12),
              TinySwitch(on: on),
            ]),
          ),
        ),
      );

  Widget _head(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.only(top: 18, bottom: 10),
        child: Text(text.toUpperCase(),
            style: AppTheme.f(10.5, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.4)),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final next = fit.nudgesOn ? Motivation.instance.plan().firstOrNull : null;
          final time = fit.nudgeMin ?? autoNudgeMinute(fit);
          return AppSheet(children: [
            SheetTitle(t.motSetting, subtitle: t.motSettingHint),
            const SizedBox(height: 18),
            _switch(gc, t.motOn, t.motTimeHint, fit.nudgesOn, _toggle),
            if (_notice != null) ...[
              const SizedBox(height: 8),
              Text(_notice!, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.ember, height: 1.35)),
            ],
            if (fit.nudgesOn) ...[
              _head(gc, t.motHowOften),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final every in MotivationState.nudgePaces)
                  PickChip(
                      label: nudgePaceLabel(every), on: fit.nudgeEvery == every, onTap: () => fit.setNudgeEvery(every)),
              ]),
              _head(gc, t.motTime),
              Wrap(spacing: 8, runSpacing: 8, children: [
                PickChip(label: t.motTimeAuto, on: fit.nudgeMin == null, onTap: () => fit.setNudgeTime(null)),
                PickChip(
                    label: t.clockTime(DateTime(2000, 1, 1, time ~/ 60, time % 60)),
                    icon: PhosphorIconsRegular.clock,
                    on: fit.nudgeMin != null,
                    onTap: _pickTime),
              ]),
              _head(gc, t.motTopics),
              Wrap(spacing: 8, runSpacing: 8, children: [
                for (final (topic, label) in [
                  (NudgeTopic.train, t.motTopicTrain),
                  (NudgeTopic.food, t.motTopicFood),
                  (NudgeTopic.sleep, t.motTopicSleep),
                  (NudgeTopic.wins, t.motTopicWins),
                ])
                  PickChip(label: label, on: fit.nudgeTopics.contains(topic), onTap: () => fit.toggleNudgeTopic(topic)),
              ]),
              const SizedBox(height: 18),
              SoftCard(
                padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (next == null)
                    Text(t.motNextNone,
                        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35))
                  else ...[
                    Text(nudgeNextLabel(next.at), style: AppTheme.f(12, weight: FontWeight.w700, color: gc.ember)),
                    const SizedBox(height: 6),
                    Text(next.title, style: AppTheme.f(14, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 2),
                    Text(next.body,
                        style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ],
                ]),
              ),
              const SizedBox(height: 10),
              GhostButton(label: t.motShowNow, icon: PhosphorIconsRegular.bellRinging, onTap: _showNow),
            ],
            const SizedBox(height: 16),
            _switch(gc, t.motDayLine, t.motDayLineHint, fit.dayLineOn, fit.toggleDayLine),
          ]);
        },
      );
}
