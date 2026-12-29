import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/theme/ground_tone.dart';
import 'package:gymmane/widgets/look/bib_card.dart';
import 'package:gymmane/widgets/look/big_clock.dart';
import 'package:gymmane/widgets/look/ground.dart';
import 'package:gymmane/widgets/look/lanes.dart';
import 'package:gymmane/widgets/look/look_icon.dart';
import 'package:gymmane/widgets/look/look_kit.dart';
import 'package:gymmane/widgets/look/week_lines.dart';

Future<void> show(WidgetTester tester, Widget child, {bool still = false, double scale = 1, Size size = const Size(393, 852)}) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  return tester.pumpWidget(MaterialApp(
    theme: AppTheme.dark,
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: still, textScaler: TextScaler.linear(scale)),
        child: Scaffold(body: child),
      ),
    ),
  ));
}

void main() {
  setUp(() => setAppLanguage('en'));

  group('Ground', () {
    testWidgets('the small header appears only after the coloured part has gone', (tester) async {
      await show(
        tester,
        const Ground(
          tone: GroundTone.track,
          pinned: 'Thursday, 24 December',
          top: SizedBox(height: 200, child: Text('Morning, Asha')),
          sheet: SizedBox(height: 2000),
        ),
        still: true,
      );
      double shown() => tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;
      expect(shown(), 0);
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -100));
      await tester.pump();
      expect(shown(), 0);
      await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -200));
      await tester.pump();
      expect(shown(), 1);
    });

    testWidgets('a page that does not scroll gives the sheet the rest of the height', (tester) async {
      await show(
        tester,
        Ground(
          tone: GroundTone.bib,
          scrolls: false,
          sheetPadding: EdgeInsets.zero,
          top: const SizedBox(height: 172),
          sheet: LayoutBuilder(builder: (context, box) => Text('${box.maxHeight.round()}')),
          bar: const SizedBox(height: 77),
        ),
      );
      expect(find.text('${852 - 200 - 100}'), findsOneWidget);
    });

    testWidgets('its round buttons are 44 and speak', (tester) async {
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await show(tester,
          Center(child: GroundButton(tone: GroundTone.leaf, label: 'Goal', look: LookIcons.target, onTap: () => taps++)));
      expect(tester.getSize(find.byType(GroundButton)), const Size(44, 44));
      await tester.tap(find.bySemanticsLabel('Goal'));
      expect(taps, 1);
      semantics.dispose();
    });
  });

  group('BibCard', () {
    testWidgets('stands straight, says its number once and starts', (tester) async {
      final semantics = tester.ensureSemantics();
      final taps = <String>[];
      await show(
        tester,
        Center(
          child: BibCard(
            number: 38,
            kicker: 'Your 38th workout',
            title: 'Chest and arms',
            detail: '6 exercises, 35 min',
            action: 'Start',
            onAction: () => taps.add('start'),
            links: [BibLink('Change', () => taps.add('change')), BibLink('More', () => taps.add('more'))],
          ),
        ),
      );
      expect(find.descendant(of: find.byType(BibCard), matching: find.byType(RotationTransition)), findsNothing);
      for (final t in tester.widgetList<Transform>(find.descendant(of: find.byType(BibCard), matching: find.byType(Transform)))) {
        expect(t.transform.entry(0, 1), 0);
      }
      expect(find.text('38'), findsOneWidget);
      expect(find.bySemanticsLabel('38'), findsNothing);
      for (final word in ['Start', 'Change', 'More']) {
        await tester.tap(find.text(word));
        expect(tester.getSize(find.ancestor(of: find.text(word), matching: find.byType(Container)).first).height,
            greaterThanOrEqualTo(44));
      }
      await tester.pumpAndSettle();
      expect(taps, ['start', 'change', 'more']);
      semantics.dispose();
    });

    testWidgets('longer numbers get smaller, a free day has none', (tester) async {
      double size(String n) => tester.widget<Text>(find.text(n)).style!.fontSize!;
      final sizes = <double>[];
      for (final n in [1, 38, 128, 1048, 10482]) {
        await show(tester, BibCard(number: n, title: 'Legs', action: 'Start', onAction: () {}));
        sizes.add(size('$n'));
        expect(tester.takeException(), isNull);
      }
      expect(sizes, [84, 84, 62, 46, 46]);
      await show(tester, BibCard(title: 'Free day', action: 'Train anyway', quiet: true, onAction: () {}));
      expect(find.textContaining(RegExp(r'^\d+$')), findsNothing);
    });

    testWidgets('on a small phone with large text only number and title stay', (tester) async {
      await show(
          tester,
          BibCard(
              number: 38, kicker: 'Your 38th workout', title: 'Chest and arms', detail: '6 exercises', action: 'Start', onAction: () {}),
          scale: 1.6,
          size: const Size(320, 640));
      expect(find.text('Your 38th workout'), findsNothing);
      expect(find.text('6 exercises'), findsNothing);
      expect(find.text('Chest and arms'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  group('WeekLines', () {
    List<WeekLineDay> days({DayStop lift = DayStop.none, DayStop run = DayStop.none}) => [
          for (var i = 0; i < 7; i++)
            WeekLineDay('MTWTFSS'[i], said: 'Day $i', stops: [
              WeekStop(i == 2 ? lift : DayStop.none),
              WeekStop(i == 2 ? run : DayStop.none),
            ]),
        ];
    const gym = WeekLine('gym', look: LookIcons.barbell, gym: true);
    const run = WeekLine('run', look: LookIcons.shoe);

    testWidgets('every day can be tapped and heard, the title too', (tester) async {
      final semantics = tester.ensureSemantics();
      final tapped = <int>[];
      var title = 0;
      await show(tester, Center(child: WeekLines(title: 'This week', lines: const [gym, run], days: days(), today: 3, todayWord: 'Today', onDay: tapped.add, onTitle: () => title++)));
      for (var i = 0; i < 7; i++) {
        await tester.tap(find.bySemanticsLabel('Day $i'));
      }
      await tester.tap(find.text('This week'));
      expect(tapped, [0, 1, 2, 3, 4, 5, 6]);
      expect(title, 1);
      expect(find.text('Today'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('each more line needs the same room again', (tester) async {
      Future<double> tall(List<WeekLine> lines) async {
        await show(tester, Center(child: WeekLines(title: 'This week', lines: lines, days: days(lift: DayStop.done, run: DayStop.done))));
        return tester.getSize(find.byType(WeekLines)).height;
      }

      const more = WeekLine('more', more: true);
      final both = await tall([gym, run]);
      expect(await tall([gym]), both - 40);
      expect(await tall([gym, run, more]), both + 40);
      expect(await tall([gym, run, run, more]), both + 80);
      expect(both, inInclusiveRange(145, 170));
    });
  });

  group('Lanes', () {
    List<Lane> lanes(int done, {VoidCallback? tap}) => [
          for (var i = 1; i <= 4; i++)
            Lane(
                id: i,
                number: '$i',
                text: 'set $i',
                onTap: tap,
                state: i <= done ? LaneState.done : (i == done + 1 ? LaneState.now : LaneState.open)),
        ];

    testWidgets('a finished set fills red from the left', (tester) async {
      await show(tester, SingleChildScrollView(child: Lanes(lanes: lanes(1))));
      double red() => tester.getSize(find.descendant(of: find.byType(LaneRow).at(1), matching: find.byWidgetPredicate((w) => w is ColoredBox && w.color == kTartanDeep))).width;
      expect(red(), 0);
      await show(tester, SingleChildScrollView(child: Lanes(lanes: lanes(2))));
      await tester.pump(const Duration(milliseconds: 80));
      expect(red(), inExclusiveRange(1, 392));
      await tester.pump(const Duration(milliseconds: 200));
      expect(red(), 393);
    });

    testWidgets('they speak and open', (tester) async {
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await show(tester, SingleChildScrollView(child: Lanes(lanes: lanes(1, tap: () => taps++))));
      expect(find.bySemanticsLabel('1, set 1, done'), findsOneWidget);
      expect(find.bySemanticsLabel('2, set 2, now'), findsOneWidget);
      await tester.tap(find.text('set 3'));
      expect(taps, 1);
      semantics.dispose();
    });

    testWidgets('finished sets fold only on a small phone with large text', (tester) async {
      Widget page() => SingleChildScrollView(child: Lanes(lanes: lanes(2), folded: (_) => 'sets done'));
      await show(tester, page(), size: const Size(320, 640));
      expect(find.text('sets done'), findsNothing);
      await show(tester, page(), size: const Size(320, 640), scale: 1.6);
      await tester.pumpAndSettle();
      expect(find.text('set 1'), findsNothing);
      await tester.tap(find.text('sets done'));
      await tester.pumpAndSettle();
      expect(find.text('set 1'), findsOneWidget);
    });

    testWidgets('steppers are 48 wide and stop at the end', (tester) async {
      final semantics = tester.ensureSemantics();
      var less = 0, typed = 0;
      await show(
          tester,
          LaneSteppers(
            LaneStepper(value: '8', unit: 'reps', less: 'Less reps', more: 'More reps', onLess: () => less++, onMore: null, onType: () => typed++),
            LaneStepper(value: '7.5', unit: 'kg', less: 'Less weight', more: 'More weight', onLess: () {}, onMore: () {}),
          ));
      expect(tester.getSize(find.bySemanticsLabel('Less reps')).width, greaterThanOrEqualTo(48));
      await tester.tap(find.bySemanticsLabel('Less reps'));
      await tester.tap(find.bySemanticsLabel('8 reps'));
      expect((less, typed), (1, 1));
      semantics.dispose();
    });
  });

  group('BigClock', () {
    testWidgets('the runner stands at the share of the rest', (tester) async {
      double x() => tester.getTopLeft(find.byType(LookIcon)).dx;
      await show(tester, const BigClock(label: 'Rest', time: '1:28', share: 0), still: true);
      final start = x();
      await show(tester, const BigClock(label: 'Rest', time: '0:00', share: 1), still: true);
      await tester.pump();
      expect(x() - start, closeTo(393 - 28, 0.5));
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('its buttons and the clock itself can be tapped', (tester) async {
      final semantics = tester.ensureSemantics();
      final taps = <String>[];
      await show(
          tester,
          BigClock(label: 'Rest', time: '1:28', share: 0.3, onTap: () => taps.add('edit'), buttons: [
            ClockButton('-15', '15 seconds less', () => taps.add('less')),
            ClockButton('+15', '15 seconds more', () => taps.add('more')),
            ClockButton('Skip', 'Skip the rest', () => taps.add('skip')),
          ]));
      for (final said in ['Rest, 1:28', '15 seconds less', '15 seconds more', 'Skip the rest']) {
        await tester.tap(find.bySemanticsLabel(said));
      }
      await tester.pumpAndSettle();
      expect(taps, ['edit', 'less', 'more', 'skip']);
      semantics.dispose();
    });

    testWidgets('without a rest it only says whose turn it is', (tester) async {
      await show(tester, const BigClock(label: 'Your turn', time: 'Set 1', aside: Text('40 kg, 8 reps')));
      expect(find.byType(LookIcon), findsNothing);
      expect(tester.getTopRight(find.text('40 kg, 8 reps')).dx, closeTo(393, 1));
    });
  });

  testWidgets('a long title gets smaller before it takes a third line, and is never cut', (tester) async {
    const style = TextStyle(fontSize: 20);
    double size() => tester.widget<Text>(find.byType(Text)).style!.fontSize!;
    await show(tester, const SizedBox(width: 200, child: FitTitle('Legs', style: style)));
    expect(size(), 20);
    await show(tester, const SizedBox(width: 200, child: FitTitle('Shoulders back and core', style: style)));
    expect(size(), lessThan(20));
    expect(tester.widget<Text>(find.byType(Text)).maxLines, isNull);
  });
}
