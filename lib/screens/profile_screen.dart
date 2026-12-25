import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../app/desktop.dart';
import '../l10n/l10n.dart';
import '../models/profile.dart';
import '../models/route_track.dart' show kKmPerMile;
import '../services/food_library.dart';
import '../services/media_store.dart';
import '../state/fit_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import '../theme/ground_tone.dart';
import '../widgets/entrance.dart';
import '../widgets/fairy_lights.dart';
import '../widgets/file_thumb.dart';
import '../widgets/home_row.dart';
import '../widgets/level_line.dart';
import '../widgets/log_sheet.dart' show LogTile;
import '../widgets/look/ground.dart';
import '../widgets/look/look_icon.dart';
import '../widgets/look/look_kit.dart';
import '../widgets/medal.dart' show Medal;
import '../widgets/medal_shelf.dart';
import '../widgets/name_ticker.dart';
import '../widgets/photo_source_sheet.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/tour_target.dart';
import '../widgets/ui_kit.dart';
import 'gym_pass_screen.dart';
import 'home_screen.dart' show HomePages;
import 'moments_screen.dart';
import 'recap_screen.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  bool _busy = false;
  double get _reach {
    final h = MediaQuery.sizeOf(context).height / 873;
    return (210 * h * h).clamp(110.0, 210.0);
  }
  final _scroll = ScrollController();
  final _pull = ValueNotifier<double>(0);
  late final AnimationController _back;
  double _from = 0;
  bool _armed = false;
  bool _opening = false;
  int _burst = 0;

  @override
  void initState() {
    super.initState();
    if (fit.nutritionBeta) FoodLibrary.load();
    _back = AnimationController(vsync: this, duration: const Duration(milliseconds: 320))
      ..addListener(() => _pull.value = _from * (1 - Curves.easeOutCubic.transform(_back.value)));
  }

  @override
  void dispose() {
    _back.dispose();
    _scroll.dispose();
    _pull.dispose();
    super.dispose();
  }

  void _move(PointerMoveEvent e) {
    if (_opening || !_scroll.hasClients) return;
    final dy = e.delta.dy;
    final atTop = _scroll.position.pixels <= 0.5;
    if (_pull.value <= 0 && !(atTop && dy > 0)) return;
    _back.stop();
    final drag = dy < 0 ? 0.8 : 0.66 * (1 - (_pull.value / (_reach * 1.45)).clamp(0.0, 0.88));
    _pull.value = (_pull.value + dy * drag).clamp(0.0, _reach * 1.3);
    if (_scroll.position.pixels != 0) _scroll.jumpTo(0);
    final armed = _pull.value >= _reach;
    if (armed != _armed) {
      _armed = armed;
      if (armed) {
        HapticFeedback.heavyImpact();
        _burst++;
      }
    }
  }

  Future<void> _release(PointerEvent _) async {
    if (_opening || _pull.value <= 0) return;
    if (_pull.value >= _reach) {
      _opening = true;
      await openRecap(context);
      _pull.value = 0;
      _armed = false;
      _opening = false;
      return;
    }
    _from = _pull.value;
    _armed = false;
    _back.forward(from: 0);
  }

  Future<void> _pickFace() async {
    if (_busy) return;
    final source = await pickPhotoSource(context);
    if (source == null) return;
    setState(() => _busy = true);
    try {
      final shot = await ImagePicker().pickImage(source: source, maxWidth: 512, maxHeight: 512, imageQuality: 80);
      if (shot == null) return;
      fit.setProfilePhoto(await shot.readAsBytes());
    } catch (_) {
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _snapshot() async {
    if (_busy) return;
    final source = await pickPhotoSource(context);
    if (source == null) return;
    setState(() => _busy = true);
    try {
      if (source == ImageSource.gallery) {
        final shots = await ImagePicker()
            .pickMultiImage(maxWidth: 1440, maxHeight: 1920, imageQuality: 88);
        for (final shot in shots) {
          await fit.addMoment(shot.path);
        }
        return;
      }
      final shot = await ImagePicker()
          .pickImage(source: source, maxWidth: 1440, maxHeight: 1920, imageQuality: 88);
      if (shot == null) return;
      await fit.addMoment(shot.path);
    } catch (_) {
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gc = context.gc;
    final top = MediaQuery.paddingOf(context).top;
    final wide = DesktopScope.of(context);
    final banner = fit.profileBanner;
    final scroll = RiseScope(
      id: 'profile',
      child: Ground(
        tone: GroundTone.track,
        controller: _scroll,
        pinned: fit.displayName,
        cover: banner == null
            ? null
            : DecoratedBox(
                decoration: BoxDecoration(color: kTrack, image: DecorationImage(image: MemoryImage(banner), fit: BoxFit.cover)),
                child: ColoredBox(color: kInk.withValues(alpha: 0.62)),
              ),
        sheetPadding: wide ? const EdgeInsets.fromLTRB(32, 26, 32, 48) : EdgeInsets.fromLTRB(lookSide(context), 18, lookSide(context), 104),
        top: _top(context),
        sheet: _boxes(context, children: [
          if (fit.gamification)
            Rise(index: 1, child: TourTarget('profile-medals', child: _medals(context, gc))),
          Rise(index: 2, child: TourTarget('profile-history', child: _year(gc))),
          Rise(
            index: 3,
            child: HomePages([
              LogTile(PhosphorIconsRegular.flagBanner, t.hmRaces, fit.goRaces, look: LookIcons.finish),
              LogTile(PhosphorIconsRegular.clockCounterClockwise, sentenceCase(t.historyTitle), fit.goHistory, look: LookIcons.history),
              LogTile(PhosphorIconsRegular.camera, t.snapshots, fit.momentCount > 0 ? fit.goMoments : _snapshot, look: LookIcons.camera),
              if (fit.passOn) LogTile(PhosphorIconsRegular.barcode, t.gymPass, fit.goGymPasses, look: LookIcons.journal),
            ]),
          ),
          _photosTile(
            context,
            Rise(
              index: 4,
              child: _card(gc,
                  title: t.snapshots,
                  more: fit.momentCount > 0 ? '${t.healthSeeAll} ${groupedInt(fit.momentCount)}' : null,
                  onMore: fit.goMoments,
                  child: _photoCards(context, gc)),
            ),
          ),
          if (fit.passOn)
            Rise(
              index: 5,
              child: _card(gc,
                  title: t.gymPass,
                  more: fit.gymPasses.isEmpty ? null : t.healthSeeAll,
                  onMore: fit.goGymPasses,
                  child: fit.lastPass == null
                      ? GymPassEmpty(onTap: () => addGymPass(context))
                      : GymPassCarousel(key: ValueKey(fit.gymPasses.length))),
            ),
          Rise(
            index: 6,
            child: HomeRow(
              look: LookIcons.journal,
              title: t.hmYou,
              detail: [
                if (fit.profile.handle.isNotEmpty) '@${fit.profile.handle}' else fit.displayName,
                if (fit.weightKnown && fit.showWeight) fit.weightLabel(fit.profile.weightKg),
              ].join(', '),
              onTap: () => showProfileSheet(context),
            ),
          ),
        ]),
      ),
    );
    return Listener(
      onPointerMove: _move,
      onPointerUp: _release,
      onPointerCancel: _release,
      child: AnimatedBuilder(
        animation: _pull,
        child: scroll,
        builder: (context, child) {
          final pull = _pull.value;
          final p = (pull / _reach).clamp(0.0, 1.0);
          final size = MediaQuery.sizeOf(context);
          return Stack(children: [
            Positioned.fill(
              child: p <= 0
                  ? const SizedBox.shrink()
                  : IgnorePointer(
                      child: Opacity(
                        opacity: Curves.easeIn.transform(((p - 0.15) / 0.85).clamp(0.0, 1.0)),
                        child: Transform.scale(
                          scale: 1.3 - 0.3 * Curves.easeOutCubic.transform(p),
                          child: NameTicker(
                            text: fit.displayName,
                            color: gc.text.withValues(alpha: 0.07),
                            rows: 0,
                          ),
                        ),
                      ),
                    ),
            ),
            Positioned.fill(
              child: Transform.translate(
                offset: Offset(0, pull * 0.55),
                child: Opacity(opacity: (1 - p).clamp(0.0, 1.0), child: child),
              ),
            ),
            if (p > 0) _traveller(gc, size, top, pull, p),
          ]);
        },
      ),
    );
  }

  Widget _photosTile(BuildContext context, Widget tile) =>
      DesktopScope.of(context) && fit.gamification && MediaQuery.sizeOf(context).width >= 1350
          ? FlowSlot(lift: 44, child: tile)
          : tile;

  Widget _boxes(BuildContext context, {required List<Widget> children}) {
    if (!DesktopScope.of(context)) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        for (final (i, c) in children.indexed) ...[if (i > 0) const SizedBox(height: 12), c],
      ]);
    }
    return CardFlow(
      minColumn: 370,
      maxColumns: 2,
      gap: 22,
      children: children,
    );
  }

  Widget _traveller(GymColors gc, Size size, double top, double pull, double p) {
    final big = 86 + (kRecapAvatar - 86) * Curves.easeInOutSine.transform(p);
    final center = Offset(size.width / 2, recapAvatarY(size));
    final ring = math.min(size.width / 2 - kRecapAvatar / 2 - 14, 120.0);
    const startAngle = math.pi * 0.82;
    final entry = center + Offset(math.cos(startAngle), math.sin(startAngle)) * ring;
    final start = Offset(lookSide(context) + 45, top + 12 + 45 + pull * 0.55);
    const split = 0.3;
    final Offset spot;
    if (p < split) {
      spot = Offset.lerp(start, entry, Curves.easeIn.transform(p / split))!;
    } else {
      final v = (p - split) / (1 - split);
      final angle = startAngle - 1.05 * math.pi * Curves.easeInOutSine.transform(v);
      final shrink = Curves.easeInCubic.transform(((v - 0.35) / 0.65).clamp(0.0, 1.0));
      spot = center + Offset(math.cos(angle), math.sin(angle)) * ring * (1 - shrink);
    }
    final at = spot - Offset(big / 2, big / 2);
    final armed = pull >= _reach;
    final pop = armed ? 1.06 : 1.0;
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(children: [
          if (armed)
            Positioned(
              left: center.dx - (kRecapAvatar + 200) / 2,
              top: center.dy - (kRecapAvatar + 200) / 2,
              child: StoryRings(key: ValueKey(_burst), size: kRecapAvatar, color: Colors.white),
            ),
          Positioned(
            left: at.dx,
            top: at.dy,
            child: AnimatedScale(
              scale: pop,
              duration: const Duration(milliseconds: 260),
              curve: Curves.easeOutBack,
              child: fit.profilePhoto == null ? _Letter(big) : ProfileAvatar(size: big, hat: true, hatGone: p / 0.4),
            ),
          ),
          Positioned(
            left: 24,
            right: 24,
            top: center.dy + kRecapAvatar / 2 + 34,
            child: Opacity(
              opacity: ((p - 0.55) / 0.45).clamp(0.0, 1.0),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  armed ? t.recapRelease : t.recapPull(t.monthInline(fit.recapMonth.month)),
                  key: ValueKey(armed),
                  textAlign: TextAlign.center,
                  style: AppTheme.f(15, weight: FontWeight.w800, color: armed ? gc.text : gc.textSecondary),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _top(BuildContext context) {
    const tone = GroundTone.track;
    final p = fit.profile;
    final photo = fit.profilePhoto;
    final tight = lookNarrow(context) && lookBig(context);
    final km = fit.runSessions.fold(0.0, (n, s) => n + fit.runKmOf(s));
    final unit = fit.isMiFor('outdoor-run') ? 'mi' : 'km';
    final cells = [
      (groupedInt(fit.totalSessions), t.hmWorkouts(fit.totalSessions)),
      if (fit.totalTime.inMinutes >= 60)
        ('${fit.trainedSpan.$1} ${fit.trainedSpan.$2}', t.hmHours)
      else if (fit.totalTime.inMinutes > 0)
        ('${fit.totalTime.inMinutes} min', t.hmHours),
      if (fit.totalVolumeKg > 0) ('${fit.liftedSpan.$1} ${fit.liftedSpan.$2}', t.hmLifted),
      if (km >= 1) (groupedInt((unit == 'mi' ? km / kKmPerMile : km).round()), t.hmKmRun(unit)),
    ];
    final face = Semantics(
      button: true,
      label: photo == null ? t.onbPhotoAdd : t.onbPhotoChange,
      excludeSemantics: true,
      onTap: _pickFace,
      child: GestureDetector(
        onTap: _pickFace,
        child: Container(
          padding: const EdgeInsets.all(3),
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: ValueListenableBuilder<double>(
            valueListenable: _pull,
            builder: (_, v, child) => Opacity(opacity: v > 0 ? 0 : 1, child: child),
            child: photo == null ? _Letter(tight ? 62 : 84) : ProfileAvatar(size: tight ? 62 : 84, hat: true),
          ),
        ),
      ),
    );
    final name = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Semantics(
        header: true,
        child: DisplayScale(
          child: FitTitle(fit.displayName,
              least: 0.5,
              style: AppTheme.f(tight ? 22 : 30, weight: FontWeight.w800, color: tone.text, letterSpacing: -0.5, height: 1.12)),
        ),
      ),
      if (p.since != null && !tight) ...[
        const SizedBox(height: 3),
        Text(t.hmSince(t.monthYear(fit.memberSince)),
            style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.3)),
      ],
    ]);
    final buttons = Row(mainAxisSize: MainAxisSize.min, children: [
      TourTarget('profile-you',
          child: GroundButton(
              tone: tone, label: t.editProfile, icon: PhosphorIconsRegular.pencilSimple, onTap: () => showProfileSheet(context))),
      const SizedBox(width: 8),
      TourTarget('profile-settings',
          child: GroundButton(tone: tone, label: t.settings, icon: PhosphorIconsRegular.gearSix, onTap: fit.goPreferences)),
    ]);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (lookBig(context)) ...[
        Row(children: [face, const Spacer(), buttons]),
        const SizedBox(height: 10),
        name,
      ] else
        Row(children: [face, const SizedBox(width: 12), Expanded(child: name), const SizedBox(width: 8), buttons]),
      const SizedBox(height: 16),
      if (fit.sessions.isEmpty)
        Text(t.hmStartsCount, style: AppTheme.f(16, weight: FontWeight.w600, color: tone.text, height: 1.35))
      else
        Wrap(alignment: WrapAlignment.spaceBetween, spacing: 14, runSpacing: 10, children: [
          for (final (value, label) in cells)
            MergeSemantics(
              child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
                DisplayScale(
                  child: Text(value,
                      style: AppTheme.d(cells.length > 3 && value.length > 5 ? 20 : 23,
                              weight: FontWeight.w800, color: tone.text, height: 1.15)
                          .copyWith(fontFeatures: kTabular)),
                ),
                Text(label, style: AppTheme.f(14, weight: FontWeight.w600, color: tone.soft, height: 1.25)),
              ]),
            ),
        ]),
      if (fit.showsLevel) ...[const SizedBox(height: 14), LevelLine()],
    ]);
  }

  Widget _medals(BuildContext context, GymColors gc) {
    const size = 58.0;
    if (fit.awardCount == 0) {
      final id = AwardId.firstWorkout;
      return _card(gc,
          title: t.awardsTitle,
          more: t.healthSeeAll,
          onMore: fit.goAwards,
          child: Semantics(
            button: true,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => showMedalSheet(context, id),
              child: Row(children: [
                Medal(id: id, size: size, locked: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(t.hmFirstMedal, style: AppTheme.f(16, weight: FontWeight.w700, color: gc.text, height: 1.3)),
                    Text(t.hmFirstMedalHow, style: AppTheme.f(14, weight: FontWeight.w500, color: gc.textSecondary, height: 1.35)),
                  ]),
                ),
              ]),
            ),
          ));
    }
    final shelf = SizedBox(height: MedalShelf.heightOf(context, size), child: const MedalShelf(size: size));
    return _card(gc,
        title: t.awardsTitle,
        more: fit.awardCount > 0 ? t.hmAllMedals(groupedInt(fit.awardCount)) : t.healthSeeAll,
        onMore: fit.goAwards,
        child: fit.festive ? FairyLights(items: fit.profileMedals.length, itemWidth: size + 20, child: shelf) : shelf);
  }

  Widget _card(GymColors gc, {required String title, String? more, VoidCallback? onMore, required Widget child}) => Container(
        padding: EdgeInsets.fromLTRB(14, more == null ? 13 : 3, 14, 13),
        decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Expanded(
              child: Semantics(
                  header: true, child: Text(title, style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
            ),
            if (more != null)
              Semantics(
                button: true,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: onMore,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Text(more, style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent)),
                    ),
                  ),
                ),
              ),
          ]),
          SizedBox(height: more == null ? 10 : 4),
          child,
        ]),
      );

  Widget _year(GymColors gc) {
    final months = fit.sessionsByMonth;
    final peak = months.fold(1, math.max);
    final best = fit.bestMonthThisYear;
    final lifted = fit.liftedSpanOf(fit.volumeThisYearKg);
    final n = fit.sessionsThisYear;
    final soft = AppTheme.f(14, weight: FontWeight.w600, color: gc.textSecondary, height: 1.3);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 14, 6),
      decoration: BoxDecoration(color: gc.bgRaised, borderRadius: BorderRadius.circular(20)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Wrap(alignment: WrapAlignment.spaceBetween, crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
          Semantics(
              header: true,
              child: Text('${fit.statsYear}', style: AppTheme.f(17, weight: FontWeight.w700, color: gc.text, height: 1.3))),
          if (best > 0) Text('${t.yearBestMonth}: ${t.monthName(best)}', style: soft),
        ]),
        const SizedBox(height: 12),
        Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          for (var m = 1; m <= 12; m++) ...[
            if (m > 1) const SizedBox(width: 5),
            Expanded(child: _month(gc, m, months[m - 1], months[m - 1] / peak)),
          ],
        ]),
        const SizedBox(height: 8),
        if (n > 0)
          Text(
              [
                t.hmYearLine('$n ${t.hmWorkouts(n)}', t.hmMonths(fit.monthsTrainedThisYear)),
                if (fit.volumeThisYearKg > 0) '${lifted.$1} ${lifted.$2} ${t.hmLifted}',
              ].join(', '),
              style: soft),
        if (fit.sessions.isNotEmpty)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Semantics(
              button: true,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => openRecap(context),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: 1,
                    heightFactor: 1,
                    child: Text(t.hmMonthStory(t.monthInline(fit.recapMonth.month)),
                        style: AppTheme.f(15, weight: FontWeight.w700, color: gc.accent)),
                  ),
                ),
              ),
            ),
          )
        else
          const SizedBox(height: 8),
      ]),
    );
  }

  Widget _month(GymColors gc, int m, int n, double share) => Semantics(
        button: n > 0,
        label: '${t.monthName(m)}, $n ${t.hmWorkouts(n)}',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: n > 0 ? () => fit.goHistory(month: DateTime(fit.statsYear, m)) : null,
          child: Column(children: [
            SizedBox(
              height: 62,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: lookStill(context) ? share : 0, end: share),
                  duration: Duration(milliseconds: lookStill(context) ? 0 : 650 + m * 35),
                  curve: Curves.easeOutCubic,
                  builder: (context, v, _) => Container(
                    height: n == 0 ? 4 : 10 + 52 * v,
                    decoration: BoxDecoration(
                        color: n > 0 ? gc.accent : gc.bgRaised2, borderRadius: BorderRadius.circular(n == 0 ? 2 : 6)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 5),
            MediaQuery.withClampedTextScaling(
              maxScaleFactor: 1.15,
              child: Text(t.monthInitial(m),
                  style: AppTheme.f(13,
                      weight: m == todayDate().month ? FontWeight.w700 : FontWeight.w600,
                      color: m == todayDate().month ? gc.text : gc.textSecondary)),
            ),
          ]),
        ),
      );

  static const _turns = [-0.06, 0.045, -0.03, 0.055];

  Widget _photoCards(BuildContext context, GymColors gc) {
    return LayoutBuilder(builder: (context, outer) => _photoFan(gc, DesktopScope.of(context) && outer.maxWidth < 640));
  }

  Widget _photoFan(GymColors gc, bool big) {
    final shots = fit.momentsNewest.take(4).map((m) => m.file).toList();
    final runs = fit.runPhotoFiles();
    final w = big ? 168.0 : 104.0, h = big ? 222.0 : 136.0;
    return Semantics(
      button: true,
      label: shots.isEmpty ? t.addPhoto : t.photosCard,
      child: Pressable(
        onTap: shots.isEmpty ? _snapshot : fit.goMoments,
        scale: 0.97,
        child: SizedBox(
          height: h + 20,
          child: LayoutBuilder(builder: (context, box) {
            const n = 4;
            final step = math.min(w * 0.8, (box.maxWidth - w) / (n - 1));
            final pad = math.max(0.0, (box.maxWidth - w - step * (n - 1)) / 2);
            return Stack(
              clipBehavior: Clip.none,
              children: [
                for (var i = 0; i < n; i++)
                  Positioned(
                    left: pad + i * step,
                    top: i.isOdd ? 12 : 6,
                    width: w,
                    height: h,
                    child: Transform.rotate(
                      angle: _turns[i],
                      child: i >= shots.length
                          ? _ghost(gc)
                          : !runs.contains(shots[i])
                              ? _shot(gc, shots[i])
                              : Stack(fit: StackFit.expand, children: [
                                  _shot(gc, shots[i]),
                                  PositionedDirectional(top: 8, start: 8, child: RunPhotoMark(label: t.photosRuns)),
                                ]),
                    ),
                  ),
                if (shots.isEmpty)
                  Positioned.fill(
                    child: Center(
                      child: Container(
                        height: 36,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          color: gc.text,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.35), blurRadius: 18)],
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(PhosphorIconsRegular.camera, size: 16, color: gc.bg),
                          const SizedBox(width: 7),
                          Text(t.addPhoto, style: AppTheme.f(13, weight: FontWeight.w800, color: gc.bg)),
                        ]),
                      ),
                    ),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _frame(GymColors gc, Widget child) {
    final dark = gc.bg.computeLuminance() < 0.5;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: dark ? gc.bgRaised2 : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: dark ? 0.4 : 0.12), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(12), child: child),
    );
  }

  Widget _shot(GymColors gc, String file) => _frame(
        gc,
        FileThumb(MediaStore.pathFor(file) ?? '',
            width: double.infinity,
            height: double.infinity,
            errorBuilder: (_, _, _) => ColoredBox(color: gc.bgRaised2)),
      );

  Widget _ghost(GymColors gc) => Opacity(
        opacity: 0.5,
        child: _frame(gc, ColoredBox(color: gc.bgRaised)),
      );
}

class _Letter extends StatelessWidget {
  const _Letter(this.size);

  final double size;

  @override
  Widget build(BuildContext context) {
    final name = fit.profile.name == kDefaultName ? '' : fit.profile.name.trim();
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: kTrackDeep, shape: BoxShape.circle),
      child: name.isEmpty
          ? Icon(PhosphorIconsRegular.camera, size: size * 0.38, color: Colors.white)
          : Text(name.characters.first.toUpperCase(),
              textScaler: TextScaler.noScaling,
              style: AppTheme.d(size * 0.46, weight: FontWeight.w800, color: Colors.white, height: 1)),
    );
  }
}
