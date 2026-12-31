import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../catalog/body_art.dart';
import '../catalog/exercise_catalog.dart';
import '../app/desktop.dart';
import '../l10n/l10n.dart';
import '../models/place.dart';
import '../services/drive_backup.dart';
import '../services/drive_client.dart' show DriveProblem;
import '../services/device_kind.dart';
import '../services/guide.dart';
import '../services/local_store.dart';
import '../services/own_backup.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../widgets/drive_backup_sheet.dart';
import '../widgets/body_rulers.dart';
import '../widgets/body_map.dart';
import '../widgets/entrance.dart';
import '../widgets/keyboard_guard.dart';
import '../widgets/liquid_notch.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/more_below.dart';
import '../widgets/own_backup_sheet.dart' show bringBackFromFile;
import '../widgets/photo_source_sheet.dart';
import '../widgets/road.dart';
import '../widgets/rolling_text.dart';
import '../widgets/speed_panel.dart';
import '../widgets/ui_kit.dart';
import 'routines_screen.dart';
import 'split_screen.dart' show PickChip;

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _note = 'onboarding';

  late final PageController _page;
  late final TextEditingController _name;
  final _at = ValueNotifier<int>(0);
  String _goal = '';
  String _sex = '';
  DateTime? _born;
  double? _height;
  double? _weight;
  bool _goalLater = false;

  int get _index => _at.value;
  final bool _safe = DriveBackup.instance.supported;

  int get _last => 7 + (_slow ? 1 : 0) + (_safe ? 1 : 0);

  bool get _onSafe => _safe && _index == _last;
  final Map<String, Set<String>> _places = {};
  final _frames = <FrameTiming>[];
  bool _slow = false;
  bool _probing = false;
  bool _blur = false;
  bool _motion = false;
  bool _wide = false;

  @override
  void initState() {
    super.initState();
    var at = 0;
    var name = '';
    try {
      final j = jsonDecode(Store.instance.note(_note) ?? '') as Map<String, dynamic>;
      at = (j['at'] as num?)?.toInt() ?? 0;
      name = j['name'] as String? ?? '';
      _goal = j['goal'] as String? ?? '';
      _sex = j['sex'] as String? ?? '';
      _born = DateTime.tryParse(j['born'] as String? ?? '');
      _height = (j['h'] as num?)?.toDouble();
      _weight = (j['w'] as num?)?.toDouble();
      _goalLater = j['later'] == true;
      _slow = j['slow'] == true;
      _blur = j['blur'] == true;
      _motion = j['motion'] == true;
      for (final e in ((j['places'] as Map?) ?? const {}).entries) {
        _places['${e.key}'] = {for (final g in e.value as List) '$g'};
      }
    } catch (_) {}
    _at.value = at.clamp(0, _last);
    _page = PageController(initialPage: _at.value);
    _name = TextEditingController(text: name)..addListener(_keep);
    if (_at.value > 0 || fit.lowEndAsked || !fit.blurOn) return;
    DeviceKind.isLowEnd().then((low) {
      if (low) _markSlow();
    });
    _probing = true;
    SchedulerBinding.instance.addTimingsCallback(_timings);
  }

  void _timings(List<FrameTiming> list) {
    _frames.addAll(list);
    if (_frames.length < 45) return;
    _stopProbe();
    final heavy = _frames.where((f) => (f.buildDuration + f.rasterDuration).inMilliseconds > 24).length;
    if (heavy > _frames.length * 0.25) _markSlow();
  }

  void _stopProbe() {
    if (!_probing) return;
    _probing = false;
    SchedulerBinding.instance.removeTimingsCallback(_timings);
  }

  void _keep() {
    if (_finishing) return;
    Store.instance.setNote(
        _note,
        jsonEncode({
          'at': _index,
          'name': _name.text,
          'goal': _goal,
          'sex': _sex,
          if (_born != null) 'born': _born!.toIso8601String(),
          'h': ?_height,
          'w': ?_weight,
          if (_goalLater) 'later': true,
          if (_slow) 'slow': true,
          if (_blur) 'blur': true,
          if (_motion) 'motion': true,
          'places': {for (final e in _places.entries) e.key: e.value.toList()},
        }));
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);
    _keep();
  }

  void _markSlow() {
    if (!mounted || _slow || _index > 0) return;
    _stopProbe();
    setState(() => _slow = true);
  }

  @override
  void dispose() {
    _stopProbe();
    _page.dispose();
    _at.dispose();
    _name.dispose();
    super.dispose();
  }

  void _go(int i) {
    FocusManager.instance.primaryFocus?.unfocus();
    _page.animateToPage(i, duration: const Duration(milliseconds: 340), curve: Curves.easeOutCubic);
  }

  void _onPage(int i) {
    FocusManager.instance.primaryFocus?.unfocus();
    _at.value = i;
    if (i > 0) _stopProbe();
    _keep();
  }

  bool _finishing = false;

  static const _goalPage = 6;

  Future<void> _finishTo(VoidCallback go) async {
    await _finish();
    go();
  }

  void _saveFacts() {
    if (_sex == 'male' || _sex == 'female') fit.updateProfile(sex: _sex);
    if (_born != null) fit.updateProfile(birthday: _born);
    if (_height case final cm?) fit.updateProfile(heightDelta: cm - fit.profile.heightCm);
    if (_weight case final kg?) {
      fit.updateProfile(weightDelta: kg - fit.profile.weightKg);
      if (fit.bodyweight.isEmpty) fit.addBodyweight(kg);
    }
  }

  Future<void> _finish() async {
    if (_finishing) return;
    _finishing = true;
    if (keyboardInUse) {
      FocusManager.instance.primaryFocus?.unfocus();
      await SystemChannels.textInput.invokeMethod<void>('TextInput.hide');
      for (var i = 0; i < 10 && mounted && MediaQuery.viewInsetsOf(context).bottom > 0; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }
    final typed = _name.text.trim();
    if (typed.isNotEmpty) fit.updateProfile(name: typed);
    _saveFacts();
    String? first;
    for (final preset in kPlacePresets) {
      final gear = _places[preset];
      if (gear == null) continue;
      final id = fit.addPlace(t.placePresetName(preset), equipment: {...gear, 'Bodyweight'});
      if (id.isNotEmpty) first ??= id;
    }
    if (first != null && fit.activePlaceId != first) fit.setActivePlace(first);
    if (_slow) {
      fit.setPerfLevel(_blur ? 'balanced' : 'lite');
      fit.setBlur(_blur);
      fit.setCalmMotion(!_motion);
      fit.markLowEndAsked();
    }
    Guide.instance.welcome();
    Store.instance.setNote(_note, '');
    fit.completeOnboarding();
  }

  Widget _in(int order, Widget child) => Rise(index: order, child: child);

  Future<void> _pickPhoto() async {
    final source = await pickPhotoSource(context);
    if (source == null) return;
    final shot = await ImagePicker().pickImage(source: source, maxWidth: 512, maxHeight: 512, imageQuality: 80);
    if (shot == null) return;
    final bytes = await shot.readAsBytes();
    if (!mounted) return;
    HapticFeedback.lightImpact();
    setState(() => fit.setProfilePhoto(bytes));
  }

  Widget _photo(GymColors gc, {double size = 104}) {
    final bytes = fit.profile.photo.isEmpty ? null : fit.profilePhoto;
    final badge = size * 0.3;
    return Center(
      child: Semantics(
        button: true,
        label: bytes == null ? t.onbPhotoAdd : t.onbPhotoChange,
        child: Pressable(
          onTap: _pickPhoto,
          scale: 0.95,
          child: Column(children: [
            SizedBox(
              width: size,
              height: size,
              child: Stack(clipBehavior: Clip.none, children: [
                Container(
                  width: size,
                  height: size,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(color: gc.bgRaised, shape: BoxShape.circle),
                  foregroundDecoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: gc.border, width: 1.5),
                  ),
                  child: bytes == null
                      ? Icon(PhosphorIconsRegular.user, size: size * 0.4, color: gc.textTertiary)
                      : Image.memory(bytes, fit: BoxFit.cover, gaplessPlayback: true),
                ),
                Positioned(
                  right: size * 0.02,
                  bottom: size * 0.03,
                  child: Container(
                    width: badge,
                    height: badge,
                    decoration: BoxDecoration(
                      color: gc.accent,
                      shape: BoxShape.circle,
                      border: Border.all(color: gc.bg, width: 3),
                    ),
                    child: Icon(PhosphorIconsBold.camera, size: badge * 0.44, color: gc.onEmber),
                  ),
                ),
              ]),
            ),
            const SizedBox(height: 10),
            Text(bytes == null ? t.onbPhotoAdd : t.onbPhotoChange,
                style: AppTheme.f(13, weight: FontWeight.w700, color: gc.accent)),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    _wide = DesktopScope.wideFor(MediaQuery.sizeOf(context).width);
    final content = Column(
      children: [
        ValueListenableBuilder<int>(valueListenable: _at, builder: (_, _, _) => _topBar(gc)),
        Expanded(
          child: RepaintBoundary(
            child: PageView(
              controller: _page,
              onPageChanged: _onPage,
              children: [
                for (final page in [
                  _welcome(gc),
                  _wantStep(gc),
                  _nameStep(gc),
                  _photoStep(gc),
                  _unitsStep(gc),
                  _bodyStep(gc),
                  _goalStep(gc),
                  if (_slow) _speedStep(gc),
                  _placeStep(gc),
                  if (_safe) _safeStep(gc),
                ])
                  RepaintBoundary(child: page),
              ],
            ),
          ),
        ),
        ListenableBuilder(listenable: Listenable.merge([_at, DriveBackup.instance]), builder: (_, _) => _bottomBar(gc)),
      ],
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: _wide ? (fit.dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark) : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: gc.bg,
        resizeToAvoidBottomInset: false,
        body: _wide
            ? SafeArea(
                child: LayoutBuilder(
                  builder: (context, box) => Center(
                    child: Container(
                      width: math.min(1080, box.maxWidth - 64),
                      height: math.min(660, box.maxHeight - 48),
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(28)),
                      child: content,
                    ),
                  ),
                ),
              )
            : SafeArea(top: false, child: content),
      ),
    );
  }

  Widget _topBar(GymColors gc) {
    final first = _index == 0;
    final safe = _wide ? 0.0 : MediaQuery.paddingOf(context).top;
    final bar = Row(children: [
      Expanded(
        child: Semantics(
          container: true,
          label: sentenceCase(t.onbStep(_index, _last)),
          child: RoadStrip(at: _index, stops: _last + 1),
        ),
      ),
      const SizedBox(width: 10),
      _skip(),
    ]);
    if (_wide) {
      return Container(color: kTrack, padding: const EdgeInsets.fromLTRB(44, 14, 36, 14), child: bar);
    }
    return AnimatedSize(
      duration: Duration(milliseconds: lookStill(context) ? 0 : 280),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: first
          ? const SizedBox(width: double.infinity)
          : Container(
              color: kTrack,
              padding: EdgeInsets.fromLTRB(lookSide(context), safe + 10, lookSide(context) - 6, 10),
              child: bar,
            ),
    );
  }

  Widget _bottomBar(GymColors gc) {
    final waiting = _index == _goalPage && !fit.hasWeeklyGoal && !_goalLater;
    if (_index == 0 && !_wide) return _firstBar(gc);
    if (_onSafe && !DriveBackup.instance.connected) return _safeBar(gc);
    final next = GoButton(
      label: _index == 0
          ? sentenceCase(t.welcomeStart)
          : _index == _last
          ? sentenceCase(t.welcomeStart)
          : _index == 3 && fit.profile.photo.isEmpty
              ? sentenceCase(t.onbPhotoLater)
              : sentenceCase(t.next),
      onTap: waiting ? null : () => _index == _last ? _finish() : _go(_index + 1),
    );
    final bar = Padding(
      padding: _wide ? const EdgeInsets.fromLTRB(44, 8, 44, 32) : const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Row(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(end: _index > 0 ? 1.0 : 0.0),
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
            builder: (context, v, child) => SizedBox(
              width: 68 * v,
              height: 56,
              child: v == 0
                  ? null
                  : OverflowBox(
                      alignment: AlignmentDirectional.centerStart,
                      minWidth: 68,
                      maxWidth: 68,
                      child: Opacity(
                        opacity: Curves.easeOut.transform(v),
                        child: Transform.scale(scale: 0.7 + 0.3 * v, alignment: Alignment.center, child: child),
                      ),
                    ),
            ),
            child: Semantics(
              button: true,
              label: titleCase(t.back),
              child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _index > 0 ? _go(_index - 1) : null,
              child: Container(
                width: 56,
                height: 56,
                margin: const EdgeInsetsDirectional.only(end: 12),
                decoration: BoxDecoration(color: gc.bgRaised2, shape: BoxShape.circle),
                child: Icon(PhosphorIconsBold.arrowLeft, size: 18, color: gc.text),
              ),
            ),
            ),
          ),
          if (_wide) ...[const Spacer(), SizedBox(width: 240, child: next)] else Expanded(child: next),
        ],
      ),
    );
    return bar;
  }

  Widget _step(
    GymColors gc, {
    required int step,
    required String title,
    required String why,
    required Widget child,
    Widget Function(double height)? hero,
    bool decorative = false,
  }) {
    if (_wide) return _split(gc, step: step, title: title, why: why, child: child, hero: hero);
    return LayoutBuilder(
      builder: (context, box) => MoreBelow(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: box.maxHeight - 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (hero != null && !(decorative && box.maxHeight < 540)) ...[
                () {
                  final h = (box.maxHeight * 0.3).clamp(120.0, 250.0);
                  return _in(0, SizedBox(height: h, child: Center(child: hero(h))));
                }(),
                const SizedBox(height: 22),
              ],
              _in(0, Padding(padding: const EdgeInsetsDirectional.only(start: 4), child: _label(gc, sentenceCase(t.onbStep(step, _last))))),
              const SizedBox(height: 10),
              _in(
                1,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(title,
                      style: AppTheme.f(30, weight: FontWeight.w800, color: gc.text, height: 1.12)),
                ),
              ),
              const SizedBox(height: 10),
              _in(
                2,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(why,
                      style: AppTheme.f(13.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.45)),
                ),
              ),
              const SizedBox(height: 26),
              _in(3, child),
            ],
          ),
        ),
      )),
    );
  }

  Widget _split(
    GymColors gc, {
    required int step,
    required String title,
    required String why,
    required Widget child,
    Widget Function(double height)? hero,
  }) {
    return LayoutBuilder(
      builder: (context, box) {
        final h = (box.maxHeight * 0.34).clamp(150.0, 210.0);
        final heroBox = hero == null ? null : SizedBox(height: h, child: Center(child: hero(h)));
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 28, 4),
          child: Row(
            children: [
              Expanded(
                flex: 5,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(44, 0, 36, 0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _in(0, _label(gc, sentenceCase(t.onbStep(step, _last)))),
                      const SizedBox(height: 14),
                      _in(1, Text(title, style: AppTheme.f(40, weight: FontWeight.w800, color: gc.text, height: 1.08))),
                      const SizedBox(height: 16),
                      _in(2, Text(why, style: AppTheme.f(15.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.55))),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 6,
                child: Container(
                  decoration: BoxDecoration(
                    color: gc.bgRaised.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(28),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: box.maxHeight - 40 - 56),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 440),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (heroBox != null) ...[_in(0, heroBox), const SizedBox(height: 26)],
                              _in(3, child),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _connect() async {
    final drive = DriveBackup.instance;
    if (drive.busy) return;
    final ok = await drive.connect();
    if (!mounted || ok) return;
    final bad = drive.problem;
    final refused = bad == null || bad.problem == DriveProblem.signedOut;
    unawaited(showNotchToast(context, refused ? t.onbSafeNo : driveProblemText(bad),
        icon: refused ? PhosphorIconsRegular.info : PhosphorIconsFill.warningCircle,
        accent: refused ? context.gc.accent : context.gc.danger));
  }

  Widget _safeBar(GymColors gc) => Padding(
        padding: _wide ? const EdgeInsets.fromLTRB(44, 8, 44, 24) : const EdgeInsets.fromLTRB(20, 8, 20, 6),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          DriveBackup.instance.busy
              ? SizedBox(
                  height: 56,
                  child: Center(
                      child: SizedBox.square(
                          dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.4, color: gc.ember))))
              : GoButton(label: t.onbSafeGo, icon: PhosphorIconsBold.googleLogo, onTap: () => unawaited(_connect())),
          Wrap(alignment: WrapAlignment.spaceBetween, children: [
            LinkButton(sentenceCase(t.back), size: 15, color: gc.textSecondary, onTap: () => _go(_index - 1)),
            LinkButton(t.partNotNow, size: 15, onTap: _finish),
          ]),
        ]),
      );

  Widget _safeStep(GymColors gc) => ListenableBuilder(
        listenable: DriveBackup.instance,
        builder: (context, _) {
          final drive = DriveBackup.instance;
          final on = drive.connected;
          return _step(
            gc,
            step: _last,
            title: on ? t.onbSafeOn : t.onbSafeTitle,
            why: on ? t.onbSafeOnWhy : t.onbSafeWhy,
            decorative: true,
            hero: (h) => Container(
              width: math.min(h, 150),
              height: math.min(h, 150),
              decoration: const BoxDecoration(color: kTrack, shape: BoxShape.circle),
              child: Icon(on ? PhosphorIconsFill.cloudCheck : PhosphorIconsFill.cloudArrowUp,
                  size: math.min(h, 150) * 0.5, color: kBib),
            ),
            child: on
                ? _group(gc, [
                    if (drive.email.isNotEmpty) _safeLine(gc, PhosphorIconsRegular.googleLogo, drive.email),
                    if ((drive.files ?? const []).isNotEmpty) ...[
                      _safeLine(gc, PhosphorIconsRegular.clockCounterClockwise, t.onbSafeFound),
                      Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: LinkButton(t.onbSafeSee, size: 15, onTap: () => showDriveBackupSheet(context)),
                          )),
                    ],
                  ])
                : _group(gc, [
                    for (final (icon, line) in [
                      (PhosphorIconsRegular.lockSimple, t.onbSafePoint1),
                      (PhosphorIconsRegular.image, t.onbSafePoint2),
                      (PhosphorIconsRegular.usersThree, t.onbSafePoint3),
                    ])
                      _safeLine(gc, icon, line),
                  ]),
          );
        },
      );

  Widget _safeLine(GymColors gc, IconData icon, String text) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(children: [
          _rowIcon(gc, icon, color: gc.accent),
          Expanded(
              child: Text(text, style: AppTheme.f(15, weight: FontWeight.w600, color: gc.text, height: 1.35))),
        ]),
      );

  Widget _firstBar(GymColors gc) => Padding(
        padding: EdgeInsets.fromLTRB(lookSide(context), 6, lookSide(context), 6),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          GoButton(label: sentenceCase(t.welcomeStart), onTap: () => _go(1)),
          if (OwnBackup.instance.supported)
            LinkButton(t.bkUsedBefore, size: 15, onTap: () => bringBackFromFile(context))
          else
            const SizedBox(height: 12),
          if (DriveBackup.instance.supported)
            LinkButton(t.onbRestoreDrive, size: 15, onTap: () => showDriveBackupSheet(context)),
        ]),
      );

  Widget _label(GymColors gc, String text) =>
      Text(text, style: AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary));

  Widget _group(GymColors gc, List<Widget> rows) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(14)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            if (i > 0)
              Divider(height: 1, thickness: 1, indent: 16, endIndent: 16, color: gc.border.withValues(alpha: 0.6)),
            rows[i],
          ],
        ],
      ),
    );
  }

  Widget _rowIcon(GymColors gc, IconData icon, {Color? color}) => Padding(
        padding: const EdgeInsetsDirectional.only(end: 14),
        child: SizedBox(width: 22, child: Icon(icon, size: 19, color: color ?? gc.textSecondary)),
      );

  Widget _welcome(GymColors gc) {
    if (_wide) {
      return Row(
        children: [
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(44, 12, 24, 12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _in(0, Container(
                    height: 230,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(color: kTrack, borderRadius: BorderRadius.circular(20)),
                    child: const RoadPicture(),
                  )),
                  const SizedBox(height: 22),
                  _in(1, _label(gc, sentenceCase(t.welcomeKicker))),
                  const SizedBox(height: 8),
                  _in(2, Text('StrideLift', style: AppTheme.f(52, weight: FontWeight.w800, color: gc.text, height: 1))),
                  const SizedBox(height: 12),
                  _in(3, Text(kIsWeb ? t.webWelcomeBlurb : t.welcomeBlurb,
                      style: AppTheme.f(15, weight: FontWeight.w500, color: gc.textSecondary, height: 1.5))),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 6,
            child: Container(
              margin: const EdgeInsetsDirectional.fromSTEB(0, 8, 28, 4),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: gc.bgRaised.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: _in(
                    4,
                    _group(gc, [
                      _promise(gc, PhosphorIconsRegular.gift, t.freeForever, t.freeForeverWhy),
                      kIsWeb
                          ? _promise(gc, PhosphorIconsRegular.hardDrives, t.webOwnServer, t.webOwnServerWhy)
                          : _promise(gc, PhosphorIconsRegular.shieldCheck, t.fullyOffline, t.fullyOfflineWhy),
                      _promise(gc, PhosphorIconsRegular.export, t.yoursToTake, t.yoursToTakeWhy),
                      if (OwnBackup.instance.supported) _usedBefore(gc),
                    ]),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }
    final tight = lookNarrow(context) || lookBig(context);
    final roomy = MediaQuery.sizeOf(context).height >= 780 && !lookBig(context);
    return Stack(children: [
      _welcomePage(gc, tight, roomy),
      PositionedDirectional(top: MediaQuery.paddingOf(context).top + 4, end: 10, child: _skip()),
    ]);
  }

  Widget _skip() => Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: _finish,
          child: Container(
            constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(t.skip2, style: AppTheme.f(15, weight: FontWeight.w700, color: Colors.white)),
          ),
        ),
      );

  Widget _welcomePage(GymColors gc, bool tight, bool roomy) {
    return CustomScrollView(slivers: [
      SliverFillRemaining(
        hasScrollBody: false,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(
            child: ColoredBox(
              color: kTrack,
              child: Padding(
                padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top + (tight ? 10 : 30), bottom: 24),
                child: Column(children: [
                  Semantics(
                    label: 'StrideLift',
                    excludeSemantics: true,
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Image.asset('assets/img/mark.png',
                          height: tight ? 32 : 44, color: Colors.white, colorBlendMode: BlendMode.srcIn),
                      const SizedBox(width: 11),
                      Text('StrideLift',
                          textScaler: TextScaler.noScaling,
                          style: AppTheme.d(tight ? 24 : 29, weight: FontWeight.w800, color: Colors.white, letterSpacing: -0.5, height: 1.1)),
                    ]),
                  ),
                  SizedBox(height: tight ? 6 : 18),
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 120),
                      child: const SizedBox(width: double.infinity, child: RoadPicture()),
                    ),
                  ),
                ]),
              ),
            ),
          ),
          Stack(clipBehavior: Clip.none, children: [
            const Positioned(left: 0, right: 0, top: -1, height: 30, child: ColoredBox(color: kTrack)),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(lookSide(context), tight ? 16 : 22, lookSide(context), 8),
              decoration: BoxDecoration(color: gc.bg, borderRadius: const BorderRadius.vertical(top: Radius.circular(28))),
              child: Column(children: [
                Semantics(
                  header: true,
                  child: DisplayScale(
                    child: Text(t.hmWelTitle,
                        textAlign: TextAlign.center,
                        style: AppTheme.f(tight ? 23 : 28, weight: FontWeight.w800, color: gc.text, letterSpacing: -0.5, height: 1.15)),
                  ),
                ),
                SizedBox(height: tight ? 7 : 10),
                Text(kIsWeb ? t.webWelcomeBlurb : t.hmWelBody,
                    textAlign: TextAlign.center,
                    style: AppTheme.f(tight ? 14 : 16, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                SizedBox(height: tight ? 12 : 18),
                if (!(lookNarrow(context) && lookBig(context)))
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _reason(gc, LookIcons.heart, t.freeForever),
                    _reason(gc, LookIcons.home, kIsWeb ? t.webOwnServer : t.fullyOffline),
                    _reason(gc, LookIcons.journal, t.yoursToTake),
                  ])
                else
                  Text([t.freeForever, t.fullyOffline, t.yoursToTake].join(', '),
                      textAlign: TextAlign.center,
                      style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.35)),
                if (roomy && !kIsWeb) ...[
                  const SizedBox(height: 14),
                  Text(t.hmPhoneFree,
                      textAlign: TextAlign.center,
                      style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                ],
                SizedBox(height: tight ? 4 : 10),
              ]),
            ),
          ]),
        ]),
      ),
    ]);
  }

  Widget _reason(GymColors gc, LookIconData look, String title) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(children: [
            LookIcon(look, size: 28),
            const SizedBox(height: 6),
            Text(title,
                textAlign: TextAlign.center,
                style: AppTheme.f(14, weight: FontWeight.w700, color: gc.text, height: 1.25)),
          ]),
        ),
      );

  Widget _usedBefore(GymColors gc) =>
      Transform.translate(
        offset: const Offset(-8, 0),
        child: LinkButton(t.bkUsedBefore, onTap: () => bringBackFromFile(context)),
      );

  Widget _promise(GymColors gc, IconData icon, String title, String why) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(padding: const EdgeInsets.only(top: 1), child: _rowIcon(gc, icon)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTheme.f(14.5, weight: FontWeight.w600, color: gc.text)),
                  const SizedBox(height: 3),
                  Text(why,
                      style: AppTheme.f(12.5, weight: FontWeight.w500, color: gc.textSecondary, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      );

  Widget _nameStep(GymColors gc) {
    return _step(
      gc,
      step: 2,
      decorative: true,
      title: t.onbNameTitle,
      why: t.onbNameWhy,
      hero: (h) => ValueListenableBuilder<TextEditingValue>(
        valueListenable: _name,
        builder: (context, value, _) {
          final name = value.text.trim();
          final avatar = h * 0.46;
          return Column(mainAxisSize: MainAxisSize.min, children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutCubic,
              width: avatar,
              height: avatar,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: name.isEmpty ? gc.bgRaised : gc.ember,
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, a) => ScaleTransition(scale: a, child: FadeTransition(opacity: a, child: child)),
                child: name.isEmpty
                    ? Icon(PhosphorIconsRegular.user, key: const ValueKey(''), size: avatar * 0.42, color: gc.textTertiary)
                    : Text(name.characters.first.toUpperCase(),
                        key: ValueKey(name.characters.first.toUpperCase()),
                        style: AppTheme.f(avatar * 0.44, weight: FontWeight.w800, color: gc.onEmber)),
              ),
            ),
            SizedBox(height: h * 0.08),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 200),
              opacity: name.isEmpty ? 0.35 : 1,
              child: Text(t.onbHello(name.isEmpty ? '…' : name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.f(26, weight: FontWeight.w800, color: gc.text)),
            ),
          ]);
        },
      ),
      child: _group(gc, [
        Padding(
          padding: const EdgeInsets.only(left: 16, right: 8),
          child: Row(
            children: [
              _rowIcon(gc, PhosphorIconsRegular.userCircle),
              Expanded(
                child: TextField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.done,
                  style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text),
                  cursorColor: gc.accent,
                  onSubmitted: (_) => _go(3),
                  decoration: InputDecoration(
                    hintText: t.onbNameHint,
                    hintStyle: AppTheme.f(17, weight: FontWeight.w600, color: gc.textTertiary),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }

  Widget _photoStep(GymColors gc) {
    return _step(
      gc,
      step: 3,
      title: t.onbPhotoTitle,
      why: t.onbPhotoWhy,
      hero: (h) => _photo(gc, size: h * 0.72),
      child: const SizedBox.shrink(),
    );
  }

  Widget _bodyStep(GymColors gc) {
    return _step(
      gc,
      step: 5,
      decorative: true,
      title: t.onbBodyTitle,
      why: t.onbBodyWhy,
      hero: (h) {
        const view = kBodyFront;
        final art = bodyArtFor(_sex == 'female' ? 'female' : 'male');
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 360),
          switchInCurve: Curves.easeOutCubic,
          transitionBuilder: (child, a) => FadeTransition(
            opacity: a,
            child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(a), child: child),
          ),
          child: SizedBox(
            key: ValueKey(art.id),
            height: h,
            width: h * view.width / view.height,
            child: CustomPaint(
              painter: BodyPainter(
                gc: gc,
                art: art,
                crop: view,
                token: 'onb${art.id}',
                color: (_) => Color.lerp(gc.bgRaised2, gc.accent, 0.78)!,
              ),
            ),
          ),
        );
      },
      child: _group(gc, [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              _rowIcon(gc, PhosphorIconsRegular.genderIntersex),
              Text(sentenceCase(t.sexLabel), style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
            ]),
            const SizedBox(height: 10),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final (id, label) in [
                ('male', sentenceCase(t.male)),
                ('female', sentenceCase(t.female)),
                ('none', t.startSexNo),
              ])
                PickChip(label: label, on: _sex == id, onTap: () => setState(() => _sex = _sex == id ? '' : id)),
            ]),
          ]),
        ),
        _valueRow(gc, PhosphorIconsRegular.cake, t.ageLabel, _born == null ? null : '${_ageOf(_born!)}', () async {
          final picked = await askBirthday(context, _born);
          if (picked != null && mounted) setState(() => _born = picked);
        }),
        _valueRow(gc, PhosphorIconsRegular.ruler, t.heightLabel, _height == null ? null : fit.heightLabel(_height!),
            () async {
          final picked = await askHeight(context, _height ?? 165);
          if (picked != null && mounted) setState(() => _height = picked);
        }),
        _valueRow(gc, PhosphorIconsRegular.scales, t.weightLabel, _weight == null ? null : fit.weightLabel(_weight!),
            () async {
          final picked = await askBodyWeight(context, _weight ?? 65);
          if (picked != null && mounted) setState(() => _weight = picked);
        }),
      ]),
    );
  }

  int _ageOf(DateTime born) {
    final now = DateTime.now();
    final before = now.month < born.month || (now.month == born.month && now.day < born.day);
    return now.year - born.year - (before ? 1 : 0);
  }

  Widget _wantStep(GymColors gc) => _step(
        gc,
        step: 1,
        title: t.startGoalTitle,
        why: t.startGoalWhy,
        child: OptionGroup([
          for (final (id, label, icon) in [
            ('lose', t.startLose, PhosphorIconsRegular.scales),
            ('strong', t.startStrong, PhosphorIconsRegular.barbell),
            ('run', t.startRun, PhosphorIconsRegular.sneakerMove),
            ('healthy', t.startHealthy, PhosphorIconsRegular.heartbeat),
            ('track', t.startTrack, PhosphorIconsRegular.notePencil),
          ])
            OptionItem(label, icon: icon, selected: _goal == id, onTap: () => setState(() => _goal = id)),
        ]),
      );

  List<Widget> _suggestions() {
    if (_goal == 'track') return const [];
    final items = {
      'plan': OptionItem(t.startPlanTitle,
          detail: t.startPlanHint, icon: PhosphorIconsRegular.forkKnife, onTap: () => _finishTo(fit.goPlan)),
      'run': OptionItem(t.startRunTitle,
          detail: t.startRunHint, icon: PhosphorIconsRegular.sneakerMove, onTap: () => _finishTo(fit.goRun)),
      'ready': OptionItem(t.startReadyTitle, detail: t.startReadyHint, icon: PhosphorIconsRegular.stack,
          onTap: () {
        RoutinesScreen.openTemplatesNext = true;
        _finishTo(fit.goRoutines);
      }),
    };
    final order = switch (_goal) {
      'strong' => ['ready', 'plan', 'run'],
      'run' => ['run', 'plan', 'ready'],
      'healthy' => ['ready', 'run', 'plan'],
      _ => ['plan', 'ready', 'run'],
    };
    return [
      const SizedBox(height: 22),
      Padding(padding: const EdgeInsetsDirectional.only(start: 4), child: _label(context.gc, t.startNext)),
      const SizedBox(height: 10),
      OptionGroup([for (final id in order) items[id]!]),
    ];
  }

  Widget _valueRow(GymColors gc, IconData icon, String label, String? value, Future<void> Function() edit) {
    return Semantics(
      button: true,
      label: sentenceCase(label),
      value: value ?? t.startAdd,
      excludeSemantics: true,
      onTap: edit,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: edit,
        child: _bodyRow(
          gc,
          icon,
          label,
          Row(mainAxisSize: MainAxisSize.min, children: [
            Text(value ?? t.startAdd,
                style: AppTheme.f(15.5, weight: FontWeight.w700, color: value == null ? gc.accent : gc.text)),
            const SizedBox(width: 8),
            Icon(PhosphorIconsBold.caretRight, size: 13, color: gc.textTertiary),
          ]),
        ),
      ),
    );
  }

  Widget _bodyRow(GymColors gc, IconData icon, String label, Widget control) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 58),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              _rowIcon(gc, icon),
              Expanded(
                child: Text(sentenceCase(label),
                    style: AppTheme.f(14.5, weight: FontWeight.w500, color: gc.text)),
              ),
              const SizedBox(width: 12),
              control,
            ],
          ),
        ),
      );

  Widget _goalStep(GymColors gc) {
    final goal = fit.profile.weeklyGoal;
    return _step(
      gc,
      step: 6,
      decorative: true,
      title: t.onbGoalTitle,
      why: t.onbGoalWhy,
      hero: (h) => SizedBox(
        width: h,
        height: h,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: goal.toDouble()),
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeOutCubic,
          builder: (context, lit, _) => CustomPaint(
            painter: _WeekRing(lit: lit, on: gc.ember, off: gc.bgRaised2),
            child: Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                MediaQuery.withNoTextScaling(
                  child: RollingText(goal > 0 ? '$goal' : '?',
                      style: AppTheme.d(h * 0.3, weight: FontWeight.w800, color: gc.text, height: 1.4)),
                ),
                SizedBox(
                  width: h * 0.58,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(t.perWeek(goal == 0 ? 2 : goal).replaceFirst('${goal == 0 ? 2 : goal}', '').trim().toUpperCase(),
                        textAlign: TextAlign.center,
                        style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
      child: Column(children: [
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 4,
          runSpacing: 4,
          children: [
            for (var n = 1; n <= 7; n++)
              Semantics(
                button: true,
                selected: n == goal,
                label: t.perWeek(n),
                excludeSemantics: true,
                onTap: () => _setGoal(n),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _setGoal(n),
                  child: Padding(
                    padding: const EdgeInsets.all(2),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: n <= goal ? gc.ember : gc.bgRaised2, shape: BoxShape.circle),
                      child: MediaQuery.withClampedTextScaling(
                        maxScaleFactor: 1.3,
                        child: Text('$n',
                            style: AppTheme.f(15,
                                weight: FontWeight.w800, color: n <= goal ? gc.onEmber : gc.textSecondary)),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        PickChip(
          label: t.onbGoalLater,
          on: _goalLater && goal == 0,
          onTap: () => _up(() {
            _goalLater = true;
            fit.clearWeeklyGoal();
          }),
        ),
      ]),
    );
  }

  void _setGoal(int n) => _up(() {
        _goalLater = false;
        fit.updateProfile(weeklyGoalDelta: n - fit.profile.weeklyGoal);
      });

  Widget _unitsStep(GymColors gc) {
    return _step(
      gc,
      step: 4,
      decorative: true,
      title: t.onbUnitsTitle,
      why: t.onbUnitsWhy,
      hero: (h) {
        final kg = fit.units == 'kg';
        return Column(mainAxisSize: MainAxisSize.min, children: [
          FittedBox(fit: BoxFit.scaleDown, child: Ltr(child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              MediaQuery.withNoTextScaling(
                child: RollingText(kg ? '100' : '225',
                    style: AppTheme.d(h * 0.42, weight: FontWeight.w800, color: gc.text, height: 1.4)),
              ),
              const SizedBox(width: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 240),
                child: Text(fit.units,
                    key: ValueKey(fit.units),
                    style: AppTheme.f(h * 0.15, weight: FontWeight.w800, color: gc.ember)),
              ),
            ],
          ))),
        ]);
      },
      child: Row(
        children: [
          for (final u in const ['kg', 'lb']) ...[
            if (u == 'lb') const SizedBox(width: 12),
            Expanded(child: _unitTile(gc, u)),
          ],
        ],
      ),
    );
  }

  Widget _unitTile(GymColors gc, String u) {
    final on = fit.units == u;
    final sample = u == 'kg' ? '60 kg · 175 cm · 5 km' : '135 lb · 5′9″ · 3 mi';
    return Semantics(
      button: true,
      selected: on,
      label: u,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _up(() => fit.setUnits(u)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          constraints: const BoxConstraints(minHeight: 118),
          padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
          decoration: BoxDecoration(
            color: gc.bgRaised,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? gc.ember : Colors.transparent, width: 1.6),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Spacer(),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: on ? 1 : 0,
                    child: Icon(PhosphorIconsFill.checkCircle, size: 18, color: gc.ember),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(u, style: AppTheme.f(30, weight: FontWeight.w800, color: on ? gc.ember : gc.text, height: 1)),
              const SizedBox(height: 6),
              Text(sample, style: AppTheme.f(11.5, weight: FontWeight.w600, color: gc.textTertiary)),
            ],
          ),
        ),
      ),
    );
  }

  static const _placeIcons = {
    'gym': PhosphorIconsRegular.barbell,
    'home': PhosphorIconsRegular.house,
    'outdoors': PhosphorIconsRegular.tree,
  };

  Widget _speedStep(GymColors gc) {
    return _step(
      gc,
      step: 7,
      title: t.onbSpeedTitle,
      why: t.onbSpeedWhy,
      child: SpeedPanel(footer: t.onbSpeedLater, rows: [
        (t.blurSetting, t.onbSpeedBlurHint, _blur, () => setState(() => _blur = !_blur)),
        (t.onbSpeedMotion, t.onbSpeedMotionHint, _motion, () => setState(() => _motion = !_motion)),
      ]),
    );
  }

  Widget _placeStep(GymColors gc) {
    return _step(
      gc,
      step: _safe ? _last - 1 : _last,
      decorative: true,
      title: t.onbPlaceTitle,
      why: t.onbPlaceWhy,
      hero: (h) {
        final n = _places.isEmpty ? fit.allExercises.length : _countWith({for (final g in _places.values) ...g});
        return Column(mainAxisSize: MainAxisSize.min, children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            for (final preset in kPlacePresets)
              AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                width: h * 0.22,
                height: h * 0.22,
                decoration: BoxDecoration(
                  color: _places.containsKey(preset) ? gc.ember : gc.bgRaised,
                  borderRadius: BorderRadius.circular(h * 0.07),
                ),
                child: Icon(_placeIcons[preset],
                    size: h * 0.1, color: _places.containsKey(preset) ? gc.onEmber : gc.textTertiary),
              ),
          ]),
          SizedBox(height: h * 0.06),
          MediaQuery.withNoTextScaling(
            child: RollingText('$n', style: AppTheme.d(h * 0.28, weight: FontWeight.w800, color: gc.text, height: 1.4)),
          ),
          Text(t.onbPlaceHero.toUpperCase(),
              style: AppTheme.f(10, weight: FontWeight.w700, color: gc.textTertiary, letterSpacing: 1.2)),
        ]);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _group(gc, [for (final preset in kPlacePresets) _placeRow(gc, preset)]),
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _places.isEmpty
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final preset in kPlacePresets)
                          if (_places[preset] case final gear?) ...[
                            Padding(
                              padding: const EdgeInsetsDirectional.only(start: 4),
                              child: _label(
                                  gc,
                                  _places.length > 1
                                      ? '${t.placePresetName(preset)} · ${t.onbPlaceGear}'
                                      : t.onbPlaceGear),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                PickChip(
                                  label: t.onbNoGear,
                                  on: gear.isEmpty,
                                  onTap: () => setState(gear.clear),
                                ),
                                for (final e in [...kFilterEquipment, ...kFixtures])
                                  if (e != 'Bodyweight')
                                    PickChip(
                                      label: t.equipment(e),
                                      on: gear.contains(e),
                                      onTap: () => setState(() {
                                        if (!gear.remove(e)) gear.add(e);
                                      }),
                                    ),
                              ],
                            ),
                            const SizedBox(height: 18),
                          ],
                      ],
                    ),
                  ),
          ),
          ..._suggestions(),
        ],
      ),
    );
  }

  static Set<String> _presetGear(String preset) =>
      {...?kPlacePresetGear[preset], if (preset == 'gym') ...kFixtures}..remove('Bodyweight');

  int _countWith(Set<String> gear) {
    final place = GymPlace(id: '', name: '', equipment: gear, fixtures: gear);
    return fit.allExercises.where((e) => fit.fitsAt(place, e)).length;
  }

  Widget _placeRow(GymColors gc, String preset) {
    final on = _places.containsKey(preset);
    final n = _countWith(_places[preset] ?? _presetGear(preset));
    return Semantics(
      button: true,
      selected: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() {
          if (_places.remove(preset) == null) {
            _places[preset] = _presetGear(preset);
          }
        }),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              _rowIcon(gc, _placeIcons[preset]!, color: on ? gc.ember : null),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.placePresetName(preset),
                        style: AppTheme.f(14.5,
                            weight: on ? FontWeight.w800 : FontWeight.w600, color: on ? gc.ember : gc.text)),
                    const SizedBox(height: 2),
                    Text(t.exerciseCount(n),
                        style: AppTheme.f(12, weight: FontWeight.w500, color: gc.textSecondary)),
                  ],
                ),
              ),
              AnimatedOpacity(
                duration: const Duration(milliseconds: 200),
                opacity: on ? 1 : 0,
                child: Icon(PhosphorIconsFill.checkCircle, size: 18, color: gc.ember),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _up(VoidCallback action) {
    action();
    setState(() {});
  }
}

class _WeekRing extends CustomPainter {
  _WeekRing({required this.lit, required this.on, required this.off});

  final double lit;
  final Color on;
  final Color off;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.07;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    const gap = 0.16;
    const sweep = math.pi * 2 / 7;
    for (var i = 0; i < 7; i++) {
      final fill = (lit - i).clamp(0.0, 1.0);
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = Color.lerp(off, on, fill)!;
      canvas.drawArc(rect, -math.pi / 2 + i * sweep + gap / 2, sweep - gap, false, paint);
    }
  }

  @override
  bool shouldRepaint(_WeekRing old) => old.lit != lit || old.on != on || old.off != off;
}
