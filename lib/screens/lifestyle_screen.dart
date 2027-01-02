import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/lifestyle.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/body_rulers.dart' show editAge;
import '../widgets/call_line.dart';
import '../widgets/day_answers.dart' show AnswerChip;
import '../widgets/dialogs.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/home_row.dart';
import '../widgets/log_sheet.dart' show DaySwitch;
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/ui_kit.dart';
import 'wellness_screen.dart' show hoursText;

String lifeKindName(LifeKind k) => switch (k) {
      LifeKind.alcohol => t.lifeAlcohol,
      LifeKind.cigarettes => t.lifeCigarettes,
      LifeKind.weed => t.lifeWeed,
      LifeKind.masturbation => t.lifeMasturbation,
    };

String lifeAmountText(LifeKind k, double v) => switch (k) {
      LifeKind.alcohol => t.lifeDrinks(v, fmt(v)),
      LifeKind.cigarettes => t.lifeCigs(v.round()),
      _ => t.lifeTimes(v.round()),
    };

String lifeAimText(LifeKind k, LifeAim a) => a.kind == LifeAimKind.free
    ? t.lifeAimFreeOf(t.lifeFreeDays(a.target))
    : t.lifeAimMostOf(lifeAmountText(k, a.target.toDouble()));

String lifeWeekText(LifeKind k, LifeWeek w) {
  final amount = lifeAmountText(k, w.total);
  return t.lifeWeekLine([
    if (w.total > 0) w.atLeast ? t.lifeAtLeast(amount) : amount,
    if (w.free > 0) t.lifeFreeDays(w.free),
    if (w.open > 0) t.lifeOpenDays(w.open),
  ].join(', '));
}

String lifeAnswerText(LifeKind k, LifeOutcome outcome, LifeCompare c) {
  final after = switch (k) {
    LifeKind.alcohol => t.lifeAfterAlcohol,
    LifeKind.cigarettes => t.lifeAfterCigarettes,
    LifeKind.weed => t.lifeAfterWeed,
    LifeKind.masturbation => t.lifeAfterMasturbation,
  };
  if (outcome == LifeOutcome.mood) {
    return switch (c.gap) {
      LifeGap.less => t.lifeMoodLower(after),
      LifeGap.more => t.lifeMoodHigher(after),
      LifeGap.same => t.lifeMoodSame(after),
      LifeGap.unclear => t.lifeMoodUnclear(after),
    };
  }
  final min = c.difference.abs().round();
  final time = min < 60 ? t.lifeMinutes(min) : hoursText(min / 60);
  return switch (c.gap) {
    LifeGap.less => t.lifeSleptLess(after, time),
    LifeGap.more => t.lifeSleptMore(after, time),
    LifeGap.same => t.lifeSleptSame(after),
    LifeGap.unclear => t.lifeSleptUnclear(after),
  };
}

String lifeNumbersText(LifeOutcome outcome, LifeCompare c) {
  String v(double x) => outcome == LifeOutcome.sleep ? hoursText(x / 60) : '${fmt((x * 10).round() / 10)}/5';
  return t.lifeNumbers(v(c.withAvg), c.withDays, v(c.withoutAvg), c.withoutDays);
}

class LifeHomeCard extends StatelessWidget {
  const LifeHomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final done = fit.lifeAnswered(todayDate());
    return HomeRow(
      look: LookIcons.leaf,
      title: t.lifeTitle,
      detail: done ? t.hmLifeDone : t.hmLifeOpen,
      said: done ? t.lifeHomeDone : t.lifeTitle,
      end: done ? Icon(PhosphorIconsBold.check, size: 16, color: context.gc.sage) : null,
      onTap: fit.goLifestyle,
    );
  }
}

class LifestyleScreen extends StatefulWidget {
  const LifestyleScreen({super.key});

  @override
  State<LifestyleScreen> createState() => _LifestyleScreenState();
}

class _LifestyleScreenState extends State<LifestyleScreen> {
  DateTime _day = todayDate();

