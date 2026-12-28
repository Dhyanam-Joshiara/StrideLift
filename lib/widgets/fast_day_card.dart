import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/fast_day.dart';
import '../models/nutrition.dart' show FoodCat, Tracker;
import '../models/tithi.dart' show SkyPlace;
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'dialogs.dart';
import 'food_limits.dart';
import 'glass.dart';
import 'home_week.dart' show SmallPill;
import 'liquid_notch.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'quiet_button.dart';
import 'ui_kit.dart';

String fastDayText(DateTime day) => '${t.weekdayShort(day.weekday)}, ${t.shortDate(day)}';

String fastKindHint(FastKind kind) => switch (kind) {
      FastKind.meal => t.fdMealHint,
      FastKind.fruits => t.fdFruitsHint,
      FastKind.vratMeal => t.fdVratHint,
    };

IconData fastKindIcon(FastKind kind) => switch (kind) {
      FastKind.meal => PhosphorIconsRegular.bowlFood,
      FastKind.fruits => PhosphorIconsRegular.orangeSlice,
      FastKind.vratMeal => PhosphorIconsRegular.leaf,
    };

String fastAskTitle(FastPlan plan) => plan.why == FastWhy.ekadashi ? t.fdEkaToday : t.fdAsk;

(String, String)? fastPlateWords(DateTime day) => switch (fit.fastOn(day)) {
      null => null,
      FastKind.fruits => (t.fdDayFruits, t.fdPlateFruits),
      final kind => (fastDayName(kind), fit.entriesOn(day).isEmpty ? t.fdPlateMeal : t.fdPlateAfter),
    };

Future<bool> mayFastDay(BuildContext context) async {
  if (!await oldEnoughToFast(context) || !context.mounted) return false;
  return !fit.fastDayNeedsDoctor ||
      await askConfirm(context,
          title: t.fastAskTitle, body: t.fdDoctorAsk, confirmLabel: t.fastAskYes, cancelLabel: t.todayNotNow);
}

void _tell(BuildContext context, DateTime day, FastKind? kind, VoidCallback undo) {
  showNotchToast(context, kind == null ? t.fdNone : fastDayName(kind),
      subtitle: dayOf(day) == todayDate() ? null : fastDayText(day),
      icon: PhosphorIconsBold.check,
      accent: context.gc.sage,
      action: t.undo,
      onTap: undo);
}

void answerFastDay(BuildContext context, DateTime day, FastKind? kind) {
  HapticFeedback.lightImpact();
  final undo = fit.fastDayUndo(day);
  fit.setFastDay(day, kind);
  _tell(context, day, kind, undo);
}

Future<T?> _open<T>(BuildContext context, List<Widget> Function(BuildContext sheet) children) => showAppSheet<T>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) => ListenableBuilder(
        listenable: fit,
        builder: (sheet, _) => AppSheet(children: children(sheet)),
      ),
    );

TextStyle _soft(BuildContext context) => AppTheme.f(14, weight: FontWeight.w500, color: context.gc.textSecondary, height: 1.4);

typedef _Pick = ({FastKind? kind, bool more});

