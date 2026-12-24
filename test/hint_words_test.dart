import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/next_set_advice.dart';
import 'package:gymmane/models/note.dart';
import 'package:gymmane/models/pain_words.dart';
import 'package:gymmane/models/progression.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/widgets/weight_hint.dart';
import 'package:shared_preferences/shared_preferences.dart';

const press = '3d7wHyd';
const bench = 'EIeI8Vf';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit
      ..onboarded = true
      ..gamification = false
      ..startCountdown = false;
    fit.setLanguage('en');
    fit.setUnits('kg');
  });

  void did(int ago, String id, List<LoggedSet> sets) {
    final ex = fit.exerciseById(id)!;
    fit.sessions.add(LoggedSession(DateTime.now().subtract(Duration(days: ago)), 1800, [LoggedExercise(id, ex.name, ex.primary, sets)]));
  }

  List<(int, double)> now() => [for (final s in fit.session!.exercises.first.sets) (s.reps, s.weight)];

  group('pain', () {
    test('a pain note: no "same again", no record line', () {
      did(3, press, [LoggedSet(12, 12.5, note: 'sharp pain in left shoulder'), LoggedSet(12, 12.5), LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      expect(hintSentence(press, fit.hintFor(0)!), isNot(t.hintSame));
      expect(hintSentence(press, fit.hintFor(0)!), contains('pain'));
      expect(fit.closeToRecord(0, 0), isNull);
      fit.hideHint(0);
      expect(fit.closeToRecord(0, 0), isNull, reason: 'the whole day');
    });

    test('Go lighter is one step, only after the tap, with undo', () {
      did(3, press, [LoggedSet(12, 12.5, note: 'pain'), LoggedSet(12, 12.5), LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      final a = fit.hintFor(0)!;
      expect(a.kind, AdviceKind.pain);
      expect(now(), [(12, 12.5), (12, 12.5), (12, 12.5)]);
      final undo = fit.useHint(0)!;
      expect(now(), [(12, 10.0), (12, 10.0), (12, 10.0)]);
      expect(fit.usedHintFor(0)!.kind, AdviceKind.pain);
      undo();
      expect(now().first, (12, 12.5));
    });

    test('a pain note from the notebook counts, an old one or a plan does not', () {
      did(3, press, [for (var i = 0; i < 3; i++) LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      expect(fit.painLately(press), isFalse);
      GymNote note(int ago, NoteKind kind, String text) => GymNote(
          id: 'n$ago${kind.name}', exerciseId: press, date: shiftDays(todayDate(), -ago), kind: kind, text: text, createdAt: DateTime.now());
      fit.notes.add(note(10, NoteKind.pain, 'left side'));
      fit.notes.add(note(1, NoteKind.plan, 'try without pain or hurt'));
      expect(fit.painLately(press), isFalse);
      fit.notes.add(note(3, NoteKind.pain, 'left side'));
      expect(fit.painLately(press), isTrue);
      expect(fit.hintFor(0)!.kind, AdviceKind.pain);
    });

    test('a pain note written today stops the record line at once', () {
      did(3, press, [for (var i = 0; i < 3; i++) LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      fit.toggleSet(0, 0);
      expect(fit.closeToRecord(0, 1), 1);
      fit.setSetNote(0, 0, 'elbow hurts');
      expect(fit.closeToRecord(0, 1), isNull);
    });

    test('an own rule that goes up waits after pain', () {
      did(3, bench, [LoggedSet(8, 60, note: 'dard'), LoggedSet(8, 60), LoggedSet(8, 60)]);
      fit.setProgressRule(bench, const ProgressRule());
      if (!fit.hasProgress(bench)) fit.toggleProgress(bench);
      fit.startWithExercise(bench);
      expect(now().first, (8, 60.0));
      expect(fit.nextTarget(bench)!.up, isFalse);
      expect(fit.hintFor(0)!.kind, AdviceKind.pain);
    });

    test('what people write', () {
      for (final yes in [
        'sharp pain in left shoulder', 'Shoulder hurts', 'painful', 'my knee is aching', 'no pain left side, right hurts', 'injured wrist',
        'dard', 'kamar dard tha', 'dard nahi gaya', 'ghutna dukhta hai', 'dukh raha', 'chot', 'pair mein moch', 'taklif hui',
        'दर्द', 'कंधे में दर्द है', 'घुटना दुख रहा है', 'चोट लगी', 'दर्द नहीं गया', 'no idea why, pain',
      ]) {
        expect(mentionsPain(yes), isTrue, reason: yes);
      }
      for (final no in [
        '', 'no pain', 'No pain today', 'no shoulder pain', 'pain free', 'pain-free', 'painless', 'without pain', "didn't hurt", 'didn’t hurt',
        'did not hurt', 'pain is gone', 'painted grip', 'chota dumbbell', 'choti set', 'dard nahi', 'dard nahi hai', 'koi dard nahi',
        'bina dard ke', 'दर्द नहीं', 'बिना दर्द के', 'कोई दर्द नहीं', 'छोटा डंबल', 'felt easy', 'paint', 'champagne',
      ]) {
        expect(mentionsPain(no), isFalse, reason: no);
      }
    });

    for (final note in ['kandhe mein dard', 'ghutna dukh raha hai', 'chot lagi', 'कंधे में दर्द']) {
      test('"$note" is understood', () {
        did(3, press, [LoggedSet(12, 12.5, note: note), LoggedSet(12, 12.5), LoggedSet(12, 12.5)]);
        fit.startWithExercise(press);
        expect(fit.hintFor(0)!.reason!.kind, AdviceFactKind.painNote);
      });
    }
  });

  group('the record line agrees with the hint', () {
    for (final (name, prepare) in <(String, void Function())>[
      ('low energy', () => fit.setSessionEnergy(2)),
      ('awful energy', () => fit.setSessionEnergy(1)),
      ('a sick day', () => fit.setDayOff(todayDate(), 'sick')),
      ('an injury day', () => fit.setDayOff(todayDate(), 'injury')),
    ]) {
      test(name, () {
        did(3, press, [for (var i = 0; i < 3; i++) LoggedSet(12, 12.5)]);
        fit.startWithExercise(press);
        expect(fit.closeToRecord(0, 0), 1);
        prepare();
        expect(fit.closeToRecord(0, 0), isNull);
        fit.toggleSet(0, 0);
        expect(fit.closeToRecord(0, 1), isNull);
      });
    }

    test('back after a break', () {
      did(20, press, [for (var i = 0; i < 3; i++) LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      expect(fit.hintFor(0)!.kind, AdviceKind.back);
      expect(fit.closeToRecord(0, 0), isNull);
    });
  });

  test('a failed try of two reps asks for three, not five', () {
    did(3, press, [LoggedSet(2, 15), LoggedSet(12, 12.5), LoggedSet(12, 12.5)]);
    fit.startWithExercise(press);
    final a = fit.hintFor(0)!;
    expect(hintSentence(press, a), contains('about 3 reps'));
    expect(hintFactText(press, a, a.reason!), contains('2 reps'));
  });

  test('a pyramid keeps its weights in words and numbers', () {
    did(3, bench, [LoggedSet(12, 40), LoggedSet(10, 50), LoggedSet(8, 60)]);
    fit.startWithExercise(bench);
    expect(hintSentence(bench, fit.hintFor(0)!), isNot(contains('60 kg')));
    fit.useHint(0);
    expect([for (final s in now()) s.$2], [40.0, 50.0, 60.0]);
  });

  group('every hint: words and numbers agree', () {
    void check(String id, String who) {
      final before = now();
      final a = fit.hintFor(0);
      if (a == null) return;
      final text = hintSentence(id, a), short = hintShort(id, a);
      String kg(double v) => hintWeight(id, v);
      final sets = a.sets;
      final last = [for (final s in fit.lastSetsFor(id)) (s.reps, s.weight)];
      final why = '$who: $text $sets';
      expect(text.trim(), isNotEmpty);
      expect(short.trim(), isNotEmpty);
      for (final f in a.facts) {
        expect(hintFactText(id, a, f), isNotEmpty, reason: why);
      }
      switch (a.kind) {
        case AdviceKind.firstUp:
          expect(text, contains(kg(sets.first.kg)), reason: why);
          expect(text, contains('about ${sets.first.reps} reps'), reason: why);
          expect(short, contains('${sets.first.reps}'), reason: why);
          expect(sets.first.reps, greaterThanOrEqualTo(3), reason: why);
          if (sets.length > 1 && !a.mixed) {
            expect(text, contains('Then ${kg(sets[1].kg)}'), reason: why);
            expect(sets.skip(1).every((s) => s.kg == sets[1].kg), isTrue, reason: why);
          }
          if (a.reason!.kind == AdviceFactKind.tryAgain) expect(sets.first.reps, a.reason!.b + 1, reason: why);
          expect(a.facts.map((f) => f.kind), isNot(contains(AdviceFactKind.tryShort)));
        case AdviceKind.allUp:
          expect(text, allOf(contains(kg(sets.first.kg)), contains('about ${sets.first.reps} reps')), reason: why);
          expect(sets.toSet(), hasLength(1), reason: why);
        case AdviceKind.moreReps:
          var more = 0;
          for (final (i, s) in sets.indexed) {
            if (a.mixed) expect(s.kg, last[i].$2, reason: why);
            if (!a.mixed && !fit.isRepsOnly(id)) expect(text, contains(kg(s.kg)), reason: why);
            if (a.mixed) more += s.reps - last[i].$1;
          }
          if (a.mixed) expect(more, inInclusiveRange(1, 2), reason: why);
          for (final f in a.facts) {
            expect(hintFactText(id, a, f), isNot(contains('one more')), reason: why);
          }
        case AdviceKind.same:
          expect([for (final s in sets) (s.reps, s.kg)], last, reason: why);
        case AdviceKind.lighter || AdviceKind.pain || AdviceKind.back:
          for (final (i, s) in sets.indexed) {
            expect(s.kg, lessThanOrEqualTo(last[i].$2), reason: why);
            if (a.fewerReps && a.kind == AdviceKind.lighter && last[i].$1 > 3 && last.toSet().length == 1) {
              expect(s.reps, last[i].$1 - 2, reason: why);
            }
          }
          if (!a.mixed && !a.fewerReps && a.kind != AdviceKind.pain) expect(text, contains(kg(sets.first.kg)), reason: why);
          if (a.fewerReps) expect(text, isNot(matches(RegExp(r'\d+(\.\d+)? kg'))), reason: why);
      }
      expect(now(), before, reason: 'nothing changes without a tap');
      if (fit.hintChanges(0, a)) {
        fit.useHint(0);
        expect([for (final s in now()) s], [for (final s in sets) (s.reps, s.kg)], reason: why);
      }
    }

    final shapes = <String, List<(int, double)>>{
      'all': [(12, 12.5), (12, 12.5), (12, 12.5)],
      'tiring': [(12, 12.5), (10, 12.5), (8, 12.5)],
      'try 1': [(1, 15), (12, 12.5), (12, 12.5)],
      'try 2': [(2, 15), (12, 12.5), (12, 12.5)],
      'try 3': [(3, 15), (12, 12.5), (12, 12.5)],
      'try 5': [(5, 15), (12, 12.5), (12, 12.5)],
      'try 8': [(8, 15), (12, 12.5), (12, 12.5)],
      'try 2, rest open': [(2, 15), (11, 12.5), (9, 12.5)],
      'pyramid': [(12, 40), (10, 50), (8, 60)],
      'pyramid done': [(12, 40), (12, 50), (12, 60)],
      'down': [(8, 60), (10, 50), (12, 40)],
      'fives': [(5, 60), (5, 60), (5, 60)],
      'one': [(8, 60)],
      'triples': [(3, 100), (3, 100)],
      'tiny': [(12, 2.5), (12, 2.5), (12, 2.5)],
      'bar': [(10, 20), (10, 20), (10, 20)],
      'zero': [(12, 0), (12, 0)],
    };
    for (final id in const [press, bench, 'I4hDWkc']) {
      for (final MapEntry(:key, :value) in shapes.entries) {
        test('$id $key', () {
          for (final ago in const [3, 20, 40, 120]) {
            for (final energy in const [null, 1, 2, 5]) {
              for (final note in const ['', 'pain']) {
                fit.sessions.clear();
                did(ago, id, [for (final (r, kg) in value) LoggedSet(r, fit.isRepsOnly(id) ? 0 : kg, note: note)]);
                fit.startWithExercise(id);
                if (energy != null) fit.setSessionEnergy(energy);
                check(id, '$key, $ago days, energy $energy $note');
                fit.discardSession();
              }
            }
          }
        });
      }
    }

    test('one rep in the try: reps first, and the words say so', () {
      did(3, press, [LoggedSet(1, 15), LoggedSet(12, 12.5), LoggedSet(12, 12.5)]);
      fit.startWithExercise(press);
      final a = fit.hintFor(0)!;
      expect((a.kind, a.reason!.kind), (AdviceKind.moreReps, AdviceFactKind.tryShort));
      expect(hintFactText(press, a, a.reason!), startsWith('You did 1 rep with 15 kg last time.'));
      expect(a.sets.first, (reps: 13, kg: 12.5));
    });
  });
}
