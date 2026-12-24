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

final Map<String, WidgetBuilder> lookGallery = {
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