Future<void> showFastDaySheet(BuildContext context, DateTime date) async {
  final day = dayOf(date);
  if (!await oldEnoughToFast(context) || !context.mounted) return;
  final today = day == todayDate();
  final last = fit.lastMealAt;
  final offersTimer = today && fit.trackerOn(Tracker.fasting) && !fit.fasting;
  var timer = false;
  final picked = await _open<_Pick>(context, (sheet) {
    final now = fit.fastOn(day);
    final plan = fit.fastAskOn(day);
    return [
      SheetTitle(today ? t.fdAsk : t.fdAskDay,
          subtitle: plan?.why == FastWhy.ekadashi || (fit.fastDays.ekadashi && fit.ekadashiOn(day))
              ? '${fastDayText(day)} · ${t.fdEka}'
              : today
                  ? null
                  : fastDayText(day)),
      const SizedBox(height: 14),
      if (!fit.fastDays.told) ...[
        Text(t.fdFirst, style: _soft(sheet)),
        const SizedBox(height: 8),
        Text('${t.fdSafe} ${t.fdDoctor}', style: _soft(sheet)),
        const SizedBox(height: 14),
      ],
      OptionGroup([
        for (final k in FastKind.values)
          OptionItem(fastKindName(k),
              icon: fastKindIcon(k),
              detail: fastKindHint(k),
              selected: now == k,
              onTap: () => Navigator.of(sheet).pop((kind: k, more: false))),
        if (now != null || plan != null)
          OptionItem(t.fdNone,
              icon: PhosphorIconsRegular.x, onTap: () => Navigator.of(sheet).pop((kind: null, more: false))),
      ]),
      if (offersTimer) ...[
        const SizedBox(height: 10),
        StatefulBuilder(
          builder: (_, set) => OptionGroup([
            OptionItem(t.fdTimer,
                icon: PhosphorIconsRegular.hourglassMedium,
                detail: last == null ? null : t.fdTimerFrom(t.clockTime(last)),
                trailing: TinySwitch(on: timer),
                onTap: () => set(() => timer = !timer)),
          ]),
        ),
      ],
      const SizedBox(height: 10),
      OptionGroup([
        OptionItem(t.fdTitle,
            icon: PhosphorIconsRegular.calendarDots,
            detail: t.fdOpenHint,
            trailing: Icon(PhosphorIconsBold.caretRight, size: 13, color: sheet.gc.textTertiary),
            onTap: () => Navigator.of(sheet).pop((kind: null, more: true))),
      ]),
    ];
  });
  if (picked == null || !context.mounted) return;
  if (picked.more) return showFastDaysSheet(context);
  final kind = picked.kind;
  if (kind != null && fit.fastOn(day) == null && fit.fastDayNeedsDoctor && (!await mayFastDay(context) || !context.mounted)) return;
  final undo = fit.fastDayUndo(day);
  HapticFeedback.lightImpact();
  fit.setFastDay(day, kind);
  if (kind != null) fit.toldFastDays();
  if (kind != null && timer) fit.startFast(at: last);
  _tell(context, day, kind, undo);
}

Future<({FastKind? kind})?> pickFastKind(BuildContext context, {FastKind? now, bool ask = false, String? title}) =>
    _open<({FastKind? kind})>(context, (sheet) => [
          SheetTitle(title ?? t.fdEkaKind),
          const SizedBox(height: 14),
          OptionGroup([
            if (ask)
              OptionItem(t.fdEkaAsk,
                  icon: PhosphorIconsRegular.question, selected: now == null, onTap: () => Navigator.of(sheet).pop((kind: null))),
            for (final k in FastKind.values)
              OptionItem(fastKindName(k),
                  icon: fastKindIcon(k),
                  detail: fastKindHint(k),
                  selected: now == k,
                  onTap: () => Navigator.of(sheet).pop((kind: k))),
          ]),
        ]);

Future<void> showFastDaysSheet(BuildContext context) async {
  if (!await oldEnoughToFast(context) || !context.mounted) return;
  if (!fit.fastDaysOffered) return;
  await _open<void>(context, (sheet) => _settings(sheet));
}

Future<void> _plan(BuildContext context, void Function() set) async {
  if (!fit.fastDays.repeats && fit.fastDayNeedsDoctor && !await mayFastDay(context)) return;
  HapticFeedback.selectionClick();
  set();
}

Future<void> _addSpan(BuildContext context) async {
  final today = todayDate();
  final range = await showDateRangePicker(
      context: context, firstDate: today, lastDate: shiftDays(today, 730), helpText: t.fdSpanPick);
  if (range == null || !context.mounted) return;
  final picked = await pickFastKind(context, title: '${fastDayText(range.start)} – ${fastDayText(range.end)}');
  if (picked?.kind case final kind? when context.mounted) {
    await _plan(context, () => fit.addFastSpan(range.start, range.end, kind));
  }
}

