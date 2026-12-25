import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/body_art.dart';
import '../catalog/body_svg.dart';
import '../catalog/detailed_muscles.dart';
import '../l10n/l10n.dart';
import '../models/body_areas.dart';
import '../models/exercise.dart';
import '../models/muscle_parts.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'body_map.dart';
import 'muscle_target_card.dart';
import 'part_hints.dart' show partTitle;
import 'svg_icon.dart';
import 'ui_kit.dart';
import 'zoom_view.dart';

String areaTitle(BodyArea area) => upperFirst(t.areaName(area.name));

String areaReal(BodyArea area) => t.areaReal(area.name);

String scopeLabel(String muscle) => scopeOf(muscle).length > 1 ? muscleGroupLabel(muscle) : muscleLabel(muscle);

String _setsText(double sets) => t.areaSets(decimalText(fmt((sets * 2).round() / 2)));

void openMuscleExplorer(BuildContext context,
        {required String primary, List<String> helpers = const [], required PartShares shares, List<String> targets = const []}) =>
    _open(context, MuscleExplorer(primary: primary, helpers: helpers, shares: shares, targets: targets));

void openMuscleSets(BuildContext context, {required String muscle, bool? week}) {
  final days = switch (week) {
    null => kPartDays,
    true => daysBetween(fit.weekStartOf(todayDate()), todayDate()) + 1,
    false => 30,
  };
  _open(context, MuscleExplorer(primary: muscle, sets: fit.partSetsOver(days), week: week));
}

void _open(BuildContext context, Widget page) {
  HapticFeedback.selectionClick();
  Navigator.of(context, rootNavigator: true).push(PageRouteBuilder<void>(
    fullscreenDialog: true,
    transitionDuration: const Duration(milliseconds: 220),
    reverseTransitionDuration: const Duration(milliseconds: 160),
    pageBuilder: (_, _, _) => page,
    transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
  ));
}

class _Row {
  const _Row({required this.name, required this.real, required this.status, required this.line, required this.color, required this.areas});

  final String name;
  final String real;
  final String status;
  final String line;
  final Color color;
  final Set<BodyArea> areas;
}

class MuscleExplorer extends StatefulWidget {
  const MuscleExplorer({
    super.key,
    required this.primary,
    this.helpers = const [],
    this.shares = const {},
    this.targets = const [],
    this.sets,
    this.week,
  });

  final String primary;
  final List<String> helpers;
  final PartShares shares;
  final List<String> targets;
  final Map<MusclePart, double>? sets;
  final bool? week;

  @override
  State<MuscleExplorer> createState() => _MuscleExplorerState();
}

class _MuscleExplorerState extends State<MuscleExplorer> {
  bool _near = true;
  late final AreaWork _work = areaWork(widget.shares, widget.targets);
  late bool _back = widget.sets == null && _work.isNotEmpty
      ? mainArea(_work, widget.primary)!.back
      : kMuscles.any((m) => m.id == widget.primary && m.view == 'back');
  final Map<BodyArea, GlobalKey> _keys = {};
  Set<BodyArea> _focus = const {};

  Color _tone(GymColors gc, double sets) => heatColor(gc, widget.primary, sets <= 0 ? 0 : (sets / 10).clamp(0.05, 1.0));

  List<_Row> _own(BuildContext context) {
    final gc = context.gc;
    final sets = widget.sets;
    if (sets != null) {
      return [
        for (final part in {for (final a in areasInScope(widget.primary)) a.part})
          _Row(
            name: partTitle(part),
            real: t.partReal(part.name),
            status: _setsText(sets[part] ?? 0),
            line: t.areaSetsLine(partTitle(part), _setsText(sets[part] ?? 0)),
            color: _tone(gc, sets[part] ?? 0),
            areas: areasOfPart(part).toSet(),
          ),
      ];
    }
    return [for (final a in areasInScope(widget.primary)) _area(context, a)];
  }

