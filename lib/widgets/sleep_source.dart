import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/day_sleep.dart';
import '../models/wellness.dart';
import '../services/device_apps.dart';
import '../services/health_steps.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'nap_parts.dart' show napText;
import 'ui_kit.dart';

class SleepSourceLine extends StatefulWidget {
  const SleepSourceLine(this.day, {super.key, this.entry, this.onUse});

  final DateTime day;
  final SleepEntry? entry;
  final ValueChanged<SleepSpan>? onUse;

  @override
  State<SleepSourceLine> createState() => _SleepSourceLineState();
}

class _SleepSourceLineState extends State<SleepSourceLine> {
  bool _busy = false;
  bool _samsung = false;

  @override
  void initState() {
    super.initState();
    installedPackages([HealthApp.samsung.package]).then((found) {
      if (mounted && found.isNotEmpty) setState(() => _samsung = true);
    });
  }

  Future<void> _run(Future<void> Function() job) async {
    if (_busy) return;
    setState(() => _busy = true);
    await job();
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _allow() async {
    if (!await fit.allowSleep()) await HealthSteps.openSettings();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final today = widget.day == todayDate();
    final times = fit.phoneNightTimes(widget.day);
    final feed = times != null ? SleepFeed.got : (today ? fit.sleepFeed : null);
    if (feed == null || feed == SleepFeed.got && times == null) return const SizedBox.shrink();
    String at(DateTime d) => TimeOfDay.fromDateTime(d).format(context);
    bool same(DateTime a, DateTime b) => a.hour == b.hour && a.minute == b.minute;
    final entry = widget.entry;
    final other = times != null && entry != null && !(same(entry.bed, times.from) && same(entry.wake, times.to));

    var waiting = false;
    final String text;
    switch (feed) {
      case SleepFeed.got:
        final (from, to) = (at(times!.from), at(times.to));
        text = other
            ? t.sleepHcTyped(from, to)
            : today
                ? t.sleepHcGot(from, to)
                : t.sleepHcGotDay(from, to);
      case SleepFeed.waiting:
        waiting = true;
        final last = fit.lastPhoneNight;
        text = last == null || !last.isBefore(shiftDays(todayDate(), -1)) ? t.sleepHcNotYet : t.sleepHcSince(t.shortDate(last));
      case SleepFeed.nothing:
        waiting = true;
        text = t.sleepHcNothing;
      case SleepFeed.shortOnly:
        waiting = true;
        text = t.sleepHcShort(napText(fit.daySleepOn(widget.day).napMin));
      case SleepFeed.notAllowed:
        text = t.sleepHcNotAllowed;
      case SleepFeed.off:
        text = t.sleepHcOff;
      case SleepFeed.failed:
        text = t.sleepHcFailed;
    }

    Widget link(String label, VoidCallback onTap) => Padding(
          padding: const EdgeInsets.only(right: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Align(widthFactor: 1, heightFactor: 1, child: LinkButton(label, onTap: onTap, size: 13.5)),
          ),
        );
    final links = [
      if (other && widget.onUse != null) link(t.sleepHcUse, () => widget.onUse!(times)),
      if (feed == SleepFeed.notAllowed) link(t.sleepHcAllow, () => _run(_allow)),
      if (feed == SleepFeed.off) link(t.sleepHcOn, () => _run(fit.allowSleep)),
      if (waiting || feed == SleepFeed.failed) link(_busy ? t.sleepHcChecking : t.sleepHcCheck, () => _run(fit.refreshHealth)),
      if (feed == SleepFeed.nothing) link(t.connectSettings, HealthSteps.openSettings),
    ];
    final style = AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(PhosphorIconsRegular.heartbeat, size: 15, color: gc.textSecondary),
          ),
          const SizedBox(width: 8),
          Expanded(child: Semantics(liveRegion: true, child: Text(health(text), style: style))),
        ]),
        if (waiting)
          Padding(
            padding: const EdgeInsets.only(left: 23, top: 4),
            child: Text(health(_samsung ? t.sleepHcSamsung : t.sleepHcOther), style: style),
          ),
        if (links.isNotEmpty)
          Padding(padding: const EdgeInsets.only(left: 23), child: Wrap(children: links)),
      ]),
    );
  }
}