List<Widget> _settings(BuildContext context) {
  final gc = context.gc;
  final f = fit.fastDays;
  Widget head(String text) => Padding(
        padding: const EdgeInsets.fromLTRB(4, 20, 4, 8),
        child: Semantics(header: true, child: Text(text, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text))),
      );
  final week = [for (var i = 0; i < 7; i++) (fit.weekStartDay - 1 + i) % 7 + 1];
  final chosen = [for (final d in week) if (f.weekly[d] case final kind?) (d, kind)];
  final caret = Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary);
  final abroad = fit.fastPlace.offset != SkyPlace.india.offset;
  return [
    SheetTitle(t.fdTitle, subtitle: t.fdNote),
    if (!f.told) ...[
      const SizedBox(height: 12),
      Text('${t.fdFirst} ${t.fdSafe} ${t.fdDoctor}', style: _soft(context)),
    ],
    head(t.fdWeekly),
    Wrap(spacing: 6, runSpacing: 6, children: [
      for (final d in week)
        _DayChip(
          d,
          on: f.weekly.containsKey(d),
          onTap: () => f.weekly.containsKey(d)
              ? fit.setFastWeekday(d, null)
              : _plan(context, () => fit.setFastWeekday(d, FastKind.meal)),
        ),
    ]),
    const SizedBox(height: 8),
    if (chosen.isEmpty)
      Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(t.fdWeeklyNone, style: _soft(context)))
    else
      OptionGroup([
        for (final (d, kind) in chosen)
          OptionItem(t.weekday(d), icon: fastKindIcon(kind), detail: fastKindName(kind), trailing: caret, onTap: () async {
            final picked = await pickFastKind(context, now: kind, title: t.weekday(d));
            if (picked != null) fit.setFastWeekday(d, picked.kind);
          }),
      ]),
    head(t.fdEka),
    OptionGroup([
      OptionItem(t.fdEka,
          icon: PhosphorIconsRegular.moon,
          detail: t.fdEkaHint,
          trailing: TinySwitch(on: f.ekadashi),
          onTap: () => _plan(context, () => fit.setEkadashi(!f.ekadashi))),
      if (f.ekadashi) ...[
        OptionItem(t.fdEkaKind,
            icon: PhosphorIconsRegular.bowlFood,
            detail: f.ekadashiKind == null ? t.fdEkaAsk : fastKindName(f.ekadashiKind!),
            trailing: caret, onTap: () async {
          final picked = await pickFastKind(context, now: f.ekadashiKind, ask: true);
          if (picked != null) fit.setEkadashiKind(picked.kind);
        }),
        OptionItem(t.fdEkaLater,
            icon: PhosphorIconsRegular.calendarPlus,
            detail: t.fdEkaLaterHint,
            trailing: TinySwitch(on: f.later),
            onTap: () => fit.setEkadashiLater(!f.later)),
        if (abroad)
          OptionItem(t.fdEkaIndia,
              icon: PhosphorIconsRegular.globeHemisphereEast,
              detail: t.fdEkaIndiaHint,
              trailing: TinySwitch(on: f.indiaDates),
              onTap: () => fit.setEkadashiIndia(!f.indiaDates)),
      ],
    ]),
    if (f.ekadashi) ...[
      Padding(padding: const EdgeInsets.fromLTRB(4, 12, 4, 8), child: Text(t.fdEkaMove, style: _soft(context))),
      Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(14)),
        child: Column(children: [for (final x in fit.comingEkadashis()) _EkadashiRow(x)]),
      ),
    ],
    head(t.fdSpans),
    OptionGroup([
      for (final s in f.spans)
        if (!s.to.isBefore(todayDate()))
          OptionItem(
            s.from == s.to ? fastDayText(s.from) : '${fastDayText(s.from)} – ${fastDayText(s.to)}',
            icon: fastKindIcon(s.kind),
            detail: fastKindName(s.kind),
            trailing: RoundAction(
                size: 44,
                label: t.delete,
                onTap: () => fit.removeFastSpan(s),
                child: Icon(PhosphorIconsRegular.trash, size: 16, color: gc.textTertiary)),
            onTap: () async {
              final picked = await pickFastKind(context, now: s.kind, title: fastDayText(s.from));
              if (picked?.kind case final kind?) {
                fit.removeFastSpan(s);
                fit.addFastSpan(s.from, s.to, kind);
              }
            },
          ),
      OptionItem(t.fdSpanAdd, icon: PhosphorIconsRegular.plus, onTap: () => _addSpan(context)),
    ]),
    if (f.repeats) ...[
      const SizedBox(height: 20),
      OptionGroup([
        OptionItem(t.fdRemind,
            icon: PhosphorIconsRegular.bell,
            detail: t.fdRemindHint,
            trailing: TinySwitch(on: f.remind),
            onTap: () => fit.setFastRemind(!f.remind)),
      ]),
    ],
    const SizedBox(height: 18),
    PrimaryButton(
        label: sentenceCase(t.done),
        onTap: () {
          if (f.repeats) fit.toldFastDays();
          Navigator.of(context).pop();
        }),
  ];
}

