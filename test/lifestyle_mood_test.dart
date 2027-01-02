import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/app/gymmane_app.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/models/lifestyle.dart';
import 'package:gymmane/models/next_set_advice.dart' show AdviceFactKind;
import 'package:gymmane/models/ready_score.dart';
import 'package:gymmane/models/wellness.dart';
import 'package:gymmane/models/workout.dart';
import 'package:gymmane/screens/help_topics.dart';
import 'package:gymmane/screens/lifestyle_screen.dart';
import 'package:gymmane/screens/wellness_screen.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_colors.dart';
import 'package:gymmane/theme/mood_scale.dart';
import 'package:gymmane/widgets/call_line.dart';
import 'package:gymmane/widgets/day_answers.dart';
import 'package:gymmane/widgets/log_sheet.dart';
import 'package:gymmane/widgets/ready_card.dart' show readyReasonText;
import 'package:gymmane/widgets/day_head.dart';
import 'package:sync/sync.dart';
import 'package:shared_preferences/shared_preferences.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance();
  final y = b.computeLuminance();
  return (math.max(x, y) + 0.05) / (math.min(x, y) + 0.05);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  DateTime ago(int n) => shiftDays(todayDate(), -n);

  void adult([int age = 30]) {
    fit.profile.open.remove('age');
    fit.profile.birthday = null;
    fit.profile.age = age;
  }

  void night(int n, double hours, {int? quality, List<String>? tags}) {
    final wake = atClock(ago(n), 7, 0);
    fit.saveSleep(bed: wake.subtract(Duration(minutes: (hours * 60).round())), wake: wake, quality: quality, tags: tags);
  }

  setUpAll(() async {
    for (final f in jsonDecode(await rootBundle.loadString('FontManifest.json')) as List) {
      final loader = FontLoader(f['family'] as String);
      for (final a in f['fonts'] as List) {
        loader.addFont(rootBundle.load(a['asset'] as String));
      }
      await loader.load();
    }
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    fit.onboarded = true;
    fit.nudgeAsked = true;
    fit.gamification = false;
    fit.setLanguage('en');
  });

  group('answers per step', () {
    test('every step has 6 to 9 own answers with a name, for mood and for sleep', () {
      for (final (steps, all, name) in [(kMoodSteps, kMoodTags, moodTagName), (kSleepSteps, kSleepTags, sleepTagName)]) {
        expect(steps.keys, [1, 2, 3, 4, 5]);
        for (final list in steps.values) {
          expect(list.length, inInclusiveRange(6, 9));
          expect(list.toSet().length, list.length);
          expect(all, containsAll(list));
        }
        expect({for (final s in steps.values) s.join()}.length, 5);
        for (final id in all) {
          expect(name(id), isNot(id), reason: id);
        }
        expect({for (final id in all) name(id)}.length, all.length);
      }
      expect({for (var i = 1; i <= 5; i++) moodAsk(i)}.length, 5);
      expect({for (var i = 1; i <= 5; i++) sleepAsk(i)}.length, 5);
    });

    test('the first eight mood and six sleep answers still exist', () {
      expect(kMoodTags, containsAll(['energised', 'calm', 'focused', 'stressed', 'tired', 'sore', 'anxious', 'unwell']));
      expect(kSleepTags, containsAll(['woke', 'nightmares', 'snoring', 'screen', 'meal', 'alcohol']));
    });

    test('a new step keeps what fits and own words, and gives back what it dropped', () {
      final r = tagsForStep(['tired', 'company', 'own:Cricket'], 5, sleep: false);
      expect(r.kept, ['company', 'own:Cricket']);
      expect(r.dropped, ['tired']);
    });

    test('own mood words are saved, damaged ones are ignored', () {
      final tag = fit.addMoodTag('  Cricket   match ');
      expect(tag, 'own:Cricket match');
      expect(fit.addMoodTag('cricket match'), tag);
      fit.saveMood(4, tags: ['calm', tag]);
      final raw = fit.exportJson();
      fit.resetAllData();
      expect(fit.ownMoodTags, isEmpty);
      expect(fit.importJson(raw), isTrue);
      expect(fit.moods.single.tags, ['calm', tag]);
      expect(fit.ownMoodTags, [tag]);
      expect(moodTagName(tag), 'Cricket match');
    });

    test('an own sleep word never turns into another answer', () {
      expect(sleepTagName(fit.addSleepTag('stress')), 'Stress');
      expect(fit.addSleepTag('Meal'), 'meal');
      expect(fit.addSleepTag('Tea'), 'Tea');
    });

    test('new answers reach the weight hint', () {
      for (final (tag, tired, sick) in [
        ('tired', true, false),
        ('pain', true, false),
        ('badSleep', true, false),
        ('unwell', false, true),
        ('proud', false, false),
      ]) {
        fit.saveMood(3, tags: [tag]);
        final r = fit.readinessFor('chest');
        expect((r.feltTired, r.sick), (tired, sick), reason: tag);
      }
      fit.saveMood(3, tags: ['badSleep']);
      night(0, 7, quality: 2);
      expect(fit.readinessFor('chest').feltTired, isFalse, reason: 'the bad night is already counted once');
    });

    test('a night with mosquitoes is not called good sleep', () {
      night(0, 8, quality: 4, tags: ['mosquito']);
      expect(fit.sleepOn(todayDate())!.praised, isFalse);
    });

    test('five hard days in a row give the calm card, closing it lasts two weeks', () {
      for (var i = 0; i < 4; i++) {
        fit.saveMood(1, date: atClock(ago(i), 20, 0));
      }
      expect(fit.heavyDays, isFalse);
      fit.saveMood(1, date: atClock(ago(5), 20, 0));
      expect(fit.heavyDays, isTrue);
      fit.closeHeavyDays();
      expect(fit.heavyDays, isFalse);
      final raw = fit.exportJson();
      fit.importJson(raw);
      expect(fit.heavyDays, isFalse);
      expect(manyHeavyDays(fit.moods, shiftDays(todayDate(), 14)), isFalse);
      fit.saveMood(2);
      expect(manyHeavyDays(fit.moods, todayDate()), isFalse);
    });
  });

  test('a mood and a night can be removed and brought back', () {
    fit.saveMood(4, tags: ['calm'], note: 'x');
    night(0, 7, quality: 3);
    final mood = fit.moods.single;
    final sleep = fit.sleepLog.single;
    fit.deleteMood(mood);
    fit.deleteSleep(sleep);
    expect((fit.moods.length, fit.sleepLog.length), (0, 0));
    fit.saveMood(1);
    fit.restoreMood(mood);
    fit.restoreSleep(sleep);
    expect(fit.moods.single.toJson(), mood.toJson());
    expect(fit.sleepLog.single.toJson(), sleep.toJson());
  });

  testWidgets('a help line only opens the phone app with its number, and says the number if there is none', (tester) async {
    final opened = <String>[];
    var works = true;
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'launch' && works) opened.add((call.arguments as Map)['url'] as String);
      return works;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(extensions: const [GymColors.light]),
      home: Scaffold(body: Column(children: [for (final h in HelpNumber.values) CallLine(h)])),
    ));
    for (final h in HelpNumber.values) {
      expect(h.label.replaceAll(' ', ''), contains(h.number));
      expect(h.label, contains('India'));
      await tester.tap(find.text(h.label));
      await tester.pump();
    }
    expect(opened, ['tel:14416', 'tel:1800112356', 'tel:14446']);
    works = false;
    await tester.tap(find.text(HelpNumber.teleManas.label));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text(t.callFailed('14416')), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });

  group('colours', () {
    test('the features of every face can be read, chosen and not chosen, in every theme', () {
      for (final gc in [GymColors.dark, GymColors.amoled, GymColors.light]) {
        for (var v = 1; v <= 5; v++) {
          expect(contrast(kInk, moodColor(v)), greaterThanOrEqualTo(4.5), reason: 'chosen $v');
          expect(contrast(gc.text, moodSoftColor(gc, v)), greaterThanOrEqualTo(4.5), reason: 'soft $v');
        }
      }
    });

    test('hue goes one way from red to green', () {
      final hues = [for (final c in kMoodScale) HSVColor.fromColor(c).hue];
      expect([...hues]..sort(), hues);
      expect(hues.first, lessThan(15));
      expect(hues.last, greaterThan(130));
    });
  });

  group('lifestyle rules', () {
    test('compare says less, more, about the same or unclear, and waits for 8 days on each side', () {
      List<double> around(double v, double by) => [for (var i = 0; i < 8; i++) v + (i.isEven ? by : -by)];
      LifeGap gap(List<double> a, List<double> b) => compareLife(a, b, smallest: kSleepGapMin)!.gap;
      expect(compareLife(around(400, 5).take(7).toList(), around(440, 5), smallest: 20), isNull);
      expect(gap(around(400, 5), around(440, 5)), LifeGap.less);
      expect(gap(around(440, 5), around(400, 5)), LifeGap.more);
      expect(gap(around(440, 5), around(430, 5)), LifeGap.same);
      expect(gap(around(400, 120), around(440, 120)), LifeGap.unclear);
    });

    test('a week counts unanswered days apart from days without', () {
      final w = lifeWeek([const LifeNote.no(), null, const LifeNote.yes(2.5), const LifeNote.yes()]);
      expect((w.total, w.atLeast, w.free, w.open), (3.5, true, 1, 1));
    });

    test('damaged values are ignored', () {
      for (final bad in [-1, 'x', null, double.nan, double.infinity, false]) {
        expect(LifeNote.fromJson(bad, 40), isNull, reason: '$bad');
      }
      expect(LifeNote.fromJson(999, 40)!.amount, 40);
      expect(LifeAim.fromJson(['free', 99])!.target, 7);
      expect(LifeAim.fromJson(['zzz', 2]), isNull);
      fit.loadLifestyle({'on': 'x', 'log': {'alcohol': [1], 'zzz': {}, 'weed': {'bad': 1}}, 'aims': {'masturbation': ['most', 3]}});
      expect(fit.lifestyleJson(), anyOf(isNull, {'on': []}));
    });
  });

  group('lifestyle state', () {
    test('needs an age of 18 or more', () {
      expect(fit.lifeNeedsAge, isTrue);
      fit.setLifeKind(LifeKind.alcohol, true);
      expect(fit.lifeOn, isFalse);
      adult(17);
      fit.setLifeKind(LifeKind.alcohol, true);
      expect((fit.lifeOn, fit.lifeAllowed, fit.lifestyleJson()), (false, false, null));
      fit.goHome();
      fit.goLifestyle();
      expect(fit.route, 'home');
      expect(helpTopics().any((h) => h.id == 'life'), isFalse);
      adult(18);
      fit.setLifeKind(LifeKind.alcohol, true);
      expect(fit.lifeOn, isTrue);
      expect(helpTopics().any((h) => h.id == 'life'), isTrue);
      adult(17);
      expect((fit.lifeOn, fit.lifeOnHome, fit.lifeKinds.isEmpty), (false, false, true));
    });

    test('is saved, restored, changed, removed, deleted and reset', () {
      adult();
      for (final k in LifeKind.values) {
        fit.setLifeKind(k, true);
      }
      fit.setLifeNote(LifeKind.alcohol, ago(0), const LifeNote.yes(1.5));
      fit.setLifeNote(LifeKind.weed, ago(1), const LifeNote.no());
      fit.setLifeNote(LifeKind.masturbation, ago(1), const LifeNote.yes());
      fit.setLifeAim(LifeKind.cigarettes, const LifeAim(LifeAimKind.most, 20));
      fit.setLifeAim(LifeKind.masturbation, const LifeAim(LifeAimKind.most, 1));
      fit.setLifeOnHome(false);
      final raw = fit.exportJson();
      fit.resetAllData();
      expect((fit.hasLifeData, fit.lifestyleJson()), (false, null));
      expect(fit.importJson(raw), isTrue);
      expect(fit.lifeNote(LifeKind.alcohol, ago(0)), const LifeNote.yes(1.5));
      expect(fit.lifeNote(LifeKind.weed, ago(1)), const LifeNote.no());
      expect(fit.lifeNote(LifeKind.masturbation, ago(1)), const LifeNote.yes());
      expect(fit.lifeNote(LifeKind.weed, ago(0)), isNull);
      expect(fit.lifeAim(LifeKind.cigarettes)!.target, 20);
      expect(fit.lifeAim(LifeKind.masturbation), isNull);
      expect((fit.lifeOn, fit.lifeOnHome), (true, false));
      fit.setLifeNote(LifeKind.weed, ago(1), null);
      expect(fit.lifeNote(LifeKind.weed, ago(1)), isNull);
      fit.saveMood(4);
      fit.forgetLifestyle();
      expect((fit.hasLifeData, fit.lifeOn, fit.moods.length), (false, false, 1));
      expect(fit.exportJson(), isNot(contains('lifestyle')));
    });

    test('two phones merge day by day', () {
      final a = {'lifestyle': {'on': ['alcohol'], 'log': {'alcohol': {'2026-01-01': 0}}}};
      final b = {'lifestyle': {'on': ['alcohol'], 'log': {'alcohol': {'2026-01-02': true}, 'weed': {'2026-01-01': 2}}}};
      final log = (mergeStates(a, b, incomingNewer: true)['lifestyle'] as Map)['log'] as Map;
      expect(log, {'alcohol': {'2026-01-01': 0, '2026-01-02': true}, 'weed': {'2026-01-01': 2}});
    });

    test('alcohol in the sleep note fills the evening before, and the other way round', () {
      adult();
      night(0, 7, tags: ['alcohol', 'woke']);
      expect(fit.lifeNote(LifeKind.alcohol, ago(1)), const LifeNote.yes());
      expect(fit.lifeFromSleep(LifeKind.alcohol, ago(1)), isTrue);
      expect(fit.lifeNote(LifeKind.weed, ago(1)), isNull);
      fit.setLifeKind(LifeKind.alcohol, true);
      expect(fit.drankBefore(ago(0)), isTrue);
      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.no());
      expect(fit.sleepOn(ago(0))!.tags, ['woke'], reason: 'one answer, not two that disagree');
      expect(fit.drankBefore(ago(0)), isFalse);
      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.yes(2));
      expect(fit.drankBefore(ago(0)), isTrue);
    });

    test('own numbers use the night after, and unanswered days stay out', () {
      adult();
      fit.setLifeKind(LifeKind.alcohol, true);
      for (var i = 1; i <= 16; i++) {
        fit.setLifeNote(LifeKind.alcohol, ago(i), i.isEven ? const LifeNote.yes() : const LifeNote.no());
        night(i - 1, i.isEven ? 6.4 : 7.2);
      }
      night(17, 3);
      final c = fit.lifeCompare(LifeKind.alcohol, LifeOutcome.sleep)!;
      expect((c.gap, c.withDays, c.withoutDays), (LifeGap.less, 8, 8));
      expect(lifeAnswerText(LifeKind.alcohol, LifeOutcome.sleep, c), 'After evenings with alcohol you slept 48 minutes less.');
      expect(fit.lifeCompare(LifeKind.alcohol, LifeOutcome.mood), isNull);
      expect(fit.lifeCompare(LifeKind.masturbation, LifeOutcome.sleep), isNull);
    });

    test('the quiet help line comes for much alcohol or an aim, never for masturbation', () {
      adult();
      expect(LifeKind.values.any(fit.lifeHelpDue), isFalse);
      for (var i = 0; i < 6; i++) {
        fit.setLifeNote(LifeKind.alcohol, ago(i), const LifeNote.yes(1));
      }
      fit.setLifeAim(LifeKind.cigarettes, const LifeAim(LifeAimKind.free, 3));
      expect(LifeKind.values.where(fit.lifeHelpDue), [LifeKind.alcohol, LifeKind.cigarettes]);
    });

    test('the colour of a day goes from blue over yellow to red', () {
      double heat(LifeKind k, double n) => lifeHeat(k, LifeNote.yes(n));
      expect([for (final n in [1.0, 2.0, 3.0, 4.0, 9.0]) heat(LifeKind.masturbation, n)], [0, 0.5, 0.75, 1, 1]);
      expect([for (final n in [1.0, 3.0, 6.0]) heat(LifeKind.alcohol, n)], [0, 0.5, 1]);
      expect([for (final n in [1.0, 5.0, 10.0, 15.0]) heat(LifeKind.cigarettes, n)], [0, 0.5, 0.75, 1]);
      expect(lifeHeat(LifeKind.weed, const LifeNote.yes()), 0);
      expect(lifeHeat(LifeKind.weed, const LifeNote.no()), 0);
      for (final gc in [GymColors.dark, GymColors.light]) {
        expect([for (final h in [0.0, 0.5, 1.0]) lifeDotColor(gc, h)], [gc.accent, kBib, gc.danger]);
      }
    });

    test('alcohol, cigarettes and weed lower the ready score for a day, and hold the weights back', () {
      adult();
      for (final k in LifeKind.values) {
        fit.setLifeKind(k, true);
      }
      fit.sleepLog.add(SleepEntry(id: 's', bed: atClock(ago(1), 23, 0), wake: atClock(ago(0), 7, 30), quality: 4));
      fit.saveMood(4);
      fit.sessions.add(LoggedSession(atClock(ago(3), 9, 0), 3000, [LoggedExercise('EIeI8Vf', 'Bench', 'chest', [LoggedSet(8, 60)])]));
      fit.setLifeNote(LifeKind.alcohol, ago(0), const LifeNote.no());
      final before = fit.ready!;
      expect((before.habitsOff, before.level, fit.lifeLoad), (0, ReadyLevel.go, kNoLifeLoad));

      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.yes(1));
      expect(fit.lifeLoad, (off: 5, points: 0));
      expect(fit.ready!.number, lessThan(before.number!));
      expect(fit.ready!.level, ReadyLevel.go);
      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.yes(3));
      expect((fit.ready!.habitsOff, fit.ready!.level), (10, ReadyLevel.steady));
      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.yes(7));
      expect((fit.ready!.habitsOff, fit.ready!.level, fit.ready!.tip), (20, ReadyLevel.easy, ReadyTip.lighter));
      expect(fit.readinessFor('chest').tiring.single.fact.kind, AdviceFactKind.habits);
      expect(fit.ready!.reasons.map(readyReasonText), contains(t.rdWhyHabits));
      for (final word in [t.lifeAlcohol, t.lifeMasturbation]) {
        expect(fit.ready!.reasons.map(readyReasonText).join(' '), isNot(contains(word)));
      }

      fit.setLifeCounts(false);
      expect((fit.ready!.habitsOff, fit.ready!.number), (0, before.number));
      expect(fit.lifestyleJson()!['score'], isFalse);
      fit.setLifeCounts(true);
      fit.setLifeNote(LifeKind.alcohol, ago(2), const LifeNote.yes(9));
      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.no());
      expect(fit.lifeLoad, kNoLifeLoad, reason: 'two days later it is over');
      fit.setLifeNote(LifeKind.cigarettes, ago(0), const LifeNote.yes(20));
      fit.setLifeNote(LifeKind.weed, ago(0), const LifeNote.yes());
      expect(fit.lifeLoad, (off: 20, points: 1));
    });

    test('masturbation counts only when the own notes show worse sleep or mood', () {
      adult();
      for (final k in LifeKind.values) {
        fit.setLifeKind(k, true);
      }
      for (var i = 0; i < 4; i++) {
        fit.setLifeNote(LifeKind.masturbation, ago(i), const LifeNote.yes(5));
      }
      expect(fit.lifeLoad, kNoLifeLoad);
      for (var i = 0; i < 24; i++) {
        final yes = i.isOdd;
        fit.setLifeNote(LifeKind.masturbation, ago(i), yes ? const LifeNote.yes(1) : const LifeNote.no());
        if (i > 0) {
          fit.sleepLog.add(SleepEntry(
              id: '$i', bed: atClock(ago(i), 23, 0), wake: atClock(ago(i - 1), yes ? 5 : 7, 30 + i % 3), quality: 3));
        }
      }
      fit.sleepLog.sort((a, b) => a.wake.compareTo(b.wake));
      fit.persistNow();
      expect(fit.lifeCompare(LifeKind.masturbation, LifeOutcome.sleep)!.gap, LifeGap.less);
      expect(fit.lifeLoad, (off: 5, points: 0));
    });

    test('nothing outside its own files knows the lifestyle notes', () {
      const allowed = {
        'lib/models/lifestyle.dart', 'lib/state/lifestyle_state.dart',
        'lib/wear/wear_sync.dart', 'lib/screens/lifestyle_screen.dart',
        'lib/state/fit_state.dart', 'lib/screens/home_screen.dart', 'lib/screens/help_topics.dart',
        'lib/screens/wellness_screen.dart', 'lib/widgets/day_answers.dart', 'lib/app/app_shell.dart',
      };
      final word = RegExp(r'lifestyle|lifeNote|LifeKind|lifeKinds|_life\b|drankBefore', caseSensitive: true);
      final found = [
        for (final dir in ['lib', 'mcp/lib', 'packages/sync/lib', 'wear/lib'])
          if (Directory(dir).existsSync())
            for (final f in Directory(dir).listSync(recursive: true).whereType<File>())
              if (f.path.endsWith('.dart') && !f.path.contains('/l10n/') && !allowed.contains(f.path) && word.hasMatch(f.readAsStringSync())) f.path,
      ];
      expect(found, isEmpty);
    });
  });

  for (final (size, scale) in [(const Size(320, 640), 1.3), (const Size(320, 640), 1.6), (const Size(360, 780), 1.3)]) {
    testWidgets('pages and sheets fit at $size x $scale', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 250));
        }
        expect(tester.takeException(), isNull);
      }

      Future<void> tapOn(Finder f) async {
        await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
        await tester.pump(const Duration(milliseconds: 100));
        await tester.tap(f);
        await settle();
      }

      fit.saveSleep(bed: ago(1).add(const Duration(hours: 23)), wake: todayDate().add(const Duration(hours: 6)));
      fit.goHome();
      await tester.pumpWidget(const GymManeApp());
      await settle();
      fit.goWellness();
      await settle();
      expect(find.byType(FacePicker), findsOneWidget);

      await tapOn(find.text(t.wellMood1).first);
      expect(find.text(t.moodAsk1), findsOneWidget);
      expect(find.text(t.moodKindLine), findsOneWidget);
      await tapOn(find.widgetWithText(AnswerChip, t.moodTagTired));
      await tapOn(find.widgetWithText(AnswerChip, t.moodTagLonely));
      await tapOn(find.text(t.wellMood5).first);
      expect(find.text(t.moodAsk5), findsOneWidget);
      expect(fit.moodOn(todayDate())!.tags, isEmpty);
      await tapOn(find.text(t.undo));
      expect(fit.moodOn(todayDate())!.value, 1);
      expect(fit.moodOn(todayDate())!.tags, ['tired', 'lonely']);

      expect(find.text(t.callTeleManas), findsOneWidget);
      await tapOn(find.text(t.moodRemove));
      expect(fit.moodOn(todayDate()), isNull);
      await tapOn(find.text(t.undo));
      expect(fit.moodOn(todayDate())!.tags, ['tired', 'lonely']);

      showMoodSheet(tester.element(find.byType(WellnessScreen)), ago(1));
      await settle();
      await tapOn(find.text(t.wellMood4).last);
      expect(fit.moodOn(ago(1))!.value, 4);
      await tapOn(find.text('Done').last);

      fit.goLifestyle();
      await settle();
      expect(find.text(t.lifeAgeTitle), findsOneWidget);
      expect(find.text(t.lifeAlcohol), findsNothing);
      fit.updateProfile(birthday: DateTime(1990, 5, 5));
      await settle();
      await tapOn(find.text(t.lifeAlcohol));
      expect(fit.lifeKinds, [LifeKind.alcohol]);
      await tester.drag(find.byType(ListView).last, const Offset(0, 900));
      await settle();
      await tapOn(find.text(t.lifeYes).first);
      expect(fit.lifeNote(LifeKind.alcohol, todayDate()), const LifeNote.yes());
      await tapOn(find.widgetWithText(AnswerChip, '${t.lifeLargePeg} +2'));
      expect(fit.lifeNote(LifeKind.alcohol, todayDate()), const LifeNote.yes(2));
      await tapOn(find.text(t.lifeRemove));
      expect(fit.lifeNote(LifeKind.alcohol, todayDate()), isNull);
      final page = find.descendant(of: find.byType(LifestyleScreen), matching: find.byType(Scrollable)).first;
      tester.state<ScrollableState>(page).position.jumpTo(0);
      await settle();
      await tester.scrollUntilVisible(find.text(t.lifeKnowTitle), 100, scrollable: page);
      await settle();
      await tapOn(find.text(t.lifeKnowTitle));
      expect(find.text(t.lifeKnowAlcohol), findsOneWidget);
      expect(find.text(t.lifeKnowWeed), findsNothing);
      for (final (k, line) in [(LifeKind.alcohol, HelpNumber.deaddiction), (LifeKind.cigarettes, HelpNumber.quitline)]) {
        showLifeHelpSheet(tester.element(find.byType(LifestyleScreen)), k);
        await settle();
        expect(find.text(line.label), findsOneWidget);
        await tapOn(find.text('Done').last);
      }
      showLifeAimSheet(tester.element(find.byType(LifestyleScreen)), LifeKind.alcohol);
      await settle();
      await tapOn(find.text(t.lifeAimFree));
      expect(fit.lifeAim(LifeKind.alcohol)!.kind, LifeAimKind.free);
      await tapOn(find.text('Done').last);

      fit.setLifeNote(LifeKind.alcohol, ago(1), const LifeNote.yes(2));
      fit.deleteSleep(fit.sleepOn(todayDate())!);
      showSleepSheet(tester.element(find.byType(LifestyleScreen)));
      await settle();
      expect(tester.widget<AnswerChip>(find.widgetWithText(AnswerChip, t.sleepTagAlcohol)).on, isTrue);
      Navigator.of(tester.element(find.byType(SleepSheet))).pop();
      await settle();

      fit.goHome();
      await settle();
      await tester.scrollUntilVisible(find.byType(LifeHomeCard), 200, scrollable: find.byType(Scrollable).first);
      await settle();
      final row = tester.widgetList<Text>(find.descendant(of: find.byType(LifeHomeCard), matching: find.byType(Text)));
      expect([for (final w in row) w.data], [t.lifeTitle, t.hmLifeOpen]);
      expect(find.text(t.lifeAlcohol), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    });
  }
}