  Future<void> _age() async {
    await editAge(context);
    if (fit.knownUnderAge && mounted) {
      showNotchToast(context, t.lifeAgeBody);
      fit.popRoute();
    }
  }

  Future<void> _delete() async {
    final yes = await askConfirm(context,
        title: t.lifeDeleteTitle, body: t.lifeDeleteBody, confirmLabel: t.wellDelete, danger: true);
    if (!yes) return;
    fit.forgetLifestyle();
    if (mounted) showNotchToast(context, t.lifeDeleted);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final kinds = fit.lifeKinds;
    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'lifestyle',
        child: ListView(
          key: const PageStorageKey('lifestyle'),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: riseAll([
            ScreenHeader(title: t.lifeTitle, onBack: fit.popRoute, titleSize: 22),
            const SizedBox(height: 18),
            if (!fit.lifeAllowed) ...[
              if (fit.lifeNeedsAge)
                SoftCard(
                  radius: 20,
                  borderColor: Colors.transparent,
                  padding: const EdgeInsets.all(18),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(t.lifeAgeTitle, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                    const SizedBox(height: 6),
                    Text(t.lifeAgeBody, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                    const SizedBox(height: 16),
                    GoButton(label: t.lifeAgeAdd, onTap: _age),
                  ]),
                ),
            ] else ...[
              if (kinds.isNotEmpty) ...[
                DaySwitch(day: _day, onDay: (d) => setState(() => _day = d)),
                const SizedBox(height: 14),
                for (final k in kinds) ...[_KindCard(k, _day, key: ValueKey(k)), const SizedBox(height: 12)],
                const _Legend(),
                const SizedBox(height: 6),
                _GoodToKnow(kinds),
                const SizedBox(height: 20),
                Text(t.lifeSaysTitle, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 10),
                _Says(kinds),
                const SizedBox(height: 26),
              ],
              Text(t.lifeChoose, style: AppTheme.f(17, weight: FontWeight.w800, color: gc.text)),
              const SizedBox(height: 4),
              Text(kinds.isEmpty && !fit.hasLifeData ? t.lifeIntro : t.lifeChooseHint, style: small),
              const SizedBox(height: 10),
              SoftCard(
                radius: 20,
                borderColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Column(children: [
                  for (final k in LifeKind.values)
                    _Switch(lifeKindName(k), kinds.contains(k), () => fit.setLifeKind(k, !kinds.contains(k))),
                ]),
              ),
              const SizedBox(height: 10),
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(PhosphorIconsRegular.lockSimple, size: 16, color: gc.textSecondary),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(t.lifePrivate, style: small)),
              ]),
              if (kinds.isNotEmpty) ...[
                const SizedBox(height: 14),
                SoftCard(
                  radius: 20,
                  borderColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Column(children: [
                    _Switch(t.lifeOnHome, fit.lifeOnHome, () => fit.setLifeOnHome(!fit.lifeOnHome), hint: t.lifeOnHomeHint),
                    _Switch(t.lifeCounts, fit.lifeCounts, () => fit.setLifeCounts(!fit.lifeCounts), hint: t.lifeCountsHint),
                  ]),
                ),
              ],
              if (fit.hasLifeData) ...[
                const SizedBox(height: 14),
                Center(child: LinkButton(t.lifeDelete, color: gc.textSecondary, onTap: _delete)),
              ],
            ],
          ]),
        ),
      ),
    );
  }
}

class _Switch extends StatelessWidget {
  const _Switch(this.label, this.on, this.onTap, {this.hint});

  final String label;
  final bool on;
  final VoidCallback onTap;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      toggled: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 50),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
                  if (hint != null)
                    Text(hint!, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ]),
              ),
              const SizedBox(width: 10),
              TinySwitch(on: on),
            ]),
          ),
        ),
      ),
    );
  }
}

class _KindCard extends StatelessWidget {
  const _KindCard(this.kind, this.day, {super.key});