class _DayChip extends StatelessWidget {
  const _DayChip(this.weekday, {required this.on, required this.onTap});

  final int weekday;
  final bool on;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      selected: on,
      label: t.weekday(weekday),
      excludeSemantics: true,
      onTap: onTap,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          padding: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(color: on ? gc.accent : gc.bgRaised2, borderRadius: BorderRadius.circular(22)),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(t.weekdayShort(weekday),
                style: AppTheme.f(13, weight: FontWeight.w700, color: on ? gc.onEmber : gc.text)),
          ),
        ),
      ),
    );
  }
}

class _EkadashiRow extends StatelessWidget {
  const _EkadashiRow(this.x);

  final EkadashiDate x;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final by = fit.fastDays.moved[fastKey(x.worked)] ?? 0;
    Widget step(int way, IconData icon, String said) {
      final can = (by + way).abs() <= 1;
      return Opacity(
        opacity: can ? 1 : 0.3,
        child: RoundAction(
            size: 44,
            label: said,
            onTap: () {
              if (!can) return;
              HapticFeedback.selectionClick();
              fit.moveEkadashi(x.worked, way);
            },
            child: Icon(icon, size: 15, color: gc.text)),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(children: [
        step(-1, PhosphorIconsBold.caretLeft, t.fdEarlier(fastDayText(x.day))),
        Expanded(
          child: Column(children: [
            Text(fastDayText(x.day), textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.text)),
            if (by != 0) Text(t.fdMoved, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
          ]),
        ),
        step(1, PhosphorIconsBold.caretRight, t.fdLater(fastDayText(x.day))),
      ]),
    );
  }
}

OptionItem fastDayOption(BuildContext context, DateTime date, {VoidCallback? close}) {
  final day = dayOf(date);
  final now = fit.fastOn(day);
  final plan = fit.fastAskOn(day);
  return OptionItem(
    now != null ? fastDayName(now) : day == todayDate() ? t.fdAsk : t.fdAskDay,
    icon: now == null ? PhosphorIconsRegular.leaf : fastKindIcon(now),
    detail: now != null
        ? t.fdChange
        : plan != null
            ? [if (plan.why == FastWhy.ekadashi) t.fdEka, fastKindName(plan.kind)].join(' · ')
            : t.fdOpenHint,
    selected: now != null,
    onTap: () {
      close?.call();
      showFastDaySheet(context, day);
    },
  );
}

class FastDayRow extends StatelessWidget {
  const FastDayRow(this.day, {super.key, this.gap = EdgeInsets.zero, this.close});

  final DateTime day;
  final EdgeInsets gap;
  final VoidCallback? close;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) => fit.fastDaysOffered
            ? Padding(padding: gap, child: OptionGroup([fastDayOption(context, day, close: close)]))
            : const SizedBox.shrink(),
      );
}

class FastDayAsk extends StatelessWidget {
  const FastDayAsk({super.key, this.card = true});

  final bool card;

  static bool get shown => fit.fastAskOn(todayDate()) != null;