  _Row _area(BuildContext context, BodyArea a) {
    final share = _work[a] ?? 0;
    final name = areaTitle(a);
    return _Row(
      name: name,
      real: areaReal(a),
      status: share >= kMainShare ? t.areaMost : share > 0 ? t.areaHelps : t.areaNone,
      line: share >= kMainShare ? t.areaMostLine(name) : share > 0 ? t.areaHelpsLine(name) : t.areaNoneLine(name),
      color: share >= kMainShare ? mainWorkColor(context) : share > 0 ? helperColor(context) : idleMuscle(context.gc),
      areas: {a},
    );
  }

  List<_Row> _others(BuildContext context) {
    if (widget.sets != null) return const [];
    final scope = scopeOf(widget.primary);
    final known = {for (final a in _work.keys) a.muscle};
    final main = [for (final a in BodyArea.values) if (!scope.contains(a.muscle) && (_work[a] ?? 0) >= kMainShare) a];
    final help = [for (final a in BodyArea.values) if (!scope.contains(a.muscle) && _work.containsKey(a) && !main.contains(a)) a];
    return [
      for (final a in [...main, ...help]) _area(context, a),
      for (final m in widget.helpers)
        if (!known.contains(m) && !scope.contains(m))
          _muscle(context, m),
    ];
  }

  bool _shown(BodyArea area, bool back) =>
      currentBody.areaPaths(area).any((d) => (svgPath(d).getBounds().center.dx > bodySplitX) == back);

  Rect? _region(Rect view) {
    Rect? all;
    for (final a in areasInScope(widget.primary)) {
      for (final d in currentBody.areaPaths(a)) {
        final b = svgPath(d).getBounds();
        if (view.contains(b.center)) all = all?.expandToInclude(b) ?? b;
      }
    }
    return all?.inflate(36).intersect(view);
  }

  _Row _muscle(BuildContext context, String muscle) {
    final areas = areasOfMuscle(muscle);
    final one = areas.length == 1;
    final name = one ? areaTitle(areas.first) : muscleLabel(muscle);
    return _Row(
      name: name,
      real: one ? areaReal(areas.first) : '',
      status: t.areaHelps,
      line: t.areaHelpsLine(name),
      color: helperColor(context),
      areas: areas.toSet(),
    );
  }

