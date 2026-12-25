import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/load_picture.dart';
import 'package:gymmane/theme/ground_tone.dart';
import 'package:gymmane/widgets/look/big_face.dart';
import 'package:gymmane/widgets/look/laps.dart';
import 'package:gymmane/widgets/look/loads.dart';
import 'package:gymmane/widgets/look/run_line_chart.dart';
import 'package:gymmane/widgets/look/sign_card.dart';
import 'package:gymmane/widgets/look/thali.dart';

import 'look_parts_test.dart' show show;

const months = ['Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

ChartLine run([List<double?> v = const [2110, 2060, null, 1970, 1935, 1865]]) =>
    ChartLine(values: v, write: (s) => 'run ${s.round()}', lowIsGood: true, name: '5 km');

void main() {
  setUp(() => setAppLanguage('en'));

  group('load pictures', () {
    test('rice for beginners, auto-rickshaws from 800 kg', () {
      expect(loadPicture(0), isNull);
      expect(loadPicture(-5), isNull);
      expect(loadPicture(double.nan), isNull);
      (LoadThing, int, int) of(double kg) {
        final p = loadPicture(kg)!;
        return (p.thing, p.count, p.step);
      }

      expect(of(3), (LoadThing.rice, 1, 1));
      expect(of(300), (LoadThing.rice, 12, 1));
      expect(of(799), (LoadThing.rice, 32, 5));
      expect(of(800), (LoadThing.auto, 2, 1));
      expect(of(900), (LoadThing.auto, 2, 1));
      expect(of(48400), (LoadThing.auto, 120, 10));
    });

    test('never more than twelve pictures and never far from the truth', () {
      for (var kg = 1.0; kg < 5e7; kg *= 1.07) {
        final p = loadPicture(kg)!;
        expect(p.pictures.ceil(), inInclusiveRange(1, 12), reason: '$kg');
        final one = p.thing == LoadThing.auto ? kAutoKg : kRiceKg;
        if (kg >= 800) expect((p.count * one - kg).abs() / kg, lessThan(0.26), reason: '$kg');
        if (kg >= 8000) expect((p.count * one - kg).abs() / kg, lessThan(0.06), reason: '$kg');
      }
    });

    testWidgets('it says so in words and stays away when weight is hidden', (tester) async {
      final semantics = tester.ensureSemantics();
      await show(tester, const Loads(kg: 48400, amount: '48.4 tonnes', span: 'in 30 days'));
      expect(find.bySemanticsLabel('48.4 tonnes in 30 days. About as heavy as 120 auto-rickshaws. One picture stands for 10 of them.'), findsOneWidget);
      await show(tester, const Loads(kg: 25, amount: '25 kg'));
      expect(find.text('About as heavy as 1 big bag of rice.'), findsOneWidget);
      await show(tester, const Loads(kg: 48400, amount: '48.4 tonnes', hidden: true));
      expect(find.byType(Text), findsNothing);
      semantics.dispose();
    });
  });

  group('RunLineChart', () {
    Widget chart({ChartLine? line, void Function(int, int)? onOpen}) => Align(
          alignment: Alignment.topLeft,
          child: RunLineChart(labels: months, lines: [line ?? run()], said: 'Best 5 km', tone: GroundTone.track, onOpen: onOpen),
        );

    testWidgets('shows the first and the last value, faster is higher', (tester) async {
      await show(tester, chart());
      expect(find.text('run 2110'), findsOneWidget);
      expect(find.text('run 1865'), findsOneWidget);
      expect(tester.getCenter(find.text('run 1865')).dy, lessThan(tester.getCenter(find.text('run 2110')).dy));
      await show(tester, chart(line: run(const [1865, 1900, null, null, null, 2110])));
      expect(tester.getCenter(find.text('run 2110')).dy, greaterThan(tester.getCenter(find.text('run 1865')).dy));
    });

    testWidgets('a finger on the chart reads the nearest known value', (tester) async {
      await show(tester, chart());
      final gesture = await tester.startGesture(const Offset(140, 100));
      await gesture.moveBy(const Offset(-25, 0));
      await gesture.moveBy(const Offset(-10, 0));
      await tester.pump();
      expect(find.text('run 2060'), findsOneWidget);
      await gesture.moveTo(const Offset(255, 100));
      await tester.pump();
      expect(find.text('run 1970'), findsOneWidget);
      await gesture.up();
      await tester.pump();
      expect(find.text('run 1970'), findsNothing);
    });

    testWidgets('a tap opens that run', (tester) async {
      final opened = <(int, int)>[];
      await show(tester, chart(onOpen: (l, i) => opened.add((l, i))));
      await tester.tapAt(const Offset(367, 100));
      expect(opened, [(0, 5)]);
    });

    testWidgets('one value, no value and equal values are fine', (tester) async {
      for (final v in <List<double?>>[
        [null, null, null, null, null, 1865],
        [1865, null, null, null, null, null],
        [null, null, null, null, null, null],
        [1865, 1865, 1865, 1865, 1865, 1865],
      ]) {
        await show(tester, chart(line: run(v)));
        expect(tester.takeException(), isNull, reason: '$v');
      }
    });

    testWidgets('it can be read step by step', (tester) async {
      final semantics = tester.ensureSemantics();
      await show(tester, chart());
      final node = find.semantics.byLabel('Best 5 km');
      tester.semantics.increase(node);
      await tester.pump();
      expect(node.evaluate().single.value, 'Jul, 5 km run 2110');
      tester.semantics.increase(node);
      await tester.pump();
      tester.semantics.increase(node);
      await tester.pump();
      expect(node.evaluate().single.value, 'Oct, 5 km run 1970');
      tester.semantics.decrease(node);
      await tester.pump();
      expect(node.evaluate().single.value, 'Aug, 5 km run 2060');
      semantics.dispose();
    });
  });

  group('Laps', () {
    int painted(WidgetTester tester) =>
        tester.widgetList<CustomPaint>(find.descendant(of: find.byType(Laps), matching: find.byType(CustomPaint))).length;

    testWidgets('one oval for each week, never more than twelve places', (tester) async {
      await show(tester, const Laps(weeks: 3, share: 0.5, title: '3 weeks'));
      expect(painted(tester), 4);
      await show(tester, const Laps(weeks: 3, share: 1, title: '3 weeks'));
      expect(painted(tester), 3);
      await show(tester, const Laps(weeks: 43, share: 1, title: '43 weeks'));
      expect(painted(tester), 11);
      expect(find.text('+32'), findsOneWidget);
      await show(tester, const Laps(weeks: 0, share: 0, title: 'First week'));
      expect(painted(tester), 1);
      await tester.pumpAndSettle();
    });

    testWidgets('the lap closes in a moment, or at once without motion', (tester) async {
      await show(tester, const Laps(weeks: 1, share: 0.5, title: 'a'));
      await tester.pumpAndSettle();
      await show(tester, const Laps(weeks: 2, share: 1, title: 'a'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.hasRunningAnimations, isTrue);
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.hasRunningAnimations, isFalse);
      await show(tester, const Laps(weeks: 1, share: 0.5, title: 'a'), still: true);
      await tester.pump();
      expect(tester.hasRunningAnimations, isFalse);
    });
  });

  group('Thali', () {
    ThaliFood food(int i, [ThaliKind kind = ThaliKind.bowl]) => ThaliFood(id: i, name: 'food $i', kind: kind);

    test('no two places on the plate touch and none leaves it', () {
      for (final MapEntry(:key, :value) in kThaliSpots.entries) {
        expect(value, hasLength(key));
        final all = [...value, kThaliAdd];
        for (final a in all) {
          expect(Offset(a.x, a.y).distance + a.size / 2, lessThanOrEqualTo(115), reason: '$key ${a.x},${a.y}');
          for (final b in all) {
            if (identical(a, b)) continue;
            expect(Offset(a.x - b.x, a.y - b.y).distance, greaterThanOrEqualTo((a.size + b.size) / 2 - 1),
                reason: '$key ${a.x},${a.y} ${b.x},${b.y}');
          }
        }
      }
    });

    testWidgets('every food can be tapped, the rest is a number', (tester) async {
      final semantics = tester.ensureSemantics();
      final taps = <String>[];
      await show(
        tester,
        Thali(
          foods: [for (var i = 0; i < 10; i++) food(i)],
          onFood: (f) => taps.add(f.name),
          onAdd: () => taps.add('add'),
          addSaid: 'Add food',
          moreSaid: (n) => '$n more foods',
          onMore: () => taps.add('more'),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.tap(find.bySemanticsLabel('food $i'));
      }
      await tester.tap(find.bySemanticsLabel('Add food'));
      await tester.tap(find.bySemanticsLabel('4 more foods'));
      expect(taps, ['food 0', 'food 1', 'food 2', 'food 3', 'food 4', 'food 5', 'add', 'more']);
      expect(find.text('+4'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('a pale suggestion becomes solid', (tester) async {
      double solid() => tester.widget<Opacity>(find.byType(Opacity).first).opacity;
      await show(tester, Thali(foods: [food(1)], pale: true));
      expect(solid(), closeTo(0.42, 0.001));
      await show(tester, Thali(foods: [food(1)]));
      await tester.pumpAndSettle();
      expect(solid(), 1);
    });

    testWidgets('bread lies in front, a glass stands beside the plate', (tester) async {
      final semantics = tester.ensureSemantics();
      await show(tester, Thali(foods: [food(1), food(2, ThaliKind.beside), food(3, ThaliKind.bread)]));
      Offset at(int i) => tester.getCenter(find.bySemanticsLabel('food $i'));
      expect(at(3).dy, greaterThan(at(1).dy));
      expect(at(2).dx, greaterThan(at(1).dx + 100));
      semantics.dispose();
    });
  });

  testWidgets('the face changes in a moment and can be heard', (tester) async {
    final semantics = tester.ensureSemantics();
    await show(tester, const BigFace(1, label: 'Awful'));
    await show(tester, const BigFace(5, label: 'Great'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.hasRunningAnimations, isFalse);
    expect(find.bySemanticsLabel('Great'), findsOneWidget);
    await show(tester, const BigFace(null), still: true);
    await show(tester, const BigFace(3), still: true);
    await tester.pump();
    expect(tester.hasRunningAnimations, isFalse);
    semantics.dispose();
  });

  testWidgets('a sign can be tapped', (tester) async {
    var taps = 0;
    await show(tester, SignCard(onTap: () => taps++, child: const Text('Banana')));
    await tester.tap(find.text('Banana'));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });
}