  @override
  Widget build(BuildContext context) {
    final plan = fit.fastAskOn(todayDate());
    if (plan == null) return const SizedBox.shrink();
    final gc = context.gc;
    final today = todayDate();
    final kind = fastKindName(plan.kind);
    final body = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(children: [
        LookIcon(plan.kind.vrat ? LookIcons.leaf : LookIcons.bowl, size: 28),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(fastAskTitle(plan), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
            Text(kind, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
          ]),
        ),
      ]),
      const SizedBox(height: 10),
      Wrap(spacing: 8, runSpacing: 8, children: [
        SmallPill(t.fdYes, said: t.fdYesSaid(kind), onTap: () => answerFastDay(context, today, plan.kind)),
        SmallPill(t.fdChange, onTap: () => showFastDaySheet(context, today)),
        SmallPill(t.fdNotToday, onTap: () => answerFastDay(context, today, null)),
      ]),
    ]);
    if (!card) return Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: body);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: body,
    );
  }
}

class FastDayCard extends StatelessWidget {
  const FastDayCard({super.key, required this.day, this.gap = const EdgeInsets.only(bottom: 12)});

  final DateTime day;
  final EdgeInsets gap;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final gc = context.gc;
          final kind = fit.fastOn(day);
          if (kind == null) {
            return dayOf(day) == todayDate() && FastDayAsk.shown
                ? Padding(padding: gap, child: const FastDayAsk())
                : const SizedBox.shrink();
          }
          final words = Row(children: [
            LookIcon(kind.vrat ? LookIcons.leaf : LookIcons.bowl, size: 28),
            const SizedBox(width: 12),
            Expanded(child: Text(fastDayName(kind), style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.3))),
          ]);
          final change = SmallPill(t.fdChange, onTap: () => showFastDaySheet(context, day));
          return Padding(
            padding: gap,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
              child: lookBig(context)
                  ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [words, const SizedBox(height: 10), change])
                  : Row(children: [Expanded(child: words), const SizedBox(width: 10), change]),
            ),
          );
        },
      );
}

class FastLowerNote extends StatelessWidget {
  const FastLowerNote(this.day, {super.key, this.gap = const EdgeInsets.only(top: 9)});

  final DateTime day;
  final EdgeInsets gap;

  @override
  Widget build(BuildContext context) => fit.fastOn(day) == null
      ? const SizedBox.shrink()
      : Padding(padding: gap, child: Text(t.fdLower, style: _soft(context)));
}

String? fastWithout(DateTime from, DateTime to) {
  if (!fit.showEnergy) return null;
  final r = fit.fastsIn(from, to);
  return r.days == 0 || r.kcal == null ? null : t.fdWithout(r.days, fit.energyText(r.kcal!));
}

class FastFoodMark extends StatelessWidget {
  const FastFoodMark(this.id, {super.key, this.name = '', this.cat, this.day});

  final String id;
  final String name;
  final FoodCat? cat;
  final DateTime? day;

  static String text([DateTime? day]) => fit.ekadashiOn(day ?? fit.nutritionDay) ? t.fdNotEka : t.fdNotFast;

  @override
  Widget build(BuildContext context) {
    if (!fit.fastFoodUnusual(id, name: name, cat: cat, day: day)) return const SizedBox.shrink();
    final gc = context.gc;
    final said = text(day);
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _ask(context, said),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            Icon(PhosphorIconsRegular.leaf, size: 14, color: gc.textSecondary),
            const SizedBox(width: 6),
            Flexible(child: Text(said, style: AppTheme.f(13, weight: FontWeight.w600, color: gc.textSecondary, height: 1.25))),
          ]),
        ),
      ),
    );
  }

  Future<void> _ask(BuildContext context, String said) => _open<void>(context, (sheet) => [
        SheetTitle(name.isEmpty ? said : name, subtitle: name.isEmpty ? null : said),
        const SizedBox(height: 12),
        Text(t.fdFineBody, textAlign: TextAlign.center, style: _soft(sheet)),
        const SizedBox(height: 18),
        PrimaryButton(
            label: t.fdFine,
            onTap: () {
              Navigator.of(sheet).pop();
              fit.setFastFoodFine(id);
              if (!context.mounted) return;
              showNotchToast(context, t.fdFine,
                  subtitle: t.fdFineSaid,
                  icon: PhosphorIconsBold.check,
                  accent: context.gc.sage,
                  action: t.undo,
                  onTap: () => fit.setFastFoodFine(id, false));
            }),
        const SizedBox(height: 8),
        QuietButton(label: t.apGotIt, onTap: () => Navigator.of(sheet).pop()),
      ]);
}
