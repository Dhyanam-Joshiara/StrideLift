import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/interval_plan.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/models/race_data.dart';
import 'package:gymmane/models/race_plan.dart';
import 'package:gymmane/models/run_details.dart';
import 'package:gymmane/models/run_plan.dart';
import 'package:gymmane/models/split.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/help_topics.dart';
import 'package:gymmane/screens/race_setup.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/services/run_tracker.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/calendar_card.dart';
import 'package:gymmane/widgets/race_day_sheet.dart';
import 'package:gymmane/widgets/race_parts.dart';
import 'package:gymmane/widgets/run_after_cards.dart';
import 'package:gymmane/widgets/run_plan_parts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'station_session_test.dart' show NoJournal, QuietSource;

LoggedSession log(String id, int ago, int min, double km) {
  final s = LoggedSession(atClock(shiftDays(todayDate(), -ago), 12, 0), min * 60, [
    LoggedExercise(id, id, 'quads', [LoggedSet(0, 0, sec: min * 60, km: km)]),
  ]);
  fit.sessions
    ..add(s)
    ..sort((a, b) => a.date.compareTo(b.date));
  fit.persistNow();
  return s;
}

RacePlan planWith(RaceKind kind, RaceSlot today, {DateTime? race, int weeks = 0}) {
  final w = todayDate().weekday;
  final n = kind.usualDays;
  final slots = RacePlan.slotsFor(kind, n);
  final at = slots.indexOf(today);
  final days = [for (var i = 0; i < n; i++) (w - 1 + i - at + 14) % 7 + 1];
  return RacePlan(
      kind: kind,
      weeks: weeks == 0 ? kind.weekChoices.first : weeks,
      days: days,
      from: shiftDays(runMonday(todayDate()), -21),
      race: race);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  var clock = DateTime(2026);

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    setAppLanguage('en');
    fit.onboarded = true;
    clock = DateTime.now().subtract(const Duration(hours: 2));
    RunTracker.instance = RunTracker(
        source: QuietSource(), journal: NoJournal(), now: () => clock, autoPauses: (_) => false, notice: (_, _) {});
  });

  tearDown(fit.persistNow);

  group('state', () {
    test('a race programme replaces a running plan, is saved, and reset clears it', () {
      fit.startRunProgram(RunPlan(goal: RunGoal.tenK, days: const [2, 4, 7], from: todayDate()));
      final race = shiftDays(todayDate(), 90);
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.ride, race: race));
      expect((fit.runProgram, fit.racePlan!.kind), (null, RaceKind.olympic));
      expect(fit.races.single.kind, 'olympic');
      expect(raceName(fit.races.single), t.rcOlympic);
      final saved = fit.runningJson();
      fit.loadRunning(saved);
      expect(fit.runningJson(), saved);
      fit.startRunProgram(RunPlan(goal: RunGoal.tenK, days: const [2, 4, 7], from: todayDate()));
      expect(fit.racePlan, isNull);
      fit
        ..startRacePlan(planWith(RaceKind.sprint, RaceSlot.run))
        ..resetAllData();
      expect((fit.racePlan, fit.hasProgramme, fit.runningJson()), (null, false, null));
    });

    test('old saves without races still load, and strange ones do no harm', () {
      fit.loadRunning({'plan': {'g': 'half', 'd': [2, 4, 7], 's': '2026-01-05'}, 'races': [{'id': 'a', 'd': '2026-03-01', 'km': 21.1}]});
      expect((fit.runProgram!.goal, fit.races.single.kind), (RunGoal.half, ''));
      fit.loadRunning({'race': 'broken', 'races': 7});
      expect(fit.hasProgramme, isFalse);
    });

    test('a new race date moves the programme', () {
      final race = shiftDays(todayDate(), 7 * 9);
      final f = RacePlan.fitTo(RaceKind.stations, 8, todayDate(), race: race);
      fit.startRacePlan(RacePlan(
          kind: RaceKind.stations, weeks: f.weeks, days: const [2, 4, 5, 7], from: f.from, first: f.first, race: race));
      final was = fit.races.single, later = shiftDays(race, 28);
      fit.saveRace(GoalRace(was.id, name: '', date: later, km: 8, kind: was.kind));
      expect(fit.racePlan!.race, later);
      expect(fit.raceWeeks.last.sessions.last.day, later);
    });

    test('done sports tick their part, lifting counts as strength', () {
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.swimStrength));
      expect(fit.raceToday!.session.kind, RaceDayKind.swimStrength);
      log('swim', 0, 45, 1.5);
      expect(fit.raceToday!.done.map((d) => d != null), [true, false]);
      expect(fit.nextSession!.day, todayDate());
      fit.sessions.add(LoggedSession(atClock(todayDate(), 13, 0), 2400, [
        for (final id in ['EIeI8Vf', 'qXTaZnJ']) LoggedExercise(id, id, 'chest', [LoggedSet(8, 40)]),
      ]));
      fit.persistNow();
      expect(fit.raceToday!.done.every((d) => d != null), isTrue);
      expect(fit.nextSession!.day.isAfter(todayDate()), isTrue);
    });

    LoggedSession strengthDay(int ago, List<(String, String)> moves) {
      final s = LoggedSession(atClock(shiftDays(todayDate(), -ago), 12, 0), 2400, [
        for (final (id, muscle) in moves) LoggedExercise(id, id, muscle, [LoggedSet(8, 40), LoggedSet(8, 40)]),
      ]);
      fit.sessions
        ..add(s)
        ..sort((a, b) => a.date.compareTo(b.date));
      fit.persistNow();
      return s;
    }

    test('a finished strength day of a programme is not offered for another day', () {
      fit.startRacePlan(planWith(RaceKind.stations, RaceSlot.gym));
      expect(fit.raceToday!.session.kind, RaceDayKind.strength);
      strengthDay(0, [('qXTaZnJ', 'quads'), ('BJ0Hz5L', 'back')]);
      expect(fit.raceToday!.done.single, isNotNull);
      final did = fit.workOf(fit.sessionsOn(todayDate()));
      expect(fit.moveTarget(fit.workPlannedOn(todayDate()), did), isNull);
      expect(fit.moveTarget(fit.workPlannedOn(todayDate()), SplitDay.rest), isNull);
    });

    test('a finished run or swim is never offered either, a part of a day that is left stays today', () {
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.swimStrength));
      log('swim', 0, 45, 1.5);
      strengthDay(0, [('fUBheHs', 'back')]);
      expect(fit.moveTarget(fit.workPlannedOn(todayDate()), fit.workOf(fit.sessionsOn(todayDate()))), isNull);
      fit
        ..resetAllData()
        ..startRunProgram(RunPlan(goal: RunGoal.tenK, days: [
          for (final i in [0, 2, 4]) (todayDate().weekday - 1 + i) % 7 + 1
        ]..sort(), from: shiftDays(todayDate(), -14)));
      log('outdoor-run', 0, 30, 5);
      strengthDay(0, [('EIeI8Vf', 'chest')]);
      expect(fit.moveTarget(fit.workPlannedOn(todayDate()), fit.workOf(fit.sessionsOn(todayDate()))), isNull);
    });

    test('a session never trades places with one that is done', () {
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.longRun));
      final week = fit.raceWeekView(runMonday(todayDate()))!;
      final other = week.sessions.where((s) => s.day != todayDate()).first.day;
      expect(fit.moveChoices(other), contains(todayDate()));
      log('outdoor-run', 0, 60, 9);
      expect(fit.moveChoices(other), isNot(contains(todayDate())));
    });

    test('moving an open session moves it in the programme and plans nothing twice', () {
      final plan = planWith(RaceKind.stations, RaceSlot.gym);
      fit.startRacePlan(plan);
      final today = todayDate();
      final to = fit.moveTarget(fit.workPlannedOn(today), const SplitDay(sports: ['badminton']));
      if (to == null) {
        expect(fit.moveChoices(today).where((d) => !fit.trainsOn(d)), isEmpty);
        return;
      }
      final undo = fit.planUndo();
      fit.swapToday(const SplitDay(sports: ['badminton']), planTo: to);
      expect(fit.raceSessionOn(to)!.kind, RaceDayKind.strength);
      expect(fit.raceSessionOn(today), isNull);
      expect(fit.dayPickOn(to), isNull);
      undo();
      expect(fit.raceSessionOn(today)!.kind, RaceDayKind.strength);
      expect(fit.raceSessionOn(to), isNull);
    });

    test('no leg day is suggested next to a hard programme day', () {
      strengthDay(5, [('BJ0Hz5L', 'back')]);
      fit.startRacePlan(planWith(RaceKind.stations, RaceSlot.easyRun));
      expect(fit.raceSessionOn(shiftDays(todayDate(), 1))!.heavy, isTrue);
      expect(fit.legsBusy, isTrue);
      expect(fit.suggestedFocus.muscles, isNot(contains('quads')));
      fit.endRacePlan();
      expect(fit.legsBusy, isFalse);
      expect(fit.suggestedFocus.muscles, contains('quads'));
    });

    test('the day in the calendar and the run page know the session', () {
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.longRun));
      expect(planTitleOn(todayDate()), sessionTitle(fit.raceToday!.session));
      expect(fit.runToday!.kind, RunKind.long);
      expect(fit.followsRunPlan, isTrue);
      expect(fit.splitOn(todayDate())!.sports, ['outdoor-run']);
      fit.useSplit('one');
      final own = fit.weekPlanOn(todayDate())!;
      expect(fit.splitOn(todayDate())!.muscles, own.muscles);
    });

    test('pain means rest, a rough night means easier, and nothing changes without a tap', () {
      fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.longRun));
      final planned = fit.raceToday!.session.minutes;
      expect(fit.dayEase, isNull);
      fit.saveNote(text: 'knee', date: DateTime.now(), exerciseId: '', kind: NoteKind.pain);
      expect(fit.dayEase, DayEase.pain);
      expect(fit.raceToday!.session.minutes, planned);
      fit.keepDay(todayDate());
      expect(fit.dayEase, isNull);
      fit.easeDay(todayDate(), rest: false);
      expect(fit.raceToday!.session.kind, RaceDayKind.easier);
      expect(fit.raceToday!.session.minutes, lessThanOrEqualTo(planned));
      fit.undoEase(todayDate());
      expect(fit.raceToday!.session.minutes, planned);
      fit.easeDay(todayDate(), rest: true);
      expect(fit.raceToday, isNull);
      expect(RacePlan.fromJson(fit.racePlan!.toJson())!.eases, fit.racePlan!.eases);
    });

    test('leg day before a long day is noticed and can trade places', () {
      fit.startRacePlan(RacePlan(
          kind: RaceKind.stations, weeks: 12, days: const [2, 4, 5, 7], from: runMonday(todayDate())));
      fit
        ..setSplitDay(6, const SplitDay(muscles: ['quads', 'glutes']))
        ..setSplitDay(1, const SplitDay(muscles: ['chest']));
      final clash = fit.legClashes().single;
      expect((clash.legs, clash.big), (6, 7));
      final to = fit.betterLegDay(6)!;
      expect(fit.bigWeekdays.contains(to) || fit.bigWeekdays.contains(to % 7 + 1), isFalse);
      fit.swapSplitDays(6, to);
      expect(fit.legClashes(), isEmpty);
    });

    test('base is read from the last three months', () {
      expect(fit.raceBaseLogged(RaceKind.halfTri, 16), isFalse);
      log('swim', 20, 30, .8);
      log('outdoor-cycling', 30, 90, 32);
      log('outdoor-run', 100, 70, 12);
      expect(fit.raceBaseLogged(RaceKind.halfTri, 16), isFalse);
      log('outdoor-run', 40, 65, 10);
      expect(fit.raceBaseLogged(RaceKind.halfTri, 16), isTrue);
      expect(fit.raceBaseLogged(RaceKind.fullTri, 24), isFalse);
    });

    test('strength for the race uses what the place has', () {
      fit.startRacePlan(planWith(RaceKind.stations, RaceSlot.gym));
      final ids = fit.raceStrengthIds(fit.raceToday!.session);
      expect(ids.length, 5);
      expect(ids.every((id) => fit.exerciseById(id) != null), isTrue);
    });

    test('races can be found in help', () {
      expect(helpTopics().where((h) => h.matches('triathlon')).map((h) => h.id), contains('races'));
      expect(helpTopics().where((h) => h.matches('hyrox')).map((h) => h.id), contains('races'));
    });
  });

  Future<void> open(WidgetTester tester, double w, double h, double scale) async {
    tester.view.physicalSize = Size(w, h);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    await tester.pumpWidget(const GymManeApp());
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 350));
    }
  }

  Future<void> close(WidgetTester tester) async {
    await RunTracker.instance.discard();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 20));
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await Scrollable.ensureVisible(tester.element(find.text(text).first), alignment: 0.5);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(text).first);
    await settle(tester);
  }

  for (final (w, h, scale) in [(320.0, 640.0, 1.3), (320.0, 640.0, 1.6), (360.0, 780.0, 1.3), (393.0, 852.0, 1.0)]) {
    testWidgets('all pages fit $w at $scale', (tester) async {
      await open(tester, w, h, scale);
      fit.goRaces();
      await settle(tester);
      expect(tester.takeException(), isNull);
      for (final c in [...RaceChoice.running, ...RaceChoice.more]) {
        openRaceSetup(c);
        await settle(tester);
        await tester.drag(find.byType(Scrollable).last, const Offset(0, -900));
        await settle(tester);
        expect(tester.takeException(), isNull, reason: c.name);
        fit.popRoute();
        await settle(tester);
      }
      for (final k in RaceKind.values) {
        fit
          ..startRacePlan(planWith(k, k.tri ? RaceSlot.brick : RaceSlot.mix, race: shiftDays(todayDate(), 40)))
          ..goRunPlan();
        await settle(tester);
        expect(tester.takeException(), isNull, reason: k.name);
        final today = fit.raceToday!;
        showProgDay(tester.element(find.byType(Scaffold).first), ProgDay.race(todayDate(), today.session, today.done));
        await settle(tester);
        expect(tester.takeException(), isNull, reason: '${k.name} day');
        Navigator.of(tester.element(find.byType(Scaffold).first)).pop();
        await settle(tester);
        fit.popRoute();
        await settle(tester);
      }
      for (final goal in [RunGoal.first5k, RunGoal.faster5k]) {
        fit
          ..startRunProgram(RunPlan(goal: goal, days: const [2, 4, 7], from: shiftDays(runMonday(todayDate()), -14)))
          ..goRunPlan();
        await settle(tester);
        expect(tester.takeException(), isNull, reason: goal.name);
        fit.popRoute();
        await settle(tester);
      }
      await close(tester);
    });

    testWidgets('a live session and its result fit $w at $scale', (tester) async {
      await open(tester, w, h, scale);
      final run = RunTracker.instance;
      await run.start(RunActivity.run, title: 'x', text: 'y', plan: RacePlan.raceMix(StationClass.menPro).guide(indoor: true));
      fit.goRun();
      await settle(tester);
      for (var i = 0; i < 16; i++) {
        expect(tester.takeException(), isNull, reason: 'part $i');
        clock = clock.add(const Duration(seconds: 200));
        run.skipStep();
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(find.text(t.runFinish), findsOneWidget);
      await tester.tap(find.text(t.runFinish));
      await settle(tester);
      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(find.byType(StationPartsCard), 250, scrollable: find.byType(Scrollable).first);
      expect(tester.takeException(), isNull);
      expect(fit.sessions.single.run!.stations, hasLength(8));
      await close(tester);
    });
  }

  testWidgets('from Home to a first 5 km programme in plain steps', (tester) async {
    await open(tester, 393, 852, 1);
    fit.goRaces();
    await settle(tester);
    expect(find.text(t.rcNew), findsOneWidget);
    expect(find.text(t.rcNotLinked), findsOneWidget);
    await tapText(tester, t.rpGoal5k);
    expect(find.text(t.rpCalm), findsOneWidget);
    await tapText(tester, t.rcStart);
    expect(fit.runProgram!.goal, RunGoal.first5k);
    expect(fit.route, 'run-plan');
    fit.popRoute();
    await settle(tester);
    expect(fit.route, 'races');
    expect(find.text(t.rpWeekOf(1, 9)), findsOneWidget);
    await close(tester);
  });

  testWidgets('the long triathlon asks for a base, a doctor from 40, and leads to the shorter one', (tester) async {
    fit.profile
      ..age = 45
      ..open.remove('age');
    await open(tester, 393, 852, 1);
    openRaceSetup(const RaceChoice.race(RaceKind.fullTri));
    await settle(tester);
    await tapText(tester, t.rcStart);
    expect(fit.racePlan, isNull);
    await tapText(tester, t.rpNotYet);
    expect(find.text(t.rcBaseNoTri(t.rcHalfTri)), findsOneWidget);
    await tapText(tester, t.rpYes);
    await tapText(tester, t.rcStart);
    expect(fit.racePlan, isNull);
    await tapText(tester, t.rcDoctorOk);
    await tapText(tester, t.rcStart);
    expect((fit.racePlan!.kind, fit.racePlan!.days.length), (RaceKind.fullTri, 5));
    await close(tester);
  });

  testWidgets('under 18 there is no half marathon and no long triathlon', (tester) async {
    fit.profile
      ..age = 16
      ..open.remove('age');
    await open(tester, 393, 852, 1);
    for (final c in const [RaceChoice.run(RunGoal.half), RaceChoice.race(RaceKind.olympic)]) {
      openRaceSetup(c);
      await settle(tester);
      expect(find.text(t.rcUnder), findsOneWidget);
      expect(find.text(t.rcStart), findsNothing);
      fit.popRoute();
      await settle(tester);
    }
    await close(tester);
  });

  testWidgets('a race too soon offers the shorter goal first', (tester) async {
    log('outdoor-run', 3, 60, 10);
    fit.races.add(GoalRace('r', name: '', date: shiftDays(todayDate(), 20), km: 21.0975));
    await open(tester, 393, 852, 1);
    openRaceSetup(const RaceChoice.run(RunGoal.half));
    await settle(tester);
    expect(find.text(t.rcStart), findsNothing);
    expect(find.text(t.rpStartAnyway), findsOneWidget);
    await tapText(tester, t.rpChooseGoal('10 km'));
    expect(RaceSetupScreen.choice, const RaceChoice.run(RunGoal.tenK));
    expect(find.text(t.fullDate(shiftDays(todayDate(), 20))), findsOneWidget, reason: 'the race day is kept');
    await close(tester);
  });

  testWidgets('starting anyway keeps the small weeks and says so', (tester) async {
    log('outdoor-run', 3, 60, 8.2);
    final race = shiftDays(runMonday(todayDate()), 20);
    fit.races.add(GoalRace('r', name: '', date: race, km: 21.0975));
    await open(tester, 393, 852, 1);
    openRaceSetup(const RaceChoice.run(RunGoal.half));
    await settle(tester);
    final note = find.textContaining('There is not enough time to build up');
    expect(note, findsOneWidget);
    await tapText(tester, t.rpYes);
    await tapText(tester, t.rpStartAnyway);
    final plan = fit.runProgram!;
    expect(plan.skipped, greaterThan(0));
    for (final w in fit.runProgramWeeks) {
      for (final r in w.runs) {
        expect(r.run.minutes, lessThanOrEqualTo(66));
      }
    }
    expect(fit.runProgramWeeks.last.runs.last.day, race);
    expect(find.text(t.rpWeekOf(plan.shownWeek(plan.first), plan.shownWeeks)), findsWidgets);
    expect(tester.takeException(), isNull);
    await close(tester);
  });

  testWidgets('under 18 the stations have no classes and one calm sentence', (tester) async {
    fit.profile
      ..age = 16
      ..open.remove('age');
    await open(tester, 320, 640, 1.6);
    openRaceSetup(const RaceChoice.race(RaceKind.stations));
    await settle(tester);
    expect(find.text(t.rcYoung, skipOffstage: false), findsOneWidget);
    expect(find.text(t.rcClassMenPro, skipOffstage: false), findsNothing);
    expect(tester.takeException(), isNull);
    fit.startRacePlan(planWith(RaceKind.stations, RaceSlot.mix));
    expect(fit.racePlan!.young, isTrue);
    await close(tester);
  });

  testWidgets('a day left out says so, missed days are open, few done days get no tick', (tester) async {
    await open(tester, 393, 852, 1);
    fit.startRacePlan(planWith(RaceKind.stations, RaceSlot.gym));
    fit.goRunPlan();
    await settle(tester);
    expect(find.bySemanticsLabel(RegExp('0 of [0-9]+ done, ${t.lookOpen}')), findsOneWidget);
    fit.easeDay(todayDate(), rest: true);
    await settle(tester);
    expect(find.text(t.rcLeftOut), findsOneWidget);
    expect(find.text(t.rcEased), findsNothing);
    final old = fit.raceWeeks.first;
    expect(ProgDay.race(old.sessions.first.day, old.sessions.first.session, old.done.first).state, t.rpOpen);
    expect(tester.takeException(), isNull);
    await close(tester);
  });

  testWidgets('the end of a programme is honest and kind', (tester) async {
    await open(tester, 320, 640, 1.6);
    final race = shiftDays(todayDate(), -8);
    fit.startRacePlan(RacePlan(
        kind: RaceKind.sprint, weeks: 8, days: const [2, 3, 5, 7], from: shiftDays(runMonday(race), -49), race: race));
    fit.goRunPlan();
    await settle(tester);
    expect(find.text(t.rcOver), findsWidgets);
    expect(find.text(t.rcOverNone), findsOneWidget);
    expect(find.text(t.rcFinished), findsNothing);
    expect(programmePlace(), t.rcOver);
    expect(tester.takeException(), isNull);
    await close(tester);
  });

  test('changing days leaves what was done alone', () {
    fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.longRun));
    log('outdoor-run', 0, 60, 9);
    final before = fit.raceWeekView(runMonday(todayDate()))!;
    expect(before.done[before.sessions.indexWhere((s) => s.day == todayDate())].single, isNotNull);
    final days = [...fit.racePlan!.days];
    final at = days.indexOf(todayDate().weekday);
    final free = [for (var w = 1; w <= 7; w++) if (!days.contains(w)) w].last;
    days[at] = free;
    fit.setRaceDays(days);
    final after = fit.raceWeekView(runMonday(todayDate()))!;
    final today = after.sessions.indexWhere((s) => s.day == todayDate());
    expect(after.sessions[today].session.kind, RaceDayKind.longRun);
    expect(after.done[today].single, isNotNull);
    expect(after.sessions.where((s) => s.session.kind == RaceDayKind.longRun), hasLength(1));
    final next = fit.raceWeekView(shiftDays(runMonday(todayDate()), 7))!;
    expect(next.sessions.singleWhere((s) => s.session.kind == RaceDayKind.longRun).day.weekday, free);
  });

  testWidgets('a finished planned run keeps the name of the plan', (tester) async {
    fit.startRacePlan(planWith(RaceKind.olympic, RaceSlot.longRun));
    await open(tester, 393, 852, 1);
    final run = RunTracker.instance;
    await run.start(RunActivity.run, title: 'x', text: 'y', plan: fit.runToday!.guide);
    clock = clock.add(const Duration(minutes: 50));
    fit.goRun();
    await settle(tester);
    run.pause();
    await settle(tester);
    final hold = await tester.startGesture(tester.getCenter(find.text(t.runFinish).first));
    await tester.pump(const Duration(milliseconds: 100));
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    await hold.up();
    await settle(tester);
    expect(fit.sessionHeading(fit.sessions.single), t.rpKindLong);
    expect(tester.takeException(), isNull);
    await close(tester);
  });

  test('station sets show metres, kilos and time', () {
    String plain(String v) => v.replaceAll('\u00a0', ' ');
    final r = RunResult(
        activity: RunActivity.run,
        start: DateTime.now().subtract(const Duration(hours: 1)),
        end: DateTime.now(),
        activeSec: 900,
        indoor: true,
        laps: const [RunLap(RunStepKind.work, 1, 300, 1000), RunLap(RunStepKind.station, 1, 181, 0), RunLap(RunStepKind.station, 2, 90, 0)],
        stations: const [StationTarget('sled-pull', meters: 25, kg: 60), StationTarget('wall-ball', reps: 50, kg: 4)]);
    final s = fit.saveRun(r);
    final sled = s.exercises.firstWhere((e) => e.id == 'sled-pull');
    expect(plain(fit.loggedSetLabel(sled.sets.single, id: sled.id, unit: true, meters: fit.stationMetersOf(s, sled, sled.sets.single))),
        '25 m · 60 kg · 3:01');
    expect(plain(fit.loggedSetLabel(sled.sets.single)), '60 kg · 3:01');
    expect(plain(fit.workoutText(s)), contains('25 m · 60 kg · 3:01'));
    expect(plain(fit.setText(LoggedSet(0, 20, sec: 45))), '20 kg · 0:45');
  });

  test('legs close to the race are mentioned, a better leg day is not the day after a big one', () {
    fit.startRacePlan(planWith(RaceKind.sprint, RaceSlot.run, race: shiftDays(todayDate(), 2)));
    expect(fit.legsBeforeRace, isNull);
    fit.setSplitDay(shiftDays(todayDate(), 1).weekday, const SplitDay(muscles: ['quads', 'hamstrings', 'glutes']));
    expect(fit.legsBeforeRace, shiftDays(todayDate(), 1));
    fit.useSplit('');
    fit.setSplitDay(6, const SplitDay(muscles: ['quads', 'hamstrings', 'glutes']));
    expect(fit.betterLegDay(6, const {7}), isNot(1));
  });

  testWidgets('one button walks through the session, a wrong tap can be taken back, a station swapped', (tester) async {
    await open(tester, 393, 852, 1);
    final run = RunTracker.instance;
    await run.start(RunActivity.run, title: 'x', text: 'y', plan: RacePlan.raceMix(StationClass.women).guide(indoor: true));
    fit.goRun();
    await settle(tester);
    await tester.tap(find.text(t.rcRunDone('ski machine')));
    await settle(tester);
    expect(run.guide!.index, 1);
    await tester.tap(find.text(t.rcStationDoneRun(stationMeters(1000))));
    await settle(tester);
    expect(run.guide!.index, 1, reason: 'a second tap right away does nothing');
    await tester.tap(find.text(t.rcUndo));
    await settle(tester);
    expect(run.guide!.index, 0);
    run.skipStep();
    await settle(tester);
    await tester.tap(find.text(t.rcNotHere('ski machine')));
    await settle(tester);
    await tester.tap(find.text('Straight-Arm Pulldown'));
    await settle(tester);
    expect(run.guide!.stations.first.id, 'straight-arm-pulldown');
    expect(run.guide!.stations.first.reps, 60);
    await tester.tap(find.bySemanticsLabel(t.runPause));
    await settle(tester);
    expect(run.phase, RunPhase.paused);
    await tester.tap(find.text(t.runResume).last);
    await settle(tester);
    expect(run.phase, RunPhase.running);
    await close(tester);
  });
}