  final LifeKind kind;
  final DateTime day;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final note = fit.lifeNote(kind, day);
    final aim = fit.lifeAim(kind);
    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    Widget answer(String label, bool yes) => Expanded(
          child: Semantics(
            button: true,
            selected: note?.yes == yes,
            label: '${lifeKindName(kind)}, $label',
            excludeSemantics: true,
            child: Pressable(
              onTap: () {
                HapticFeedback.selectionClick();
                if (note?.yes != yes) fit.setLifeNote(kind, day, yes ? const LifeNote.yes() : const LifeNote.no());
              },
              child: Container(
                constraints: const BoxConstraints(minHeight: 48),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: note?.yes == yes ? gc.ember : gc.bgRaised2, borderRadius: BorderRadius.circular(12)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  if (note?.yes == yes) ...[
                    Icon(PhosphorIconsBold.check, size: 15, color: gc.onEmber),
                    const SizedBox(width: 7),
                  ],
                  Text(label,
                      style: AppTheme.f(14.5, weight: FontWeight.w700, color: note?.yes == yes ? gc.onEmber : gc.text)),
                ]),
              ),
            ),
          ),
        );
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(lifeKindName(kind), style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
        const SizedBox(height: 10),
        Row(children: [answer(t.lifeNo, false), const SizedBox(width: 10), answer(t.lifeYes, true)]),
        if (fit.lifeFromSleep(kind, day)) ...[const SizedBox(height: 8), Text(t.lifeFromSleep, style: small)],
        if (note?.yes ?? false) ...[const SizedBox(height: 12), _Amount(kind, day, note!)],
        if (note != null)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: LinkButton(t.lifeRemove, color: gc.textSecondary, onTap: () => fit.setLifeNote(kind, day, null)),
          )
        else
          const SizedBox(height: 12),
        _Strip(kind),
        if (fit.lifeWeekOf(kind) case final w when w.total > 0 || w.free > 0) ...[
          const SizedBox(height: 10),
          Text(lifeWeekText(kind, w), style: small),
        ],
        if (kind.hasAim)
          Wrap(spacing: 4, children: [
            _FlatLink(aim == null ? t.lifeAimSet : t.lifeAimTitle(lifeAimText(kind, aim)), () => showLifeAimSheet(context, kind)),
            if (fit.lifeHelpDue(kind)) _FlatLink(t.lifeHelpLink, () => showLifeHelpSheet(context, kind)),
          ]),
      ]),
    );
  }
}

class _FlatLink extends StatelessWidget {
  const _FlatLink(this.label, this.onTap);

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsetsDirectional.only(end: 12, top: 6, bottom: 6),
            child: Align(
              widthFactor: 1,
              heightFactor: 1,
              alignment: AlignmentDirectional.centerStart,
              child: Text(label, style: AppTheme.f(13, weight: FontWeight.w700, color: context.gc.accent, height: 1.3)),
            ),
          ),
        ),
      );
}

class _Amount extends StatelessWidget {
  const _Amount(this.kind, this.day, this.note);

  final LifeKind kind;
  final DateTime day;
  final LifeNote note;

  void _set(double v) => fit.setLifeNote(kind, day, v <= 0 ? const LifeNote.yes() : LifeNote.yes(v > kind.cap ? kind.cap : v));

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final now = note.amount;
    final label = switch (kind) {
      LifeKind.alcohol => t.lifeHowManyDrinks,
      LifeKind.cigarettes => t.lifeHowMany,
      _ => t.lifeHowOften,
    };
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 8,
        children: [
          Text(label, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.text)),
          StepperControl(
            name: lifeKindName(kind),
            value: now == null ? '–' : fmt(now),
            onDec: () {
              if (now != null) _set(now - kind.step);
            },
            onInc: () => _set(now == null ? 1 : now + kind.step),
            btnSize: 44,
            btnRadius: 14,
            minWidth: 44,
            repeat: kind == LifeKind.cigarettes,
          ),
        ],
      ),
      if (kind == LifeKind.alcohol) ...[
        const SizedBox(height: 8),
        Text(t.lifeAddDrink, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final (name, drinks) in [
            (t.lifeSmallPeg, 1.0),
            (t.lifeLargePeg, 2.0),
            (t.lifeBeerCan, 1.5),
            (t.lifeBeerBottle, 2.5),
            (t.lifeWine, 1.5),
          ])
            AnswerChip('$name +${fmt(drinks)}', onTap: () => _set((now ?? 0) + drinks)),
        ]),
      ],
    ]);
  }
}

