import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/body_areas.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'look/look_icon.dart';
import 'look/look_kit.dart';
import 'muscle_explorer.dart';
import 'muscle_target_card.dart';
import 'ui_kit.dart';
import 'zoom_view.dart';

class ExercisePartsCard extends StatefulWidget {
  const ExercisePartsCard({super.key, required this.ex, this.onEdit});

  final Exercise ex;
  final VoidCallback? onEdit;

  @override
  State<ExercisePartsCard> createState() => _ExercisePartsCardState();
}

class _ExercisePartsCardState extends State<ExercisePartsCard> {
  bool _all = false;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final ex = widget.ex;
    final helpers = [for (final m in ex.secondary) if (m != ex.primary) m];
    final shares = fit.shownShares(ex);
    final targets = fit.detailedTargetsOf(ex.id);
    final work = areaWork(shares, targets);
    final scope = areasInScope(ex.primary);
    final main = mainWorkColor(context), helper = helperColor(context), idle = idleMuscle(gc);
    final sorted = work.entries.toList()
      ..sort((a, b) {
        final by = b.value.compareTo(a.value);
        if (by != 0) return by;
        final own = (scope.contains(b.key) ? 1 : 0) - (scope.contains(a.key) ? 1 : 0);
        return own != 0 ? own : a.key.index - b.key.index;
      });
    final known = {for (final a in work.keys) a.muscle};
    final others = [for (final m in helpers) if (!known.contains(m)) m];
    final rows = work.isEmpty
        ? [
            (main, muscleLabel(ex.primary), t.exMost),
            for (final m in helpers) (helper, muscleLabel(m), t.exHelps),
          ]
        : [
            if (!known.contains(ex.primary)) (main, upperFirst(muscleLabel(ex.primary)), t.exMost),
            for (final e in sorted)
              (e.value >= kMainShare ? main : helper, areaTitle(e.key), e.value >= kMainShare ? t.exMost : t.exHelps),
            for (final m in others) (helper, upperFirst(muscleLabel(m)), t.exHelps),
            for (final a in scope)
              if (!work.containsKey(a) && !others.contains(a.muscle) && (a.muscle != ex.primary || known.contains(a.muscle))) (idle, areaTitle(a), t.exNone),
          ];
    final busy = rows.where((r) => r.$3 != t.exNone).length;
    final short = busy.clamp(1, 4);
    final shown = _all ? rows : rows.take(short).toList();
    final most = scope.where((a) => (work[a] ?? 0) >= kMainShare).length;
    final counts = scope.length > 1 && most > 0;
    void open() => work.isEmpty
        ? openTargetBody(context, primary: ex.primary, helpers: helpers)
        : openMuscleExplorer(context, primary: ex.primary, helpers: helpers, shares: shares, targets: targets);
    final list = Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min, children: [
      for (final (color, name, word) in shown)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: MergeSemantics(
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Container(width: 13, height: 13, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name, style: AppTheme.f(15.5, weight: FontWeight.w700, color: gc.text, height: 1.2)),
                  Text(word, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
                ]),
              ),
            ]),
          ),
        ),
      if (rows.length > short)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: Semantics(
            button: true,
            expanded: _all,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _all = !_all),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Align(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(_all ? t.exFewerParts : t.exMoreParts,
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.accent)),
                ),
              ),
            ),
          ),
        ),
    ]);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 10),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: LayoutBuilder(builder: (context, box) {
        final stacked = lookBig(context) && box.maxWidth < 420;
        final width = (box.maxWidth * 0.48).clamp(120.0, 210.0);
        final body = Semantics(
          button: true,
          label: t.zoomBody,
          excludeSemantics: true,
          onTap: open,
          child: Pressable(
            scale: 0.98,
            onTap: open,
            onLongPress: open,
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size(width, width * kBodyAspect),
                painter: BodyPainter(
                  gc: gc,
                  token: 'parts ${ex.primary} ${helpers.join(' ')} ${main.toARGB32()}',
                  color: targetColors(context, ex.primary, helpers, work),
                  areas: targetAreas(context, work),
                ),
              ),
            ),
          ),
        );
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(work.isEmpty || scope.length < 2 ? muscleGroupLabel(ex.primary) : t.exPartsOf(scopeLabel(ex.primary).toLowerCase()),
                    style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                if (counts)
                  Text(t.exMostOf(most, scope.length),
                      style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.25)),
              ]),
            ),
            if (widget.onEdit case final edit?)
              Semantics(
                button: true,
                label: t.exChangeMuscles,
                excludeSemantics: true,
                onTap: edit,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: edit,
                  child: SizedBox(
                      width: 44, height: 44, child: Icon(PhosphorIconsRegular.pencilSimple, size: 18, color: gc.textSecondary)),
                ),
              ),
          ]),
          const SizedBox(height: 4),
          if (stacked) ...[Center(child: body), const SizedBox(height: 8), list] else Row(children: [body, const SizedBox(width: 12), Expanded(child: list)]),
        ]);
      }),
    );
  }
}

class PageRow extends StatelessWidget {
  const PageRow({super.key, required this.icon, required this.title, this.body, required this.onTap});

  final LookIconData icon;
  final String title;
  final String? body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(children: [
            LookIcon(icon, size: 28),
            const SizedBox(width: 13),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                Text(title, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                if (body case final body?)
                  Text(body, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.25)),
              ]),
            ),
            const SizedBox(width: 8),
            Icon(PhosphorIconsRegular.caretRight, size: 16, color: gc.textSecondary),
          ]),
        ),
      ),
    );
  }
}

class NumberTile extends StatelessWidget {
  const NumberTile({super.key, required this.label, required this.value, required this.note});

  final String label;
  final String value;
  final String note;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final soft = AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3);
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: soft),
          const SizedBox(height: 3),
          FitText(value, style: AppTheme.f(18, weight: FontWeight.w700, color: gc.text, height: 1.2)),
          const SizedBox(height: 2),
          Text(note, style: soft),
        ]),
      ),
    );
  }
}
