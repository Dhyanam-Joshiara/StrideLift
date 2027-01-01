import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/breathing.dart';
import '../models/recovery.dart' show clockOf;
import '../services/breath_sound.dart';
import '../services/screen_awake.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/glass.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/ui_kit.dart';
import 'recovery_player.dart' show FeelPicker;
import 'yoga_screen.dart' show goYoga;

String breathName(String id) => switch (id) {
      'focus' => t.brFocus,
      'between' => t.brBetween,
      'after' => t.brAfter,
      'sigh' => t.brSigh,
      'box' => t.breathBox,
      'relax' => t.breathRelax,
      'watch' => t.brWatch,
      'nostril' => t.brNostril,
      'bee' => t.brBee,
      'ocean' => t.brOcean,
      'retention' => t.brRetention,
      'drum' => t.brDrum,
      _ => t.breathEven,
    };

String breathWhy(String id) => switch (id) {
      'focus' => t.brFocusWhy,
      'between' => t.brBetweenWhy,
      'after' => t.brAfterWhy,
      'sigh' => t.brSighWhy,
      'box' => t.brBoxWhy,
      'relax' => t.brRelaxWhy,
      'watch' => t.brWatchWhy,
      'nostril' => t.brNostrilWhy,
      'bee' => t.brBeeWhy,
      'ocean' => t.brOceanWhy,
      'retention' => t.brRetentionWhy,
      'drum' => t.brDrumWhy,
      _ => t.brEvenWhy,
    };

String breathHow(String id) => switch (id) {
      'focus' => t.brFocusHow,
      'between' => t.brBetweenHow,
      'after' => t.brAfterHow,
      'sigh' => t.brSighHow,
      'box' => t.brBoxHow,
      'relax' => t.brRelaxHow,
      'watch' => t.brWatchHow,
      'nostril' => t.brNostrilHow,
      'bee' => t.brBeeHow,
      'ocean' => t.brOceanHow,
      'retention' => t.brRetentionHow(kRoundBreaths, kRounds),
      'drum' => t.brDrumHow,
      _ => t.brEvenHow,
    };

String breathMoveText(BreathMove m) => switch (m) {
      BreathMove.inhale => t.breathIn,
      BreathMove.sip => t.brSip,
      BreathMove.hold => t.breathHold,
      BreathMove.exhale => t.breathOut,
      BreathMove.rest => t.breathRest,
      BreathMove.inLeft => t.brInLeft,
      BreathMove.outRight => t.brOutRight,
      BreathMove.inRight => t.brInRight,
      BreathMove.outLeft => t.brOutLeft,
      BreathMove.hum => t.brHum,
    };

String breathCueText(BreathCue c) => switch (c) {
      BreathCue.push => t.brCuePush,
      BreathCue.pull => t.brCuePull,
      BreathCue.lift => t.brCueLift,
      BreathCue.squat => t.brCueSquat,
      BreathCue.hinge => t.brCueHinge,
      BreathCue.curlUp => t.brCueCurl,
      BreathCue.rollOut => t.brCueRoll,
      BreathCue.swing => t.brCueSwing,
      BreathCue.hold => t.brCueHold,
      BreathCue.cardio => t.brCueCardio,
      BreathCue.stretch => t.brCueStretch,
      BreathCue.steady => t.brCueSteady,
    };

IconData _icon(String id) => switch (id) {
      'focus' => PhosphorIconsRegular.crosshair,
      'between' => PhosphorIconsRegular.timer,
      'after' => PhosphorIconsRegular.snowflake,
      'sigh' => PhosphorIconsRegular.wind,
      'even' => PhosphorIconsRegular.waveSine,
      'box' => PhosphorIconsRegular.square,
      'relax' => PhosphorIconsRegular.moon,
      'watch' => PhosphorIconsRegular.eye,
      'nostril' => PhosphorIconsRegular.arrowsLeftRight,
      'bee' => PhosphorIconsRegular.speakerSimpleLow,
      'ocean' => PhosphorIconsRegular.waves,
      'retention' => PhosphorIconsRegular.pauseCircle,
      _ => PhosphorIconsRegular.circlesThree,
    };

Color _ground(Breath b) => switch (b.group) {
      BreathGroup.training => const Color(0xFF7D2A15),
      BreathGroup.calm => const Color(0xFF14357F),
      BreathGroup.mind => const Color(0xFF35205C),
    };