Color lifeDotColor(GymColors gc, double heat) =>
    heat <= 0 ? gc.accent : Color.lerp(kBib, gc.danger, (heat * 2 - 1).clamp(0.0, 1.0))!;

class _Dot extends StatelessWidget {
  const _Dot(this.yes, [this.heat = 0]);

  final bool? yes;
  final double heat;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final size = yes == null ? 4.0 : 12.0 + heat * 4;
    return SizedBox.square(
      dimension: 16,
      child: Center(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: yes == false ? null : (yes == null ? gc.textTertiary : lifeDotColor(gc, heat)),
            border: yes == false ? Border.all(color: gc.accent, width: 1.6) : null,
          ),
        ),
      ),
    );
  }
}

class _Strip extends StatelessWidget {
  const _Strip(this.kind);

  final LifeKind kind;

  @override
  Widget build(BuildContext context) {
    final today = todayDate();
    final days = [for (var i = 13; i >= 0; i--) fit.lifeNote(kind, shiftDays(today, -i))];
    int of(bool? v) => days.where((x) => x?.yes == v).length;
    final most = days.fold(0.0, (n, x) => (x?.amount ?? 0) > n ? x!.amount! : n);
    return Semantics(
      label: [
        t.lifeLast14(of(true), of(false), of(null)),
        if (most > 1) t.lifeMostInDay(lifeAmountText(kind, most)),
      ].join('. '),
      excludeSemantics: true,
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        for (final d in days) Flexible(child: _Dot(d?.yes, d == null ? 0 : lifeHeat(kind, d))),
      ]),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final style = AppTheme.f(12, weight: FontWeight.w500, color: context.gc.textSecondary);
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Wrap(spacing: 14, runSpacing: 4, children: [
          for (final (yes, heat, label) in [
            (null, 0.0, t.lifeLegendOpen),
            (false, 0.0, t.lifeLegendNo),
            (true, 0.0, t.lifeLegendYes),
            (true, 0.5, t.lifeLegendMore),
            (true, 1.0, t.lifeLegendMost),
          ])
            Row(mainAxisSize: MainAxisSize.min, children: [_Dot(yes, heat), const SizedBox(width: 5), Text(label, style: style)]),
        ]),
      ),
    );
  }
}

class _GoodToKnow extends StatefulWidget {
  const _GoodToKnow(this.kinds);

  final List<LifeKind> kinds;

  @override
  State<_GoodToKnow> createState() => _GoodToKnowState();
}

class _GoodToKnowState extends State<_GoodToKnow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
        button: true,
        expanded: _open,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _open = !_open),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(children: [
              const SizedBox(width: 4),
              Icon(PhosphorIconsRegular.info, size: 16, color: gc.textSecondary),
              const SizedBox(width: 6),
              Flexible(child: Text(t.lifeKnowTitle, style: AppTheme.f(13, weight: FontWeight.w700, color: gc.textSecondary))),
              const SizedBox(width: 6),
              Icon(_open ? PhosphorIconsRegular.caretUp : PhosphorIconsRegular.caretDown, size: 13, color: gc.textSecondary),
            ]),
          ),
        ),
      ),
      if (_open)
        for (final k in widget.kinds)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
              child: Text(
                  switch (k) {
                    LifeKind.alcohol => t.lifeKnowAlcohol,
                    LifeKind.cigarettes => t.lifeKnowCigarettes,
                    LifeKind.weed => t.lifeKnowWeed,
                    LifeKind.masturbation => t.lifeKnowMasturbation,
                  },
                  style: AppTheme.f(13, weight: FontWeight.w500, color: gc.text, height: 1.4)),
            ),
    ]);
  }
}

