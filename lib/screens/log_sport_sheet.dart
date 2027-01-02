import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../models/sanity.dart';
import '../models/workout.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/dialogs.dart';
import '../widgets/exercise_art.dart' show sportIcon;
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/race_parts.dart' show swimLength;
import '../widgets/split_names.dart' show sportName;
import '../widgets/ui_kit.dart';
import 'split_screen.dart' show PickChip;
import 'yoga_screen.dart' show goYoga;

final List<String> kLoggableSports = [
  'outdoor-run',
  'outdoor-walk',
  'outdoor-hike',
  'outdoor-cycling',
  'yoga',
  'surya-namaskar',
  'cricket',
  'badminton',
  'football',
  'swim',
  'jump-rope',
  for (final id in kSportIcons.keys)
    if (!const {'yoga', 'surya-namaskar', 'cricket', 'badminton', 'football'}.contains(id)) id,
];

IconData loggableSportIcon(String id) => switch (id) {
      'outdoor-run' => PhosphorIconsRegular.personSimpleRun,
      'outdoor-walk' => PhosphorIconsRegular.personSimpleWalk,
      'outdoor-hike' => PhosphorIconsRegular.personSimpleHike,
      'outdoor-cycling' => PhosphorIconsRegular.bicycle,
      'swim' => PhosphorIconsRegular.personSimpleSwim,
      'jump-rope' => PhosphorIconsRegular.infinity,
      _ => sportIcon(id) ?? PhosphorIconsRegular.medal,
    };

const _withDistance = {'outdoor-run', 'outdoor-walk', 'outdoor-hike', 'outdoor-cycling', 'swim', 'skiing'};

const _usualMinutes = {
  'outdoor-run': 30,
  'outdoor-walk': 30,
  'swim': 30,
  'jump-rope': 10,
  'yoga': 30,
  'surya-namaskar': 15,
};

void showLogSportSheet(BuildContext context, {String? sport, DateTime? day, int minutes = 0}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LogSportSheet(sport: sport, day: day, minutes: minutes),
    );

class LogSportSheet extends StatefulWidget {
  const LogSportSheet({super.key, this.sport, this.day, this.minutes = 0});

  final String? sport;
  final DateTime? day;
  final int minutes;

  @override
  State<LogSportSheet> createState() => _LogSportSheetState();
}

class _LogSportSheetState extends State<LogSportSheet> {
  final _distance = TextEditingController();
  late String? _id = widget.sport ?? _lastUsed();
  late int _sec = widget.minutes > 0 ? widget.minutes * 60 : _usualSec(_id);
  late bool _timed = widget.minutes > 0;
  bool _all = false;
  late DateTime _end = switch (widget.day) {
    final day? when day != todayDate() => atClock(day, 19, 0),
    _ => DateTime.now(),
  };

  @override
  void dispose() {
    _distance.dispose();
    super.dispose();
  }

  static const _common = ['outdoor-walk', 'outdoor-run', 'outdoor-cycling', 'yoga', 'swim'];

  late final List<String> _usual = () {
    final used = <String, int>{};
    for (final s in fit.sessions) {
      for (final e in s.exercises) {
        if (kLoggableSports.contains(e.id)) used[e.id] = (used[e.id] ?? 0) + 1;
      }
    }
    final own = used.keys.toList()..sort((a, b) => used[b]!.compareTo(used[a]!));
    return {?_id, ...own.take(4), ..._common}.take(6).toList();
  }();

  List<String> get _shown => _all ? kLoggableSports : {..._usual, ?_id}.toList();

  static String? _lastUsed() {
    LoggedSession? best;
    for (final s in fit.sessions) {
      if (s.route == null && s.exercises.length == 1 && kLoggableSports.contains(s.exercises.single.id)) {
        if (best == null || s.date.isAfter(best.date)) best = s;
      }
    }
    return best?.exercises.single.id;
  }

  static int _usualSec(String? id) => (_usualMinutes[id] ?? 60) * 60;

  void _choose(String id) {
    HapticFeedback.selectionClick();
    setState(() {
      if ((id == 'swim') != (_id == 'swim')) _distance.clear();
      _id = id;
      if (!_timed) _sec = _usualSec(id);
    });
  }

  void _bump(int by) {
    HapticFeedback.selectionClick();
    _timed = true;
    setState(() => _sec = math.max(60, math.min(24 * 3600, _sec + by)));
  }

  String get _length {
    final h = _sec ~/ 3600, m = _sec ~/ 60 % 60, s = _sec % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    if (s == 0) return t.wellHours(h, m);
    return ltr(h > 0 ? '$h:${two(m)}:${two(s)}' : '$m:${two(s)}');
  }