void goBreathing() => fit.pushRoute('breathing');

class BreathCueLine extends StatelessWidget {
  const BreathCueLine(this.cue, {super.key});

  final BreathCue cue;

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(color: gc.bgRaised2, borderRadius: BorderRadius.circular(16)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(PhosphorIconsRegular.wind, size: 20, color: gc.accent),
        const SizedBox(width: 12),
        Expanded(
          child: Text(breathCueText(cue), style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text, height: 1.4)),
        ),
      ]),
    );
  }
}

class BreathingScreen extends StatelessWidget {
  const BreathingScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final strong = fit.strongBreathing;
    Widget head(String title, String sub) => Padding(
          padding: const EdgeInsets.fromLTRB(4, 24, 4, 10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Semantics(header: true, child: Text(title, style: AppTheme.f(18, weight: FontWeight.w800, color: gc.text))),
            const SizedBox(height: 2),
            Text(sub, style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
          ]),
        );
    Widget group(BreathGroup g) => OptionGroup([
          for (final b in kBreaths)
            if (b.group == g && (strong || !b.strong))
              OptionItem(breathName(b.id),
                  icon: _icon(b.id), detail: breathWhy(b.id), onTap: () => showBreathSheet(context, id: b.id)),
        ]);
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'breathing',
        child: ListView(
          key: const PageStorageKey('breathing'),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: riseAll([
            ScreenHeader(title: t.brTitle, onBack: fit.popRoute, titleSize: 22),
            head(t.brTraining, t.brTrainingSub),
            OptionGroup([
              OptionItem(t.brLearn, icon: PhosphorIconsRegular.barbell, detail: t.brLearnSub, onTap: () => showBreathGuide(context)),
            ]),
            const SizedBox(height: 10),
            group(BreathGroup.training),
            head(t.brCalm, t.brCalmSub),
            group(BreathGroup.calm),
            head(t.brMind, t.brMindSub),
            group(BreathGroup.mind),
            const SizedBox(height: 10),
            OptionGroup([
              OptionItem(t.ygTitle, icon: PhosphorIconsRegular.flowerLotus, detail: t.ygSub, onTap: goYoga),
            ]),
            if (!strong && !fit.knownUnderAge) ...[
              const SizedBox(height: 10),
              Text(t.brHidden, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
            ],
            const SizedBox(height: 18),
            Text(t.brFoot, style: AppTheme.f(13, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
          ]),
        ),
      ),
    );
  }
}

Future<void> showBreathGuide(BuildContext context) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheet) {
        final gc = sheet.gc;
        return AppSheet(children: [
          SheetTitle(t.brLearn),
          const SizedBox(height: 16),
          for (final (title, body) in [
            (t.brLearn1, t.brLearn1Body),
            (t.brLearn2, t.brLearn2Body),
            (t.brLearn3, t.brLearn3Body),
            (t.brLearn4, t.brLearn4Body),
            (t.brLearn5, t.brLearn5Body),
          ]) ...[
            Text(title, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text, height: 1.3)),
            const SizedBox(height: 3),
            Text(body, style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
            const SizedBox(height: 16),
          ],
          PrimaryButton(label: t.tipsGotIt, onTap: () => Navigator.of(sheet).pop()),
        ]);
      },
    );

Future<void> showBreathSheet(BuildContext context, {String? id}) => id == null
    ? Future(goBreathing)
    : showAppSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => _Setup(breathById(id) ?? kBreaths.first),
      );

class _Setup extends StatefulWidget {
  const _Setup(this.breath);

  final Breath breath;

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  late int _minutes = widget.breath.usual;
  bool _sure = false;

  Breath get _b => widget.breath;

