import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gymmane/l10n/l10n.dart';
import 'package:gymmane/services/local_store.dart';
import 'package:gymmane/state/fit_state.dart';
import 'package:gymmane/theme/app_theme.dart';
import 'package:gymmane/widgets/today_cards.dart';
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
  });

  void night(double hours, {int? quality, List<String> tags = const []}) {
    final wake = todayDate().add(const Duration(hours: 7));
    fit.saveSleep(bed: wake.subtract(Duration(minutes: (hours * 60).round())), wake: wake, quality: quality, tags: tags);
  }

  String card() => [for (final r in fit.coach!.reasons) coachReasonText(r)].join(' · ');

  group('sleep advice', () {
    test('an awful night is never praised, whatever the hours', () {
      night(8, quality: 1, tags: const ['woke']);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('Rough night'));
      expect(fit.coach!.load, CoachLoad.light);
      expect(fit.readinessFor('chest').tiring, isNotEmpty);
      expect(fit.readinessFor('chest').fine.map((f) => f.kind.name), isNot(contains('sleptFine')));
    });

    test('praise needs enough hours and a rating of okay or better', () {
      night(8, quality: 3);
      expect(card(), contains(t.coachGoodSleep));
    });

    test('without a rating only the hours are said', () {
      night(7 + 50 / 60);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('7h 50m of sleep'));
      expect(fit.coach!.load, CoachLoad.ready);
    });

    test('a night with waking is not praised', () {
      night(8, quality: 4, tags: const ['woke']);
      expect(card(), isNot(contains(t.coachGoodSleep)));
      expect(card(), contains('not a calm night'));
    });
  });

  testWidgets('the advice card follows a new mood at once', (tester) async {
    fit.saveMood(2);
    await tester.pumpWidget(MaterialApp(theme: AppTheme.dark, home: const Scaffold(body: _Held())));
    expect(find.textContaining(t.coachLowMood), findsOneWidget);
    fit.saveMood(5);
    await tester.pump();
    expect(find.textContaining(t.coachLowMood), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
  });
}

class _Held extends StatelessWidget {
  const _Held();

  @override
  Widget build(BuildContext context) => const CoachCard();
}
