import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show SynchronousFuture, ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/exercise_catalog.dart' show kSportIcons;
import '../models/yoga.dart' show kHeldPoses;
import '../theme/app_colors.dart';
import 'line_art.dart';
import 'muscle_target_card.dart' show helperColor, mainWorkColor;
import 'shimmer.dart';

IconData? sportIcon(String id) => switch (kSportIcons[id]) {
      'soccerBall' => PhosphorIconsRegular.soccerBall,
      'basketball' => PhosphorIconsRegular.basketball,
      'volleyball' => PhosphorIconsRegular.volleyball,
      'tennisBall' => PhosphorIconsRegular.tennisBall,
      'racquet' => PhosphorIconsRegular.racquet,
      'pingPong' => PhosphorIconsRegular.pingPong,
      'personSimpleThrow' => PhosphorIconsRegular.personSimpleThrow,
      'football' => PhosphorIconsRegular.football,
      'boxingGlove' => PhosphorIconsRegular.boxingGlove,
      'handFist' => PhosphorIconsRegular.handFist,
      'mountains' => PhosphorIconsRegular.mountains,
      'personSimpleSki' => PhosphorIconsRegular.personSimpleSki,
      'waves' => PhosphorIconsRegular.waves,
      'musicNotes' => PhosphorIconsRegular.musicNotes,
      'golf' => PhosphorIconsRegular.golf,
      'personSimpleTaiChi' => PhosphorIconsRegular.personSimpleTaiChi,
      'sun' => PhosphorIconsRegular.sun,
      'cricket' => PhosphorIconsRegular.cricket,
      'usersThree' => PhosphorIconsRegular.usersThree,
      'musicNotesPlus' => PhosphorIconsRegular.musicNotesPlus,
      'personArmsSpread' => PhosphorIconsRegular.personArmsSpread,
      _ => null,
    };

class ExerciseArtData {
  const ExerciseArtData(this.lines);
  final LineArt lines;

  Rect get bounds => lines.bounds;

  void paintStill(Canvas canvas, Size size, Color color) =>
      _ArtPainter(this, color, color.withValues(alpha: 0.42), color.withValues(alpha: 0.2), null).paint(canvas, size);
}

String artFor(String slug, String figure) => kLineArt.contains(slug) ? '$slug@${figure == 'female' ? 'f' : 'm'}' : slug;

const _cacheLimit = 32;
final _cache = <String, ExerciseArtData>{};
final _pending = <String, Future<ExerciseArtData>>{};

Future<ExerciseArtData> loadExerciseArt(String slug) {
  final hit = _cache.remove(slug);
  if (hit != null) {
    _cache[slug] = hit;
    return SynchronousFuture(hit);
  }
  return _pending.putIfAbsent(slug, () async {
    try {
      if (!slug.contains('@')) throw StateError('no drawing');
      final data = ExerciseArtData(LineArt.parse(await rootBundle.load('assets/lines/${slug.replaceFirst('@', '.')}.bin'))
        ..held = kHeldPoses.contains(slug.split('@').first));
      _cache[slug] = data;
      if (_cache.length > _cacheLimit) _cache.remove(_cache.keys.first);
      return data;
    } finally {
      _pending.remove(slug);
    }
  });
}

const _stillLimit = 160;
final _stills = <(ExerciseArtData, int, int, Color, Color, Color, double), ui.Image>{};

ui.Image _still(ExerciseArtData art, Size size, double dpr, Color color, Color work, Color help, double strength) {
  final w = (size.width * dpr).round();
  final h = (size.height * dpr).round();
  final key = (art, w, h, color, work, help, strength);
  final hit = _stills.remove(key);
  if (hit != null) return _stills[key] = hit;
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(dpr);
  _ArtPainter(art, color, work, help, null, strength: strength).paint(canvas, size);
  final picture = recorder.endRecording();
  final image = picture.toImageSync(w, h);
  picture.dispose();
  _stills[key] = image;
  if (_stills.length > _stillLimit) _stills.remove(_stills.keys.first)?.dispose();
  return image;
}

class ExerciseArt extends StatefulWidget {
  const ExerciseArt({
    super.key,
    required this.slug,
    this.height = 210,
    this.radius = 14,
    this.live = false,
    this.bordered = true,
    this.loops,
    this.icon,
    this.ink,
    this.drive,
  });

