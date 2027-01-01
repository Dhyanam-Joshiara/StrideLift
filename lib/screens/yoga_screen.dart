import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../l10n/l10n.dart';
import '../models/breathing.dart' show BreathMove;
import '../models/recovery.dart' show clockOf;
import '../models/yoga.dart';
import '../services/breath_sound.dart';
import '../services/screen_awake.dart';
import '../services/voice_coach.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/entrance.dart';
import '../widgets/exercise_art.dart';
import '../widgets/exercise_preview.dart';
import '../widgets/glass.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/ui_kit.dart';

const _ground = Color(0xFF12493B);
const _soft = Color(0xD9FFFFFF);

void goYoga() => fit.pushRoute('yoga');

String yogaName(String id) => switch (id) {
      'sun' => t.ygSun,
      'morning' => t.ygMorning,
      'strong' => t.ygStrong,
      'lifting' => t.ygLifting,
      'run' => t.ygRun,
      'balance' => t.ygBalance,
      _ => t.ygSleep,
    };

String yogaWhy(String id) => switch (id) {
      'sun' => t.ygSunWhy,
      'morning' => t.ygMorningWhy,
      'strong' => t.ygStrongWhy,
      'lifting' => t.ygLiftingWhy,
      'run' => t.ygRunWhy,
      'balance' => t.ygBalanceWhy,
      _ => t.ygSleepWhy,
    };

IconData _icon(String id) => switch (id) {
      'sun' => PhosphorIconsRegular.sun,
      'morning' => PhosphorIconsRegular.sunHorizon,
      'strong' => PhosphorIconsRegular.lightning,
      'lifting' => PhosphorIconsRegular.barbell,
      'run' => PhosphorIconsRegular.personSimpleRun,
      'balance' => PhosphorIconsRegular.scales,
      _ => PhosphorIconsRegular.moon,
    };

String poseName(String pose, {bool spoken = false}) {
  final texts = spoken ? vt : t;
  if (pose == 'high-plank') return texts.ygPlank;
  final ex = fit.exerciseById(kYogaPoses[pose] ?? pose);
  return ex == null ? pose : texts.catalogName(ex.id, ex.name);
}

String poseCue(YogaStep s) => switch (s.cue ?? s.pose) {
      'prayer-pose' => t.ygCuePrayer,
      'raised-arms-pose' => t.ygCueRaised,
      'standing-forward-fold' => t.ygCueFold,
      'low-lunge-pose' => t.ygCueLunge,
      'rightBack' => t.ygCueRightBack,
      'leftBack' => t.ygCueLeftBack,
      'rightFront' => t.ygCueRightFront,
      'leftFront' => t.ygCueLeftFront,
      'high-plank' => t.ygCuePlank,
      'eight-limb-pose' => t.ygCueEight,
      'cobra-pose' => t.ygCueCobra,
      'downward-dog' => t.ygCueDog,
      'warrior-two' => t.ygCueWarrior,
      'triangle-pose' => t.ygCueTriangle,
      'tree-pose' => t.ygCueTree,
      'chair-pose' => t.ygCueChair,
      'corpse-pose' => t.ygCueCorpse,
      'cat-cow-stretch' => t.ygCueCat,
      'childs-pose' => t.ygCueChild,
      'butterfly-stretch' => t.ygCueButterfly,
      'seated-forward-fold-stretch' => t.ygCueSeated,
      _ => t.ygCueBridge,
    };

String _breathText(YogaBreath b) => switch (b) {
      YogaBreath.inhale => t.breathIn,
      YogaBreath.exhale => t.breathOut,
      _ => t.breathHold,
    };

String? _side(YogaStep s) => switch (s.side) { 1 => t.mobSideOne, 2 => t.mobSideTwo, _ => null };

int _minutes(int sec) => math.max(1, (sec / 60).round());

class _PoseArt extends StatelessWidget {
  const _PoseArt(this.pose, {this.height = 46, this.flip = false, this.drive});

  final String pose;
  final double height;
  final bool flip;
  final ValueListenable<double>? drive;

  @override
  Widget build(BuildContext context) {
    final ex = fit.exerciseById(kYogaPoses[pose] ?? pose);
    final art = ExerciseArt(
      slug: artFor(ex?.art ?? '', fit.figure),
      height: height,
      radius: 12,
      bordered: false,
      drive: drive ?? AlwaysStoppedAnimation(yogaMoment(pose, kYogaEnterMs)),
      ink: drive == null ? null : Colors.white,
    );
    return ExcludeSemantics(child: flip ? Transform.flip(flipX: true, child: art) : art);
  }
}

