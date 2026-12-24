import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/look/line_track.dart';

LineStop km(int n, StopState state) => LineStop(id: 'km$n', title: 'km $n', time: state == StopState.done ? '6:0${n % 10}' : '', state: state);

List<LineStop> run(int done, [int coming = 2]) => [
      for (var i = 1; i <= done; i++) km(i, StopState.done),
      const LineStop(id: 'now', title: 'You are here', state: StopState.now),
      for (var i = 1; i <= coming; i++) km(done + i, StopState.open),
    ];

LineStop folded(List<LineStop> older) =>
    LineStop(id: 'older', title: 'km 1 to ${older.length}', time: '1:51:08', state: StopState.done);

class _Counter extends CustomPainter {
  int painted = 0;

  @override
  void paint(Canvas canvas, Size size) => painted++;

  @override
  bool shouldRepaint(_Counter old) => false;
}

void main() {
  setUp(() => setAppLanguage('en'));

  Future<void> show(WidgetTester tester, Widget child, {bool still = false, TextDirection? side}) => tester.pumpWidget(MaterialApp(
        theme: AppTheme.dark,
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: still),
            child: Directionality(textDirection: side ?? TextDirection.ltr, child: Scaffold(body: child)),
          ),
        ),
      ));

  testWidgets('a second of a long run touches only the row you are in', (tester) async {
    final now = ValueNotifier(const LineNow(at: 0.2, time: '1:00'));
    final ink = _Counter();
    final stops = [
      LineStop(id: 'count', title: 'km 0', state: StopState.done, body: CustomPaint(painter: ink, size: const Size(40, 40))),
      ...run(40),
    ];
    await show(tester, SingleChildScrollView(child: LineTrack(stops: stops, now: now)));
    expect(ink.painted, greaterThan(0));
    ink.painted = 0;
    final built = <Type, int>{};
    debugOnRebuildDirtyWidget = (e, _) => built.update(e.widget.runtimeType, (n) => n + 1, ifAbsent: () => 1);
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    for (var s = 1; s <= 20; s++) {
      now.value = LineNow(at: 0.2 + s * 0.01, time: '1:${s.toString().padLeft(2, '0')}');
      await tester.pump(const Duration(seconds: 1));
    }
    debugOnRebuildDirtyWidget = null;
    expect(ink.painted, 0);
    expect(built.keys.map((t) => '$t'), isNot(contains('_LineRow')));
    expect(find.text('1:20'), findsOneWidget);
  });

  testWidgets('a parent that rebuilds with the same stops does not build the rows again', (tester) async {
    final now = ValueNotifier(const LineNow());
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(41, 0), now: now)));
    var rows = 0;
    debugOnRebuildDirtyWidget = (e, _) => rows += '${e.widget.runtimeType}' == '_LineRow' ? 1 : 0;
    addTearDown(() => debugOnRebuildDirtyWidget = null);
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(41, 0), now: now)));
    debugOnRebuildDirtyWidget = null;
    expect(rows, 0);
  });

  testWidgets('you move down the row and a new kilometre does not run backwards', (tester) async {
    final now = ValueNotifier(const LineNow(at: 0.1));
    double y() => tester.getCenter(find.text('You are here')).dy;
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(2), now: now)));
    final start = y();
    now.value = const LineNow(at: 0.55);
    await tester.pump();
    expect(y(), closeTo(start, 0.5));
    await tester.pump(const Duration(milliseconds: 150));
    expect(y(), greaterThan(start + 5));
    await tester.pump(const Duration(milliseconds: 400));
    final end = y();
    now.value = const LineNow(at: 0.02);
    await tester.pump();
    expect(y(), lessThan(end - 30));
  });

  testWidgets('without motion everything stands in its place at once', (tester) async {
    final now = ValueNotifier(const LineNow(at: 0.1));
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(2), now: now)), still: true);
    now.value = const LineNow(at: 0.4);
    await tester.pump();
    final y = tester.getCenter(find.text('You are here')).dy;
    await tester.pump(const Duration(seconds: 1));
    expect(tester.getCenter(find.text('You are here')).dy, y);
    expect(tester.hasRunningAnimations, isFalse);
  });

  testWidgets('older kilometres fold, open on a tap and fold again after six seconds', (tester) async {
    tester.view.physicalSize = const Size(393, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final now = ValueNotifier(const LineNow());
    await show(tester, LineTrackView(stops: run(42), now: now, folded: folded));
    await tester.pumpAndSettle();
    expect(find.text('km 1 to 39'), findsOneWidget);
    expect(find.text('km 39'), findsNothing);
    expect(find.text('km 40'), findsOneWidget);
    await tester.tap(find.text('km 1 to 39'));
    await tester.pump();
    expect(find.text('km 39'), findsOneWidget);
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, -900));
    await tester.pump(const Duration(seconds: 5));
    expect(find.text('km 5'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('km 5'), findsNothing);
    expect(tester.getCenter(find.text('You are here')).dy, inInclusiveRange(100, 400));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('pulling down at the top shows the older kilometres', (tester) async {
    await show(tester, LineTrackView(stops: run(9), now: ValueNotifier(const LineNow()), folded: folded));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 120));
    await tester.pump();
    expect(find.text('km 2'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('two finished kilometres stay as they are', (tester) async {
    await show(tester, LineTrackView(stops: run(4), now: ValueNotifier(const LineNow()), folded: folded));
    expect(find.text('km 1'), findsOneWidget);
  });

  testWidgets('it can be heard stop by stop', (tester) async {
    final semantics = tester.ensureSemantics();
    final now = ValueNotifier(const LineNow(time: '2:26', below: '6:05 per km, faster'));
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(3), now: now, label: '3.4 kilometres')));
    expect(find.bySemanticsLabel('3.4 kilometres'), findsOneWidget);
    expect(find.bySemanticsLabel('km 3, 6:03, done'), findsOneWidget);
    expect(find.bySemanticsLabel('now, You are here, 2:26, 6:05 per km, faster'), findsOneWidget);
    expect(find.bySemanticsLabel('km 5, to come'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('sets can carry their own controls', (tester) async {
    var taps = 0;
    await show(
        tester,
        SingleChildScrollView(
          child: LineTrack(stops: [
            const LineStop(id: 's1', title: 'Set 1', line: LineKind.lift, state: StopState.done),
            LineStop(
                id: 's2',
                title: 'Set 2',
                line: LineKind.lift,
                state: StopState.now,
                body: TextButton(onPressed: () => taps++, child: const Text('More'))),
            const LineStop(id: 's3', title: 'Set 3', line: LineKind.lift),
          ]),
        ));
    await tester.tap(find.text('More'));
    expect(taps, 1);
  });

  testWidgets('right to left puts the line on the right', (tester) async {
    await show(tester, SingleChildScrollView(child: LineTrack(stops: run(2), now: ValueNotifier(const LineNow()))), side: TextDirection.rtl);
    expect(tester.getTopRight(find.text('km 1')).dx, closeTo(tester.getSize(find.byType(Scaffold)).width - 48, 1));
    expect(tester.takeException(), isNull);
  });
}