  Future<void> _typeLength() async {
    final typed = await showAppSheet<int>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _LengthSheet(sec: _sec),
    );
    if (typed == null || typed <= 0 || !mounted) return;
    _timed = true;
    setState(() => _sec = math.min(24 * 3600, typed));
  }

  Future<void> _pickEnd() async {
    final now = DateTime.now();
    final day = await showDatePicker(
        context: context, initialDate: _end, firstDate: DateTime(now.year - 10), lastDate: now);
    if (day == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(_end));
    if (time == null || !mounted) return;
    final at = DateTime(day.year, day.month, day.day, time.hour, time.minute);
    setState(() => _end = at.isAfter(now) ? now : at);
  }

  double? _typedKm(String id) {
    final typed = double.tryParse(_distance.text.trim().replaceAll(',', '.'));
    if (!_withDistance.contains(id) || typed == null || typed <= 0) return null;
    return (id == 'swim' ? typed / 1000 : fit.fromDisplayKmFor(id, typed)).clamp(0.0, 2000.0);
  }

  Future<bool> _sure(String id, double km) async {
    final slip = sportSlip(id, km, _sec);
    if (slip == null) return true;
    final distance = id == 'swim' ? swimLength((km * 1000).round()) : fit.distanceLabelFor(id, km);
    return askConfirm(context,
        title: t.runLogCheckTitle,
        body: switch (slip) {
          SportSlip.long => t.runLogCheckLong(distance),
          SportSlip.fast => t.runLogCheckFast(distance, _length, fit.distanceLabelFor(id, km / (_sec / 3600))),
          SportSlip.short => t.runLogCheckShort(distance),
        },
        confirmLabel: t.runLogCheckKeep,
        cancelLabel: t.runLogCheckBack);
  }

  Future<void> _save() async {
    final id = _id;
    if (id == null) return;
    final km = _typedKm(id);
    if (km != null && !await _sure(id, km)) return;
    if (!mounted) return;
    fit.logActivity(id, end: _end, sec: _sec, km: km);
    HapticFeedback.mediumImpact();
    final gc = context.gc;
    showNotchToast(context, t.runLogged, icon: PhosphorIconsRegular.check, accent: gc.sage);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final label = AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text);
    return AppSheet(scroll: false, children: [
      SheetTitle(t.runLogSport),
      const SizedBox(height: 16),
      Flexible(child: SheetScroll(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final id in _shown)
          PickChip(
            label: sportName(id),
            on: id == _id,
            look: sportLook(id),
            icon: loggableSportIcon(id),
            onTap: () => _choose(id),
          ),
        if (!_all) PickChip(label: t.sportAll, on: false, icon: PhosphorIconsBold.plus, onTap: () => setState(() => _all = true)),
      ]),
      if (const {'yoga', 'surya-namaskar'}.contains(_id)) ...[
        const SizedBox(height: 14),
        OptionGroup([
          OptionItem(t.ygGuided, icon: PhosphorIconsRegular.playCircle, detail: t.ygSub, onTap: () {
            Navigator.of(context).pop();
            goYoga();
          }),
        ]),
      ],
      const SizedBox(height: 22),
      Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 12, runSpacing: 8, children: [
        Text(t.runLogDuration, style: label),
        StepperControl(
          name: t.runLogDuration,
          value: _length,
          onDec: () => _bump(-60),
          onInc: () => _bump(60),
          onEdit: _typeLength,
          repeat: true,
          btnSize: 44,
          btnRadius: 14,
          minWidth: 84,
        ),
      ]),
      if (_withDistance.contains(_id)) ...[
        const SizedBox(height: 14),
        TextField(
          controller: _distance,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')), LengthLimitingTextInputFormatter(7)],
          style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text),
          decoration: InputDecoration(
            labelText: _id == 'swim' ? t.runLogMeters : t.runLogDistance,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            labelStyle: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary),
            suffixText: _id == 'swim' ? 'm' : fit.distanceUnitFor(_id!),
            filled: true,
            fillColor: gc.bgRaised2,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
          ),
        ),
      ],
      const SizedBox(height: 14),
      Pressable(
        scale: 0.98,
        onTap: _pickEnd,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(children: [
            Expanded(child: Text(t.runLogWhen, style: label)),
            Flexible(
              child: Text('${t.shortDate(_end)}, ${t.clockTime(_end)}',
                  textAlign: TextAlign.end,
                  style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary)),
            ),
            const SizedBox(width: 6),
            Icon(PhosphorIconsRegular.caretRight, size: 15, color: gc.textTertiary),
          ]),
        ),
      ),
      ]))),
      const SizedBox(height: 14),
      if (_id == null) ...[
        Text(t.sportPickFirst,
            textAlign: TextAlign.center, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)),
        const SizedBox(height: 8),
      ],
      Opacity(opacity: _id == null ? 0.4 : 1, child: PrimaryButton(label: t.runLogSave, onTap: _id == null ? null : _save)),
    ]);
  }
}

class _LengthSheet extends StatefulWidget {
  const _LengthSheet({required this.sec});

  final int sec;

  @override
  State<_LengthSheet> createState() => _LengthSheetState();
}

class _LengthSheetState extends State<_LengthSheet> {
  late final _boxes = [
    for (final v in [widget.sec ~/ 3600, widget.sec ~/ 60 % 60, widget.sec % 60])
      TextEditingController.fromValue(
          TextEditingValue(text: '$v', selection: TextSelection(baseOffset: 0, extentOffset: '$v'.length))),
  ];

  @override
  void dispose() {
    for (final c in _boxes) {
      c.dispose();
    }
    super.dispose();
  }

  void _done() {
    final v = [for (final c in _boxes) int.tryParse(c.text) ?? 0];
    Navigator.of(context).pop(v[0] * 3600 + v[1] * 60 + v[2]);
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final names = [t.lengthHours, t.lengthMinutes, t.lengthSeconds];
    return AppSheet(children: [
      SheetTitle(t.runLogDuration),
      const SizedBox(height: 16),
      Row(children: [
        for (final (i, c) in _boxes.indexed) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(names[i], style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary)),
              ),
              const SizedBox(height: 6),
              Semantics(
                label: names[i],
                child: TextField(
                  controller: c,
                  autofocus: i == 1,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  textInputAction: i < 2 ? TextInputAction.next : TextInputAction.done,
                  onTap: () => c.selection = TextSelection(baseOffset: 0, extentOffset: c.text.length),
                  onSubmitted: i < 2 ? null : (_) => _done(),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
                  style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: gc.bgRaised2,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ),
            ]),
          ),
        ],
      ]),
      const SizedBox(height: 18),
      PrimaryButton(label: t.set, onTap: _done),
    ]);
  }
}
