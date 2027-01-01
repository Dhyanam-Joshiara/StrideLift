import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/machine.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/machine_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

DateTime ago(int days) => todayDate().subtract(Duration(days: days)).add(const Duration(hours: 9));

late String pushdown;

LoggedSession did(int days, List<double> kg, {String? machine}) => LoggedSession(ago(days), 3000, [
      LoggedExercise(pushdown, 'Rope pushdown', 'triceps', [for (final w in kg) LoggedSet(10, w)], machine: machine),
    ]);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit
      ..resetAllData()
      ..warmUpOn = false
      ..onboarded = true
      ..startCountdown = false;
    setAppLanguage('en');
    pushdown = fit.allExercises.firstWhere((e) => e.equipment == 'Cable' && e.primary == 'triceps').id;
  });
  tearDown(() {
    if (fit.session != null) fit.discardSession();
    fit.resetAllData();
    fit.warmUpOn = false;
  });

  void start() {
    fit.sessionPicks
      ..clear()
      ..add(pushdown);
    fit.pickMode = 'manual';
    fit.startSession();
    fit.endCountdown();
  }

  List<double> weights() => [for (final s in fit.session!.exercises.first.sets) if (s.counts) s.weight];

  test('the pulley sums', () {
    expect(sameFeel(13.75, from: 0, to: 1), 27.5);
    expect(sameFeel(20, from: 1, to: 2), 40);
    expect(sameFeel(20, from: 2, to: 0), 5);
    expect(sameFeel(20, from: null, to: 1), isNull);
    expect(feltShare(usual: 0, here: 1), 0.5);
    expect(feltShare(usual: 0, here: null), 1);
    expect([farFrom(26, 13.75), farFrom(13.75, 26), farFrom(20, 13.75), farFrom(0, 10)], [true, true, false, false]);
    expect(stepUsed([13.75, 16.25, 18.75], 2.5), 2.5);
    expect(stepUsed([20, 30, 40], 2.5), 10);
    expect(stepUsed([20, 40], 2.5), isNull);
    expect(stepUsed([13.75], 2.5), isNull);
  });

  test('plus and minus keep a machine\'s own numbers', () {
    fit.sessions.add(did(3, [13.75, 13.75, 13.75]));
    start();
    expect(weights(), [13.75, 13.75, 13.75]);
    fit.bumpSessionWeight(0, 0, 1);
    expect(weights().first, 16.25);
    fit.setSessionWeight(0, 0, 26);
    fit.bumpSessionWeight(0, 0, 1);
    expect(weights().first, 28.5);
    fit.setSessionWeight(0, 0, 13.75);
    expect(fit.lessKg(pushdown, 13.75), 11.25);
  });

  test('a listed weight stack no longer pulls a heavier weight back down', () {
    fit.setWeightStack(pushdown, [5, 10, 15, 20]);
    expect(fit.moreKg(pushdown, 26), greaterThan(26));
    expect(fit.lessKg(pushdown, 26), inInclusiveRange(20, 25.9));
    expect(fit.moreKg(pushdown, 20), 20);
  });

  test('each machine has its own last time, records and hints', () {
    final m = fit.addMachine('Tall tower', equipment: 'Cable');
    fit.sessions.addAll([did(9, [12.5, 12.5]), did(6, [13.75, 13.75]), did(3, [26, 26], machine: m)]);
    fit.persistNow();
    fit.notifyListeners();
    expect(fit.exerciseRecord(pushdown)!.best, 13.75);
    expect(fit.personalRecords.single.best, 13.75);
    expect(fit.exerciseHistory(pushdown), hasLength(2));
    expect(fit.allHistory(pushdown), hasLength(3));
    expect(fit.defaultMachine(pushdown), m);

    start();
    expect(fit.session!.exercises.first.machine, m);
    expect(weights(), [26, 26]);
    fit.setSessionMachine(0, '');
    expect(weights(), [13.75, 13.75]);
    fit.setSessionMachine(0, m);
    expect(weights(), [26, 26]);
    expect(fit.recordWordFor(pushdown, LoggedSet(10, 27.5), const []), isNotNull);
    fit.setSessionMachine(0, '');
    expect(fit.recordWordFor(pushdown, LoggedSet(10, 13.75), const []), isNull);
  });

  test('a new machine starts empty, or with an estimate that is no record', () {
    fit.sessions.add(did(3, [13.75, 13.75]));
    final plain = fit.addMachine('Machine 1', equipment: 'Cable');
    start();
    fit.setSessionMachine(0, plain);
    expect(weights(), [0, 0]);
    expect(fit.hintFor(0), isNull);
    expect(fit.estimateFor(pushdown, plain), isNull);

    fit.setUsualPulleys(pushdown, 0);
    final two = fit.addMachine('Machine 2', equipment: 'Cable', pulleys: 1);
    fit.setSessionMachine(0, two);
    expect(fit.estimateFor(pushdown, two), 27.5);
    expect(weights(), [27.5, 27.5]);
    expect(fit.hintFor(0), isNull);
    fit.tapSet(0, 0);
    expect(fit.recordWord(0, 0), isNull);
  });

  test('typed weights stay when the machine is chosen from the offer', () {
    fit.sessions.add(did(3, [13.75, 13.75]));
    start();
    expect(fit.offersMachine(0), isFalse);
    fit.setSessionWeight(0, 0, 26);
    expect(fit.offersMachine(0), isTrue);
    final m = fit.addMachine('Machine 1', equipment: 'Cable');
    fit.setSessionMachine(0, m, keep: true);
    expect(weights(), [26, 26]);
    expect(fit.offersMachine(0), isFalse);
    fit.tapSet(0, 0);
    fit.finishSession();
    expect(fit.sessions.last.exercises.single.machine, m);
    expect(fit.exerciseRecord(pushdown)!.best, 13.75);
    expect(fit.summaryPrs, 0);
  });

  test('fewer pulleys today: a much lighter first set asks too, and the next sets follow it', () {
    fit.sessions.add(did(3, [22.5, 31.5, 31.5]));
    start();
    expect(weights(), [22.5, 31.5, 31.5]);
    expect(fit.offersMachine(0), isFalse);
    fit.setSessionWeight(0, 0, 20);
    expect(fit.offersMachine(0), isFalse, reason: 'a little lighter is a normal day');
    fit.setSessionWeight(0, 0, 12);
    expect(fit.offersMachine(0), isTrue);
    fit.tapSet(0, 0);
    expect(weights(), [12, 31.5, 31.5]);
    final m = fit.addMachine('Machine 1', equipment: 'Cable');
    fit.setSessionMachine(0, m, keep: true);
    expect(weights(), [12, 12, 12]);
    expect(fit.offersMachine(0), isFalse);
    fit.setSessionWeight(0, 1, 14);
    for (var i = 1; i < 3; i++) {
      fit.tapSet(0, i);
    }
    fit.finishSession();
    fit.saveAndExit();

    start();
    expect(weights(), [12, 14, 14], reason: 'last used machine, with its own weights');
    fit.tapSet(0, 0);
    fit.setSessionMachine(0, '');
    expect(weights(), [12, 31.5, 31.5], reason: 'the usual machine kept its own, a done set is never changed');
  });

  test('a lighter week, pain or a pyramid is not another machine', () {
    fit.sessions.add(did(3, [10, 20, 30]));
    start();
    fit.setSessionWeight(0, 2, 10);
    expect(fit.offersMachine(0), isFalse, reason: 'inside the usual range');
    fit.setSessionWeight(0, 0, 5);
    expect(fit.offersMachine(0), isTrue);
    fit.session!.deload = true;
    expect(fit.offersMachine(0), isFalse);
    fit.setSessionWeight(0, 2, 60);
    expect(fit.offersMachine(0), isTrue, reason: 'much heavier still asks');
  });

  test('an exercise done before is not a first time only because the machine is new', () {
    fit.sessions.add(did(3, [13.75, 13.75]));
    start();
    fit.setSessionMachine(0, fit.addMachine('Machine 1', equipment: 'Cable'), keep: true);
    fit.tapSet(0, 0);
    fit.finishSession();
    expect(fit.summaryFirstTime, isFalse);
    expect(fit.summaryVsLast, isNull);
  });

  test('volume counts the felt weight only when the wheels are known', () {
    final m = fit.addMachine('Tower', equipment: 'Cable', pulleys: 1);
    fit.sessions.addAll([did(6, [10]), did(3, [20], machine: m)]);
    fit.persistNow();
    fit.notifyListeners();
    expect(fit.sessions.last.volume, 200);
    fit.setUsualPulleys(pushdown, 0);
    expect(fit.sessions.last.volume, 100);
  });

  test('old sets move one workout at a time, rename and delete can be undone', () {
    fit.sessions.addAll([did(6, [13.75]), did(3, [26])]);
    fit.persistNow();
    fit.notifyListeners();
    final m = fit.addMachine('Tower', equipment: 'Cable');
    expect(fit.exerciseRecord(pushdown)!.best, 26);
    fit.moveToMachine(fit.sessions.last.exercises.single, m);
    expect(fit.exerciseRecord(pushdown)!.best, 13.75);
    fit.editMachine(m, name: 'Tall tower', pulleys: 2);
    expect((fit.machineName(m), fit.machineById(m)!.pulleys), ('Tall tower', 2));
    final undo = fit.deleteMachine(m)!;
    expect(fit.machinesFor(pushdown), isEmpty);
    expect(fit.machineName(m), 'Tall tower');
    expect(fit.exerciseRecord(pushdown)!.best, 13.75);
    expect(fit.defaultMachine(pushdown), '');
    undo();
    expect(fit.machinesFor(pushdown), hasLength(1));
  });

  test('a routine\'s planned weight belongs to the usual machine, supersets keep working', () {
    final m = fit.addMachine('Tower', equipment: 'Cable');
    fit.sessions.addAll([did(6, [13.75]), did(3, [26], machine: m)]);
    fit.persistNow();
    final id = fit.createRoutine('Arms');
    fit.toggleRoutineExercise(id, pushdown);
    final other = fit.allExercises.firstWhere((e) => e.equipment == 'Dumbbell' && e.primary == 'biceps').id;
    fit.toggleRoutineExercise(id, other);
    fit.startRoutine(fit.routines.first);
    fit.endCountdown();
    expect(fit.session!.exercises.first.machine, m);
    expect(weights().toSet(), {26.0});
    fit.toggleSessionLink(0);
    expect(fit.session!.exercises.first.linkedNext, isTrue);
    expect(fit.session!.exercises.last.machine, '');
    final back = fit.session!.exercises.first.toJson();
    expect(back['mc'], m);
  });

  test('saving, loading and old data', () async {
    final m = fit.addMachine('Tower', equipment: 'Cable', pulleys: 1);
    fit.setUsualPulleys(pushdown, 0);
    fit.sessions.add(did(3, [26], machine: m));
    fit.persistNow();
    final saved = jsonDecode(fit.exportJson()) as Map<String, dynamic>;
    expect(saved['machines'], hasLength(1));
    expect((saved['sessions'] as List).single['ex'][0]['mc'], m);
    fit.resetAllData();
    fit.warmUpOn = false;
    expect((fit.machines.length, fit.usualPulleys.length), (0, 0));
    expect(fit.importJson(jsonEncode(saved)), isTrue);
    expect((fit.machines.single.name, fit.machines.single.pulleys, fit.usualPulleys[pushdown]), ('Tower', 1, 0));
    expect(fit.sessions.single.exercises.single.machine, m);
    final old = LoggedExercise.fromJson({'id': pushdown, 'n': 'x', 'p': 'triceps', 's': []});
    expect(old.machine, isNull);
    expect(old.toJson().containsKey('mc'), isFalse);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  for (final (size, scale) in [(const Size(393, 852), 1.0), (const Size(320, 640), 1.6)]) {
    testWidgets('the offer, adding a machine and the history at ${size.width.toInt()} with text $scale', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      Future<void> tap(Finder f) async {
        await tester.ensureVisible(f.first);
        await settle(tester);
        await tester.tap(f.first);
        await settle(tester);
      }

      fit.sessions.add(did(3, [13.75, 13.75]));
      await tester.pumpWidget(const GymManeApp());
      await settle(tester);
      start();
      await settle(tester);
      expect(find.byType(MachineLines), findsNothing);
      fit.setSessionWeight(0, 0, 26);
      await settle(tester);
      await tap(find.text(t.machineAnother));
      expect(find.text(t.machineWhich), findsOneWidget);
      await tap(find.text(t.machineAdd));
      expect(find.text(t.machinePulleyAsk), findsOneWidget);
      await tap(find.text(t.pulleyOne));
      await tap(find.text(t.pulleyNone).last);
      expect(tester.takeException(), isNull);
      await tap(find.text(t.machineUse));
      expect(fit.machines.single.name, 'Machine 1');
      expect(fit.machines.single.pulleys, 1);
      expect(fit.usualPulleys[pushdown], 0);
      expect(fit.session!.exercises.first.machine, fit.machines.single.id);
      expect(weights(), [26, 26]);
      expect(find.text(t.machineLine('Machine 1'), skipOffstage: false), findsOneWidget);
      await tap(find.text(t.machineChange));
      await tap(find.byTooltip(t.machineEdit('Machine 1')));
      await tester.enterText(find.byType(TextField), 'Tall tower by the mirror');
      FocusManager.instance.primaryFocus?.unfocus();
      await settle(tester);
      await tap(find.text('Save'));
      expect(fit.machines.single.name, 'Tall tower by the mirror');
      expect(tester.takeException(), isNull);
      fit.discardSession();
      await settle(tester);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
