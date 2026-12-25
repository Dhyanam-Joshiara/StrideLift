import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/soreness.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/mood_scale.dart';
import 'liquid_notch.dart';
import 'ui_kit.dart';

String sorenessWord(Soreness s) => switch (s) {
      Soreness.fresh => t.soreFresh,
      Soreness.little => t.soreLittle,
      Soreness.sore => t.soreSore,
      Soreness.very => t.soreVery,
    };

Color soreColor(Soreness s) => moodColor(switch (s) {
      Soreness.fresh => 5,
      Soreness.little => 3,
      Soreness.sore => 2,
      Soreness.very => 1,
    });

String soreSaidLine(SoreAnswer a) {
  final word = sorenessWord(a.value);
  final day = dayOf(a.at);
  return day == todayDate() ? t.soreYouSaidToday(word) : t.soreYouSaidOn(t.weekdayInline(day.weekday), word);
}

String _question(List<BodyGroup> groups) {
  if (groups.length == 1) return t.soreAskOne(groups.single.name);
  final names = [for (final g in groups) t.soreGroup(g.name)];
  return t.soreAskMany(t.partAnd(names.take(names.length - 1).join(', '), names.last));
}

class SorenessCard extends StatefulWidget {
  const SorenessCard({super.key, this.flat = false, this.padding = EdgeInsets.zero});

  final bool flat;
  final EdgeInsets padding;

  @override
  State<SorenessCard> createState() => _SorenessCardState();
}

class _SorenessCardState extends State<SorenessCard> {
  BodyGroup? _one;

  void _answer(SoreAsk ask, Soreness value) {
    final one = ask.groups[_one];
    HapticFeedback.selectionClick();
    fit.answerSoreness(one ?? ask.groups.values.expand((m) => m), value);
    if (!mounted) return;
    setState(() => _one = null);
    if (one == null || ask.groups.length == 1) {
      showNotchToast(context, t.soreSaved, icon: PhosphorIconsRegular.checkCircle, accent: context.gc.sage);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: fit,
        builder: (context, _) {
          final ask = fit.soreAskNow;
          if (ask == null) return const SizedBox.shrink();
          return Padding(padding: widget.padding, child: _card(context, ask));
        },
      );

  Widget _card(BuildContext context, SoreAsk ask) {
    final gc = context.gc;
    final all = ask.groups.keys.toList();
    final one = all.contains(_one) ? _one : null;
    final about = one == null ? all : [one];
    final chip = widget.flat ? gc.bgRaised : gc.bgRaised2;
    return SoftCard(
      radius: 20,
      color: widget.flat ? gc.bgRaised2 : null,
      borderColor: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 2),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(_question(about), style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
        if (ask.daysAgo case final days?) ...[
          const SizedBox(height: 3),
          Text(days == 1 ? t.soreAfterOne : t.soreAfterTwo,
              style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
        ],
        if (all.length > 1) ...[
          const SizedBox(height: 12),
          Wrap(spacing: 8, runSpacing: 8, children: [
            _GroupChip(t.soreAll, one == null, chip, () => setState(() => _one = null)),
            for (final g in all) _GroupChip(_upper(t.soreGroup(g.name)), one == g, chip, () => setState(() => _one = g)),
          ]),
        ],
        const SizedBox(height: 12),
        SorePick(color: chip, onPick: (v) => _answer(ask, v)),
        Wrap(alignment: WrapAlignment.spaceBetween, children: [
          LinkButton(t.sorePain, onTap: () => fit.writePain([for (final g in about) ...?ask.groups[g]]), size: 14),
          LinkButton(t.soreSkip, onTap: fit.skipSoreness, size: 14, color: gc.textSecondary),
        ]),
      ]),
    );
  }
}

String _upper(String s) => s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

class _GroupChip extends StatelessWidget {
  const _GroupChip(this.label, this.on, this.color, this.onTap);

  final String label;
  final bool on;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 44, minWidth: 48),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: on ? gc.accentSoft : color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: on ? gc.accent : Colors.transparent, width: 1.5),
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Text(label, style: AppTheme.f(13.5, weight: FontWeight.w700, color: on ? gc.accent : gc.text)),
          ),
        ),
      ),
    );
  }
}

class SorePick extends StatelessWidget {
  const SorePick({super.key, required this.onPick, this.value, this.color});

  final Soreness? value;
  final Color? color;
  final ValueChanged<Soreness> onPick;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget option(Soreness s, {bool tall = false}) {
      final on = value == s;
      final dot = Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
            color: soreColor(s), shape: BoxShape.circle, border: gc.runEdge == null ? null : Border.all(color: kInk)),
      );
      final word = Text(sorenessWord(s),
          textAlign: tall ? TextAlign.center : TextAlign.start,
          style: AppTheme.f(tall ? 13 : 14, weight: FontWeight.w700, color: gc.text, height: 1.2));
      return Semantics(
        button: true,
        selected: on,
        child: Pressable(
          scale: 0.97,
          onTap: () => onPick(s),
          child: Container(
            constraints: BoxConstraints(minHeight: tall ? 60 : 48),
            padding: EdgeInsets.symmetric(horizontal: tall ? 3 : 12, vertical: tall ? 10 : 8),
            decoration: BoxDecoration(
              color: color ?? gc.bgRaised2,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: on ? gc.text : Colors.transparent, width: 1.5),
            ),
            child: tall
                ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [dot, const SizedBox(height: 7), word])
                : Row(children: [dot, const SizedBox(width: 9), Expanded(child: word)]),
          ),
        ),
      );
    }

    Widget pair(Soreness a, Soreness b) => IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Expanded(child: option(a)),
            const SizedBox(width: 8),
            Expanded(child: option(b)),
          ]),
        );
    return LayoutBuilder(builder: (context, box) {
      if ((box.maxWidth - 24) / 4 >= MediaQuery.textScalerOf(context).scale(70)) {
        return IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final s in Soreness.values) ...[
              if (s.index > 0) const SizedBox(width: 8),
              Expanded(child: option(s, tall: true)),
            ],
          ]),
        );
      }
      final narrow = (box.maxWidth - 8) / 2 < MediaQuery.textScalerOf(context).scale(84);
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (narrow)
          for (final s in Soreness.values) Padding(padding: EdgeInsets.only(top: s.index == 0 ? 0 : 8), child: option(s))
        else ...[
          pair(Soreness.fresh, Soreness.little),
          const SizedBox(height: 8),
          pair(Soreness.sore, Soreness.very),
        ],
      ]);
    });
  }
}
