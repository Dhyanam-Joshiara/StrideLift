import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart';
import '../l10n/l10n.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/exercise_art.dart' show sportIcon;
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/ui_kit.dart';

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

void showLogSportSheet(BuildContext context, {String? sport, DateTime? day}) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LogSportSheet(sport: sport, day: day),
    );

class LogSportSheet extends StatefulWidget {
  const LogSportSheet({super.key, this.sport, this.day});

  final String? sport;
  final DateTime? day;

  @override
  State<LogSportSheet> createState() => _LogSportSheetState();
}

class _LogSportSheetState extends State<LogSportSheet> {
  final _distance = TextEditingController();
  late String _id = widget.sport ?? 'football';
  int _minutes = 60;
  late DateTime _end = switch (widget.day) {
    final day? when day != todayDate() => atClock(day, 19, 0),
    _ => DateTime.now(),
  };

  @override
  void dispose() {
    _distance.dispose();
    super.dispose();
  }

  void _bump(int by) {
    HapticFeedback.selectionClick();
    setState(() => _minutes = math.max(5, math.min(24 * 60, _minutes + by)));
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

  void _save() {
    final typed = double.tryParse(_distance.text.trim().replaceAll(',', '.'));
    final km = !_withDistance.contains(_id) || typed == null
        ? null
        : fit.fromDisplayKmFor(_id, typed).clamp(0.0, 2000.0);
    fit.logActivity(_id, end: _end, sec: _minutes * 60, km: km);
    HapticFeedback.mediumImpact();
    final gc = context.gc;
    showNotchToast(context, t.runLogged, icon: PhosphorIconsRegular.check, accent: gc.sage);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final label = AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text);
    return AppSheet(children: [
      SheetTitle(t.runLogSport),
      const SizedBox(height: 16),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final id in kLoggableSports)
          Semantics(
            button: true,
            selected: id == _id,
            child: Pressable(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _id = id);
              },
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                    color: id == _id ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(100)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(loggableSportIcon(id), size: 17, color: id == _id ? gc.onEmber : gc.text),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(t.catalogName(id, fit.exerciseById(id)?.name ?? id),
                        style: AppTheme.f(13.5, weight: FontWeight.w700, color: id == _id ? gc.onEmber : gc.text)),
                  ),
                ]),
              ),
            ),
          ),
      ]),
      const SizedBox(height: 22),
      Row(children: [
        Expanded(child: Text(t.runLogDuration, style: label)),
        StepperControl(
          name: t.runLogDuration,
          value: t.wellHours(_minutes ~/ 60, _minutes % 60),
          onDec: () => _bump(-5),
          onInc: () => _bump(5),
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
            labelText: t.runLogDistance,
            labelStyle: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary),
            suffixText: fit.distanceUnitFor(_id),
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
      const SizedBox(height: 18),
      PrimaryButton(label: t.runLogSave, onTap: _save),
    ]);
  }
}
