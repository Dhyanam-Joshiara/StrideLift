import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/motivation.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/motivation_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.gamification = false;
    fit.setLanguage('en');
    Motivation.instance.clock = DateTime.now;
    Motivation.instance.askPermission = null;
  });

  final monday = DateTime(2026, 3, 2);
  final morning = DateTime(2026, 3, 2, 7);
  DateTime day(int by) => shiftDays(monday, by);

  MotivationSnapshot snap({
    DateTime? now,
    String every = 'daily',
    int minute = kNudgeDefaultMin,
    Set<NudgeTopic>? topics,
    Set<DateTime>? trained,
    String? Function(DateTime)? off,
    bool Function(DateTime)? rest,
    List<int> Function(DateTime)? reminders,
    Map<String, DateTime>? used,
    DateTime? delivered,
    int streak = 0,
    double? slept,
  }) =>
      MotivationSnapshot(
        now: now ?? morning,
        every: every,
        minute: minute,
        topics: topics,
        trained: trained,
        dayOff: off,
        restDay: rest,
        trainReminders: reminders,
        used: used,
        delivered: delivered,
        streak: streak,
        sleptHours: slept,
      );

  bool isBye(Nudge n) => n.kind == NudgeKind.farewell;

  group('planner', () {
    test('two weeks, one a day, then one friendly goodbye', () {
      final plan = planNudges(snap());
      expect(plan, hasLength(15));
      expect({for (final n in plan) dayOf(n.at)}, hasLength(15));
      expect(plan.where(isBye).single, plan.last);
      expect(dayOf(plan.last.at), day(14));
      expect({for (final n in plan) (n.at.hour, n.at.minute)}, {(9, 30)});
    });

    test('quiet hours hold whatever time is asked for', () {
      for (final minute in [0, 6 * 60, 22 * 60, 23 * 60 + 59]) {
        for (final n in planNudges(snap(minute: minute, now: DateTime(2026, 3, 1, 1)))) {
          final m = n.at.hour * 60 + n.at.minute;
          expect(m, inInclusiveRange(8 * 60, 21 * 60 + 29));
        }
      }
      expect(defaultNudgeMinute(null), 9 * 60 + 30);
      expect(defaultNudgeMinute(18 * 60), 17 * 60 + 15);
      expect(defaultNudgeMinute(6 * 60), 8 * 60);
      expect(defaultNudgeMinute(23 * 60), 21 * 60);
    });

    test('each pace over 30 days, however often the app is opened', () {
      for (final (every, wanted) in [('daily', 30), ('two', 15), ('twice', 9), ('weekly', 4)]) {
        final sent = <DateTime>{};
        final used = <String, DateTime>{};
        for (var i = 0; i < 30; i++) {
          final plan = planNudges(snap(now: DateTime(2026, 3, 2 + i, 7), every: every, used: {...used}));
          final today = plan.where((n) => dayOf(n.at) == day(i) && !isBye(n));
          expect(today.length, lessThan(2));
          for (final n in today) {
            sent.add(day(i));
            used[n.lineId] = day(i);
          }
        }
        expect(sent.length, inInclusiveRange(wanted - 1, wanted + 1), reason: every);
      }
    });

    test('nothing repeats within 60 days', () {
      final used = <String, DateTime>{};
      var sent = 0;
      for (var i = 0; i < 120; i++) {
        final plan = planNudges(snap(now: DateTime(2026, 3, 2 + i, 7), used: {...used}));
        for (final n in plan.where((n) => dayOf(n.at) == day(i))) {
          final last = used[n.lineId];
          if (last != null) expect(dayNumber(day(i)) - dayNumber(last), greaterThanOrEqualTo(60), reason: n.lineId);
          used[n.lineId] = day(i);
          sent++;
        }
      }
      expect(sent, 120);
    });

    test('sick, injury and travel days are silent, a time already sent is not sent again', () {
      final off = {day(1): 'sick', day(2): 'injury', day(3): 'travel'};
      final days = [for (final n in planNudges(snap(off: (d) => off[d]))) dayOf(n.at)];
      expect(days, isNot(anyElement(isIn(off.keys))));
      expect(days, contains(day(4)));
      expect([for (final n in planNudges(snap(delivered: monday))) dayOf(n.at)], isNot(contains(monday)));
      expect([for (final n in planNudges(snap(now: DateTime(2026, 3, 2, 12)))) dayOf(n.at)], isNot(contains(monday)));
    });

    test('a training reminder within two hours wins', () {
      final near = planNudges(snap(reminders: (d) => d.weekday.isOdd ? [11 * 60 + 30] : [11 * 60 + 31]));
      expect(near.where((n) => dayOf(n.at).weekday.isOdd), isEmpty);
      expect(near.where((n) => dayOf(n.at).weekday.isEven), isNotEmpty);
    });

    test('a planned rest day praises resting and never pushes training', () {
      final plan = planNudges(snap(rest: (d) => true)).where((n) => !isBye(n)).toList();
      expect(plan.first.kind, NudgeKind.restDay);
      expect(plan.where((n) => n.lineId.startsWith('train')), isEmpty);
      expect(plan.where((n) => n.kind == NudgeKind.restDay).length, 2);
    });

    test('after a workout only a small win, or nothing', () {
      final first = planNudges(snap(trained: {monday})).first;
      expect((dayOf(first.at), first.kind), (monday, NudgeKind.didToday));
      final quiet = planNudges(snap(trained: {monday}, topics: {NudgeTopic.train, NudgeTopic.food}));
      expect(dayOf(quiet.first.at), day(1));
    });

    test('a break is welcomed back warmly, about once a week', () {
      final plan = planNudges(snap(trained: {day(-10)}, topics: {NudgeTopic.train}));
      expect(plan.first.kind, NudgeKind.back);
      expect(plan.where((n) => n.kind == NudgeKind.back).length, 2);
    });

    test('streaks, the weekly goal and short sleep speak first', () {
      expect(planNudges(snap(streak: 4, trained: {day(-1)}, now: DateTime(2026, 3, 2, 7))).first.body, isNotEmpty);
      final goal = planNudges(snap(
          now: DateTime(2026, 3, 4, 7), trained: {day(0), day(1)}, topics: {NudgeTopic.train}));
      expect(goal.first.kind, NudgeKind.oneLeft);
      final streak = planNudges(snap(
          now: DateTime(2026, 3, 4, 7), trained: {day(1)}, streak: 5, topics: {NudgeTopic.train}));
      expect((streak.first.kind, streak.first.body.contains('5')), (NudgeKind.streak, true));
      expect(planNudges(snap(slept: 4.5)).first.kind, NudgeKind.shortSleep);
      expect(planNudges(snap(slept: 4.5)).where((n) => n.kind == NudgeKind.shortSleep).length, 1);
    });

    test('topics that are off stay off', () {
      for (final topic in NudgeTopic.values) {
        for (final n in planNudges(snap(topics: {topic})).where((n) => !isBye(n))) {
          expect(n.lineId, startsWith(topic.name));
        }
      }
    });
  });

  test('every line is short, kind and original', () {
    final banned = RegExp(
        r'\b(lazy|excuses?|fail|failed|failure|fat|skinny|guilt|shame|burn|calories?|weight loss|slim)\b|—|–|!',
        caseSensitive: false);
    final all = [for (final l in kGeneralNudges.values) ...l, for (final l in kSituationNudges.values) ...l];
    expect(all.length, greaterThanOrEqualTo(90));
    expect({for (final l in all) l.id}, hasLength(all.length));
    final bodies = <String>{};
    for (final l in all) {
      final title = l.title(), body = l.body('12');
      expect(title.length, lessThan(40), reason: title);
      expect(body.length, lessThan(110), reason: body);
      expect(banned.hasMatch('$title $body'), isFalse, reason: '$title $body');
      bodies.add(body);
    }
    expect(bodies, hasLength(all.length));
    for (var i = 0; i < 60; i++) {
      expect(dayLineFor(day(i)).length, inInclusiveRange(1, kDayLineMax));
    }
    expect(dayLineFor(monday), dayLineFor(monday));
    expect(dayLineFor(monday), isNot(dayLineFor(day(1))));
  });

  group('settings', () {
    test('off until asked, saved, restored and reset', () {
      expect((fit.nudgesOn, fit.nudgeAsked, fit.dayLineOn), (false, false, true));
      fit.setNudges(true);
      fit.setNudgeEvery('twice');
      fit.setNudgeTime(23 * 60);
      fit.toggleNudgeTopic(NudgeTopic.food);
      fit.toggleDayLine();
      final saved = fit.toJson();
      fit.persistNow();
      fit.resetAllData();
      expect((fit.nudgesOn, fit.nudgeAsked, fit.nudgeMin, fit.nudgeTopics.length), (false, false, null, 4));
      expect(fit.tryApplyBackup(saved), isTrue);
      expect((fit.nudgesOn, fit.nudgeAsked, fit.nudgeEvery, fit.nudgeMin, fit.dayLineOn),
          (true, true, 'twice', 21 * 60, false));
      expect(fit.nudgeTopics, isNot(contains(NudgeTopic.food)));
      fit.persistNow();
      fit.loadFromStore();
      expect(fit.nudgeEvery, 'twice');
      fit.tryApplyBackup(Map.of(saved)..remove('motivation'));
      expect(fit.nudgeEvery, 'twice');
    });

    test('the last topic cannot be switched off', () {
      for (final topic in NudgeTopic.values) {
        fit.toggleNudgeTopic(topic);
      }
      expect(fit.nudgeTopics, hasLength(1));
    });

    test('what was delivered is remembered and not sent twice in a day', () async {
      Motivation.instance.clock = () => morning;
      fit.setNudges(true);
      await Motivation.instance.settled;
      final first = Motivation.instance.plan().first;
      expect(dayOf(first.at), monday);
      Motivation.instance.clock = () => DateTime(2026, 3, 2, 10);
      fit.setNudgeTime(15 * 60);
      await Motivation.instance.settled;
      final next = Motivation.instance.plan().first;
      expect(dayOf(next.at), day(1));
      expect(next.lineId, isNot(first.lineId));
    });

    test('the real app state feeds the planner', () {
      final at = DateTime.now().subtract(const Duration(days: 9));
      fit.sessions.add(LoggedSession(at, 1800, [
        LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)]),
      ]));
      fit.setNudges(true);
      final s = snapshotOf(fit, DateTime.now());
      expect(s.lastTrained, dayOf(s.trained.single));
      expect(planNudges(s), isNotEmpty);
      fit.setNudgeTime(s.minute);
      fit.setTrainReminder(s.minute);
      expect(planNudges(snapshotOf(fit, DateTime.now())).where((n) => !isBye(n)), isEmpty);
    });

    test('tapping only reacts to its own notifications', () {
      expect(Motivation.pageOf('mot:wellness'), 'wellness');
      expect(Motivation.pageOf('supp:1;2'), isNull);
      expect(Motivation.pageOf(null), isNull);
    });
  });

  for (final (size, scale) in [(const Size(320, 640), 1.0), (const Size(320, 640), 1.3), (const Size(360, 780), 1.3)]) {
    testWidgets('ask card, day line and sheet at ${size.width} x$scale', (tester) async {
      tester.view
        ..physicalSize = size
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(() {
        tester.view.reset();
        tester.platformDispatcher.clearAllTestValues();
      });
      var allow = false;
      Motivation.instance.askPermission = () async => allow;
      Future<void> settle() async {
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 200));
        }
        expect(tester.takeException(), isNull);
      }

      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f);
        await settle();
        await tester.tap(f);
        await settle();
      }

      fit.sessions.add(LoggedSession(DateTime.now(), 1800, [
        LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 40)]),
      ]));
      fit.goHome();
      fit.soreClock = () => atClock(todayDate(), 12, 0);
      addTearDown(() => fit.soreClock = DateTime.now);
      await tester.pumpWidget(const GymManeApp());
      await settle();
      expect(find.text(dayLineFor(todayDate())), findsOneWidget);
      await tester.scrollUntilVisible(find.text(t.motAskTitle), 160, scrollable: find.byType(Scrollable).first);
      await settle();

      await tap(find.text(t.motDaily));
      expect((fit.nudgesOn, fit.nudgeAsked), (false, true));
      expect(find.text(t.motAskTitle), findsNothing);
      await tester.pump(const Duration(seconds: 8));
      await settle();

      showMotivationSheet(tester.element(find.byType(Scaffold).first));
      await settle();
      await tap(find.text(t.motOn));
      expect(fit.nudgesOn, isFalse);
      allow = true;
      await tap(find.text(t.motOn));
      expect(fit.nudgesOn, isTrue);
      await tap(find.text(t.motTwice));
      expect(fit.nudgeEvery, 'twice');
      await tap(find.text(t.motTopicFood));
      expect(fit.nudgeTopics, isNot(contains(NudgeTopic.food)));
      await tap(find.text(t.motShowNow));
      await tap(find.text(t.motDayLine));
      expect(fit.dayLineOn, isFalse);
      expect(find.text(dayLineFor(todayDate())), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