class YogaScreen extends StatelessWidget {
  const YogaScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(listenable: fit, builder: (context, _) => _view(context));

  Widget _view(BuildContext context) {
    final gc = context.gc;
    final note = AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45);
    return SafeArea(
      bottom: false,
      child: RiseScope(
        id: 'yoga',
        child: ListView(
          key: const PageStorageKey('yoga'),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
          children: riseAll([
            ScreenHeader(title: t.ygTitle, onBack: fit.popRoute, titleSize: 22),
            const SizedBox(height: 14),
            Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(t.ygSub, style: note)),
            const SizedBox(height: 14),
            OptionGroup([
              for (final f in fit.yogaFlows)
                OptionItem(yogaName(f.id),
                    icon: _icon(f.id),
                    detail: '${t.brMinutes(_minutes(f.secondsFor(f.usual)))} · ${yogaWhy(f.id)}',
                    onTap: () => showYogaSheet(context, f)),
            ]),
            if (fit.expecting) ...[
              const SizedBox(height: 14),
              Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: Text(t.ygExpecting, style: note)),
            ],
            const SizedBox(height: 20),
            SoftCard(
              radius: 20,
              borderColor: Colors.transparent,
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(t.ygCarefulTitle, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text)),
                for (final line in t.ygCareful.split('\n'))
                  Padding(padding: const EdgeInsets.only(top: 6), child: Text(line, style: note)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}

Future<void> showYogaSheet(BuildContext context, YogaFlow flow) => showAppSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _Setup(flow),
    );

class _Setup extends StatefulWidget {
  const _Setup(this.flow);

  final YogaFlow flow;

  @override
  State<_Setup> createState() => _SetupState();
}

class _SetupState extends State<_Setup> {
  late int _rounds = widget.flow.usual;

  YogaFlow get _f => widget.flow;

  void _go() {
    final host = Navigator.of(context, rootNavigator: true);
    Navigator.of(context).pop();
    unawaited(host.push(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (_, _, _) => YogaPlayer(_f, rounds: _rounds),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final note = AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4);
    return ListenableBuilder(
      listenable: fit,
      builder: (context, _) => AppSheet(
        footer: PrimaryButton(label: t.breathStart, onTap: _go),
        children: [
          SheetTitle(yogaName(_f.id), subtitle: '${t.brMinutes(_minutes(_f.secondsFor(_rounds)))} · ${yogaWhy(_f.id)}'),
          const SizedBox(height: 16),
          if (_f.rounds.length > 1) ...[
            SegToggle([
              for (final n in _f.rounds) SegOption(t.ygRounds(n), n == _rounds, () => setState(() => _rounds = n)),
            ]),
            const SizedBox(height: 8),
            Text(t.ygRoundHint, textAlign: TextAlign.center, style: note),
            const SizedBox(height: 14),
          ],
          OptionGroup([
            OptionItem(t.ygVoice,
                icon: PhosphorIconsRegular.userSound,
                detail: t.ygVoiceHint,
                trailing: Semantics(toggled: fit.yogaVoice, child: TinySwitch(on: fit.yogaVoice)),
                onTap: () => fit.setYogaVoice(!fit.yogaVoice)),
            OptionItem(t.brSound,
                icon: PhosphorIconsRegular.speakerHigh,
                trailing: Semantics(toggled: fit.breathSound, child: TinySwitch(on: fit.breathSound)),
                onTap: () => fit.setBreathSound(!fit.breathSound)),
          ]),
          const SizedBox(height: 20),
          Semantics(header: true, child: Text(t.ygPoses, style: AppTheme.f(16, weight: FontWeight.w800, color: gc.text))),
          const SizedBox(height: 2),
          Text(t.ygPosesHint, style: note),
          const SizedBox(height: 10),
          OptionGroup([
            for (final pose in _f.poses)
              OptionItem(poseName(pose),
                  leading: SizedBox(width: 52, child: _PoseArt(pose)),
                  onTap: () {
                    final ex = fit.exerciseById(kYogaPoses[pose] ?? pose);
                    if (ex != null) unawaited(showExercisePreview(context, ex));
                  }),
          ]),
        ],
      ),
    );
  }
}

class YogaPlayer extends StatefulWidget {
  const YogaPlayer(this.flow, {super.key, this.rounds = 1});

  final YogaFlow flow;
  final int rounds;

  @override
  State<YogaPlayer> createState() => _YogaPlayerState();
}

class _YogaPlayerState extends State<YogaPlayer> with SingleTickerProviderStateMixin {
  late final List<YogaStep> _steps = widget.flow.play(widget.rounds);
  late final int _total = _steps.fold(0, (n, s) => n + s.seconds);
  late final Ticker _ticker = createTicker(_tick);
  final _into = ValueNotifier(0);
  final _moment = ValueNotifier(0.0);
  final _sound = BreathSound();
  Duration _last = Duration.zero;
  int _at = 0;
  int _spentMs = 0;
  bool _paused = false;
  bool _finished = false;
  YogaBreath? _breath;
  bool _saved = false;

  YogaStep get _step => _steps[_at];

  int get _before => _steps.take(_at).fold(0, (n, s) => n + s.seconds);

  @override
  void initState() {
    super.initState();
    unawaited(ScreenAwake.keepOn(true));
    if (fit.breathSound) unawaited(_sound.ready());
    unawaited(_ticker.start());
    _enter();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _sound.dispose();
    _into.dispose();
    _moment.dispose();
    if (fit.yogaVoice && !_finished) unawaited(VoiceCoach.stop());
    unawaited(ScreenAwake.keepOn(fit.session != null && fit.keepScreenOn));
    super.dispose();
  }

  void _enter() {
    _breath = null;
    HapticFeedback.mediumImpact();
    if (!fit.yogaVoice) return;
    final said = poseName(_step.pose, spoken: true);
    final side = switch (_step.side) { 1 => vt.mobSideOne, 2 => vt.mobSideTwo, _ => null };
    unawaited(VoiceCoach.say([said, ?side].join(', '), voiceLocale));
  }

  void _tick(Duration d) {
    final ms = (d - _last).inMilliseconds.clamp(0, 250);
    _last = d;
    if (_paused || _finished) return;
    _spentMs += ms;
    final now = _into.value + ms;
    if (now >= _step.seconds * 1000) return _jump(1);
    _into.value = now;
    _moment.value = _momentAt(now);
    final breath = yogaBreathAt(_step, now);
    if (breath == _breath) return;
    final first = _breath == null;
    _breath = breath;
    if (!first) HapticFeedback.selectionClick();
    if (!fit.breathSound || breath == YogaBreath.hold) return;
    unawaited(_sound.say(breath == YogaBreath.inhale ? BreathMove.inhale : BreathMove.exhale));
  }

  double _momentAt(int ms) => yogaMoment(_step.pose, MediaQuery.disableAnimationsOf(context) ? kYogaEnterMs : ms);

  void _jump(int by) {
    if (_at + by >= _steps.length) return _end();
    setState(() => _at = math.max(0, _at + by));
    _into.value = 0;
    _moment.value = _momentAt(0);
    _enter();
  }

  void _end() {
    if (_finished) return;
    _ticker.stop();
    final sec = _spentMs ~/ 1000;
    _finished = true;
    if (fit.yogaVoice) unawaited(VoiceCoach.stop());
    _saved = fit.logYoga(widget.flow, name: yogaName(widget.flow.id), sec: sec) != null;
    if (!_saved) {
      Navigator.of(context).pop();
      return;
    }
    HapticFeedback.heavyImpact();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: _finished,
        onPopInvokedWithResult: (gone, _) {
          if (!gone) _end();
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Material(
            color: _ground,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                child: _finished ? _after() : MediaQuery.withClampedTextScaling(maxScaleFactor: 1.3, child: _play(context)),
              ),
            ),
          ),
        ),
      );

  Widget _play(BuildContext context) {
    final s = _step;
    final next = _at + 1 < _steps.length ? _steps[_at + 1] : null;
    final side = _side(s);
    return Column(children: [
      Row(children: [
        Expanded(
          child: Text(yogaName(widget.flow.id),
              maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(16, weight: FontWeight.w700, color: Colors.white)),
        ),
        Ltr(child: Text('${_at + 1} / ${_steps.length}', style: AppTheme.f(16, weight: FontWeight.w700, color: _soft))),
      ]),
      const SizedBox(height: 10),
      SizedBox(
        height: 6,
        width: double.infinity,
        child: ExcludeSemantics(child: CustomPaint(painter: _Bar(_into, _before, _total))),
      ),
      const SizedBox(height: 10),
      Expanded(
        child: LayoutBuilder(
          builder: (context, box) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            child: Center(
              key: ValueKey(_at),
              child: _PoseArt(s.pose,
                  height: math.max(0, math.min(box.maxHeight, 420)), drive: _moment, flip: s.side == 2 && kYogaFlips.contains(s.pose)),
            ),
          ),
        ),
      ),
      const SizedBox(height: 10),
      Semantics(
        container: true,
        liveRegion: true,
        label: [poseName(s.pose), ?side, poseCue(s)].join(', '),
        excludeSemantics: true,
        child: Column(children: [
          FitTitle(poseName(s.pose),
              lines: 2, least: 0.7, align: TextAlign.center, style: AppTheme.f(28, weight: FontWeight.w800, color: Colors.white, height: 1.15)),
          if (side != null) ...[
            const SizedBox(height: 4),
            Text(side, style: AppTheme.f(16, weight: FontWeight.w700, color: kBib)),
          ],
          const SizedBox(height: 4),
          Text(poseCue(s),
              textAlign: TextAlign.center, style: AppTheme.f(16, weight: FontWeight.w500, color: _soft, height: 1.35)),
        ]),
      ),
      const SizedBox(height: 12),
      ValueListenableBuilder(
        valueListenable: _into,
        builder: (context, ms, _) => Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Flexible(
            child: Text(_breathText(yogaBreathAt(s, ms)),
                maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(20, weight: FontWeight.w700, color: Colors.white)),
          ),
          const SizedBox(width: 14),
          Ltr(
            child: Text(clockOf(s.seconds - ms ~/ 1000),
                style: AppTheme.f(20, weight: FontWeight.w700, color: kBib).copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
          ),
        ]),
      ),
      const SizedBox(height: 14),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        _round(PhosphorIconsFill.skipBack, t.ygBack, () => _jump(-1)),
        const SizedBox(width: 20),
        _round(_paused ? PhosphorIconsFill.play : PhosphorIconsFill.pause, _paused ? t.ygGo : t.ygPause,
            () => setState(() => _paused = !_paused),
            big: true),
        const SizedBox(width: 20),
        _round(PhosphorIconsFill.skipForward, t.ygSkip, () => _jump(1)),
      ]),
      const SizedBox(height: 10),
      Text(next == null ? t.ygLast : t.ygNext(poseName(next.pose)),
          maxLines: 1, overflow: TextOverflow.ellipsis, style: AppTheme.f(14.5, weight: FontWeight.w600, color: _soft)),
      LinkButton(t.brStop, color: Colors.white, onTap: _end),
    ]);
  }

  Widget _round(IconData icon, String label, VoidCallback onTap, {bool big = false}) => Semantics(
        button: true,
        label: label,
        child: Pressable(
          onTap: onTap,
          child: Container(
            width: big ? 72 : 56,
            height: big ? 72 : 56,
            decoration: BoxDecoration(shape: BoxShape.circle, color: big ? kBib : const Color(0x33FFFFFF)),
            child: Icon(icon, size: big ? 30 : 22, color: big ? const Color(0xFF10151F) : Colors.white),
          ),
        ),
      );

  Widget _after() => Center(
        child: SingleChildScrollView(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Icon(PhosphorIconsRegular.checkCircle, size: 56, color: Colors.white),
            const SizedBox(height: 14),
            Text(t.brDone, textAlign: TextAlign.center, style: AppTheme.f(28, weight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            Text('${yogaName(widget.flow.id)} · ${clockOf(_spentMs ~/ 1000)}',
                textAlign: TextAlign.center, style: AppTheme.f(16, weight: FontWeight.w600, color: _soft)),
            const SizedBox(height: 4),
            Text(t.ygSaved, textAlign: TextAlign.center, style: AppTheme.f(15, weight: FontWeight.w500, color: _soft)),
            const SizedBox(height: 24),
            GoButton(label: sentenceCase(t.done), onTap: () => Navigator.of(context).pop()),
          ]),
        ),
      );
}

class _Bar extends CustomPainter {
  _Bar(this.into, this.before, this.total) : super(repaint: into);

  final ValueNotifier<int> into;
  final int before;
  final int total;

  static final _back = Paint()..color = const Color(0x33FFFFFF);
  static final _front = Paint()..color = kBib;

  @override
  void paint(Canvas canvas, Size size) {
    const round = Radius.circular(3);
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero & size, round), _back);
    final part = ((before * 1000 + into.value) / (total * 1000)).clamp(0.0, 1.0);
    canvas.drawRRect(RRect.fromRectAndRadius(Offset.zero & Size(size.width * part, size.height), round), _front);
  }

  @override
  bool shouldRepaint(_Bar old) => old.before != before || old.total != total;
}