  void _go() {
    final host = Navigator.of(context, rootNavigator: true);
    Navigator.of(context).pop();
    unawaited(host.push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (_, _, _) => BreathPlayer(_b, minutes: _minutes),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final body = AppTheme.f(15, weight: FontWeight.w500, color: gc.text, height: 1.45);
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) => AppSheet(
        footer: Opacity(
          opacity: _b.strong && !_sure ? 0.4 : 1,
          child: PrimaryButton(label: t.breathStart, onTap: _b.strong && !_sure ? null : _go),
        ),
        children: [
          SheetTitle(breathName(_b.id), subtitle: breathWhy(_b.id)),
          const SizedBox(height: 16),
          for (final line in breathHow(_b.id).split('\n'))
            Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(line, style: body)),
          if (_b.lengths.length > 1) ...[
            const SizedBox(height: 8),
            SegToggle([
              for (final m in _b.lengths) SegOption(t.brMinutes(m), m == _minutes, () => setState(() => _minutes = m)),
            ]),
          ],
          const SizedBox(height: 14),
          OptionGroup([
            OptionItem(_b.drum ? t.brSoundDrum : t.brSound,
                icon: PhosphorIconsRegular.speakerHigh,
                detail: t.brSoundHint,
                trailing: Semantics(toggled: fit.breathSound, child: TinySwitch(on: fit.breathSound)),
                onTap: () => fit.setBreathSound(!fit.breathSound)),
          ]),
          if (_b.strong) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: gc.bgRaised2, borderRadius: BorderRadius.circular(16), border: Border.all(color: gc.warn.withValues(alpha: 0.6))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.brSafeTitle, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
                const SizedBox(height: 6),
                for (final line in t.brSafeBody.split('\n'))
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(line, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.text, height: 1.4)),
                  ),
              ]),
            ),
            const SizedBox(height: 10),
            OptionGroup([
              OptionItem(t.brSafeSure,
                  trailing: Semantics(toggled: _sure, child: TinySwitch(on: _sure)), onTap: () => setState(() => _sure = !_sure)),
            ]),
          ],
        ],
      ),
    );
  }
}

enum _Round { fast, hold, recover }

class BreathPlayer extends StatefulWidget {
  const BreathPlayer(this.breath, {super.key, required this.minutes});

  final Breath breath;
  final int minutes;

  @override
  State<BreathPlayer> createState() => _BreathPlayerState();
}

