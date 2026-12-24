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
import 'package:gymmane/widgets/look/line_track.dart';
import 'package:gymmane/widgets/look/look_icon.dart';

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

final Map<String, WidgetBuilder> lookGallery = {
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
