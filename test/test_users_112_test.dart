import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/ready_card.dart';
import 'package:gymmane/widgets/workout/flow_parts.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bench = 'EIeI8Vf';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit
      ..onboarded = true
      ..startCountdown = false;
    fit.setLanguage('en');
  });

  LoggedSession done() => LoggedSession(atClock(shiftDays(todayDate(), -3), 9, 0), 1800, [
        LoggedExercise(bench, 'Barbell Bench Press', 'chest', [LoggedSet(8, 40)]),
      ]);

  test('nobody hears about "last time" before the first workout', () {
    final tired = ReadyScore(number: 50, level: ReadyLevel.steady, tip: ReadyTip.same, parts: const {}, reasons: const []);
    expect(readyShort(tired), t.rdShortNew);
    expect(readyTipText(tired).toLowerCase(), isNot(contains('last time')));
    fit.sessions.add(done());
    expect(readyShort(tired), t.rdShortSame);
  });

  test('Home and the small bar name the warm-up move, then the exercise', () {
    fit.sessions.add(done());
    final r = fit.createRoutine('Chest');
    fit.toggleRoutineExercise(r, bench);
    fit.startRoutine(fit.routineById(r)!);
    expect(nowDoing(), flowMoveName(fit.flowRun!.move));
    fit.skipFlow();
    expect(nowDoing(), 'Barbell Bench Press');
    fit.saveAndExit();
  });
}