  void _pick(Set<BodyArea> areas, {bool fromPicture = false}) {
    HapticFeedback.selectionClick();
    setState(() {
      _focus = setEquals(_focus, areas) ? const {} : areas;
      if (!fromPicture && _focus.isNotEmpty) {
        final to = _focus.every((a) => _shown(a, _back)) ? _back : _focus.first.back;
        _near = _near && _focus.any((a) => scopeOf(widget.primary).contains(a.muscle));
        _back = to;
      }
    });
    if (!fromPicture || _focus.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final row = _focus.isEmpty ? null : _keys[_focus.first]?.currentContext;
      if (row == null || !row.mounted) return;
      final still = MediaQuery.of(row).disableAnimations;
      Scrollable.ensureVisible(row, alignment: 0.3, duration: Duration(milliseconds: still ? 0 : 240), curve: Curves.easeOutCubic);
    });
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _page(context));

  Widget _page(BuildContext context) {
    final gc = context.gc;
    final own = _own(context), others = _others(context), rows = [...own, ...others];
    final sets = widget.sets;
    final deep = [
      for (final id in underneath(widget.targets)) DetailedTarget.byId[id]?.label,
    ].nonNulls.toList();
    final chosen = rows.where((r) => _focus.isNotEmpty && r.areas.containsAll(_focus)).firstOrNull;

    void tapped(BodyArea area) {
      final row = rows.where((r) => r.areas.contains(area)).firstOrNull;
      _pick(row?.areas ?? {area}, fromPicture: true);
    }

    final loose = _focus.isEmpty || chosen != null ? null : _focus.first;
    final line = chosen?.line ?? (loose == null ? t.areaHint : sets == null ? t.areaNoneLine(areaTitle(loose)) : areaTitle(loose));

    return Scaffold(
      backgroundColor: gc.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Expanded(
                child: Text(
                    sets == null ? t.areaTitle(scopeLabel(widget.primary), own.length) : scopeLabel(widget.primary),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.f(22, weight: FontWeight.w800, color: gc.text, height: 1.15)),
              ),
              const SizedBox(width: 12),
              RoundAction(
                label: MaterialLocalizations.of(context).closeButtonLabel,
                size: 44,
                onTap: () => Navigator.of(context).pop(),
                child: Icon(PhosphorIconsBold.x, size: 17, color: gc.text),
              ),
            ]),
            const SizedBox(height: 10),
            SegToggle([
              for (final back in [false, true])
                SegOption(back ? t.zoomBack : t.zoomFront, _back == back, () => setState(() {
                      _back = back;
                      _near = true;
                    })),
            ], fontSize: 14, vPad: 11),
            if (fit.lacks('sex')) const _FigureChoice() else const SizedBox(height: 8),
            Expanded(
              flex: 11,
              child: ZoomPane(
                key: ValueKey((_back, _near, currentBody.id)),
                start: (box) {
                  final view = _back ? kBodyBack : kBodyFront;
                  final part = _near ? _region(view) : null;
                  if (part == null) return null;
                  final width = (box.height * view.width / view.height).clamp(0.0, box.width);
                  final scale = width / view.width;
                  final corner = Offset((box.width - width) / 2, (box.height - view.height * scale) / 2);
                  return ((part.topLeft - view.topLeft) * scale + corner) & (part.size * scale);
                },
                build: (context, box) {
                  final view = _back ? kBodyBack : kBodyFront;
                  final width = (box.height * view.width / view.height).clamp(0.0, box.width);
                  final scale = width / view.width;
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    excludeFromSemantics: true,
                    onTapUp: (d) {
                      final area = areaAt(d.localPosition / scale + view.topLeft, view: view);
                      if (area != null) tapped(area);
                    },
                    child: CustomPaint(
                      size: Size(width, width * view.height / view.width),
                      painter: BodyPainter(
                        gc: gc,
                        token: 'explore $_back ${widget.primary} ${fit.heatTone}',
                        crop: view,
                        color: sets == null
                            ? targetColors(context, widget.primary, widget.helpers, _work)
                            : (_) => idleMuscle(gc),
                        areas: sets == null
                            ? targetAreas(context, _work)
                            : {for (final r in own) for (final a in r.areas) a: r.color},
                        focus: _focus,
                      ),
                      foregroundPainter: _AreaNodes(
                        art: currentBody,
                        view: view,
                        labels: {
                          for (final r in rows)
                            for (final a in r.areas) a: r.line,
                        },
                        chosen: _focus,
                        onTap: tapped,
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 6),
            Semantics(
              liveRegion: true,
              child: Text(line,
                  textAlign: TextAlign.center,
                  style: _focus.isEmpty
                      ? AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary)
                      : AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text)),
            ),
            const SizedBox(height: 6),
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  if (sets != null)
                    _kicker(gc, switch (widget.week) { null => t.partWeek, true => t.partThisWeek, false => t.partLast30 }),
                  for (final r in own) _tile(gc, r),
                  if (others.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _kicker(gc, t.targetHelpers),
                    for (final r in others) _tile(gc, r),
                  ],
                  if (deep.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _note(gc, t.areaUnder(deep.join(', '))),
                  ],
                  const SizedBox(height: 10),
                  _note(gc, t.areaBorders),
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _kicker(GymColors gc, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(text.toUpperCase(), style: kickerStyle(gc)),
      );

  Widget _note(GymColors gc, String text) =>
      Text(text, style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35));

  Widget _tile(GymColors gc, _Row r) {
    final on = _focus.isNotEmpty && setEquals(r.areas, _focus);
    final wide = MediaQuery.textScalerOf(context).scale(10) <= 12 && r.status.length < 18;
    final status = Text(r.status, style: AppTheme.f(12.5, weight: FontWeight.w600, color: gc.textSecondary));
    return Semantics(
      key: _keys[r.areas.first] ??= GlobalKey(),
      button: true,
      selected: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pick(r.areas),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: on ? gc.bgRaised2 : gc.bgRaised,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: on ? gc.text : Colors.transparent, width: 1.5),
          ),
          child: Row(children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(color: r.color, borderRadius: BorderRadius.circular(4)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r.name, style: AppTheme.f(14.5, weight: FontWeight.w700, color: gc.text, height: 1.25)),
                if (r.real.isNotEmpty)
                  Text(r.real, style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary, height: 1.3)),
                if (!wide) ...[const SizedBox(height: 2), status],
              ]),
            ),
            if (wide) ...[const SizedBox(width: 10), status],
          ]),
        ),
      ),
    );
  }
}

