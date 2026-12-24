import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/theme/ground_tone.dart';
import 'package:gymmane/widgets/look/bib_card.dart';
import 'package:gymmane/widgets/look/big_clock.dart';
import 'package:gymmane/widgets/look/ground.dart';
import 'package:gymmane/widgets/look/lanes.dart';
import 'package:gymmane/widgets/look/line_track.dart';
import 'package:gymmane/widgets/look/look_icon.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/look/week_lines.dart';

Future<void> loadLookFonts() async {
  final families = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final family in families) {
    final loader = FontLoader(family['family'] as String);
    for (final font in family['fonts'] as List) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
}

LineStop _km(int n, String time, {String tag = '', double? bar, bool best = false}) =>
    LineStop(id: 'km$n', title: 'km $n', time: time, tag: tag, state: StopState.done, bar: bar, best: best);

void _tap() {}

const _week = 'MTWTFSS';

WeekLineDay _day(int i, {DayStop lift = DayStop.none, DayStop run = DayStop.none}) =>
    WeekLineDay(_week[i], said: 'Day ${i + 1}', lift: lift, run: run);

BibCard _bib({int? number = 38, String title = 'Chest and arms', bool quiet = false}) => BibCard(
      number: number,
      kicker: quiet ? 'Free day' : 'Your 38th workout',
      title: title,
      detail: quiet ? 'Next: Legs on Saturday' : '6 exercises, 35 min',
      action: quiet ? 'Train anyway' : 'Start',
      quiet: quiet,
      onAction: _tap,
      links: quiet
          ? const []
          : const [
              BibLink('Warm up, 4 min', _tap, look: LookIcons.streak),
              BibLink('Change', _tap),
              BibLink('More', _tap),
            ],
    );

Widget _apart(List<Widget> children) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [for (final c in children) Padding(padding: const EdgeInsets.only(bottom: 14), child: c)]);