class _BreathPlayerState extends State<BreathPlayer> with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_tick);
  final _at = ValueNotifier(Duration.zero);
  final _face = ValueNotifier((title: '', sub: '', below: ''));
  final _sound = BreathSound();
  final _holds = <int>[];
  _Round _round = _Round.fast;
  Duration _from = Duration.zero;
  int _done = 0;
  BreathMove? _move;
  int _bell = 0;
  bool _settling = false;
  bool _finished = false;
  double _size = 0.5;
  String? _saved;
  int? _feel;

  Breath get _b => widget.breath;

  @override
  void initState() {
    super.initState();
    unawaited(ScreenAwake.keepOn(true));
    if (fit.breathSound) unawaited(_sound.ready(drum: _b.drum));
    unawaited(_ticker.start());
  }

  @override
  void dispose() {
    _ticker.dispose();
    _sound.dispose();
    _at.dispose();
    _face.dispose();
    unawaited(ScreenAwake.keepOn(fit.session != null && fit.keepScreenOn));
    super.dispose();
  }

  void _say(BreathMove m, {bool strong = false}) {
    strong ? HapticFeedback.mediumImpact() : HapticFeedback.selectionClick();
    if (fit.breathSound) unawaited(_sound.say(m));
  }

  void _tick(Duration d) {
    _b.rounds ? _tickRounds(d) : _tickPaced(d);
    if (!_finished) _at.value = d;
  }

  void _tickPaced(Duration d) {
    final now = breathAt(_b, d, widget.minutes);
    if (now.done) return _end(d);
    if (now.settling != _settling) {
      _sound.quietDrum();
      setState(() => _settling = now.settling);
    }
    final total = widget.minutes * 60 + (_b.strong ? kSettleSec : 0);
    final below = clockOf(total - d.inSeconds);
    if (_b.free && !now.settling) {
      _size = 0.72 + 0.03 * math.sin(d.inMilliseconds / 2600);
      final minute = d.inMinutes;
      if (minute != _bell) {
        _bell = minute;
        _say(BreathMove.inhale);
      }
      final lines = t.brWatchLines.split('\n');
      _face.value = (title: lines[(d.inSeconds ~/ 20) % lines.length], sub: '', below: below);
      return;
    }
    if (now.move != _move) {
      _move = now.move;
      _say(now.move);
    }
    final steps = _b.steps;
    final at = steps.indexWhere((s) => s.$1 == now.move);
    final sip = at >= 0 && at + 1 < steps.length && steps[at + 1].$1 == BreathMove.sip;
    _size = breathSize(now.move, now.part, sipNext: sip);
    _face.value = (title: breathMoveText(now.move), sub: '${now.left}', below: now.settling ? '${t.brSettle}  $below' : below);
  }

  void _turn(_Round r, Duration d) {
    _round = r;
    _from = d;
    _say(r == _Round.hold ? BreathMove.exhale : BreathMove.inhale, strong: true);
    setState(() {});
  }

  void _tickRounds(Duration d) {
    if (_done >= kRounds) {
      final rest = kSettleSec - (d - _from).inSeconds;
      if (rest <= 0) return _end(d);
      final now = breathAt(breathById('after')!, d - _from, 60);
      _size = breathSize(now.move, now.part);
      _face.value = (title: breathMoveText(now.move), sub: '${now.left}', below: '${t.brSettle}  ${clockOf(rest)}');
      return;
    }
    final into = d - _from;
    final round = t.recoveryRoundOf(_done + 1, kRounds);
    switch (_round) {
      case _Round.fast:
        final ms = into.inMilliseconds;
        if (ms >= kRoundBreaths * kRoundBreathMs) return _turn(_Round.hold, d);
        final p = (ms % kRoundBreathMs) / kRoundBreathMs;
        _size = p < 0.5 ? breathSize(BreathMove.inhale, p * 2) : breathSize(BreathMove.exhale, p * 2 - 1);
        _face.value = (title: t.breathFast, sub: '${ms ~/ kRoundBreathMs + 1} / $kRoundBreaths', below: round);
      case _Round.hold:
        _size = 0.5;
        _face.value = (title: t.breathHoldOut, sub: clockOf(into.inSeconds), below: round);
      case _Round.recover:
        final left = kRoundRecoverSec - into.inSeconds;
        _size = 1;
        _face.value = (title: t.breathRecover, sub: '$left', below: round);
        if (left <= 0) {
          _done++;
          if (_done >= kRounds) {
            _from = d;
            setState(() => _settling = true);
          } else {
            _turn(_Round.fast, d);
          }
        }
    }
  }

  void _letGo() {
    _holds.add((_at.value - _from).inSeconds);
    _turn(_Round.recover, _at.value);
  }

  void _end(Duration d) {
    if (_finished) return;
    _ticker.stop();
    _at.value = d;
    _sound.quietDrum();
    final sec = d.inSeconds;
    if (sec >= 30) {
      HapticFeedback.heavyImpact();
      _saved = fit.addRecovery(kind: 'breath', sec: sec, pattern: _b.id, holds: List.of(_holds)).id;
    }
    _finished = true;
    if (sec < 30) {
      Navigator.of(context).pop();
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final ground = _ground(_b);
    const soft = Color(0xD9FFFFFF);
    final still = MediaQuery.disableAnimationsOf(context);
    final holding = _b.rounds && !_settling && _round == _Round.hold;
    return PopScope(
      canPop: _finished,
      onPopInvokedWithResult: (gone, _) {
        if (!gone) _end(_at.value);
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Material(
          color: ground,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: _finished ? _after(context) : Column(children: [
                Text(breathName(_b.id), textAlign: TextAlign.center, style: AppTheme.f(18, weight: FontWeight.w700, color: Colors.white)),
                Expanded(
                  child: LayoutBuilder(builder: (context, box) {
                    final side = math.min(box.maxWidth, box.maxHeight).clamp(120.0, 420.0);
                    return Center(
                      child: SizedBox.square(
                        dimension: side,
                        child: Stack(alignment: Alignment.center, children: [
                          Positioned.fill(
                            child: ExcludeSemantics(
                              child: RepaintBoundary(
                                child: CustomPaint(
                                  painter: _BreathPainter(this, _at, still: still),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(side * 0.2),
                            child: ValueListenableBuilder(
                              valueListenable: _face,
                              builder: (context, face, _) => Semantics(
                                liveRegion: true,
                                label: face.title,
                                excludeSemantics: true,
                                child: Column(mainAxisSize: MainAxisSize.min, children: [
                                  Flexible(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(maxWidth: side * 0.62),
                                        child: Text(face.title,
                                            textAlign: TextAlign.center,
                                            style: AppTheme.f(_b.free ? 20 : 26, weight: FontWeight.w800, color: Colors.white, height: 1.2)),
                                      ),
                                    ),
                                  ),
                                  if (face.sub.isNotEmpty)
                                    Ltr(child: Text(face.sub, style: AppTheme.f(20, weight: FontWeight.w700, color: soft))),
                                ]),
                              ),
                            ),
                          ),
                        ]),
                      ),
                    );
                  }),
                ),
                ValueListenableBuilder(
                  valueListenable: _face,
                  builder: (context, face, _) =>
                      Text(face.below, textAlign: TextAlign.center, style: AppTheme.f(16, weight: FontWeight.w700, color: Colors.white)),
                ),
                const SizedBox(height: 6),
                Text(_settling ? t.brSettleHint : _b.strong ? t.brStrongHint : t.brPlainHint,
                    textAlign: TextAlign.center, style: AppTheme.f(14, weight: FontWeight.w500, color: soft, height: 1.4)),
                const SizedBox(height: 18),
                if (holding) ...[
                  GoButton(label: t.breathRelease, onTap: _letGo),
                  const SizedBox(height: 10),
                ],
                _plain(t.brStop, () => _end(_at.value)),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  Widget _plain(String label, VoidCallback onTap) => Semantics(
        button: true,
        child: Pressable(
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 54),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0x33FFFFFF), borderRadius: BorderRadius.circular(100)),
            child: Text(label, style: AppTheme.f(17, weight: FontWeight.w700, color: Colors.white)),
          ),
        ),
      );

  Widget _after(BuildContext context) => Center(
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Icon(PhosphorIconsRegular.checkCircle, size: 56, color: Colors.white),
            const SizedBox(height: 14),
            Text(t.brDone, textAlign: TextAlign.center, style: AppTheme.f(28, weight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            Text(
                [
                  clockOf(_at.value.inSeconds),
                  if (_holds.isNotEmpty) t.recoveryBestHold(clockOf(_holds.fold(0, math.max))),
                ].join(' · '),
                textAlign: TextAlign.center,
                style: AppTheme.f(16, weight: FontWeight.w600, color: const Color(0xD9FFFFFF))),
            if (_b.strong) ...[
              const SizedBox(height: 10),
              Text(t.brAfterStrong,
                  textAlign: TextAlign.center,
                  style: AppTheme.f(14.5, weight: FontWeight.w500, color: const Color(0xD9FFFFFF), height: 1.4)),
            ],
            const SizedBox(height: 24),
            SoftCard(
              radius: 20,
              borderColor: Colors.transparent,
              padding: const EdgeInsets.all(16),
              child: FeelPicker(
                value: _feel,
                onChanged: (v) {
                  setState(() => _feel = v);
                  if (_saved case final id?) fit.setRecoveryFeel(id, v);
                },
              ),
            ),
            const SizedBox(height: 20),
            GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(context).pop()),
          ]),
        ),
      );
}

class _BreathPainter extends CustomPainter {
  _BreathPainter(this.state, ValueNotifier<Duration> at, {required this.still}) : super(repaint: at);

  final _BreathPlayerState state;
  final bool still;

  static final _ring = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2
    ..color = const Color(0x40FFFFFF);
  static final _line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeWidth = 6
    ..color = kBib;
  static final _fill = Paint();

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 8;
    final b = state._b;
    final s = still ? 0.8 : state._size;
    canvas.drawCircle(c, r, _ring);
    for (final (k, a) in const [(1.0, 0x1F), (0.86, 0x29), (0.72, 0x3D)]) {
      canvas.drawCircle(c, (r - 10) * s * k, _fill..color = Color.fromARGB(a, 255, 255, 255));
    }
    if (!b.rounds) {
      final total = state.widget.minutes * 60000 + (b.strong ? kSettleSec * 1000 : 0);
      final done = (state._at.value.inMilliseconds / total).clamp(0.0, 1.0);
      canvas.drawArc(Rect.fromCircle(center: c, radius: r), -math.pi / 2, 2 * math.pi * done, false, _line);
    }
    final side = switch (state._move) {
      BreathMove.inLeft || BreathMove.outLeft => -1,
      BreathMove.inRight || BreathMove.outRight => 1,
      _ => 0,
    };
    if (b.id == 'nostril' && !state._settling) {
      for (final x in const [-1, 1]) {
        canvas.drawCircle(c + Offset(x * r * 0.16, r * 0.62), 7, _fill..color = x == side ? kBib : const Color(0x4DFFFFFF));
      }
    }
  }

  @override
  bool shouldRepaint(_BreathPainter old) => old.still != still;
}