class _Says extends StatelessWidget {
  const _Says(this.kinds);

  final List<LifeKind> kinds;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final small = AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    final rows = [
      for (final k in kinds)
        for (final o in LifeOutcome.values)
          if (fit.lifeCompare(k, o) case final c?) (k, o, c),
    ];
    return SoftCard(
      radius: 20,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.all(16),
      child: rows.isEmpty
          ? Text(t.lifeSaysWait, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45))
          : Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              for (final (k, o, c) in rows) ...[
                Text(lifeAnswerText(k, o, c), style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.35)),
                const SizedBox(height: 3),
                Text(lifeNumbersText(o, c), style: small),
                const SizedBox(height: 14),
              ],
              Text(t.lifeSaysFoot, style: small),
            ]),
    );
  }
}

void showLifeHelpSheet(BuildContext context, LifeKind kind) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        final style = AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text, height: 1.5);
        return AppSheet(children: [
          SheetTitle(t.lifeHelpTitle),
          const SizedBox(height: 14),
          Text(t.lifeHelpBody, style: style),
          if (kind == LifeKind.alcohol) ...[const SizedBox(height: 12), Text(t.lifeAimDoctor, style: style)],
          const SizedBox(height: 12),
          CallLine(kind == LifeKind.cigarettes ? HelpNumber.quitline : HelpNumber.deaddiction),
          Text(t.callHint, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
          const SizedBox(height: 18),
          GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(sheet).pop()),
        ]);
      },
    );

void showLifeAimSheet(BuildContext context, LifeKind kind) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ListenableBuilder(listenable: fit, builder: (context, _) => _AimSheet(kind)),
    );

class _AimSheet extends StatelessWidget {
  const _AimSheet(this.kind);

  final LifeKind kind;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final aim = fit.lifeAim(kind);
    final start = kind == LifeKind.cigarettes ? 20 : 4;
    void move(int by) {
      final a = aim!;
      fit.setLifeAim(kind, LifeAim(a.kind, (a.target + by).clamp(1, a.kind == LifeAimKind.free ? 7 : 200)));
    }

    return AppSheet(children: [
      SheetTitle(lifeKindName(kind), subtitle: t.lifeAimHint),
      const SizedBox(height: 16),
      OptionGroup([
        OptionItem(t.lifeAimNone, selected: aim == null, onTap: () => fit.setLifeAim(kind, null)),
        OptionItem(t.lifeAimMost,
            selected: aim?.kind == LifeAimKind.most, onTap: () => fit.setLifeAim(kind, LifeAim(LifeAimKind.most, start))),
        OptionItem(t.lifeAimFree,
            selected: aim?.kind == LifeAimKind.free, onTap: () => fit.setLifeAim(kind, const LifeAim(LifeAimKind.free, 4))),
      ]),
      if (aim != null) ...[
        const SizedBox(height: 16),
        Center(
          child: StepperControl(
            name: lifeKindName(kind),
            value: '${aim.target}',
            onDec: () => move(-1),
            onInc: () => move(1),
            btnSize: 48,
            btnRadius: 14,
            fontSize: 22,
            repeat: true,
          ),
        ),
        const SizedBox(height: 8),
        Text(t.lifeAimTitle(lifeAimText(kind, aim)),
            textAlign: TextAlign.center, style: AppTheme.f(13.5, weight: FontWeight.w600, color: gc.textSecondary)),
      ],
      if (kind == LifeKind.alcohol) ...[
        const SizedBox(height: 14),
        Text(t.lifeAimDoctor,
            textAlign: TextAlign.center,
            style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
      ],
      const SizedBox(height: 18),
      GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(context).pop()),
    ]);
  }
}