final Map<String, WidgetBuilder> lookGallery = {
  'ground': (context) => _apart([
        for (final tone in GroundTone.all)
          SizedBox(
            height: 150,
            child: Ground(
              tone: tone,
              pinned: 'Today',
              top: Row(children: [
                Expanded(
                    child: DisplayScale(
                        child: FitTitle('Morning, Asha',
                            style: AppTheme.f(28, weight: FontWeight.w800, color: tone.text)))),
                GroundButton(tone: tone, label: '11 weeks in a row', text: '11', look: LookIcons.streak, onTap: _tap),
              ]),
              sheet: const Text('The calm sheet below'),
            ),
          ),
        SizedBox(
          height: 560,
          child: Ground(
            tone: GroundTone.track,
            top: const SizedBox(height: 60),
            bridge: _bib(),
            sheet: const Text('The sheet starts behind the card'),
            bar: const GoButton(label: 'Done', onTap: _tap),
          ),
        ),
      ]),
  'bib': (context) => _apart([
        _bib(),
        _bib(number: 7, title: 'Easy run, 5.2 km'),
        _bib(number: 128, title: 'Shoulders, back and a little bit of core for the weekend'),
        _bib(number: 10482),
        _bib(number: null, title: 'Rest and walk', quiet: true),
      ]),
  'week': (context) => _apart([
        WeekLines(
          title: 'This week',
          summary: '1 of 3 lifts, 1 of 3 runs',
          today: 3,
          todayWord: 'Today',
          onDay: (_) {},
          onTitle: _tap,
          days: [
            _day(0, lift: DayStop.done),
            _day(1, run: DayStop.done),
            _day(2),
            _day(3, lift: DayStop.planned, run: DayStop.planned),
            _day(4),
            _day(5, lift: DayStop.planned),
            _day(6, run: DayStop.planned),
          ],
        ),
        WeekLines(
          title: 'Only lifting',
          today: 5,
          todayWord: 'Today',
          showRun: false,
          days: [
            for (var i = 0; i < 7; i++)
              _day(i, lift: i.isEven ? DayStop.none : (i < 5 ? DayStop.done : DayStop.planned)),
          ],
        ),
        WeekLines(
          title: 'Only running',
          reached: 6,
          showLift: false,
          days: [for (var i = 0; i < 7; i++) _day(i, run: i.isEven ? DayStop.done : DayStop.none)],
        ),
        WeekLines(
          title: 'This week',
          summary: 'No plan yet',
          today: 3,
          todayWord: 'Today',
          empty: true,
          foot: const Text('Your days appear here as stops.'),
          days: [for (var i = 0; i < 7; i++) _day(i)],
        ),
      ]),
  'lanes': (context) => Lanes(folded: (n) => 'sets done', side: 14, lanes: [
        const Lane(id: 1, number: '1', text: '8 reps with 7.5 kg', state: LaneState.done, onTap: _tap),
        const Lane(id: 2, number: '2', text: '8 reps with 7.5 kg', detail: 'then 6 with 5 kg', state: LaneState.done, onTap: _tap),
        Lane(
          id: 3,
          number: '3',
          state: LaneState.now,
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: const LaneSteppers(
              LaneStepper(value: '8', unit: 'reps', less: 'Less reps', more: 'More reps', onLess: _tap, onMore: _tap),
              LaneStepper(value: '7.5', unit: 'kg', less: 'Less weight', more: 'More weight', onLess: _tap, onMore: _tap),
            ),
          ),
        ),
        const Lane(id: 4, number: '4', text: '8 reps with 7.5 kg'),
        const Lane(
          id: 5,
          number: 'W',
          state: LaneState.now,
          body: Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: LaneSteppers(
              LaneStepper(value: '12', unit: 'reps', less: 'Less reps', more: 'More reps', onLess: _tap, onMore: _tap),
              LaneStepper(value: '107.5', unit: 'kg', less: 'Less weight', more: 'More weight', onLess: _tap, onMore: _tap),
            ),
          ),
        ),
      ]),
  'clock': (context) => ColoredBox(
        color: kTartan,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: _apart([
            const BigClock(label: 'Rest', time: '1:28', share: 0.27, buttons: [
              ClockButton('\u221215', '15 seconds less', _tap),
              ClockButton('+15', '15 seconds more', _tap),
              ClockButton('Skip', 'Skip the rest', _tap),
            ]),
            BigClock(
              label: 'Your turn',
              time: 'Set 1',
              aside: Text('Last time\n40 kg, 8 reps',
                  textAlign: TextAlign.end, style: AppTheme.f(16, color: Colors.white)),
            ),
          ]),
        ),
      ),

  'line-run': (context) => LineTrack(
        ghost: const LineGhost('T'),
        now: ValueNotifier(const LineNow(at: 0.4, time: '2:26', below: '6:05 per km, faster', good: true, ghost: -0.08)),
        stops: [
          _km(1, '6:20'),
          _km(2, '6:12'),
          _km(3, '6:08', tag: 'fastest'),
          const LineStop(id: 'now', title: 'You are here', state: StopState.now),
          const LineStop(id: 'km4', title: 'km 4'),
          const LineStop(id: 'km5', title: 'km 5'),
          const LineStop(id: 'finish', title: 'Finish, 5.2 km', time: 'about 32 min', icon: LookIcons.finish),
        ],
      ),
  'line-free': (context) => LineTrack(
        openEnd: true,
        now: ValueNotifier(const LineNow(at: 0.95, time: '6:01', below: '6:22 per km', mark: NowMark.paused)),
        stops: const [
          LineStop(id: 'older', title: 'km 1 to 18', time: '1:51:08', state: StopState.done),
          LineStop(id: 'lift', title: 'Chest and arms with a long name for the day', time: '35 min', line: LineKind.lift, state: StopState.done),
          LineStop(id: 'shoes', title: 'Changed shoes', icon: LookIcons.shoe, state: StopState.done),
          LineStop(id: 'now', title: 'You are here', state: StopState.now),
          LineStop(id: 'km19', title: 'km 19'),
          LineStop(id: 'km20', title: 'km 20'),
        ],
      ),
  'line-weeks': (context) => LineTrack(rowHeight: 36, stops: [
        const LineStop(id: 'old', title: 'Weeks 1 to 4', time: '11 of 12 runs', state: StopState.done),
        LineStop(
          id: 'week',
          title: 'Week 5 of 12',
          state: StopState.now,
          anchor: 24,
          body: SizedBox(height: 120, child: Text('Week 5 of 12', style: AppTheme.f(19))),
        ),
        const LineStop(id: 'w6', title: 'Week 6', time: 'longest 85 min'),
        const LineStop(id: 'race', title: 'Race day', time: 'Sunday, 14 February', icon: LookIcons.finish),
      ]),
  'line-hyrox': (context) => LineTrack(rowHeight: 45, leadWidth: 44, highlight: true, stops: [
        const LineStop(
            id: '1', lead: '5:52', title: 'Ski, 1,000 m', time: '4:48', look: LookIcons.ski, state: StopState.done, into: LineKind.run, line: LineKind.lift),
        LineStop(
            id: '2',
            lead: '6:05',
            title: 'Sled pull, 50 m',
            state: StopState.now,
            into: LineKind.run,
            line: LineKind.lift,
            body: Align(alignment: Alignment.centerLeft, child: Text('Sled pull, 50 m', style: AppTheme.f(17)))),
        const LineStop(id: '3', lead: '1 km', title: 'Burpee jumps, 80 m', look: LookIcons.jump, into: LineKind.run, line: LineKind.lift),
        const LineStop(id: '4', lead: '1 km', title: 'Wall balls, 100', look: LookIcons.wallball, into: LineKind.run, line: LineKind.lift),
      ]),
  'line-done': (context) => LineTrack(rowHeight: 33, stops: [
        _km(1, '6:20', bar: 0.35),
        _km(2, '6:12', bar: 0.7),
        _km(3, '6:08', bar: 0.87),
        _km(4, '6:05', bar: 1, best: true),
        _km(5, '6:20', bar: 0.35),
        const LineStop(id: 'finish', title: 'Finish, 200 m', time: '1:15', icon: LookIcons.finish, state: StopState.done),
      ]),

  'icons': (context) => Wrap(spacing: 14, runSpacing: 14, children: [
        for (final icon in LookIcons.all.values) LookIcon(icon, size: 40),
        for (final icon in LookIcons.all.values) LookIcon(icon, size: 20),
      ]),
};