  final ValueListenable<double>? drive;

  final Color? ink;
  final String slug;
  final IconData? icon;
  final double height;
  final double radius;
  final bool live;
  final bool bordered;
  final int? loops;

  @override
  State<ExerciseArt> createState() => _ExerciseArtState();
}

class _ExerciseArtState extends State<ExerciseArt> with SingleTickerProviderStateMixin {
  static const _cycle = Duration(milliseconds: 2560);

  AnimationController? _c;
  ExerciseArtData? _art;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  @override
  void didUpdateWidget(ExerciseArt old) {
    super.didUpdateWidget(old);
    if (old.slug != widget.slug || old.loops != widget.loops) {
      _c?.reset();
      _sync();
    }
    if (old.slug != widget.slug) {
      _art = null;
      _failed = false;
      _fetch();
    }
    if (old.live != widget.live) {
      if (widget.live && _art == null) {
        _fetch();
      } else {
        _sync();
      }
    }
  }

  Future<void> _fetch() async {
    if (widget.slug.isEmpty) return;
    final slug = widget.slug;
    try {
      final data = await loadExerciseArt(slug);
      if (!mounted || slug != widget.slug) return;
      setState(() {
        _art = data;
        _sync();
      });
    } catch (_) {
      if (mounted && slug == widget.slug) setState(() => _failed = true);
    }
  }

  void _sync() {
    if (widget.live && _art != null) {
      final c = _c ??= AnimationController(vsync: this);
      c.duration = _cycle;
      if (!c.isAnimating && (widget.loops == null || c.value == 0)) c.repeat(count: widget.loops);
    } else {
      _c?.stop();
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final art = _art;
    Widget child;
    if (widget.slug.isEmpty || _failed) {
      child = _fallback(gc, widget.height);
    } else if (art == null) {
      child = Shimmer(radius: widget.radius);
    } else if (widget.drive ?? (widget.live ? _c : null) case final c?) {
      child = RepaintBoundary(
        child: CustomPaint(
          painter: _ArtPainter(art, widget.ink ?? gc.text, _work(context), _help(context), c, strength: _strength),
          size: Size.infinite,
        ),
      );
    } else {
      child = LayoutBuilder(builder: (context, box) {
        final size = box.biggest;
        if (!size.isFinite || size.isEmpty) return const SizedBox.shrink();
        return RawImage(
          image: _still(art, size, MediaQuery.devicePixelRatioOf(context), widget.ink ?? gc.text, _work(context), _help(context), _strength).clone(),
          width: size.width,
          height: size.height,
        );
      });
    }

    if (widget.ink != null) return SizedBox(height: widget.height, child: art == null && !_failed && widget.slug.isNotEmpty ? null : child);
    return Container(
      height: widget.height,
      decoration: BoxDecoration(
        color: gc.bgRaised2,
        borderRadius: BorderRadius.circular(widget.radius),
        border: widget.bordered ? Border.all(color: gc.border) : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Color _work(BuildContext context) => widget.ink == null ? mainWorkColor(context) : kBib;

  double get _strength => widget.ink == null ? 1 : 1.2;

  Color _help(BuildContext context) => widget.ink == null ? helperColor(context) : const Color(0xFF86ABFF);

  Widget _fallback(GymColors gc, double height) => Center(
        child: Icon(widget.icon ?? PhosphorIconsRegular.barbell,
            size: height * (widget.icon == null ? 0.32 : 0.4),
            color: widget.ink ?? (widget.icon == null ? gc.textTertiary : gc.textSecondary)),
      );
}

class _ArtPainter extends CustomPainter {
  _ArtPainter(this.art, this.color, this.work, this.help, this.anim, {this.strength = 1}) : super(repaint: anim);

  final ExerciseArtData art;
  final Color color;
  final Color work;
  final Color help;
  final double strength;
  final ValueListenable<double>? anim;

  @override
  void paint(Canvas canvas, Size size) {
    art.lines.paint(canvas, size, ink: color, work: work, help: help, t: anim?.value, strength: strength);
  }

  @override
  bool shouldRepaint(_ArtPainter old) =>
      old.art != art || old.color != color || old.work != work || old.help != help || old.strength != strength || old.anim != anim;
}
