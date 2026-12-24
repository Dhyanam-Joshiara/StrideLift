import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/widgets/liquid_notch.dart';

Future<void> loadFonts() async {
  final manifest = jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
  for (final f in manifest) {
    final loader = FontLoader(f['family'] as String);
    for (final a in f['fonts'] as List) {
      loader.addFont(rootBundle.load(a['asset'] as String));
    }
    await loader.load();
  }
}

void main() {
  for (final size in const [Size(320, 640), Size(360, 780)]) {
    testWidgets('long messages wrap and are never cut at ${size.width}', (tester) async {
      await tester.runAsync(loadFonts);
      setAppLanguage('en');
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      late BuildContext context;
      await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (c) {
        context = c;
        return const SizedBox();
      }))));
      final messages = [
        t.partOffToast,
        t.typedRange('0 kg', '500 kg'),
        t.bkFailedNow,
        t.supersetHint,
        t.aiStepAsk,
        t.gymPassNotFound,
        t.importUnknownFormat,
      ];
      final cut = <String>[];
      for (final message in messages) {
        for (final action in [null, t.undo]) {
          showNotchToast(context, message, icon: Icons.check, action: action, sound: false);
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 700));
          final text = tester.renderObject<RenderParagraph>(find.text(message));
          if (text.didExceedMaxLines) cut.add('$message (${action ?? 'no action'})');
          final pill = tester.getRect(find.ancestor(of: find.text(message), matching: find.byType(FittedBox)).first);
          final shown = tester.getRect(find.text(message));
          if (shown.top < pill.top - 0.5 || shown.bottom > pill.bottom + 0.5) cut.add('$message leaves the pill');
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
          await tester.pumpWidget(MaterialApp(home: Scaffold(body: Builder(builder: (c) {
            context = c;
            return const SizedBox();
          }))));
        }
      }
      expect(cut, isEmpty);
    });
  }
}