const _sizes = [(393.0, 1.0), (320.0, 1.6)];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final out = Platform.environment['LOOK_OUT'];
  final only = Platform.environment['LOOK_ONLY']?.split(',');

  setUpAll(() async {
    setAppLanguage('en');
    await loadLookFonts();
  });

  for (final entry in lookGallery.entries) {
    if (only != null && !only.contains(entry.key)) continue;
    testWidgets('${entry.key} fits in both modes and sizes', (tester) async {
      final semantics = tester.ensureSemantics();
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      for (final (theme, mode) in [(AppTheme.dark, 'dark'), (AppTheme.light, 'light')]) {
        for (final (width, scale) in _sizes) {
          tester.view.physicalSize = Size(width, 4000) * 2;
          final key = GlobalKey();
          await tester.pumpWidget(MaterialApp(
            key: ValueKey('$mode$width'),
            debugShowCheckedModeBanner: false,
            theme: theme,
            home: Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
                child: Scaffold(
                  body: SingleChildScrollView(
                    child: RepaintBoundary(
                      key: key,
                      child: ColoredBox(
                        color: context.gc.bg,
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: SizedBox(width: double.infinity, child: Builder(builder: entry.value)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ));
          await tester.runAsync(() async {
            for (final image in tester.widgetList<Image>(find.byType(Image))) {
              await precacheImage(image.image, tester.element(find.byType(Scaffold)));
            }
          });
          for (var i = 0; i < 12; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          expect(tester.takeException(), isNull, reason: '${entry.key} $mode $width $scale');
          if (out != null) {
            await tester.runAsync(() async {
              final box = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
              final image = await box.toImage(pixelRatio: 2);
              final png = await image.toByteData(format: ui.ImageByteFormat.png);
              File('$out/${entry.key}-$mode-${width.toInt()}.png').writeAsBytesSync(png!.buffer.asUint8List());
            });
          }
        }
      }
      await tester.pumpWidget(const SizedBox());
      semantics.dispose();
    });
  }
}