class _FigureChoice extends StatelessWidget {
  const _FigureChoice();

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    Widget option(String id, String label) {
      final on = fit.figure == id;
      return Semantics(
        button: true,
        selected: on,
        label: '${t.figureShow}: $label',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => fit.setBodyFigure(id),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 52),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(label,
                  style: AppTheme.f(12.5, weight: on ? FontWeight.w800 : FontWeight.w500, color: on ? gc.text : gc.textSecondary)
                      .copyWith(decoration: on ? TextDecoration.underline : null)),
            ),
          ),
        ),
      );
    }

    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      ExcludeSemantics(child: Text('${t.figureShow}:', style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary))),
      const SizedBox(width: 4),
      option('male', t.figureMan),
      const SizedBox(width: 8),
      option('female', t.figureWoman),
    ]);
  }
}

class _AreaNodes extends CustomPainter {
  _AreaNodes({required this.art, required this.view, required this.labels, required this.chosen, required this.onTap});

  final BodyArt art;
  final Rect view;
  final Map<BodyArea, String> labels;
  final Set<BodyArea> chosen;
  final ValueChanged<BodyArea> onTap;

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool shouldRepaint(_AreaNodes old) => false;

  @override
  SemanticsBuilderCallback get semanticsBuilder => (size) {
        final scale = size.width / view.width;
        final nodes = <({BodyArea area, Rect box})>[];
        for (final area in labels.keys) {
          Rect? box;
          for (final d in art.areaPaths(area)) {
            final b = svgPath(d).getBounds();
            if (!view.contains(b.center)) continue;
            if (box == null || b.width * b.height > box.width * box.height) box = b;
          }
          if (box != null) nodes.add((area: area, box: box));
        }
        nodes.sort((a, b) => a.box.top.compareTo(b.box.top));
        return [
          for (final (:area, :box) in nodes)
            CustomPainterSemantics(
              key: ValueKey(area),
              rect: Rect.fromLTRB((box.left - view.left) * scale, (box.top - view.top) * scale, (box.right - view.left) * scale,
                  (box.bottom - view.top) * scale),
              properties: SemanticsProperties(
                label: labels[area],
                button: true,
                selected: chosen.contains(area),
                textDirection: TextDirection.ltr,
                onTap: () => onTap(area),
              ),
            ),
        ];
      };

  @override
  bool shouldRebuildSemantics(_AreaNodes old) =>
      old.art != art || old.view != view || !setEquals(old.chosen, chosen) || !mapEquals(old.labels, labels);
}

class SeePartsRow extends StatelessWidget {
  const SeePartsRow(this.muscle, {super.key, this.week});

  final String muscle;
  final bool? week;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => openMuscleSets(context, muscle: muscle, week: week),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(children: [
            Icon(PhosphorIconsRegular.person, size: 17, color: gc.accent),
            const SizedBox(width: 8),
            Expanded(child: Text(t.areaOpen, style: AppTheme.f(13.5, weight: FontWeight.w700, color: gc.accent))),
            Icon(PhosphorIconsRegular.caretRight, size: 14, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }
}
