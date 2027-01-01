// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get languageName => 'Polski';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% vs poprzedni miesiąc';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Poziom $level · $streak';
  }

  @override
  String get save => 'ZAPISZ';

  @override
  String get cancel => 'Anuluj';

  @override
  String get cancelCaps => 'ANULUJ';

  @override
  String get deleteCaps => 'USUŃ';

  @override
  String get done => 'GOTOWE';

  @override
  String get set => 'Ustaw';

  @override
  String get home => 'START';

  @override
  String get progress => 'POSTĘP';

  @override
  String get exercises => 'ĆWICZENIA';

  @override
  String get settings => 'USTAWIENIA';

  @override
  String get today => 'DZISIAJ';

  @override
  String get thisWeek => 'TEN TYDZIEŃ';

  @override
  String get recommended => 'POLECANE';

  @override
  String get goal => 'CEL';

  @override
  String get volume => 'OBJĘTOŚĆ';

  @override
  String get setsToday => 'SERIE DZISIAJ';

  @override
  String get prs => 'REKORDY';

  @override
  String get todaysFocus => 'DZISIEJSZY CEL';

  @override
  String get todaysRoutine => 'DZISIEJSZY PLAN';

  @override
  String get startWorkout => 'ROZPOCZNIJ TRENING';

  @override
  String get routines => 'PLANY';

  @override
  String get tools => 'NARZĘDZIA';

  @override
  String get firstSessionHint => 'Wybierz mięśnie i zapisz pierwszy trening';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ćwiczeń', one: '$n ćwiczenie');
    return '$_temp0';
  }

  @override
  String get pushDay => 'DZIEŃ PUSH';

  @override
  String get pullDay => 'DZIEŃ PULL';

  @override
  String get legDay => 'NOGI';

  @override
  String get pushFocus => 'Klatka · Barki · Triceps';

  @override
  String get pullFocus => 'Plecy · Biceps · Kaptury';

  @override
  String get legFocus => 'Czworogłowe · Dwugłowe uda · Pośladki';

  @override
  String get train => 'TRENUJ';

  @override
  String get step1 => 'KROK 1 Z 2';

  @override
  String get step2 => 'KROK 2 Z 2';

  @override
  String get chooseFocus => 'WYBIERZ CEL';

  @override
  String get buildSession => 'UŁÓŻ TRENING';

  @override
  String get tapMuscles => 'Dotknij mięśni, które chcesz trenować, z przodu i z tyłu.';

  @override
  String get continueBtn => 'DALEJ';

  @override
  String get nothingForFocus => 'Brak ćwiczeń dla tego celu';

  @override
  String get goBackPick => 'Wróć i wybierz mięsień, dla którego masz ćwiczenia w bibliotece.';

  @override
  String pickedHint(int n) {
    return 'Ułożyliśmy trening. Dotknij, aby dodać lub usunąć dowolne z $n ćwiczeń.';
  }

  @override
  String get pickAnExercise => 'WYBIERZ ĆWICZENIE';

  @override
  String get searchAllExercises => 'Szukaj ćwiczenia…';

  @override
  String get noExercisesMatch => 'Brak pasujących ćwiczeń';

  @override
  String get createItInstead => 'Utwórz własne ćwiczenie';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ĆWICZEŃ', one: '$n ĆWICZENIE');
    return 'START · $_temp0';
  }

  @override
  String get inProgress => 'W TOKU';

  @override
  String get paused => 'WSTRZYMANO';

  @override
  String get last => 'OSTATNIO';

  @override
  String get rest => 'ODPOCZYNEK';

  @override
  String get skip => 'POMIŃ';

  @override
  String get addSet => '+ DODAJ SERIĘ';

  @override
  String get finishSession => 'ZAKOŃCZ TRENING';

  @override
  String get setDone => 'SERIA UKOŃCZONA';

  @override
  String get lwRest => 'Rest';

  @override
  String get lwYourTurn => 'Your turn';

  @override
  String lwSetDone(int n) {
    return 'Set $n done';
  }

  @override
  String get usualMine => 'My usual';

  @override
  String get usualSuggested => 'Suggested';

  @override
  String usualFrom(int n, String muscles) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'From your last $n $muscles days',
      one: 'From your last $muscles day',
    );
    return '$_temp0';
  }

  @override
  String get usualStartEmpty => 'Start empty';

  @override
  String get usualEmpty => 'Nothing picked yet. Search, or tap an exercise below.';

  @override
  String get usualPicked => 'Your picks';

  @override
  String get usualBefore => 'You did these before';

  @override
  String get lwWarmDone => 'Warm-up done';

  @override
  String get lwWarm => 'Warm-up';

  @override
  String lwSideDone(int n) {
    return 'Set $n, first side done';
  }

  @override
  String get lwHalf => 'First side done';

  @override
  String lwReps(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return '$_temp0';
  }

  @override
  String lwSides(int l, int r) {
    return '$l left, $r right';
  }

  @override
  String lwWith(String what, String weight) {
    return '$what with $weight';
  }

  @override
  String lwIn(String far, String time) {
    return '$far in $time';
  }

  @override
  String get lwUnitReps => 'reps';

  @override
  String get lwUnitLeft => 'left';

  @override
  String get lwUnitRight => 'right';

  @override
  String get lwUnitTime => 'time';

  @override
  String get lwUnitSide => 'each side';

  @override
  String lwGoal(String reps) {
    return 'Goal: $reps reps';
  }

  @override
  String lwSetsDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets done', one: '1 set done');
    return '$_temp0';
  }

  @override
  String lwWarmAndSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Warm-up and $n sets done',
      one: 'Warm-up and 1 set done',
    );
    return '$_temp0';
  }

  @override
  String get lwShowSets => 'Show the sets again';

  @override
  String get lwOpenSet => 'Change this set';

  @override
  String get lwPickSet => 'Do this set next';

  @override
  String get lwNotYet => 'Not done yet';

  @override
  String get lwFold => 'Close';

  @override
  String get lwAddSet => 'Add set';

  @override
  String get lwWarmSets => 'Warm-up sets';

  @override
  String get lwHow => 'How to, swap';

  @override
  String lwMore(int n) {
    return '$n more';
  }

  @override
  String lwMoreHints(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more hints', one: '$n more hint');
    return '$_temp0';
  }

  @override
  String get lwFinish => 'Finish workout';

  @override
  String get lwAllDone => 'All done';

  @override
  String get lwAllDoneSub => 'Every set is ticked';

  @override
  String get lwNext => 'Next';

  @override
  String get lwPause => 'Pause';

  @override
  String get lwGoOn => 'Go on';

  @override
  String lwLast(String set) {
    return 'Last time $set';
  }

  @override
  String lwResting(String time) {
    return 'Rest, $time left';
  }

  @override
  String get lwPinned => 'Your pinned note';

  @override
  String lwSetsOf(int done, int total) {
    return '$done of $total sets';
  }

  @override
  String lwPlan(String next) {
    return 'Aim for $next';
  }

  @override
  String get lwHowMore => 'How to, more';

  @override
  String get lwDoneYour => 'Done, your';

  @override
  String get lwWorkoutWord => 'workout';

  @override
  String get lwLogYour => 'Logged, your';

  @override
  String get lwTime => 'time';

  @override
  String lwSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'sets', one: 'set');
    return '$_temp0';
  }

  @override
  String get lwLifted => 'lifted';

  @override
  String lwExercises(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'exercises', one: 'exercise');
    return '$_temp0';
  }

  @override
  String lwWorked(String muscles) {
    return 'Worked: $muscles';
  }

  @override
  String get lwHard => 'How hard was it?';

  @override
  String get lwRecordNew => 'New record';

  @override
  String lwAndMore(int n) {
    return 'and $n more';
  }

  @override
  String get lwAddPhotos => 'Add photos';

  @override
  String get lwSaveRoutine => 'Save routine';

  @override
  String get lwSaveChanges => 'Save changes';

  @override
  String get lwSeeAll => 'See or change every set';

  @override
  String get lwFirstMark => 'Your first time. This is the mark to beat.';

  @override
  String exPartsOf(String muscle) {
    return 'Parts of the $muscle';
  }

  @override
  String exMostOf(int a, int b) {
    String _temp0 = intl.Intl.pluralLogic(
      a,
      locale: localeName,
      other: '$a of $b work most',
      one: '$a of $b works most',
    );
    return '$_temp0';
  }

  @override
  String get exMost => 'works most';

  @override
  String get exHelps => 'helps';

  @override
  String get exNone => 'little or no work';

  @override
  String get exMoreParts => 'Show all parts';

  @override
  String get exFewerParts => 'Show fewer';

  @override
  String get exChangeMuscles => 'Change the muscles';

  @override
  String get exOneRep => 'Best for one rep';

  @override
  String get exOurEstimate => 'our estimate';

  @override
  String get exStart => 'Start with this exercise';

  @override
  String get exAdd => 'Add to this workout';

  @override
  String get exBack => 'Back to the workout';

  @override
  String get exRoutines => 'Routines';

  @override
  String exTimes(int n, String day) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '$n workout');
    return '$_temp0 since $day';
  }

  @override
  String get trainMuscles => 'Muscles';

  @override
  String get nextExercise => 'NASTĘPNE ĆWICZENIE';

  @override
  String get dropExerciseAction => 'Usuń ćwiczenie';

  @override
  String get restOff => 'Wył.';

  @override
  String get miniRest => 'Przerwa w rest-pause i cluster';

  @override
  String get miniRestHint => 'Przed seriami rest-pause lub cluster';

  @override
  String get gymPass => 'Karnet na siłownię';

  @override
  String get gymPassEmpty => 'Trzymaj tu kod swojej siłowni i wchodź bez karty';

  @override
  String get gymPassAdd => 'Dodaj karnet';

  @override
  String get gymPassScan => 'Zrób zdjęcie kodu';

  @override
  String get gymPassScanHint => 'Aparatem telefonu';

  @override
  String get gymPassPhoto => 'Ze zdjęcia lub zrzutu ekranu';

  @override
  String get gymPassPhotoHint => 'Na przykład zrzut ekranu z aplikacji twojej siłowni';

  @override
  String get gymPassType => 'Wpisz numer';

  @override
  String get gymPassTypeHint => 'Dla kodów kreskowych: numer wydrukowany pod spodem';

  @override
  String get gymPassNotFound => 'Na tym obrazie nie ma kodu QR. Spróbuj ostrzejszego albo wpisz numer.';

  @override
  String get gymPassName => 'Nazwa siłowni';

  @override
  String get gymPassDefaultName => 'Moja siłownia';

  @override
  String get gymPassCode => 'Kod';

  @override
  String get gymPassFormat => 'Rodzaj kodu';

  @override
  String get gymPassInvalid => 'Ten numer nie pasuje do tego rodzaju kodu';

  @override
  String get gymPassShowHint => 'Przyłóż go do czytnika. Jasność rośnie sama.';

  @override
  String get gymPassDeleted => 'Karnet usunięty';

  @override
  String get gymPassEdit => 'Edytuj karnet';

  @override
  String get gymPassShow => 'Pokaż przy wejściu';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Kolor';

  @override
  String get gymPassRescan => 'Odczytaj kod ponownie';

  @override
  String get gymPassReading => 'Odczytywanie kodu…';

  @override
  String get gymPassSettingHint => 'Karta siłowni w profilu';

  @override
  String get gymPassMember => 'Członek';

  @override
  String get widgetHintActivity => 'Twoja mapa dni treningowych';

  @override
  String get widgetHintStats => 'Seria, objętość i sesje z tego tygodnia';

  @override
  String get widgetHintBody => 'Mięśnie, które trenowałeś';

  @override
  String get widgetHintToday => 'W skrócie: trenowałeś dziś?';

  @override
  String get widgetHintWeek => 'Plan tygodnia dzień po dniu';

  @override
  String get supportHintBug => 'Napisz mi na GitHubie, co się zepsuło';

  @override
  String get supportHintFeature => 'Zaproponuj pomysł na aplikację';

  @override
  String get supportHintStar => 'Pomaga, by więcej osób ją znalazło';

  @override
  String get supportHintCoffee => 'Wspiera rozwój. Za darmo i bez reklam';

  @override
  String get bodyweightNoteHint => 'Dodaj notatkę: jak się czujesz, co testujesz… (opcjonalnie)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Używaj $unit w tym ćwiczeniu';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'POWTÓRZENIA';

  @override
  String weightCol(String unit) {
    return 'CIĘŻAR ($unit)';
  }

  @override
  String get repsTitle => 'POWTÓRZENIA';

  @override
  String weightTitle(String unit) {
    return 'CIĘŻAR ($unit)';
  }

  @override
  String get sessionComplete => 'TRENING ZAPISANY';

  @override
  String get finishHeadlinePr => 'Nowy rekord życiowy';

  @override
  String get finishHeadlineGoal => 'Cel tygodniowy osiągnięty';

  @override
  String get finishHeadlineStreak => 'Seria utrzymana';

  @override
  String get finishHeadlineDefault => 'Kolejny trening za tobą';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs ćwiczeniach',
      one: 'jednym ćwiczeniu',
    );
    return 'Podniosłeś więcej niż kiedykolwiek w $_temp0. Wynik został zapisany.';
  }

  @override
  String get finishBodyGoal => 'Udało ci się wykonać zaplanowaną liczbę treningów w tym tygodniu.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak dni z rzędu. Najtrudniejsze jest nie przestawać.';
  }

  @override
  String get finishBodyDefault => 'Zapisane i policzone. To regularność napędza postęp.';

  @override
  String get vsLastTime => 'VS POPRZEDNIO';

  @override
  String get firstTime => 'Pierwszy zapis';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nowe rekordy',
      one: '$n nowy rekord',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'CZAS';

  @override
  String get setsCaps => 'SERIE';

  @override
  String exerciseXofY(int i, int n) {
    return 'ĆWICZENIE $i Z $n';
  }

  @override
  String get decrease => 'Zmniejsz';

  @override
  String get increase => 'Zwiększ';

  @override
  String markSet(int n) {
    return 'Oznacz serię $n jako ukończoną';
  }

  @override
  String get pauseWorkout => 'Wstrzymaj trening';

  @override
  String get resumeWorkout => 'Wznów trening';

  @override
  String get discardTitle => 'Odrzucić trening?';

  @override
  String get discardBody => 'Serie z tego treningu zostaną utracone.';

  @override
  String get keepTraining => 'Trenuj dalej';

  @override
  String get prevExercise => 'Previous exercise';

  @override
  String get finishAskTitle => 'Save all sets as done?';

  @override
  String finishAskSome(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sets have numbers but no tick.',
      one: '$n set has numbers but no tick.',
    );
    return '$_temp0';
  }

  @override
  String get finishAskNone => 'Nothing is ticked yet, so nothing would be saved.';

  @override
  String get finishAskAll => 'Save all as done';

  @override
  String get finishAskTicked => 'Only the ticked ones';

  @override
  String get finishAskLeave => 'Leave without saving';

  @override
  String get finishShort => 'Finish';

  @override
  String get allSetsDone => 'All sets done';

  @override
  String get nothingSavedTag => 'NOT SAVED';

  @override
  String get nothingSavedTitle => 'Nothing ticked, nothing saved';

  @override
  String get nothingSavedBody => 'Go back, tick the sets you did, and finish again.';

  @override
  String get keepsRunning => 'Your workout keeps running';

  @override
  String get keepsPlace => 'Your workout is waiting for you';

  @override
  String get keepsRunningSub => 'Tap the bar below to go back.';

  @override
  String get workoutMenu => 'Workout menu';

  @override
  String get discardWorkout => 'Discard workout';

  @override
  String get howToDoIt => 'How to do it';

  @override
  String get firstTimeLight =>
      'Never done this? Start light. The last 2 reps should feel like work, not a fight.';

  @override
  String get firstTimeBar => 'This is the empty bar. A lighter bar or dumbbells are fine too.';

  @override
  String barAlready(String weight) {
    return 'The empty bar already weighs $weight. A lighter bar or dumbbells are fine too.';
  }

  @override
  String liftedSoFar(String w) {
    return '$w so far';
  }

  @override
  String get totalLifted => 'TOTAL LIFTED';

  @override
  String get setMoreKinds => 'More kinds';

  @override
  String setNumber(int n) {
    return 'Set $n';
  }

  @override
  String get setCopy => 'Copy set';

  @override
  String get trainedTitle => 'Have you trained with weights before?';

  @override
  String get trainedSub => 'We ask once, to pick the right start for you.';

  @override
  String get trainedNever => 'Never';

  @override
  String get trainedNeverSub => 'Start with a few easy moves';

  @override
  String get trainedBit => 'A bit';

  @override
  String get trainedBitSub => 'I know some of the moves';

  @override
  String get trainedRegular => 'Regularly';

  @override
  String get trainedRegularSub => 'I know my way around a gym';

  @override
  String get firstPlanTitle => 'Your first workouts';

  @override
  String firstPlanBody(int n) {
    return '$n easy moves for the whole body. You need no equipment. A rep is doing the move once, a set is a few reps in a row. Go slowly and rest as long as you like.';
  }

  @override
  String firstPlanDone(int n) {
    return 'Workout $n of 3 to get started';
  }

  @override
  String get firstPlanNormal => 'Show the normal suggestions';

  @override
  String get medalToast => 'New medal';

  @override
  String medalToastMany(int n) {
    return '$n new medals';
  }

  @override
  String get medalToastSee => 'See';

  @override
  String get bestLiftWhat =>
      'The most you could probably lift one time (also called 1RM), worked out from your sets.';

  @override
  String get discard => 'Odrzuć';

  @override
  String get notifRestChannel => 'Minutnik odpoczynku';

  @override
  String get notifRestChannelWhy => 'Powiadamia, gdy przerwa między seriami się skończy';

  @override
  String get notifAlertChannel => 'Minutnik odpoczynku (alert)';

  @override
  String get notifAlertChannelWhy => 'Wyświetla baner od razu po zakończeniu przerwy';

  @override
  String get restOverTitle => 'Koniec odpoczynku';

  @override
  String get restOverBody => 'Wracamy, następna seria czeka.';

  @override
  String get allTimeSessions => 'TRENINGI';

  @override
  String get allTimeTime => 'CZAS';

  @override
  String get allTimeSets => 'SERIE';

  @override
  String get consistency => 'REGULARNOŚĆ';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zapisanych treningów',
      one: '$n zapisany trening',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return 'Seria $n dni';
  }

  @override
  String get bodyweight => 'MASA CIAŁA';

  @override
  String get logBodyweight => 'ZAPISZ MASĘ';

  @override
  String get trackWeight => 'Śledź swoją masę w czasie';

  @override
  String get muscleMap => 'MAPA MIĘŚNI';

  @override
  String get bodyMap => 'Mapa ciała';

  @override
  String get days7 => '7 D';

  @override
  String get days30 => '30 D';

  @override
  String get days90 => '90 D';

  @override
  String get days365 => '1 R';

  @override
  String get daysAll => 'Wszystko';

  @override
  String get weeklyAvgTitle => 'Średnia tygodniowa';

  @override
  String weekOfDate(String date) {
    return 'Tydzień od $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change w tym okresie';
  }

  @override
  String get heatLow => 'Nietrenowane';

  @override
  String get heatHigh => 'Maksymalna objętość';

  @override
  String get muscleMapEmpty => 'Zapisz trening, a twoje ciało zacznie się tutaj podświetlać.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Dotknij mięśnia, aby zobaczyć, ile pracował.';

  @override
  String muscleMapBehind(String names) {
    return 'W tyle: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% celu';
  }

  @override
  String get muscleSplit => 'PODZIAŁ MIĘŚNI';

  @override
  String get personalRecords => 'REKORDY OSOBISTE';

  @override
  String get strength1rm => 'SIŁA · SZAC. 1RM';

  @override
  String get strengthEmpty => 'Zapisz ćwiczenie dwa razy, a pojawi się tutaj jego krzywa siły.';

  @override
  String oneRmEst(String w) {
    return 'Szac. 1RM: $w';
  }

  @override
  String get restDayShort => 'Dzień odpoczynku';

  @override
  String get restDay => 'Dzień odpoczynku, nic nie zapisano.';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteEntry => 'Usunąć ten wpis?';

  @override
  String deleteEntryBody(String name) {
    return '„$name” zostanie usunięte z tego dnia oraz z rekordów i wykresów.';
  }

  @override
  String get bodyweightHistory => 'HISTORIA';

  @override
  String get exercisesCaps => 'ĆWICZENIA';

  @override
  String get timeCaps => 'CZAS';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ćwiczeń w bibliotece',
      one: '$n ćwiczenie w bibliotece',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Szukaj ćwiczeń';

  @override
  String get muscleFilter => 'MIĘSIEŃ';

  @override
  String get levelFilter => 'POZIOM';

  @override
  String get kindLabel => 'RODZAJ';

  @override
  String get kindStrength => 'Siła';

  @override
  String get kindCalisthenics => 'Kalistenika';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Rozciąganie';

  @override
  String get newExercise => 'NOWE ĆWICZENIE';

  @override
  String get exerciseName => 'Nazwa ćwiczenia';

  @override
  String get equipmentLabel => 'SPRZĘT';

  @override
  String get addExercise => 'DODAJ ĆWICZENIE';

  @override
  String get advanced => 'ZAAWANSOWANE';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Dodaj multimedia';

  @override
  String get mediaHint => 'Obraz, GIF lub wideo';

  @override
  String get changeMedia => 'Zmień';

  @override
  String get videoSelected => 'Wybrano wideo';

  @override
  String get favouritesOnly => 'Ulubione';

  @override
  String get noFavouritesYet => 'Brak ulubionych';

  @override
  String get noFavouritesHint => 'Dotknij gwiazdki przy ćwiczeniu, aby zachować je tutaj.';

  @override
  String get clearFilters => 'Wyczyść filtry';

  @override
  String get quickAddAmount => 'Ile zjadłeś';

  @override
  String get homeCardsTitle => 'Karty na ekranie głównym';

  @override
  String get homeCardsHint => 'To, co włączysz, pojawi się na ekranie głównym';

  @override
  String get homeCardFocus => 'Dziś';

  @override
  String get homeCardSteps => 'Kroki';

  @override
  String get homeCardWeek => 'Ten tydzień';

  @override
  String get homeCardRoutines => 'Plany';

  @override
  String get homeCardRecommended => 'Polecane';

  @override
  String get textSizeSetting => 'Rozmiar tekstu';

  @override
  String get textSizeSmall => 'Mały';

  @override
  String get textSizeNormal => 'Normalny';

  @override
  String get textSizeLarge => 'Duży';

  @override
  String get textSizeHint => 'Ponad rozmiar tekstu w telefonie';

  @override
  String get calmMotionSetting => 'Mniej animacji';

  @override
  String get calmMotionHint => 'Ekrany pojawiają się bez wsuwania';

  @override
  String get dishArchive => 'Archiwizuj';

  @override
  String get dishUnarchive => 'Przywróć';

  @override
  String get dishArchivedToast => 'Danie zarchiwizowane';

  @override
  String get filterShowLabel => 'Pokaż';

  @override
  String get noExercisesFound => 'Nie znaleziono ćwiczeń';

  @override
  String get noExercisesHint => 'Spróbuj innego wyszukiwania lub wyczyść filtry.';

  @override
  String get personalRecord => 'REKORD OSOBISTY';

  @override
  String get history => 'HISTORIA';

  @override
  String get noHistory => 'Nie zapisano jeszcze treningów. Wykonuj to ćwiczenie, aby zbudować historię.';

  @override
  String get notes => 'NOTATKI';

  @override
  String get notePlaceholder => 'Wskazówki, ustawienie, odczucia…';

  @override
  String notHere(String gear, String place) {
    return 'Brak $gear w $place';
  }

  @override
  String get notHereWhy => 'Zamień na coś, czego możesz dziś faktycznie użyć.';

  @override
  String get altHere => 'CO MOŻESZ TU ZROBIĆ';

  @override
  String get places => 'MOJE MIEJSCA';

  @override
  String get placesHint =>
      'Podaj sprzęt dostępny w każdym miejscu, a biblioteka pokaże tylko to, co możesz tam wykonać.';

  @override
  String get placeAll => 'Wszędzie';

  @override
  String get placeNew => 'Nowe miejsce';

  @override
  String get placeNamePlaceholder => 'Dom, siłownia, park…';

  @override
  String get placeGearLabel => 'DOSTĘPNY SPRZĘT';

  @override
  String placeExercises(int n) {
    return '$n ćwiczeń tutaj';
  }

  @override
  String get placeEmptyTitle => 'Trenuj, gdziekolwiek jesteś';

  @override
  String get placeEmptyBody =>
      'Miejsce to lista sprzętu, który masz w danej lokalizacji. Wybierz jedno na początek i edytuj później.';

  @override
  String get placeDeleteTitle => 'Usuń miejsce';

  @override
  String get placeDeleteBody => 'Usunięte zostanie tylko miejsce. Ćwiczenia i treningi zostaną.';

  @override
  String get placeGym => 'Siłownia';

  @override
  String get placeHome => 'Dom';

  @override
  String get placeOutdoors => 'Na zewnątrz';

  @override
  String get placeFilterLabel => 'MIEJSCE';

  @override
  String get noGearOnly => 'Bez sprzętu';

  @override
  String placeActive(String name) {
    return 'Trening w $name';
  }

  @override
  String get journal => 'DZIENNIK';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notatek',
      one: '1 notatka',
      zero: 'Brak notatek',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Notatka';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Sukces';

  @override
  String get noteKindPain => 'Dolegliwość';

  @override
  String get noteFilterAll => 'Wszystkie';

  @override
  String get newNote => 'Nowa notatka';

  @override
  String get editNote => 'Edytuj notatkę';

  @override
  String get addNote => 'DODAJ NOTATKĘ';

  @override
  String get noteEmptyTitle => 'Jeszcze nic nie zapisano';

  @override
  String get noteEmptyBody =>
      'Wskazówki, plany na następny raz, odczucia po treningu. Opcjonalnie ze zdjęciami lub filmem.';

  @override
  String get noteNoneForExercise => 'Brak notatek do tego ćwiczenia.';

  @override
  String get noteKindLabel => 'TYP';

  @override
  String get noteTextLabel => 'NOTATKA';

  @override
  String get noteDateLabel => 'DATA';

  @override
  String get noteExerciseLabel => 'ĆWICZENIE';

  @override
  String get noteMediaLabel => 'ZDJĘCIA I WIDEO';

  @override
  String get noteGeneral => 'Brak ćwiczenia';

  @override
  String get noteAttach => 'Dołącz';

  @override
  String get noteRemoveMedia => 'Usuń załącznik';

  @override
  String get deleteNoteTitle => 'Usuń notatkę';

  @override
  String get deleteNoteBody => 'Notatka i wszystkie załączniki zostaną trwale usunięte.';

  @override
  String get noteToday => 'Dzisiaj';

  @override
  String get noteYesterday => 'Wczoraj';

  @override
  String get noteAllNotes => 'Wszystkie notatki';

  @override
  String get noteCalendar => 'Kalendarz';

  @override
  String get noteNoneOnDay => 'Nic nie zapisano tego dnia';

  @override
  String get noteAddOnDay => 'Dodaj notatkę na ten dzień';

  @override
  String get notePrevMonth => 'Poprzedni miesiąc';

  @override
  String get noteNextMonth => 'Następny miesiąc';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n notatek w tym miesiącu',
      one: '1 notatka w tym miesiącu',
      zero: 'Brak notatek w tym miesiącu',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'POMIARY';

  @override
  String get measuresHint => 'Od szyi po łydkę: obserwuj zmiany ciała, nie tylko ciężar na sztandze.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów',
      one: '1 pomiar',
      zero: 'Brak pomiarów',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Jeszcze nie zmierzono';

  @override
  String get measureHistory => 'HISTORIA';

  @override
  String get measureNeck => 'Szyja';

  @override
  String get measureShoulders => 'Barki';

  @override
  String get measureChest => 'Klatka';

  @override
  String get measureArm => 'Ramię';

  @override
  String get measureForearm => 'Przedramię';

  @override
  String get measureWaist => 'Talia';

  @override
  String get measureHips => 'Biodra';

  @override
  String get measureThigh => 'Udo';

  @override
  String get measureCalf => 'Łydka';

  @override
  String get measureBodyfat => 'Tkanka tłuszczowa';

  @override
  String get timeline => 'OŚ CZASU';

  @override
  String get hidePhotos => 'Ukryj zdjęcia';

  @override
  String get showPhotos => 'Pokaż zdjęcia';

  @override
  String get timelineHint => 'Ta sama poza, to samo miejsce, to samo światło. Za rok nie uwierzysz.';

  @override
  String get timelineEmptyTitle => 'Pierwsze zdjęcie rozpoczyna śledzenie';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n zdjęć',
      one: '1 zdjęcie',
      zero: 'Brak zdjęć',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Przód';

  @override
  String get poseSide => 'Bok';

  @override
  String get poseBack => 'Tył';

  @override
  String get photoEvery => 'PRZYPOMNIJ';

  @override
  String photoEveryDays(int n) {
    return 'Co $n dni';
  }

  @override
  String get photoEveryOff => 'Nigdy';

  @override
  String get timelineEvery => 'GRUPUJ CO';

  @override
  String get custom => 'Niestandardowo';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Następne zdjęcie za $n dni',
      one: 'Następne zdjęcie jutro',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Czas na zdjęcie: zrób je dziś';

  @override
  String get addTodayPhotos => 'DODAJ DZISIEJSZE ZDJĘCIA';

  @override
  String posePhoto(String pose) {
    return 'Zdjęcie: $pose';
  }

  @override
  String get compare => 'PORÓWNAJ';

  @override
  String get compareNeedTwo => 'Zrób tę samą pozę w dwa różne dni, aby porównać je tutaj.';

  @override
  String dayNumber(int n) {
    return 'Dzień $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dni różnicy',
      one: '1 dzień różnicy',
      zero: 'Ten sam dzień',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Usuń ten dzień';

  @override
  String get deleteDayBody => 'Zdjęcia z tego dnia zostaną również trwale usunięte.';

  @override
  String get timelinePhotos => 'Zdjęcia';

  @override
  String get timelineBody => 'Mapa mięśni';

  @override
  String get timelineBodyEmpty => 'Zapisz trening, a mapa mięśni zacznie się tutaj wypełniać, bez zdjęć.';

  @override
  String get timelineBodyHint => 'Tworzone z twoich serii, nic nie jest wysyłane.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów',
      one: '1 trening',
      zero: 'Brak treningów',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Zdjęcia postępów';

  @override
  String get notifPhotoChannelWhy => 'Przypomnienie, gdy nadejdzie czas na kolejne zdjęcie postępów.';

  @override
  String get notifPhotoTitle => 'Czas na zdjęcie postępów';

  @override
  String notifPhotoBody(int n) {
    return '$n dni od poprzedniego. Ta sama poza, to samo światło.';
  }

  @override
  String get share => 'UDOSTĘPNIJ';

  @override
  String get sharePick => 'Co chcesz pokazać?';

  @override
  String get shareStreak => 'Seria i regularność';

  @override
  String get shareBody => 'Trenowane mięśnie';

  @override
  String get shareCompare => 'Przed / po';

  @override
  String get shareHint =>
      'Karta powstaje na telefonie. Nic go nie opuszcza, dopóki nie wybierzesz, gdzie ją wysłać.';

  @override
  String get shareFailed => 'Nie udało się utworzyć karty';

  @override
  String get shareWeekOf => 'OSTATNIE 7 DNI';

  @override
  String get shareStreakLabel => 'DNI Z RZĘDU';

  @override
  String get shareSessionsLabel => 'TRENINGI';

  @override
  String get shareVolumeLabel => 'OBJĘTOŚĆ';

  @override
  String get restForExercise => 'ODPOCZYNEK DLA TEGO ĆWICZENIA';

  @override
  String get restUsingDefault => 'Używa domyślnego czasu';

  @override
  String get restCustom => 'Tylko dla tego';

  @override
  String get setType => 'TYP SERII';

  @override
  String get setTypeNormal => 'Robocza';

  @override
  String get setTypeWarmup => 'Rozgrzewka';

  @override
  String get setTypeDrop => 'Drop set';

  @override
  String get setTypeFailure => 'Do upadku';

  @override
  String get addWarmup => 'ROZGRZEWKA';

  @override
  String platesPerSide(String plates) {
    return 'Na stronę: $plates';
  }

  @override
  String get howTo => 'JAK WYKONAĆ';

  @override
  String get similar => 'PODOBNE';

  @override
  String get primaryLabel => 'GŁÓWNY';

  @override
  String get secondaryLabel => 'DRUGORZĘDNY';

  @override
  String get none => 'Brak';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n serii', one: '$n seria');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return 'objętość $v';
  }

  @override
  String get weeklyPlan => 'PLAN TYGODNIOWY';

  @override
  String get yourRoutines => 'TWOJE PLANY';

  @override
  String get noRoutines => 'Brak planów. Utwórz jeden i dodaj ćwiczenia.';

  @override
  String get newRoutine => 'NOWY PLAN';

  @override
  String get routineName => 'Nazwa planu';

  @override
  String get schedule => 'HARMONOGRAM';

  @override
  String get addFromList => 'Dodaj ćwiczenia z poniższej listy.';

  @override
  String get addExercises => 'Dodaj ćwiczenia';

  @override
  String get deleteRoutine => 'Usunąć ten plan?';

  @override
  String exercisesWithCount(int n) {
    return 'ĆWICZENIA · $n';
  }

  @override
  String setDay(String day) {
    return 'USTAW $day';
  }

  @override
  String get newRoutineName => 'Nowy plan';

  @override
  String get dragToReorder =>
      'Przeciągnij uchwyt z kropkami, aby zmienić kolejność, w tej kolejności trenujesz.';

  @override
  String reorderHandle(String name) {
    return 'Zmień kolejność: $name';
  }

  @override
  String get removeFromRoutine => 'Usuń z planu';

  @override
  String get dropExercise => 'Usunąć to ćwiczenie?';

  @override
  String dropExerciseBody(String name) {
    return '„$name” zostanie usunięte z treningu. Zapisane dane nie zostaną utracone.';
  }

  @override
  String dropExerciseSets(String name, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '\"$name\" leaves this workout, and the $n sets you ticked go with it.',
      one: '\"$name\" leaves this workout, and the set you ticked goes with it.',
    );
    return '$_temp0';
  }

  @override
  String notWithYou(String gear) {
    return 'Needs $gear, not in your list';
  }

  @override
  String dropExerciseDone(String name) {
    return '$name removed';
  }

  @override
  String get drop => 'Usuń';

  @override
  String get resetData => 'Usuń wszystkie moje dane';

  @override
  String get resetTitle => 'Usunąć wszystko?';

  @override
  String get resetBody =>
      'Treningi, rekordy, plany, notatki i profil. Tego nie można cofnąć: najpierw wyeksportuj kopię zapasową, jeśli możesz ich potrzebować.';

  @override
  String get resetConfirm => 'Usuń wszystko';

  @override
  String get resetDone => 'Wszystkie dane usunięte';

  @override
  String get support => 'POMOC';

  @override
  String get reportBug => 'Zgłoś błąd';

  @override
  String get requestFeature => 'Zaproponuj funkcję';

  @override
  String get starOnGithub => 'Dodaj gwiazdkę na GitHubie';

  @override
  String get buyCoffee => 'Postaw mi kawę';

  @override
  String get cantOpenLink => 'Nie udało się otworzyć linku';

  @override
  String get theme => 'Motyw';

  @override
  String get darkTheme => 'Ciemny';

  @override
  String get lightTheme => 'Jasny';

  @override
  String get amoledTheme => 'Czerń AMOLED';

  @override
  String get editDuration => 'Czas treningu';

  @override
  String get sessionName => 'Nazwa treningu';

  @override
  String get nameWorkout => 'Nazwij';

  @override
  String get sessionNameHint => 'np. Nogi, Push, Całe ciało';

  @override
  String get secondaryPickHint => 'Stuknij inne mięśnie, które pracują w tym ćwiczeniu.';

  @override
  String get languageLabel => 'Język';

  @override
  String get unitsLabel => 'Jednostki';

  @override
  String get restTimer => 'Minutnik odpoczynku';

  @override
  String get alarmBlockedTitle => 'Powiadomienia są wyłączone';

  @override
  String get alarmBlockedBody => 'Alarm odpoczynku nie zabrzmi przy zablokowanym ekranie';

  @override
  String get alarmBlockedAction => 'WŁĄCZ';

  @override
  String get alarmSound => 'Dźwięk alarmu';

  @override
  String get alarmDefaultName => 'Domyślny';

  @override
  String get alarmSoundHint => 'Użyj własnego dźwięku, maksymalnie 15 sekund';

  @override
  String get alarmChoose => 'Wybierz dźwięk…';

  @override
  String get alarmPreview => 'Odtwórz bieżący dźwięk';

  @override
  String get alarmReset => 'Przywróć domyślny dźwięk';

  @override
  String get alarmTooLong => 'Ten dźwięk trwa dłużej niż 15 sekund';

  @override
  String get alarmInvalid => 'Nie udało się odczytać pliku audio';

  @override
  String alarmChanged(String name) {
    return 'Ustawiono dźwięk alarmu na „$name”';
  }

  @override
  String get alarmChangedDefault => 'Przywrócono domyślny dźwięk';

  @override
  String get addActivityWidget => 'Dodaj widżet aktywności';

  @override
  String get addStatsWidget => 'Dodaj widżet statystyk';

  @override
  String get pinUnsupported => 'Dodaj go z menu widżetów programu uruchamiającego';

  @override
  String get background => 'Tło';

  @override
  String get bgNone => 'Brak';

  @override
  String get bgDots => 'Kropki';

  @override
  String get bgGrid => 'Siatka';

  @override
  String get exportCsv => 'Eksportuj treningi (CSV)';

  @override
  String get exportBackup => 'Eksportuj kopię zapasową (ZIP)';

  @override
  String get importBackup => 'Importuj kopię zapasową';

  @override
  String get importHint =>
      'Wybierz kopię .zip (lub starszy .json) wyeksportowaną z StrideLift. Zastąpi ona bieżące dane, w tym multimedia.';

  @override
  String get import => 'Importuj';

  @override
  String get chooseFile => 'Wybierz plik';

  @override
  String get importFromApp => 'Importuj z innej aplikacji';

  @override
  String get importUnknownFormat => 'Plik musi zawierać kolumny: data, ćwiczenie, powtórzenia i ciężar';

  @override
  String get importZipNoWeights => 'Ten plik ZIP nie zawiera pliku z wagą';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów masy zaimportowano',
      one: '$n pomiar masy zaimportowany',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Nie udało się odczytać pliku';

  @override
  String get importUnitTitle => 'Jakiej jednostki używa ten plik?';

  @override
  String get importUnitBody => 'Ten eksport nie podaje jednostki wagi.';

  @override
  String get importNothing => 'Brak nowych danych do importu';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów zaimportowano',
      one: '$n trening zaimportowany',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'O StrideLift';

  @override
  String get yourProfile => 'TWÓJ PROFIL';

  @override
  String get autofills => 'Automatycznie uzupełnia kalkulatory';

  @override
  String get onbUnitsWhy =>
      'Do ciężarów, wymiarów i dystansów. Możesz to zmienić w każdej chwili w Ustawieniach.';

  @override
  String get nameLabel => 'IMIĘ';

  @override
  String get sexLabel => 'PŁEĆ';

  @override
  String get macroProtein => 'BIAŁKO';

  @override
  String get macroCarbs => 'WĘGLOWODANY';

  @override
  String get macroFat => 'TŁUSZCZ';

  @override
  String get male => 'Mężczyzna';

  @override
  String get female => 'Kobieta';

  @override
  String get ageLabel => 'WIEK';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'WZROST';

  @override
  String get weightLabel => 'WAGA';

  @override
  String get weeklyGoal => 'CEL TYGODNIOWY';

  @override
  String get activityLabel => 'AKTYWNOŚĆ';

  @override
  String get addPhoto => 'Dodaj zdjęcie';

  @override
  String get removePhoto => 'Usuń zdjęcie';

  @override
  String get takePhoto => 'Zrób zdjęcie';

  @override
  String get chooseGallery => 'Wybierz z galerii';

  @override
  String get backupImported => 'Kopia zapasowa zaimportowana';

  @override
  String get backupFailed => 'Nie udało się odczytać kopii zapasowej';

  @override
  String get nothingToExport => 'Nie ma jeszcze czego eksportować: najpierw zapisz trening';

  @override
  String calculatorsCount(int n) {
    return '$n kalkulatorów do treningu';
  }

  @override
  String get result => 'WYNIK';

  @override
  String get weightLifted => 'PODNIESIONY CIĘŻAR';

  @override
  String get repsPerformed => 'WYKONANE POWTÓRZENIA';

  @override
  String get neck => 'SZYJA';

  @override
  String get waist => 'TALIA';

  @override
  String get hip => 'BIODRA (kobiety)';

  @override
  String get targetWeight => 'WAGA DOCELOWA';

  @override
  String get workingWeight => 'CIĘŻAR ROBOCZY';

  @override
  String get activityLevel => 'POZIOM AKTYWNOŚCI';

  @override
  String get barWeight => 'WAGA GRYFU';

  @override
  String get perSide => 'NA STRONĘ';

  @override
  String get justTheBar => 'Tylko gryf.';

  @override
  String perSideCount(int n) {
    return '× $n na stronę';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'Kalorie';

  @override
  String get toolNameBf => 'Tkanka tłuszczowa';

  @override
  String get toolNamePlate => 'Talerze';

  @override
  String get toolNameWarmup => 'Rozgrzewka';

  @override
  String get toolTitleRm => 'Kalkulator 1RM';

  @override
  String get toolTitleBmi => 'Kalkulator BMI';

  @override
  String get toolTitleCal => 'Kalorie i makro';

  @override
  String get toolTitleBf => '% tkanki tłuszczowej';

  @override
  String get toolTitlePlate => 'Kalkulator talerzy';

  @override
  String get toolTitleWarmup => 'Serie rozgrzewkowe';

  @override
  String get toolHintRm => 'Szacowane maksimum na 1 powtórzenie (wzór Epleya)';

  @override
  String get toolHintCal => 'Szacowane dzienne zapotrzebowanie na utrzymanie';

  @override
  String get toolHintBf => 'Szacunek metodą US Navy';

  @override
  String get toolHintPlate => 'Łączny ciężar sztangi';

  @override
  String get toolHintWarmup => 'Docelowy ciężar roboczy';

  @override
  String get toolDescRm => 'Szacowane maksimum na jedno powtórzenie';

  @override
  String get toolDescBmi => 'Wskaźnik masy ciała';

  @override
  String get toolDescCal => 'Kalorie i makroskładniki';

  @override
  String get toolDescBf => 'Procent tkanki tłuszczowej';

  @override
  String get toolDescPlate => 'Kalkulator talerzy';

  @override
  String get toolDescWarmup => 'Serie narastające rozgrzewki';

  @override
  String get bmiUnderweight => 'Niedowaga';

  @override
  String get bmiNormal => 'Prawidłowa masa';

  @override
  String get bmiOverweight => 'Nadwaga';

  @override
  String get bmiObese => 'Otyłość';

  @override
  String get actSedentary => 'Siedzący';

  @override
  String get actLight => 'Lekki';

  @override
  String get actActive => 'Aktywny';

  @override
  String get actModerate => 'Umiarkowany';

  @override
  String get actSedentaryHint => 'Desk job and little or no training';

  @override
  String get actLightHint => 'You train 1 or 2 days a week';

  @override
  String get actModerateHint => 'You train 3 to 5 days a week';

  @override
  String get actActiveHint => 'You train 6 or 7 days a week or have a physical job';

  @override
  String activityFromWorkouts(String level) {
    return 'Your workouts say: $level';
  }

  @override
  String get activityUse => 'Use';

  @override
  String get muscleChest => 'Klatka piersiowa';

  @override
  String get muscleBack => 'Plecy';

  @override
  String get muscleLowerBack => 'Dolny odcinek pleców';

  @override
  String get muscleShoulders => 'Barki';

  @override
  String get muscleBiceps => 'Biceps';

  @override
  String get muscleTriceps => 'Triceps';

  @override
  String get muscleForearm => 'Przedramię';

  @override
  String get muscleTrapezius => 'Kaptury';

  @override
  String get muscleAbdomen => 'Brzuch';

  @override
  String get muscleObliques => 'Mięśnie skośne';

  @override
  String partName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'chestMiddle': 'middle chest',
      'chestUpper': 'upper chest',
      'chestLower': 'lower chest',
      'shoulderFront': 'front of the shoulder',
      'shoulderSide': 'side of the shoulder',
      'shoulderBack': 'back of the shoulder',
      'backSides': 'sides of the back',
      'backMiddle': 'middle of the back',
      'backLower': 'lower back',
      'backTop': 'upper back',
      'bicepsFront': 'front of the upper arm',
      'bicepsSide': 'side of the upper arm',
      'forearm': 'forearm',
      'tricepsOuter': 'outer back of the upper arm',
      'tricepsLong': 'inner back of the upper arm',
      'thighFront': 'front of the thigh',
      'thighBack': 'back of the thigh',
      'glutes': 'glutes',
      'calf': 'calf',
      'thighInner': 'inner thigh',
      'hipSide': 'side of the hip',
      'calfDeep': 'lower calf',
      'absFront': 'front of the belly',
      'absSide': 'sides of the belly',
      'other': 'muscle',
    });
    return '$_temp0';
  }

  @override
  String partReal(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'chestMiddle': 'sternal pectoralis',
      'chestUpper': 'clavicular pectoralis',
      'chestLower': 'abdominal pectoralis',
      'shoulderFront': 'anterior deltoid',
      'shoulderSide': 'lateral deltoid',
      'shoulderBack': 'posterior deltoid',
      'backSides': 'latissimus dorsi',
      'backMiddle': 'rhomboids, middle trapezius',
      'backLower': 'erector spinae',
      'backTop': 'upper trapezius',
      'bicepsFront': 'biceps brachii',
      'bicepsSide': 'brachialis',
      'forearm': 'wrist and finger muscles',
      'tricepsOuter': 'triceps, lateral head',
      'tricepsLong': 'triceps, long head',
      'thighFront': 'quadriceps',
      'thighBack': 'hamstrings',
      'glutes': 'gluteus maximus',
      'calf': 'gastrocnemius',
      'thighInner': 'adductors',
      'hipSide': 'gluteus medius',
      'calfDeep': 'soleus',
      'absFront': 'rectus abdominis',
      'absSide': 'obliques',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String partAnd(String a, String b) {
    return '$a and $b';
  }

  @override
  String partHintAdd(int count, String done, String missing) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$done are done.',
      one: '$done is done.',
    );
    return '$_temp0 Add one for the $missing?';
  }

  @override
  String partRepeat(String count, String same) {
    String _temp0 = intl.Intl.selectLogic(count, {
      'n2': 'Two',
      'n3': 'Three',
      'n4': 'Four',
      'n5': 'Five',
      'n6': 'Six',
      'other': 'Several',
    });
    return '$_temp0 exercises for the $same today.';
  }

  @override
  String partRepeatPlan(String count, String same) {
    String _temp0 = intl.Intl.selectLogic(count, {
      'n2': 'Two',
      'n3': 'Three',
      'n4': 'Four',
      'n5': 'Five',
      'n6': 'Six',
      'other': 'Several',
    });
    return '$_temp0 exercises for the $same.';
  }

  @override
  String partHadNone(String missing) {
    return 'The $missing had none yet.';
  }

  @override
  String partHadLittle(String missing) {
    return 'The $missing got only a little.';
  }

  @override
  String partHadHelp(String missing) {
    return 'The $missing only helped.';
  }

  @override
  String partHadLast(int count, String missing, String day) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'were', one: 'was');
    return 'The $missing $_temp0 last on $day.';
  }

  @override
  String partPlanNone(int count, String missing) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'have', one: 'has');
    return 'The $missing $_temp0 none.';
  }

  @override
  String get partAddInstead => 'Add, keep all';

  @override
  String get partSee => 'See exercises';

  @override
  String get partSheetTitle => 'Another part?';

  @override
  String partHintSwap(int count, String same, String missing) {
    return '$count exercises work the $same. Swap one for the $missing?';
  }

  @override
  String partSwapFrom(String name) {
    return 'Instead of $name';
  }

  @override
  String partSetsMin(int sets, int minutes) {
    String _temp0 = intl.Intl.pluralLogic(sets, locale: localeName, other: '$sets sets', one: '1 set');
    return '$_temp0, about $minutes min';
  }

  @override
  String get partAdd => 'Add';

  @override
  String get partSwap => 'Swap';

  @override
  String get partHow => 'How to do it';

  @override
  String get partNotNow => 'Not now';

  @override
  String get partNever => 'Do not show this';

  @override
  String get partOffToast => 'Tips are off. Turn them on in Settings.';

  @override
  String get partNextTitle => 'Next time';

  @override
  String partNextBody(String missing) {
    return 'The $missing got little work in the last 7 days. Add one next time?';
  }

  @override
  String get partNextAdd => 'Add';

  @override
  String partNextSaved(String name, String muscle) {
    return '$name will be in your next $muscle workout. You can take it out there.';
  }

  @override
  String get partUndo => 'Undo';

  @override
  String partBrought(String name, String part) {
    return '$name is added at the end for the $part, as you wanted last time.';
  }

  @override
  String get partRemove => 'Remove';

  @override
  String get partKeep => 'Keep';

  @override
  String get partFromLast => 'From last time';

  @override
  String get partWeek => 'Sets per part, last 7 days';

  @override
  String get partSetting => 'Missing muscle part';

  @override
  String get partSettingHint => 'Says when one part of a muscle got no work and offers an exercise for it';

  @override
  String get stickerByMuscle => 'By muscle';

  @override
  String get stickerByMuscleHint => 'A colour for each muscle group';

  @override
  String get muscleQuads => 'Czworogłowe';

  @override
  String get muscleHamstrings => 'Dwugłowe uda';

  @override
  String get muscleGlutes => 'Pośladki';

  @override
  String get muscleCalves => 'Łydki';

  @override
  String get mgChest => 'Klatka';

  @override
  String get mgBack => 'Plecy';

  @override
  String get mgLegs => 'Nogi';

  @override
  String get mgShoulders => 'Barki';

  @override
  String get mgArms => 'Ramiona';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Sztanga';

  @override
  String get equipDumbbell => 'Hantla';

  @override
  String get equipCable => 'Wyciąg';

  @override
  String get equipMachine => 'Maszyna';

  @override
  String get equipBodyweight => 'Masa ciała';

  @override
  String get equipWeighted => 'Z obciążeniem';

  @override
  String get equipBand => 'Guma';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Kółka';

  @override
  String get equipOther => 'Inne';

  @override
  String get diffBeginner => 'Początkujący';

  @override
  String get diffAdvanced => 'Zaawansowany';

  @override
  String get diffIntermediate => 'Średniozaawansowany';

  @override
  String get about => 'O APLIKACJI';

  @override
  String version(String v) {
    return 'Wersja $v';
  }

  @override
  String get freeForever => 'Darmowe na zawsze';

  @override
  String get freeForeverWhy => 'Bez subskrypcji, bez reklam, bez płatnych blokad.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'Twoje dane należą do ciebie';

  @override
  String get yoursToTakeWhy => 'Eksportuj do CSV kiedy chcesz i usuń wszystko jednym ruchem.';

  @override
  String get whatsInside => 'ZAWARTOŚĆ';

  @override
  String exercisesInside(int n) {
    return '$n ćwiczeń';
  }

  @override
  String get exercisesInsideWhy => 'Każde z animacją i instrukcją krok po kroku.';

  @override
  String get calculatorsInside => '10 kalkulatorów';

  @override
  String get calculatorsInsideWhy =>
      '1RM, talerze, BMI, kalorie, tkanka tłuszczowa, FFMI, rozgrzewka, ciężar według RPE i punktacje siły DOTS i Wilks, wszystko na podstawie opublikowanych wzorów.';

  @override
  String get mathInside => 'Przejrzyste obliczenia';

  @override
  String get mathInsideWhy =>
      'Objętość, rekordy i serie są liczone z twoich danych. Nic nie jest tylko ozdobą.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'SERIA';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'dni', one: 'dzień');
    return '$_temp0';
  }

  @override
  String get reset => 'RESETUJ';

  @override
  String get welcomeKicker => 'WITAJ W';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'ZACZNIJ';

  @override
  String onbStep(int i, int n) {
    return 'KROK $i Z $n';
  }

  @override
  String get onbNameTitle => 'Jak mamy się do ciebie zwracać?';

  @override
  String get onbNameHint => 'Twoje imię';

  @override
  String get onbPhotoAdd => 'Dodaj zdjęcie';

  @override
  String get onbPhotoChange => 'Zmień zdjęcie';

  @override
  String get onbPhotoTitle => 'Dodaj twarz do profilu';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'PÓŹNIEJ';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Kilka danych';

  @override
  String get onbBodyWhy => 'Służą do kalkulatorów. Możesz je zmienić w Ustawieniach w dowolnym momencie.';

  @override
  String get onbGoalTitle => 'Jak często trenujesz?';

  @override
  String get onbGoalWhy => 'Ustala cel tygodniowy. Bądź realistą, nie przesadzaj z ambicją.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów tygodniowo',
      one: '$n trening tygodniowo',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilogramy czy funty?';

  @override
  String get next => 'DALEJ';

  @override
  String get back => 'WSTECZ';

  @override
  String get skip2 => 'Pomiń';

  @override
  String get madeWithLoveBy => 'STWORZONE Z MIŁOŚCIĄ PRZEZ';

  @override
  String get sourceCode => 'KOD ŹRÓDŁOWY';

  @override
  String get suggested => 'SUGEROWANE';

  @override
  String get results => 'WYNIKI';

  @override
  String get noMatches => 'Żadne ćwiczenie nie pasuje do wyszukiwania.';

  @override
  String get tapToEdit => 'Dotknij ołówka, aby poprawić wpis, lub kosza, aby go usunąć.';

  @override
  String get editEntry => 'Edytuj';

  @override
  String get editEntryHint => 'Popraw powtórzenia lub ciężar dowolnej serii.';

  @override
  String get removeSet => 'Usuń serię';

  @override
  String get continueWorkout => 'KONTYNUUJ';

  @override
  String get continueWorkoutBody =>
      'Trening zostanie wznowiony z już zaznaczonymi seriami. Po ponownym zakończeniu zostanie zapisany z pierwotną datą.';

  @override
  String get addBodyWidget => 'Dodaj widżet mapy mięśni';

  @override
  String get repsOnly => 'Tylko powtórzenia';

  @override
  String get repsOnlyHint => 'Zapisuj to ćwiczenie bez ciężaru.';

  @override
  String get eachSide => 'Każda strona';

  @override
  String get eachSideHint => 'Czas leci raz na każdą stronę, a przerwa zaczyna się po obu.';

  @override
  String get useDefaultArt => 'Przywróć domyślną ilustrację';

  @override
  String daysShort(int n) {
    return '$n d';
  }

  @override
  String get focusCard => 'Dzisiejszy cel';

  @override
  String get autoAdvance => 'Automatycznie przechodź dalej';

  @override
  String get keepScreenOn => 'Nie wygaszaj ekranu podczas treningu';

  @override
  String get hrStrapSetting => 'Heart rate monitor';

  @override
  String get hrStrapHint => 'A strap or watch that broadcasts your heart rate over Bluetooth';

  @override
  String get hrStrapConnect => 'Connect';

  @override
  String get hrStrapForgetTitle => 'Forget this monitor?';

  @override
  String get hrStrapForgetBody => 'StrideLift will stop reading its heart rate during workouts.';

  @override
  String get hrStrapForget => 'Forget';

  @override
  String get lockWorkout => 'Zablokuj ekran';

  @override
  String get unlockWorkout => 'Odblokuj';

  @override
  String get holdToUnlock => 'Przytrzymaj, aby odblokować';

  @override
  String get liveChannel => 'Trwający trening';

  @override
  String get liveChannelWhy => 'Pokazuje bieżące ćwiczenie, serię i czas przerwy podczas treningu';

  @override
  String liveSet(int n, int total) {
    return 'Seria $n z $total';
  }

  @override
  String get liveResting => 'Przerwa';

  @override
  String get liveAllDone => 'Wszystkie serie zrobione';

  @override
  String get autoAdvanceHint => 'Przechodzi dalej po ostatniej serii';

  @override
  String get placePlates => 'Talerze i gryf';

  @override
  String get platesAll => 'Wszystko dostępne';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rozmiarów', one: '$n rozmiar');
    return '$_temp0';
  }

  @override
  String get platePairs => 'PARY';

  @override
  String plateAchievable(String w) {
    return 'Najbliższy możliwy ciężar: $w';
  }

  @override
  String get autoWarmup => 'Zacznij od serii rozgrzewkowych';

  @override
  String get autoWarmupHint => 'Dodaje serie narastające po otwarciu treningu.';

  @override
  String get trainReminder => 'Przypomnienie o treningu';

  @override
  String get trainReminderHint => 'Przypomnienie o tej porze tylko w dni, na które zaplanowano plan.';

  @override
  String get reminderExactTime => 'Dokładna godzina';

  @override
  String get toastSoundSetting => 'Dźwięk powiadomień';

  @override
  String get toastSoundHint => 'Cichy dźwięk przy każdym powiadomieniu';

  @override
  String get notifTrainChannel => 'Przypomnienie o treningu';

  @override
  String get notifTrainChannelWhy => 'Przypomnienie o treningu w zaplanowane dni.';

  @override
  String get notifTrainTitle => 'Czas na trening';

  @override
  String get notifTrainBody => 'Twój plan czeka.';

  @override
  String get planIntro => 'Ułóż mi plan treningowy używając tylko ćwiczeń z tej listy.';

  @override
  String get planFormat => 'Odpowiedz wyłącznie w JSON, w tym formacie:';

  @override
  String get planNothing => 'Żadne ćwiczenie z tego pliku nie pasuje do twojej biblioteki';

  @override
  String get planFailed => 'Ten plik nie jest planem, który StrideLift potrafi odczytać';

  @override
  String get routineGroup => 'Grupa';

  @override
  String get newGroup => 'Nowa grupa';

  @override
  String get noGroup => 'Brak grupy';

  @override
  String get groupNameHint => 'Push / Pull / Nogi, 5×5…';

  @override
  String get filters => 'Filtry';

  @override
  String get setsPlannedHint =>
      'Wybierz liczbę serii dla każdego ćwiczenia. Trening otworzy się z gotowym planem.';

  @override
  String get nextTime => 'NASTĘPNYM RAZEM';

  @override
  String get nextHold => 'utrzymuj ten sam ciężar, aż wykonasz wszystkie powtórzenia';

  @override
  String get bgPhoto => 'Twoje zdjęcie';

  @override
  String get bgPhotoPick => 'Wybierz zdjęcie';

  @override
  String get bgPhotoChange => 'Zmień zdjęcie';

  @override
  String get bgPhotoRemove => 'Usuń zdjęcie';

  @override
  String get bgDim => 'PRZYCIEMNIENIE';

  @override
  String get dimSoft => 'Lekkie';

  @override
  String get dimMedium => 'Średnie';

  @override
  String get dimStrong => 'Mocne';

  @override
  String get bgPhotoHint =>
      'Pojawia się za całym interfejsem, przyciemnione, aby aplikacja pozostała czytelna.';

  @override
  String get reminderSmart => 'Inteligentne';

  @override
  String get reminderFixed => 'Stała godzina';

  @override
  String get reminderSmartHint =>
      'Używa dni i godzin, w których faktycznie trenujesz, i milczy, jeśli tego dnia trening już był.';

  @override
  String get reminderSmartEmpty => 'Zapisz jeszcze kilka treningów, aby aplikacja poznała twoje nawyki.';

  @override
  String habitFocus(String day) {
    return 'co zwykle trenujesz w $day';
  }

  @override
  String get duplicateRoutine => 'Duplikuj plan';

  @override
  String copySuffix(String name) {
    return '$name (kopia)';
  }

  @override
  String get saveAsRoutine => 'ZAPISZ JAKO PLAN';

  @override
  String get savedAsRoutine => 'Zapisano jako plan';

  @override
  String get templates => 'Gotowe plany';

  @override
  String get templatesHint => 'Klasyczne plany zbudowane z twojej biblioteki. Potem możesz wszystko zmienić.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n plany dodane',
      one: '$n plan dodany',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Trzy treningi całego ciała w tygodniu. Idealne na początek.';

  @override
  String get tplPpl => 'Push, pull i nogi. Trzy lub sześć dni w tygodniu.';

  @override
  String get tplArnold => 'Klatka i plecy, barki i ręce, nogi. Klasyczny split na sześć dni.';

  @override
  String get tplUpperlower => 'Góra i dół ciała, cztery dni w tygodniu.';

  @override
  String get tplStronglifts => 'Dwa naprzemienne treningi po pięć serii po pięć powtórzeń.';

  @override
  String get tplStartingstrength => 'Przysiad na każdym treningu, z dwoma naprzemiennymi zestawami.';

  @override
  String get tplHome => 'Tylko drążek do podciągania i podłoga.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n dni', one: '$n dzień');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Zapisuj wysiłek (RPE)';

  @override
  String get rpeHint => '10 = brak możliwości kolejnego powtórzenia; 8 = około dwa powtórzenia w zapasie.';

  @override
  String get superset => 'Superseria';

  @override
  String get supersetLink => 'Połącz z następnym';

  @override
  String get supersetUnlink => 'Odłącz od następnego';

  @override
  String get supersetHint =>
      'Bez odpoczynku między połączonymi ćwiczeniami, przechodzisz od razu do następnego.';

  @override
  String get jumpSet => 'Seria skokowa';

  @override
  String get jumpSetHint => 'Odpoczywaj też po każdym połączonym ćwiczeniu, a potem przejdź do następnego.';

  @override
  String get jumpSetLink => 'Zrób z tego serię skokową';

  @override
  String get aiRoutine => 'Plan z AI';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nazw nie było w bibliotece',
      one: '1 nazwy nie było w bibliotece',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'Obsługiwane aplikacje';

  @override
  String get importOtherCsv => 'Każdy inny CSV z datą, ćwiczeniem, powtórzeniami i ciężarem';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Potrzebujesz innej aplikacji? Poproś o jej dodanie';

  @override
  String get awardFirstStepName => 'Pierwszy krok';

  @override
  String get awardFirstStepLine => 'Witaj w StrideLift. Ten dostajesz w prezencie.';

  @override
  String get awardFirstWorkoutName => 'Pierwszy trening';

  @override
  String get awardFirstWorkoutLine => 'Pierwszy zapisany. To najtrudniejszy.';

  @override
  String get awardFirstRoutineName => 'Pierwszy plan';

  @override
  String get awardFirstRoutineLine => 'Masz teraz plan, do którego możesz wracać.';

  @override
  String get awardFirstRecordName => 'Pierwszy rekord';

  @override
  String get awardFirstRecordLine => 'Pobiłeś swój najlepszy wynik w ćwiczeniu.';

  @override
  String get awardStreak3Name => 'Trzy z rzędu';

  @override
  String get awardStreak3Line => 'Trzy dni z rzędu. Tak to się zaczyna.';

  @override
  String get awardTonne1Name => 'Jedna tona';

  @override
  String get awardTonne1Line => 'Łącznie tysiąc kilogramów podniesionych w seriach.';

  @override
  String get awardSets100Name => 'Sto serii';

  @override
  String get awardSets100Line => 'Sto ukończonych serii, jedna po drugiej.';

  @override
  String get awardHours10Name => 'Dziesięć godzin';

  @override
  String get awardHours10Line => 'Dziesięć godzin treningu na liczniku.';

  @override
  String get awardWorkouts50Name => 'Pięćdziesiąt treningów';

  @override
  String get awardWorkouts50Line => 'Pięćdziesiąt treningów za tobą.';

  @override
  String get awardHours50Name => 'Pięćdziesiąt godzin';

  @override
  String get awardHours50Line => 'Pięćdziesiąt godzin spędzonych na treningu.';

  @override
  String get awardsTitle => 'Medale';

  @override
  String get yearTitle => 'Twój rok';

  @override
  String get yearBestMonth => 'Najlepszy miesiąc';

  @override
  String get yearMonths => 'miesięcy';

  @override
  String get awardSpinHint => 'Przeciągnij medal, aby go obrócić';

  @override
  String get awardUnlocked => 'Odblokowano nowe osiągnięcie';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'Brawo!';

  @override
  String get awardSaveImage => 'Zapisz obraz';

  @override
  String get awardSaved => 'Zapisano w galerii';

  @override
  String get awardStreak7Name => 'Siedem dni';

  @override
  String get awardStreak7Line => 'Cały tydzień bez opuszczenia dnia.';

  @override
  String get awardStreak30Name => 'Trzydzieści dni';

  @override
  String get awardStreak30Line => 'Miesiąc z rzędu. Teraz to już nawyk.';

  @override
  String get awardWorkouts100Name => 'Sto treningów';

  @override
  String get awardWorkouts100Line => 'Sto treningów zapisanych od początku do końca.';

  @override
  String get awardTonnes100Name => 'Sto ton';

  @override
  String get awardTonnes100Line => 'Wszystko, co podniosłeś, daje 100 000 kg.';

  @override
  String get awardSets1000Name => 'Tysiąc serii';

  @override
  String get awardSets1000Line => 'Seria po serii, aż do tysiąca.';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Edytuj profil';

  @override
  String get pickBadge => 'Odznaka';

  @override
  String get statWorkouts => 'Treningi';

  @override
  String get statTrained => 'Trening';

  @override
  String get statSets => 'Serie';

  @override
  String get statLifted => 'Podniesiono';

  @override
  String get statStreak => 'Seria';

  @override
  String get statDays => 'dni';

  @override
  String get unitHours => 'g';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'dni';

  @override
  String get snapshots => 'Zdjęcia';

  @override
  String get snapNow => 'Zrób teraz';

  @override
  String get addCover => 'Dodaj okładkę';

  @override
  String get addTodayWidget => 'Czy dzisiejszy trening wykonany';

  @override
  String get photosCard => 'Twoje zdjęcia';

  @override
  String get handleLabel => 'Nazwa użytkownika';

  @override
  String get setupTitle => 'Uzupełnij te dane, a reszta strony wypełni się automatycznie';

  @override
  String get setupHint => 'Każda liczba pochodzi z twoich zapisów. Nic nie jest nigdzie wysyłane.';

  @override
  String get setupWorkout => 'Zapisz pierwszy trening';

  @override
  String get setupWeight => 'Zapisz masę ciała';

  @override
  String get setupMeasures => 'Zrób pomiary ciała';

  @override
  String get setupPhoto => 'Zrób pierwsze zdjęcie postępów';

  @override
  String get progressTitle => 'Postęp';

  @override
  String get tileVolume30 => 'Objętość · 30 d';

  @override
  String get tileAddWeight => 'Dodaj swoje';

  @override
  String get heatToneTitle => 'Kolor mapy cieplnej';

  @override
  String get heatToneHint => 'Zmienia tylko kolor siatki i ciała.';

  @override
  String get thisWeekTitle => 'Ten tydzień';

  @override
  String get momentsEmptyTitle => 'Jeszcze nic tu nie ma';

  @override
  String get deletePhotoTitle => 'Usunąć to zdjęcie?';

  @override
  String get deletePhotoBody => 'Zostanie trwale usunięte.';

  @override
  String get awardsEarned => 'Zdobyte';

  @override
  String get awardsLocked => 'Zablokowane';

  @override
  String get awardStreak100Name => 'Sto dni';

  @override
  String get awardWorkouts10Name => 'Dziesięć treningów';

  @override
  String get awardWorkouts10Line => 'Pierwsze dziesięć robi różnicę.';

  @override
  String get awardWorkouts365Name => 'Trzysta sześćdziesiąt pięć';

  @override
  String get awardWorkouts365Line => 'Trening na każdy dzień roku, zapisywany jeden po drugim.';

  @override
  String get awardFood1Name => 'First bite';

  @override
  String get awardFood1Line => 'Your first meal logged.';

  @override
  String get awardFood7Name => 'A week on the plate';

  @override
  String get awardFood7Line => 'Food logged on seven different days.';

  @override
  String get awardWater30Name => 'Well watered';

  @override
  String get awardWater30Line => 'Water logged on thirty different days.';

  @override
  String get awardFood30Name => 'Kitchen habit';

  @override
  String get awardFood30Line => 'Food logged on thirty different days.';

  @override
  String get awardFood100Name => 'Fuel keeper';

  @override
  String get awardFood100Line => 'A hundred days of meals logged.';

  @override
  String get awardKm5Name => 'First 5K';

  @override
  String get awardKm5Line => 'Five kilometres on foot in total.';

  @override
  String get awardKm21Name => 'Half marathon';

  @override
  String get awardKm21Line => 'Twenty-one kilometres on foot in total.';

  @override
  String get awardKm42Name => 'Marathon';

  @override
  String get awardKm42Line => 'A full marathon on foot, piece by piece.';

  @override
  String get awardKm100Name => 'The hundred';

  @override
  String get awardKm100Line => 'A hundred kilometres behind you.';

  @override
  String get awardKm250Name => 'Long road';

  @override
  String get awardKm250Line => 'Two hundred and fifty kilometres covered.';

  @override
  String get awardStreak365Name => 'A whole year';

  @override
  String get awardStreak365Line => 'A streak of 365 days. Few ever get here.';

  @override
  String get awardWorkouts500Name => 'Five hundred';

  @override
  String get awardWorkouts500Line => 'Five hundred workouts logged.';

  @override
  String get awardWorkouts1000Name => 'The thousand';

  @override
  String get awardWorkouts1000Line => 'A thousand workouts. A life of training.';

  @override
  String get awardTonnes1000Name => 'A thousand tonnes';

  @override
  String get awardTonnes1000Line => 'A million kilos lifted across your sets.';

  @override
  String get awardHours500Name => 'Five hundred hours';

  @override
  String get awardHours500Line => 'Five hundred hours of training on the clock.';

  @override
  String get awardRecords100Name => 'Record hunter';

  @override
  String get awardRecords100Line => 'A hundred personal records broken.';

  @override
  String get awardHeavyDayName => 'Heavy day';

  @override
  String get awardHeavyDayLine => 'Ten tonnes moved in a single workout.';

  @override
  String get awardEarlyBirdName => 'Early bird';

  @override
  String get awardEarlyBirdLine => 'Twenty-five workouts started before 7 am.';

  @override
  String get awardExercises75Name => 'Explorer';

  @override
  String get awardExercises75Line => 'Seventy-five different exercises trained.';

  @override
  String get awardSets10000Name => 'Ten thousand';

  @override
  String get awardSets10000Line => 'Ten thousand sets finished, one at a time.';

  @override
  String get awardWinterName => 'Winter edition';

  @override
  String get awardWinterLine => 'Five workouts between 20 December and 6 January. Only while winter lasts.';

  @override
  String get awardFirstRunName => 'First steps out';

  @override
  String get awardFirstRunLine => 'Log your first run.';

  @override
  String get awardFirstSportName => 'Game on';

  @override
  String get awardFirstSportLine => 'Log your first sport, swim or ride.';

  @override
  String get awardWeekGoal1Name => 'Goal week';

  @override
  String get awardWeekGoal1Line => 'Reach your weekly goal once.';

  @override
  String get awardWeekGoal4Name => 'Four good weeks';

  @override
  String get awardWeekGoal4Line => 'Reach your weekly goal in 4 weeks.';

  @override
  String get awardWeekGoal12Name => 'Season of effort';

  @override
  String get awardWeekGoal12Line => 'Reach your weekly goal in 12 weeks.';

  @override
  String get awardWeekGoal52Name => 'A year of goals';

  @override
  String get awardWeekGoal52Line => 'Reach your weekly goal in 52 weeks.';

  @override
  String get awardRestWeek1Name => 'Well balanced';

  @override
  String get awardRestWeek1Line => 'A week with your goal reached and at least one rest day.';

  @override
  String get awardRestWeek12Name => 'Rest is training';

  @override
  String get awardRestWeek12Line => '12 weeks with your goal reached and at least one rest day.';

  @override
  String get awardRecords10Name => 'Stronger again';

  @override
  String get awardRecords10Line => 'Beat your own records 10 times.';

  @override
  String get awardRecords50Name => 'On the rise';

  @override
  String get awardRecords50Line => 'Beat your own records 50 times.';

  @override
  String get awardRuns10Name => 'Regular runner';

  @override
  String get awardRuns10Line => 'Log 10 runs.';

  @override
  String get awardRuns50Name => 'Road friend';

  @override
  String get awardRuns50Line => 'Log 50 runs.';

  @override
  String get awardCardio10hName => 'Big engine';

  @override
  String get awardCardio10hLine => 'Spend 10 hours on cardio and sports.';

  @override
  String get awardBadminton10Name => 'Smash regular';

  @override
  String get awardBadminton10Line => 'Play badminton 10 times.';

  @override
  String get awardFootball10Name => 'Team player';

  @override
  String get awardFootball10Line => 'Play football 10 times.';

  @override
  String get awardSwim10Name => 'Water lover';

  @override
  String get awardSwim10Line => 'Swim 10 times.';

  @override
  String get awardRide10Name => 'On two wheels';

  @override
  String get awardRide10Line => 'Go cycling 10 times.';

  @override
  String get awardWalk10Name => 'Happy walker';

  @override
  String get awardWalk10Line => 'Walk or hike 10 times.';

  @override
  String get awardSports3Name => 'Mix it up';

  @override
  String get awardSports3Line => 'Try 3 different sports. Running, walking and cycling count.';

  @override
  String get awardSports5Name => 'All rounder';

  @override
  String get awardSports5Line => 'Try 5 different sports.';

  @override
  String get awardSports10Name => 'Play everything';

  @override
  String get awardSports10Line => 'Try 10 different sports.';

  @override
  String get awardWater7Name => 'Sip by sip';

  @override
  String get awardWater7Line => 'Log water on 7 days.';

  @override
  String get awardProtein7Name => 'Protein week';

  @override
  String get awardProtein7Line => 'Reach your protein target on 7 days.';

  @override
  String get awardProtein30Name => 'Well fuelled';

  @override
  String get awardProtein30Line => 'Reach your protein target on 30 days.';

  @override
  String get awardFood365Name => 'Food diary';

  @override
  String get awardFood365Line => 'Log your food on 365 days.';

  @override
  String get awardSleep7Name => 'Sleep notes';

  @override
  String get awardSleep7Line => 'Log 7 nights of sleep.';

  @override
  String get awardSleep30Name => 'Night keeper';

  @override
  String get awardSleep30Line => 'Log 30 nights of sleep.';

  @override
  String get awardRested7Name => 'Rested';

  @override
  String get awardRested7Line => 'Sleep 7 hours or more on 7 nights.';

  @override
  String get awardRested30Name => 'Deeply rested';

  @override
  String get awardRested30Line => 'Sleep 7 hours or more on 30 nights.';

  @override
  String get awardMood1Name => 'Check in';

  @override
  String get awardMood1Line => 'Note how you feel for the first time.';

  @override
  String get awardMood7Name => 'Listening in';

  @override
  String get awardMood7Line => 'Note your mood on 7 days.';

  @override
  String get awardMood30Name => 'Self aware';

  @override
  String get awardMood30Line => 'Note your mood on 30 days.';

  @override
  String get awardRecovery1Name => 'Take a breath';

  @override
  String get awardRecovery1Line => 'Log a sauna, cold or breathing session.';

  @override
  String get awardRecovery25Name => 'Recovery habit';

  @override
  String get awardRecovery25Line => 'Log 25 recovery sessions.';

  @override
  String get awardSauna10Name => 'Warm regular';

  @override
  String get awardSauna10Line => 'Log 10 sauna sessions.';

  @override
  String get awardCold10Name => 'Cool head';

  @override
  String get awardCold10Line => 'Log 10 cold sessions.';

  @override
  String get awardBreath10Name => 'Calm lungs';

  @override
  String get awardBreath10Line => 'Log 10 breathing sessions.';

  @override
  String get awardWeigh1Name => 'Starting point';

  @override
  String get awardWeigh1Line => 'Log your weight for the first time.';

  @override
  String get awardWeighWeeks12Name => 'Keeping track';

  @override
  String get awardWeighWeeks12Line => 'Log your weight in 12 different weeks.';

  @override
  String get awardMeasure5Name => 'By the tape';

  @override
  String get awardMeasure5Line => 'Take body measurements on 5 days.';

  @override
  String get awardPhoto1Name => 'First picture';

  @override
  String get awardPhoto1Line => 'Add your first progress photo.';

  @override
  String get awardPhoto6Name => 'Photo journey';

  @override
  String get awardPhoto6Line => 'Add progress photos in 6 different months.';

  @override
  String get awardExercises25Name => 'Curious';

  @override
  String get awardExercises25Line => 'Try 25 different exercises.';

  @override
  String get awardMuscles8Name => 'Wide reach';

  @override
  String get awardMuscles8Line => 'Train 8 muscle groups in one week.';

  @override
  String get awardMusclesAllName => 'Head to toe';

  @override
  String get awardMusclesAllLine => 'Train all 14 muscle groups in one week.';

  @override
  String get awardSplitWeekName => 'As planned';

  @override
  String get awardSplitWeekLine => 'Train on every day of your plan for a full week.';

  @override
  String get awardSplitMonthName => 'Stuck to it';

  @override
  String get awardSplitMonthLine => 'Follow your plan for 4 weeks in a row.';

  @override
  String get awardPlaces2Name => 'New ground';

  @override
  String get awardPlaces2Line => 'Save 2 places where you train.';

  @override
  String get awardNewYearName => 'Fresh start';

  @override
  String get awardNewYearLine => 'Work out on 1 January.';

  @override
  String get awardBirthdayName => 'Birthday strong';

  @override
  String get awardBirthdayLine => 'Work out on your birthday.';

  @override
  String get awardWeekend10Name => 'Weekend mover';

  @override
  String get awardWeekend10Line => 'Work out 10 times on a weekend.';

  @override
  String get awardComebackName => 'Welcome back';

  @override
  String get awardComebackLine => 'Return after a break of two weeks or more.';

  @override
  String get awardNightOwlName => 'Evening regular';

  @override
  String get awardNightOwlLine => 'Start 10 workouts between 8 and 11 in the evening.';

  @override
  String get awardFive40Name => '5K under 40';

  @override
  String get awardFive40Line => 'Run 5 km in under 40 minutes.';

  @override
  String get awardFive35Name => '5K under 35';

  @override
  String get awardFive35Line => 'Run 5 km in under 35 minutes.';

  @override
  String get awardFive30Name => '5K under 30';

  @override
  String get awardFive30Line => 'Run 5 km in under 30 minutes.';

  @override
  String get awardFive25Name => '5K under 25';

  @override
  String get awardFive25Line => 'Run 5 km in under 25 minutes.';

  @override
  String get awardLong5Name => 'Five in one go';

  @override
  String get awardLong5Line => 'Cover 5 km in a single run.';

  @override
  String get awardLong10Name => 'Ten in one go';

  @override
  String get awardLong10Line => 'Cover 10 km in a single run.';

  @override
  String get awardLong15Name => 'Long hauler';

  @override
  String get awardLong15Line => 'Cover 15 km in a single run.';

  @override
  String get medalCatStart => 'Getting started';

  @override
  String get medalCatConsistency => 'Consistency';

  @override
  String get medalCatStrength => 'Strength';

  @override
  String get medalCatCardio => 'Running and cardio';

  @override
  String get medalCatSports => 'Sports';

  @override
  String get medalCatFood => 'Food and water';

  @override
  String get medalCatSleep => 'Sleep';

  @override
  String get medalCatMind => 'Mind and mood';

  @override
  String get medalCatRecovery => 'Recovery';

  @override
  String get medalCatBody => 'Body tracking';

  @override
  String get medalCatExplorer => 'Explorer';

  @override
  String get medalCatSpecial => 'Special days';

  @override
  String get medalCatBests => 'Personal bests';

  @override
  String get medalsNext => 'Next up';

  @override
  String get medalsAll => 'All';

  @override
  String medalsOf(int won, int total) {
    return '$won of $total';
  }

  @override
  String medalsSummaryTitle(int n) {
    return '$n new medals';
  }

  @override
  String get medalsSummaryLine => 'All that effort added up. Here is what you earned.';

  @override
  String medalsSummaryMore(int n) {
    return 'and $n more';
  }

  @override
  String get medalsSummarySee => 'See my medals';

  @override
  String medalMoreWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more workouts',
      one: '1 more workout',
    );
    return '$_temp0';
  }

  @override
  String medalMoreDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more days', one: '1 more day');
    return '$_temp0';
  }

  @override
  String medalMoreStreakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more days in your streak',
      one: '1 more day in your streak',
    );
    return '$_temp0';
  }

  @override
  String medalMoreSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more sets', one: '1 more set');
    return '$_temp0';
  }

  @override
  String medalMoreHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more hours', one: '1 more hour');
    return '$_temp0';
  }

  @override
  String medalMoreKm(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more km', one: '1 more km');
    return '$_temp0';
  }

  @override
  String medalMoreRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more records to beat',
      one: '1 more record to beat',
    );
    return '$_temp0';
  }

  @override
  String medalMoreRuns(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more runs', one: '1 more run');
    return '$_temp0';
  }

  @override
  String medalMoreSessions(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more sessions',
      one: '1 more session',
    );
    return '$_temp0';
  }

  @override
  String medalMoreGames(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more games', one: '1 more game');
    return '$_temp0';
  }

  @override
  String medalMoreSwims(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more swims', one: '1 more swim');
    return '$_temp0';
  }

  @override
  String medalMoreRides(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more rides', one: '1 more ride');
    return '$_temp0';
  }

  @override
  String medalMoreWalks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more walks', one: '1 more walk');
    return '$_temp0';
  }

  @override
  String medalMoreSports(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more sports to try',
      one: '1 more sport to try',
    );
    return '$_temp0';
  }

  @override
  String medalMoreWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more weeks', one: '1 more week');
    return '$_temp0';
  }

  @override
  String medalMoreNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more nights',
      one: '1 more night',
    );
    return '$_temp0';
  }

  @override
  String medalMoreMuscles(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more muscle groups in one week',
      one: '1 more muscle group in one week',
    );
    return '$_temp0';
  }

  @override
  String medalMoreExercises(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n new exercises to try',
      one: '1 new exercise to try',
    );
    return '$_temp0';
  }

  @override
  String medalMorePlaces(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more places',
      one: '1 more place',
    );
    return '$_temp0';
  }

  @override
  String medalMoreMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more months',
      one: '1 more month',
    );
    return '$_temp0';
  }

  @override
  String medalMoreFoodDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more days of food logged',
      one: '1 more day of food logged',
    );
    return '$_temp0';
  }

  @override
  String medalMoreWaterDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more days of water logged',
      one: '1 more day of water logged',
    );
    return '$_temp0';
  }

  @override
  String medalMoreProteinDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more days on your protein target',
      one: '1 more day on your protein target',
    );
    return '$_temp0';
  }

  @override
  String medalMoreMoodDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more days of mood notes',
      one: '1 more day of mood notes',
    );
    return '$_temp0';
  }

  @override
  String medalMoreRestWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more balanced weeks',
      one: '1 more balanced week',
    );
    return '$_temp0';
  }

  @override
  String medalMoreGoalWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n more weeks on your goal',
      one: '1 more week on your goal',
    );
    return '$_temp0';
  }

  @override
  String medalMoreLifted(String amount) {
    return '$amount more to lift';
  }

  @override
  String get festiveSetting => 'Christmas';

  @override
  String get festiveSettingHint => 'Snow, a hat and lights until 6 January';

  @override
  String get festiveEve => 'Christmas Eve';

  @override
  String get festiveChristmas => 'Christmas Day';

  @override
  String get festiveNewYearsEve => 'New Year\'s Eve';

  @override
  String get festiveNewYear => 'New Year\'s Day';

  @override
  String get festiveKings => 'Epiphany';

  @override
  String yearCardTitle(String year) {
    return 'Your $year';
  }

  @override
  String get awardTonnes10Name => 'Dziesięć ton';

  @override
  String get awardTonnes10Line => 'Dziesięć tysięcy kilogramów przeszło przez twoje ręce.';

  @override
  String get awardHours100Name => 'Sto godzin';

  @override
  String get awardHours100Line => 'Sto godzin pod sztangą, z włączonym zegarem.';

  @override
  String awardWonOn(String date) {
    return 'Zdobyto $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Złota',
      'blue': 'Niebieska',
      'green': 'Zielona',
      'other': 'Odznaka',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Od $date';
  }

  @override
  String levelShort(int n) {
    return 'Poziom $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów do poziomu $next',
      one: '1 trening do poziomu $next',
    );
    return '$_temp0';
  }

  @override
  String heightCm(int n) {
    return '$n cm';
  }

  @override
  String heatToneName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'ember': 'Żar',
      'green': 'Zielony',
      'blue': 'Niebieski',
      'mono': 'Szary',
      'other': 'Kolor',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n serii';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n z $goal w tym tygodniu';
  }

  @override
  String momentCount(int n) {
    return '$n zdjęć';
  }

  @override
  String photosSelected(int n) {
    return 'Zaznaczono: $n';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Usunąć zdjęcia ($n)?';
  }

  @override
  String get momentsEmptyHint =>
      'Zrób zdjęcie siłowni, tablicy, załadowanej sztangi. Czegokolwiek, co chcesz zapamiętać. Zostaje na telefonie i tylko ty je widzisz.';

  @override
  String get awardStreak100Line => 'Sto dni z rzędu. To już nie motywacja, to nawyk.';

  @override
  String get coverLabel => 'OKŁADKA';

  @override
  String get removeCover => 'Usuń okładkę';

  @override
  String get startTitle => 'Rozpocznij trening';

  @override
  String get logTitle => 'Zapisz trening';

  @override
  String get logHint => 'Bez minutnika, po prostu wpisz, co zrobiłeś.';

  @override
  String get orStartFrom => 'Lub zacznij od';

  @override
  String get pickExercisesOption => 'Wybierz ćwiczenia';

  @override
  String get chooseFocusOption => 'Wybierz cel';

  @override
  String get plannedRoutine => 'ZAPLANOWANE';

  @override
  String get logWorkoutAction => 'ZAPISZ TRENING';

  @override
  String get logging => 'ZAPISYWANIE';

  @override
  String get placesLabel => 'Moje miejsca';

  @override
  String get undo => 'Cofnij';

  @override
  String get deleteSet => 'Usuń serię';

  @override
  String get setDeleted => 'Seria usunięta';

  @override
  String get removeWarmup => 'Usuń rozgrzewkę';

  @override
  String get addWeightAction => 'Dodaj ciężar';

  @override
  String get workoutOverview => 'Ten trening';

  @override
  String get allExercisesShort => 'Wszystkie';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total serii';
  }

  @override
  String get nowLabel => 'Teraz';

  @override
  String get deleteWorkout => 'Usuń trening';

  @override
  String get deleteWorkoutBody => 'Ten trening i wszystkie jego serie zostaną usunięte z historii.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Jak w telefonie';

  @override
  String get lookDone => 'done';

  @override
  String get lookNow => 'now';

  @override
  String get lookOpen => 'to come';

  @override
  String loadsAutos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'About as heavy as $n auto-rickshaws.',
      one: 'About as heavy as 1 auto-rickshaw.',
    );
    return '$_temp0';
  }

  @override
  String loadsRice(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'About as heavy as $n big bags of rice.',
      one: 'About as heavy as 1 big bag of rice.',
    );
    return '$_temp0';
  }

  @override
  String loadsEach(int n) {
    return 'One picture stands for $n of them.';
  }

  @override
  String get demoSizeTitle => 'Demo ćwiczenia podczas treningu';

  @override
  String get demoLarge => 'Duże';

  @override
  String get demoSmall => 'Małe';

  @override
  String get demoOff => 'Ukryte';

  @override
  String get demoLoopTitle => 'Animacja demo';

  @override
  String get demoLoopAlways => 'W pętli';

  @override
  String get demoLoopShort => '10 sekund';

  @override
  String get demoLoopHint =>
      'Porusza się przez około 10 sekund i zatrzymuje w pozycji wyjściowej. Stuknij demo, aby obejrzeć je ponownie.';

  @override
  String get alarmStyleTitle => 'Po końcu przerwy';

  @override
  String get alarmStyleLoud => 'Zawsze dzwoń';

  @override
  String get alarmStyleQuiet => 'Szanuj tryb cichy';

  @override
  String get alarmStyleVibrate => 'Tylko wibracje';

  @override
  String get alarmStyleHint =>
      '„Zawsze dzwoń” używa głośności alarmu, nawet w trybie cichym. „Szanuj tryb cichy” używa głośności powiadomień i tylko wibruje, gdy telefon jest wyciszony.';

  @override
  String get suggestedPicks => 'Polecane dla ciebie';

  @override
  String get moreOptions => 'Więcej opcji';

  @override
  String get suggestInWorkouts => 'Proponuj w szybkich treningach';

  @override
  String get suggestInWorkoutsHint => 'Wyłączone nie trafia do propozycji. Nadal możesz dodać je ręcznie.';

  @override
  String get onbPlaceTitle => 'Gdzie trenujesz?';

  @override
  String get onbPlaceWhy =>
      'Zaznacz wszystkie miejsca, w których trenujesz. Zaproponujemy tylko to, co możesz zrobić w każdym z nich.';

  @override
  String get onbPlaceGear => 'Co tam masz?';

  @override
  String get onbNoGear => 'Nothing, just my body';

  @override
  String get onbGoalLater => 'I do not know yet';

  @override
  String get birthYear => 'Year you were born';

  @override
  String get birthYearOnly => 'Only the year';

  @override
  String distanceCol(String unit) {
    return 'DYSTANS ($unit)';
  }

  @override
  String get timeCol => 'CZAS';

  @override
  String get timePerSideCol => 'CZAS / STRONA';

  @override
  String get timeMinutesTitle => 'Czas (minuty)';

  @override
  String get timeSecondsTitle => 'Czas (sekundy)';

  @override
  String distanceTitle(String unit) {
    return 'Dystans ($unit)';
  }

  @override
  String get holdLabel => 'Utrzymaj';

  @override
  String get stopLabel => 'Stop';

  @override
  String startHold(String time) {
    return 'Start · $time';
  }

  @override
  String get exerciseTypeLabel => 'Zapisuj';

  @override
  String get typeReps => 'Powtórzenia i ciężar';

  @override
  String get typeTime => 'Czas';

  @override
  String get typeCardio => 'Dystans i czas';

  @override
  String get exerciseTypeHint =>
      'Cardio, jak bieganie czy pływanie, zapisuje dystans i czas. Pozycje statyczne, jak deska, zapisują czas.';

  @override
  String get howToLabel => 'Jak wykonać (opcjonalnie)';

  @override
  String get howToHint => 'Jeden krok w linii';

  @override
  String get editExercise => 'Edytuj ćwiczenie';

  @override
  String get saveChanges => 'Zapisz zmiany';

  @override
  String get noStepsYet => 'Brak kroków. Zapisz własne, żeby pamiętać, jak to robisz.';

  @override
  String get addSteps => 'Zapisz kroki';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Zwykła seria. Liczy się do objętości i rekordów.';

  @override
  String get setTypeWarmupInfo => 'Lekkie serie na rozgrzewkę. Nie liczą się do objętości ani rekordów.';

  @override
  String get setTypeDropInfo => 'Zaraz po serii zmniejsz ciężar i kontynuuj bez odpoczynku.';

  @override
  String setThen(String parts) {
    return 'then $parts';
  }

  @override
  String get wentLighter => 'Went lighter';

  @override
  String get wentLighterAgain => 'Lighter again';

  @override
  String wentLighterInSet(int n) {
    return 'Went lighter in set $n';
  }

  @override
  String moreHelpInSet(int n) {
    return 'Took more help in set $n';
  }

  @override
  String get wentLighterInfo => 'Same set, less weight. It still counts as one set.';

  @override
  String get moreHelpPart => 'Took more help';

  @override
  String get moreHelpAgain => 'More help again';

  @override
  String get partThen => 'then';

  @override
  String get partRemoved => 'Lighter part removed';

  @override
  String get removePart => 'Remove the lighter part';

  @override
  String get partEachSide => 'Reps, each side';

  @override
  String partGroup(int n, int p) {
    return 'Set $n, lighter part $p';
  }

  @override
  String hintLast(String what) {
    return 'Last time: $what.';
  }

  @override
  String hintLastSets(String kg, int sets, int reps) {
    return '$kg, $sets × $reps';
  }

  @override
  String hintFirstUp(String kg, int reps, String base) {
    return 'Try $kg for the first set, about $reps reps. Then $base.';
  }

  @override
  String hintOnlyUp(String kg, int reps) {
    return 'Try $kg for about $reps reps.';
  }

  @override
  String hintAllUp(String kg, int reps) {
    return 'Try $kg for every set, about $reps reps.';
  }

  @override
  String hintMoreReps(String kg) {
    return 'Stay at $kg and try one or two more reps.';
  }

  @override
  String get hintMoreRepsBody => 'Try one or two more reps.';

  @override
  String get hintSame => 'The same again is a good plan today.';

  @override
  String get hintPain =>
      'You wrote about pain last time. Go lighter, or swap this exercise. Stop if it hurts.';

  @override
  String get hintGoLighter => 'Go lighter';

  @override
  String get hintDoFewer => 'Fewer reps';

  @override
  String hintFirstUpMixed(String kg, int reps) {
    return 'Try $kg for the first set, about $reps reps. The other sets as last time.';
  }

  @override
  String get hintMoreRepsMixed => 'Keep your weights and try one or two more reps.';

  @override
  String get hintLighterMixed => 'Take one step less weight in every set today.';

  @override
  String get hintBackMixed => 'Welcome back. Start lighter in every set and see how it feels.';

  @override
  String hintShortFirst(String kg, int reps, String base) {
    return '$kg × $reps, then $base';
  }

  @override
  String hintShortSet(String kg, int reps) {
    return 'First set: $kg × $reps';
  }

  @override
  String hintShortAll(String kg, int reps) {
    return '$kg × $reps in every set';
  }

  @override
  String get hintShortReps => '1 or 2 more reps';

  @override
  String get hintShortSame => 'Same as last time';

  @override
  String hintShortLighter(String kg) {
    return 'Lighter today: $kg';
  }

  @override
  String get hintShortLighterMixed => 'One step lighter today';

  @override
  String get hintShortFewer => '2 reps fewer in each set';

  @override
  String hintShortBack(String kg) {
    return 'Welcome back: $kg';
  }

  @override
  String get hintShortBackEasy => 'Welcome back: start easy';

  @override
  String get hintShortPain => 'You wrote about pain last time';

  @override
  String get slimEnergy => 'Energy?';

  @override
  String get slimAdded => '1 added';

  @override
  String get broughtTitle => 'Added from last time';

  @override
  String leftSlim(String names) {
    return 'Not done last time: $names';
  }

  @override
  String lighterAsk(int n) {
    return 'Went lighter in set $n?';
  }

  @override
  String lighterAskAgain(int n) {
    return 'Even lighter in set $n?';
  }

  @override
  String helpAsk(int n) {
    return 'Took more help in set $n?';
  }

  @override
  String partCapped(String kg) {
    return 'A lighter part cannot be heavier than $kg';
  }

  @override
  String partCappedHelp(String kg) {
    return 'This part needs at least $kg of help';
  }

  @override
  String get exerciseDone => 'This exercise is done';

  @override
  String tickAllExercises(int n) {
    return 'Tick all $n exercises as done';
  }

  @override
  String tickedExercises(int n) {
    return '$n exercises ticked';
  }

  @override
  String get finishAskOpen => 'Finish this workout?';

  @override
  String finishAllSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Save all $n sets as done',
      one: 'Save the $n set as done',
    );
    return '$_temp0';
  }

  @override
  String finishOtherSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Save the other $n sets as done too',
      one: 'Save the other set as done too',
    );
    return '$_temp0';
  }

  @override
  String finishUntouched(String names) {
    return 'That includes $names, where nothing is ticked.';
  }

  @override
  String get heroFirst => 'Your first workout';

  @override
  String heroFirstMoves(int n) {
    return '$n easy moves for the whole body, no equipment';
  }

  @override
  String heroFirstStep(int n) {
    return 'Workout $n of 3';
  }

  @override
  String get heroNormal => 'Normal suggestions';

  @override
  String get easyPlanTitle => 'New to barbells?';

  @override
  String get easyPlanBody =>
      'This plan uses barbells. You can start with dumbbells and machines instead. The moves stay the same.';

  @override
  String get easyPlanYes => 'Use dumbbells and machines';

  @override
  String get easyPlanNo => 'Keep the barbells';

  @override
  String factTryShort(int n, String kg) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You did $n reps',
      one: 'You did $n rep',
    );
    return '$_temp0 with $kg last time. A few more reps with less weight first will help.';
  }

  @override
  String hintLighter(String kg) {
    return 'Take $kg today.';
  }

  @override
  String get hintFewer => 'Keep the weight and do 2 reps fewer in each set today.';

  @override
  String get hintFewerBody => 'Do 2 reps fewer in each set today.';

  @override
  String hintBack(String kg) {
    return 'Welcome back. Start with $kg and see how it feels.';
  }

  @override
  String get hintBackReps => 'Welcome back. Do fewer reps and see how it feels.';

  @override
  String hintRuleSame(String kg) {
    return 'Your plan goes up today. Staying at $kg is fine too.';
  }

  @override
  String get hintRuleSameReps => 'Your plan asks for more today. The same as last time is fine too.';

  @override
  String hintHelp(String kg) {
    return '$kg of help';
  }

  @override
  String get hintNoWeight => 'no extra weight';

  @override
  String get hintUse => 'Use this';

  @override
  String get hintNotToday => 'Not today';

  @override
  String get hintOk => 'OK';

  @override
  String get hintWhy => 'Why?';

  @override
  String get hintUsed => 'Numbers changed';

  @override
  String get hintEnergyAsk => 'How is your energy today?';

  @override
  String get hintEnergySkip => 'Skip';

  @override
  String get hintWhyTitle => 'Why this hint';

  @override
  String get hintWhyFoot => 'Only a suggestion from simple rules. You know your body best.';

  @override
  String hintUnknown(String list) {
    return 'Not known, so not used: $list.';
  }

  @override
  String get hintUnknownSleep => 'sleep';

  @override
  String get hintUnknownEnergy => 'mood and energy';

  @override
  String get hintUnknownFood => 'food';

  @override
  String get hintUnknownWeight => 'body weight changes';

  @override
  String get hintTurnOff => 'Turn these hints off';

  @override
  String get hintsOffToast => 'Weight hints are off';

  @override
  String get hintsOffToastSub => 'Settings, Training turns them back on';

  @override
  String get weightHintsSetting => 'Weight hints';

  @override
  String get weightHintsHint => 'What to try next, from last time, sleep and energy';

  @override
  String factAllReps(int n) {
    return 'You reached $n reps in every set last time.';
  }

  @override
  String get factRoomLeft => 'You had reps left in every set last time.';

  @override
  String factNotAllReps(int n) {
    return 'Not every set reached $n reps yet. Reps first, then weight.';
  }

  @override
  String factTryWorked(String kg, int n) {
    return '$kg went well last time: $n reps.';
  }

  @override
  String factTryAgain(String kg, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You did $n reps',
      one: 'You did $n rep',
    );
    return '$_temp0 with $kg last time. Aim for one more.';
  }

  @override
  String factTwoTries(String kg) {
    return '$kg did not move forward twice. A few more reps first will help.';
  }

  @override
  String factBigStep(int n) {
    return 'The next weight is $n% heavier, a big jump. So only one set.';
  }

  @override
  String factBigStepReps(int n) {
    return 'The next weight is $n% heavier, a big jump. More reps first make it easier.';
  }

  @override
  String get factNoStep => 'There is no next weight on your list, so add reps.';

  @override
  String factSleptLess(String hours, String usual) {
    return 'You slept $hours, less than your usual $usual.';
  }

  @override
  String factSleptLessAvg(String hours, String usual) {
    return 'You slept about $hours a night, less than your usual $usual.';
  }

  @override
  String factSleptLessNoUsual(String hours) {
    return 'You slept $hours. Your usual is not known yet, so 7 h is used.';
  }

  @override
  String factSleptFine(String hours) {
    return 'Your sleep looks fine: $hours.';
  }

  @override
  String get factLowEnergy => 'You said your energy is low.';

  @override
  String get factGoodEnergy => 'You said your energy is good.';

  @override
  String get factLowMood => 'You said you feel low.';

  @override
  String get factGoodMood => 'You said you feel good.';

  @override
  String get factLowEnergyBefore => 'Yesterday you said your energy was low.';

  @override
  String get factGoodEnergyBefore => 'Yesterday you said your energy was good.';

  @override
  String get factLowMoodBefore => 'Yesterday you felt low.';

  @override
  String get factGoodMoodBefore => 'Yesterday you felt good.';

  @override
  String get factFeltTired => 'You noted tired, sore, pain or a bad night.';

  @override
  String factMuscleTired(String muscle) {
    return 'Still recovering from the last workout: $muscle.';
  }

  @override
  String factMuscleRested(int n, String muscle) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Trained $n days ago: $muscle.',
      one: 'Trained yesterday: $muscle.',
    );
    return '$_temp0';
  }

  @override
  String get factLegsBusy => 'Your legs did a run or a sport in the last days.';

  @override
  String get factLosingFast => 'Your weight is going down fairly fast.';

  @override
  String get factAteLittle => 'You logged less food than planned yesterday.';

  @override
  String factBreakLong(int n) {
    return 'Your last workout was $n days ago.';
  }

  @override
  String factLiftLongAgo(int n) {
    return 'You last did this exercise $n days ago.';
  }

  @override
  String get factLater => 'It comes later in the workout than last time, so a rep or two less is normal.';

  @override
  String get factOffSick => 'You marked a sick day recently.';

  @override
  String get factOffInjury => 'You marked an injury recently.';

  @override
  String get factPlanSteady => 'Because of an answer you gave, this hint never adds weight.';

  @override
  String get factPainNote => 'Your last note for this exercise mentions pain.';

  @override
  String get setTypeFailureInfo =>
      'Ćwicz, aż nie dasz rady zrobić kolejnego czystego powtórzenia. Zapisz te, które faktycznie zrobiłeś.';

  @override
  String get setTypeRestPauseInfo =>
      'Odpocznij 10–20 sekund po serii, a potem wyciśnij jeszcze kilka powtórzeń.';

  @override
  String get planFormatNotes =>
      'Używaj nazw ćwiczeń dokładnie tak, jak na liście. \"sets\", \"reps\", \"weight\" (w podanej jednostce), \"rest\" w sekundach i \"days\" są opcjonalne. \"superset\": true łączy ćwiczenie z następnym. Dla kilku tygodni zgrupuj rutyny w \"weeks\", jak w drugim przykładzie.';

  @override
  String get planSets => 'Zaplanuj serie';

  @override
  String get planSetsHint =>
      'Wybierz typ, powtórzenia i ciężar każdej serii. Zostaw ciężar na Auto, by zacząć od ostatniego treningu.';

  @override
  String get planHintReps => 'Wybierz typ i powtórzenia każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintTime => 'Wybierz typ i czas każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintTimeWeight =>
      'Wybierz typ, czas i ciężar każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get planHintCardio => 'Wybierz dystans i czas każdej serii. Auto zaczyna od ostatniej sesji.';

  @override
  String get timeOnly => 'Tylko czas';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Wyczyść plan';

  @override
  String get shareRoutine => 'Udostępnij rutynę';

  @override
  String get shareWeek => 'Udostępnij mój tydzień';

  @override
  String get shareWeekHint => 'Wszystkie twoje rutyny i dzień każdej z nich.';

  @override
  String shareMessage(String name) {
    return '$name: otwórz plik w StrideLift, aby go dodać.';
  }

  @override
  String get importRoutines => 'Importuj rutyny';

  @override
  String get importPasteHint => 'Wklej tu rutynę: udostępnioną z StrideLift, odpowiedź AI, JSON lub CSV.';

  @override
  String get pasteAction => 'Wklej';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rutyn',
      few: '$n rutyny',
      one: '1 rutyna',
    );
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Użyj też jej planu tygodnia';

  @override
  String get useTheirScheduleHint => 'Dni, które zawiera, zastąpią to, co masz zaplanowane na te dni.';

  @override
  String get addToMyRoutines => 'Dodaj do moich rutyn';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n rutyn',
      few: 'Dodano $n rutyny',
      one: 'Dodano 1 rutynę',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Nic tu nie da się zaimportować';

  @override
  String get aiStepCopy => 'Skopiuj prośbę. Zawiera listę twoich ćwiczeń i format, który czyta StrideLift.';

  @override
  String get aiStepAsk =>
      'Wklej ją do dowolnej AI i powiedz, czego chcesz: dni w tygodniu, cel, ile tygodni.';

  @override
  String get aiStepPaste => 'Wklej odpowiedź poniżej i zaimportuj. Plik niepotrzebny.';

  @override
  String get copyForAi => 'Kopiuj dla AI';

  @override
  String get copiedDone => 'Skopiowano';

  @override
  String get aiPasteHint => 'Wklej tu odpowiedź AI';

  @override
  String get importAction => 'Importuj';

  @override
  String get showFormat => 'Zobacz format';

  @override
  String get shareAsFile => 'Udostępnij jako plik';

  @override
  String get recoveryTab => 'Regeneracja';

  @override
  String recoveryOverall(int pct) {
    return 'Ciało zregenerowane w $pct%';
  }

  @override
  String get recoveryAllFresh => 'Wszystko zregenerowane. Dobry dzień na każdy trening.';

  @override
  String recoveryStill(String muscles) {
    return 'Jeszcze się regeneruje: $muscles';
  }

  @override
  String get recoveryTired => 'Zmęczony';

  @override
  String get recoveryFresh => 'Wypoczęty';

  @override
  String get recoveryHint =>
      'Dotknij mięśnia, by zobaczyć, jak jest zregenerowany. Niedawne serie ważą więcej, a cięższe (wg RPE) jeszcze więcej.';

  @override
  String recoveryPct(int pct) {
    return 'Zregenerowany w $pct%';
  }

  @override
  String readyInHours(int h) {
    return 'gotowy za ~$h h';
  }

  @override
  String get tplAbcd => 'Cztery dni: klatka i triceps, plecy i biceps, nogi, barki i brzuch.';

  @override
  String get tplAbcde => 'Pięć dni, jedna partia dziennie: klatka, plecy, nogi, barki, ramiona.';

  @override
  String get elapsedCaps => 'UPŁYNĘŁO';

  @override
  String get tapToChange => 'Dotknij, by zmienić';

  @override
  String get swipeToSkipHint => 'Przesuń minutnik w bok, by pominąć przerwę.';

  @override
  String get screenLocked => 'Ekran zablokowany';

  @override
  String get lockedHint => 'Przytrzymaj odcisk palca u góry, aby odblokować';

  @override
  String get liveDoneSet => 'Seria zrobiona';

  @override
  String get liveSkipRest => 'Pomiń przerwę';

  @override
  String get livePause => 'Pauza';

  @override
  String get liveResume => 'Wznów';

  @override
  String get liveNext => 'Dalej';

  @override
  String liveUpNext(String name) {
    return 'Następne: $name';
  }

  @override
  String get stickerOpen => 'Udostępnij na zdjęciu';

  @override
  String get stickerNoPhoto => 'Bez zdjęcia';

  @override
  String get stickerWorkout => 'Trening';

  @override
  String get stickerStreak => 'Seria';

  @override
  String get stickerDate => 'Data';

  @override
  String get stickerHint => 'Przeciągnij, by przesunąć, uszczypnij, by zmienić rozmiar lub obrócić';

  @override
  String get stickerSaved => 'Zapisano w galerii';

  @override
  String get stickerAnimated => 'Animated';

  @override
  String get stickerMakingVideo => 'Making the video…';

  @override
  String get stickerVideoSaved => 'Video saved to your gallery';

  @override
  String get stickerMotionDraw => 'Trace';

  @override
  String get stickerMotionComet => 'Comet';

  @override
  String get stickerWeek => 'Ten tydzień';

  @override
  String get getReady => 'Przygotuj się';

  @override
  String sideOfTwo(String n) {
    return 'Strona $n z 2';
  }

  @override
  String get switchSides => 'Zmień stronę';

  @override
  String get stickerGallery => 'Galeria';

  @override
  String get stickerCamera => 'Aparat';

  @override
  String get shareIntroTitle => 'Udostępnij tę rutynę';

  @override
  String get shareIntroBody =>
      'Wyślij ją partnerowi, znajomemu lub rodzinie. Dostaną mały plik, który otwiera się w StrideLift i dodaje rutynę jednym dotknięciem, z seriami i ciężarami.';

  @override
  String get removedFromRoutine => 'Usunięto z rutyny';

  @override
  String get radarTitle => 'Ostatnie 30 dni';

  @override
  String get radarHint => 'Zobacz, które partie potrzebują więcej pracy';

  @override
  String get radarEmpty => 'Potrenuj kilka dni, by zobaczyć swoją równowagę';

  @override
  String get radarBalanced => 'Na razie dobra równowaga';

  @override
  String radarFocus(String list) {
    return 'Potrzeba więcej: $list';
  }

  @override
  String get countdownReady => 'Przygotuj się';

  @override
  String get countdownSkip => 'Dotknij, aby zacząć od razu';

  @override
  String get countdownSetting => 'Odliczanie przed startem';

  @override
  String get effortSetting => 'Zapisuj wysiłek';

  @override
  String get effortHint =>
      'RPE: 10 to brak sił na kolejne powtórzenie, 8 to jeszcze dwa w zapasie. RIR liczy powtórzenia, które zostały. Jeśli seria go ma, szacowany 1RM korzysta z tabeli RPE.';

  @override
  String get rirHint => '0 to brak sił na kolejne powtórzenie, 2 to jeszcze dwa w zapasie.';

  @override
  String get addWeekWidget => 'Dodaj widżet tygodnia';

  @override
  String get gamificationSetting => 'Medale i poziomy';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n powt.', one: '$n powt.');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Najlepsza seria';

  @override
  String get weekStartSetting => 'Tydzień zaczyna się w';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Wstrzymaj i wyjdź';

  @override
  String get saveToRoutine => 'ZAPISZ ZMIANY W PLANIE';

  @override
  String get routineUpdated => 'Plan zaktualizowany';

  @override
  String saveChangesTitle(String name) {
    return 'Zapisać zmiany w $name?';
  }

  @override
  String get saveChangesBody => 'Gdy następnym razem go zaczniesz, plan będzie miał te zmiany.';

  @override
  String get routineOrderChanged => 'Nowa kolejność ćwiczeń';

  @override
  String get mineOnly => 'Utworzone przez ciebie';

  @override
  String createNamed(String name) {
    return 'Nie ma? Utwórz „$name”';
  }

  @override
  String get orStartWith => 'Albo zacznij od';

  @override
  String get warmupFocus => 'Rozgrzewka';

  @override
  String get warmupFocusHint => 'Mobilność i aktywacja, ze sprzętem lub bez';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Bieg, rower, wioślarz lub skakanka, na dystans i czas';

  @override
  String get homeRecommended => 'Polecane na ekranie głównym';

  @override
  String get homeRoutines => 'Rutyny na ekranie głównym';

  @override
  String get homeRoutinesHint => 'Ostatnio robione najpierw';

  @override
  String get homeWeekStats => 'Ten tydzień na ekranie głównym';

  @override
  String get homeWeekStatsHint => 'Objętość, serie i rekordy z tego tygodnia';

  @override
  String get stepsSetting => 'Kroki z Health Connect';

  @override
  String get stepsSettingHint => 'Dzisiejsze kroki na Start';

  @override
  String get stepsToday => 'Kroki dziś';

  @override
  String stepsOfGoal(String goal) {
    return 'z $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return 'Dziś kroków: $count';
  }

  @override
  String get stepsGoal => 'Dzienny cel kroków';

  @override
  String get stepsNoAccess => 'Brak dostępu do kroków';

  @override
  String get stepsGrant => 'Dotknij, aby zezwolić w Health Connect';

  @override
  String get stepsInfoRead =>
      'Odczytuje tylko liczbę kroków. Nie czyta nic innego i nigdy nie zapisuje w Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Możesz to wyłączyć w każdej chwili w Ustawieniach lub w Health Connect.';

  @override
  String get stepsManage => 'Zarządzaj uprawnieniem';

  @override
  String get routineDoneToday => 'Na dziś gotowe · dobra robota';

  @override
  String get trainAgain => 'Trenuj jeszcze raz';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dni temu',
      many: '$n dni temu',
      few: '$n dni temu',
      one: 'Zrobione wczoraj',
      zero: 'Zrobione dziś',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Zarchiwizowane';

  @override
  String get archiveExercise => 'Archiwizuj ćwiczenie';

  @override
  String get restoreExercise => 'Przywróć';

  @override
  String get archivedToast => 'Ćwiczenie zarchiwizowane';

  @override
  String get archivedToastHint => 'Znajdziesz je w Ćwiczenia › Zarchiwizowane';

  @override
  String get archivedBanner =>
      'Zarchiwizowane. Nie pojawia się na listach ani w propozycjach; historia zostaje.';

  @override
  String get videoMarksHint => 'Zatrzymaj na kroku i dotknij pinezki, aby następnym razem tam przeskoczyć.';

  @override
  String get videoMarkHere => 'Oznacz tu ten krok';

  @override
  String get sectionGeneral => 'Ogólne';

  @override
  String get sectionTraining => 'Trening';

  @override
  String get sectionAlerts => 'Przypomnienia i alarm';

  @override
  String get sectionHome => 'Ekran główny';

  @override
  String get sectionWidgets => 'Widżety';

  @override
  String get sectionData => 'Dane i kopia zapasowa';

  @override
  String get multiPlanSetting => 'Kilka planów dziennie';

  @override
  String get multiPlanHint => 'Dotknij każdego planu na ten dzień. Idą w kolejności dodania.';

  @override
  String routineOfDay(int n, int total) {
    return '$n z $total dziś';
  }

  @override
  String get nextToday => 'Następna dzisiaj';

  @override
  String get planAboutMe => 'O mnie:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age lat, $height wzrostu, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Chcę trenować $n dni w tygodniu.';
  }

  @override
  String get planNoHistory =>
      'Nie mam jeszcze zapisanych treningów: traktuj mnie jak początkującego i ostrożnie dobieraj objętość i ciężary.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningów w ostatnich 30 dniach.',
      one: '1 trening w ostatnich 30 dniach.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Najlepsze ostatnie serie';

  @override
  String get planAskFirst =>
      'Jeśli nie znasz mojego celu (siła, mięśnie, redukcja lub ogólna forma) albo długości sesji, najpierw zapytaj mnie krótko. Potem odpowiedz wyłącznie w JSON.';

  @override
  String get backToTop => 'Na górę';

  @override
  String get deleteExerciseTitle => 'Usunąć to ćwiczenie?';

  @override
  String deleteExerciseBody(String name) {
    return '„$name” zniknie z biblioteki i planów. Wcześniejsze serie zostaną.';
  }

  @override
  String get exportForStravaHint =>
      'Prześlij w przeglądarce na strava.com/upload/select (aplikacja Strava nie importuje plików). Pojawi się jako trening siłowy z twoimi seriami.';

  @override
  String get manualStartTime => 'Godzina rozpoczęcia';

  @override
  String get manualDuration => 'Czas trwania';

  @override
  String get manualDurationUnset => 'Dodaj czas trwania';

  @override
  String get stravaRow => 'Eksport do Stravy (beta)';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Wybierz trening do Stravy. Dostaniesz plik .fit: prześlij go w przeglądarce na strava.com/upload/select, a pojawi się jako trening siłowy z seriami.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Brak treningów do eksportu.';

  @override
  String get tapToPause => 'Dotknij, aby wstrzymać';

  @override
  String get holdPausedHint => 'Wstrzymane · dotknij, aby wznowić';

  @override
  String get finishHoldNow => 'Zakończ serię teraz';

  @override
  String get barWeightExercise => 'Waga sztangi lub sanek';

  @override
  String get barWeightHint => 'Używana przez kalkulator talerzy';

  @override
  String barNoun(String kg) {
    return '$kg bar';
  }

  @override
  String barNounMachine(String kg) {
    return '$kg machine';
  }

  @override
  String barLinePlus(String bar, String each) {
    return '$bar + $each each side';
  }

  @override
  String barLineParts(String bar, String each, String plates) {
    return '$bar + $each each side ($plates)';
  }

  @override
  String barLineNear(String bar, String total) {
    return '$bar + plates. Closest you can load: $total';
  }

  @override
  String barLineOnly(String bar) {
    return 'Only the $bar';
  }

  @override
  String barLineUnder(String bar) {
    return 'Less than the $bar. Only plates?';
  }

  @override
  String get barLineNone => 'The bar is not counted';

  @override
  String barLineWith(String bar, String total) {
    return 'With the $bar: $total';
  }

  @override
  String barLineWithEach(String bar, String total, String each) {
    return 'With the $bar: $total, $each each side';
  }

  @override
  String barLineEnd(String bar, String plates) {
    return 'About $bar of bar + $plates on the end';
  }

  @override
  String barLineEndOnly(String bar) {
    return 'Only the bar, about $bar';
  }

  @override
  String barLineEndWith(String bar, String total) {
    return 'With about $bar of bar: $total';
  }

  @override
  String barUnitPlates(String unit) {
    return '$unit plates';
  }

  @override
  String barRulerPlates(String unit) {
    return 'PLATES, BOTH SIDES ($unit)';
  }

  @override
  String barRulerEnd(String unit) {
    return 'PLATES ON THE BAR ($unit)';
  }

  @override
  String get barTitle => 'Bar and plates';

  @override
  String get barTitleMachine => 'Machine and plates';

  @override
  String get barWhich => 'Which bar?';

  @override
  String get barWhichMachine => 'Weight of the empty machine';

  @override
  String get barOlympic => 'Olympic bar';

  @override
  String get barWomens => 'Women’s bar';

  @override
  String get barShort => 'Short bar';

  @override
  String get barCurl => 'EZ curl bar';

  @override
  String get barTrap => 'Trap bar';

  @override
  String get barOwn => 'Another weight';

  @override
  String get barOwnType => 'Type it';

  @override
  String get barUnsure => 'I am not sure';

  @override
  String get barUnsureUse => 'Use the usual one';

  @override
  String barUnsureOn(String kg) {
    return 'The app counts $kg, the usual one. Often the weight is printed on the end of the bar. Or ask at your gym.';
  }

  @override
  String get barUsual => 'These are usual weights. Bars differ, so check yours.';

  @override
  String barAbout(String kg) {
    return 'about $kg';
  }

  @override
  String get barSmithNote =>
      'The bar of a Smith machine differs a lot from gym to gym. The app leaves it out until you set it. Ask at your gym.';

  @override
  String get barMachineNote => 'Set this only if you want the empty machine or sled to count.';

  @override
  String get barEndNote => 'One end stays on the floor, so about half of the bar counts.';

  @override
  String get barNotCounted => 'Not counted';

  @override
  String get barForAll => 'Use for all barbell exercises';

  @override
  String barForAllAt(String place) {
    return 'At $place';
  }

  @override
  String get barHow => 'How do you type the weight?';

  @override
  String get barHowNote =>
      'This is for all exercises with a bar. Your history always shows the whole weight.';

  @override
  String get barWhole => 'I type the whole weight';

  @override
  String get barWholeInfo => 'Bar and plates together';

  @override
  String get barPlates => 'I type only the plates';

  @override
  String get barPlatesInfo => 'Both sides together. The app adds the bar.';

  @override
  String get barChanged => 'Your sets in this workout moved along';

  @override
  String barAsk(String kg, String bar) {
    return '$kg is less than the bar alone ($bar). Did you count only the plates?';
  }

  @override
  String get barAskYes => 'Yes, add the bar';

  @override
  String get barAskNo => 'No, my bar is lighter';

  @override
  String get barAskLater => 'Not now';

  @override
  String get barOldTitle => 'Add the bar to old sets';

  @override
  String get barOldBody =>
      'Tick the exercises where you typed only the plates, both sides together. Goals and routine plans for them move along.';

  @override
  String barOldRow(int n, String from, String to) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets', one: '$n set');
    return '$_temp0. $from becomes $to.';
  }

  @override
  String barOldRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String barOldUntil(String date) {
    return 'Only up to $date. After that you typed much more, so the bar seems to be in.';
  }

  @override
  String get barOldAll => 'Take all sets';

  @override
  String barOldEarly(String date) {
    return 'Only up to $date';
  }

  @override
  String barOldHigh(int n, String from) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets', one: '$n set');
    return '$_temp0, $from. None is below the bar, so it may be in already.';
  }

  @override
  String barOldZero(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets', one: '$n set');
    return '$_temp0 without a weight.';
  }

  @override
  String barOldAdd(String kg) {
    return 'Add $kg to these sets';
  }

  @override
  String get barOldAddEach => 'Add the bar to these sets';

  @override
  String barOldDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Bar added to $n old sets',
      one: 'Bar added to $n old set',
    );
    return '$_temp0';
  }

  @override
  String get barOldNext => 'From now on';

  @override
  String get barOldLink => 'Did old sets leave out the bar?';

  @override
  String get barOldLinkInfo => 'Add it to all of them at once';

  @override
  String get barOldUndo => 'Take the bar off old sets again';

  @override
  String barOldUndoInfo(int n, String date) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets', one: '$n set');
    return '$_temp0, added $date';
  }

  @override
  String get barOldBack => 'Your old numbers are back';

  @override
  String get barIncluded => 'Bar included';

  @override
  String get barIncludedAll => 'All weights include the bar';

  @override
  String get barLastIncluded => 'Last time, bar included';

  @override
  String barPlanWhole(String bar) {
    return 'Whole weight, with the $bar';
  }

  @override
  String barPlanPlates(String bar) {
    return 'Only the plates, both sides together. The $bar is added.';
  }

  @override
  String barPlanEnd(String bar) {
    return 'Only the plates. About $bar of bar is added.';
  }

  @override
  String barPlanEndWhole(String bar) {
    return 'Whole weight, with about $bar of bar';
  }

  @override
  String barPlatesCol(String unit) {
    return 'PLATES ($unit)';
  }

  @override
  String get barWeightCustom => 'Własna · dotknij, aby przywrócić';

  @override
  String get groupRename => 'Zmień nazwę grupy';

  @override
  String get groupUngroup => 'Usuń grupę, zachowaj rutyny';

  @override
  String get groupDeleteAll => 'Usuń grupę i rutyny';

  @override
  String groupDeleteTitle(String name) {
    return 'Usunąć „$name”?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Zostaną usunięte: $count. Historia treningów zostaje.';
  }

  @override
  String get tplRr =>
      'Klasyk z r/bodyweightfitness: całe ciało trzy dni w tygodniu. Przejdź o krok wyżej, gdy zrobi się łatwo.';

  @override
  String get levelUpKicker => 'NASTĘPNY KROK';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps w $name dwa treningi z rzędu. Gotowy na następny krok?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Zamień w $routine';
  }

  @override
  String get levelUpSee => 'Zobacz, jak to zrobić';

  @override
  String get levelUpLater => 'Nie teraz';

  @override
  String get levelUpStay => 'Zostaję przy tym';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name jest teraz w $routine';
  }

  @override
  String get levelUpStayed => 'Koniec podpowiedzi o progresji dla tego ćwiczenia';

  @override
  String get levelHintsSetting => 'Podpowiadaj następny krok';

  @override
  String get heatmapLabelsSetting => 'Dni i miesiące na mapie aktywności';

  @override
  String get rmPercent => 'PROCENT';

  @override
  String rmAtPercent(String pct) {
    return '$pct twojego maksimum';
  }

  @override
  String get copyWorkout => 'Kopiuj jako tekst';

  @override
  String get goalSet => 'Ustaw cel';

  @override
  String get goalTargetReps => 'DOCELOWE POWTÓRZENIA';

  @override
  String goalToGo(String value) {
    return 'Brakuje $value';
  }

  @override
  String get goalReached => 'Cel osiągnięty';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zostało $n dni',
      few: 'Zostały $n dni',
      one: 'Został 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Termin minął';

  @override
  String get goalDeadline => 'TERMIN';

  @override
  String get goalNoDeadline => 'Bez terminu';

  @override
  String get goalRemove => 'Usuń cel';

  @override
  String get exerciseNameMissing => 'Nadaj nazwę';

  @override
  String get aliasesLabel => 'Inne nazwy (opcjonalnie)';

  @override
  String get aliasesHint => 'Inne nazwy, oddzielone przecinkami';

  @override
  String alsoCalled(String names) {
    return 'Też: $names';
  }

  @override
  String get addToRoutine => 'Dodaj do planu';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W $n planach',
      one: 'W 1 planie',
      zero: 'Jeszcze w żadnym planie',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Już jest w planie';

  @override
  String get restInRoutine => 'Przerwa w tym planie';

  @override
  String get restInRoutineHint => 'Taka sama jak w ćwiczeniu';

  @override
  String get restInRoutineReset => 'Tylko tutaj · dotknij, by cofnąć';

  @override
  String get swapExercise => 'Zamień ćwiczenie';

  @override
  String get swapShort => 'Zamień';

  @override
  String swapHint(String name) {
    return 'Zamiast $name, tylko dziś. Na koniec możesz zostawić je w planie.';
  }

  @override
  String get swapKeepsDone => 'Zrobione serie zostają; nowe ćwiczenie dokończy resztę.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Ta sama partia · $muscle';
  }

  @override
  String get swapDoneBefore => 'Już robione';

  @override
  String get multiPlanSettingHint => 'Więcej niż jeden plan w tym samym dniu tygodnia';

  @override
  String get levelHintsHint => 'Proponuje trudniejszą wersję';

  @override
  String get focusCardHint => 'Dzisiejszy plan na górze ekranu głównego';

  @override
  String get gamificationHint => 'Medale, poziom i świętowanie';

  @override
  String get exerciseSettings => 'Ustawienia tego ćwiczenia';

  @override
  String get exerciseSettingsHint => 'Przerwa, progresja, rozgrzewka i więcej';

  @override
  String get appIcon => 'Ikona aplikacji';

  @override
  String get appIconHint => 'Jak StrideLift wygląda na ekranie głównym';

  @override
  String get appIconColors => 'Kolory';

  @override
  String get appIconDesigns => 'Wzory';

  @override
  String get appIconNote => 'Ekran główny może potrzebować kilku sekund, by pokazać zmianę.';

  @override
  String get appIconDefault => 'Oryginalna';

  @override
  String get appIconLight => 'Jasna';

  @override
  String get appIconSand => 'Piasek';

  @override
  String get appIconGraphite => 'Grafit';

  @override
  String get appIconSage => 'Szałwia';

  @override
  String get appIconNight => 'Noc';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medal';

  @override
  String get appIconGlass => 'Szkło';

  @override
  String get appIconStopwatch => 'Stoper';

  @override
  String get appIconMarble => 'Marmur';

  @override
  String get nfcRow => 'Naklejka NFC';

  @override
  String get nfcRowHint => 'Przyłóż telefon i zobacz dzisiejszy trening';

  @override
  String get nfcTitle => 'Naklejka NFC';

  @override
  String get nfcSubtitle => 'Jedna naklejka na cały tydzień';

  @override
  String get nfcPoint1 => 'Dzisiejszy trening gotowy';

  @override
  String get nfcPoint1Body =>
      'Przyłóż telefon, a otworzy się dzisiejszy plan z ćwiczeniami. Zaczynasz, kiedy chcesz.';

  @override
  String get nfcPoint2 => 'W dni odpoczynku powie ci o tym';

  @override
  String get nfcPoint2Body => 'Jeśli dziś jest dzień odpoczynku, zobaczysz to i możesz trenować mimo to.';

  @override
  String get nfcPoint3 => 'Zapisujesz raz';

  @override
  String get nfcPoint3Body =>
      'Zmieniaj plan, kiedy chcesz: naklejka zawsze otwiera to, co jest zaplanowane na dany dzień.';

  @override
  String get nfcUse => 'Używaj naklejki';

  @override
  String get nfcUseHint => 'Gdy jest wyłączone, przyłożenie naklejki nic nie robi';

  @override
  String get nfcWrite => 'Zapisz naklejkę';

  @override
  String get nfcOn => 'Włączona';

  @override
  String get nfcOff => 'Wyłączona';

  @override
  String get todayRestBody => 'Odpoczynek to część planu. Mięśnie rosną, gdy się regenerujesz.';

  @override
  String get todayNotNow => 'Nie teraz';

  @override
  String get nfcWaitTitle => 'Przyłóż naklejkę do telefonu';

  @override
  String get nfcWaitBody => 'Przyłóż ją do tyłu telefonu, blisko aparatu, aż zawibruje.';

  @override
  String get nfcTip =>
      'Pasuje każda naklejka NTAG213, 215 lub 216. Są najpopularniejsze i kosztują bardzo mało.';

  @override
  String get nfcDoneTitle => 'Naklejka gotowa';

  @override
  String get nfcDoneBody => 'Przyklej ją tam, gdzie zobaczysz ją po przyjściu: torba, bidon albo szafka.';

  @override
  String get nfcOffTitle => 'NFC jest wyłączone';

  @override
  String get nfcOffBody => 'Włącz NFC w ustawieniach telefonu, aby zapisać naklejkę.';

  @override
  String get nfcOpenSettings => 'Otwórz ustawienia';

  @override
  String get nfcFailTitle => 'Nie udało się zapisać';

  @override
  String get nfcErrLocked => 'Ta naklejka jest zablokowana i nie da się jej zapisać.';

  @override
  String get nfcErrSmall => 'To się nie mieści na tej naklejce. Użyj NTAG213 lub większej.';

  @override
  String get nfcErrLost =>
      'Naklejka poruszyła się przed końcem. Przytrzymaj ją nieruchomo i spróbuj ponownie.';

  @override
  String get nfcErrUnsupported => 'Ta naklejka nie jest obsługiwana. Użyj NTAG213, 215 lub 216.';

  @override
  String get nfcRetry => 'Spróbuj ponownie';

  @override
  String get raceTitle => 'Na tle ostatniej sesji';

  @override
  String raceSince(String date) {
    return 'W porównaniu z $date';
  }

  @override
  String get raceAhead => 'Jesteś do przodu';

  @override
  String get raceBehind => 'Jeszcze gonisz';

  @override
  String get raceEven => 'Łeb w łeb';

  @override
  String get raceToday => 'Dziś';

  @override
  String get raceThen => 'Wtedy';

  @override
  String get raceHint =>
      'Porównywane są tylko te same serie: jeśli zrobiłeś 2, z twoimi pierwszymi 2 z tamtego dnia.';

  @override
  String get placeActiveNow => 'Jesteś tutaj';

  @override
  String get placeTapToUse => 'dotknij, by trenować tutaj';

  @override
  String get intervalDays => 'dni';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target dni';
  }

  @override
  String get toolNameRpe => 'Ciężar wg RPE';

  @override
  String get toolTitleRpe => 'Ciężar wg RPE';

  @override
  String get toolDescRpe => 'Jaki ciężar na wybrany wysiłek';

  @override
  String get toolNameDots => 'Poziom siły';

  @override
  String get toolTitleDots => 'Poziom siły (DOTS)';

  @override
  String get toolDescDots => 'Twoja siła względem masy ciała';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Na $reps powt. przy RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Seria, którą właśnie zrobiłeś';

  @override
  String get rpeGoal => 'Co chcesz zrobić';

  @override
  String rpeOneRmLine(String value) {
    return 'Szacowane 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 to brak siły na kolejne powtórzenie; 8 – zostały dwa.';

  @override
  String get dotsBestLifts => 'Twoje rekordy';

  @override
  String get dotsSquat => 'PRZYSIAD';

  @override
  String get dotsBench => 'WYCISKANIE NA ŁAWCE';

  @override
  String get dotsDeadlift => 'MARTWY CIĄG';

  @override
  String dotsTotalLine(String value) {
    return 'Suma: $value';
  }

  @override
  String get dotsExplain =>
      'Porównuje twoją siłę z każdym, niezależnie od wagi. Użyj najlepszego pojedynczego powtórzenia albo szacowanego 1RM.';

  @override
  String get dotsLevel0 => 'Początkujący';

  @override
  String get dotsLevel1 => 'Średnio zaawansowany';

  @override
  String get dotsLevel2 => 'Zaawansowany';

  @override
  String get dotsLevel3 => 'Bardzo zaawansowany';

  @override
  String get dotsLevel4 => 'Elita';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Punkty Wilksa';

  @override
  String get toolDescWilks => 'Klasyczna punktacja trójboju';

  @override
  String get wilksExplain =>
      'Klasyczny wzór trójboju siłowego. W 2020 zastąpił go DOTS, ale wiele zawodów i rankingów nadal go używa.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Wskaźnik beztłuszczowej masy ciała';

  @override
  String get toolDescFfmi => 'Ile mięśni na twój wzrost';

  @override
  String get ffmiBodyFat => 'TKANKA TŁUSZCZOWA';

  @override
  String ffmiLeanLine(String value) {
    return 'Beztłuszczowa masa ciała: $value';
  }

  @override
  String get ffmiExplain =>
      'Jak BMI, ale bez tłuszczu: liczy tylko beztłuszczową masę ciała. Skorygowany o wzrost, żeby uczciwie porównać wysokich i niskich.';

  @override
  String get ffmiLevel0 => 'Poniżej średniej';

  @override
  String get ffmiLevel1 => 'Średnio';

  @override
  String get ffmiLevel2 => 'Powyżej średniej';

  @override
  String get ffmiLevel3 => 'Doskonale';

  @override
  String get ffmiLevel4 => 'Wyjątkowo';

  @override
  String get rpeEffortLabel => 'Wysiłek (RPE)';

  @override
  String get restRowHint => 'Między seriami, chyba że ćwiczenie ma własną';

  @override
  String get effortRowHint => 'Zapisuj RPE lub RIR przy każdej serii';

  @override
  String get countdownHint => '3, 2, 1 przed pierwszą serią';

  @override
  String get keepScreenOnHint => 'Ekran nie gaśnie podczas treningu';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Rysunek ćwiczenia podczas treningu';

  @override
  String get demoLoopRowHint => 'Czy animacja się powtarza, czy zatrzymuje';

  @override
  String get trainReminderRowHint => 'Przypomnienie w dni treningowe';

  @override
  String get alarmSoundRowHint => 'Co gra po końcu przerwy';

  @override
  String get alarmStyleRowHint => 'Czy dzwoni w trybie cichym';

  @override
  String get recommendedRowHint => 'Ćwiczenia proponowane na ekranie głównym';

  @override
  String get weightStepSetting => 'Krok ciężaru';

  @override
  String get weightStepHint => 'Ile dodają przyciski − i +';

  @override
  String get prBestWorkout => 'Najlepszy trening';

  @override
  String get mergeExercise => 'Scal';

  @override
  String mergeExerciseInto(String name) {
    return 'Scal $name z…';
  }

  @override
  String get mergeExerciseTitle => 'Scalić ćwiczenia?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Cała historia „$from” przejdzie do „$to”. „$from” zostaje w twojej bibliotece. Tego nie można cofnąć.';
  }

  @override
  String get mergedToast => 'Historia scalona';

  @override
  String get nutrition => 'Odżywianie';

  @override
  String get nutritionHomeEmpty => 'Woda, białko i kalorie';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g białka';
  }

  @override
  String get nutritionToday => 'Dziś';

  @override
  String get nutritionYesterday => 'Wczoraj';

  @override
  String get foodAskTitle => 'Tell us a little about you and get your own number';

  @override
  String get foodAskBody => 'A few short questions. Until then you simply see what you ate.';

  @override
  String get foodOwnNumber => 'I know my number';

  @override
  String get foodOwnNumberHint => 'Type the calories you want to aim for';

  @override
  String foodPlanLine(String goal, String energy) {
    return '$goal, $energy';
  }

  @override
  String get foodMore => 'More about this food';

  @override
  String get foodAdded => 'Added. Anything else?';

  @override
  String foodRemoveAdded(String name) {
    return 'Remove $name';
  }

  @override
  String foodUseAmount(String unit) {
    return 'Enter $unit instead';
  }

  @override
  String get unitGrams => 'grams';

  @override
  String get epYouNew => 'A little about you';

  @override
  String get foodUsePortions => 'Count portions instead';

  @override
  String foodOffStyle(String style) {
    return 'Not in your eating style ($style)';
  }

  @override
  String get highTitle => 'That looks high. Is it right?';

  @override
  String get lowTitle => 'That looks low. Is it right?';

  @override
  String typedRange(String low, String high) {
    return 'Please type a number from $low to $high';
  }

  @override
  String get typeNumber => 'Type the number';

  @override
  String waterAdded(String amount) {
    return '$amount of water added';
  }

  @override
  String get waterHold => 'Hold for other amounts';

  @override
  String waterOneMore(String amount) {
    return 'Adds $amount';
  }

  @override
  String get epFillIn => 'Fill in the open lines';

  @override
  String epFoodsPick(int goal) {
    return 'Pick two or three of these. You need about $goal g of protein a day.';
  }

  @override
  String get nutritionGoals => 'Cele dnia';

  @override
  String get kcalLabel => 'KALORIE';

  @override
  String get kcalOver => 'ponad';

  @override
  String get waterLabel => 'WODA';

  @override
  String get waterDone => 'Cel osiągnięty';

  @override
  String get waterCustom => 'Inna ilość';

  @override
  String get glassSize => 'Wielkość szklanki';

  @override
  String get supplementsLabel => 'SUPLEMENTY';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Dotknij, aby dodać, albo + dla własnego.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Nowy suplement';

  @override
  String get supplementNameHint => 'Kreatyna, witamina D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get removeSupplementBody => 'Dni, w które go odhaczyłeś, znikną razem z nim.';

  @override
  String get suppCreatine => 'Kreatyna';

  @override
  String get suppVitaminD => 'Witamina D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnez';

  @override
  String get suppMultivitamin => 'Multiwitamina';

  @override
  String get suppCaffeine => 'Kofeina';

  @override
  String get myFoods => 'Moje produkty';

  @override
  String get newFood => 'Nowy produkt';

  @override
  String get editFood => 'Edytuj produkt';

  @override
  String get foodNameHint => 'Odżywka białkowa, płatki owsiane, chleb…';

  @override
  String get servingLabel => 'PORCJA';

  @override
  String get servingHint => '1 miarka · 30 g';

  @override
  String get perServing => 'NA PORCJĘ';

  @override
  String get servingsLabel => 'Porcje';

  @override
  String get foodPhotoHint => 'Na jednolitym tle zamienia się w naklejkę.';

  @override
  String get cutoutWorking => 'Wycinanie…';

  @override
  String get cutoutTry => 'Wytnij';

  @override
  String get cutoutKeep => 'Całe zdjęcie';

  @override
  String deleteFoodTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get deleteFoodBody => 'Zniknie z twoich produktów. To, co już zapisałeś, zostaje.';

  @override
  String get mealBreakfast => 'Śniadanie';

  @override
  String get mealLunch => 'Obiad';

  @override
  String get mealDinner => 'Kolacja';

  @override
  String get mealSnacks => 'Przekąski';

  @override
  String get nothingLogged => 'Jeszcze nic nie zapisano.';

  @override
  String addToMeal(String meal) {
    return 'Dodaj: $meal';
  }

  @override
  String get quickAdd => 'Szybkie dodanie';

  @override
  String get quickAddHint => 'Same liczby, bez zapisywania produktu.';

  @override
  String get quickAddName => 'Co to było? (opcjonalnie)';

  @override
  String get logFood => 'Dodaj';

  @override
  String loggedToast(String meal) {
    return 'Dodano: $meal';
  }

  @override
  String get entryRemoved => 'Usunięto';

  @override
  String get goalsFromProfile => 'Oblicz z mojego profilu';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint => 'Kalorie z twojego profilu, 1,8 g białka i 35 ml wody na kg masy ciała.';

  @override
  String goalsFromProfileWhy(String g) {
    return 'Calories, $g g of protein and 35 ml of water per kg of body weight, worked out from your profile.';
  }

  @override
  String get goalsFromPlanWhy => 'Brings back the numbers of My plan.';

  @override
  String get epTitle => 'My plan';

  @override
  String get epCardTitle => 'Make a plan for your goal';

  @override
  String get epCardBody => 'A few questions, then daily calories and protein that fit you.';

  @override
  String get epCardStart => 'Start';

  @override
  String get epCardHide => 'Hide this card';

  @override
  String get epCardReview => 'Your plan has a suggestion';

  @override
  String get epCardReviewBody => 'A small change to your daily target. Take a look when you like.';

  @override
  String get epRowNone => 'Answer a few questions and get your numbers';

  @override
  String get epRowHabits => 'Habits first, no strict numbers';

  @override
  String get epOnboarding => 'Finish and make my food plan';

  @override
  String epStep(int n, int all) {
    return 'Step $n of $all';
  }

  @override
  String get epNext => 'Next';

  @override
  String get epSeePlan => 'See my plan';

  @override
  String get epGoalQ => 'What would you like most?';

  @override
  String get epGoalWhy => 'You can change this any time.';

  @override
  String get epGoalLose => 'Lose fat';

  @override
  String get epGoalLoseHint => 'Slowly, while keeping your strength';

  @override
  String get epGoalMuscle => 'Build muscle';

  @override
  String get epGoalMuscleHint => 'A little more food, enough protein and training';

  @override
  String get epGoalGain => 'Gain weight';

  @override
  String get epGoalGainHint => 'A steady climb with enough food';

  @override
  String get epGoalRecomp => 'Lose fat and build muscle';

  @override
  String get epGoalRecompHint => 'Weight stays close to now while your body changes';

  @override
  String get epGoalHealthy => 'Stay healthy';

  @override
  String get epGoalHealthyHint => 'Keep your weight and eat well';

  @override
  String get epYouQ => 'Is this right?';

  @override
  String get epYouWhy => 'These set how much energy your body uses. Tap a line to change it.';

  @override
  String get epBodyFat => 'Body fat';

  @override
  String get epBodyFatNone => 'Not sure';

  @override
  String get epBodyFatHint => 'Only if you have measured it. It makes the estimate closer.';

  @override
  String get epBodyFatClear => 'I don\'t know';

  @override
  String get epMoveQ => 'How do you spend most days?';

  @override
  String get epMoveWhy => 'Leave training out. We ask about that next.';

  @override
  String get epMoveSitting => 'Mostly sitting';

  @override
  String get epMoveSittingHint => 'Desk work, study, driving';

  @override
  String get epMoveLight => 'Some walking';

  @override
  String get epMoveLightHint => 'Errands, housework, a walk most days';

  @override
  String get epMoveFeet => 'On my feet';

  @override
  String get epMoveFeetHint => 'Teaching, shop work, nursing';

  @override
  String get epMoveHeavy => 'Hard physical work';

  @override
  String get epMoveHeavyHint => 'Farm, building site, loading';

  @override
  String get epTrainQ => 'How often do you train?';

  @override
  String get epTrainWhy => 'Count what you really do in most weeks.';

  @override
  String get epTrainLog => 'Filled in from your last four weeks.';

  @override
  String epTrainTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n times a week',
      one: 'Once a week',
      zero: 'No training yet',
    );
    return '$_temp0';
  }

  @override
  String get epYearsQ => 'How long have you lifted weights?';

  @override
  String get epYearsWhy => 'Muscle comes faster in the beginning, so the plan fits that.';

  @override
  String get epYearsFresh => 'Less than 6 months';

  @override
  String get epYearsSome => '6 months to 3 years';

  @override
  String get epYearsLong => 'More than 3 years';

  @override
  String get epTargetQ => 'Is there a weight you have in mind?';

  @override
  String get epTargetWhy => 'It is fine to leave this open.';

  @override
  String get epTargetNone => 'No target, just start';

  @override
  String get epTargetPick => 'Pick a weight';

  @override
  String epTargetLow(String kg) {
    return '$kg is the lowest target here for your height.';
  }

  @override
  String get epTargetNoRoom =>
      'You are already near the low end for your height, so the plan will keep your weight steady.';

  @override
  String get epStyleQ => 'What do you eat?';

  @override
  String get epStyleWhy => 'So the food ideas suit you.';

  @override
  String get epStyleAnything => 'Anything';

  @override
  String get epStyleVegetarian => 'Vegetarian';

  @override
  String get epStyleEggs => 'Eggs, but no meat';

  @override
  String get epStyleVegan => 'Vegan';

  @override
  String get epStyleJain => 'Jain';

  @override
  String get epHealthQ => 'Does any of this fit you?';

  @override
  String get epHealthWhy =>
      'It keeps the plan safe. Your answer stays on this phone, is not in backups, and you can delete it.';

  @override
  String get epFactPregnant => 'Pregnant or breastfeeding';

  @override
  String get epFactEating => 'An eating disorder, now or in the past';

  @override
  String get epFactDiabetes => 'Diabetes';

  @override
  String get epFactKidney => 'Kidney disease';

  @override
  String get epFactHeart => 'Heart disease';

  @override
  String get epFactPressure => 'High blood pressure or regular medicines';

  @override
  String get epFactNone => 'None of these';

  @override
  String get epFactUnsaid => 'Prefer not to say';

  @override
  String get epPickOne => 'Pick one to go on';

  @override
  String get epResultQ => 'Your plan';

  @override
  String epUses(String energy) {
    return 'Your body uses about $energy a day.';
  }

  @override
  String epUsesHow(String rest, String move, String train) {
    return 'At rest about $rest. Your days add $move, and training adds $train when spread over the week.';
  }

  @override
  String get epUsesFat => 'Worked out with your body fat.';

  @override
  String get epPaceGentle => 'Gentle';

  @override
  String get epPaceSteady => 'Steady';

  @override
  String get epPaceFaster => 'Faster';

  @override
  String get epHold => 'Keep steady';

  @override
  String get epBest => 'Suggested';

  @override
  String epPerDay(String energy) {
    return '$energy a day';
  }

  @override
  String epWeeklyLoss(String kg) {
    return 'About $kg less a week';
  }

  @override
  String epWeeklyGain(String kg) {
    return 'About $kg more a week';
  }

  @override
  String get epWeeklySame => 'Weight stays about the same';

  @override
  String epReach(String kg, String from, String to) {
    return '$kg around $from to $to';
  }

  @override
  String epReachLong(String kg, int n) {
    return '$kg takes more than $n months';
  }

  @override
  String epReachOpen(String kg, String from) {
    return '$kg from $from, maybe later';
  }

  @override
  String get epWhyBestLose => 'Steady is easier to keep up than fast, and it protects your muscle.';

  @override
  String get epWhyBestGentle => 'A small change suits you best right now, and small changes last.';

  @override
  String get epWhyBestGain => 'Enough extra to grow, not so much that most of it becomes fat.';

  @override
  String get epWhyBestRecomp => 'A touch under what you use, with plenty of protein.';

  @override
  String get epWhyBestHold => 'Eating about what you use keeps your weight where it is.';

  @override
  String get epAdjust => 'Your day in numbers';

  @override
  String get epAdjustHint => 'Change anything you like. We stay inside safe limits.';

  @override
  String epWhyKcalLess(String energy) {
    return '$energy less than your body uses.';
  }

  @override
  String epWhyKcalMore(String energy) {
    return '$energy more than your body uses.';
  }

  @override
  String get epWhyKcalSame => 'About what your body uses.';

  @override
  String epWhyProtein(String g) {
    return '$g g per kg of body weight. It keeps you full and looks after your muscle.';
  }

  @override
  String epWhyProteinRef(String g, String kg) {
    return '$g g per kg, counted on $kg, because extra body fat needs little protein.';
  }

  @override
  String get epWhyProteinKidney => 'Kept low because of your kidneys. Your doctor\'s number comes first.';

  @override
  String get epWhyFat => 'Your body needs some fat for hormones and vitamins.';

  @override
  String get epWhyCarbs => 'The rest of your energy, and fuel for training.';

  @override
  String get epWhyFiber => 'About 14 g for every 1,000 kcal. Good for digestion and feeling full.';

  @override
  String get epWhyWater => 'About 35 ml per kg. Drink more when it is hot or you sweat.';

  @override
  String get epWaterAsk => 'Ask your doctor how much to drink. We leave your water goal as it is.';

  @override
  String get epEstimate =>
      'This is an estimate, not medical advice. Real needs can differ by 10 percent or more, so the plan checks itself against your weight.';

  @override
  String get epBurnedOff =>
      'Training is already counted in these numbers, so adding burned calories will be switched off.';

  @override
  String get epRestOff => 'One target for every day replaces your separate rest day goals.';

  @override
  String get epUse => 'Use this plan';

  @override
  String get epUsed => 'Your plan is set';

  @override
  String get epNoteMinor =>
      'You are still growing, so there are no calorie cuts here. Good habits do more for you. If weight is on your mind, a parent and a doctor can help.';

  @override
  String get epNotePregnant =>
      'Your body needs extra energy and care now, so there are no calorie cuts here. Your doctor or midwife can tell you what fits.';

  @override
  String get epNoteFromCycle => 'This comes from your answer on the Cycle page.';

  @override
  String get epNoteEating =>
      'Thank you for telling us. Counting can be hard after an eating disorder, so this plan has habits and no numbers. A doctor or dietitian you trust is the best guide.';

  @override
  String get epNoteUnderweight =>
      'Your weight is on the low side for your height, so this plan does not cut calories. Gaining a little may help you feel stronger. A doctor or dietitian can check with you.';

  @override
  String get epNoteUnsaid =>
      'You chose not to answer the health question, so this plan does not cut calories. You can answer any time to see more.';

  @override
  String get epNoteDiabetes =>
      'Food changes can change your blood sugar and how your medicine works. Please talk with your doctor before you start.';

  @override
  String get epNoteKidney =>
      'Protein, salt and drinks matter with kidney disease. Please go by your doctor or dietitian before these numbers.';

  @override
  String get epNoteHeart =>
      'Please show this plan to your doctor before you start, also for how much to drink and how hard to train.';

  @override
  String get epNotePressure =>
      'Please talk with your doctor before you change how you eat or train. Ask about your medicines too.';

  @override
  String get epNoteOlder =>
      'After 65, keeping muscle matters most. Eat protein at each meal, train your strength, and talk with your doctor before losing weight.';

  @override
  String get epNoteLowRoom =>
      'You are already near the low end for your height, so this plan keeps your weight steady.';

  @override
  String epNoteAtFloor(String energy) {
    return 'We do not go below $energy a day. Walking more is a kinder way to speed up than eating less.';
  }

  @override
  String epNoteTargetRaised(String kg) {
    return 'Your target was moved to $kg, the lowest one here for your height.';
  }

  @override
  String get epNoteNeedsTraining =>
      'Muscle needs a reason to grow. Two or three strength days a week make this work.';

  @override
  String get epNoteLongRoad =>
      'This is a long road, and that is fine. Think in steps of a few months and take breaks at a steady weight.';

  @override
  String get epNoteRecompSlow => 'The scale may hardly move. Watch your waist, your photos and your lifts.';

  @override
  String get epHabitsTitle => 'Habits first';

  @override
  String get epHabitsBody => 'No strict numbers. Pick one or two and let them grow.';

  @override
  String get epHabitMeals => 'Eat at regular times, about three meals and a snack';

  @override
  String get epHabitProtein => 'Have some protein at each meal';

  @override
  String get epHabitPlants => 'Add a fruit or a vegetable to every meal';

  @override
  String get epHabitMove => 'Move in a way you enjoy on most days';

  @override
  String get epHabitSleep => 'Sleep enough and drink when you are thirsty';

  @override
  String get epHideNumbers => 'Hide calories and weight in the app';

  @override
  String get epHideNumbersHint => 'You can bring them back with the sliders button on Food.';

  @override
  String get epToday => 'Your target today';

  @override
  String epEditedNote(String energy) {
    return 'You changed the numbers by hand. The plan says $energy.';
  }

  @override
  String get epUsePlanNumbers => 'Use the plan\'s numbers';

  @override
  String get epWhyTitle => 'Why these numbers';

  @override
  String get epBurnedOn =>
      'Adding burned calories is on. Training is already in your target, so it counts twice.';

  @override
  String get epBurnedFix => 'Turn it off';

  @override
  String get epBurnedHint => 'Your plan already includes training, so leave this off.';

  @override
  String get epTrainingIn =>
      'Training is already counted and spread over the week, so you do not need to add it.';

  @override
  String get epTrendTitle => 'Expected and real weight';

  @override
  String get epExpected => 'Expected';

  @override
  String get epActual => 'You';

  @override
  String get epTrendEmpty => 'Weigh in two or three times a week. After two weeks you can see how it goes.';

  @override
  String get epWeighIn => 'Add weight';

  @override
  String get epCheckTitle => 'How it is going';

  @override
  String epCheckEarly(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Give it $n more days before judging. Weight jumps around from day to day.',
      one: 'Give it one more day before judging.',
    );
    return '$_temp0';
  }

  @override
  String get epCheckNeed => 'To compare, we need at least four weigh-ins over ten days or more.';

  @override
  String get epCheckOn => 'You are moving about as planned. Keep going like this.';

  @override
  String epCheckPace(String expected, String actual) {
    return 'Expected $expected a week, real $actual a week.';
  }

  @override
  String epCheckLess(String energy) {
    return 'Your body seems to use a bit less than we guessed. We suggest $energy a day from now on.';
  }

  @override
  String epCheckMore(String energy) {
    return 'Your body seems to use a bit more than we guessed. We suggest $energy a day from now on.';
  }

  @override
  String get epCheckNoLogs => 'There are few food logs, so this goes by weight alone.';

  @override
  String epCheckGap(String logged, String target) {
    return 'You logged about $logged a day and the target is $target. The numbers may be fine as they are, so we would not change them yet.';
  }

  @override
  String get epCheckFloor =>
      'Progress is slower than planned, and eating less would go under the safe limit. A few more walks, or a week or two at a steady weight, are better next steps.';

  @override
  String epCheckLow(String energy) {
    return 'Your target is below what we would suggest for you now. $energy a day would keep your weight steady.';
  }

  @override
  String get epCheckReached =>
      'You reached the weight you had in mind. A plan that keeps it steady is a good next step.';

  @override
  String get epCheckHabits => 'Nothing to measure here. How you feel is a good sign too.';

  @override
  String get epAccept => 'Change it';

  @override
  String get epNotNow => 'Not now';

  @override
  String get epNextPlan => 'Make the next plan';

  @override
  String get epAccepted => 'Target changed';

  @override
  String get epFoodsTitle => 'Protein ideas';

  @override
  String get epFoodsAbout => 'Portions are a guide.';

  @override
  String get epFoodsJain => 'Cook without onion, garlic and other roots.';

  @override
  String epFoodLine(String amount, String energy) {
    return '$amount, $energy';
  }

  @override
  String get epChange => 'Change my answers';

  @override
  String get epForget => 'Delete my health answers';

  @override
  String get epForgetHint => 'They are only on this phone';

  @override
  String get epForgetBody => 'The app will not suggest eating less until you answer again.';

  @override
  String get epForgot => 'Health answers deleted';

  @override
  String get epDelete => 'Delete this plan';

  @override
  String get epDeleteBody => 'Your food goals stay as they are until you change them.';

  @override
  String get kcalEaten => 'Zjedzone';

  @override
  String get kcalRemaining => 'Zostało';

  @override
  String waterTapHint(String amount) {
    return 'Dotknij szklanki: + $amount';
  }

  @override
  String get shakeEmpty => 'Dotknij, aby wybrać swój shake';

  @override
  String shakeTapHint(String name) {
    return 'Dotknij: + $name';
  }

  @override
  String get shakePick => 'Twój shake';

  @override
  String get shakePickHint => 'Dotknij szklanki i zapisze się za jednym razem.';

  @override
  String get proteinLetter => 'B';

  @override
  String get carbsLetter => 'W';

  @override
  String get fatLetter => 'T';

  @override
  String get addBurnedLabel => 'Dodaj spalone kalorie';

  @override
  String get addBurnedHint => 'Spalone kalorie liczone są z czasu treningu i masy ciała.';

  @override
  String get amountLabel => 'Ilość';

  @override
  String amountIn(String unit) {
    return 'Ilość ($unit)';
  }

  @override
  String get bodyweightLabel => 'Waga';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Skopiowano $count produktów',
      few: 'Skopiowano $count produkty',
      one: 'Skopiowano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'To, co już zapisałeś, zostaje bez zmian.';

  @override
  String get fiberLabel => 'Błonnik';

  @override
  String get sugarLabel => 'Cukier';

  @override
  String get sodiumLabel => 'Sód';

  @override
  String get foodDatabase => 'Baza produktów';

  @override
  String get kcalBurned => 'Spalone';

  @override
  String get mealOptions => 'Opcje posiłku';

  @override
  String get moreNutrients => 'Błonnik, cukier i sód';

  @override
  String ofGoal(String goal, String unit) {
    return 'z $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'na 100 $unit';
  }

  @override
  String get perServingShort => 'na porcję';

  @override
  String get foodCategory => 'KATEGORIA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sztuk',
      few: '$count sztuki',
      one: '1 sztuka',
    );
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plastrów',
      few: '$count plastry',
      one: '1 plaster',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miarek',
      few: '$count miarki',
      one: '1 miarka',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count łyżek',
      few: '$count łyżki',
      one: '1 łyżka',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count łyżeczek',
      few: '$count łyżeczki',
      one: '1 łyżeczka',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kubków',
      few: '$count kubki',
      one: '1 kubek',
    );
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count szklanek',
      few: '$count szklanki',
      one: '1 szklanka',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Ostatnie';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count produktów',
      few: '$count produkty',
      one: '1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Zmień nazwę';

  @override
  String get repeatFrom => 'Powtórz z';

  @override
  String get repeatNone => 'W inne dni nic jeszcze nie zapisano w tym posiłku.';

  @override
  String get restDayGoals => 'Inne cele w dni odpoczynku';

  @override
  String get trainingDays => 'Dni treningowe';

  @override
  String get restDays => 'Dni odpoczynku';

  @override
  String get trainingDay => 'Dzień treningowy';

  @override
  String get saveAsMeal => 'Zapisz jako posiłek';

  @override
  String get savedMealNameHint => 'np. Zwykłe śniadanie';

  @override
  String get savedMealToast => 'Posiłek zapisany';

  @override
  String get savedMeals => 'Zapisane posiłki';

  @override
  String get searchFoodsHint => 'Szukaj produktów';

  @override
  String get searchFoodsEmpty => 'Szukaj wśród ponad 500 produktów ze zdjęciem albo dodaj własne.';

  @override
  String searchFoodsNone(String query) {
    return 'Nic dla „$query”. Dodaj to jako własny produkt.';
  }

  @override
  String get servingWeight => 'GRAMY';

  @override
  String get weekAverage => 'Ten tydzień';

  @override
  String get weekAvgEnergy => 'Średnio dziennie';

  @override
  String get weekAvgProtein => 'Białko dziennie';

  @override
  String get weekEnergyOnTarget => 'Kalorie w celu';

  @override
  String get weekProteinOnTarget => 'Białko w celu';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g białka dziennie';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met z $days dni w celu';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dni zapisanych',
      few: '$count dni zapisane',
      one: '1 dzień zapisany',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Jeszcze nic nie zapisano';

  @override
  String get weekOnTargetHint => 'W celu: kalorie w granicach 10 % celu i co najmniej 90 % białka.';

  @override
  String get weightGoalLabel => 'Waga docelowa';

  @override
  String weightGoalTitle(String unit) {
    return 'Waga docelowa ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Cel $weight';
  }

  @override
  String get weightGoalNone => 'Przytrzymaj, aby ustawić cel';

  @override
  String get limTitle => 'About this goal';

  @override
  String limFloor(String energy) {
    return 'We do not go below $energy a day, so that is your goal now.';
  }

  @override
  String limFloorLine(String energy) {
    return 'We do not go below $energy a day.';
  }

  @override
  String get limGrowing => 'You are still growing, so there are no calorie cuts here.';

  @override
  String limGrowingGoal(String energy) {
    return 'You are still growing, so there are no calorie cuts here. Your body uses about $energy a day, so that is your goal now.';
  }

  @override
  String limHold(String energy) {
    return 'This is not a time to eat less than your body uses. That is about $energy a day, so that is your goal now.';
  }

  @override
  String limHoldLine(String energy) {
    return 'This is not a time to eat less than your body uses, about $energy a day.';
  }

  @override
  String get limQuiet => 'Your food goal was very low, so we raised it.';

  @override
  String get limGone =>
      'You are still growing, so we took your calorie goal away. My plan helps with good habits instead.';

  @override
  String get limWeightGrown => 'Goal weights are for adults. You can still log your weight.';

  @override
  String get limWeightGone =>
      'Goal weights are for adults, so we took yours away. You can still log your weight.';

  @override
  String get limWeightRest => 'There is no goal weight for now. You can still log your weight.';

  @override
  String limWeightLow(String kg) {
    return 'Your goal weight was below the healthy range for your height. It is now $kg.';
  }

  @override
  String get limWeightHeight =>
      'Add your height in your profile first. Then the app can check that a goal weight is healthy for you.';

  @override
  String get limFastTitle => 'First, your birthday';

  @override
  String get limFastAge => 'Fasting here is for adults only.';

  @override
  String get limFastMinor => 'Fasting is for adults, so it is not part of your app.';

  @override
  String get weightGoalReached => 'Cel osiągnięty';

  @override
  String weightToLose(String weight) {
    return '$weight do zrzucenia';
  }

  @override
  String weightToGain(String weight) {
    return '$weight do przybrania';
  }

  @override
  String get aminoHis => 'histydyna';

  @override
  String get aminoIle => 'izoleucyna';

  @override
  String get aminoLeu => 'leucyna';

  @override
  String get aminoLys => 'lizyna';

  @override
  String get aminoSaa => 'metionina';

  @override
  String get aminoAaa => 'fenyloalanina';

  @override
  String get aminoThr => 'treonina';

  @override
  String get aminoTrp => 'tryptofan';

  @override
  String get aminoVal => 'walina';

  @override
  String get animalProtein => 'Białko zwierzęce';

  @override
  String get proteinQuality => 'Jakość białka';

  @override
  String get qualityComplete => 'Pełne';

  @override
  String get qualityAlmost => 'Prawie pełne';

  @override
  String get qualityIncomplete => 'Niepełne';

  @override
  String get qualityNoData => 'Brak danych';

  @override
  String get qualityNoDataHint => 'Zapisuj produkty z bazy, aby zobaczyć swoje aminokwasy.';

  @override
  String get qualityAllCovered => 'Pokrywasz wszystkie dziewięć aminokwasów egzogennych.';

  @override
  String qualityLimiting(String amino) {
    return 'Brakuje ci: $amino. Połącz z produktami, które jej dużo mają.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Liczone na $pct % twojego białka: własne produkty nie mają danych o aminokwasach.';
  }

  @override
  String get fatTypes => 'Rodzaje tłuszczów';

  @override
  String get fatSaturated => 'Nasycone';

  @override
  String get fatMono => 'Jednonienas.';

  @override
  String get fatPoly => 'Wielonienas.';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Nasycone $grams g z maks. $limit g (10 % kalorii)';
  }

  @override
  String get sugarSodium => 'Cukier i sód';

  @override
  String get shakeCard => 'Shake białkowy';

  @override
  String get mealOther => 'Posiłek';

  @override
  String get mealAdd => 'Dodaj posiłek';

  @override
  String get mealAddHint => 'np. Przed treningiem';

  @override
  String get mealsOfDay => 'Posiłki dnia';

  @override
  String get mealsHint => 'Twórz ile chcesz. Usunięcie posiłku przenosi jego zawartość do tego wyżej.';

  @override
  String get trackersTitle => 'Dostosuj';

  @override
  String get trackersHint => 'Zostaw tylko to, co chcesz śledzić.';

  @override
  String get trackersDaily => 'Podsumowanie dnia';

  @override
  String get trackersDetail => 'Szczegóły';

  @override
  String get trackersCards => 'Karty';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nowa partia';

  @override
  String get prepNew => 'Nowa partia';

  @override
  String get prepEdit => 'Edytuj partię';

  @override
  String get prepHint => 'Zapisz cały garnek raz i jedz go po kawałku.';

  @override
  String get prepEmpty =>
      'Gotowałeś na kilka dni? Zapisz raz, a potem podawaj tylko, ile zjadłeś z tego, co zostało.';

  @override
  String get prepNameHint => 'np. Kurczak z ryżem';

  @override
  String get prepDefaultName => 'Partia';

  @override
  String get prepIngredients => 'Składniki';

  @override
  String get prepAddIngredient => 'Dodaj składnik';

  @override
  String get prepCookedWeight => 'WAGA PO UGOTOWANIU';

  @override
  String prepCookedHint(String grams) {
    return 'Zważ garnek po ugotowaniu, żeby liczby były dokładne. Puste = łączna waga surowa ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Podaj wagę po ugotowaniu: niektóre składniki nie mają gramów.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Zostało $left z $total';
  }

  @override
  String get prepOfWhatsLeft => '% tego, co zostało';

  @override
  String get prepAll => 'Wszystko';

  @override
  String prepLogAmount(String grams) {
    return 'Zapisz $grams';
  }

  @override
  String get prepWeighLeft => 'Zważ resztę';

  @override
  String get prepFinished => 'Ta partia się skończyła.';

  @override
  String get approxValues => 'Przybliżone';

  @override
  String get editValues => 'Edytuj wartości';

  @override
  String get editValuesHint =>
      'Zmienia tylko ten wpis. Aby poprawić produkt na przyszłość, edytuj go w Moich produktach.';

  @override
  String get editLibraryHint => 'Zapisze się jako twój produkt, z tym samym zdjęciem';

  @override
  String per100Line(String energy, String unit) {
    return '$energy na 100 $unit';
  }

  @override
  String get rawLabel => 'Surowe';

  @override
  String get cookedLabel => 'Ugotowane';

  @override
  String get rawHint => 'Waga przed gotowaniem';

  @override
  String cookedHint(String factor) {
    return 'Waga po ugotowaniu (×$factor wagi surowej)';
  }

  @override
  String get servingsUnit => 'porcje';

  @override
  String logAmount(String energy) {
    return 'Zapisz · $energy';
  }

  @override
  String get catFruit => 'Owoce';

  @override
  String get catVeg => 'Warzywa';

  @override
  String get catMeat => 'Mięso';

  @override
  String get catFish => 'Ryby';

  @override
  String get catEgg => 'Jajka';

  @override
  String get catDairy => 'Nabiał';

  @override
  String get catGrain => 'Zboża';

  @override
  String get catBakery => 'Pieczywo';

  @override
  String get catLegume => 'Strączki';

  @override
  String get catNut => 'Orzechy';

  @override
  String get catOil => 'Oleje';

  @override
  String get catPantry => 'Spiżarnia';

  @override
  String get catDrink => 'Napoje';

  @override
  String get catSauce => 'Sosy';

  @override
  String get catSpice => 'Przyprawy';

  @override
  String get searchFoodsPrompt => 'Co zjadłeś?';

  @override
  String mealLineHint(String example) {
    return 'Or type the whole meal: $example';
  }

  @override
  String plateUsual(String meal) {
    return 'Your usual $meal?';
  }

  @override
  String plateNotYet(String foods) {
    return 'Not logged yet. $foods';
  }

  @override
  String plateWhy(int n) {
    return 'You had this on $n of the last 7 days.';
  }

  @override
  String get plateWhyPlan => 'This is what your plan says.';

  @override
  String plateFromPlan(String meal) {
    return '$meal from your plan?';
  }

  @override
  String get plateSame => 'Yes, same again';

  @override
  String get plateLogPlan => 'Yes, log it';

  @override
  String get plateNotToday => 'Not today';

  @override
  String get plateElse => 'Something else';

  @override
  String plateAsk(String meal) {
    return 'What did you have for $meal?';
  }

  @override
  String get plateFasting => 'You are fasting';

  @override
  String plateFastingLine(String time) {
    return 'Since $time. The plate can wait.';
  }

  @override
  String get plateMore => 'Add more';

  @override
  String get plateOn => 'On your plate';

  @override
  String get plateAddFood => 'Add a food';

  @override
  String plateAddFoodTo(String name) {
    return 'Add a food to $name';
  }

  @override
  String plateInto(String name) {
    return 'What you pick goes into $name';
  }

  @override
  String get plateIntoHint => 'Type a food, for example curd.';

  @override
  String plateOnSaid(String foods) {
    return 'On your plate: $foods';
  }

  @override
  String get plateClear => 'Clear';

  @override
  String get plateCleared => 'Plate cleared';

  @override
  String plateLogMeal(String meal) {
    return 'Log $meal';
  }

  @override
  String plateSaveMeal(String meal) {
    return 'Save $meal';
  }

  @override
  String plateWithEnergy(String what, String energy) {
    return '$what, $energy';
  }

  @override
  String get platePut => 'Put on the plate';

  @override
  String plateLess(String name) {
    return 'Less $name';
  }

  @override
  String plateMoreOf(String name) {
    return 'More $name';
  }

  @override
  String get plateWhole => 'Whole meal';

  @override
  String plateInside(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foods inside',
      one: '1 food inside',
    );
    return '$_temp0';
  }

  @override
  String get plateSaveThis => 'Save this as a meal';

  @override
  String plateAllMeals(int n) {
    return 'All $n saved meals';
  }

  @override
  String get plateFewMeals => 'Show fewer';

  @override
  String get plateNotIn => 'Not in the list?';

  @override
  String get plateNotInHint => 'New food, only calories, a photo, another day';

  @override
  String get plateNotInHintBare => 'New food, a photo, another day';

  @override
  String get plateBrowse => 'Look through all foods';

  @override
  String get plateBrowseHint => 'Fruit, vegetables, dishes, your own foods';

  @override
  String get plateBrowseBack => 'Back to the plate';

  @override
  String get plateOnlyCalories => 'Only calories';

  @override
  String get plateOnlyCaloriesHint => 'For when you know the number, not the food';

  @override
  String get plateNewFoodHint => 'Type the numbers from the pack or the menu';

  @override
  String get plateMemoHint => 'Remember the meal without counting it';

  @override
  String plateDiffers(String name) {
    return '$name is different from the saved one';
  }

  @override
  String plateKeepTitle(String name) {
    return 'You changed $name';
  }

  @override
  String get plateToday => 'Just today';

  @override
  String get plateThisTime => 'Just this time';

  @override
  String get plateTodayHint => 'The saved meal stays as it is.';

  @override
  String get plateUpdate => 'Update the saved meal';

  @override
  String get plateUpdateHint => 'It comes like this next time.';

  @override
  String get plateCopyNew => 'Save as a new meal';

  @override
  String get plateCopyNewHint => 'You keep both.';

  @override
  String plateNamed(String name) {
    return 'New meal: $name';
  }

  @override
  String get plateKept => 'Your plate is kept. Not logged yet';

  @override
  String plateGoOn(String meal) {
    return 'Go on with $meal';
  }

  @override
  String plateGoOnHint(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foods are waiting. They are not logged yet.',
      one: '1 food is waiting. It is not logged yet.',
    );
    return '$_temp0';
  }

  @override
  String get plateChangeFirst => 'Change it first';

  @override
  String get plateTabEmpty => 'empty';

  @override
  String get plateHint => 'Tap the plate or the yellow button.';

  @override
  String plateEdit(String meal) {
    return 'Change $meal';
  }

  @override
  String plateEdited(String meal) {
    return '$meal changed';
  }

  @override
  String get plateEditDish => 'Change what was in it';

  @override
  String get savedMealEdit => 'Edit the saved meal';

  @override
  String savedMealOpen(String name) {
    return 'Open $name';
  }

  @override
  String plateAdd(String meal) {
    return 'Add one more food to $meal';
  }

  @override
  String plateRest(int n) {
    return '$n more foods. Show all';
  }

  @override
  String plateMealsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n meals logged',
      one: '1 meal logged',
    );
    return '$_temp0';
  }

  @override
  String plateLeft(String amount) {
    return '$amount left';
  }

  @override
  String plateLeftMost(String amount) {
    return '$amount left at most';
  }

  @override
  String plateOver(String amount) {
    return '$amount over';
  }

  @override
  String plateEaten(String amount) {
    return '$amount eaten';
  }

  @override
  String plateOf(String goal) {
    return 'of $goal';
  }

  @override
  String plateGrams(String n, int goal) {
    return '$n of $goal g';
  }

  @override
  String get plateDayNumbers => 'Numbers of the day';

  @override
  String plateDay(String day) {
    return '$day. Choose a day';
  }

  @override
  String get plateMenu => 'More for this day';

  @override
  String get plateCopyDay => 'Copy a meal from another day';

  @override
  String get plateCustom => 'What this page shows';

  @override
  String get plateOften => 'Often';

  @override
  String get plateFastFoods => 'Fruits and fasting food';

  @override
  String get fuelTitle => 'Fuel for your run';

  @override
  String get fuelTitleCare => 'Your run day';

  @override
  String fuelRunAt(String run, String time) {
    return '$run at $time';
  }

  @override
  String fuelRunToday(String run) {
    return '$run today';
  }

  @override
  String fuelNext(String time) {
    return 'Next, $time';
  }

  @override
  String get fuelNow => 'Next';

  @override
  String get fuelSnackWord => 'Snack';

  @override
  String get fuelRunWord => 'Run';

  @override
  String get fuelSnackTitle => 'A light snack';

  @override
  String get fuelSnackBody =>
      '1 to 2 hours before a run, for example a banana or toast, says the British health service (NHS).';

  @override
  String get fuelSnackAdd => 'Add a banana';

  @override
  String get fuelElse => 'Something else';

  @override
  String get fuelSame => 'Same again';

  @override
  String get fuelSnackClose => 'No snack tip today';

  @override
  String get fuelSnackGone => 'No snack tip today.';

  @override
  String fuelMealAdd(String meal) {
    return 'Add $meal';
  }

  @override
  String get fuelGo => 'Go to the run';

  @override
  String get fuelGoBody => 'Everything before it is done.';

  @override
  String get fuelTimeAsk => 'When do you run today?';

  @override
  String get fuelTimeAskBody => 'Then this page shows meals and run in order.';

  @override
  String get fuelTimePick => 'Set the time';

  @override
  String fuelTimeChange(String time) {
    return 'Run at $time. Change the time';
  }

  @override
  String get fuelShow => 'Show meals and run in order';

  @override
  String fuelStopDone(String meal, String time) {
    return '$meal, $time, logged';
  }

  @override
  String fuelStopOpen(String meal, String time) {
    return '$meal, usually $time';
  }

  @override
  String get mealLineExample => '2 roti, 1 katori dal, curd';

  @override
  String mealLineAddTo(String meal, String day) {
    return 'Add to $meal, $day';
  }

  @override
  String mealLineAddAll(String foods) {
    return 'Add all: $foods';
  }

  @override
  String mealLineAdd(String foods) {
    return 'Add: $foods';
  }

  @override
  String get mealLineRowHint => 'Check the list before it is saved';

  @override
  String mealLineLog(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Log $count foods',
      one: 'Log 1 food',
    );
    return '$_temp0';
  }

  @override
  String get mealLineUnsure => 'Is this right?';

  @override
  String get mealLineChange => 'Change';

  @override
  String mealLineNotFound(String words) {
    return 'Not found: $words';
  }

  @override
  String get mealLineSearch => 'Search';

  @override
  String mealLineLeftOut(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not found, so they are left out',
      one: '1 not found, so it is left out',
    );
    return '$_temp0';
  }

  @override
  String get mealLineDay => 'Day';

  @override
  String get mealLinePickDay => 'Pick a date';

  @override
  String mealLineProtein(String grams) {
    return '$grams g protein';
  }

  @override
  String get mealLineForget => 'Forget my food choices';

  @override
  String get mealLineForgetHint => 'Typed meals go back to the usual matches.';

  @override
  String get mealLineForgot => 'Food choices forgotten';

  @override
  String portionPinch(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pinches', one: '1 pinch');
    return '$_temp0';
  }

  @override
  String portionHandful(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count handfuls',
      one: '1 handful',
    );
    return '$_temp0';
  }

  @override
  String get spicesBasics => 'Spices and basics';

  @override
  String get spicesHint =>
      'Small amounts of spices hardly change the calories, so a rough guess is fine. Tap again to add more.';

  @override
  String get shelfEmpty =>
      'Wyszukaj produkt albo zrób zdjęcie swojego: tu pojawią się te, które zapisujesz najczęściej.';

  @override
  String get repeatEntry => 'Powtórz';

  @override
  String get notifSuppChannel => 'Suplementy';

  @override
  String get notifSuppChannelWhy => 'Codzienne przypomnienie o suplementach';

  @override
  String get energySplit => 'Skąd pochodzą kalorie';

  @override
  String get typicalServing => 'Typowa porcja';

  @override
  String cookedYieldLine(String factor) {
    return 'Waży $factor× tyle co na surowo';
  }

  @override
  String get readyDishes => 'Dania';

  @override
  String weightLastLine(String weight) {
    return 'Ostatnie ważenie $weight';
  }

  @override
  String get proteinAnimalShort => 'Zwierzęce';

  @override
  String get proteinPlantShort => 'Roślinne';

  @override
  String kcalFromMacros(String value) {
    return 'Te makra dają około $value';
  }

  @override
  String get useValue => 'Użyj';

  @override
  String get suppRowHint => 'Dotknij, by odhaczyć · przytrzymaj, by zobaczyć szczegóły';

  @override
  String get suppPhoto => 'Zdjęcie';

  @override
  String get suppDose => 'Dawka';

  @override
  String get suppDoseHint => '5 g, 2 kapsułki…';

  @override
  String get suppRemind => 'Przypomnij mi';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Plany posiłków';

  @override
  String get mealPlanNew => 'Nowy plan';

  @override
  String fromPlan(String name) {
    return 'Z $name';
  }

  @override
  String get logPlan => 'Zapisz';

  @override
  String get planFromDay => 'Kopiuj ten dzień';

  @override
  String get planNewHint =>
      'Planuj dni jak swoje plany treningowe, a potem zapisz cały posiłek jednym dotknięciem.';

  @override
  String get planLogDay => 'Zapisz puste posiłki';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zapisano $n produktu',
      many: 'Zapisano $n produktów',
      few: 'Zapisano $n produkty',
      one: 'Zapisano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Brak planu';

  @override
  String get planWeekHint => 'Dotknij dnia, aby przypisać mu plan.';

  @override
  String get planDuplicate => 'Duplikuj';

  @override
  String planDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get planDeleteBody => 'Twoje rutyny zostają. Usuwany jest tylko ten zapisany tydzień.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Odżywianie';

  @override
  String get nutritionBetaHint => 'Posiłki, woda i suplementy';

  @override
  String get nutritionAboutTitle => 'O odżywianiu';

  @override
  String get nutritionAboutSub => 'Czym jest i czym nigdy nie będzie.';

  @override
  String get nutritionAboutWhatTitle => 'Część twojego treningu';

  @override
  String get nutritionAboutWhat =>
      'Prosty sposób na zapisywanie posiłków, wody, białka i suplementów tuż obok treningów. StrideLift to przede wszystkim aplikacja na siłownię: odżywianie jest po to, żebyś miał wszystko w jednym miejscu, a nie żeby zastąpić aplikację dietetyczną.';

  @override
  String get nutritionAboutScanTitle => 'Bez skanera, nigdy';

  @override
  String get nutritionAboutScan =>
      'Zeskanowanie kodu kreskowego i automatyczne uzupełnienie wszystkiego byłoby wygodne. Ale wymaga to internetu i ogromnej internetowej bazy produktów, a to, co jesz, trafia na cudze serwery. Te dane pokazują, kiedy jesz, co jesz i jak dbasz o swoje ciało, i mogą zostać użyte do reklam albo trafić do dużych firm. Dlatego nie ma skanera i nie będzie.';

  @override
  String get nutritionAboutLocalTitle => 'Wszystko w twoim telefonie';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Wciąż w becie';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Jeśli czegoś ci brakuje, zaproponuj to na GitHubie. Tylko nie skaner ani większa baza produktów: poza twoją prywatnością aplikacja byłaby dużo cięższa. Nie potrzebujesz odżywiania? Wyłącz je w Ustawieniach, a twoje dane zostaną.';

  @override
  String get nutritionAboutSuggest => 'Zaproponuj pomysł';

  @override
  String get betaAboutTitle => 'About the beta';

  @override
  String get betaAboutWhyTitle => 'Why they are in beta';

  @override
  String get betaAboutWhy =>
      'Routes and Recovery already work, but they are young. Some screens and details may still change while they get polished.';

  @override
  String get betaAboutDataTitle => 'Your data is safe';

  @override
  String get betaAboutData =>
      'What you log here is saved like the rest and goes into your backup. Turning a beta off only hides it: your data stays.';

  @override
  String get betaAboutNextTitle => 'What comes next';

  @override
  String get betaAboutNext =>
      'They get better with each version, partly thanks to what you tell me. When they feel finished they leave beta, just like Nutrition did.';

  @override
  String get betaAboutIdeas =>
      'Found something odd or miss a feature? Tell me on GitHub and it goes on the list.';

  @override
  String get nutritionAboutOk => 'Rozumiem';

  @override
  String get planShare => 'Udostępnij';

  @override
  String get planImport => 'Importuj plan';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zaimportowano $n planu',
      many: 'Zaimportowano $n planów',
      few: 'Zaimportowano $n plany',
      one: 'Zaimportowano 1 plan',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Ten plik nie zawiera planów posiłków.';

  @override
  String get planMoveUp => 'Przesuń w górę';

  @override
  String get planMoveDown => 'Przesuń w dół';

  @override
  String get cutoutEdit => 'Popraw wycięcie';

  @override
  String get cutoutEditHint =>
      'Przeciągnij, aby wymazać lub przywrócić. Dotknij obszaru, aby usunąć go lub przywrócić w całości. Rozsuń palce, aby powiększyć.';

  @override
  String get cutoutErase => 'Wymaż';

  @override
  String get cutoutRestore => 'Przywróć';

  @override
  String get cutoutReset => 'Wróć do automatycznego';

  @override
  String get cutoutByHand => 'Wytnij ręcznie';

  @override
  String notifSuppTitleFor(String names) {
    return 'Pora przyjąć: $names';
  }

  @override
  String get notifSuppTap => 'Odhacz to w StrideLift, gdy już przyjmiesz.';

  @override
  String get suppNoneToday => 'Dziś nic do przyjęcia.';

  @override
  String get suppOtherDays => 'Inne dni';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Co $n dnia',
      many: 'Co $n dni',
      few: 'Co $n dni',
      one: 'Codziennie',
    );
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Codziennie';

  @override
  String suppFromDate(String date) {
    return 'od $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'do $date';
  }

  @override
  String get suppSomeDays => 'Wybrane dni';

  @override
  String get suppEveryShort => 'Co X dni';

  @override
  String get suppWhen => 'Kiedy';

  @override
  String get suppEveryLead => 'Co';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'dnia',
      many: 'dni',
      few: 'dni',
      one: 'dzień',
    );
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Początek';

  @override
  String get suppEnds => 'Koniec';

  @override
  String get suppTomorrow => 'Jutro';

  @override
  String get suppPickDate => 'Wybierz datę';

  @override
  String get suppNever => 'Nigdy';

  @override
  String get suppOneWeek => 'Za 1 tydzień';

  @override
  String get suppOneMonth => 'Za 1 miesiąc';

  @override
  String get planPickHint => 'Wybierz plan na ten dzień albo utwórz nowy.';

  @override
  String planSetForDay(String day) {
    return 'Plan ustawiony na $day';
  }

  @override
  String get planSaved => 'Plan zapisany';

  @override
  String get planDiscardTitle => 'Odrzucić zmiany?';

  @override
  String get planDiscardBody => 'To, co zmieniłeś, nie zostanie zapisane.';

  @override
  String get planDiscard => 'Odrzuć';

  @override
  String get planEdit => 'Edytuj plan';

  @override
  String get planNameHint => 'Lato, podróż…';

  @override
  String get planDaysQuestion => 'W które dni?';

  @override
  String get planDaysHint => 'W te dni pojawia się w Odżywianiu, więc zapiszesz go jednym dotknięciem.';

  @override
  String get planDaysNone => 'Wybierz co najmniej jeden dzień, inaczej nigdzie się nie pojawi.';

  @override
  String get planNothingToLog => 'Te posiłki są już zapisane';

  @override
  String get planSave => 'Zapisz plan';

  @override
  String get planToday => 'Plan na dziś';

  @override
  String get planLogRest => 'Zapisz resztę';

  @override
  String get dishNew => 'Utwórz moje danie';

  @override
  String get dishNewHint => 'Wybierz składniki i ilości, zapisz je i dodawaj jednym dotknięciem.';

  @override
  String get dishEdit => 'Edytuj danie';

  @override
  String get dishNameHint => 'Np. Soczewica mamy';

  @override
  String get dishIngredients => 'Składniki';

  @override
  String get dishEmptyHint => 'Dodaj, co w nim jest, w ilości, jaką zwykle jesz.';

  @override
  String get dishSave => 'Zapisz danie';

  @override
  String get dishNeedsName => 'Nadaj mu nazwę';

  @override
  String get dishNeedsItems => 'Dodaj co najmniej jeden składnik';

  @override
  String get suppHistory => 'Ostatnie 14 dni';

  @override
  String suppTakenOf(int n, int total) {
    return 'Przyjęto $n z $total';
  }

  @override
  String get suppNoReminder => 'Bez przypomnienia';

  @override
  String get suppMarkTaken => 'Oznacz jako przyjęte';

  @override
  String get suppUnmark => 'Odznacz';

  @override
  String get suppEdit => 'Edytuj';

  @override
  String get mealMoveTo => 'Przenieś do';

  @override
  String get mealClear => 'Wyczyść posiłek';

  @override
  String get savedShort => 'Saved';

  @override
  String get fastCareTitle => 'Fasting is resting';

  @override
  String get fastCareBody => 'Regular meals do you more good right now. Your earlier fasts are still saved.';

  @override
  String get fastAskTitle => 'Have you asked your doctor?';

  @override
  String get fastAskPregnant =>
      'Because of an answer you gave: fasting is not safe for everyone. Please ask your doctor first.';

  @override
  String get fastAskDiabetes =>
      'With diabetes, fasting can make your blood sugar drop too low. Please ask your doctor first.';

  @override
  String get fastAskYes => 'Yes, it is fine for me';

  @override
  String get widgetEnergyHidden => 'Calories are hidden in the app';

  @override
  String foodLoggedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods logged',
      one: '1 food logged',
    );
    return '$_temp0';
  }

  @override
  String get dishOneServing => '1 serving';

  @override
  String dishServings(String n) {
    return '$n servings';
  }

  @override
  String get dishMakes => 'How many servings does it make?';

  @override
  String get dishMakesHint => 'Count everyone who eats from the pot. You log one serving at a time.';

  @override
  String dishFor(String servings) {
    return 'Ingredients for $servings';
  }

  @override
  String dishSodium(String mg) {
    return 'One serving has about $mg mg of sodium. The daily guideline is 2,000 mg (WHO).';
  }

  @override
  String get spoonTea => 'Teaspoon';

  @override
  String get spoonTable => 'Tablespoon';

  @override
  String get mealCleared => 'Posiłek wyczyszczony';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeniesiono $count produktu',
      many: 'Przeniesiono $count produktów',
      few: 'Przeniesiono $count produkty',
      one: 'Przeniesiono 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Powtórz cały dzień';

  @override
  String createFoodNamed(String name) {
    return 'Utwórz „$name”';
  }

  @override
  String get entryDay => 'Dzień';

  @override
  String get movedToDay => 'Przeniesiono';

  @override
  String get favFoodsHint => 'Dotknij ☆ przy produkcie';

  @override
  String get favFoodsEmpty => 'Dotknij gwiazdki przy produkcie, by mieć go tutaj pod ręką.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posiłku',
      many: '$count posiłków',
      few: '$count posiłki',
      one: '1 posiłek',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Zapisz posiłek z jego menu ••• albo złóż własne danie.';

  @override
  String get sugarLimitLabel => 'Limit cukru';

  @override
  String get sodiumLimitLabel => 'Limit sodu';

  @override
  String get waterOptions => 'Opcje wody';

  @override
  String get waterNone => 'Nie zapisano jeszcze wody.';

  @override
  String get waterDailyGoal => 'Woda dziennie';

  @override
  String get trackersScreen => 'Ekran';

  @override
  String get vesselMotion => 'Ruchoma woda i shaker';

  @override
  String get vesselMotionHint =>
      'Wyłącz, jeśli ekran działa wolno: szklanki dalej się napełniają, tylko przestają się ruszać.';

  @override
  String get planFixedWeek => 'Stały tydzień';

  @override
  String get planRotation => 'Rotacja';

  @override
  String get rotationTitle => 'ROTACJA';

  @override
  String get rotationHint => 'Następny jest ten po ostatnim treningu, bez względu na dzień.';

  @override
  String get rotationEmpty => 'Dodaj rutyny w kolejności, w jakiej je zrobisz: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done z $total zrobione w tej rundzie';
  }

  @override
  String get rotationNext => 'Następny';

  @override
  String get rotationAdd => 'Dodaj rutyny';

  @override
  String get rotationPickHint => 'Trafiają w kolejności, w jakiej je dotkniesz.';

  @override
  String get rotationSkip => 'Przejdź do następnej';

  @override
  String get rotationRestart => 'Nowa runda';

  @override
  String get rotationMakeNext => 'Ustaw jako następną';

  @override
  String get rotationRemove => 'Usuń z rotacji';

  @override
  String rotationPlace(int n, int total) {
    return '$n z $total w rotacji';
  }

  @override
  String get moveToDay => 'Przenieś na inny dzień';

  @override
  String get moveToDayHint => 'Tylko tym razem; plan tygodniowy się nie zmienia.';

  @override
  String get movedToast => 'Trening przeniesiony';

  @override
  String get backToPlan => 'Wróć do planu tygodnia';

  @override
  String get tomorrow => 'Jutro';

  @override
  String get untrainedTab => 'Pominięte';

  @override
  String get untrainedRecent => 'Niedawno';

  @override
  String get untrainedLong => 'Dawno';

  @override
  String untrainedWaiting(String list) {
    return 'Najdłużej czekają: $list';
  }

  @override
  String get untrainedAllRecent => 'Każdy mięsień pracował w tym tygodniu. Super.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia temu',
      many: '$n dni temu',
      few: '$n dni temu',
      one: 'Trenowany wczoraj',
      zero: 'Trenowany dziś',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Jeszcze nietrenowany';

  @override
  String get layoutSetting => 'Widok treningu';

  @override
  String get layoutCards => 'Karty';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Karty pokazują jedno ćwiczenie naraz. Lista pokazuje cały trening na jednym ekranie, seria po serii.';

  @override
  String get layoutRowHint => 'Jedno ćwiczenie naraz lub wszystko jako lista';

  @override
  String get previousCol => 'POPRZ.';

  @override
  String get usePrevious => 'Użyj wartości z ostatniego razu';

  @override
  String get skipShort => 'Pomiń';

  @override
  String get moveUp => 'Przesuń w górę';

  @override
  String get moveDown => 'Przesuń w dół';

  @override
  String get widgetNutritionOff => 'Włącz Odżywianie w Ustawienia › Beta, aby używać tego widżetu.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Wybierz swój shake';

  @override
  String get heatRangeSetting => 'Kalendarz aktywności';

  @override
  String get heatRangeWeeks => '12 tygodni';

  @override
  String get heatRangeYear => '12 miesięcy';

  @override
  String get heatRangeHint =>
      '12 miesięcy pokazuje cały rok. Przesuń w bok, aby cofnąć się aż do pierwszego treningu.';

  @override
  String get pdfPlan => 'Plan jako PDF';

  @override
  String get pdfPlanHint => 'Przejrzysty arkusz z tygodniem i każdą rutyną, gotowy do druku lub wysłania.';

  @override
  String get pdfExport => 'Eksportuj do PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'To shake';

  @override
  String get shakeTagHint => 'Pojawia się w Twój shake';

  @override
  String get shakeNone => 'Oznacz swoje shake\'i, a tylko one pojawią się tutaj.';

  @override
  String get shakeMarkLabel => 'OZNACZ JAKO SHAKE';

  @override
  String get shakeNew => 'Nowy shake';

  @override
  String get shakeUntag => 'To nie shake';

  @override
  String get pdfKicker => 'PLAN TRENINGOWY';

  @override
  String get pdfStatDays => 'DNI / TYDZ.';

  @override
  String get pdfStatMinutes => 'MIN / TRENING';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Notatki do ćwiczenia';

  @override
  String get workoutNoteEvery => 'Za każdym razem';

  @override
  String get workoutNoteNext => 'Następnym razem';

  @override
  String get workoutNoteEveryHint =>
      'Widać ją przy każdym podejściu do ćwiczenia. Dobra na ustawienia siedziska lub wyciągu.';

  @override
  String get workoutNoteNextHint => 'Pojawi się tylko następnym razem, potem zniknie.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Z ostatniego razu · $date';
  }

  @override
  String get workoutNoteHint => 'Siedzisko na otworze 2, wyciąg na 19…';

  @override
  String get notePinWorkout => 'Pokazuj podczas treningu';

  @override
  String get assistedSetting => 'Maszyna z asystą';

  @override
  String get assistedSettingHint =>
      'Ciężar ci pomaga, więc mniej znaczy lepiej: rekordy i sugestie idą w dół.';

  @override
  String get assistedRecordHint => 'Najmniej pomocy';

  @override
  String get trainAgainLabel => 'Jeszcze bez treningu? Przypomnij ponownie';

  @override
  String get trainAgainOff => 'Nie';

  @override
  String trainAgainAfter(int n) {
    return '+$n godz.';
  }

  @override
  String get trainAgainHint => 'Tylko raz i tylko wtedy, gdy tego dnia nie zapisałeś treningu.';

  @override
  String get notifTrainAgainBody => 'Wciąż zdążysz dziś potrenować.';

  @override
  String get motTitleTrain1 => 'Time to move a little';

  @override
  String get motTitleTrain2 => 'Your body likes this';

  @override
  String get motTitleTrain3 => 'A small start counts';

  @override
  String get motTitleTrain4 => 'Move at your pace';

  @override
  String get motTitleTrain5 => 'Ready when you are';

  @override
  String get motTitleTrain6 => 'One session, one step';

  @override
  String get motTitleFood1 => 'A sip and a bite';

  @override
  String get motTitleFood2 => 'Fuel for your day';

  @override
  String get motTitleFood3 => 'Kitchen check';

  @override
  String get motTitleFood4 => 'Water break';

  @override
  String get motTitleFood5 => 'Eat well, feel steady';

  @override
  String get motTitleSleep1 => 'Rest is part of it';

  @override
  String get motTitleSleep2 => 'Wind down tonight';

  @override
  String get motTitleSleep3 => 'Easy does it';

  @override
  String get motTitleSleep4 => 'Recovery matters';

  @override
  String get motTitleSleep5 => 'Be kind to yourself';

  @override
  String get motTitleWins1 => 'Small wins add up';

  @override
  String get motTitleWins2 => 'Look how far you are';

  @override
  String get motTitleWins3 => 'Quiet progress';

  @override
  String get motTitleWins4 => 'Notice the good';

  @override
  String get motTitleWins5 => 'Keep the thread';

  @override
  String get motTrain1 => 'Ten minutes is a real workout. Start there.';

  @override
  String get motTrain2 => 'Strength grows one set at a time.';

  @override
  String get motTrain3 => 'Pick one exercise you enjoy and begin.';

  @override
  String get motTrain4 => 'A short walk still counts as showing up.';

  @override
  String get motTrain5 => 'Warm up first. The rest gets easier.';

  @override
  String get motTrain6 => 'Today’s effort is a gift to next month you.';

  @override
  String get motTrain7 => 'Go light if you need to. Just go.';

  @override
  String get motTrain8 => 'Shoes on is often the hardest step.';

  @override
  String get motTrain9 => 'You do not need perfect. You need started.';

  @override
  String get motTrain10 => 'Try one extra rep with good form, or don’t. Both are fine.';

  @override
  String get motTrain11 => 'Stairs, squats, a stroll. It all moves you forward.';

  @override
  String get motTrain12 => 'Slow reps, steady breath, good work.';

  @override
  String get motTrain13 => 'Your plan is a guide, not a test.';

  @override
  String get motTrain14 => 'A few push-ups between tasks can lift the day.';

  @override
  String get motTrain15 => 'Put on one good song and move until it ends.';

  @override
  String get motTrain16 => 'Good form beats heavy weight every time.';

  @override
  String get motTrain17 => 'Stretch your legs. They carry you everywhere.';

  @override
  String get motTrain18 => 'Invite a friend. Moving together feels lighter.';

  @override
  String get motTrain19 => 'New here or not, every session teaches you something.';

  @override
  String get motTrain20 => 'Stand up, roll your shoulders, take a breath.';

  @override
  String get motTrain21 => 'Small effort, done often, goes a long way.';

  @override
  String get motTrain22 => 'Choose the easy version and finish with a smile.';

  @override
  String get motTrain23 => 'Move today in a way that feels good.';

  @override
  String get motTrain24 => 'Show up gently.';

  @override
  String get motTrain25 => 'One set is enough to begin.';

  @override
  String get motTrain26 => 'Your pace is the right pace.';

  @override
  String get motTrain27 => 'Start small, stay steady.';

  @override
  String get motTrain28 => 'Move a little, feel a little better.';

  @override
  String get motTrain29 => 'Begin with the warm-up.';

  @override
  String get motTrain30 => 'Fresh air and a short walk.';

  @override
  String get motFood1 => 'A glass of water now is an easy win.';

  @override
  String get motFood2 => 'Keep a bottle where you can see it.';

  @override
  String get motFood3 => 'Add something colourful to your next plate.';

  @override
  String get motFood4 => 'Dal, eggs, curd, paneer or beans can help your protein.';

  @override
  String get motFood5 => 'Sit down for one meal today and enjoy it.';

  @override
  String get motFood6 => 'A handful of nuts or fruit makes a handy snack.';

  @override
  String get motFood7 => 'Home food counts. Log it and learn from it.';

  @override
  String get motFood8 => 'Logging one meal is a fine place to start.';

  @override
  String get motFood9 => 'Eat enough to feel strong for your day.';

  @override
  String get motFood10 => 'Seasonal fruit is a sweet, simple choice.';

  @override
  String get motFood11 => 'Planning tomorrow’s lunch can make the day calmer.';

  @override
  String get motFood12 => 'Chai time? Have some water alongside.';

  @override
  String get motFood13 => 'Vegetables first is a small, friendly habit.';

  @override
  String get motFood14 => 'Slow down and taste your food today.';

  @override
  String get motFood15 => 'Warm day outside? Sip more often.';

  @override
  String get motFood16 => 'Food is fuel and joy. Make room for both.';

  @override
  String get motFood17 => 'A steady breakfast can steady the morning.';

  @override
  String get motFood18 => 'Try one new healthy dish this week.';

  @override
  String get motFood19 => 'Drink a glass of water.';

  @override
  String get motFood20 => 'Add one more vegetable today.';

  @override
  String get motFood21 => 'Fill your bottle now.';

  @override
  String get motFood22 => 'Enjoy your next meal slowly.';

  @override
  String get motFood23 => 'Fruit makes a friendly snack.';

  @override
  String get motFood24 => 'Water first, then carry on.';

  @override
  String get motSleep1 => 'Put the phone down a little earlier tonight.';

  @override
  String get motSleep2 => 'A regular bedtime makes mornings kinder.';

  @override
  String get motSleep3 => 'Dim the lights and let the day settle.';

  @override
  String get motSleep4 => 'Three slow breaths. That is a fine reset.';

  @override
  String get motSleep5 => 'Muscles grow stronger while you rest.';

  @override
  String get motSleep6 => 'Sleep is training too. Give it some room.';

  @override
  String get motSleep7 => 'A gentle stretch before bed feels lovely.';

  @override
  String get motSleep8 => 'Note how you slept. Patterns show up over time.';

  @override
  String get motSleep9 => 'Busy week? Protect one quiet half hour.';

  @override
  String get motSleep10 => 'Rest days are how good weeks are built.';

  @override
  String get motSleep11 => 'Read a page instead of one more scroll.';

  @override
  String get motSleep12 => 'A calm evening sets up a good tomorrow.';

  @override
  String get motSleep13 => 'Step outside for a minute of daylight.';

  @override
  String get motSleep14 => 'If you are tired, slower is smart.';

  @override
  String get motSleep15 => 'Tidy tomorrow’s bag now and sleep easier.';

  @override
  String get motSleep16 => 'How are you feeling? Take a second to check.';

  @override
  String get motSleep17 => 'Breathe out, longer than you breathe in.';

  @override
  String get motSleep18 => 'Rest without earning it first.';

  @override
  String get motSleep19 => 'Make tonight a quiet one.';

  @override
  String get motSleep20 => 'Unclench your jaw and relax.';

  @override
  String get motSleep21 => 'Take one slow, deep breath.';

  @override
  String get motSleep22 => 'Stretch gently before bed.';

  @override
  String get motSleep23 => 'Early night? Sounds lovely.';

  @override
  String get motSleep24 => 'You are allowed to slow down.';

  @override
  String get motWins1 => 'Write down one thing that went well today.';

  @override
  String get motWins2 => 'Progress hides in ordinary days.';

  @override
  String get motWins3 => 'Look back a month. Some things got easier.';

  @override
  String get motWins4 => 'Every log helps you see the bigger picture.';

  @override
  String get motWins5 => 'You opened the door to this. That matters.';

  @override
  String get motWins6 => 'A habit is built from very small repeats.';

  @override
  String get motWins7 => 'Check your history. Your effort is all there.';

  @override
  String get motWins8 => 'Compare yourself only with you.';

  @override
  String get motWins9 => 'Some days are for building, some for keeping.';

  @override
  String get motWins10 => 'Celebrate the tiny things. They stack up.';

  @override
  String get motWins11 => 'Set one kind goal for this week.';

  @override
  String get motWins12 => 'Snap a note of how you feel. Later you will like it.';

  @override
  String get motWins13 => 'Consistency can be quiet and still be strong.';

  @override
  String get motWins14 => 'What felt good last time? Do a bit of that.';

  @override
  String get motWins15 => 'A fresh week or a fresh hour, both work.';

  @override
  String get motWins16 => 'Healthy living is a long, friendly road.';

  @override
  String get motWins17 => 'Little by little adds up.';

  @override
  String get motWins18 => 'Thank your body for today.';

  @override
  String get motWins19 => 'Today is a good day to begin.';

  @override
  String get motWins20 => 'Keep going, gently.';

  @override
  String get motWins21 => 'One good choice is enough.';

  @override
  String get motWins22 => 'Notice one thing you did well.';

  @override
  String get motWins23 => 'Your effort counts here.';

  @override
  String get motWins24 => 'Be proud of small steps.';

  @override
  String get motHeadStreak => 'Your streak is alive';

  @override
  String motStreak1(String a) {
    return '$a days in a row of showing up. One session adds another.';
  }

  @override
  String motStreak2(String a) {
    return 'You are on a $a day streak. A short one still counts.';
  }

  @override
  String motStreak3(String a) {
    return '$a day streak so far. Keep it rolling, at your pace.';
  }

  @override
  String get motHeadOneLeft => 'One to go this week';

  @override
  String get motOneLeft1 => 'One more workout reaches this week’s goal.';

  @override
  String get motOneLeft2 => 'Your weekly goal is one session away. Nice.';

  @override
  String get motOneLeft3 => 'Just one left this week. A short session does it.';

  @override
  String get motHeadMedal => 'A medal is close';

  @override
  String motMedal1(String a) {
    return 'You are close to the $a medal.';
  }

  @override
  String motMedal2(String a) {
    return 'The $a medal is within reach.';
  }

  @override
  String motMedal3(String a) {
    return 'Not far now from $a. Lovely work getting here.';
  }

  @override
  String get motHeadRecord => 'New best this week';

  @override
  String motRecord1(String a) {
    return 'You set a new best on $a. That was you.';
  }

  @override
  String motRecord2(String a) {
    return '$a: a personal best lately. Enjoy that.';
  }

  @override
  String motRecord3(String a) {
    return 'Your work on $a paid off with a new best.';
  }

  @override
  String get motHeadRun => 'Your longest yet';

  @override
  String motRun1(String a) {
    return '$a is your longest run so far. Well done.';
  }

  @override
  String motRun2(String a) {
    return 'You reached $a on a recent run. Easy days build the next one.';
  }

  @override
  String get motHeadFoodWeek => 'A full week logged';

  @override
  String get motFoodWeek1 => 'You logged food a whole week running. That is care.';

  @override
  String get motFoodWeek2 => 'Seven days of food notes. Now you can spot patterns.';

  @override
  String get motHeadLastWeek => 'Last week was real';

  @override
  String motLastWeek1(String a) {
    return 'You trained $a times last week. Build from there.';
  }

  @override
  String motLastWeek2(String a) {
    return '$a workouts last week. That effort is yours.';
  }

  @override
  String get motHeadBack => 'Good to see you';

  @override
  String get motBack1 => 'Welcome back whenever you like. Start light today.';

  @override
  String get motBack2 => 'A break is normal. One easy session is a fine restart.';

  @override
  String get motBack3 => 'No catching up needed. Just begin where you are.';

  @override
  String get motBack4 => 'Your history is safe here. Ease in with something short.';

  @override
  String get motBack5 => 'Fresh start, any day. A walk is a lovely first step.';

  @override
  String get motHeadRestDay => 'Rest day, well planned';

  @override
  String get motRestDay1 => 'Today is for recovery. Enjoy it fully.';

  @override
  String get motRestDay2 => 'Resting on purpose is good training sense.';

  @override
  String get motRestDay3 => 'Feet up is part of the plan today.';

  @override
  String get motRestDay4 => 'A planned rest helps you come back fresh.';

  @override
  String get motRestDay5 => 'Nice work making room to recover.';

  @override
  String get motHeadShortSleep => 'Go gently today';

  @override
  String get motShortSleep1 => 'Short night? An easy day still counts.';

  @override
  String get motShortSleep2 => 'You slept a little less. Be soft with yourself.';

  @override
  String get motShortSleep3 => 'Tired is okay. Water, light movement, early bed.';

  @override
  String get motShortSleep4 => 'Keep it gentle today and rest when you can.';

  @override
  String get motHeadDidToday => 'Lovely work today';

  @override
  String get motDidToday1 => 'You showed up today. Let that feel good.';

  @override
  String get motDidToday2 => 'Workout done. Now water, food and rest.';

  @override
  String get motDidToday3 => 'That session is in the book. Nicely done.';

  @override
  String get motDidToday4 => 'You did your part today. Enjoy your evening.';

  @override
  String get motHeadFarewell => 'We are here when you are';

  @override
  String get motFarewell1 => 'No rush. Your log is ready whenever you want it.';

  @override
  String get motFarewell2 => 'Take the time you need. See you when it suits you.';

  @override
  String get motFarewell3 => 'We will be quiet now. Come back any time.';

  @override
  String get motSetting => 'Motivation';

  @override
  String get motSettingHint => 'Short, kind nudges at the pace you choose.';

  @override
  String get motOn => 'Send nudges';

  @override
  String get motOff => 'Off';

  @override
  String get motHowOften => 'How often';

  @override
  String get motDaily => 'Every day';

  @override
  String get motTwo => 'Every 2 days';

  @override
  String get motTwice => 'Twice a week';

  @override
  String get motWeekly => 'Once a week';

  @override
  String get motTime => 'Time';

  @override
  String get motTimeAuto => 'Automatic';

  @override
  String get motTimeHint => 'Between 8:00 and 21:00. Quiet at night, always.';

  @override
  String get motTopics => 'Topics';

  @override
  String get motTopicTrain => 'Training';

  @override
  String get motTopicFood => 'Food and water';

  @override
  String get motTopicSleep => 'Sleep and recovery';

  @override
  String get motTopicWins => 'Small wins';

  @override
  String get motDayLine => 'Line of the day';

  @override
  String get motDayLineHint => 'One quiet line under the date on Home.';

  @override
  String motNextToday(String time) {
    return 'Next: today $time';
  }

  @override
  String motNextTomorrow(String time) {
    return 'Next: tomorrow $time';
  }

  @override
  String motNextOn(String day, String time) {
    return 'Next: $day $time';
  }

  @override
  String get motNextNone => 'Nothing planned in the next two weeks.';

  @override
  String get motShowNow => 'Show me one now';

  @override
  String get motShown => 'Sent. Check your notifications.';

  @override
  String get motBlocked => 'Notifications are off for StrideLift. Turn them on in your phone settings.';

  @override
  String get motBlockedShort => 'Notifications are off';

  @override
  String get motAskTitle => 'Want a nudge now and then?';

  @override
  String get a11yPrevExercise => 'Previous exercise';

  @override
  String get a11yNextExercise => 'Next exercise';

  @override
  String a11yHowTo(String name) {
    return 'How to do $name';
  }

  @override
  String a11ySet(int n) {
    return 'Set $n';
  }

  @override
  String get a11yClearSearch => 'Clear search';

  @override
  String get a11yResetPicks => 'Undo my changes';

  @override
  String get a11yNewExercise => 'Make your own exercise';

  @override
  String get pickPush => 'Chest and arms (push)';

  @override
  String get pickPull => 'Back and arms (pull)';

  @override
  String get widgetsPicture => 'A picture of the widgets. Add them from your phone\'s home screen.';

  @override
  String get ideasLater => 'Train for a few weeks and ideas show up here.';

  @override
  String strengthBest(String weight, String value) {
    return 'Best in 90 days: $weight, $value× your bodyweight';
  }

  @override
  String weekLastDays(Object days) {
    return 'Last $days days';
  }

  @override
  String get expertsTitle => 'For experts';

  @override
  String get startGoalTitle => 'What would you like most?';

  @override
  String get startGoalWhy => 'We use this to suggest where to begin. You can still do everything else.';

  @override
  String get startLose => 'Lose fat';

  @override
  String get startStrong => 'Get stronger';

  @override
  String get startRun => 'Run';

  @override
  String get startHealthy => 'Stay healthy';

  @override
  String get startTrack => 'Just track';

  @override
  String get startSexNo => 'Prefer not to say';

  @override
  String get startAdd => 'Add';

  @override
  String get startNext => 'Where to begin';

  @override
  String get startPlanTitle => 'My plan';

  @override
  String get startPlanHint => 'Food and calories for your goal';

  @override
  String get startRunTitle => 'Go for a run or walk';

  @override
  String get startRunHint => 'Track it with GPS';

  @override
  String get startReadyTitle => 'Ready-made plan';

  @override
  String get startReadyHint => 'Pick a week that is already made';

  @override
  String get weekOpen => 'Set up your week';

  @override
  String get weekNotSet => 'Nothing set yet';

  @override
  String get weekUseNewTitle => 'Use the new plan for your week?';

  @override
  String get weekUseNewBody =>
      'Your week will follow the new plan and the old one is switched off. Days you changed by hand from today on are cleared.';

  @override
  String get weekUseNew => 'Use it';

  @override
  String get weekKeepOld => 'Keep mine';

  @override
  String get weekMuscles => 'Muscles or a sport';

  @override
  String get weekStartFrom => 'Start from a ready week';

  @override
  String get motAskBody => 'One short, kind message. Never at night.';

  @override
  String get motAskNo => 'No thanks';

  @override
  String get motChannel => 'Motivation';

  @override
  String get motChannelWhy => 'Kind nudges at the pace you chose.';

  @override
  String nextDeload(int n) {
    return 'lżej: $n treningi z rzędu bez wszystkich powtórzeń';
  }

  @override
  String get historyTitle => 'Historia';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n TRENINGU',
      many: '$n TRENINGÓW',
      few: '$n TRENINGI',
      one: '1 TRENING',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Brak treningów w tym miesiącu';

  @override
  String get historyEmptyHint => 'Przesuń w bok lub użyj strzałek, aby zobaczyć inne miesiące.';

  @override
  String historyMore(int n) {
    return '+$n więcej';
  }

  @override
  String get stopwatch => 'Stoper';

  @override
  String get proteinSource => 'Źródło białka';

  @override
  String get proteinMixedShort => 'Mieszane';

  @override
  String get kcalActive => 'aktywne';

  @override
  String get kcalEstimated => 'szacunkowo';

  @override
  String get kcalYours => 'twoja wartość';

  @override
  String kcalTotalRest(String value) {
    return '$value łącznie, z tym, co spalasz w spoczynku';
  }

  @override
  String get inclineLabel => 'Nachylenie';

  @override
  String get kcalUseOwn => 'Użyj mojej wartości';

  @override
  String get kcalBackToEstimate => 'Wróć do szacunku';

  @override
  String get kcalNeedsData => 'Dodaj dystans i czas, aby oszacować kalorie';

  @override
  String get kcalHowEstimated =>
      'Oszacowane na podstawie dystansu, czasu, nachylenia i twojej wagi (wzór ACSM).';

  @override
  String get kcalOwnTitle => 'Aktywne kalorie';

  @override
  String get planMine => 'Mój plan';

  @override
  String get planNew => 'Nowy plan';

  @override
  String get planSaveWeek => 'Zapisz ten tydzień';

  @override
  String get planSaveWeekHint => 'Zachowaj obecny tydzień jako plan, do którego wrócisz';

  @override
  String get planEmptyWeek => 'Zacznij pusty tydzień';

  @override
  String get planEmptyWeekHint => 'Obecny tydzień zostaje zapisany jako plan';

  @override
  String get planName => 'Nazwa planu';

  @override
  String get planRename => 'Zmień nazwę';

  @override
  String get planDelete => 'Usuń plan';

  @override
  String get plansHint => 'Zmiany w tygodniu zapisują się w wybranym planie';

  @override
  String get progression => 'Progresja';

  @override
  String get progManual => 'Ręcznie';

  @override
  String get progManualHint => 'Bez podpowiedzi: sam wybierasz każdy ciężar.';

  @override
  String get progLinear => 'Liniowa';

  @override
  String get progLinearHint => 'Zrób wszystkie powtórzenia, a ciężar wzrośnie.';

  @override
  String get progDouble => 'Podwójna progresja';

  @override
  String get progDoubleHint => 'Więcej powtórzeń do górnej granicy zakresu, potem większy ciężar.';

  @override
  String get progVolume => 'Powtórzenia, serie i ciężar';

  @override
  String get progVolumeHint =>
      'Powtórzenia do górnej granicy, potem jedna seria więcej, potem większy ciężar.';

  @override
  String get progAmrap => 'Ostatnia seria na maksa';

  @override
  String get progAmrapHint =>
      'Ostatnia seria: tyle powtórzeń, ile dasz radę. Podwój cel, a skok będzie podwójny.';

  @override
  String get progStep => 'Skok ciężaru';

  @override
  String get progRange => 'Zakres powtórzeń';

  @override
  String get progSets => 'Serie';

  @override
  String get progDeload => 'Lżej po';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n porażkach', one: '1 porażce');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Zmniejsz o';

  @override
  String get progApply => 'Wypełnij następny trening';

  @override
  String get progApplyHint => 'Wyłączone: tylko jako podpowiedź.';

  @override
  String get nextMoreReps => 'ten sam ciężar, jedno powtórzenie więcej';

  @override
  String get nextAddSet => 'jedna seria więcej';

  @override
  String get nextAmrap => 'ostatnia seria: ile dasz radę';

  @override
  String leftAfterKcal(String kcal) {
    return 'Zostanie ci $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Zostanie ci $kcal i $grams g białka';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal ponad cel';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit dziennie';
  }

  @override
  String get byZone => 'Według partii';

  @override
  String get importAlreadyHave => 'Masz już te plany. Możesz dodać je ponownie jako kopię.';

  @override
  String get importAsCopy => 'Dodaj jako kopię';

  @override
  String get routineExerciseNote => 'Notatka planu';

  @override
  String get importRoutineNotes => 'Dodaj brakujące notatki planu';

  @override
  String get routineNotesAdded => 'Dodano notatki planu';

  @override
  String get importOwned => 'Już masz';

  @override
  String get setDuplicated => 'Seria zduplikowana';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Seria podzielona na małe bloki z 15–30 sekundami przerwy. Zapisz łączną liczbę powtórzeń.';

  @override
  String timesBodyweight(String value) {
    return '$value× twojej masy ciała';
  }

  @override
  String get archiveRoutine => 'Archiwizuj plan';

  @override
  String get routineArchived => 'Plan zarchiwizowany';

  @override
  String get archivedRoutines => 'Zarchiwizowane';

  @override
  String get autoBackup => 'Automatyczna kopia';

  @override
  String get autoBackupHint =>
      'Zapisuje ZIP ze wszystkimi danymi w wybranym folderze. Zsynchronizuj ten folder z Nextcloud, Syncthing lub inną aplikacją, aby mieć kopię poza telefonem.';

  @override
  String get autoBackupFolder => 'Wybierz folder';

  @override
  String get autoBackupNoFolder => 'Brak folderu';

  @override
  String get autoBackupOff => 'Wyłączona';

  @override
  String get autoBackupWorkout => 'Po każdym treningu';

  @override
  String get autoBackupDaily => 'Raz dziennie';

  @override
  String get autoBackupWeekly => 'Raz w tygodniu';

  @override
  String get autoBackupOnLeave => 'Po wyjściu z aplikacji';

  @override
  String get autoBackupKeep => 'Kopie do zachowania';

  @override
  String get autoBackupNow => 'Zrób kopię teraz';

  @override
  String autoBackupLast(String when) {
    return 'Ostatnia kopia $when';
  }

  @override
  String get autoBackupNever => 'Brak kopii';

  @override
  String get autoBackupLost => 'Nie udało się zapisać ostatniej kopii. Wybierz folder ponownie.';

  @override
  String get bkTitle => 'Backups';

  @override
  String get bkHint => 'The app keeps copies of your data by itself. There is nothing you need to do.';

  @override
  String get bkWherePath => 'In Documents, folder StrideLift. The files stay even if you remove the app.';

  @override
  String bkInFolder(String name) {
    return 'Your own folder $name already has the newest copy, so it is not saved twice.';
  }

  @override
  String bkLast(String when) {
    return 'Last backup $when';
  }

  @override
  String get bkNever => 'No backup yet. The first one is made when you leave the app.';

  @override
  String get bkNothing => 'No backup yet. The first one is made after you log something.';

  @override
  String get bkOff => 'Backups are off. Your data is only inside the app.';

  @override
  String get bkNow => 'Back up now';

  @override
  String get bkSaved => 'Backup saved';

  @override
  String get bkFailedNow => 'The backup did not work. Check that your phone has free space, then try again.';

  @override
  String get bkBring => 'Bring data back';

  @override
  String get bkBringHint => 'Choose one of your copies';

  @override
  String get bkShare => 'Share a copy';

  @override
  String get bkShareHint => 'One file with everything, photos too';

  @override
  String get bkAuto => 'Keep backups';

  @override
  String get bkAutoHint => 'Once a day and after each workout';

  @override
  String get bkPhotos => 'Photos too';

  @override
  String get bkPhotosHint => 'If you have many, once a week in their own file';

  @override
  String bkPhotosLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n large photos or videos did not fit. Share a copy has them.',
      one: '1 large photo or video did not fit. Share a copy has it.',
    );
    return '$_temp0';
  }

  @override
  String get bkAndroid =>
      'Android can keep a copy in your Google account too, locked with your screen lock. It does this if backup is on in your phone\'s settings.';

  @override
  String bkStale(String when) {
    return 'Your data has changed since your last good backup on $when. Tap Back up now.';
  }

  @override
  String get bkStaleNever => 'Your data is not backed up yet. Tap Back up now.';

  @override
  String bkStaleHome(String when) {
    return 'Your last good backup is from $when';
  }

  @override
  String get bkStaleHomeNever => 'Your data is not backed up yet';

  @override
  String get bkAskHome => 'Keep a copy of your data on this phone, even if you remove the app?';

  @override
  String get bkNeedsOk => 'Allow saving files';

  @override
  String get bkNeedsOkHint => 'Android asks once. Without it, no copy can stay on this phone.';

  @override
  String get bkDenied => 'Not allowed yet';

  @override
  String get bkDeniedHint => 'You can allow Storage for StrideLift in your phone\'s settings.';

  @override
  String get bkChoose => 'Which copy?';

  @override
  String get bkChooseHint => 'Newest first. Nothing changes until you say yes.';

  @override
  String get bkWithPhotos => 'With photos';

  @override
  String get bkKept => 'Kept inside the app';

  @override
  String get bkOther => 'Choose another file';

  @override
  String get bkOtherHint => 'Opens the files on your phone';

  @override
  String get bkConfirm => 'Bring this back?';

  @override
  String bkFrom(String when, String what) {
    return 'From $when: $what.';
  }

  @override
  String bkWhat(String what) {
    return 'This copy has $what.';
  }

  @override
  String get bkReplaces => 'It replaces what is in the app now. A copy of that is saved first.';

  @override
  String bkNewerApp(String version) {
    return 'This copy was made by a newer version of StrideLift ($version). It is better to update the app first, or some things may be missing.';
  }

  @override
  String get bkYes => 'Bring it back';

  @override
  String bkWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return '$_temp0';
  }

  @override
  String bkMeals(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n meals', one: '1 meal');
    return '$_temp0';
  }

  @override
  String bkWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n weigh-ins', one: '1 weigh-in');
    return '$_temp0';
  }

  @override
  String bkNights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nights of sleep',
      one: '1 night of sleep',
    );
    return '$_temp0';
  }

  @override
  String get bkSettings => 'your profile and settings';

  @override
  String get bkDone => 'Your data is back';

  @override
  String get bkDamaged => 'This file is damaged';

  @override
  String get bkForeign => 'This is not a StrideLift backup';

  @override
  String get bkNewer => 'This copy comes from a newer version of StrideLift';

  @override
  String get bkNewerHint => 'Update the app, then try again. Nothing was changed.';

  @override
  String get bkUnchanged => 'Nothing was changed. Try another copy.';

  @override
  String get bkBusy => 'Finish your workout first';

  @override
  String get bkBusyHint => 'Then you can bring your data back.';

  @override
  String get bkFailed => 'That did not work';

  @override
  String bkMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos are not here yet',
      one: '1 photo is not here yet',
    );
    return '$_temp0';
  }

  @override
  String get bkMissingHint => 'Choose the file that starts with StrideLift-photos';

  @override
  String bkPhotosAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos added',
      one: '1 photo added',
    );
    return '$_temp0';
  }

  @override
  String get bkPhotosNone => 'None of the missing photos are in that file';

  @override
  String get bkFoundTitle => 'Welcome back';

  @override
  String bkFoundWhen(String when, String what) {
    return 'We found your data from $when: $what.';
  }

  @override
  String bkFoundWhat(String what) {
    return 'We found your data: $what.';
  }

  @override
  String bkFoundPhotos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n photos are in a separate file. You can add them afterwards in Settings, under Backups.',
      one: '1 photo is in a separate file. You can add it afterwards in Settings, under Backups.',
    );
    return '$_temp0';
  }

  @override
  String get bkFoundNew => 'Start new';

  @override
  String get bkFoundNote =>
      'If you start new, this copy is kept. You can bring it back later in Settings, under Backups.';

  @override
  String get bkFoundOther => 'Choose a file instead';

  @override
  String get bkUsedBefore => 'Used StrideLift before? Bring my data back';

  @override
  String get bkResetNote =>
      'Backup files in Documents, folder StrideLift, stay until you delete them yourself.';

  @override
  String bkHelpPhoneA(String section, String line) {
    return 'Tap Share a copy in Settings › $section › Backups and send it to yourself. On the new phone, tap “$line” on the first page and choose that file.';
  }

  @override
  String get bkHelpGoneQ => 'What happens to my data if I remove the app?';

  @override
  String bkHelpGoneA(String line) {
    return 'The copies in Documents, folder StrideLift, stay on your phone. After installing again, tap “$line” on the first page and choose the newest one.';
  }

  @override
  String get autoBackupSaved => 'Kopia zapisana';

  @override
  String get prepPortions => 'Porcje';

  @override
  String get rotationAddRest => 'Dodaj dzień odpoczynku';

  @override
  String get rotationRestHint => 'Mija sam następnego dnia';

  @override
  String get rotationRestToday => 'Dziś';

  @override
  String get rotationSkipRest => 'Pomiń ten odpoczynek';

  @override
  String rotationRestUpNext(String name) {
    return 'Potem: $name';
  }

  @override
  String get trainAnyway => 'Trenuj mimo to';

  @override
  String get healthTitle => 'Zdrowie';

  @override
  String get connectHealthTitle => 'Connect health apps';

  @override
  String get connectHealthHint => 'Samsung Health, Google Fit and others';

  @override
  String get connectIntro =>
      'Other apps can share steps, sleep, heart rate, weight and workouts with StrideLift through Health Connect, which is part of Android.';

  @override
  String get connectReady => 'Health Connect is ready';

  @override
  String get connectNoneAllowed => 'Nothing is allowed yet. Turn on what you want below.';

  @override
  String connectAllowed(String list) {
    return 'Allowed: $list';
  }

  @override
  String get connectOldTitle => 'Needs Android 14 or newer';

  @override
  String get connectOldBody =>
      'StrideLift can use Health Connect only on Android 14 and newer. On this phone other health apps cannot share with it yet. Everything you log here still works.';

  @override
  String get connectMissingTitle => 'Health Connect is not available';

  @override
  String get connectMissingBody => 'Check for a system update on your phone, then come back here.';

  @override
  String get connectSettings => 'Open settings';

  @override
  String get connectNoSettings => 'Could not open it. Search for Health Connect in your phone settings.';

  @override
  String get connectApps => 'Health apps';

  @override
  String get connectNoApps =>
      'We did not find a known health app. Any app that shares with Health Connect works.';

  @override
  String get connectInstalled => 'Installed';

  @override
  String get connectNotInstalled => 'Not installed';

  @override
  String connectOpenStep(String app) {
    return 'Open $app.';
  }

  @override
  String connectOpen(String app) {
    return 'Open $app';
  }

  @override
  String get connectSamsungStep => 'Go to Settings, then Health Connect.';

  @override
  String get connectFitStep => 'Open your profile, tap the settings gear and turn on Health Connect sync.';

  @override
  String get connectMotoStep =>
      'Moto Watch: look for Health Connect in its settings. If it is not there, it cannot share yet.';

  @override
  String connectOtherStep(String app) {
    return '$app: look for Health Connect in its settings. If it is not there, it cannot share yet.';
  }

  @override
  String get connectAllowStep => 'Allow what you want to share, then come back and tap Check now.';

  @override
  String get connectSamsungNote =>
      'Steps sometimes do not arrive. If so, check that Steps is allowed, then open Samsung Health once and check again.';

  @override
  String get connectWhat => 'What comes in and goes out';

  @override
  String get connectWhatSteps => 'Steps';

  @override
  String get connectWhatHeart => 'Heart rate';

  @override
  String get connectWhatSleep => 'Sleep';

  @override
  String get connectWhatWeight => 'Weight';

  @override
  String get connectWhatImport => 'Import workouts';

  @override
  String get connectWhatSend => 'Send workouts';

  @override
  String get connectStepsHint => 'Your daily step count';

  @override
  String get connectHeartHint => 'Daily heart rate and heart rate during workouts';

  @override
  String get connectSleepHint => 'How long you slept';

  @override
  String get connectWeightHint => 'Weigh-ins from your scale or other apps';

  @override
  String get connectImportHint => 'Workouts from a watch or another app. Ones you already have are skipped.';

  @override
  String get connectSendHint => 'Your StrideLift workouts, so other apps can see them';

  @override
  String get connectCheck => 'Check now';

  @override
  String get connectChecking => 'Checking';

  @override
  String get connectNothing =>
      'Nothing arrived yet. Check that the other app shares with Health Connect and that a switch above is on.';

  @override
  String connectArrived(String list) {
    return 'Arrived in the last 7 days: $list.';
  }

  @override
  String connectSteps(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days of steps',
      one: '1 day of steps',
    );
    return '$_temp0';
  }

  @override
  String connectWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return '$_temp0';
  }

  @override
  String connectHeart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days of heart rate',
      one: '1 day of heart rate',
    );
    return '$_temp0';
  }

  @override
  String connectSleep(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nights of sleep',
      one: '1 night of sleep',
    );
    return '$_temp0';
  }

  @override
  String connectWeighIns(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n weigh-ins', one: '1 weigh-in');
    return '$_temp0';
  }

  @override
  String connectAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n new workouts were added.',
      one: '1 new workout was added.',
    );
    return '$_temp0';
  }

  @override
  String get healthSetting => 'Dane zdrowotne';

  @override
  String get healthSettingHint => 'Dane z Health Connect w Postępach';

  @override
  String get healthPickTitle => 'Dane zdrowotne';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Serce';

  @override
  String get healthGroupVitals => 'Parametry życiowe';

  @override
  String get healthGroupActivity => 'Aktywność';

  @override
  String get healthRestingHr => 'Tętno spoczynkowe';

  @override
  String get healthHeartRate => 'Średnie tętno';

  @override
  String get healthHrv => 'Zmienność rytmu serca';

  @override
  String get healthSpo2 => 'Natlenienie krwi';

  @override
  String get healthRespiration => 'Częstość oddechów';

  @override
  String get healthBloodPressure => 'Ciśnienie krwi';

  @override
  String get healthTemperature => 'Temperatura ciała';

  @override
  String get healthSleep => 'Sen';

  @override
  String get healthDistance => 'Dystans';

  @override
  String get healthFloors => 'Pokonane piętra';

  @override
  String get healthElevation => 'Przewyższenie';

  @override
  String get healthActiveKcal => 'Aktywne kalorie';

  @override
  String get healthNoData => 'Brak danych';

  @override
  String get healthReadFailed => 'Nie udało się odczytać';

  @override
  String get healthAllow => 'Dotknij, aby zezwolić';

  @override
  String get healthLast7 => 'Ostatnie 7 dni';

  @override
  String get healthAvg30 => 'Średnia 30 dni';

  @override
  String get healthLow => 'Najniższe';

  @override
  String get healthHigh => 'Najwyższe';

  @override
  String get healthFrom => 'Z Health Connect · ostatnie 30 dni';

  @override
  String get healthBpm => 'uderz./min';

  @override
  String get healthBreaths => 'oddech./min';

  @override
  String get weekTab => 'Tydzień';

  @override
  String get muscleSetsList => 'Serie na mięsień';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Opcjonalne. Zostaw puste to, czego nie ma na etykiecie.';

  @override
  String get sessionPhotos => 'Zdjęcia z treningu';

  @override
  String get sessionPhotosAdd => 'Dodaj zdjęcia';

  @override
  String get sessionPhotosHint => 'Trafiają też do Twoich zdjęć.';

  @override
  String get ladderTitle => 'Progresja';

  @override
  String get ladderHint =>
      'Ułóż kroki od najłatwiejszego do najtrudniejszego. Gdy zrobisz 3 serie po 8 dwa treningi z rzędu (5 w wolnych), StrideLift zaproponuje następny.';

  @override
  String get ladderBuiltIn =>
      'Bazuje na progresji aplikacji. Dodaj, usuń lub przestaw kroki, a stanie się progresją tej rutyny.';

  @override
  String get ladderNone => 'Jeszcze brak. Dotknij, aby utworzyć.';

  @override
  String ladderStep(int n, int total) {
    return 'Krok $n z $total';
  }

  @override
  String get ladderAdd => 'Dodaj krok';

  @override
  String get ladderInRoutine => 'W rutynie';

  @override
  String get ladderClear => 'Użyj tej z aplikacji';

  @override
  String get ladderPick => 'Wybierz krok';

  @override
  String get periodWeek => 'w tym tygodniu';

  @override
  String get periodMonth => 'w tym miesiącu';

  @override
  String get periodYear => 'w tym roku';

  @override
  String get periodAll => 'od początku';

  @override
  String get settingsSearch => 'Szukaj w ustawieniach';

  @override
  String get settingsNoResults => 'Brak ustawienia o tej nazwie';

  @override
  String get settingsGroupApp => 'Twoja aplikacja';

  @override
  String get settingsGroupHome => 'Start i dodatki';

  @override
  String get settingsGroupData => 'Dane i pomoc';

  @override
  String get healthAllowAll => 'Włącz wszystko';

  @override
  String get healthSeeAll => 'Zobacz wszystko';

  @override
  String get healthPinTitle => 'Na karcie';

  @override
  String get healthPinHint => 'Wybierz do 3 na kartę Postępów.';

  @override
  String get blurSetting => 'Efekty rozmycia';

  @override
  String get blurSettingHint => 'Wyłącz, jeśli telefon zwalnia';

  @override
  String get lowEndTitle => 'Twój telefon ma mało pamięci';

  @override
  String get lowEndBody =>
      'Bez rozmycia wszystko działa płynniej. Możesz je przywrócić w Ustawienia → Ogólne.';

  @override
  String get lowEndOff => 'Wyłącz rozmycie';

  @override
  String get lowEndKeep => 'Zostaw';

  @override
  String get momentsThisMonth => 'W tym miesiącu';

  @override
  String get momentsDays => 'Dni ze zdjęciem';

  @override
  String get awardsPick => 'Wybierz do profilu';

  @override
  String get awardsPickHint => 'Dotknij tych, które chcesz w profilu';

  @override
  String get gymPassPicture => 'Zapisz zdjęcie kodu';

  @override
  String get gymPassPictureHint =>
      'Dla kodów, których aplikacja nie odczyta: pokazuje zdjęcie przy pełnej jasności';

  @override
  String get gymPassPictureFormat => 'Zdjęcie';

  @override
  String get gymPassUsePicture => 'Zapisz zdjęcie';

  @override
  String get gymPassChangePicture => 'Zmień zdjęcie';

  @override
  String get cropTitle => 'Przytnij kod';

  @override
  String get cropHint => 'Przeciągnij rogi, aby został tylko kod';

  @override
  String get rotatePhoto => 'Obróć';

  @override
  String get cardioNoSets => 'Cardio nie wlicza się do tygodniowych serii na mięsień';

  @override
  String get countsAsWater => 'Liczy się jako woda';

  @override
  String get countsAsWaterHint => 'Dla shake\'ów na wodzie: zapisanie doliczy się też do wody';

  @override
  String get waterPerServing => 'Woda na porcję';

  @override
  String get estOneRm => 'szacowany 1RM';

  @override
  String get newInWorkout => 'Nowe w tym treningu';

  @override
  String newInWorkoutHint(String routine) {
    return 'Dodaj je do $routine z seriami, które właśnie zrobiłeś. Reszta planu się nie zmienia.';
  }

  @override
  String get addedToRoutine => 'Dodano';

  @override
  String get addShort => 'Dodaj';

  @override
  String get allTimeLifted => 'PODNIESIONE';

  @override
  String get pctBodyweight => '% masy ciała';

  @override
  String get ofBodyweight => 'twojej masy ciała';

  @override
  String get recoveryStateMid => 'Regeneruje się';

  @override
  String get recoveryStateReady => 'Gotowy';

  @override
  String recoveringIn(String time) {
    return 'Regeneracja za $time';
  }

  @override
  String readyIn(String time) {
    return 'Gotowy za $time';
  }

  @override
  String get recoveryReadyNow => 'Gotowy do kolejnego treningu';

  @override
  String get restAfterThisSet => 'Przerwa po tej serii';

  @override
  String restUsual(String time) {
    return 'Zwykle: $time';
  }

  @override
  String get restJustToday => 'Tylko dla tej serii, dziś';

  @override
  String get restUseUsual => 'Wróć do zwykłej przerwy';

  @override
  String get restChange => 'Zmień';

  @override
  String get noRestTimer => 'Bez minutnika';

  @override
  String get sessionMuscles => 'Mięśnie w tym treningu';

  @override
  String get sessionMusclesHint =>
      'Blade jeszcze przed tobą, jaskrawe zrobione. Serie na mięsień, pomocnicze liczą się w połowie.';

  @override
  String get miniBodySetting => 'Mała mapa mięśni przy planach';

  @override
  String get miniBodySettingHint => 'Mięśnie każdej rutyny';

  @override
  String get balanceTitle => 'Równowaga siły';

  @override
  String get balanceWhy => 'Jak to działa';

  @override
  String get balanceGood => 'Twoje podstawowe ćwiczenia są w równowadze';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift odstaje: brakuje ok. $gap';
  }

  @override
  String get balanceHint =>
      'Porównuje twoje szacowane 1RM z ostatnich 4 miesięcy z klasycznymi proporcjami: przysiad 100%, martwy ciąg 120%, wyciskanie leżąc 75%, wiosłowanie 52%, wyciskanie nad głowę 45%. Ćwiczenie dużo poniżej reszty to zwykle słaby punkt.';

  @override
  String get balanceEven => 'W równowadze';

  @override
  String get balanceBehindShort => 'Z tyłu';

  @override
  String get balanceAheadShort => 'Z przodu';

  @override
  String get holdProgress => 'Progresja czasem';

  @override
  String get holdProgressHint => 'Dodaje sekundy, gdy wytrzymasz każdą serię';

  @override
  String holdProgressOn(int s) {
    return '+$s s za każdym razem, gdy wytrzymasz każdą serię';
  }

  @override
  String get paceTitle => 'Tempo tygodniowe';

  @override
  String get paceOn => 'Dobre tempo';

  @override
  String get paceTooFast => 'Szybciej niż twój zakres';

  @override
  String get paceTooSlow => 'Wolniej niż twój zakres';

  @override
  String get paceWrongWay => 'W przeciwną stronę';

  @override
  String get paceDrifting => 'Waha się bardziej, niż pozwala utrzymanie';

  @override
  String get paceSetAim => 'Dotknij, aby wybrać cel';

  @override
  String get paceBasis => 'Trend twoich ważeń z ostatnich 3 tygodni, żeby słona kolacja cię nie zmyliła.';

  @override
  String get paceAimTitle => 'Jaki masz cel?';

  @override
  String get paceAimHint => 'Karta powie, czy tempo pasuje';

  @override
  String get paceLose => 'Schudnąć';

  @override
  String get paceHold => 'Utrzymać';

  @override
  String get paceGain => 'Przytyć';

  @override
  String get paceAuto => 'Automatycznie';

  @override
  String get paceLoseRange => '0,5–1% masy ciała tygodniowo';

  @override
  String get paceHoldRange => 'W granicach 0,25% tygodniowo';

  @override
  String get paceGainRange => '0,25–0,5% masy ciała tygodniowo';

  @override
  String get paceAutoHint => 'Z twojej docelowej wagi';

  @override
  String get weekShort => 'tydz.';

  @override
  String get weightStack => 'Stos ciężarów';

  @override
  String get weightStackHint =>
      'Ciężary, które ta maszyna ma naprawdę. + i −, progresja i rozładowania trafiają tylko w nie.';

  @override
  String get weightStackOff => 'Wyłączony: zwykłe skoki';

  @override
  String get stackFrom => 'Od';

  @override
  String get stackTo => 'Do';

  @override
  String get stackEvery => 'Co';

  @override
  String get stackFill => 'Wypełnij stos';

  @override
  String get stackTapToFix => 'Dotknij ciężaru, aby poprawić nietypowy lub go usunąć.';

  @override
  String get stackAddWeight => 'Dodaj ciężar';

  @override
  String get stackEditWeight => 'Ciężar na bolcu';

  @override
  String get stackClear => 'Usuń stos';

  @override
  String stackCount(int n) {
    return '$n ciężarów';
  }

  @override
  String get healthLinksTitle => 'Z twoimi treningami';

  @override
  String get healthLinkHeart => 'Tętno z zegarka';

  @override
  String get healthLinkHeartHint => 'Średnie i maksymalne tętno każdego treningu, z dowolnego zegarka';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Ważenia z innych aplikacji';

  @override
  String get healthLinkWeightHint =>
      'Ważenia z twojej wagi z ostatnich 30 dni. Nigdy nie nadpisuje tego, co wpisałeś.';

  @override
  String get healthLinkDenied => 'Health Connect nie dało uprawnień';

  @override
  String get healthOpenSettings => 'Otwórz';

  @override
  String hrMaxShort(int bpm) {
    return 'maks. $bpm';
  }

  @override
  String get setNote => 'Notatka do tej serii';

  @override
  String get setNoteHint => 'Chwyt, ból, wskazówka, która zadziałała…';

  @override
  String setNoteLast(String note) {
    return 'Ostatnio: $note';
  }

  @override
  String get lastTimeNotes => 'Ostatnio';

  @override
  String setNoteLine(int n, String note) {
    return 'Seria $n · $note';
  }

  @override
  String get newMeasure => 'Nowy pomiar';

  @override
  String get newMeasureHint => 'Co chcesz śledzić: nadgarstek, tętno spoczynkowe, wodę w ciele…';

  @override
  String get measureKindLength => 'Długość';

  @override
  String get measureKindLengthHint => 'W cm lub calach, jak pozostałe';

  @override
  String get measureKindOther => 'Inny';

  @override
  String get measureKindOtherHint => 'Z własną jednostką';

  @override
  String get measureUnit => 'Jednostka';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Nadgarstek, tętno spoczynkowe…';

  @override
  String get measureRename => 'Zmień nazwę';

  @override
  String measureDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get measureDeleteBody => 'Wszystkie zapisane wartości też znikną.';

  @override
  String get measureDelete => 'Usuń ten pomiar';

  @override
  String get measureEvery => 'Przypominaj o mierzeniu';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Za $n dni',
      one: 'Jutro',
      zero: 'Dziś',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Czas się zmierzyć';

  @override
  String get notifMeasureChannel => 'Pomiary ciała';

  @override
  String get notifMeasureChannelWhy => 'Przypomnienie, gdy czas znów się zmierzyć.';

  @override
  String get notifMeasureTitle => 'Czas się zmierzyć';

  @override
  String notifMeasureBody(int n) {
    return '$n dni od ostatniego razu. To samo miejsce, ta sama pora dnia.';
  }

  @override
  String get healthLinkWrite => 'Zapisuj treningi';

  @override
  String get healthLinkWriteHint =>
      'Każdy ukończony trening trafia do Health Connect z godziną i rodzajem, żeby inne aplikacje też go liczyły. Wysyła też ostatnie 30 dni.';

  @override
  String get healthWorkoutTitle => 'Trening';

  @override
  String get circuits => 'Obwody na czas';

  @override
  String get circuitsHint => 'Praca i przerwa na zegarze, runda po rundzie';

  @override
  String get newCircuit => 'Nowy obwód';

  @override
  String get editCircuit => 'Edytuj obwód';

  @override
  String get circuitDefaultName => 'Obwód';

  @override
  String get circuitNameHint => 'Nazwa, np. Finisher brzucha';

  @override
  String get circuitRounds => 'Rundy';

  @override
  String get circuitRoundRest => 'Przerwa między rundami';

  @override
  String get circuitWork => 'Praca';

  @override
  String get circuitRest => 'Przerwa';

  @override
  String get circuitAdd => 'Dodaj ćwiczenie';

  @override
  String get circuitEmpty =>
      'Dodaj ćwiczenia w kolejności wykonywania. Jedno może być dwa razy, np. deska boczna na każdą stronę.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps ćwiczeń',
      few: '$steps ćwiczenia',
      one: '1 ćwiczenie',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds rund',
      few: '$rounds rundy',
      one: '1 runda',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Start';

  @override
  String get circuitGetReady => 'Przygotuj się';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Runda $n z $total';
  }

  @override
  String circuitNext(String name) {
    return 'Następne: $name';
  }

  @override
  String get circuitFinishLine => 'Ostatnie i koniec';

  @override
  String get circuitDone => 'Obwód zrobiony';

  @override
  String circuitDoneBody(String time) {
    return '$time · zapisano w historii';
  }

  @override
  String get circuitStopTitle => 'Zatrzymać obwód?';

  @override
  String get circuitStopBody => 'To, co już zrobiłeś, zapisze się w historii.';

  @override
  String get circuitStop => 'Zatrzymaj';

  @override
  String get circuitKeepGoing => 'Dalej';

  @override
  String circuitDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get circuitDeleteBody => 'Treningi zrobione z nim zostają w historii.';

  @override
  String get circuitPickExercise => 'Wybierz ćwiczenie';

  @override
  String get circuitNoSteps => 'Dodaj co najmniej jedno ćwiczenie';

  @override
  String get circuitPrevious => 'Poprzednie';

  @override
  String get circuitUpNext => 'Teraz';

  @override
  String get foodGroupNew => 'Nowa kategoria';

  @override
  String get foodGroupHint => 'Dania gotowe, mrożonki…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n produktu',
      many: '$n produktów',
      few: '$n produkty',
      one: '1 produkt',
      zero: 'Brak produktów',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Usunąć $name?';
  }

  @override
  String get foodGroupDeleteBody => 'Twoje produkty zostaną, tylko bez tej kategorii.';

  @override
  String onbHello(String name) {
    return 'Cześć, $name';
  }

  @override
  String get onbPlaceHero => 'ćwiczeń do zrobienia';

  @override
  String get settingsRests => 'Przerwy';

  @override
  String get settingsDuring => 'Podczas treningu';

  @override
  String get settingsLook => 'Wygląd';

  @override
  String get importCardTitle => 'Przenieś tu swoje treningi';

  @override
  String get importCardBody => 'Z Hevy, Strong, FitNotes i innych';

  @override
  String get checkInTitle => 'Jak się czułeś?';

  @override
  String get checkInSleep => 'Sen';

  @override
  String get checkInEnergy => 'Energia';

  @override
  String get checkInSkip => 'Opcjonalne';

  @override
  String get checkInLevel1 => 'Fatalnie';

  @override
  String get checkInLevel2 => 'Słabo';

  @override
  String get checkInLevel3 => 'W porządku';

  @override
  String get checkInLevel4 => 'Dobrze';

  @override
  String get checkInLevel5 => 'Świetnie';

  @override
  String get checkInSetting => 'Sen i energia';

  @override
  String get checkInSettingHint => 'Pytaj po każdym treningu';

  @override
  String get readinessTitle => 'Sen i energia';

  @override
  String get readinessWaiting => 'Oceniaj dalej treningi';

  @override
  String get readinessWaitingHint =>
      'Po kilku dobrych i złych dniach zobaczysz, jak zmieniają twoje ciężary.';

  @override
  String readinessSleepLess(int n) {
    return 'W dni z krótkim snem podnosisz o $n% mniej';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Ciekawe: w dni z krótkim snem podnosisz o $n% więcej';
  }

  @override
  String get readinessSleepNone => 'Sen prawie nie zmienia twoich ciężarów';

  @override
  String readinessEnergyLess(int n) {
    return 'W dni z małą energią podnosisz o $n% mniej';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'W dni z małą energią i tak podnosisz o $n% więcej';
  }

  @override
  String get readinessEnergyNone => 'Energia prawie nie zmienia twoich ciężarów';

  @override
  String get readinessHint => 'Porównuje każde szacowane 1RM z twoim najlepszym z poprzednich 90 dni.';

  @override
  String get readinessLast30 => 'Średnia z ostatnich 30 dni';

  @override
  String get kindSport => 'Sport';

  @override
  String get clearWorkouts => 'Usuń tylko treningi';

  @override
  String get clearWorkoutsNone => 'Nie ma treningów do usunięcia';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Usunąć $n treningu?',
      many: 'Usunąć $n treningów?',
      few: 'Usunąć $n treningi?',
      one: 'Usunąć 1 trening?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Znikną historia, rekordy i medale. Zostaną plany, ćwiczenia, zdjęcia, pomiary, odżywianie i ustawienia. Najpierw wyeksportuj kopię, jeśli możesz chcieć je odzyskać.';

  @override
  String get clearWorkoutsConfirm => 'Usuń treningi';

  @override
  String get clearWorkoutsDone => 'Treningi usunięte';

  @override
  String get reportTitle => 'Raport';

  @override
  String get reportHint => 'Wybierz daty i udostępnij jako PDF lub CSV';

  @override
  String get reportCustom => 'Inne';

  @override
  String get reportPickRange => 'Wybierz daty';

  @override
  String get reportEmpty => 'Nic nie zapisano między tymi datami.';

  @override
  String get reportKicker => 'RAPORT TRENINGOWY';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia',
      many: '$n dni',
      few: '$n dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'TRENINGI';

  @override
  String get reportPerWeek => 'NA TYDZIEŃ';

  @override
  String get reportHours => 'GODZINY';

  @override
  String get reportVsPrev => 'Procenty porównują z tą samą liczbą dni tuż przed.';

  @override
  String get reportRecords => 'Nowe rekordy';

  @override
  String get reportLifts => 'Ćwiczenia';

  @override
  String get reportSessionsCol => 'DNI';

  @override
  String get reportBestCol => 'NAJLEPSZE 1RM';

  @override
  String get reportChangeCol => 'ZMIANA';

  @override
  String get reportBestHint =>
      'Najlepsze 1RM jest szacowane z twoich serii. Zmiana porównuje pierwszy i ostatni dzień ćwiczenia w tym raporcie.';

  @override
  String get reportMuscles => 'Serie na mięsień';

  @override
  String get reportBody => 'Ciało i regeneracja';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Odżywianie · średnia z $n dnia',
      many: 'Odżywianie · średnia z $n dni',
      few: 'Odżywianie · średnia z $n dni',
      one: 'Odżywianie · średnia z 1 dnia',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nowego rekordu',
      many: '$n nowych rekordów',
      few: '$n nowe rekordy',
      one: '1 nowy rekord',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ćwiczenia',
      many: '$n ćwiczeń',
      few: '$n ćwiczenia',
      one: '1 ćwiczenie',
    );
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal i $protein g białka dziennie · zapisane dni: $days';
  }

  @override
  String get reportSharePdf => 'Udostępnij PDF';

  @override
  String get reportShareCsv => 'Eksportuj CSV';

  @override
  String get reportChooseCsv => 'Wybierz, które pliki CSV udostępnić.';

  @override
  String get reportWeighIns => 'Ważenia';

  @override
  String get reportSessionDetails => 'Szczegóły sesji';

  @override
  String get reportShareCsvBoth => 'Eksportuj CSV (treningi i odżywianie)';

  @override
  String fastMinutes(int n) {
    return '$n min';
  }

  @override
  String fastHours(int n) {
    return '$n godz.';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h godz. $m min';
  }

  @override
  String get fastTracker => 'Post przerywany';

  @override
  String get fdTitle => 'Fasting days';

  @override
  String get fdOpenHint => 'Every week, on Ekadashi or for several days';

  @override
  String get fdAsk => 'Fasting today?';

  @override
  String get fdAskDay => 'Fasting day?';

  @override
  String get fdMeal => 'One meal';

  @override
  String get fdAddMeal => 'Add your meal';

  @override
  String get fdFruits => 'Fruits and fasting food';

  @override
  String get fdVrat => 'One meal of fasting food';

  @override
  String get fdMealHint => 'Eat once, until you are full';

  @override
  String get fdFruitsHint => 'Fruit, milk, nuts, sabudana, makhana, through the day';

  @override
  String get fdVratHint => 'One full meal without grains and dal';

  @override
  String get fdDayMeal => 'Fasting day, one meal';

  @override
  String get fdDayFruits => 'Fasting day, fruits and fasting food';

  @override
  String get fdDayVrat => 'Fasting day, one meal of fasting food';

  @override
  String get fdNone => 'Not a fasting day';

  @override
  String get fdNotToday => 'Not today';

  @override
  String get fdChange => 'Change';

  @override
  String get fdYes => 'Yes';

  @override
  String fdYesSaid(String kind) {
    return 'Yes, $kind';
  }

  @override
  String get fdEkaToday => 'Ekadashi today';

  @override
  String get fdBothToday => 'Ekadashi today, and your own fasting day';

  @override
  String get fdTomorrow => 'Tomorrow is a fasting day';

  @override
  String get fdTomorrowEka => 'Tomorrow is Ekadashi';

  @override
  String get fdFirst =>
      'On a fasting day the app does not ask about missing meals, and your other days keep their normal goal. Water is good all day.';

  @override
  String get fdSafe => 'If you feel dizzy, weak or ill, stop and eat.';

  @override
  String get fdDoctor => 'With diabetes, high blood pressure or regular medicines, ask your doctor first.';

  @override
  String get fdDoctorAsk =>
      'Because of an answer you gave: fasting can change your blood sugar or blood pressure, and how medicines work. Please ask your doctor first.';

  @override
  String get fdTimer => 'Run the fasting timer too';

  @override
  String fdTimerFrom(String time) {
    return 'From your last meal, $time';
  }

  @override
  String get fdPlateMeal => 'Add your meal when you eat. Water is good all day.';

  @override
  String get fdPlateFruits => 'Add what you eat. Water is good all day.';

  @override
  String get fdEkaOn => 'Fast on Ekadashi';

  @override
  String get fdPlateAsk => 'Answer below, or log as always.';

  @override
  String get fdPlateAfter => 'Your meal is logged. Water is good all day.';

  @override
  String get fdLower => 'Today may be lower, that is fine.';

  @override
  String fdWithout(int n, String energy) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Without $n fasting days: $energy a day',
      one: 'Without 1 fasting day: $energy a day',
    );
    return '$_temp0';
  }

  @override
  String get fdCount => 'Fasting days';

  @override
  String get fdWeekly => 'Every week on';

  @override
  String get fdWeeklyNone => 'Tap the days you fast every week';

  @override
  String get fdEka => 'Ekadashi';

  @override
  String get fdEkaHint => 'About twice a month. The dates are worked out on your phone.';

  @override
  String get fdEkaKind => 'What you do';

  @override
  String get fdEkaAsk => 'Ask me each time';

  @override
  String get fdEkaLater => 'My calendar is often one day later';

  @override
  String get fdEkaLaterHint => 'Many Vaishnava calendars, like ISKCON';

  @override
  String get fdEkaIndia => 'Use the dates for India';

  @override
  String get fdEkaIndiaHint => 'Off: worked out for where you are';

  @override
  String get fdEkaMove => 'Your calendar says another day? Move the date.';

  @override
  String fdEarlier(String date) {
    return '$date: one day earlier';
  }

  @override
  String fdLater(String date) {
    return '$date: one day later';
  }

  @override
  String get fdMoved => 'Moved by you';

  @override
  String get fdSpans => 'Several days';

  @override
  String get fdSpanAdd => 'Add dates, for example Navratri';

  @override
  String get fdSpanPick => 'First and last day';

  @override
  String get fdRemind => 'Remind me the evening before';

  @override
  String get fdRemindHint => 'One quiet note at 7 in the evening';

  @override
  String get fdNote => 'These days count by themselves. You can change any day on Food or in the calendar.';

  @override
  String get fdNotEka => 'Usually not on Ekadashi';

  @override
  String get fdNotFast => 'Usually not on a fasting day';

  @override
  String get fdFine => 'Fine for me';

  @override
  String get fdFineSaid => 'The app will not mark this food again';

  @override
  String get fdFineBody =>
      'Customs differ from family to family. If you eat this on fasting days, tell the app once.';

  @override
  String get rdFast => 'Go lighter today, and train close to your meal';

  @override
  String get rdShortFast => 'Go lighter today, and train close to your meal';

  @override
  String get rdWhyFast => 'Fasting day';

  @override
  String get epCheckFast =>
      'You had fasting days in this time. They change your weight and your average, so your numbers stay as they are.';

  @override
  String get helpFdQ => 'How do I set a fasting day, like Monday or Ekadashi?';

  @override
  String helpFdA(String row) {
    return 'Open Food, tap the three dots and choose “$row”. There you can also set every week, Ekadashi and several days.';
  }

  @override
  String get helpFdWords => 'vrat upvas ekadashi navratri fast fasting monday somvar';

  @override
  String fastTitle(int fast, int eat) {
    return 'Post $fast:$eat';
  }

  @override
  String get fastOptions => 'Opcje postu';

  @override
  String get fastWindowOpen => 'Okno jedzenia otwarte';

  @override
  String get fastLeft => 'Zostało';

  @override
  String get fastDoneLabel => 'Cel osiągnięty';

  @override
  String get fastIdle => 'Zacznij po ostatnim posiłku';

  @override
  String fastLast(String time) {
    return 'Ostatni post: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n z rzędu';
  }

  @override
  String fastReached(String time) {
    return '$time ponad cel';
  }

  @override
  String fastEndsAt(String time) {
    return 'Kończy się o $time';
  }

  @override
  String fastSince(String time) {
    return 'Od $time';
  }

  @override
  String get fastStartedAt => 'Kiedy zacząłeś post?';

  @override
  String get fastStart => 'Zacznij post';

  @override
  String fastFromMeal(String time) {
    return 'Od $time';
  }

  @override
  String get fastEnd => 'Zakończ post';

  @override
  String get fastCancel => 'Anuluj ten post';

  @override
  String get fastPlan => 'Plan postu';

  @override
  String get fastPlanHint => 'Godziny postu : godziny jedzenia';

  @override
  String get fastThisWeek => 'Ostatnie 7 dni';

  @override
  String get fastCount => 'Posty';

  @override
  String get fastReachedCount => 'Udane';

  @override
  String get fastAverage => 'Średnio';

  @override
  String get fastHistory => 'Ostatnie posty';

  @override
  String get notifFastLiveChannel => 'Post w toku';

  @override
  String get notifFastLiveChannelWhy => 'Spokojne odliczanie podczas postu.';

  @override
  String get notifRecoveryChannel => 'Recovery timer';

  @override
  String get notifRecoveryChannelWhy => 'Tells you when a sauna or cold plunge phase is over';

  @override
  String get notifRecoveryLiveChannel => 'Recovery in progress';

  @override
  String get notifRecoveryLiveChannelWhy => 'Shows the running sauna or cold plunge timer.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Goal at $time';
  }

  @override
  String get notifRecoveryGoal => 'Goal reached';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done over · $next now';
  }

  @override
  String get notifFastChannel => 'Post';

  @override
  String get notifFastChannelWhy => 'Daje znać, gdy post się skończy.';

  @override
  String get notifFastLiveTitle => 'Post';

  @override
  String notifFastLiveBody(String time) {
    return 'Okno jedzenia otwiera się o $time';
  }

  @override
  String get notifFastDoneTitle => 'Post zakończony';

  @override
  String notifFastDoneBody(int n) {
    return '$n godz. Okno jedzenia jest otwarte.';
  }

  @override
  String get newExerciseHint => 'Wymagana jest tylko nazwa. Reszta pomaga, ale możesz dodać ją później.';

  @override
  String get supportThanksTitle => 'Dzięki, że tu jesteś 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift jest darmowy i zawsze będzie, bez reklam i bez haczyków.\n\nJeśli pomaga ci trenować, postawienie mi kawy poprawi mi dzień ☕\nA jeśli nie możesz, nic nie szkodzi: gwiazdka na GitHubie też ⭐';

  @override
  String get perfSetting => 'Wydajność';

  @override
  String get perfSheetHint => 'Ile z twojego telefonu używa StrideLift. Każdą część możesz zmienić poniżej.';

  @override
  String get perfLite => 'Oszczędny';

  @override
  String get perfLiteHint => 'Bez rozmycia i ze spokojniejszym ruchem. Dla telefonów, które sobie nie radzą.';

  @override
  String get perfBalanced => 'Zrównoważony';

  @override
  String get perfBalancedHint => 'Rozmycie i animacje bez drenowania baterii.';

  @override
  String get perfMax => 'Maksymalny';

  @override
  String perfMaxHint(int hz) {
    return 'Dokładniejsze rozmycie i ekran $hz Hz. Dla topowych telefonów.';
  }

  @override
  String get perfMaxHintNoHz => 'Wszędzie dokładniejsze rozmycie. Dla topowych telefonów.';

  @override
  String get perfCustom => 'Własny';

  @override
  String get perfTweak => 'Dostrajanie';

  @override
  String get perfFine => 'Dokładne rozmycie';

  @override
  String get perfFineHint => 'Miększe krawędzie i ostrzejsze tło za panelami';

  @override
  String perfHz(int hz) {
    return 'Ekran $hz Hz';
  }

  @override
  String get perfHzHint => 'Wszystko przewija się płynniej, kosztem odrobiny baterii';

  @override
  String get lowEndLiteBody =>
      'Tryb oszczędny (bez rozmycia, spokojniejszy ruch) będzie na nim płynniejszy. Zmienisz to w Ustawienia → Ogólne → Wydajność.';

  @override
  String get lowEndLiteOn => 'Włącz tryb oszczędny';

  @override
  String get dayOffHint => 'Seria i przypomnienie zostawią ten dzień w spokoju';

  @override
  String get dayOffTrained => 'Trenowałem, tylko nie zapisałem';

  @override
  String get dayOffSick => 'Choroba';

  @override
  String get dayOffTravel => 'Podróż';

  @override
  String get dayOffInjury => 'Kontuzja';

  @override
  String get dayOffRest => 'Odpoczynek';

  @override
  String get altsTitle => 'Zamienniki';

  @override
  String get altsHint => 'Gdy maszyna jest zajęta';

  @override
  String altsPickHint(int count) {
    return 'Wybierz do $count. Gdy maszyna jest zajęta, zamienisz jednym dotknięciem.';
  }

  @override
  String get placeDumbbells => 'Hantle';

  @override
  String get dumbbellsHint =>
      'Waga jednego hantla. Progresja i przyciski + i − trafią tutaj tylko w te wartości.';

  @override
  String get dumbbellOther => 'Inna waga';

  @override
  String get tuneTitle => 'Dzisiejsza objętość';

  @override
  String get tuneHint => 'Powiedz mi, jak czuł się każdy mięsień, a dopasuję serie na następny raz.';

  @override
  String get tuneLess => 'Za mało';

  @override
  String get tuneRight => 'W sam raz';

  @override
  String get tuneMore => 'Za dużo';

  @override
  String tuneNext(String sets, String name) {
    return 'Następnym razem: $sets z $name';
  }

  @override
  String get tuneSame => 'Następnym razem bez zmian';

  @override
  String get tuneSetting => 'Dopasuj serie do mięśni';

  @override
  String get tuneSettingHint => 'Po treningu oceń każdy mięsień, a serie się dopasują';

  @override
  String insightLoad(int pct) {
    return '$pct % więcej serii niż w zwykłym tygodniu. Uważaj na regenerację.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: nietrenowane od $days dni.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Pchasz więcej, niż ciągniesz: $a serii wobec $b w cztery tygodnie.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Ciągniesz więcej, niż pchasz: $a serii wobec $b w cztery tygodnie.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: o $pct % silniej niż w zeszłym miesiącu.';
  }

  @override
  String recapPull(String month) {
    return 'Ciągnij dalej, aby zobaczyć swój $month';
  }

  @override
  String get recapRelease => 'Puść';

  @override
  String recapHi(String name) {
    return 'Cześć, $name';
  }

  @override
  String recapReady(String month) {
    return 'Zobaczymy Twój $month?';
  }

  @override
  String get recapGo => 'Zaczynamy';

  @override
  String recapEmpty(String month) {
    return 'Brak treningów: $month. Pierwszy wszystko odblokuje.';
  }

  @override
  String get recapClose => 'Zamknij';

  @override
  String get recapShare => 'Udostępnij';

  @override
  String get recapWorkoutsKicker => 'W tym miesiącu masz';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'treningu',
      many: 'treningów',
      few: 'treningi',
      one: 'trening',
    );
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'W $n różnych dni',
      many: 'W $n różnych dni',
      few: 'W $n różne dni',
      one: 'Jednego dnia',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Czas pod sztangą';

  @override
  String recapLongest(String time, String date) {
    return 'Najdłuższa sesja: $time, $date';
  }

  @override
  String get recapVolumeKicker => 'Przerzuciłeś';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Jak podnieść $count samochodu',
      many: 'Jak podnieść $count samochodów',
      few: 'Jak podnieść $count samochody',
      one: 'Jak podnieść samochód',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Najwięcej: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Mięsień miesiąca';

  @override
  String get recapRecordsKicker => 'Nowe rekordy';

  @override
  String recapNoRecords(int n) {
    return 'Tym razem bez rekordów, ale serie na koncie: $n.';
  }

  @override
  String get recapHabitKicker => 'Twoja pora';

  @override
  String recapHabitStart(String time) {
    return 'Zwykle zaczynasz o $time';
  }

  @override
  String get recapShareKicker => 'Twój miesiąc, gotowy do udostępnienia';

  @override
  String get recapTickWorkouts => 'Treningi';

  @override
  String get recapTickTime => 'Czas';

  @override
  String get recapTickVolume => 'Obciążenie';

  @override
  String get recapTickRecords => 'Rekordy';

  @override
  String recapAvg(int n) {
    return 'Średnio $n min na trening';
  }

  @override
  String get recapLiftKicker => 'Ćwiczenie miesiąca';

  @override
  String get recapBest => 'Najlepszy';

  @override
  String get recapTimes => 'Dni';

  @override
  String get recapDaysLabel => 'Dni';

  @override
  String get recapAvgLabel => 'Średnio';

  @override
  String recapCalendarLine(int workouts, int days) {
    return 'Treningi: $workouts, dni: $days';
  }

  @override
  String get recapFavLabel => 'Twój dzień';

  @override
  String get recapWatermark => 'darmowy dziennik treningów';

  @override
  String get recapTickSteps => 'Kroki';

  @override
  String get recapTickFood => 'Jedzenie';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningach',
      one: 'jednym treningu',
    );
    return '$minutes min w $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu cardio',
      many: '$n treningów cardio',
      few: '$n treningi cardio',
      one: 'Jeden trening cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Twój ulubiony: $name';
  }

  @override
  String get recapStepsKicker => 'Przeszedłeś';

  @override
  String get recapStepsWord => 'kroków';

  @override
  String recapStepsAvg(String value) {
    return 'Średnio $value dziennie';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Najlepszy dzień: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Na Twoim talerzu';

  @override
  String get recapLiftRest => 'Tuż za nim';

  @override
  String recapSameAs(String month) {
    return 'Tak samo jak w: $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return 'O $value więcej niż w: $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return 'O $value mniej niż w: $month';
  }

  @override
  String get recapTickMedals => 'Medale';

  @override
  String get recapTickSleep => 'Sen';

  @override
  String get recapMedalsKicker => 'Zdobyte medale';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'I jeszcze $n',
      one: 'I jeszcze jeden',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Spałeś';

  @override
  String get recapSleepAvg => 'średnio na noc';

  @override
  String recapSleepBest(String value, String date) {
    return 'Najlepsza noc: $value, $date';
  }

  @override
  String get recapCardSummary => 'Podsumowanie';

  @override
  String get recapCardCalendar => 'Kalendarz';

  @override
  String get recapCardLift => 'Ćwiczenie';

  @override
  String get recapPeakKicker => 'Twoja najcięższa sesja';

  @override
  String get recapTickPeak => 'Sesja';

  @override
  String get recapFreshKicker => 'Pierwszy raz w tym miesiącu';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'nowego ćwiczenia',
      many: 'nowych ćwiczeń',
      few: 'nowe ćwiczenia',
      one: 'nowe ćwiczenie',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nowe';

  @override
  String get recapYearWorkoutsKicker => 'This year you trained';

  @override
  String get recapYearMuscleKicker => 'Muscle of the year';

  @override
  String get recapYearShareKicker => 'Your year, ready to share';

  @override
  String get recapYearLiftKicker => 'Exercise of the year';

  @override
  String get recapYearFreshKicker => 'First time this year';

  @override
  String get recapYearFoodStarKicker => 'Your food of the year';

  @override
  String recapBestMonth(String month, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return 'Best month: $month, with $_temp0';
  }

  @override
  String recapStreak(int n) {
    return 'Dni z rzędu: $n, Twoja najdłuższa seria';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu',
      many: '$n treningów',
      few: '$n treningi',
      one: '1 trening',
    );
    return 'Rok temu: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'W tym miesiącu pominięty: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'białka dziennie · cel $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Na talerzu $n dni',
      one: 'Na talerzu 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Białko · g/dzień';

  @override
  String get recapFoodGoalDays => 'Cel osiągnięty';

  @override
  String get recapFoodWaterLabel => 'Woda/dzień';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n dni', one: '1 dzień');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Twoje jedzenie miesiąca';

  @override
  String get onbSpeedTitle => 'Niech działa płynnie';

  @override
  String get onbSpeedWhy =>
      'Twój telefon chyba się męczy. Wyłącz to, a wszystko będzie płynniejsze: spróbuj i zobacz podgląd.';

  @override
  String get onbSpeedMotion => 'Animacje';

  @override
  String get onbSpeedBlurHint => 'Matowe szkło za panelami i paskami';

  @override
  String get onbSpeedMotionHint => 'Ekrany i panele, które się wsuwają';

  @override
  String get onbSpeedLater => 'Zmienisz to w każdej chwili w Ustawienia › Ogólne › Wydajność.';

  @override
  String get notifSoundSetting => 'Dźwięki powiadomień';

  @override
  String get notifSoundRowHint => 'Jak brzmi każdy rodzaj przypomnienia';

  @override
  String get notifSoundHint =>
      'Wybierz dźwięk dla każdego rodzaju przypomnienia. Z telefonu otwiera dźwięki telefonu, a na większości telefonów możesz tam dodać własną piosenkę.';

  @override
  String get notifSoundTrain => 'Treningi';

  @override
  String get notifSoundFood => 'Jedzenie, suplementy i post';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Zdjęcia i pomiary';

  @override
  String get notifSoundNormal => 'Zwykły';

  @override
  String get notifSoundPhone => 'Z telefonu';

  @override
  String get notifSoundSilent => 'Cichy';

  @override
  String get notifSoundPhoneHint => 'Dotknij, aby posłuchać. Zapisuje się od razu.';

  @override
  String get notifSoundMore => 'Inny plik…';

  @override
  String get notifSoundChange => 'Zmień';

  @override
  String get workoutNoteAdd => 'Przypięta notatka: siedzisko, chwyt, maszyna…';

  @override
  String get autoProgressSetting => 'Automatyczna progresja';

  @override
  String get autoProgressRowHint => 'Co proponuje na następny raz';

  @override
  String get autoProgressOff => 'Wyłączona';

  @override
  String get autoProgressWeight => 'Dodawaj ciężar';

  @override
  String get autoProgressReps => 'Dodawaj powtórzenia';

  @override
  String get autoProgressHint =>
      'Gdy zaczynasz trening, StrideLift wpisuje następny krok dla każdego ćwiczenia. Z Dodawaj powtórzenia dodajesz jedno powtórzenie na serię aż do 12, potem rośnie ciężar i wracasz do 8. Każde ćwiczenie nadal możesz dostroić na jego stronie.';

  @override
  String get noteFolders => 'Foldery';

  @override
  String get noteFolderNew => 'Nowy folder';

  @override
  String get noteFolderEdit => 'Edytuj folder';

  @override
  String get noteFolderName => 'Nazwa folderu';

  @override
  String get noteFolderLabel => 'Folder';

  @override
  String get noteFolderNone => 'Bez folderu';

  @override
  String get noteFolderDelete => 'Usunąć folder?';

  @override
  String get noteFolderDeleteBody => 'Notatki zostaną: po prostu wyjdą z folderu.';

  @override
  String get foodArchivedToast => 'Produkt zarchiwizowany';

  @override
  String get planArchivedToast => 'Plan zarchiwizowany';

  @override
  String get suppArchivedToast => 'Suplement zarchiwizowany';

  @override
  String get voiceSetting => 'Głos treningowy';

  @override
  String get voiceSettingHint => 'Zapowiada następną serię i odlicza koniec przerwy głosem telefonu';

  @override
  String get voiceHello => 'Głos włączony';

  @override
  String voiceRest(String time) {
    return 'Przerwa $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Dalej: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps powtórzeń z $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps powtórzeń';
  }

  @override
  String get voiceGo => 'Do dzieła!';

  @override
  String get deloadSetting => 'Tydzień odciążenia';

  @override
  String get deloadOff => 'Nigdy';

  @override
  String deloadEvery(int weeks) {
    return 'Co $weeks tyg.';
  }

  @override
  String get deloadHint =>
      'Co kilka tygodni lżejszy tydzień na regenerację: połowa serii i 10 % mniej ciężaru. Ten tydzień nie liczy się do progresji.';

  @override
  String get deloadRowHint => 'Lekki tydzień co kilka tygodni';

  @override
  String get deloadNow => 'Tydzień odciążenia';

  @override
  String get deloadNowHint => 'Dziś połowa serii i 10 % mniej ciężaru';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Za $weeks tygodnia',
      many: 'Za $weeks tygodni',
      few: 'Za $weeks tygodnie',
      one: 'W przyszłym tygodniu',
      zero: 'W tym tygodniu',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Trenuj normalnie';

  @override
  String get voiceSheetTitle => 'Jak działa głos';

  @override
  String get voicePointRest => 'Gdy odhaczysz serię, mówi ci czas przerwy i co będzie dalej.';

  @override
  String get voicePointCount => 'Odlicza 3, 2, 1 na koniec przerwy i woła cię z powrotem.';

  @override
  String get voicePointPhone => 'Używa głosu twojego telefonu i gra na tle twojej muzyki.';

  @override
  String get voiceTry => 'Wypróbuj głos';

  @override
  String get voiceNoEngine => 'Twój telefon nie ma włączonego syntezatora mowy.';

  @override
  String get voiceNoLang => 'Brakuje głosu dla twojego języka. Pobierz go w ustawieniach głosu w telefonie.';

  @override
  String get voiceOpenSettings => 'Ustawienia głosu';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minuty',
      many: '$count minut',
      few: '$count minuty',
      one: '1 minuta',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sekundy',
      many: '$count sekund',
      few: '$count sekundy',
      one: '1 sekunda',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'i';

  @override
  String get repRecordsTitle => 'Najlepszy ciężar według powtórzeń';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kapsułki',
      many: 'kapsułek',
      few: 'kapsułki',
      one: 'kapsułka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'tabletki',
      many: 'tabletek',
      few: 'tabletki',
      one: 'tabletka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'miarki',
      many: 'miarek',
      few: 'miarki',
      one: 'miarka',
    );
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'kropli',
      many: 'kropli',
      few: 'krople',
      one: 'kropla',
    );
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'porcji',
      many: 'porcji',
      few: 'porcje',
      one: 'porcja',
    );
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'j.m.';

  @override
  String get suppLeft => 'Zostało';

  @override
  String get suppLeftHint => 'Opcjonalnie';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Starczy na $n dnia',
      many: 'Starczy na $n dni',
      few: 'Starczy na $n dni',
      one: 'Starczy na 1 dzień',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n dnia',
      many: '$n dni',
      few: '$n dni',
      one: '1 dzień',
    );
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Skończyło się';

  @override
  String get lightSession => 'Lekki trening';

  @override
  String get lightSessionHint =>
      'Zapisany w historii i statystykach, ale nie zmienia twoich kolejnych celów.';

  @override
  String get lightSessionNote => 'Nie liczy się do progresji';

  @override
  String get lightSessionOff => 'Wyłącz';

  @override
  String get eachSideRepsHint =>
      'Zapisuj powtórzenia lewej i prawej strony osobno. Progresja idzie za słabszą stroną.';

  @override
  String get repsLeftCol => 'POWT. L';

  @override
  String get repsRightCol => 'POWT. P';

  @override
  String get repsLeftTitle => 'POWTÓRZENIA LEWA';

  @override
  String get repsRightTitle => 'POWTÓRZENIA PRAWA';

  @override
  String sidesReps(int l, int r) {
    return 'L$l P$r';
  }

  @override
  String get progSchemeTitle => 'Progresja ciężaru';

  @override
  String get groupMoveUp => 'Przesuń grupę w górę';

  @override
  String get groupMoveDown => 'Przesuń grupę w dół';

  @override
  String get mealAiRow => 'Zapytaj AI';

  @override
  String get mealAiRowHint => 'Skopiuj prośbę, wklej odpowiedź';

  @override
  String get mealAiTitle => 'Posiłki z AI';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Zapytaj';

  @override
  String get mealAiStepPaste => 'Wklej';

  @override
  String get mealAiWholeDay => 'Cały dzień';

  @override
  String get mealAiTarget => 'Cel';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Zostało ci dziś $kcal i $protein g białka';
  }

  @override
  String get mealAiStyle => 'Twój gust';

  @override
  String get mealAiTagProtein => 'Wysokobiałkowe';

  @override
  String get mealAiTagVeggie => 'Wegetariańskie';

  @override
  String get mealAiTagVegan => 'Wegańskie';

  @override
  String get mealAiTagNoGluten => 'Bez glutenu';

  @override
  String get mealAiTagNoLactose => 'Bez laktozy';

  @override
  String get mealAiTagQuick => 'Szybkie';

  @override
  String get mealAiTagNoCook => 'Bez gotowania';

  @override
  String get mealAiTagCheap => 'Tanie';

  @override
  String get mealAiNotesHint => 'Mam w domu… Nie lubię… alergie…';

  @override
  String get mealAiOptions => 'Opcje';

  @override
  String get mealAiCopy => 'Kopiuj prośbę';

  @override
  String get mealAiCopied => 'Prośba skopiowana';

  @override
  String get mealAiCopiedHint => 'Wklej ją do swojej AI i wróć tu z odpowiedzią';

  @override
  String get mealAiShowText => 'Zobacz prośbę';

  @override
  String get mealAiHideText => 'Ukryj prośbę';

  @override
  String get mealAiPasteHint => 'Wklej tutaj odpowiedź AI';

  @override
  String get mealAiReview => 'Sprawdź odpowiedź';

  @override
  String get mealAiUnreadable => 'Nie znalazłem w tym tekście żadnego produktu';

  @override
  String get mealAiUnreadableHint =>
      'Poproś AI, by wysłała tylko JSON, w jednym bloku kodu, w formacie z prośby.';

  @override
  String get mealAiCopyFix => 'Kopiuj to zdanie';

  @override
  String mealAiOption(int n) {
    return 'Opcja $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Dodaj do: $meal';
  }

  @override
  String get mealAiAddDay => 'Dodaj do dzisiaj';

  @override
  String get mealAiAddPick => 'Dodaj';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Dodano $n produktu',
      many: 'Dodano $n produktów',
      few: 'Dodano $n produkty',
      one: 'Dodano 1 produkt',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Zapisz jako przepis';

  @override
  String get mealAiSavePlan => 'Zapisz jako plan';

  @override
  String get mealAiRecipeSaved => 'Przepis zapisany';

  @override
  String get mealAiPlanSaved => 'Plan zapisany';

  @override
  String get mealAiFlagEstimated => 'Oszacowane przez AI';

  @override
  String get mealAiFlagAdjusted => 'Kalorie poprawione według makr';

  @override
  String get mealAiFlagDoubtful => 'Nie zgadza się, sprawdź';

  @override
  String get mealAiFlagNoValues => 'Brak wartości odżywczych';

  @override
  String get mealAiFlagNoAmount => 'Nie podano ilości';

  @override
  String get mealAiTruncated => 'Odpowiedź wygląda na uciętą. Zachowałem pełne produkty.';

  @override
  String get mealAiAmount => 'Ilość';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Cel $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Włącz co najmniej jeden produkt';

  @override
  String get cholesterolLabel => 'Cholesterol';

  @override
  String get mealAiFlagMatched => 'Taki sam jak zapisany produkt';

  @override
  String get mealAiNotSame => 'To nie to samo';

  @override
  String get homeOrderRow => 'Kolejność sekcji';

  @override
  String get homeOrderHint => 'Przytrzymaj i przeciągnij, by zmienić kolejność na Start.';

  @override
  String get homeOrderFolders => 'Skróty';

  @override
  String get equipNew => 'Nowy';

  @override
  String get equipNewTitle => 'Nowy sprzęt';

  @override
  String get equipNewHint => 'np. Pas do dźwigania';

  @override
  String get homeOrderWeekdays => 'Znaczniki tygodnia';

  @override
  String get repsMaxTitle => 'Powtórzenia do';

  @override
  String get repsRangeHint => 'Przytrzymaj powtórzenia, aby ustawić zakres, np. 8-12.';

  @override
  String get repsRangeClear => 'Usuń zakres';

  @override
  String get noteLinksLabel => 'LINKI';

  @override
  String get noteLinkAdd => 'Dodaj link';

  @override
  String get noteLinkEdit => 'Edytuj link';

  @override
  String get noteLinkNameHint => 'Nazwa';

  @override
  String get noteLinkUrlHint => 'Adres strony';

  @override
  String get noteLinkInvalid => 'Ten adres nie wygląda poprawnie';

  @override
  String get changeRest => 'Przerwa między ćwiczeniami';

  @override
  String get changeRestHint => 'Po ostatniej serii, przed następnym ćwiczeniem';

  @override
  String get notifSuppTake => 'Przyjęte';

  @override
  String get sideRest => 'Przerwa między stronami';

  @override
  String get sideRestHint => 'Ćwiczenia na jedną stronę: pierwszy ✓ kończy jedną stronę';

  @override
  String get gfxCompat => 'Zgodna grafika';

  @override
  String get gfxCompatHint =>
      'Dla telefonów, na których litery wyglądają na zepsute. Rozmycie zostaje, kilka efektów się upraszcza';

  @override
  String get gfxRestartTitle => 'Uruchomić StrideLift ponownie?';

  @override
  String get gfxRestartBody =>
      'Zamknie się i otworzy, aby zmienić sposób rysowania ekranu. Nic z tego, co zapisałeś, nie przepadnie.';

  @override
  String get gfxRestart => 'Uruchom ponownie';

  @override
  String get webSynced => 'Zaktualizowano zmianami z innego urządzenia';

  @override
  String get webSyncedPhone => 'Zmiany z telefonu już są';

  @override
  String get webWelcomeBlurb =>
      'Wszystko zostaje na twoim własnym serwerze. Bez konta, bez chmury, nic do zapłacenia.';

  @override
  String get webOwnServer => 'Twój serwer, twoje zasady';

  @override
  String get webOwnServerWhy => 'Bez kont i bez cudzej chmury. Twoje dane są tam, gdzie to uruchomisz.';

  @override
  String get webServerSaved => 'Zapisano na twoim serwerze';

  @override
  String get webServerOffline => 'Brak połączenia z twoim serwerem';

  @override
  String get webServerLocal => 'Zapisano w tej przeglądarce';

  @override
  String get webServerTitle => 'Twój serwer';

  @override
  String webPhoneLast(String date) {
    return 'Ostatnia kopia z telefonu: $date';
  }

  @override
  String get webPhoneNone => 'Jeszcze nie ma kopii z telefonu';

  @override
  String get webPhoneScan => 'Pobierz z telefonu';

  @override
  String get webPhoneExport => 'Wyślij do telefonu';

  @override
  String get webPhoneExportDone => 'Zostawiono we wspólnym folderze. Telefon pobierze to przy synchronizacji';

  @override
  String get webPhoneImported => 'Zmiany z telefonu już są';

  @override
  String get webPhoneNothing => 'Nic nowego z telefonu';

  @override
  String get webPhoneHow =>
      'Włącz w telefonie automatyczną kopię do folderu synchronizowanego przez Syncthing. Serwer i telefon same pobierają nawzajem swoje zmiany, a scalanie nigdy niczego nie usuwa.';

  @override
  String get webPhoneGuide => 'Jak to skonfigurować';

  @override
  String get webSignOut => 'Wyloguj';

  @override
  String get wearSyncTitle => 'Telefon';

  @override
  String get wearSyncNever => 'Jeszcze nie zsynchronizowano';

  @override
  String wearSyncLast(String when) {
    return 'Zsynchronizowano $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n treningu czeka na wysłanie do telefonu',
      many: '$n treningów czeka na wysłanie do telefonu',
      few: '$n treningi czekają na wysłanie do telefonu',
      one: '1 trening czeka na wysłanie do telefonu',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Synchronizuj teraz';

  @override
  String get wearSyncHow => 'Na telefonie włącz Ustawienia › Zegarek Wear OS i otwórz StrideLift na obu.';

  @override
  String get routinesOrder => 'Zmień kolejność planów';

  @override
  String get routinesOrderHint => 'Przeciągnij, aby zmienić kolejność.';

  @override
  String get webPhoneOff => 'Synchronizacja z telefonem jest wyłączona na tym serwerze';

  @override
  String get toolGroupBody => 'Ciało';

  @override
  String get toolNameProtein => 'Białko';

  @override
  String get toolTitleProtein => 'Białko dziennie';

  @override
  String get toolDescProtein => 'Ile białka dziennie';

  @override
  String get toolHintProtein => 'Gramy dziennie, rozłożone na posiłki';

  @override
  String get proteinGoalLabel => 'Cel';

  @override
  String get proteinExplain =>
      'Opiera się na zakresie, co do którego zgadza się większość badań dla osób trenujących: więcej, gdy chudniesz, by zachować mięśnie. Przekroczenie go jest bezpieczne, po prostu niewiele daje.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Woda';

  @override
  String get toolTitleWater => 'Woda dziennie';

  @override
  String get toolDescWater => 'Ile pić dziennie';

  @override
  String get toolHintWater => 'Litry dziennie, z jedzeniem';

  @override
  String get waterTrainingLabel => 'Trening dziennie';

  @override
  String get waterExplain =>
      'Około 35 ml na kilogram masy ciała, plus trochę za każdą minutę treningu. W upalne dni pij więcej.';

  @override
  String get autoBackupSync => 'Synchronizuj teraz';

  @override
  String get autoBackupMerged => 'Zmiany z innych urządzeń już są';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Wspólny folder';

  @override
  String get webPhoneFolderHow =>
      'Wybierany przy instalacji serwera. Aby go zmienić, ustaw GYMMANE_SYNC w pliku .env serwera i uruchom go ponownie.';

  @override
  String get webPhoneOffHow =>
      'Aby ją włączyć, usuń GYMMANE_SYNC=off z pliku .env serwera i uruchom go ponownie.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Zsynchronizowano $n telefonu',
      many: 'Zsynchronizowano $n telefonów',
      few: 'Zsynchronizowano $n telefony',
      one: 'Zsynchronizowano 1 telefon',
      zero: 'Żaden telefon jeszcze się nie zsynchronizował',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Nie udało się odczytać folderu: $error';
  }

  @override
  String get duplicateExercise => 'Duplikuj';

  @override
  String exerciseCopyName(String name) {
    return '$name (kopia)';
  }

  @override
  String get foodAiRow => 'Fill in with an AI';

  @override
  String get foodAiRowHint => 'From a label, a screenshot or a link';

  @override
  String get foodAiTitle => 'Food with AI';

  @override
  String get foodAiHow =>
      'Copy the request and paste it into any chatbot together with a photo of the nutrition label, a screenshot of the product or a link to it. Then paste its answer here.';

  @override
  String get foodAiCheck => 'The form fills itself in. Check the values against the label before saving.';

  @override
  String get foodAiFill => 'Fill in the food';

  @override
  String get foodAiFilled => 'Food filled in';

  @override
  String get foodAiFilledHint => 'Check the values before saving';

  @override
  String get fastAdd => 'Add a past fast';

  @override
  String get fastAddTitle => 'Add a fast';

  @override
  String get fastEditTitle => 'Edit fast';

  @override
  String get fastStartRow => 'Start';

  @override
  String get fastEndRow => 'End';

  @override
  String get fastEndedAt => 'When did you end it?';

  @override
  String fastLasted(String time) {
    return 'Lasted $time';
  }

  @override
  String get fastErrFuture => 'The end can\'t be later than now';

  @override
  String get fastErrOrder => 'The end has to come after the start';

  @override
  String get fastErrShort => 'A fast lasts at least 10 minutes';

  @override
  String get fastErrOverlap => 'It overlaps another fast';

  @override
  String get fastSaved => 'Fast saved';

  @override
  String get fastAdjust => 'Adjust';

  @override
  String get keepCounting => 'Licz dalej';

  @override
  String get keepCountingHint => 'Pika przy twoim czasie i liczy dalej, aż zatrzymasz';

  @override
  String get holdOvertime => 'Dodatkowy czas';

  @override
  String get pairSetting => 'Para hantli';

  @override
  String get pairSettingHint => 'Zapisuj ciężar jednej. Objętość liczy obie.';

  @override
  String get helpCommon => 'Częste pytania';

  @override
  String get helpQuestions => 'Pytania';

  @override
  String get helpNoResults => 'Nic nie pasuje. Spróbuj innego słowa';

  @override
  String get helpLbQ => 'Czy mogę używać lb tylko w jednym ćwiczeniu?';

  @override
  String helpLbA(String option) {
    return 'Tak. W trakcie treningu otwórz menu ⋯ ćwiczenia i wybierz „$option”.';
  }

  @override
  String get helpSupersetQ => 'Jak zrobić superserię?';

  @override
  String get helpSupersetA => 'W edytorze planu dotknij łącznika między dwoma ćwiczeniami, aby je połączyć.';

  @override
  String get helpRangeQ => 'Jak ustawić zakres powtórzeń, np. 8-12?';

  @override
  String get helpRangeA => 'W edytorze planu przytrzymaj powtórzenia.';

  @override
  String get helpRestQ => 'Czy każde ćwiczenie może mieć własną przerwę?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Tak: otwórz ćwiczenie › $settings › $rest. Domyślna przerwa jest w Ustawieniach › $section.';
  }

  @override
  String get helpSidesQ => 'Jak zapisywać lewą i prawą stronę osobno?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Otwórz ćwiczenie › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Hantle: zapisuję jedną czy obie?';

  @override
  String helpPairA(String pair) {
    return 'Jedną. Włącz „$pair” w ustawieniach ćwiczenia, a objętość policzy obie.';
  }

  @override
  String get helpKeepQ => 'Czy seria na czas może trwać dłużej?';

  @override
  String helpKeepA(String keep) {
    return 'Tak: włącz „$keep” w ustawieniach ćwiczenia. Pika przy twoim czasie i liczy dalej, aż zatrzymasz.';
  }

  @override
  String get helpDayOffQ => 'Jak oznaczyć dzień odpoczynku, choroby lub podróży?';

  @override
  String get helpDayOffA =>
      'Na ekranie głównym przytrzymaj dzień w swoim tygodniu. Seria i przypomnienie go pominą.';

  @override
  String get helpImportQ => 'Czy mogę przenieść treningi z Hevy, Strong lub innej aplikacji?';

  @override
  String helpImportA(String section, String row) {
    return 'Tak: Ustawienia › $section › $row. Czyta też FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur i Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Jak przenieść dane na nowy telefon?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Wyeksportuj kopię w Ustawieniach › $section i otwórz ją na nowym telefonie przez „$import”.';
  }

  @override
  String get helpSlowQ => 'Aplikacja działa wolno na moim telefonie';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Ustawienia › $section › $perf › $lite. Wyłącza rozmycie, najcięższą część.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => 'Ile talerzy założyć na sztangę?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Użyj „$tool” w Narzędziach. Talerze i sztangę twojej siłowni ustawisz w „$places”.';
  }

  @override
  String get helpRaceQ => 'Jak porównać się z ostatnim treningiem?';

  @override
  String helpRaceA(String race) {
    return 'W trakcie treningu dotknij pigułki u góry: „$race”.';
  }

  @override
  String get helpFastQ => 'Zapomniałem zakończyć post';

  @override
  String helpFastA(String adjust) {
    return 'Zakończ go i dotknij „$adjust” w powiadomieniu albo dotknij postu w arkuszu postu, aby zmienić godziny.';
  }

  @override
  String get helpWord => 'help';

  @override
  String get helpFastWords => 'fasting intermittent';

  @override
  String get helpCoverQ => 'How do I change my picture or the cover on Profile?';

  @override
  String get helpCoverA =>
      'Open Profile, tap the pencil, then tap the picture. The cover is in the same window.';

  @override
  String get helpCoachQ => 'Where is the coach card on Home?';

  @override
  String get helpCoachA =>
      'The line at the top of Home took its place. It says how ready you are today, and a tap shows why.';

  @override
  String get helpLevelQ => 'What is my level?';

  @override
  String get helpLevelA =>
      'There are 30 levels for showing up. Days with a workout, planned rest, missions and your weekly goal give points. Tap the level on Profile to see it all.';

  @override
  String get helpGo => 'Pokaż';

  @override
  String get helpHomeOrderQ => 'Czy mogę zmienić kolejność ekranu głównego?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Tak: Ustawienia › $section › „$row”. Przytrzymaj i przeciągaj sekcje albo wyłącz te, których nie używasz.';
  }

  @override
  String get helpCustomQ => 'Czy mogę stworzyć własne ćwiczenie?';

  @override
  String helpCustomA(String button) {
    return 'Tak: w Ćwiczeniach dotknij „$button”. Wybierasz nazwę, mięśnie i sprzęt, a działa jak każde inne.';
  }

  @override
  String get helpWarmupQ => 'Czy aplikacja może dodać serie rozgrzewkowe?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Tak: otwórz ćwiczenie › $settings › „$warm”. Żeby policzyć je ręcznie, użyj „$tool” w Narzędziach.';
  }

  @override
  String get helpPassQ => 'Czy mogę trzymać kartę siłowni w aplikacji?';

  @override
  String helpPassA(String row, String section) {
    return 'Tak: „$row” w Ustawieniach › $section. Pokazuje kod kreskowy lub QR do zeskanowania przy wejściu.';
  }

  @override
  String get helpStepsQ => 'Dlaczego nie widzę swoich kroków?';

  @override
  String helpStepsA(String row, String section) {
    return 'Kroki pochodzą z Health Connect, który jest w Androidzie 14 i nowszych. Na starszych telefonach go nie ma. Jeśli go masz, włącz „$row” w Ustawieniach › $section.';
  }

  @override
  String get helpNfcQ => 'Czy mogę zacząć trening, przykładając telefon?';

  @override
  String helpNfcA(String row, String section) {
    return 'Tak, z naklejką NFC: „$row” w Ustawieniach › $section. Przyklej ją na siłowni, a dotknięcie otworzy dzisiejszy trening.';
  }

  @override
  String get helpCleanQ => 'Jak uprościć ekran Odżywiania?';

  @override
  String helpCleanA(String button) {
    return 'W Odżywianiu dotknij przycisku z suwakami u góry („$button”) i wyłącz to, czego nie śledzisz.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Pracują też $muscles';
  }

  @override
  String get wearSyncAllow => 'Zezwól na Bluetooth';

  @override
  String get wearSyncSearching => 'Szukam telefonu…';

  @override
  String get wearSyncNotFound => 'Nie znaleziono telefonu';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth jest wyłączony';

  @override
  String get watchRow => 'Zegarek Wear OS';

  @override
  String get watchTitle => 'Zegarek Wear OS';

  @override
  String get watchSubtitle => 'Plany na nadgarstku, treningi z powrotem w telefonie';

  @override
  String get watchPoint1 => 'Zainstaluj StrideLift na zegarku';

  @override
  String get watchPoint1Body =>
      'To ta sama aplikacja co w telefonie. Dotknij, aby zobaczyć instrukcję instalacji.';

  @override
  String get watchPoint2 => 'Otwórz StrideLift na obu';

  @override
  String get watchPoint2Body =>
      'Synchronizują się same przez Bluetooth, który już łączy telefon i zegarek. Bez internetu.';

  @override
  String get watchPoint3 => 'Trenuj z zegarkiem';

  @override
  String get watchPoint3Body => 'To, co robisz na zegarku, trafia do telefonu, gdy oba znów będą otwarte.';

  @override
  String get watchUse => 'Synchronizuj z zegarkiem';

  @override
  String get watchUseHint => 'Tylko jeśli masz zegarek. Poprosi o dostęp do Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Włącz Bluetooth';

  @override
  String get watchSyncNow => 'Synchronizuj teraz';

  @override
  String get watchSearching => 'Szukam zegarka…';

  @override
  String get watchSearchingHint => 'Otwórz StrideLift na zegarku, jeśli jeszcze nie jest otwarte.';

  @override
  String get watchBluetoothOff => 'Bluetooth jest wyłączony.';

  @override
  String get watchNotFound => 'Nie znaleziono zegarka. Otwórz na nim StrideLift i spróbuj ponownie.';

  @override
  String get watchNever => 'Jeszcze nie zsynchronizowano.';

  @override
  String watchLast(String when) {
    return 'Zsynchronizowano $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Zsynchronizowano z $name $when.';
  }

  @override
  String get watchTip =>
      'Beta: jeszcze nie sprawdzone na każdym zegarku. Jeśli nie działa, napisz na GitHubie.';

  @override
  String get mineralsTracker => 'Iron and potassium';

  @override
  String get ironLabel => 'Iron';

  @override
  String get potassiumLabel => 'Potassium';

  @override
  String mineralsCoverage(int known, int total) {
    return '$known of $total foods today have iron and potassium';
  }

  @override
  String get mineralsHint =>
      'Few foods in the list come with iron and potassium, so the total only counts the ones that do. Add them to your own foods or with the AI.';

  @override
  String get qsRow => 'Kafelki w szybkich ustawieniach';

  @override
  String get qsRowHint => 'Dzisiejszy trening albo karnet, z górnego panelu';

  @override
  String get qsTitle => 'Kafelki w szybkich ustawieniach';

  @override
  String get qsSubtitle => 'Rozwiń szybkie ustawienia i wejdź jednym dotknięciem, bez szukania aplikacji';

  @override
  String get qsToday => 'Dzisiejszy trening';

  @override
  String get qsTodayHint => 'Jak naklejka NFC: otwiera to, co masz dziś zaplanowane';

  @override
  String get qsPass => 'Karnet na siłownię';

  @override
  String qsPassHint(String name) {
    return 'Otwiera $name, żeby zeskanować go przy wejściu';
  }

  @override
  String get qsPassNone => 'Najpierw dodaj karnet na siłownię';

  @override
  String get qsRest => 'Dzień odpoczynku';

  @override
  String get qsAdd => 'Dodaj';

  @override
  String get qsAdded => 'Dodano';

  @override
  String get qsManual =>
      'Rozwiń szybkie ustawienia, dotknij ołówka i przeciągnij kafelek StrideLift do swoich.';

  @override
  String get qsPassUse => 'Otwieraj z szybkich ustawień';

  @override
  String get qsPassUseHint => 'Kafelek w szybkich ustawieniach otwiera ten karnet';

  @override
  String get measureAbdomen => 'Brzuch';

  @override
  String get bfNeckBelow => 'Szyja (pod jabłkiem Adama)';

  @override
  String get bfAbdomen => 'Brzuch (na wysokości pępka)';

  @override
  String get bfWaistNarrow => 'Talia (najwęższe miejsce)';

  @override
  String get bfHipWide => 'Biodra (najszersze miejsce)';

  @override
  String get measureBp => 'Ciśnienie krwi';

  @override
  String get measureLeft => 'Lewa';

  @override
  String get measureRight => 'Prawa';

  @override
  String get measureLeftShort => 'L';

  @override
  String get measureRightShort => 'P';

  @override
  String get measureOneValue => 'Jedna wartość';

  @override
  String get measureNoteHint => 'Notatka (opcjonalnie)';

  @override
  String get bpHigh => 'Skurczowe';

  @override
  String get bpLow => 'Rozkurczowe';

  @override
  String get bpPulse => 'Tętno';

  @override
  String get bpPulseAdd => '+ Tętno';

  @override
  String get autoHold => 'Łącz serie na czas';

  @override
  String get autoHoldHint => 'Po przerwie następna seria na czas startuje sama';

  @override
  String get recoveryTitle => 'Regeneracja';

  @override
  String get recoverySettingHint => 'Sauna, zimno i oddech, osobno od treningu siłowego';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Zimna kąpiel';

  @override
  String get recoveryKindContrast => 'Kontrast';

  @override
  String get recoveryKindBreath => 'Oddech';

  @override
  String get recoveryDescSauna => 'Czas, temperatura i rundy';

  @override
  String get recoveryDescCold => 'Lodowa kąpiel lub zimny prysznic';

  @override
  String get recoveryDescContrast => 'Ciepło i zimno, runda po rundzie';

  @override
  String get recoveryDescBreath => 'Prowadzony, żeby wszystko zwolnić';

  @override
  String get recoveryThisWeek => 'W tym tygodniu';

  @override
  String get recoveryHeat => 'Ciepło';

  @override
  String get recoveryCold => 'Zimno';

  @override
  String get recoveryLog => 'Zapisz';

  @override
  String get recoveryRecent => 'Ostatnie';

  @override
  String get recoveryEmpty =>
      'Jeszcze nic. Zapisz saunę, zimną kąpiel albo kilka minut oddechu: zostaje osobno od twoich treningów.';

  @override
  String get recoveryMinutes => 'Minuty';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Rundy';

  @override
  String get recoveryAdd => 'Dodaj';

  @override
  String get recoveryNoteHint => 'Jak było? (opcjonalnie)';

  @override
  String get recoveryTimer => 'Mierz czas';

  @override
  String get recoveryTimerStop => 'Stop';

  @override
  String get recoveryDeleteTitle => 'Usunąć ten wpis?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rund',
      few: '$n rundy',
      one: '1 runda',
    );
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min w tym tygodniu';
  }

  @override
  String get breathIn => 'Wdech';

  @override
  String get breathHold => 'Zatrzymaj';

  @override
  String get breathOut => 'Wydech';

  @override
  String get breathRest => 'Przerwa';

  @override
  String get breathBox => 'Kwadratowy';

  @override
  String get breathRelax => 'Relaks';

  @override
  String get breathEven => 'Równy';

  @override
  String get breathStart => 'Start';

  @override
  String get breathAgain => 'Jeszcze raz';

  @override
  String get breathDone => 'Gotowe';

  @override
  String get mealAiNoData => 'The AI answered in words, with no data';

  @override
  String get mealAiNoDataHint =>
      'Paste the whole request again. Some assistants refuse when they can’t see the photo or the meal isn’t clear: describe it in one sentence.';

  @override
  String get mealAiCutOff => 'The answer got cut off';

  @override
  String get mealAiCutOffHint => 'Ask it to send the rest, or to answer with fewer foods.';

  @override
  String get recoveryGoal => 'Cel';

  @override
  String get recoveryRest => 'Przerwa';

  @override
  String get recoveryStart => 'Włącz minutnik';

  @override
  String get recoveryJustLog => 'Zapisz bez minutnika';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Runda $n z $total';
  }

  @override
  String get recoveryPause => 'Pauza';

  @override
  String get recoveryResume => 'Wznów';

  @override
  String get recoveryNext => 'Dalej';

  @override
  String get recoveryFinish => 'Zakończ';

  @override
  String get recoveryOvertime => 'Dodatkowo';

  @override
  String get recoveryFeel => 'Jak było?';

  @override
  String get recoveryFeelLow => 'Gorzej';

  @override
  String get recoveryFeelHigh => 'Lepiej';

  @override
  String get recoveryGoalHeat => 'Cel ciepła (minuty w tygodniu)';

  @override
  String get recoveryGoalCold => 'Cel zimna (minuty w tygodniu)';

  @override
  String recoveryOfGoal(int min) {
    return 'z $min min w tym tygodniu';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Najdłuższe zimno: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Najdłuższe zatrzymanie: $time';
  }

  @override
  String get recoveryMobility => 'Mobilność i rozciąganie';

  @override
  String get recoveryMobilityHint => 'Otwórz rozciąganie w bibliotece';

  @override
  String get recoveryTipTitle => 'Zanim zaczniesz';

  @override
  String get recoveryTipBody =>
      'Pij wodę, wyjdź, jeśli kręci ci się w głowie, i nigdy nie rób intensywnego zimna sam. Jeśli masz problemy z sercem lub ciśnieniem, najpierw zapytaj lekarza.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Rozumiem';

  @override
  String get breathRetention => 'Retencja';

  @override
  String get brTitle => 'Breathing';

  @override
  String get brTraining => 'For your workout';

  @override
  String get brTrainingSub => 'Short ones, before, between and after your sets.';

  @override
  String get brCalm => 'To calm down';

  @override
  String get brCalmSub => 'Slow breathing with a long breath out.';

  @override
  String get brMind => 'Mindfulness';

  @override
  String get brMindSub => 'Sit still, close your eyes and follow the breath.';

  @override
  String get brHidden =>
      'Strong breathing is not shown here because of an answer you gave about your health.';

  @override
  String get brFoot =>
      'Breathe gently and without strain. Feeling dizzy? Stop and breathe as usual. This is no medical treatment.';

  @override
  String get brLearn => 'How to breathe while training';

  @override
  String get brLearnSub => 'Lifting, running and cooling down';

  @override
  String get brLearn1 => 'Breathe out on the hard part';

  @override
  String get brLearn1Body => 'Push, pull or stand up: breathe out. On the way back: breathe in.';

  @override
  String get brLearn2 => 'Do not hold your breath';

  @override
  String get brLearn2Body =>
      'Holding it makes your blood pressure jump and can make you dizzy. Count your reps in a whisper, then you breathe by itself.';

  @override
  String get brLearn3 => 'Very heavy sets';

  @override
  String get brLearn3Body =>
      'Breathe in, tighten your belly, lift, and let the air out past the hardest point. With a heart problem or high blood pressure, stay lighter and keep the air flowing.';

  @override
  String get brLearn4 => 'Running';

  @override
  String get brLearn4Body =>
      'Find a rhythm with your steps, for example three steps in and two steps out. If you can say a short sentence, the pace is easy.';

  @override
  String get brLearn5 => 'Between and after';

  @override
  String get brLearn5Body => 'Let the breath out last longer than the breath in. It helps you come down.';

  @override
  String get brFocus => 'Focus before a set';

  @override
  String get brFocusWhy => 'One calm minute, then lift';

  @override
  String get brFocusHow =>
      'Stand or sit tall.\nIn through the nose for 4, hold for 2, out for 4.\nThink of your first rep, then go.';

  @override
  String get brBetween => 'Between sets';

  @override
  String get brBetweenWhy => 'Get your breath back sooner';

  @override
  String get brBetweenHow =>
      'Hands on your hips or knees.\nIn through the nose for 3, out through the mouth for 5.\nStart the next set when talking is easy again.';

  @override
  String get brAfter => 'After the workout';

  @override
  String get brAfterWhy => 'Slow down and switch off';

  @override
  String get brAfterHow =>
      'Lie down or sit against a wall.\nIn for 4, out for 6. Let your shoulders drop each time.';

  @override
  String get brSigh => 'Long sigh';

  @override
  String get brSighWhy => 'Helped mood most in a study';

  @override
  String get brSighHow =>
      'Breathe in through the nose.\nTake one more small sip of air on top.\nThen let it all out slowly through the mouth.';

  @override
  String get brEvenWhy => '5 in, 5 out, six breaths a minute';

  @override
  String get brEvenHow => 'In through the nose for 5, out for 5.\nSoft and quiet, like a slow wave.';

  @override
  String get brBoxWhy => '4 in, 4 hold, 4 out, 4 rest';

  @override
  String get brBoxHow =>
      'In for 4, hold for 4, out for 4, rest for 4.\nIf holding feels hard, choose Even instead.';

  @override
  String get brRelaxWhy => '4 in, 7 hold, 8 out, good before sleep';

  @override
  String get brRelaxHow =>
      'In through the nose for 4, hold for 7, out through the mouth for 8.\nFour rounds are enough at the start.';

  @override
  String get brWatch => 'Just watch';

  @override
  String get brWatchWhy => 'Mindfulness: notice the breath, change nothing';

  @override
  String get brWatchHow =>
      'Sit comfortably and close your eyes.\nDo not change your breath, only notice it.\nYour mind will wander. That is normal. Come back to the next breath.\nA soft tone marks each minute.';

  @override
  String get brWatchLines =>
      'Feel the air at your nose\nNotice your belly rise and fall\nThoughts may come and go\nFeel where your body touches the ground\nCome back to this breath\nNothing to do, nothing to change';

  @override
  String get brNostril => 'Alternate nostrils';

  @override
  String get brNostrilWhy => 'Nadi Shodhana, calm and balanced';

  @override
  String get brNostrilHow =>
      'Close the right nostril with your thumb and breathe in on the left.\nClose the left with your ring finger and breathe out on the right.\nIn on the right, out on the left, and again.\nA blocked nose? Choose another one today.';

  @override
  String get brBee => 'Humming bee';

  @override
  String get brBeeWhy => 'Bhramari, a long hum on the way out';

  @override
  String get brBeeHow =>
      'In through the nose.\nLips closed, hum softly until the air is gone.\nFeel the hum in your face and chest.';

  @override
  String get brOcean => 'Ocean breath';

  @override
  String get brOceanWhy => 'Ujjayi, the breath of yoga';

  @override
  String get brOceanHow =>
      'Tighten the back of your throat a little, as if you fog up a mirror with your mouth closed.\nIn for 5, out for 7, with a soft sound like the sea.';

  @override
  String get brRetention => 'Deep breaths and pause';

  @override
  String get brRetentionWhy => 'Three rounds, strong';

  @override
  String brRetentionHow(int breaths, int rounds) {
    return '$breaths deep breaths, then breathe out and wait with empty lungs.\nTap as soon as you want air. This is no contest.\nBreathe in and hold for 15 seconds. $rounds rounds, then two calm minutes.';
  }

  @override
  String get brDrum => 'Shamanic rhythm';

  @override
  String get brDrumWhy => 'Connected breathing with a drum, strong';

  @override
  String get brDrumHow =>
      'Lie down, eyes closed.\nIn and out through the mouth without a pause, like a wheel, to the beat of the drum.\nTingling, warmth, pictures or strong feelings can come up. Let them pass.\nTwo calm minutes follow by themselves.\nFull shamanic or holotropic sessions last one to three hours and need a trained person beside you. This is a short, gentle version.';

  @override
  String get brSip => 'A sip more';

  @override
  String get brHum => 'Hum';

  @override
  String get brInLeft => 'In, left';

  @override
  String get brOutRight => 'Out, right';

  @override
  String get brInRight => 'In, right';

  @override
  String get brOutLeft => 'Out, left';

  @override
  String brMinutes(int n) {
    return '$n min';
  }

  @override
  String get brSound => 'Soft tones';

  @override
  String get brSoundDrum => 'Drum and soft tones';

  @override
  String get brSoundHint => 'So you can close your eyes';

  @override
  String get brSafeTitle => 'Read this first';

  @override
  String get brSafeBody =>
      'Fast, deep breathing can make you dizzy or faint. Lie or sit somewhere safe. Never in water, in the bath, standing or while driving.\nDo not do it if you are pregnant or under 18, or if you have: a heart or blood vessel disease, high blood pressure, an aneurysm, a stroke, seizures or epilepsy, severe asthma, glaucoma or a retina problem, weak bones, a recent operation or injury, or a serious mental illness such as psychosis or bipolar disorder.\nYou take strong medicine or often have panic attacks? Ask a doctor first.';

  @override
  String get brSafeSure => 'None of this applies to me, and I am lying or sitting safely';

  @override
  String get brPlainHint => 'Gently, without strain';

  @override
  String get brStrongHint => 'Dizzy, afraid or unwell? Breathe as usual and stop';

  @override
  String get brSettle => 'Coming back';

  @override
  String get brSettleHint => 'Let your breath become slow again. Stay where you are';

  @override
  String get brStop => 'Stop';

  @override
  String get brDone => 'Well done';

  @override
  String get brAfterStrong => 'Stay lying for a moment, drink some water, and wait a while before you drive.';

  @override
  String get brCueTitle => 'Breathing';

  @override
  String get brCuePush => 'Breathe in as the weight comes to you, out as you push.';

  @override
  String get brCuePull => 'Breathe out as you pull, in as you let it back.';

  @override
  String get brCueLift => 'Breathe out as you lift or squeeze, in on the way back.';

  @override
  String get brCueSquat => 'Breathe in on the way down, out as you push up.';

  @override
  String get brCueHinge =>
      'Breathe in and tighten your belly before you lift, out once the hardest part is over.';

  @override
  String get brCueCurl => 'Breathe out as you curl up or turn, in on the way back.';

  @override
  String get brCueRoll => 'Breathe in as you roll out, out as you come back.';

  @override
  String get brCueSwing => 'A short, strong breath out as your hips drive forward.';

  @override
  String get brCueHold => 'Keep breathing slowly. Do not hold your breath.';

  @override
  String get brCueCardio => 'Breathe in a steady rhythm. At an easy pace you can still talk.';

  @override
  String get brCueStretch => 'Long breaths out. Ease in a little deeper with each one.';

  @override
  String get brCueSteady => 'Breathe out on the hard part, in on the easy part.';

  @override
  String get brMenu => 'Breathing exercise';

  @override
  String breathRetentionHow(int breaths, int rounds) {
    return '$breaths głębokich oddechów, potem wydech i zatrzymaj tak długo, jak jest komfortowo. $rounds rund.';
  }

  @override
  String get breathRetentionSafe => 'Siedząc lub leżąc, nigdy w wodzie ani za kierownicą.';

  @override
  String get breathFast => 'Oddychaj głęboko';

  @override
  String get breathHoldOut => 'Wydech i zatrzymaj';

  @override
  String get breathRelease => 'Oddychaj';

  @override
  String get breathRecover => 'Wdech i zatrzymaj';

  @override
  String get bodyLoadSetting => 'Licz masę ciała';

  @override
  String get bodyLoadSettingHint =>
      'Objętość używa twojej wagi z tego dnia plus dodatkowego ciężaru (minus pomoc w ćwiczeniach wspomaganych). Rekordy dalej używają dodatkowego ciężaru.';

  @override
  String get lengthUnitsLabel => 'Wymiary ciała';

  @override
  String get workoutFullView => 'Pełny widok';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blok $n z $total';
  }

  @override
  String get routineAddAgain => 'Dodaj ponownie';

  @override
  String get routineAddAgainHint => 'Zrób to jeszcze raz później w tym treningu, z własnymi seriami';

  @override
  String get routineAddedAgain => 'Dodano ponownie na końcu';

  @override
  String get routineAddedAgainHint => 'Przeciągnij tam, gdzie je robisz';

  @override
  String get restGlowSetting => 'Światło na koniec przerwy';

  @override
  String get restGlowHint =>
      'Krawędzie ekranu świecą, gdy przerwa się kończy, żebyś to zauważył nawet bez dźwięku';

  @override
  String bodyweightRatio(String x) {
    return 'Twoje szacowane 1RM to $x× twojej masy ciała';
  }

  @override
  String get healthAddReading => 'Dodaj pomiar';

  @override
  String get healthFromYours => 'Z Health Connect i twoich pomiarów · ostatnie 30 dni';

  @override
  String get reportKindSummary => 'Podsumowanie';

  @override
  String get reportKindSummaryHint => 'Okres w skrócie: sumy, rekordy i średnie';

  @override
  String get reportKindTraining => 'Trening';

  @override
  String get reportKindTrainingHint => 'Dla trenera: każdy trening z seriami, RPE i notatkami';

  @override
  String get reportKindNutrition => 'Odżywianie';

  @override
  String get reportKindNutritionHint => 'Dla dietetyka: cele, sumy dzienne i każdy posiłek';

  @override
  String get reportKindFull => 'Wszystko';

  @override
  String get reportKindFullHint => 'Trening, odżywianie, ciało i zdrowie, dzień po dniu';

  @override
  String get reportKindFullNoFoodHint => 'Trening, ciało i zdrowie, dzień po dniu';

  @override
  String get reportKickerTraining => 'SZCZEGÓŁOWY RAPORT TRENINGOWY';

  @override
  String get reportKickerNutrition => 'RAPORT ODŻYWIANIA';

  @override
  String get reportKickerFull => 'PEŁNY RAPORT';

  @override
  String get reportWorkoutLog => 'Dziennik treningów';

  @override
  String get reportFoodLog => 'Dziennik posiłków';

  @override
  String get reportDayByDay => 'Dzień po dniu';

  @override
  String get reportGoalsLabel => 'Cel dzienny';

  @override
  String get reportGoalsRest => 'Cel w dni odpoczynku';

  @override
  String get reportKcalOnTarget => 'Dni w granicach 10 % celu kalorii';

  @override
  String get reportProteinMet => 'Dni z osiągniętym celem białka';

  @override
  String get reportDailyTotals => 'Sumy dzienne';

  @override
  String get reportDateCol => 'DATA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pomiarów',
      few: '$n pomiary',
      one: '1 pomiar',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Zdrowie · średnia dzienna';

  @override
  String get reportBodyHealth => 'Ciało i zdrowie';

  @override
  String get reportCopyMarkdown => 'Kopiuj jako Markdown';

  @override
  String reportDetailCap(int n) {
    return 'Szczegółowe raporty obejmują do $n dni, kończąc na ostatnim wybranym dniu.';
  }

  @override
  String get nutritionCopyDay => 'Kopiuj dzień';

  @override
  String get nutritionCopyFood => 'Tylko jedzenie';

  @override
  String get nutritionCopyFoodHint => 'Posiłki, produkty, kalorie i makro';

  @override
  String get nutritionCopyAll => 'Cały dzień';

  @override
  String get nutritionCopyAllHint => 'Także trening, waga i dane zdrowotne';

  @override
  String get routineGroupHint => 'Grupa to folder do porządkowania planów. Ćwiczenia zostają w planie.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Ramadan mode';

  @override
  String get ramadanModeHint =>
      'Fast from suhoor to iftar every day, count your fasts and the days to make up. Breakfast and dinner become Suhoor and Iftar.';

  @override
  String get ramadanTimesHint => 'Use your city\'s times and adjust them every few days.';

  @override
  String ramadanDay(int n) {
    return 'Ramadan · day $n';
  }

  @override
  String get ramadanUntilIftar => 'Until iftar';

  @override
  String get ramadanEatWindow => 'You can eat';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar at $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor until $time';
  }

  @override
  String get ramadanSkippedToday => 'Not fasting today';

  @override
  String get ramadanSkippedHint => 'It counts as a day to make up';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n fasts', one: '1 fast');
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n to make up';
  }

  @override
  String get ramadanSkip => 'Not fasting today';

  @override
  String get ramadanSkipUndo => 'Fasting today';

  @override
  String get ramadanRestart => 'Start a new Ramadan';

  @override
  String get ramadanRestartBody => 'Your fasts and days to make up go back to zero.';

  @override
  String get trendFullView => 'Pełny widok';

  @override
  String get trendTop => 'Najcięższa seria';

  @override
  String get trendTopAssisted => 'Najmniejsza pomoc';

  @override
  String get trendReps => 'Najwięcej powtórzeń';

  @override
  String get trendVolume => 'Objętość';

  @override
  String get trendTotalReps => 'Powtórzenia łącznie';

  @override
  String get trendSlope => 'Trend';

  @override
  String get trendFlat => 'Stabilnie';

  @override
  String trendUpMonth(String v) {
    return 'Około $v więcej na miesiąc';
  }

  @override
  String trendDownMonth(String v) {
    return 'Około $v mniej na miesiąc';
  }

  @override
  String trendUpWeek(String v) {
    return 'Około $v więcej na tydzień';
  }

  @override
  String trendDownWeek(String v) {
    return 'Około $v mniej na tydzień';
  }

  @override
  String get trendFlatLine => 'Stabilnie w tym okresie';

  @override
  String trendPerMonth(String v) {
    return '$v/mies.';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/tydz.';
  }

  @override
  String get trendLineHint =>
      'Przerywana linia to twój trend. Przeciągnij po wykresie, żeby zobaczyć każdy dzień.';

  @override
  String get trendNeedMore => 'Zapisz to jeszcze kilka razy w tym okresie, żeby zobaczyć trend.';

  @override
  String get muscleGoalsHint =>
      'Ile ciężkich serii chcesz na każdy mięsień. Wybierz poziom dla wszystkich, potem dopasuj pojedyncze mięśnie.';

  @override
  String get muscleGoalsAll => 'Wszystkie mięśnie';

  @override
  String get muscleLevelKeep => 'Utrzymanie';

  @override
  String get muscleLevelLight => 'Lekki';

  @override
  String get muscleLevelStandard => 'Standard';

  @override
  String get muscleLevelHigh => 'Wysoki';

  @override
  String get muscleLevelMax => 'Bardzo wysoki';

  @override
  String get muscleGoalsWeek => 'Na tydzień';

  @override
  String get muscleGoalsMonth => 'Na miesiąc';

  @override
  String get muscleGoalOff => 'Nie trenuję';

  @override
  String get muscleGoalReset => 'Jak wszystkie';

  @override
  String get muscleGoalsEdit => 'Cele';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done z $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n z $total mięśni w celu';
  }

  @override
  String get addMusclesWidget => 'Dodaj widżet serii na mięsień';

  @override
  String get widgetHintMuscles => 'Twoje serie z tego tygodnia na każdy mięsień, jako lista';

  @override
  String get bodyShareSetting => 'Część masy ciała';

  @override
  String get bodyShareHint => 'Ile swojej wagi przenosisz. Pompki około 65 %, podciąganie i przysiady 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Twoja wartość · stuknij, by wrócić do $percent %';
  }

  @override
  String get recoveryAdjust => 'Dostosuj';

  @override
  String get recoverySpeedTitle => 'Twoja regeneracja';

  @override
  String get recoverySpeedHint => 'Jeśli mapa mówi, że mięsień jest gotowy, a nadal boli, wybierz Wolna.';

  @override
  String get recoverySpeedLabel => 'Jak szybko się regenerujesz';

  @override
  String get recoverySpeedFast => 'Szybka';

  @override
  String get recoverySpeedNormal => 'Normalna';

  @override
  String get recoverySpeedSlow => 'Wolna';

  @override
  String get recoveryHowItWorks =>
      'Liczy każdą serię z jej powtórzeniami, to, jak ciężka była dla ciebie (w porównaniu z twoim najlepszym wynikiem w tym ćwiczeniu), i zapisany wysiłek: seria do upadku męczy bardziej niż z 3 powtórzeniami w zapasie, a długi trening dłużej mija.';

  @override
  String soreAskOne(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'chest': 'How does your chest feel today?',
      'back': 'How does your back feel today?',
      'shoulders': 'How do your shoulders feel today?',
      'arms': 'How do your arms feel today?',
      'core': 'How does your belly feel today?',
      'other': 'How do your legs feel today?',
    });
    return '$_temp0';
  }

  @override
  String soreAskMany(String groups) {
    return 'How do your $groups feel today?';
  }

  @override
  String soreGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'chest': 'chest',
      'back': 'back',
      'shoulders': 'shoulders',
      'arms': 'arms',
      'core': 'belly',
      'other': 'legs',
    });
    return '$_temp0';
  }

  @override
  String soreAskMuscle(String muscle) {
    return 'How does it feel today: $muscle?';
  }

  @override
  String get soreAfterOne => 'One day after your workout';

  @override
  String get soreAfterTwo => 'Two days after your workout';

  @override
  String get soreAll => 'All';

  @override
  String get soreFresh => 'Fresh';

  @override
  String get soreLittle => 'A little sore';

  @override
  String get soreSore => 'Sore';

  @override
  String get soreVery => 'Very sore';

  @override
  String get soreSkip => 'Skip';

  @override
  String get sorePain => 'It hurts, not muscle soreness';

  @override
  String get soreSaved => 'Saved. The recovery chart uses it.';

  @override
  String soreYouSaidToday(String word) {
    return 'You said today: $word';
  }

  @override
  String soreYouSaidOn(String day, String word) {
    return 'You said on $day: $word';
  }

  @override
  String get soreYouSaidShort => 'You said';

  @override
  String get soreEstimate => 'Estimate';

  @override
  String get soreEstimateWhy => 'Estimated from your last workouts. You have not said how it feels.';

  @override
  String get soreEstimateRest => 'Estimate: no workout for it in the last days.';

  @override
  String get soreKnownNone => 'All of it is an estimate. You have not said how you feel.';

  @override
  String soreKnownSome(int n, int total) {
    return '$n of $total worked muscles from your answers, the rest is an estimate.';
  }

  @override
  String soreKnownAll(int total) {
    return 'From your answers for all $total worked muscles.';
  }

  @override
  String get soreTell => 'How does it feel?';

  @override
  String get soreChange => 'Change';

  @override
  String get soreAskSetting => 'Ask how my muscles feel';

  @override
  String get soreAskSettingHint => 'One question on the first and second day after a workout';

  @override
  String get soreRemind => 'Remind me to answer';

  @override
  String get soreRemindHint => 'A quiet notification at 10 in the morning, only on those days';

  @override
  String get soreNoteTitle => 'How do your muscles feel?';

  @override
  String get soreNoteBody => 'One tap keeps your recovery chart right.';

  @override
  String soreLearned(String list) {
    return 'Learned from your answers: $list';
  }

  @override
  String soreLearnedSlow(String muscle) {
    return '$muscle slower';
  }

  @override
  String soreLearnedFast(String muscle) {
    return '$muscle faster';
  }

  @override
  String factMuscleSaid(String muscle) {
    return 'You said it is sore: $muscle.';
  }

  @override
  String get trendChange => 'Zmiana w okresie';

  @override
  String get trendCount => 'Wpisy';

  @override
  String get trendLow => 'Najniższy';

  @override
  String get dayTapHint => 'Stuknij ćwiczenie lub czas, żeby je poprawić.';

  @override
  String get forgotEndTitle => 'Zapomniałeś zakończyć?';

  @override
  String forgotEndBody(String time) {
    return 'Twoja ostatnia seria była o $time. Jeśli tam skończyłeś, zakończ trening o tej godzinie, żeby czas trwania się zgadzał.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Zakończ o $time';
  }

  @override
  String get suppProgressTitle => 'Supplement streak';

  @override
  String get suppProgressAll => 'All supplements';

  @override
  String get suppStreakNow => 'Streak';

  @override
  String get suppStreakBest => 'Best streak';

  @override
  String get suppThisMonth => 'This month';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'All taken';

  @override
  String get suppLegendSome => 'Some';

  @override
  String get suppLegendNone => 'Missed';

  @override
  String get suppEachOne => 'Each one, last 30 days';

  @override
  String get suppSince => 'Taking it since';

  @override
  String get suppTotalTakes => 'Times taken';

  @override
  String get suppLast30 => 'Last 30 days';

  @override
  String get suppNotDueYet => 'Nothing due yet';

  @override
  String get scanRow => 'Scan a barcode';

  @override
  String get scanRowHint => 'Read the numbers from a food pack';

  @override
  String get scannerTitle => 'Scan a food pack';

  @override
  String get packType => 'Type the number';

  @override
  String get packTypeHint => 'The digits under the bars';

  @override
  String get packTypeGo => 'Find it';

  @override
  String get packPhoto => 'Choose a photo';

  @override
  String get packFrameHint => 'Hold the barcode inside the frame';

  @override
  String get packLight => 'Light';

  @override
  String get packQrNo => 'This QR code has no product number. Try the striped barcode.';

  @override
  String get packBadCheck => 'These digits do not fit together. Check them once more.';

  @override
  String get packBadLength => 'A barcode has 8, 12, 13 or 14 digits.';

  @override
  String get packBadCode => 'That is not a product barcode.';

  @override
  String get packPhotoNone => 'No barcode found in this photo';

  @override
  String get packPhotoNoneHint => 'Try a closer and sharper one.';

  @override
  String get packNoCamera => 'It works without the camera too';

  @override
  String get packNoCameraHint => 'Type the number under the bars, or choose a photo of the pack.';

  @override
  String get packAllowCamera => 'Allow the camera';

  @override
  String get packPhoneSettings => 'Open phone settings';

  @override
  String get packAskTitle => 'Look it up on the internet?';

  @override
  String get packAskBody =>
      'This pack is not on your phone yet. Open Food Facts, a free public food list, may know it. Only the barcode number is sent.';

  @override
  String get packAskYes => 'Yes, look up packs';

  @override
  String get packAskNo => 'No, stay offline';

  @override
  String get packLooking => 'Looking for this pack';

  @override
  String get packUnknown => 'Not in the list yet';

  @override
  String get packUnknownBody =>
      'Nobody has added this pack to Open Food Facts. Copy the numbers from the pack once, and your phone remembers them.';

  @override
  String get packNoNumbers => 'Found, but without numbers';

  @override
  String packNoNumbersBody(String name) {
    return '$name is in the list, but its food numbers are missing. Copy them from the pack once, and your phone remembers them.';
  }

  @override
  String get packOffline => 'No internet right now';

  @override
  String get packSlow => 'The internet is too slow right now';

  @override
  String get packBusy => 'The food list is busy right now';

  @override
  String get packDamaged => 'The food list sent something unreadable';

  @override
  String get packLaterBody =>
      'The barcode is saved and StrideLift tries again later. You can also add the pack yourself.';

  @override
  String get packOff => 'This pack is not on your phone yet';

  @override
  String get packOffBody =>
      'Looking things up on the internet is switched off. Add the pack yourself, or switch it on.';

  @override
  String get packSwitchOn => 'Switch on and look it up';

  @override
  String get packAddOwn => 'Add it yourself';

  @override
  String packCode(String code) {
    return 'Barcode $code';
  }

  @override
  String get packFormTitle => 'Add this pack';

  @override
  String get packFixTitle => 'Correct the numbers';

  @override
  String get packFormHint => 'Copy the numbers from the pack. Leave empty what it does not say.';

  @override
  String get packKindFood => 'Food (g)';

  @override
  String get packKindDrink => 'Drink (ml)';

  @override
  String get packPerPortion => 'One portion';

  @override
  String get packPortionSize => 'ONE PORTION HAS';

  @override
  String get packNeedName => 'Give the pack a name first.';

  @override
  String get packNeedNumber => 'Type at least one number from the pack.';

  @override
  String get packSource => 'Data from Open Food Facts';

  @override
  String get packSourceOwn => 'Your own numbers for this barcode';

  @override
  String get packWrong => 'Wrong numbers?';

  @override
  String get packOdd => 'These numbers look odd. Check the pack.';

  @override
  String packMissing(String list) {
    return 'Not known and not counted: $list.';
  }

  @override
  String get notKnown => 'not known';

  @override
  String get packUnitPack => 'Pack';

  @override
  String get packUnitSingle => 'Single pack';

  @override
  String get packUnitPortion => 'Portion';

  @override
  String get packHalf => 'Half pack';

  @override
  String get packWhole => 'Whole pack';

  @override
  String packTimes(String count, String unit) {
    return '$count × $unit';
  }

  @override
  String packNoName(String code) {
    return 'Pack $code';
  }

  @override
  String get packWaitTitle => 'Scanned packs';

  @override
  String get packWaiting => 'Not found yet. Tap to try again.';

  @override
  String get packWaitFound => 'Found. Tap to add it.';

  @override
  String get packWaitUnknown => 'Not on the list yet. Tap to add it yourself.';

  @override
  String packForget(String code) {
    return 'Remove barcode $code';
  }

  @override
  String get packSwitch => 'Look up products on the internet';

  @override
  String get packSwitchHint => 'Sends only the barcode to Open Food Facts';

  @override
  String gapNote(int count, String names) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count foods have',
      one: '1 food has',
    );
    return '$_temp0 no value for $names. + means at least.';
  }

  @override
  String get gapTitle => 'Not known yet';

  @override
  String get gapHint => 'Fill in a number from the pack and it counts from then on.';

  @override
  String gapRow(String names) {
    return 'No value for $names';
  }

  @override
  String get gapFill => 'Fill it in';

  @override
  String get gapMost => 'Left at most';

  @override
  String get gapLegend => '+ means at least, ? means not known.';

  @override
  String get macrosUnknown => 'Protein, carbs and fat not known';

  @override
  String gapAverage(String names) {
    return 'Days with a missing value are left out of the average for $names.';
  }

  @override
  String get packUpdateTitle => 'Use the new numbers there too?';

  @override
  String packUpdateBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This food is in $count logged or saved meals',
      one: 'This food is in 1 logged or saved meal',
    );
    return '$_temp0 with the old numbers.';
  }

  @override
  String get packUpdateYes => 'Use them';

  @override
  String get packUpdateNo => 'Leave as it was';

  @override
  String get packUpdated => 'New numbers used everywhere';

  @override
  String get packMany => 'Too many packs at once';

  @override
  String get packWaitOffline => 'No internet. Will try again.';

  @override
  String get packWaitSlow => 'Internet too slow. Will try again.';

  @override
  String get packWaitBusy => 'The food list was busy. Tap to try again.';

  @override
  String get packWaitMany => 'Too many at once. Try in a minute.';

  @override
  String get packWaitDamaged => 'The answer could not be read. Tap to try again.';

  @override
  String get packSection => 'Packs and internet';

  @override
  String get scannerKicker => 'Read the barcode instead of typing';

  @override
  String get scannerBody =>
      'The camera only reads the barcode. The picture is never saved and never leaves your phone.';

  @override
  String get scannerBody2 => 'No camera at hand? Type the number under the bars.';

  @override
  String get scannerGet => 'Open the camera';

  @override
  String get routeDistanceCaps => 'DISTANCE';

  @override
  String get routeSplits => 'Splits';

  @override
  String get routePaceCaps => 'PACE';

  @override
  String get routeLabel => 'Route';

  @override
  String get routeMoving => 'Moving time';

  @override
  String get routeClimb => 'Elevation gain';

  @override
  String get routeHeart => 'Avg heart rate';

  @override
  String get routeSpeed => 'Avg speed';

  @override
  String get routeEnergy => 'Calories';

  @override
  String get routeBpm => 'bpm';

  @override
  String get routeLook => 'Route style';

  @override
  String get routeLookNormal => 'Normal';

  @override
  String get routeLook3d => '3D';

  @override
  String get routeLookLed => 'LED';

  @override
  String get routeLineColor => 'Line color';

  @override
  String get importRoute => 'Import a route';

  @override
  String get importRouteHint => 'GPX or FIT · Strava, Garmin, Komoot';

  @override
  String get routeNoneFound => 'No route in that file';

  @override
  String get routeAlreadyHere => 'Those routes were already here';

  @override
  String routesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routes added',
      one: 'Route added',
    );
    return '$_temp0';
  }

  @override
  String get routeAdd => 'Add the route';

  @override
  String get routeAddHint => 'GPX or FIT from your watch, Strava or Komoot';

  @override
  String get useRuler => 'Use the ruler';

  @override
  String get aiSetting => 'Features with AI';

  @override
  String get importPasteHintNoAi => 'Paste a routine here: one shared from StrideLift, JSON or CSV.';

  @override
  String get momentAddNote => 'Add a note';

  @override
  String get momentNoteTitle => 'Photo note';

  @override
  String get momentNoteHint => 'Pump, lighting, time of day…';

  @override
  String get saveChangesPickBody =>
      'Pick the changes to keep. Next time you start the routine, it will have them.';

  @override
  String get stretchStartNow => 'Start now';

  @override
  String get stretchStartHint => 'A session with just this stretch, to log it';

  @override
  String get stretchAddToSession => 'Add to the workout';

  @override
  String get stretchAddHint => 'It goes into the workout you have open';

  @override
  String get hevyPasteRow => 'Paste a workout from Hevy';

  @override
  String get hevyPasteHint =>
      'In Hevy, share the workout as text, copy it and paste it here. Exercises are matched to the library by name.';

  @override
  String get hevyPasteNothing => 'No sets in this text yet.';

  @override
  String get hevyImport => 'Add to history';

  @override
  String get routesBeta => 'Routes';

  @override
  String get routesBetaHint => 'Runs, rides and hikes from GPX or FIT files';

  @override
  String get routesEmpty =>
      'Import a run, ride or hike from Strava, Garmin, Komoot or your watch (GPX or FIT) and it shows up here with its map, splits and bests.';

  @override
  String routesHomeDetail(int n, String distance) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n routes', one: '1 route');
    return '$_temp0 this month · $distance';
  }

  @override
  String get mapAskTitle => 'Show a street map?';

  @override
  String get mapAskBody =>
      'Map pictures come from OpenStreetMap. Its server can see roughly which area you look at. Your run itself is never sent.';

  @override
  String get mapAskYes => 'Show the map';

  @override
  String get mapAskNo => 'Only my line';

  @override
  String get mapSetting => 'Street map behind your route';

  @override
  String get mapSettingHint =>
      'Pictures from OpenStreetMap. Its server sees roughly which area you look at. Your run is never sent.';

  @override
  String get mapServer => 'Map server';

  @override
  String get mapServerHint =>
      'Where map pictures come from. Change it only if you have your own tile server. The address needs https.';

  @override
  String get mapServerBad => 'Use an https address with z, x and y in curly brackets.';

  @override
  String get mapServerSave => 'Use this server';

  @override
  String get mapServerReset => 'Back to OpenStreetMap';

  @override
  String get mapOpen => 'Open the map';

  @override
  String get mapZoomIn => 'Zoom in';

  @override
  String get mapZoomOut => 'Zoom out';

  @override
  String get mapWhole => 'Show the whole route';

  @override
  String get routeBestsCaps => 'BESTS';

  @override
  String get routeRecord => 'Record';

  @override
  String get routeLongest => 'Longest';

  @override
  String routeYourBest(String time) {
    return 'Your best $time';
  }

  @override
  String get widgetGlassSetting => 'See-through background';

  @override
  String get widgetGlassHint =>
      'Lets your wallpaper show behind the widgets. On Samsung with One UI 7 or later it shows blurred.';

  @override
  String get widgetOpacity => 'Opacity';

  @override
  String get saveToMyFoods => 'Save to My foods';

  @override
  String get savedToMyFoods => 'Saved to My foods';

  @override
  String get feelTitle => 'How did it go?';

  @override
  String get feelStars => 'Rating';

  @override
  String get feelStrain => 'Effort';

  @override
  String get strainLevel1 => 'Easy';

  @override
  String get strainLevel2 => 'Comfortable';

  @override
  String get strainLevel3 => 'Hard';

  @override
  String get strainLevel4 => 'Very hard';

  @override
  String get strainLevel5 => 'All out';

  @override
  String get stickerAdd => 'Add another';

  @override
  String get inYourRoutines => 'In your routines';

  @override
  String get progEffortCap => 'Max effort';

  @override
  String nextTough(String cap) {
    return 'same weight: last time went past $cap';
  }

  @override
  String get colorPickTitle => 'Your colour';

  @override
  String get colorPickUse => 'Use this colour';

  @override
  String get tplCalisPush => '5-level bodyweight push progression from negatives to one-arm push-ups';

  @override
  String get tplCalisPull => 'Warm-up plus 5 levels from rows and hangs to strict pull-ups';

  @override
  String get tplCalisSquat => 'Warm-up plus 5 levels from deep squats to unassisted pistol squats';

  @override
  String get holdToFinish => 'Hold to finish';

  @override
  String get arrangeAction => 'Arrange';

  @override
  String get arrangeTitle => 'Arrange this routine';

  @override
  String get arrangeSpread => 'Spread the muscles';

  @override
  String get arrangeSpreadHint => 'Reorders so the same muscle doesn\'t come twice in a row';

  @override
  String get arrangePair => 'Make supersets';

  @override
  String get arrangePairHint => 'Links back-to-back exercises that share no muscle';

  @override
  String get arrangeSpreadDone => 'Routine reordered';

  @override
  String arrangePairDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n supersets made',
      one: '1 superset made',
    );
    return '$_temp0';
  }

  @override
  String get arrangeNothing => 'Already in good order';

  @override
  String get wearHeartLive => 'Heart rate during workouts';

  @override
  String bpReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n readings',
      one: '1 reading',
      zero: 'No readings yet',
    );
    return '$_temp0';
  }

  @override
  String get bpNormal => 'Normal';

  @override
  String get bpElevated => 'Elevated';

  @override
  String get bpStage1 => 'High · stage 1';

  @override
  String get bpStage2 => 'High · stage 2';

  @override
  String get bpCrisis => 'Very high';

  @override
  String get bpInNormal => 'Normal readings';

  @override
  String bpShare(int a, int b) {
    return '$a of $b';
  }

  @override
  String get bpAvgPulse => 'Average pulse';

  @override
  String get bpGuide => 'Categories follow the AHA guide: normal is under 120/80.';

  @override
  String get bpEmpty =>
      'Log your blood pressure and you\'ll see it here: the latest reading, how it changes and every entry.';

  @override
  String get bpDeleteTitle => 'Delete this reading?';

  @override
  String get historyAsRoutine => 'Save as a routine';

  @override
  String get historyAllWarmup => 'Mark all as warm-up';

  @override
  String get historyUnmarkWarmup => 'Undo warm-up';

  @override
  String get openExerciseSettings => 'Exercise settings';

  @override
  String get suppOrderTitle => 'Order supplements';

  @override
  String get suppOrderHint => 'Drag them into the order you take them.';

  @override
  String get suppOrderByTime => 'Sort by time';

  @override
  String suppHistoryTitle(String date) {
    return 'Taken every day since $date?';
  }

  @override
  String suppHistoryBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ticks the $count days it was due, so your stats start with your history.',
      one: 'Ticks the 1 day it was due, so your stats start with your history.',
    );
    return '$_temp0 You can untick any day later.';
  }

  @override
  String get suppHistoryYes => 'Tick them';

  @override
  String get suppHistoryNo => 'Start empty';

  @override
  String suppHistoryDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ticked',
      one: '1 day ticked',
    );
    return '$_temp0';
  }

  @override
  String get hcSection => 'Health Connect';

  @override
  String get hcFoodWrite => 'Save your meals';

  @override
  String get hcFoodWriteHint =>
      'Each food you log goes to Health Connect with its calories and nutrients, so other apps count it too. Also sends the last 30 days.';

  @override
  String get monthlyAvgTitle => 'Monthly average';

  @override
  String get yearlyAvgTitle => 'Yearly average';

  @override
  String get weightDeleteTitle => 'Delete this weigh-in?';

  @override
  String get filterPinHint => 'Hold a filter to pin it to the bar';

  @override
  String get filterUnpinned => 'Unpinned from the bar';

  @override
  String get voicePointStart =>
      'When you start, it tells you the first set. If you don\'t rest, it tells you the next one right away.';

  @override
  String get dayStartSetting => 'Day starts';

  @override
  String get dayStartMidnight => 'Midnight';

  @override
  String get dayStartHint =>
      'Anything you log before this time (workouts, meals, water) counts for the day before. Handy if you go to bed late.';

  @override
  String get voiceLangLabel => 'Voice language';

  @override
  String get voiceLangSame => 'Same as the app';

  @override
  String get voiceLangHint => 'It can differ from the app\'s';

  @override
  String platesFrom(String gym) {
    return 'Plates at $gym';
  }

  @override
  String get platesStandard => 'Standard plates';

  @override
  String get platesSetYours => 'Set yours';

  @override
  String get progScheme => 'Set scheme';

  @override
  String get progSchemeStraight => 'Straight';

  @override
  String get progSchemeTop => 'Top set';

  @override
  String get progSchemePyramid => 'Pyramid';

  @override
  String get progSchemeTopHint => 'One heavy set, then lighter ones. The heavy one decides when to go up.';

  @override
  String get progSchemePyramidHint =>
      'Each set lighter with 2 more reps. The first one decides when to go up.';

  @override
  String get progSchemeDrop => 'Lighter sets';

  @override
  String get progSchemeNext => 'Next time';

  @override
  String get shareInstagramStory => 'Share to your Instagram story';

  @override
  String get progWave => '5/3/1';

  @override
  String get progWaveHint =>
      '4 weeks: 5s, 3s, 5/3/1 and a light one, on a training max. Hit the last set and it goes up.';

  @override
  String get progWaveTm => 'Training max';

  @override
  String get progWaveStep => 'Up each cycle';

  @override
  String get progWaveExtra => 'Light extra sets';

  @override
  String get progWaveFail => 'Missed it? Lower by';

  @override
  String progWaveWeek(int n) {
    return 'Week $n of 4';
  }

  @override
  String get progWaveNoTm => 'Set your training max to start: about 90 % of your best single.';

  @override
  String nextWave(int n) {
    return 'week $n of 4 · last set, all you can';
  }

  @override
  String get nextWaveLight => 'light week: the cycle closes here';

  @override
  String repOfN(int n, int total) {
    return 'Rep $n of $total';
  }

  @override
  String get repHold => 'Hold each rep';

  @override
  String get repHoldHint => 'For rehab and control';

  @override
  String get repHoldOn => 'Counts every hold for you';

  @override
  String startRepHold(int reps, int s) {
    return 'Start · $reps × $s s';
  }

  @override
  String get rampUsed => 'Your automatic warm-ups use it';

  @override
  String get rampAdd => 'Add step';

  @override
  String rampStep(int n) {
    return 'Warm-up step $n';
  }

  @override
  String get rampPct => 'Of your working weight';

  @override
  String get rampReps => 'Reps';

  @override
  String get rampRemove => 'Remove step';

  @override
  String get rampReset => 'Back to the usual ramp';

  @override
  String get detailTargetPectoralisMajor => 'Pectoralis major';

  @override
  String get detailTargetPectoralisMajorClavicular => 'Pectoralis major (clavicular part)';

  @override
  String get detailTargetPectoralisMajorSternocostal => 'Pectoralis major (sternocostal part)';

  @override
  String get detailTargetPectoralisMajorAbdominal => 'Pectoralis major (abdominal part)';

  @override
  String get detailTargetPectoralisMinor => 'Pectoralis minor';

  @override
  String get detailTargetDeltoidAnterior => 'Front of the shoulder (anterior deltoid)';

  @override
  String get detailTargetDeltoidLateral => 'Side of the shoulder (lateral deltoid)';

  @override
  String get detailTargetDeltoidPosterior => 'Back of the shoulder (posterior deltoid)';

  @override
  String get detailTargetTrapeziusUpper => 'Upper trapezius';

  @override
  String get detailTargetTrapeziusMiddle => 'Middle trapezius';

  @override
  String get detailTargetTrapeziusLower => 'Lower trapezius';

  @override
  String get detailTargetSerratusAnterior => 'Serratus anterior';

  @override
  String get detailTargetRhomboids => 'Rhomboids';

  @override
  String get detailTargetRhomboidMajor => 'Rhomboid major';

  @override
  String get detailTargetRhomboidMinor => 'Rhomboid minor';

  @override
  String get detailTargetLevatorScapulae => 'Levator scapulae';

  @override
  String get detailTargetLatissimusDorsi => 'Latissimus dorsi';

  @override
  String get detailTargetTeresMajor => 'Teres major';

  @override
  String get detailTargetSupraspinatus => 'Supraspinatus';

  @override
  String get detailTargetInfraspinatus => 'Infraspinatus';

  @override
  String get detailTargetTeresMinor => 'Teres minor';

  @override
  String get detailTargetSubscapularis => 'Subscapularis';

  @override
  String get detailTargetBicepsBrachii => 'Front of the arm (biceps)';

  @override
  String get detailTargetBicepsBrachiiLong => 'Front of the arm (biceps, long head)';

  @override
  String get detailTargetBicepsBrachiiShort => 'Front of the arm (biceps, short head)';

  @override
  String get detailTargetBrachialis => 'Brachialis';

  @override
  String get detailTargetBrachioradialis => 'Brachioradialis';

  @override
  String get detailTargetTricepsBrachii => 'Back of the arm (triceps)';

  @override
  String get detailTargetTricepsBrachiiLong => 'Back of the arm (triceps, long head)';

  @override
  String get detailTargetTricepsBrachiiLateral => 'Back of the arm (triceps, outer head)';

  @override
  String get detailTargetTricepsBrachiiMedial => 'Back of the arm (triceps, inner head)';

  @override
  String get detailTargetAnconeus => 'Anconeus';

  @override
  String get detailTargetForearmPronators => 'Forearm pronators';

  @override
  String get detailTargetPronatorTeres => 'Pronator teres';

  @override
  String get detailTargetPronatorQuadratus => 'Pronator quadratus';

  @override
  String get detailTargetForearmSupinators => 'Forearm supinators';

  @override
  String get detailTargetSupinator => 'Supinator';

  @override
  String get detailTargetWristFlexors => 'Wrist flexors';

  @override
  String get detailTargetFlexorCarpiRadialis => 'Flexor carpi radialis';

  @override
  String get detailTargetFlexorCarpiUlnaris => 'Flexor carpi ulnaris';

  @override
  String get detailTargetPalmarisLongus => 'Palmaris longus';

  @override
  String get detailTargetWristExtensors => 'Wrist extensors';

  @override
  String get detailTargetExtensorCarpiRadialisLongus => 'Extensor carpi radialis longus';

  @override
  String get detailTargetExtensorCarpiRadialisBrevis => 'Extensor carpi radialis brevis';

  @override
  String get detailTargetExtensorCarpiUlnaris => 'Extensor carpi ulnaris';

  @override
  String get detailTargetExtrinsicFingerFlexors => 'Extrinsic finger flexors';

  @override
  String get detailTargetFlexorDigitorumSuperficialis => 'Flexor digitorum superficialis';

  @override
  String get detailTargetFlexorDigitorumProfundus => 'Flexor digitorum profundus';

  @override
  String get detailTargetFlexorPollicisLongus => 'Flexor pollicis longus';

  @override
  String get detailTargetExtrinsicFingerExtensors => 'Extrinsic finger extensors';

  @override
  String get detailTargetExtensorDigitorum => 'Extensor digitorum';

  @override
  String get detailTargetExtensorIndicis => 'Extensor indicis';

  @override
  String get detailTargetExtensorDigitiMinimi => 'Extensor digiti minimi';

  @override
  String get detailTargetExtensorPollicisLongus => 'Extensor pollicis longus';

  @override
  String get detailTargetExtensorPollicisBrevis => 'Extensor pollicis brevis';

  @override
  String get detailTargetThenarMuscles => 'Thenar muscles';

  @override
  String get detailTargetHypothenarMuscles => 'Hypothenar muscles';

  @override
  String get detailTargetHandInterossei => 'Hand interossei';

  @override
  String get detailTargetHandLumbricals => 'Hand lumbricals';

  @override
  String get detailTargetAdductorPollicis => 'Adductor pollicis';

  @override
  String get detailTargetRectusAbdominis => 'Rectus abdominis';

  @override
  String get detailTargetAbdominalObliques => 'Abdominal obliques';

  @override
  String get detailTargetExternalOblique => 'External oblique';

  @override
  String get detailTargetInternalOblique => 'Internal oblique';

  @override
  String get detailTargetTransversusAbdominis => 'Transversus abdominis';

  @override
  String get detailTargetErectorSpinae => 'Erector spinae';

  @override
  String get detailTargetIliocostalis => 'Iliocostalis (erector spinae column)';

  @override
  String get detailTargetLongissimus => 'Longissimus (erector spinae column)';

  @override
  String get detailTargetSpinalis => 'Spinalis (erector spinae column)';

  @override
  String get detailTargetLumbarMultifidus => 'Lumbar multifidus';

  @override
  String get detailTargetSemispinalisThoracis => 'Semispinalis thoracis';

  @override
  String get detailTargetQuadratusLumborum => 'Quadratus lumborum';

  @override
  String get detailTargetQuadriceps => 'Quadriceps';

  @override
  String get detailTargetVasti => 'Vasti';

  @override
  String get detailTargetRectusFemoris => 'Rectus femoris';

  @override
  String get detailTargetVastusLateralis => 'Vastus lateralis';

  @override
  String get detailTargetVastusMedialis => 'Vastus medialis';

  @override
  String get detailTargetVastusIntermedius => 'Vastus intermedius';

  @override
  String get detailTargetHipExtendingHamstrings => 'Hip-extending hamstrings';

  @override
  String get detailTargetKneeFlexingHamstrings => 'Knee-flexing hamstrings';

  @override
  String get detailTargetBicepsFemorisLong => 'Biceps femoris (long head)';

  @override
  String get detailTargetBicepsFemorisShort => 'Biceps femoris (short head)';

  @override
  String get detailTargetSemitendinosus => 'Semitendinosus';

  @override
  String get detailTargetSemimembranosus => 'Semimembranosus';

  @override
  String get detailTargetGluteusMaximus => 'Gluteus maximus';

  @override
  String get detailTargetGluteusMedius => 'Gluteus medius';

  @override
  String get detailTargetGluteusMinimus => 'Gluteus minimus';

  @override
  String get detailTargetGlutealAbductors => 'Gluteal abductors';

  @override
  String get detailTargetTricepsSurae => 'Triceps surae';

  @override
  String get detailTargetGastrocnemiusMedial => 'Gastrocnemius (medial head)';

  @override
  String get detailTargetGastrocnemiusLateral => 'Gastrocnemius (lateral head)';

  @override
  String get detailTargetSoleus => 'Soleus';

  @override
  String get detailRegionChest => 'Chest';

  @override
  String get detailRegionShoulders => 'Shoulders and upper back';

  @override
  String get detailRegionArms => 'Arms and hands';

  @override
  String get detailRegionTrunk => 'Trunk and spine';

  @override
  String get detailRegionLegs => 'Glutes and legs';

  @override
  String get detailTargets => 'Muscles in detail';

  @override
  String get detailSets => 'Muscles in detail';

  @override
  String get detailEmptySelection => 'None yet';

  @override
  String get detailSearchTargets => 'Search muscles';

  @override
  String get detailClear => 'Clear all';

  @override
  String get detailReset => 'Restore default';

  @override
  String get detailCreate => 'Your own label';

  @override
  String get detailLabelName => 'New label';

  @override
  String get detailDuplicateLabel => 'That name is already in use';

  @override
  String get detailUnavailable => 'Removed label';

  @override
  String get detailExplain => 'A set counts for every muscle it works.';

  @override
  String get detailAnatomy => 'Muscles';

  @override
  String get detailGroups => 'Groups';

  @override
  String get detailCustom => 'Your labels';

  @override
  String get detailNoSets => 'No sets in this period yet';

  @override
  String get detailNoAssigned => 'Edit your exercises to sort these sets';

  @override
  String get detailShowZero => 'Show untrained ones';

  @override
  String get detailZero => 'No sets';

  @override
  String get detailTargetNeckFlexors => 'Neck flexors';

  @override
  String get detailTargetNeckExtensors => 'Neck extensors';

  @override
  String get detailTargetNeckLateralFlexors => 'Neck lateral flexors';

  @override
  String get detailTargetSternocleidomastoid => 'Sternocleidomastoid';

  @override
  String get detailTargetScaleneAnterior => 'Anterior scalene';

  @override
  String get detailTargetScaleneMiddle => 'Middle scalene';

  @override
  String get detailTargetScalenePosterior => 'Posterior scalene';

  @override
  String get detailTargetLongusColli => 'Longus colli';

  @override
  String get detailTargetLongusCapitis => 'Longus capitis';

  @override
  String get detailTargetSpleniusCapitis => 'Splenius capitis';

  @override
  String get detailTargetSpleniusCervicis => 'Splenius cervicis';

  @override
  String get detailTargetSemispinalisCapitis => 'Semispinalis capitis';

  @override
  String get detailTargetSemispinalisCervicis => 'Semispinalis cervicis';

  @override
  String get detailTargetCervicalMultifidus => 'Cervical multifidus';

  @override
  String get detailTargetHipAdductors => 'Hip adductors';

  @override
  String get detailTargetAdductorMagnus => 'Adductor magnus';

  @override
  String get detailTargetAdductorMagnusAdductor => 'Adductor magnus (adductor part)';

  @override
  String get detailTargetAdductorMagnusIschiocondylar => 'Adductor magnus (ischiocondylar part)';

  @override
  String get detailTargetAdductorLongus => 'Adductor longus';

  @override
  String get detailTargetAdductorBrevis => 'Adductor brevis';

  @override
  String get detailTargetGracilis => 'Gracilis';

  @override
  String get detailTargetPectineus => 'Pectineus';

  @override
  String get detailTargetHipFlexors => 'Hip flexors';

  @override
  String get detailTargetIliopsoas => 'Iliopsoas';

  @override
  String get detailTargetIliacus => 'Iliacus';

  @override
  String get detailTargetPsoasMajor => 'Psoas major';

  @override
  String get detailTargetSartorius => 'Sartorius';

  @override
  String get detailTargetTensorFasciaeLatae => 'Tensor fasciae latae';

  @override
  String get detailTargetDeepHipRotators => 'Deep hip rotators';

  @override
  String get detailTargetPiriformis => 'Piriformis';

  @override
  String get detailTargetObturatorInternus => 'Obturator internus';

  @override
  String get detailTargetObturatorExternus => 'Obturator externus';

  @override
  String get detailTargetGemellusSuperior => 'Superior gemellus';

  @override
  String get detailTargetGemellusInferior => 'Inferior gemellus';

  @override
  String get detailTargetQuadratusFemoris => 'Quadratus femoris';

  @override
  String get detailTargetAnkleDorsiflexors => 'Ankle dorsiflexors';

  @override
  String get detailTargetLateralFibularis => 'Lateral fibularis muscles';

  @override
  String get detailTargetTibialisAnterior => 'Tibialis anterior';

  @override
  String get detailTargetTibialisPosterior => 'Tibialis posterior';

  @override
  String get detailTargetFibularisLongus => 'Fibularis longus';

  @override
  String get detailTargetFibularisBrevis => 'Fibularis brevis';

  @override
  String get detailTargetFibularisTertius => 'Fibularis tertius';

  @override
  String get detailTargetExtrinsicToeFlexors => 'Extrinsic toe flexors';

  @override
  String get detailTargetExtrinsicToeExtensors => 'Extrinsic toe extensors';

  @override
  String get detailTargetFlexorHallucisLongus => 'Flexor hallucis longus';

  @override
  String get detailTargetFlexorDigitorumLongus => 'Flexor digitorum longus';

  @override
  String get detailTargetExtensorHallucisLongus => 'Extensor hallucis longus';

  @override
  String get detailTargetExtensorDigitorumLongus => 'Extensor digitorum longus';

  @override
  String get detailTargetIntrinsicFootMuscles => 'Intrinsic foot muscles';

  @override
  String get detailTargetAbductorHallucis => 'Abductor hallucis';

  @override
  String get detailTargetFlexorHallucisBrevis => 'Flexor hallucis brevis';

  @override
  String get detailTargetAdductorHallucis => 'Adductor hallucis';

  @override
  String get detailTargetAbductorDigitiMinimiFoot => 'Abductor digiti minimi (foot)';

  @override
  String get detailTargetFlexorDigitiMinimiBrevisFoot => 'Flexor digiti minimi brevis (foot)';

  @override
  String get detailTargetFlexorDigitorumBrevis => 'Flexor digitorum brevis';

  @override
  String get detailTargetQuadratusPlantae => 'Quadratus plantae';

  @override
  String get detailTargetFootLumbricals => 'Foot lumbricals';

  @override
  String get detailTargetPlantarInterossei => 'Plantar interossei';

  @override
  String get detailTargetDorsalFootInterossei => 'Dorsal foot interossei';

  @override
  String get detailTargetExtensorDigitorumBrevis => 'Extensor digitorum brevis';

  @override
  String get detailTargetExtensorHallucisBrevis => 'Extensor hallucis brevis';

  @override
  String get detailRegionNeck => 'Neck';

  @override
  String get detailRegionHip => 'Hip';

  @override
  String get detailRegionFoot => 'Lower leg and foot';

  @override
  String get detailNoMatches => 'Nothing found';

  @override
  String get detailSelected => 'Selected';

  @override
  String get detailTargetGastrocnemius => 'Gastrocnemius';

  @override
  String get detailManageLabel => 'Rename or delete';

  @override
  String get detailDeleteLabel => 'Delete label?';

  @override
  String detailDeleteLabelBody(String name) {
    return '$name is removed from every exercise that uses it. Your workouts stay as they are.';
  }

  @override
  String detailCustomName(String name) {
    return '$name (yours)';
  }

  @override
  String detailDuplicateName(String name, String index) {
    return '$name ($index)';
  }

  @override
  String get detailLabelHint => 'Grip, mobility…';

  @override
  String detailCreateNamed(String name) {
    return 'Add “$name”';
  }

  @override
  String detailUnclassifiedSets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sets have no detail yet.',
      one: '1 set has no detail yet.',
    );
    return '$_temp0';
  }

  @override
  String get runTitle => 'Run & sports';

  @override
  String get runHomeStart => 'Run, walk, hike or ride with GPS';

  @override
  String runHomeWeek(String distance) {
    return '$distance in the last 7 days';
  }

  @override
  String get runStart => 'Start';

  @override
  String get apTitle => 'Automatic pause';

  @override
  String get cycTitle => 'Cycle';

  @override
  String get cycOnly => 'Only on this phone and in your backup.';

  @override
  String get cycCalendar => 'Calendar';

  @override
  String get cycLastAsk => 'When did your last period start?';

  @override
  String get cycIntro => 'Log your period and see where you are in your cycle.';

  @override
  String get cycSetupLife => 'Which fits you best?';

  @override
  String get cycLifeNatural => 'Natural cycle';

  @override
  String get cycLifeNaturalHint => 'No hormonal birth control';

  @override
  String get cycLifeIrregular => 'Irregular cycle';

  @override
  String get cycLifeIrregularHint => 'The length changes a lot';

  @override
  String get cycLifeCopper => 'Copper coil';

  @override
  String get cycLifeCopperHint => 'Your own cycle goes on';

  @override
  String get cycLifeHormonal => 'Hormonal birth control';

  @override
  String get cycLifeHormonalHint => 'Pill, ring, patch, hormonal coil, implant or injection';

  @override
  String get cycLifePregnant => 'Pregnancy';

  @override
  String get cycLifePregnantHint => 'Or a birth not long ago';

  @override
  String get cycLifeMenopause => 'Around menopause';

  @override
  String get cycLifeMenopauseHint => 'Periods change or have stopped';

  @override
  String get cycSetupLast => 'First day of your last period';

  @override
  String get cycSetupLastBleed => 'First day of your last bleeding';

  @override
  String get cycDontKnow => 'I don\'t know';

  @override
  String get cycPickDay => 'Pick a day';

  @override
  String get cycUsualCycle => 'Usual cycle, from start to start';

  @override
  String get cycUsualPeriod => 'Usual period';

  @override
  String cycDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get cycSwitchOn => 'Switch on';

  @override
  String get cycPrivacy => 'What you log here stays on your phone and is part of your backups.';

  @override
  String get cycNotPlan => 'Estimates only. They cannot be used to avoid or plan a pregnancy.';

  @override
  String get cycStarted => 'Period started';

  @override
  String get cycEnded => 'Period ended';

  @override
  String get cycPeriodRemoved => 'Removed';

  @override
  String get cycEndRemoved => 'End removed';

  @override
  String get cycDayCleared => 'Day cleared';

  @override
  String get cycBleedStarted => 'Bleeding started';

  @override
  String get cycBleedEnded => 'Bleeding ended';

  @override
  String get cycOtherDay => 'Another day';

  @override
  String cycDay(int n) {
    return 'Day $n';
  }

  @override
  String cycBleedDay(int n) {
    return 'Bleeding, day $n';
  }

  @override
  String get cycNoBleed => 'No bleeding today';

  @override
  String cycRingLabel(int n) {
    return 'Cycle day $n';
  }

  @override
  String get cycPeriod => 'Period';

  @override
  String get cycFollicular => 'Follicular';

  @override
  String get cycOvulation => 'Ovulation';

  @override
  String get cycLuteal => 'Luteal';

  @override
  String get cycEstimated => 'estimated';

  @override
  String get cycPeriodLine => 'The first days of a new cycle. The lining of the womb leaves the body.';

  @override
  String get cycFollicularLine => 'The days after your period. An egg is getting ready.';

  @override
  String get cycOvulationLine => 'An egg may be released around now. Dates alone cannot tell the exact day.';

  @override
  String get cycLutealLine => 'The days between ovulation and your next period.';

  @override
  String get cycPmsLine =>
      'The last days before a period (PMS days). Some people feel tired, low or bloated now, others notice nothing.';

  @override
  String get cycNext => 'Next period';

  @override
  String get cycOvulationRow => 'Ovulation';

  @override
  String cycExpected(String range) {
    return 'expected $range';
  }

  @override
  String cycOvulationRange(String range) {
    return 'estimated $range';
  }

  @override
  String cycRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String cycLate(String range) {
    return 'Later than expected. The estimate was $range. Cycles change from time to time.';
  }

  @override
  String cycBasis(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Based on your last $n cycles.',
      one: 'Based on your last cycle. It gets better with each period.',
    );
    return '$_temp0';
  }

  @override
  String get cycBasisSetup => 'Based on the length you entered. It gets better with each period.';

  @override
  String get cycFew => 'Not enough to say yet. After your next period the app can estimate a date.';

  @override
  String get cycFewIrregular =>
      'Not enough to say yet. With an irregular cycle the app needs three full cycles.';

  @override
  String get cycNoStart => 'Log the first day of your period and the count starts.';

  @override
  String get cycUneven => 'Your cycles vary a lot, so the app gives no date.';

  @override
  String cycOld(String date) {
    return 'Your last logged period started on $date. Log the next one and the count starts again.';
  }

  @override
  String get cycWhyHormonal =>
      'Hormonal birth control changes the natural cycle, so the app does not estimate phases or dates. You can log bleeding and how you feel.';

  @override
  String get cycWhyPregnant =>
      'In pregnancy and the time after a birth there are no regular phases, so the app does not estimate any. You can log bleeding and how you feel.';

  @override
  String get cycWhyMenopause =>
      'Around menopause the cycle changes from month to month, so the app does not estimate phases or dates. You can log bleeding and how you feel.';

  @override
  String get cycEndAsk => 'Has your period ended?';

  @override
  String cycEndAskBody(String date) {
    return 'Easy to forget. It started on $date.';
  }

  @override
  String cycEndYes(String date) {
    return 'Yes, about $date';
  }

  @override
  String get cycEndStill => 'Still going';

  @override
  String get cycToday => 'How is today?';

  @override
  String get cycFlow => 'Flow';

  @override
  String get cycSpotting => 'Spotting';

  @override
  String get cycLight => 'Light';

  @override
  String get cycMedium => 'Medium';

  @override
  String get cycHeavy => 'Heavy';

  @override
  String get cycSoaking => 'I change pad or tampon every 1 to 2 hours';

  @override
  String get cycFlowAsk => 'Is this your period? Then tap Period started.';

  @override
  String get cycSigns => 'How you feel';

  @override
  String get cycCramps => 'Cramps';

  @override
  String get cycHeadache => 'Headache';

  @override
  String get cycBloating => 'Bloating';

  @override
  String get cycBreasts => 'Tender breasts';

  @override
  String get cycBackPain => 'Back pain';

  @override
  String get cycTired => 'Tired';

  @override
  String get cycLowMood => 'Low mood';

  @override
  String get cycIrritable => 'Irritable';

  @override
  String get cycCravings => 'Cravings';

  @override
  String get cycAcne => 'Acne';

  @override
  String get cycPoorSleep => 'Poor sleep';

  @override
  String get cycGoodEnergy => 'Good energy';

  @override
  String get cycStrongPain => 'Pain keeps me from normal things';

  @override
  String get cycEasy => 'Easy is fine today';

  @override
  String get cycEasyBody =>
      'Lighter weights or fewer sets count too, and gentle movement can ease period pain. If you feel like training as planned, do it.';

  @override
  String get cycEasyMove => 'Mobility';

  @override
  String get cycEasyWalk => 'Walk';

  @override
  String get cycLogged => 'Logged';

  @override
  String get cycOpenDay => 'Tap a day to add or change it.';

  @override
  String get cycClearDay => 'Clear this day';

  @override
  String get cycJoined => 'Counted as the same period';

  @override
  String cycMoved(String date) {
    return 'Start moved to $date';
  }

  @override
  String get cycClose => 'That is close to the last one. Undo if it was a slip.';

  @override
  String get cycPatterns => 'Your patterns';

  @override
  String cycPatWait(int n) {
    return 'After 3 full cycles you see here how sleep, mood, energy and training go with your cycle. $n of 3 so far.';
  }

  @override
  String get cycPatNone => 'Not enough sleep, mood or workouts logged in these cycles yet.';

  @override
  String get cycPatSame => 'About the same in every phase';

  @override
  String get cycPatMostly => 'Mostly in';

  @override
  String get cycPatAny => 'In no phase more than in others';

  @override
  String cycPatFoot(int n) {
    return 'From your last $n cycles. This is your log, not a rule.';
  }

  @override
  String get cycPatWorkouts => 'Workouts a week';

  @override
  String get cycPatEnergy => 'Energy before workouts';

  @override
  String cycOutOf5(String n) {
    return '$n of 5';
  }

  @override
  String get cycPhases => 'What the phases mean';

  @override
  String get cycPmsTitle => 'PMS days';

  @override
  String get cycPeriodLong =>
      'Day 1 is the first day of bleeding. A period often lasts 2 to 7 days. Doctors count it as the first part of the follicular phase.';

  @override
  String get cycFollicularLong =>
      'From the end of the period to ovulation. This part changes most from cycle to cycle, so it is why some cycles are long and others short.';

  @override
  String get cycOvulationLong =>
      'An egg leaves the ovary, for most people 10 to 16 days before the next period. The app counts back from the expected period. The more your cycles vary, the wider the range, and the real day can still be outside of it.';

  @override
  String get cycLutealLong =>
      'From ovulation to the next period, about two weeks. The last week of it is marked as PMS days, but signs can start earlier.';

  @override
  String get cycTrainTitle => 'Phases and training';

  @override
  String get cycTrainLong =>
      'Studies on training by phase are weak and do not agree. How you feel today is the better guide, so the app never changes a plan or a calorie goal because of a phase.';

  @override
  String get cycDoctor => 'Worth asking a doctor';

  @override
  String get cycDoctorFoot => 'Not a diagnosis. It follows general advice for patients.';

  @override
  String get cycAlertPregnant =>
      'Bleeding in pregnancy needs advice right away: call your maternity unit, midwife or doctor. If it is heavy, or you have strong pain or feel faint, call the emergency number. After a birth, some weeks of bleeding are normal, but tell them if it gets heavier.';

  @override
  String get cycAlertMenopause =>
      'You logged bleeding after a year or more without it. It is not usually serious, but a doctor should always check it, even if it happened once.';

  @override
  String get cycAlertPain =>
      'You logged pain that keeps you from normal things. You do not have to put up with that, a doctor can help. If it is severe and painkillers do not help, ask for help the same day.';

  @override
  String get cycAlertHeavy =>
      'You logged very heavy bleeding. Please tell a doctor. Heavy periods can lower your iron, and a blood test shows it.';

  @override
  String get cycAlertLong => 'You logged bleeding for longer than 7 days. Please tell a doctor about it.';

  @override
  String get cycAlertNone =>
      'Your last logged period started 3 months ago or more. If that is right and you do not know why, see a doctor. Pregnancy, stress, losing weight, or a lot of training with too little food can be reasons.';

  @override
  String get cycAlertBetween =>
      'You logged bleeding between periods. It is not usually serious, but a doctor should always check it. If you missed a period and your tummy hurts too, ask for help the same day.';

  @override
  String get cycAlertShort => 'Several of your cycles were shorter than 21 days. A doctor can find out why.';

  @override
  String cycAlertOften(int n) {
    return 'Several of your cycles were longer than $n days. A doctor can find out why.';
  }

  @override
  String get cycSettings => 'Cycle settings';

  @override
  String get cycSetDetails => 'Details on Home';

  @override
  String get cycSetDetailsHint => 'When off, Home shows only the word Cycle';

  @override
  String get cycSetRemind => 'Reminder a day before the expected period';

  @override
  String get cycSetRemindHint => 'It says only: StrideLift: a note for you';

  @override
  String get cycSwitchOff => 'Switch off and keep the data';

  @override
  String get cycDelete => 'Delete all cycle data';

  @override
  String get cycDeleteAsk => 'Delete all cycle data?';

  @override
  String get cycDeleteBody =>
      'This removes every period, symptom and note you logged here. Older backups still contain them.';

  @override
  String get cycNotif => 'StrideLift: a note for you';

  @override
  String get cycNotifChannel => 'Notes for you';

  @override
  String get cycNotifChannelWhy => 'Reminders you switched on yourself';

  @override
  String get cycSettingHint => 'Period, phases and how you feel. For anyone who wants it';

  @override
  String get cycOffer => 'Want to log your period and see your cycle phases?';

  @override
  String get cycWeight => 'Water can add a little weight around a period. It usually goes again.';

  @override
  String get cycHomeHint => 'Log how you feel';

  @override
  String get apHint => 'Stops the clock when you stand still. Off during timed interval steps.';

  @override
  String get apPaused => 'Paused by itself. Move to go on.';

  @override
  String get apGoOn => 'Go on';

  @override
  String get apFinish => 'Finish';

  @override
  String get apSaidPaused => 'Paused';

  @override
  String get apSaidGoing => 'Going on';

  @override
  String get apFirst => 'You stood still, so the clock stopped. It starts again when you move.';

  @override
  String get apChange => 'Change';

  @override
  String get apGotIt => 'Got it';

  @override
  String get apOff => 'Off';

  @override
  String apFor(String list) {
    return 'On for $list';
  }

  @override
  String get apStillTitle => 'Still running?';

  @override
  String get apStillBody => 'You have been standing still for 30 minutes.';

  @override
  String get apChannel => 'Automatic pause';

  @override
  String get apChannelWhy => 'Shows when a walk or run has paused by itself';

  @override
  String apMovingTotal(String moving, String total) {
    return 'Moving $moving, total $total';
  }

  @override
  String get runPause => 'Pause';

  @override
  String get runResume => 'Resume';

  @override
  String get runFinish => 'Hold to finish';

  @override
  String get runDiscard => 'Discard';

  @override
  String get runDiscardTitle => 'Discard this activity?';

  @override
  String get runDiscardBody => 'The route and time recorded so far will be deleted.';

  @override
  String get runRun => 'Run';

  @override
  String get runWalk => 'Walk';

  @override
  String get runHike => 'Hike';

  @override
  String get runRide => 'Ride';

  @override
  String get runDistance => 'Distance';

  @override
  String get runTime => 'Time';

  @override
  String get runPaceNow => 'Pace now';

  @override
  String get runPaceAvg => 'Average pace';

  @override
  String get runSpeedNow => 'Speed now';

  @override
  String get runSpeedAvg => 'Average speed';

  @override
  String get runSplit => 'Last km';

  @override
  String get runSearching => 'Looking for GPS';

  @override
  String get runGpsGood => 'GPS ready';

  @override
  String get runGpsWeak => 'Weak GPS signal';

  @override
  String get runPaused => 'Paused';

  @override
  String get runRecording => 'Recording';

  @override
  String get rbFree => 'Free run';

  @override
  String get rbFreeBody => 'Go as far as you like.';

  @override
  String get rbWalkBody => 'Any distance counts.';

  @override
  String get rbScreen => 'Works with the screen off';

  @override
  String get rbStays => 'Your route stays on your phone.';

  @override
  String get rbVoiceHint => 'Says each kilometre and how far you are ahead';

  @override
  String get rbVoiceHintMi => 'Says each mile and how far you are ahead';

  @override
  String rlKm(String n) {
    return 'km $n';
  }

  @override
  String rlMile(String n) {
    return 'mile $n';
  }

  @override
  String rlRange(String a, String b) {
    return '$a to $b';
  }

  @override
  String get rlHere => 'You are here';

  @override
  String get rlFastest => 'fastest';

  @override
  String rlFaster(String pace) {
    return '$pace, faster';
  }

  @override
  String rlSlower(String pace) {
    return '$pace, slower';
  }

  @override
  String rlPerKm(String time) {
    return '$time per km';
  }

  @override
  String rlPerMile(String time) {
    return '$time per mile';
  }

  @override
  String rlNext(String stop, String left) {
    return 'Next stop $stop, in $left';
  }

  @override
  String rlNextShort(String stop, String left) {
    return '$stop in $left';
  }

  @override
  String get rlFinish => 'Finish';

  @override
  String rlFinishAt(String size) {
    return 'Finish, $size';
  }

  @override
  String rlFinishIn(String left) {
    return 'Finish in $left';
  }

  @override
  String get rlFinished => 'You reached the finish';

  @override
  String rlAbout(String value) {
    return 'about $value';
  }

  @override
  String get rlEveryKm => 'Every kilometre';

  @override
  String get rlEveryMile => 'Every mile';

  @override
  String rlEveryFew(String size) {
    return 'Every $size';
  }

  @override
  String get rlSteps => 'Step by step';

  @override
  String rlStepsRange(int a, int b) {
    return 'Steps $a to $b';
  }

  @override
  String get rlRoute => 'Route';

  @override
  String get rlShowRoute => 'Show the route instead';

  @override
  String get rlShowKm => 'Kilometres';

  @override
  String get rlShowMiles => 'Miles';

  @override
  String get rlShowSteps => 'Steps';

  @override
  String get rlShowLine => 'Show the line instead';

  @override
  String get rlRouteEmpty => 'Your route appears here as soon as GPS is ready.';

  @override
  String get rlNow => 'Now';

  @override
  String get rlAverage => 'Average';

  @override
  String get rlAverageShort => 'Avg.';

  @override
  String rlUnitNow(String unit) {
    return '$unit now';
  }

  @override
  String rlUnitAverage(String unit) {
    return '$unit average';
  }

  @override
  String rlUnitAverageShort(String unit) {
    return '$unit avg.';
  }

  @override
  String get rlHold => 'Hold';

  @override
  String get rlLabel => 'Your run, stop by stop';

  @override
  String rdFaster(String size, String time, String day) {
    return 'First $size $time faster than $day';
  }

  @override
  String rdLevel(String size, String day) {
    return 'First $size as fast as $day';
  }

  @override
  String rdAt(String time) {
    return 'Finished at $time';
  }

  @override
  String get rdBars => 'Longer bar, faster kilometre';

  @override
  String get rdBarsMile => 'Longer bar, faster mile';

  @override
  String get rdBarsPart => 'Longer bar, faster part';

  @override
  String rdAll(int n) {
    return 'All $n stops';
  }

  @override
  String rdAllKm(int n) {
    return 'All $n kilometres';
  }

  @override
  String rdAllMiles(int n) {
    return 'All $n miles';
  }

  @override
  String rdBest(String size, String time) {
    return 'New best: $size in $time';
  }

  @override
  String rdBestGap(String time, String date) {
    return '$time faster than on $date';
  }

  @override
  String rdLongest(String size) {
    return 'Your longest so far: $size';
  }

  @override
  String rdLongestGap(String size, String date) {
    return '$size more than on $date';
  }

  @override
  String get rdClimbed => 'Climbed';

  @override
  String get rdHeart => 'Heart rate';

  @override
  String get rdEarlier => 'All times you did this';

  @override
  String rdFastestSaid(String stop) {
    return '$stop, the fastest';
  }

  @override
  String get rdNoDistance => 'No distance was recorded, only the time.';

  @override
  String get pgWeek => 'Km a week';

  @override
  String get pgWeekMi => 'Miles a week';

  @override
  String get pgLifted => 'Lifted';

  @override
  String get pgCapDistance => 'Your fastest time in each month';

  @override
  String get pgCapDistanceWeek => 'Your fastest time in each week';

  @override
  String get pgCapWeek => 'Each dot is 7 days';

  @override
  String get pgCapLift => 'Best single lift in each month, our estimate';

  @override
  String get pgCapLiftWeek => 'Best single lift in each week, our estimate';

  @override
  String get pgCapReps => 'Most reps in one set, each month';

  @override
  String get pgCapRepsWeek => 'Most reps in one set, each week';

  @override
  String get pgCapLifted => 'Each dot is 30 days';

  @override
  String get pgStart => 'Your line starts here';

  @override
  String pgIn(String month) {
    return 'than in $month';
  }

  @override
  String pgAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'than $n weeks ago',
      one: 'than last week',
    );
    return '$_temp0';
  }

  @override
  String pgFaster(String distance, String time, String than) {
    return 'Your $distance is $time faster $than';
  }

  @override
  String pgStronger(String exercise, String weight, String than) {
    return '$exercise: $weight stronger $than';
  }

  @override
  String pgMoreReps(String exercise, int n, String than) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$exercise: $n reps more $than',
      one: '$exercise: 1 rep more $than',
    );
    return '$_temp0';
  }

  @override
  String pgRan(String distance) {
    return 'You ran $distance in the last 7 days';
  }

  @override
  String pgMoved(String distance) {
    return 'You covered $distance in the last 7 days';
  }

  @override
  String pgMost(String distance) {
    return '$distance in 7 days, your most in 6 weeks';
  }

  @override
  String pgLiftedNews(String weight) {
    return 'You lifted $weight in the last 30 days';
  }

  @override
  String pgLiftedMost(String weight) {
    return '$weight in 30 days, your most in half a year';
  }

  @override
  String pgDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You trained on $n days in the last 30',
      one: 'You trained on 1 day in the last 30',
    );
    return '$_temp0';
  }

  @override
  String pgBack(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n workouts are behind you. An easy one is enough to go on.',
      one: '1 workout is behind you. An easy one is enough to go on.',
    );
    return '$_temp0';
  }

  @override
  String pgFirst(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Your first $n workouts are in',
      one: 'Your first workout is in',
    );
    return '$_temp0';
  }

  @override
  String pgFood(int n) {
    return 'You logged your food on $n of the last 14 days';
  }

  @override
  String get pgNone => 'Your line starts with your first workout or run';

  @override
  String pgGoal(String value) {
    return 'Goal $value';
  }

  @override
  String get pgGoalSet => 'Set a goal';

  @override
  String get pgGoalClose => 'You are close';

  @override
  String pgGoalWeeks(int low, int high) {
    return 'in $low to $high weeks';
  }

  @override
  String pgGoalWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n weeks or more',
      one: 'in 1 week or more',
    );
    return '$_temp0';
  }

  @override
  String pgSaid(String what, String first, String from, String last, String to) {
    return '$what. $first in $from, $last in $to.';
  }

  @override
  String pgSaidOne(String what, String last, String to) {
    return '$what. $last in $to.';
  }

  @override
  String pgNewest(String day) {
    return 'New best on $day';
  }

  @override
  String get pgNewestToday => 'New best today';

  @override
  String rlAgainst(String size, String time) {
    return '$size in $time';
  }

  @override
  String get pgFirstLap => 'Your first week';

  @override
  String get pgNextLap => 'Your next lap starts with one workout';

  @override
  String pgRow(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n weeks in a row',
      one: '1 week in a row',
    );
    return '$_temp0';
  }

  @override
  String pgThisWeek(int n, int goal) {
    return 'this week $n of $goal';
  }

  @override
  String get pgIn30 => 'in 30 days';

  @override
  String pgIn30Before(String weight) {
    return 'in 30 days, $weight in the 30 days before';
  }

  @override
  String get runRecovered => 'We saved your activity. Resume it or finish it now.';

  @override
  String get runDenied => 'Allow location access to record your route.';

  @override
  String get runBlocked => 'Location is blocked. Turn it on in the app\'s settings.';

  @override
  String get runServiceOff => 'Turn on your phone\'s location to start.';

  @override
  String get runOpenSettings => 'Open settings';

  @override
  String get runTooShort => 'Too short to save';

  @override
  String get runIntro => 'Your route is recorded even with the screen off. It is stored on your phone.';

  @override
  String get runNotifText => 'Recording your route';

  @override
  String get runLogSport => 'Log another sport';

  @override
  String get sportAll => 'All sports';

  @override
  String get runLogHint => 'For anything you did without GPS';

  @override
  String get runLogDuration => 'Duration';

  @override
  String get runLogDistance => 'Distance (optional)';

  @override
  String get runLogMeters => 'Distance in metres (optional)';

  @override
  String get runLogCheckTitle => 'Is that right?';

  @override
  String runLogCheckFast(String distance, String time, String speed) {
    return '$distance in $time is $speed per hour.';
  }

  @override
  String runLogCheckLong(String distance) {
    return 'You typed $distance. That is very far for one time.';
  }

  @override
  String runLogCheckShort(String distance) {
    return 'You typed $distance. That is very short.';
  }

  @override
  String get runLogCheckKeep => 'Yes, save it';

  @override
  String get runLogCheckBack => 'Change it';

  @override
  String get runLogWhen => 'Finished';

  @override
  String get runLogSave => 'Save activity';

  @override
  String get runLogged => 'Activity saved';

  @override
  String get rpTitle => 'Running plan';

  @override
  String get rpHint => 'From your first run to a marathon';

  @override
  String get rpAsk => 'What are you running for?';

  @override
  String get rpGoal5k => 'Run 5 km without stopping';

  @override
  String get rpGoal5kHint => 'For beginners. 9 weeks, 3 runs a week, walking breaks that slowly disappear.';

  @override
  String rpGoalWeeks(int weeks) {
    return '$weeks weeks, 3 to 5 runs a week';
  }

  @override
  String get rpHalf => 'Half marathon';

  @override
  String get rpMarathon => 'Marathon';

  @override
  String get rpPerWeek => 'Runs a week';

  @override
  String get rpRaceDate => 'Race date';

  @override
  String get rpRaceNone => 'No date yet';

  @override
  String get rpDays => 'Your days';

  @override
  String get rpDaysHint =>
      'Pick the days that suit you. A rest day between a faster run and a long run helps.';

  @override
  String rpBaseAsk(String distance) {
    return 'Have you run $distance or more in one go in the last month?';
  }

  @override
  String get rpYes => 'Yes';

  @override
  String get rpNotYet => 'Not yet';

  @override
  String rpBaseMissing(String goal) {
    return 'Then build up first. $goal is a good next step, and you can come back to this one after.';
  }

  @override
  String rpChooseGoal(String goal) {
    return 'Choose: $goal';
  }

  @override
  String rpStartsOn(String date) {
    return 'There is plenty of time. The plan starts on $date. Until then, keep running easy.';
  }

  @override
  String rpStartsLate(int weeks, int week) {
    return 'Your race is $weeks weeks away, so you join the plan at week $week.';
  }

  @override
  String rpBigStep(int minutes) {
    return 'Your first long run would be about $minutes min, a big step from your longest run lately. A shorter goal or a later race is safer.';
  }

  @override
  String rpTooShort(int weeks, String date) {
    String _temp0 = intl.Intl.pluralLogic(weeks, locale: localeName, other: '$weeks weeks', one: 'One week');
    return '$_temp0 is too short to get ready safely. A full plan fits a race from $date, or pick a shorter goal.';
  }

  @override
  String rpPreview(int runs, int first, int peak) {
    return 'First week: $runs runs, the longest $first min. At the peak, the long run is $peak min.';
  }

  @override
  String get rpPreview5k =>
      'You start with 1 minute of running and 90 seconds of walking, 8 times. In week 9 you run 30 minutes in one go, which is close to 5 km for many people.';

  @override
  String get rpStart => 'Start this plan';

  @override
  String get rpStartAnyway => 'Start anyway';

  @override
  String get rpCalm =>
      'New to exercise, pregnant, or living with a heart condition? Check with your doctor before you start.';

  @override
  String rpWeekOf(int week, int weeks) {
    return 'Week $week of $weeks';
  }

  @override
  String rpNotStarted(String date) {
    return 'Starts $date';
  }

  @override
  String get rpFinished => 'You finished the plan';

  @override
  String get rpFinishedBody => 'Take a few easy days, then choose what comes next.';

  @override
  String rpToday(String run) {
    return 'Today: $run';
  }

  @override
  String rpNext(String day, String run) {
    return 'Next: $day, $run';
  }

  @override
  String get rpNoneToday => 'No run today';

  @override
  String get rpRanToday => 'You ran today';

  @override
  String get rpThisWeek => 'This week';

  @override
  String rpDoneOf(int done, int runs) {
    return '$done of $runs runs';
  }

  @override
  String rpMinutesOf(int done, int planned) {
    return '$done of $planned min';
  }

  @override
  String get rpAllWeeks => 'Week by week';

  @override
  String get rpPlanned => 'Planned';

  @override
  String get rpOpen => 'Open';

  @override
  String get rpDone => 'Done';

  @override
  String rpStepDone(int week) {
    return 'Week $week done';
  }

  @override
  String get rpStepDoneBody =>
      'Three runs. If they felt fine, move on. If not, one more week like this is a good choice too.';

  @override
  String rpStepNext(int week) {
    return 'Go to week $week';
  }

  @override
  String get rpStepRepeat => 'Repeat this week';

  @override
  String get rpStepLast => 'You can run 30 minutes without stopping';

  @override
  String get rpStepLastBody =>
      'That is a real milestone. Keep running three times a week and add a few minutes until you reach 5 km, or start the 10 km plan.';

  @override
  String rpSwitchTitle(int week) {
    return 'Go to week $week?';
  }

  @override
  String get rpSwitchBody => 'The runs of the week you are in start counting again.';

  @override
  String get rpSwitch => 'Go';

  @override
  String get rpChangeDays => 'Change days';

  @override
  String get rpChange => 'Choose another plan';

  @override
  String get rpEnd => 'End this plan';

  @override
  String get rpEndBody => 'Your runs stay. Only the planned ones go away.';

  @override
  String get rpSick => 'Mark a sick day in the calendar and the plan makes room for it.';

  @override
  String get rpKindEasy => 'Easy run';

  @override
  String get rpKindLong => 'Long run';

  @override
  String get rpKindFast => 'Faster run';

  @override
  String get rpKindSteady => 'Steady run';

  @override
  String get rpKindRecovery => 'Slow recovery run';

  @override
  String get rpKindRace => 'Race day';

  @override
  String get rpKindWalkRun => 'Run and walk';

  @override
  String get rpKindRun => 'Run';

  @override
  String get rpEasyHint => 'Slow enough to chat the whole way.';

  @override
  String rpFastSteps(int reps, String push, String easy) {
    return '$reps x $push fast, $easy easy between';
  }

  @override
  String rpSteadySteps(int reps, String push) {
    return '$reps x $push brisk but under control';
  }

  @override
  String rpWalkSteps(int reps, String push, String easy) {
    return '$reps x $push running, $easy walking between';
  }

  @override
  String rpRunSteps(String time) {
    return '$time running, with a walk before and after';
  }

  @override
  String rpRunMinutes(String run, int minutes) {
    return '$run, $minutes min';
  }

  @override
  String get rpTodayPlan => 'Today\'s planned run';

  @override
  String rpRunRep(int rep, int reps) {
    return 'Run $rep of $reps';
  }

  @override
  String get rpRun => 'Run';

  @override
  String get rpWalk => 'Walk';

  @override
  String get rpRunDone => 'That was today\'s run';

  @override
  String get rpRunDoneSpoken => 'That was today\'s run. Well done.';

  @override
  String rpSpokenStep(String step, String size) {
    return '$step. $size.';
  }

  @override
  String rpCap(String longest, String cap) {
    return 'Your longest run lately is $longest. Today, stay under $cap.';
  }

  @override
  String rpCapPassed(String cap) {
    return 'You are past $cap. That is a good place to stop today.';
  }

  @override
  String get rpJumped => 'Your last run was longer than usual. Take it easy.';

  @override
  String get grTitle => 'Goal race';

  @override
  String get grAdd => 'Add a goal race';

  @override
  String get grAddHint => 'A date to look forward to';

  @override
  String get grName => 'Name, for example City 10K';

  @override
  String get grDistance => 'Distance';

  @override
  String get grOther => 'Other';

  @override
  String get grDate => 'Date';

  @override
  String get grGoal => 'Goal time';

  @override
  String get grGoalNone => 'Optional';

  @override
  String get grGoalHint => 'Hours and minutes, like 1:55. For under an hour, 0:52.';

  @override
  String grGoalLine(String time) {
    return 'Goal $time';
  }

  @override
  String grIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'In $days days', one: 'Tomorrow');
    return '$_temp0';
  }

  @override
  String get grToday => 'You have done the work. Enjoy it.';

  @override
  String grTodayTitle(String race) {
    return '$race is today';
  }

  @override
  String get grHide => 'Hide this card';

  @override
  String get grDelete => 'Delete this race';

  @override
  String grResult(String time, String distance) {
    return '$time for $distance';
  }

  @override
  String get grPast => 'Past races';

  @override
  String get grNoResult => 'No run saved that day';

  @override
  String grWas(String race) {
    return 'Goal race: $race';
  }

  @override
  String get rfHard => 'How hard was it?';

  @override
  String get rfHardHint => 'It makes your training load more accurate.';

  @override
  String get rfLaps => 'Interval results';

  @override
  String get rfLapsAverage => 'Average';

  @override
  String get rfLapsAverageWalk => 'Average run';

  @override
  String get beTitle => 'Fastest times';

  @override
  String get beHint => 'The fastest stretch inside any run, with stops counted.';

  @override
  String beAbout(String time) {
    return 'about $time';
  }

  @override
  String get beAboutNote => 'Times marked about come from older or imported runs with fewer points.';

  @override
  String get beCheck => 'To check';

  @override
  String beCheckBody(String time, String distance) {
    return '$time for $distance is much faster than before. GPS can jump. Is it right?';
  }

  @override
  String get beKeep => 'Looks right';

  @override
  String get beLeave => 'Leave it out';

  @override
  String beLeftOut(String distance) {
    return '$distance is left out of your fastest times.';
  }

  @override
  String get beBack => 'Count it again';

  @override
  String get tpTitle => 'Your training paces';

  @override
  String tpFrom(String distance, String time, String date) {
    return 'From $distance in $time on $date. These are estimates.';
  }

  @override
  String get tpEasy => 'Easy';

  @override
  String get tpEasyHint => 'Most of your running';

  @override
  String get tpThreshold => 'Comfortably hard';

  @override
  String get tpThresholdHint => 'Blocks of 8 to 10 min';

  @override
  String get tpInterval => 'Fast repeats';

  @override
  String get tpIntervalHint => '3 to 5 min at a time';

  @override
  String get tpRaces => 'Likely race times';

  @override
  String get tpRacesHint => 'An estimate, if you train for the distance.';

  @override
  String tpRange(String low, String high) {
    return '$low to $high';
  }

  @override
  String get shTitle => 'Shoes';

  @override
  String get shHint => 'See how far each pair has gone';

  @override
  String get shAdd => 'Add a pair';

  @override
  String get shName => 'Name, for example blue trainers';

  @override
  String get shFor => 'Use for';

  @override
  String get shMain => 'Pick this pair by itself';

  @override
  String get shRemind => 'Tell me at a distance';

  @override
  String get shRetire => 'Retire this pair';

  @override
  String get shRetireHint => 'Its runs and distance stay';

  @override
  String get shUnretire => 'Use this pair again';

  @override
  String get shRetired => 'Retired';

  @override
  String get shDelete => 'Delete this pair';

  @override
  String shWorn(String name, String distance) {
    return '$name has done $distance. You asked to be told.';
  }

  @override
  String get shNone => 'No shoes';

  @override
  String get shWhich => 'Which shoes?';

  @override
  String shWorks(String name, String distance) {
    return '$name, $distance';
  }

  @override
  String get runPhoto => 'Photo';

  @override
  String get runPhotoTake => 'Take a photo';

  @override
  String runPhotoCount(int n) {
    return 'Take a photo. $n taken so far';
  }

  @override
  String get runPhotoFailed => 'The photo was not saved. Your run is still recording.';

  @override
  String runDiscardPhotos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You took $n photos on this run. What should happen to them?',
      one: 'You took 1 photo on this run. What should happen to it?',
    );
    return '$_temp0';
  }

  @override
  String get runKeepPhotos => 'Discard run, keep photos';

  @override
  String get runDeletePhotos => 'Discard run and delete photos';

  @override
  String get photosAll => 'All';

  @override
  String get photosRuns => 'Runs';

  @override
  String stickerSessionPhoto(int n) {
    return 'Use photo $n as background';
  }

  @override
  String runKmSpoken(int km, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      km,
      locale: localeName,
      other: '$km kilometres',
      one: '1 kilometre',
    );
    return '$_temp0. Last one in $time.';
  }

  @override
  String get wellTitle => 'Sleep & mood';

  @override
  String get wellMoodAsk => 'How do you feel today?';

  @override
  String get wellMore => 'Bedtime reminder and sleep goal';

  @override
  String wellLastNight(String hours) {
    return 'Last night, $hours';
  }

  @override
  String get wellSleepAsk => 'How did you sleep?';

  @override
  String get wellSleepSoon => 'Takes ten seconds.';

  @override
  String get wellSayHow => 'Tap to say how it was.';

  @override
  String get wellNoMood => 'no mood noted';

  @override
  String get wellWeek => 'The last seven days';

  @override
  String get wellMood1 => 'Awful';

  @override
  String get wellMood2 => 'Low';

  @override
  String get wellMood3 => 'Okay';

  @override
  String get wellMood4 => 'Good';

  @override
  String get wellMood5 => 'Great';

  @override
  String get wellSleep => 'Sleep';

  @override
  String get napAdd => 'Add a nap';

  @override
  String get napOwn => 'Own time';

  @override
  String get napOnly => 'Only a nap? Add it here';

  @override
  String get napWord => 'Nap';

  @override
  String get napSecond => 'Second sleep';

  @override
  String napShort(String time) {
    return 'Nap $time';
  }

  @override
  String get napTitle => 'Nap or second sleep';

  @override
  String get napEdit => 'Edit nap';

  @override
  String get napEditSecond => 'Edit second sleep';

  @override
  String get napHint => 'Under 3 hours is a nap. Longer counts as a second sleep.';

  @override
  String get napTwice => 'Slept twice? Pick Own time and set both clocks.';

  @override
  String napAdded(String time) {
    return 'Nap of $time added';
  }

  @override
  String sleepAdded(String time) {
    return 'Sleep of $time added';
  }

  @override
  String get napSaved => 'Saved';

  @override
  String get napRemoved => 'Nap removed';

  @override
  String get napSecondRemoved => 'Second sleep removed';

  @override
  String get napPhone => 'From your phone';

  @override
  String napSum(String night, String naps) {
    return 'Sleep $night + nap $naps';
  }

  @override
  String napSumMore(String night, String naps) {
    return 'Sleep $night + $naps more';
  }

  @override
  String napNoNight(String naps) {
    return '$naps of nap. Your night is not logged yet.';
  }

  @override
  String napToday(String hours) {
    return 'You slept $hours';
  }

  @override
  String get napClashTitle => 'These times overlap';

  @override
  String napClashBody(String times) {
    return 'You already logged $times. The same time is never counted twice.';
  }

  @override
  String napClashJoin(String times) {
    return 'One sleep, $times';
  }

  @override
  String get napClashChange => 'Change the times';

  @override
  String napJoined(String times) {
    return 'One sleep now, $times';
  }

  @override
  String get napTooLong => 'Together that is more than 24 hours. Please check the times.';

  @override
  String get wellMood => 'Mood';

  @override
  String get goalsFromToday => 'From today. Earlier days keep their goal.';

  @override
  String get insTitle => 'What we noticed';

  @override
  String insAll(int n) {
    return 'See all $n';
  }

  @override
  String get insDismiss => 'Hide for 2 weeks';

  @override
  String get insHidden => 'Hidden for 2 weeks';

  @override
  String get insEmpty => 'Nothing to point out right now.';

  @override
  String insBestTitle(String name) {
    return 'New best: $name';
  }

  @override
  String insBestBody(String now, String before) {
    return '$now estimated max, up from $before.';
  }

  @override
  String get insBestNext => 'Nice work. Keep the same plan next week.';

  @override
  String get insTrainTitle => 'You eat less on training days';

  @override
  String insTrainBody(String on, String off) {
    return '$on on training days, $off on other days.';
  }

  @override
  String get insTrainNext => 'Try adding a snack before or after you train.';

  @override
  String get insProteinTitle => 'Protein is below your goal';

  @override
  String insProteinBody(int got, int goal, int gap) {
    return 'About $got g a day, goal $goal g. Gap $gap g.';
  }

  @override
  String get insFoodAnything => 'Try adding two eggs or a bowl of curd.';

  @override
  String get insFoodVegetarian => 'Try adding a bowl of curd or 100 g of paneer.';

  @override
  String get insFoodEggs => 'Try adding two boiled eggs.';

  @override
  String get insFoodVegan => 'Try adding a bowl of dal or 100 g of tofu.';

  @override
  String get insFoodJain => 'Try adding a bowl of curd or moong dal.';

  @override
  String insStallTitle(String name) {
    return '$name has been steady';
  }

  @override
  String insStallBody(int n, String best) {
    return 'No new best in $n sessions. Best single lift, by estimate: $best.';
  }

  @override
  String get insStallNext => 'Take 10% off the weight and build back up.';

  @override
  String get insVolumeTitle => 'Fewer sets lately';

  @override
  String insVolumeBody(String list) {
    return 'Sets per week: $list.';
  }

  @override
  String get insVolumeNext => 'Pick one short workout this week.';

  @override
  String get insWeekendTitle => 'Weekends look different';

  @override
  String insWeekendBody(String end, String week) {
    return '$end on weekend days, $week on weekdays.';
  }

  @override
  String get insWeekendNext => 'Plan one weekend meal ahead if you like.';

  @override
  String get insLogTitle => 'A few days are missing';

  @override
  String insLogBody(int n) {
    return 'You logged food on $n of the last 14 days.';
  }

  @override
  String get insLogNext => 'One quick entry today is enough.';

  @override
  String remMinutes(int m) {
    return '${m}m';
  }

  @override
  String get waterRemRow => 'Remind me to drink';

  @override
  String get waterRemWhy => 'About 2 hours after your last glass, 8 am to 10 pm.';

  @override
  String get waterRemQuiet => 'Quiet while you are fasting.';

  @override
  String get waterRemTitle => 'Time for some water';

  @override
  String waterRemAmount(String a, String b) {
    return '$a of $b ml.';
  }

  @override
  String waterRemAmountOz(String a, String b) {
    return '$a of $b fl oz.';
  }

  @override
  String waterRemBody(String amount, String ago) {
    return '$amount Last glass $ago ago';
  }

  @override
  String get waterRemLater => 'In 1 hour';

  @override
  String get waterRemChannel => 'Water reminder';

  @override
  String get waterRemChannelWhy => 'A quiet nudge to drink water';

  @override
  String get waterUndoLast => 'Undo last glass';

  @override
  String get bedRemRow => 'Bedtime reminder';

  @override
  String bedRemWhy(String time) {
    return 'Suggested $time, from your usual wake time and sleep goal.';
  }

  @override
  String get bedRemAt => 'Remind me at';

  @override
  String get bedRemSuggested => 'Use suggested';

  @override
  String get bedRemTitle => 'Time to wind down';

  @override
  String bedRemBody(String time) {
    return 'Sleep now to wake around $time';
  }

  @override
  String get bedRemLater => 'In 15 min';

  @override
  String get bedRemChannel => 'Bedtime reminder';

  @override
  String get bedRemChannelWhy => 'A nudge when it is time for bed';

  @override
  String get glanceAverage => 'Average';

  @override
  String get glanceMissed => 'Sleep missed this week';

  @override
  String get glanceBedtime => 'Usual bedtime';

  @override
  String get glanceRegular => 'How regular';

  @override
  String get glanceVery => 'Very regular';

  @override
  String get glanceFairly => 'Fairly regular';

  @override
  String get glanceVaries => 'Varies';

  @override
  String get glanceHow => 'How this is worked out';

  @override
  String get glanceHowBody =>
      'Average and missed sleep use the last 7 days that have sleep. Naps count in both, but a nap alone is not a night. Missed is what was under your goal, added up. Usual bedtime is the average time you went to bed for your longest sleep, so nights around midnight count correctly. How regular looks at the night furthest from it: within 30 minutes is very regular, within 75 is fairly regular. Bedtime and regularity need 3 nights.';

  @override
  String get sleepTagWoke => 'Woke up often';

  @override
  String get sleepTagNightmares => 'Nightmares';

  @override
  String get sleepTagSnoring => 'Snoring';

  @override
  String get sleepTagScreen => 'Late screen';

  @override
  String get sleepTagMeal => 'Late meal';

  @override
  String get sleepTagAlcohol => 'Alcohol';

  @override
  String get sleepTagAdd => 'Add your own';

  @override
  String get shopTitle => 'Shopping list';

  @override
  String get shopFromPlan => 'From your plan';

  @override
  String get shopMine => 'My list';

  @override
  String get shopPlanEmpty => 'Set a meal plan for a day of the week and its food shows here.';

  @override
  String get shopMineEmpty => 'Add one item, or paste many lines.';

  @override
  String get shopAddHint => 'Add item';

  @override
  String get shopAdd => 'Add';

  @override
  String get shopClear => 'Clear ticked';

  @override
  String get shopCleared => 'Ticked items cleared';

  @override
  String get shopShare => 'Share list';

  @override
  String get shopOther => 'Other';

  @override
  String shopTimes(String n) {
    return 'x$n';
  }

  @override
  String wrongUnit(String value) {
    return 'Did you mean $value?';
  }

  @override
  String wrongUnitYes(String value) {
    return 'Yes, $value';
  }

  @override
  String wrongUnitNo(String value) {
    return 'No, $value';
  }

  @override
  String wrongJump(String now, String last) {
    return '$now is far from your last weigh-in of $last.';
  }

  @override
  String get wrongJumpTitle => 'Check this weight';

  @override
  String get wrongFix => 'Fix it';

  @override
  String get wrongKeep => 'It is right';

  @override
  String get memoTitle => 'Photo, note and time';

  @override
  String get memoCamera => 'Camera';

  @override
  String get memoGallery => 'Gallery';

  @override
  String get memoNoteHint => 'Note about this meal';

  @override
  String get memoTime => 'Time';

  @override
  String get memoNoTime => 'Not set';

  @override
  String get memoRemovePhoto => 'Remove photo';

  @override
  String get memoDelete => 'Remove all';

  @override
  String get memoLogged => 'Logged';

  @override
  String get memoRemoved => 'Removed';

  @override
  String get memoPhotoLabel => 'Meal photo';

  @override
  String get wellLogSleep => 'Log last night';

  @override
  String get wellEditSleep => 'Edit sleep';

  @override
  String get wellBed => 'Fell asleep';

  @override
  String get wellWake => 'Woke up';

  @override
  String get wellQuality => 'How well did you sleep?';

  @override
  String get finishHeadlineFirst => 'Your first workout is done';

  @override
  String get sameAsLast => 'Same as last time';

  @override
  String get sportPickFirst => 'Choose a sport first.';

  @override
  String get lengthHours => 'Hours';

  @override
  String get lengthMinutes => 'Minutes';

  @override
  String get lengthSeconds => 'Seconds';

  @override
  String get toolNeedsFacts => 'Fill in what is not set to see your result.';

  @override
  String get noWeeklyGoal => 'No weekly goal yet';

  @override
  String get setGoalShort => 'Set goal';

  @override
  String get notSetYet => 'Not set';

  @override
  String get weightCheckTitle => 'Please check that number';

  @override
  String weightRange(String low, String high) {
    return 'Body weight must be between $low and $high.';
  }

  @override
  String rpDoneOn(String day) {
    return 'Done on $day';
  }

  @override
  String get rcStation => 'Station';

  @override
  String get rcMixName => 'Run and stations';

  @override
  String get rcFitnessRace => 'Fitness race';

  @override
  String rcHoursRange(String low, String high) {
    return '$low to $high h';
  }

  @override
  String get rcOpenQuestion => 'One question above is still open';

  @override
  String get rcBaseFirst => 'This one needs a base first. Pick the smaller goal above.';

  @override
  String rcLeftMetres(String n) {
    return '$n m to go';
  }

  @override
  String rcAboutKm(String distance) {
    return 'about $distance at your usual pace';
  }

  @override
  String rcDayMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get rcShow => 'Show';

  @override
  String get rcHide => 'Hide';

  @override
  String rcFirstWeekSoon(String date) {
    return 'Starts $date';
  }

  @override
  String get rcDaysTitle => 'Your days';

  @override
  String get rcRunAnyway => 'Go for a run anyway';

  @override
  String get rcLater => 'This day is still to come. You can look at it, move it or make it easier.';

  @override
  String get rcLift => 'legs';

  @override
  String get rcNo => 'No';

  @override
  String get rcTitle => 'Races';

  @override
  String get rcTileHint => 'Programmes from a first 5 km to a triathlon';

  @override
  String get rcAsk => 'What are you training for?';

  @override
  String get rcLead => 'Each one gets a programme that leaves room for your lifting.';

  @override
  String get rcNew => 'New to this? Start with 5 km. It begins with one minute of running.';

  @override
  String get rcRunning => 'Running';

  @override
  String get rcMore => 'More than running';

  @override
  String get rcMyRaces => 'My races';

  @override
  String get rcNotLinked =>
      'StrideLift is not connected with HYROX or IRONMAN. The names only say which race a programme prepares for.';

  @override
  String rcRowFirst(int weeks) {
    return '$weeks weeks, from zero';
  }

  @override
  String rcRowFrom(int weeks, String distance) {
    return '$weeks weeks, from $distance';
  }

  @override
  String rcRowRange(int low, int high, String what) {
    return '$low to $high weeks, $what';
  }

  @override
  String get rcStations => 'For Hyrox races';

  @override
  String get rcSprint => 'Triathlon, sprint';

  @override
  String get rcOlympic => 'Triathlon, olympic';

  @override
  String get rcHalfTri => 'Triathlon, half';

  @override
  String get rcFullTri => 'Triathlon, full';

  @override
  String get rcStationsShort => '8 x 1 km and 8 stations';

  @override
  String rcTriShort(String swim, String ride, String run) {
    return '$swim, $ride and $run km';
  }

  @override
  String get rcWhatFirst5k =>
      'Walk and run in turns, until you run 30 minutes in one go. That is close to 5 km for many people.';

  @override
  String get rcWhatFaster5k =>
      'For people who can run 5 km and want to be faster. One or two faster runs a week, the rest slow.';

  @override
  String get rcWhatTenK => '10 km in one go. Mostly slow runs, with one or two faster ones a week.';

  @override
  String get rcWhatHalf => '21.1 km. The long run grows slowly, with easier weeks in between.';

  @override
  String get rcWhatMarathon => '42.2 km. It takes a lot of time and patience. Most of the running is slow.';

  @override
  String get rcWhatStations =>
      'A fitness race in a hall: 1 km of running, then a station, eight times. The programme mixes running, strength and practice at the stations.';

  @override
  String get rcWhatSprint => 'Swim 750 m, ride 20 km, run 5 km. A good first triathlon.';

  @override
  String get rcWhatOlympic => 'Swim 1.5 km, ride 40 km, run 10 km, one after the other.';

  @override
  String get rcWhatHalfTri => 'Swim 1.9 km, ride 90 km, run 21.1 km. For races like Ironman 70.3.';

  @override
  String get rcWhatFullTri =>
      'Swim 3.8 km, ride 180 km, run 42.2 km. For Ironman races. Training takes much of your free time for half a year.';

  @override
  String rcWeeksN(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(weeks, locale: localeName, other: '$weeks weeks', one: '1 week');
    return '$_temp0';
  }

  @override
  String get rcLongestByWeek => 'Longest run by week';

  @override
  String get rcHoursByWeek => 'Hours by week';

  @override
  String rcBarsSaid(String title, String first, String top, int week) {
    return '$title. It starts with $first, the most is $top in week $week.';
  }

  @override
  String rcInWeek(String amount, int week) {
    return '$amount in week $week';
  }

  @override
  String rcHours(String hours) {
    return '$hours h';
  }

  @override
  String rcMin(int minutes) {
    return '$minutes min';
  }

  @override
  String get rcAsks => 'What it asks for';

  @override
  String rcBaseRun(String distance) {
    return 'A run of $distance';
  }

  @override
  String rcBaseTri(String swim, String ride, String run) {
    return 'Swim $swim, ride $ride, run $run';
  }

  @override
  String get rcBaseSprint => 'Swim 100 m without holding on, ride 30 minutes, run 3 km';

  @override
  String get rcBaseSeen => 'You did that in the last 3 months';

  @override
  String rcBaseSeenMonth(String distance) {
    return 'Your longest lately: $distance';
  }

  @override
  String get rcBaseSaid => 'You said yes';

  @override
  String get rcBaseAsk => 'Have you done this in the last 3 months? Different days are fine.';

  @override
  String rcBaseNoTri(String goal) {
    return 'Then start with something shorter. $goal is a good next step, and it builds what you need here.';
  }

  @override
  String get rcBaseNoSprint =>
      'Then first take a few swimming lessons, and run and ride easily for some weeks. The first 5 km programme is a good start.';

  @override
  String get rcBaseNoStations =>
      'Then first build up to running without stopping. The first 5 km programme is a good start, and this one is waiting for you.';

  @override
  String get rcNeedShoes => 'Running shoes';

  @override
  String get rcNeedShoesMore => 'Nothing else. Outside or on a treadmill.';

  @override
  String get rcNeedTri => 'A bike, a helmet and a pool';

  @override
  String get rcNeedTriMore => 'Later a try in open water, never alone and only where swimming is allowed.';

  @override
  String get rcNeedGym => 'A gym';

  @override
  String get rcNeedGymMore =>
      'Best with a sled, a ski machine and a rower. For what is missing you get another exercise.';

  @override
  String rcNeedTime(String low, String high) {
    return '$low to $high hours a week';
  }

  @override
  String rcNeedTimeMore(String usual) {
    return 'About $usual hours in a usual week, less at first.';
  }

  @override
  String rcNeedTimeOne(String hours) {
    return '$hours hours a week';
  }

  @override
  String rcNeedTimeFlat(String usual) {
    return 'About $usual hours in a usual week.';
  }

  @override
  String get rcNeedLegs => 'Leg day away from the long day';

  @override
  String get rcNeedLegsMore => 'The app suggests a day, you decide.';

  @override
  String get rcTime => 'Time you have';

  @override
  String get rcTimeLow => 'Less';

  @override
  String get rcTimeNormal => 'Normal';

  @override
  String get rcWho => 'This race for me';

  @override
  String get rcFirstTime => 'First time';

  @override
  String get rcAgain => 'Done before';

  @override
  String get rcAlone => 'Alone';

  @override
  String get rcPair => 'As a pair';

  @override
  String get rcClass => 'Weights';

  @override
  String get rcClassWomen => 'Women';

  @override
  String get rcClassMen => 'Men';

  @override
  String get rcClassMixed => 'Mixed pair';

  @override
  String get rcClassWomenPro => 'Women, pro';

  @override
  String get rcClassMenPro => 'Men, pro';

  @override
  String rcClassHint(String push, String pull, String carry, String bag, String ball) {
    return 'In the race: sled $push and $pull kg, 2 x $carry kg to carry, bag $bag kg, ball $ball kg. Training starts lighter.';
  }

  @override
  String get rcGym => 'What your gym does not have';

  @override
  String get rcGymHint => 'Tap what is missing. You get another exercise for it.';

  @override
  String get rcGymSled => 'Sled';

  @override
  String get rcGymSki => 'Ski machine';

  @override
  String get rcGymRow => 'Rower';

  @override
  String get rcGymBag => 'Sandbag';

  @override
  String get rcGymBall => 'Wall ball';

  @override
  String get rcWeeks => 'Weeks';

  @override
  String get rcDaysWeek => 'Days a week';

  @override
  String get rcWhichDay => 'What on which day';

  @override
  String rcTrades(String session) {
    return 'Trades places with: $session';
  }

  @override
  String get rcFree => 'Free';

  @override
  String rcClose(String a, String b) {
    return '$a and $b are two hard days in a row. An easier day between them helps your legs.';
  }

  @override
  String rcLegs(String legs, String big) {
    return 'Your leg day on $legs comes right before $big, a long or hard day. Tired legs make it harder than it needs to be.';
  }

  @override
  String rcLegsMove(String day) {
    return 'Move leg day to $day';
  }

  @override
  String rcLegsMoved(String day) {
    return 'Leg day is on $day now';
  }

  @override
  String get rcLegsOpen => 'Open My week';

  @override
  String get rcDoctorTitle => 'First a word with your doctor';

  @override
  String get rcDoctorAge => 'From 40 on, a check is wise before a programme like this.';

  @override
  String get rcDoctorHeart =>
      'You told My plan about a heart condition. Ask your doctor before you train hard.';

  @override
  String get rcDoctorPressure =>
      'You told My plan about high blood pressure or regular medicines. Ask your doctor before you train hard.';

  @override
  String get rcDoctorPregnant =>
      'Because of an answer you gave: this is not the time to start hard training. Your doctor can tell you what is good for you now.';

  @override
  String get rcDoctorPause =>
      'You had a long break. Ask your doctor first if you were ill, and start gently.';

  @override
  String get rcDoctorOk => 'I asked, and my doctor says yes';

  @override
  String get rcUnder =>
      'This programme is for people from 18 years. Until then, 5 km and 10 km are great goals.';

  @override
  String get rcAdultAsk => 'This programme is for people from 18 years. Are you 18 or older?';

  @override
  String get rcNoPromise =>
      'It is a careful plan, not a promise to finish or to reach a time. No coach has checked it.';

  @override
  String rcStartsLate(int weeks, int week) {
    return 'Your race is $weeks weeks away, so you join at week $week.';
  }

  @override
  String rcStartsOn(String date) {
    return 'There is plenty of time. The programme starts on $date.';
  }

  @override
  String rcStartsMonday(String date) {
    return 'Your first day is in the week from $date.';
  }

  @override
  String rcTooShort(int weeks, String date) {
    String _temp0 = intl.Intl.pluralLogic(weeks, locale: localeName, other: '$weeks weeks', one: 'One week');
    return '$_temp0 is too short to get ready safely. A race from $date, or a shorter one, is wiser.';
  }

  @override
  String get rcStart => 'Start this programme';

  @override
  String get rcSwapTitle => 'Change your programme?';

  @override
  String rcSwapBody(String now) {
    return 'You are following: $now. It ends when you start this one. Everything you logged stays.';
  }

  @override
  String get rcSwapGo => 'Change';

  @override
  String rcDaysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: 'days to go', one: 'day to go');
    return '$_temp0';
  }

  @override
  String rcOfWeeks(int weeks) {
    return 'of $weeks';
  }

  @override
  String rcWeek(int week) {
    return 'Week $week';
  }

  @override
  String rcWeeksDone(int a, int b) {
    return 'Weeks $a to $b';
  }

  @override
  String rcDone(int done, int all) {
    return '$done of $all done';
  }

  @override
  String rcEasier(int week) {
    return 'Week $week, easier';
  }

  @override
  String rcTop(int week) {
    return 'Week $week, the top';
  }

  @override
  String rcLongest(int minutes) {
    return 'longest $minutes min';
  }

  @override
  String rcAbout(String hours) {
    return 'about $hours h';
  }

  @override
  String get rcRaceDay => 'Race day';

  @override
  String get rcToday => 'Today';

  @override
  String get rcNone => 'Nothing planned today';

  @override
  String get rcAllDone => 'Done for today';

  @override
  String get rcOpenDay => 'Open the day';

  @override
  String get rcMenu => 'More';

  @override
  String get rcEnd => 'End this programme';

  @override
  String get rcEndBody => 'What you logged stays. Only the planned days go away.';

  @override
  String get rcOther => 'Choose another programme';

  @override
  String get rcMissed => 'A missed day just stays open. No need to catch up.';

  @override
  String get rcSwim => 'Swim';

  @override
  String get rcRide => 'Ride';

  @override
  String get rcRun => 'Run';

  @override
  String get rcStrength => 'Strength';

  @override
  String get rcStationsWord => 'Stations';

  @override
  String get rcBrick => 'Ride, then run';

  @override
  String get rcSwimStrength => 'Swim and strength';

  @override
  String get rcSwimRun => 'Swim and easy run';

  @override
  String get rcRunStrength => 'Easy run and strength';

  @override
  String get rcRunSkill => 'Easy run and station practice';

  @override
  String get rcMix => 'Run, then station';

  @override
  String get rcRehearsal => 'Rehearsal, all stations';

  @override
  String get rcRest => 'Rest, or an easy walk';

  @override
  String get rcEasySwim => 'Easy swim';

  @override
  String get rcEasyRide => 'Easy ride';

  @override
  String rcNameMin(String name, int minutes) {
    return '$name, $minutes min';
  }

  @override
  String get rcFeelEasy => 'Easy: you can still talk in full sentences.';

  @override
  String get rcFeelSteady => 'Steady: only short sentences.';

  @override
  String get rcFeelHard => 'Hard: a few words, then you need air.';

  @override
  String get rcSwimSkill =>
      'Easy lengths with breaks. Work on one thing: a long body, breathing out in the water, or a calm pull.';

  @override
  String get rcSwimLong => 'One longer swim, as calm as you can. Rest at the wall whenever you need it.';

  @override
  String get rcRidePlain => 'Easy gears, quick and light legs.';

  @override
  String get rcRideBlocks =>
      '10 easy minutes, then 3 blocks at a steady effort with a few easy minutes between them, then easy home.';

  @override
  String get rcRideLong => 'Calm all the way. Drink early, before you are thirsty.';

  @override
  String get rcRunAfter =>
      'Change your shoes and start right after the ride. Heavy legs are normal and get better after some minutes.';

  @override
  String get rcStrengthText =>
      'The app puts exercises for the whole body together. Stop every set while 2 or 3 more reps would still go.';

  @override
  String get rcStrengthOwn => 'Your own lifting day counts too.';

  @override
  String rcMixText(int rounds, String meters) {
    return '$rounds rounds, each $meters of running and then a station.';
  }

  @override
  String get rcSkillText => 'No clock. Try the movement with a light weight until it feels tidy.';

  @override
  String get rcDress => 'A rehearsal: use the shoes, clothes and food you plan for the race.';

  @override
  String get rcFuel =>
      'On long days take water and something small to eat, and find out what your stomach likes.';

  @override
  String get rcHeat => 'When it is hot, go early or late, drink more and slow down.';

  @override
  String get rcWater => 'Open water: never alone, only where swimming is allowed, with a bright cap.';

  @override
  String get rcStartRide => 'Start the ride';

  @override
  String get rcStartRun => 'Start the run';

  @override
  String get rcStartStrength => 'Start strength';

  @override
  String get rcStartStations => 'Start the session';

  @override
  String get rcLogSwim => 'Log the swim';

  @override
  String get rcLogRide => 'Log the ride';

  @override
  String get rcLogRun => 'Log the run';

  @override
  String get rcMove => 'Move to another day';

  @override
  String get rcMoveTitle => 'Which day suits you?';

  @override
  String rcMovedTo(String day) {
    return 'Moved to $day';
  }

  @override
  String get rcMakeEasier => 'Make this day easier';

  @override
  String get rcMakeRest => 'Leave it out';

  @override
  String get rcEaseUndo => 'Back to the plan';

  @override
  String get rcEased => 'Made easier';

  @override
  String get rcLeftOut => 'You left today\'s session out. That is fine.';

  @override
  String get rcOver => 'The programme is over';

  @override
  String rcOverBody(int done, int all) {
    return 'You did $done of $all sessions, and each one counts. Choose what comes next when you feel like it.';
  }

  @override
  String get rcOverNone =>
      'This time it did not fit into your weeks. That happens. Start again or choose something shorter when it suits you.';

  @override
  String get rcRaceCalm => 'Start slower than you want to, and enjoy the day.';

  @override
  String get rcDaysKept => 'Sessions you have done stay where they are.';

  @override
  String rcLegsRace(String legs) {
    return 'Your race is close. Keep legs very light on $legs, or leave them out.';
  }

  @override
  String rcSafeStart(int first, int top) {
    return 'There is not enough time to build up all the way. You would start with a longest run of $first min, close to what you run now, and get to about $top min. The race will be much longer than your training, so take walking breaks.';
  }

  @override
  String rcSafeStay(int minutes) {
    return 'There is not enough time to build up. Your longest run would stay at about $minutes min, close to what you run now. The race will be much longer than your training, so take walking breaks.';
  }

  @override
  String get rcYoung =>
      'Race organisers set a minimum age, so look at the page of your race first. Under 18 the weights here are lighter than in the race. Train with a coach or an adult you trust.';

  @override
  String get rcEaseSick => 'You feel ill';

  @override
  String get rcEaseSickBody => 'Rest comes first. The programme waits.';

  @override
  String get rcEasePain => 'You noted pain';

  @override
  String get rcEasePainBody =>
      'Do not train into pain. Rest, and let a doctor or physiotherapist look at it if it stays.';

  @override
  String get rcEaseTired => 'Take it easier today?';

  @override
  String rcEaseTiredBody(String session) {
    return 'Sleep, mood or your muscles say so. How about: $session?';
  }

  @override
  String get rcEaseTake => 'Take the easier one';

  @override
  String get rcEaseRest => 'Rest today';

  @override
  String get rcEaseKeep => 'Keep the plan';

  @override
  String get rcFinished => 'You finished the programme';

  @override
  String get rcFinishedBody => 'Take one or two easy weeks. Then choose what comes next.';

  @override
  String get rcWhere => 'Where do you run?';

  @override
  String get rcOutside => 'Outside';

  @override
  String get rcOutsideHint => 'GPS ends each run by itself';

  @override
  String get rcInside => 'Inside';

  @override
  String get rcInsideHint => 'Treadmill or hall. You tap when the distance is done';

  @override
  String rcStationOf(int n, int all) {
    return 'Station $n of $all';
  }

  @override
  String rcRunOf(int n, int all) {
    return 'Run $n of $all';
  }

  @override
  String get rcTotal => 'Total';

  @override
  String rcRunDone(String next) {
    return 'Run done, $next';
  }

  @override
  String rcStationDoneRun(String distance) {
    return 'Station done, run $distance';
  }

  @override
  String rcPartDoneNext(String next) {
    return 'Done, next: $next';
  }

  @override
  String get rcLastDone => 'Done, finish';

  @override
  String get rcThenStation => 'then a station';

  @override
  String rcNotHere(String station) {
    return 'No $station here?';
  }

  @override
  String get rcNotHereTitle => 'Another exercise';

  @override
  String get rcNotHereBody => 'Pick what works for you. The clock keeps running.';

  @override
  String get rcAsPlanned => 'As planned';

  @override
  String get rcUndo => 'Undo';

  @override
  String get rcSkip => 'Skip this part';

  @override
  String get rcWeight => 'Change the weight';

  @override
  String get rcFinishNow => 'Finish now';

  @override
  String get rcFinishNowBody => 'What you did so far is saved.';

  @override
  String get rcThrow => 'Throw away';

  @override
  String get rcThrowTitle => 'Throw this session away?';

  @override
  String get rcThrowBody => 'Nothing of it is saved.';

  @override
  String get rcNow => 'now';

  @override
  String get rcAllRounds => 'All rounds';

  @override
  String get rcFewRounds => 'Only this round and the next';

  @override
  String rcSaidRun(String distance) {
    return 'Now run $distance.';
  }

  @override
  String rcSaidStation(String station, String amount) {
    return 'Now $station, $amount.';
  }

  @override
  String get rcSaidEnd => 'That was the last part. Well done.';

  @override
  String get rcPartsTitle => 'Part by part';

  @override
  String get rcFastest => 'fastest';

  @override
  String rcAmountMetres(String n) {
    return '$n m';
  }

  @override
  String rcAmountTimes(int n) {
    return '$n times';
  }

  @override
  String get rcSki => 'Ski machine';

  @override
  String get rcSledPush => 'Sled push';

  @override
  String get rcSledPull => 'Sled pull';

  @override
  String get rcBurpee => 'Burpee jumps';

  @override
  String get rcRower => 'Rower';

  @override
  String get rcCarry => 'Farmers carry';

  @override
  String get rcLunge => 'Bag lunges';

  @override
  String get rcWallBall => 'Wall balls';

  @override
  String get rcTryRace => 'Try the whole race';

  @override
  String get rcTryRaceHint => '8 x 1 km and all 8 stations, on a day you choose';

  @override
  String get rcHelpQ => 'How do I train for a 5 km, a marathon, a Hyrox race or a triathlon?';

  @override
  String rcHelpA(String races) {
    return 'Open “$races” on Home, on the run page or in My week. Pick a race and say how much time you have and on which days. You get a programme week by week, can move days, make a day easier, and keep lifting next to it.';
  }

  @override
  String get rcFaster5k => 'A faster 5 km';

  @override
  String get sleepRatedBad => 'Bad';

  @override
  String get coachBadNight => 'Rough night';

  @override
  String coachSleptFor(String time) {
    return '$time of sleep';
  }

  @override
  String coachSleptBroken(String time) {
    return '$time of sleep, not a calm night';
  }

  @override
  String factBadNight(String rating) {
    return 'You rated last night\'s sleep $rating.';
  }

  @override
  String get wellNote => 'Note';

  @override
  String get wellNoteHint => 'Anything worth remembering';

  @override
  String get wellSave => 'Save';

  @override
  String get wellDelete => 'Delete';

  @override
  String get wellGoal => 'Sleep goal';

  @override
  String get callTeleManas => 'In India: call Tele-MANAS 14416, free, day and night';

  @override
  String get callQuitline => 'In India: tobacco quitline 1800 11 2356, free';

  @override
  String get callDeaddiction => 'In India: de-addiction helpline 14446, free';

  @override
  String get callHint => 'Opens your phone app. You decide if you call.';

  @override
  String callFailed(String number) {
    return 'The number is $number';
  }

  @override
  String get moodRemove => 'Remove this mood';

  @override
  String get moodRemoved => 'Mood removed';

  @override
  String get sleepRemoved => 'Night removed';

  @override
  String get lifeKnowTitle => 'Good to know';

  @override
  String get lifeKnowAlcohol => 'Alcohol is one of the common causes of trouble sleeping. Source: NHS';

  @override
  String get lifeKnowCigarettes =>
      'Counselling and medicine can more than double the chance of stopping smoking. Source: WHO';

  @override
  String get lifeKnowWeed =>
      'Weed slows reactions and affects the skills you need to drive safely. Source: WHO';

  @override
  String get lifeTitle => 'Lifestyle';

  @override
  String get lifeIntro => 'Switch on only what you want to note. You can log a day with one tap.';

  @override
  String get lifePrivate =>
      'Saved with your other data on this phone and in your backups. Never put in reports, shared pictures, posts, reminders or AI texts.';

  @override
  String get lifeAgeTitle => 'Add your age first';

  @override
  String get lifeAgeBody => 'This page is for people aged 18 or over.';

  @override
  String get lifeAgeAdd => 'Add my age';

  @override
  String get lifeAlcohol => 'Alcohol';

  @override
  String get lifeCigarettes => 'Cigarettes';

  @override
  String get lifeWeed => 'Weed';

  @override
  String get lifeMasturbation => 'Masturbation';

  @override
  String get lifeYes => 'Yes';

  @override
  String get lifeNo => 'No';

  @override
  String get lifeRemove => 'Remove answer';

  @override
  String get lifeHowManyDrinks => 'Drinks, if you want';

  @override
  String get lifeHowMany => 'How many, if you want';

  @override
  String get lifeHowOften => 'Times, if you want';

  @override
  String get lifeAddDrink => 'Tap to add. 1 drink here is about 10 g of pure alcohol.';

  @override
  String get lifeSmallPeg => 'Small peg, 30 ml';

  @override
  String get lifeLargePeg => 'Large peg, 60 ml';

  @override
  String get lifeBeerCan => 'Beer, 330 ml';

  @override
  String get lifeBeerBottle => 'Beer, 650 ml';

  @override
  String get lifeWine => 'Wine, 150 ml';

  @override
  String get lifeFromSleep => 'Taken from your sleep note.';

  @override
  String lifeWeekLine(String parts) {
    return 'This week: $parts';
  }

  @override
  String lifeAtLeast(String what) {
    return 'at least $what';
  }

  @override
  String lifeDrinks(num count, String text) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$text drinks', one: '1 drink');
    return '$_temp0';
  }

  @override
  String lifeCigs(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cigarettes',
      one: '1 cigarette',
    );
    return '$_temp0';
  }

  @override
  String lifeTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count times', one: '1 time');
    return '$_temp0';
  }

  @override
  String lifeFreeDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days without',
      one: '1 day without',
    );
    return '$_temp0';
  }

  @override
  String lifeOpenDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days not answered',
      one: '1 day not answered',
    );
    return '$_temp0';
  }

  @override
  String lifeLast14(int yes, int no, int open) {
    return 'Last 14 days: $yes yes, $no no, $open not answered';
  }

  @override
  String get lifeLegendYes => 'Yes';

  @override
  String get lifeLegendNo => 'No';

  @override
  String get lifeLegendOpen => 'Not answered';

  @override
  String get lifeLegendMore => 'More';

  @override
  String get lifeLegendMost => 'A lot';

  @override
  String lifeMostInDay(String what) {
    return 'Most in one day: $what';
  }

  @override
  String get lifeAfterMasturbation => 'After days with masturbation';

  @override
  String get lifeKnowMasturbation =>
      'In 9 studies with 133 people, sex or masturbation in the day before made no difference to strength or fitness. Source: Zavorsky and Brooks, 2022';

  @override
  String get lifeCounts => 'Count in my ready score';

  @override
  String get lifeCountsHint =>
      'Alcohol, cigarettes and weed lower it for a day, and the app holds back your weights. Masturbation only counts if your own notes show worse sleep or mood.';

  @override
  String get lifeAimSet => 'Set my own aim';

  @override
  String lifeAimTitle(String what) {
    return 'My aim: $what';
  }

  @override
  String get lifeAimHint => 'Only if you want one. You can change it any time.';

  @override
  String get lifeAimNone => 'No aim';

  @override
  String get lifeAimMost => 'At most, each week';

  @override
  String get lifeAimFree => 'Days without, each week';

  @override
  String lifeAimMostOf(String what) {
    return 'at most $what a week';
  }

  @override
  String lifeAimFreeOf(String what) {
    return '$what a week';
  }

  @override
  String get lifeAimDoctor =>
      'If you drink a lot every day, or shake, sweat or feel sick without alcohol, do not stop suddenly. See a doctor first.';

  @override
  String get lifeSaysTitle => 'What your notes say';

  @override
  String get lifeSaysWait =>
      'Your own comparison shows up here after 8 days with a yes and 8 days with a no, when you also log sleep or mood.';

  @override
  String get lifeSaysFoot => 'Only your own notes. Something else can be the reason.';

  @override
  String get lifeAfterAlcohol => 'After evenings with alcohol';

  @override
  String get lifeAfterCigarettes => 'After days with cigarettes';

  @override
  String get lifeAfterWeed => 'After days with weed';

  @override
  String lifeSleptLess(String after, String time) {
    return '$after you slept $time less.';
  }

  @override
  String lifeSleptMore(String after, String time) {
    return '$after you slept $time more.';
  }

  @override
  String lifeSleptSame(String after) {
    return '$after you slept about the same.';
  }

  @override
  String lifeSleptUnclear(String after) {
    return '$after your sleep went up and down too much to say.';
  }

  @override
  String lifeMoodLower(String after) {
    return '$after your mood was lower the next day.';
  }

  @override
  String lifeMoodHigher(String after) {
    return '$after your mood was better the next day.';
  }

  @override
  String lifeMoodSame(String after) {
    return '$after your mood was about the same the next day.';
  }

  @override
  String lifeMoodUnclear(String after) {
    return '$after your mood went up and down too much to say.';
  }

  @override
  String lifeNumbers(String on, int onDays, String off, int offDays) {
    return '$on after $onDays days with a yes, $off after $offDays days with a no.';
  }

  @override
  String lifeMinutes(int m) {
    return '$m minutes';
  }

  @override
  String get lifeHelpLink => 'Talk to someone about this';

  @override
  String get lifeHelpTitle => 'You do not have to do this alone';

  @override
  String get lifeHelpBody =>
      'If you want to cut down or stop, a doctor can help you. Someone you trust can help too.';

  @override
  String get lifeChoose => 'What I note';

  @override
  String get lifeChooseHint => 'Switching one off keeps its notes.';

  @override
  String get lifeOnHome => 'Show on Home';

  @override
  String get lifeOnHomeHint => 'Home only says Lifestyle, nothing else.';

  @override
  String get lifeDelete => 'Delete all lifestyle notes';

  @override
  String get lifeDeleteTitle => 'Delete all lifestyle notes?';

  @override
  String get lifeDeleteBody =>
      'Every answer, amount and aim goes, and the page switches off. Backups you made before still have them.';

  @override
  String get lifeDeleted => 'Lifestyle notes deleted';

  @override
  String get lifeHomeDone => 'Lifestyle, today answered';

  @override
  String get helpLifeQ => 'Where can I note alcohol or smoking?';

  @override
  String helpLifeA(String page, String more) {
    return 'Open $page under $more on Home and switch on what you want. It is off until then. On Home you only see the word $page, never what you noted.';
  }

  @override
  String get wellNoSleep => 'No sleep logged yet';

  @override
  String get wellAverage => '7-day average';

  @override
  String get wellLast14 => 'Last 14 days';

  @override
  String get wellRecent => 'Recent';

  @override
  String wellHours(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String get wellSleepBad => 'Wake-up time must be after you fell asleep';

  @override
  String get moodTagEnergised => 'Energised';

  @override
  String get moodTagCalm => 'Calm';

  @override
  String get moodTagFocused => 'Focused';

  @override
  String get moodTagStressed => 'Stressed';

  @override
  String get moodTagTired => 'Tired';

  @override
  String get moodTagSore => 'Sore';

  @override
  String get moodTagAnxious => 'Anxious';

  @override
  String get moodTagUnwell => 'Unwell';

  @override
  String get moodAsk1 => 'What is weighing on you?';

  @override
  String get moodAsk2 => 'What pulled you down today?';

  @override
  String get moodAsk3 => 'What was in your day?';

  @override
  String get moodAsk4 => 'What went well today?';

  @override
  String get moodAsk5 => 'What made it great?';

  @override
  String get sleepAsk0 => 'Anything about the night?';

  @override
  String get sleepAsk1 => 'What kept you awake?';

  @override
  String get sleepAsk2 => 'What got in the way?';

  @override
  String get sleepAsk3 => 'What was your night like?';

  @override
  String get sleepAsk4 => 'What went well?';

  @override
  String get sleepAsk5 => 'What helped you sleep so well?';

  @override
  String get dayAskPick => 'Pick any that fit, or none.';

  @override
  String get moodTagSad => 'Sad';

  @override
  String get moodTagLonely => 'Lonely';

  @override
  String get moodTagArgument => 'Argument';

  @override
  String get moodTagPain => 'Pain';

  @override
  String get moodTagMoney => 'Money worries';

  @override
  String get moodTagBadSleep => 'Slept badly';

  @override
  String get moodTagWork => 'Work or studies';

  @override
  String get moodTagGotDone => 'Got things done';

  @override
  String get moodTagCompany => 'Good company';

  @override
  String get moodTagBusy => 'Busy day';

  @override
  String get moodTagBored => 'Bored';

  @override
  String get moodTagWorkout => 'Good workout';

  @override
  String get moodTagRested => 'Slept well';

  @override
  String get moodTagOutside => 'Time outside';

  @override
  String get moodTagProud => 'Proud';

  @override
  String get moodTagRelaxed => 'Relaxed';

  @override
  String get moodTagFun => 'Had fun';

  @override
  String get moodTagThankful => 'Thankful';

  @override
  String get moodTagGoodNews => 'Good news';

  @override
  String get moodTagAngry => 'Angry';

  @override
  String get sleepTagSlow => 'Took long to fall asleep';

  @override
  String get sleepTagStress => 'Stress';

  @override
  String get sleepTagHot => 'Too hot';

  @override
  String get sleepTagNoise => 'Noise';

  @override
  String get sleepTagToilet => 'Toilet';

  @override
  String get sleepTagMosquito => 'Mosquitoes';

  @override
  String get sleepTagLateCoffee => 'Late tea or coffee';

  @override
  String get sleepTagThrough => 'Slept through';

  @override
  String get sleepTagRested => 'Woke up rested';

  @override
  String get sleepTagQuiet => 'Quiet room';

  @override
  String get sleepTagFast => 'Fell asleep fast';

  @override
  String get sleepTagCool => 'Cool room';

  @override
  String get sleepTagUsual => 'Usual bedtime';

  @override
  String get sleepTagCalm => 'Calm mind';

  @override
  String get sleepTagEarly => 'Went to bed early';

  @override
  String get sleepTagActive => 'Active day';

  @override
  String get sleepTagUnwell => 'Pain or unwell';

  @override
  String get sleepTagChild => 'Child was awake';

  @override
  String get dayAskMore => 'More';

  @override
  String get dayAskLess => 'Show less';

  @override
  String get dayAskOwn => 'Your own word';

  @override
  String dayAskDropped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count answers did not fit the new face.',
      one: '1 answer did not fit the new face.',
    );
    return '$_temp0';
  }

  @override
  String get moodKindLine => 'Some days are heavy. Talking to someone you trust can help.';

  @override
  String get moodHeavyTitle => 'It has been hard for a while';

  @override
  String get moodHeavyBody =>
      'You do not have to carry this alone. Please talk to someone you trust, or to a doctor.';

  @override
  String get moodHeavyClose => 'Close this message';

  @override
  String get wellRecentMoods => 'Recent moods';

  @override
  String get coachTitle => 'Coach';

  @override
  String get coachRest => 'Take a recovery day';

  @override
  String get coachRestBody =>
      'A walk, some stretching and an early night will help more than another hard session.';

  @override
  String get coachLight => 'Train, but keep it light';

  @override
  String get coachLightBody => 'Drop a set or two and stop well before failure.';

  @override
  String get coachReady => 'You\'re good to go';

  @override
  String coachReadyBody(String focus) {
    return 'Best pick today: $focus.';
  }

  @override
  String get coachShortSleep => 'Short sleep';

  @override
  String get coachGoodSleep => 'Slept well';

  @override
  String get coachLowMood => 'Low mood';

  @override
  String get coachTiredMuscles => 'Muscles still recovering';

  @override
  String get coachFreshMuscles => 'Muscles recovered';

  @override
  String coachLongStreak(int days) {
    return '$days training days in a row';
  }

  @override
  String get coachBigLegs => 'Legs worked hard recently';

  @override
  String get coachRunBuild => 'Room for a run this week';

  @override
  String get coachRunLimit => 'Running more than usual';

  @override
  String get driveTitle => 'Google Drive backup';

  @override
  String get driveHint =>
      'Keeps a copy in your own Google Drive, in a private folder that only this app can open.';

  @override
  String get driveConnect => 'Connect Google Drive';

  @override
  String get driveConnected => 'Google Drive connected';

  @override
  String get driveDaily => 'Back up every day';

  @override
  String get driveDailyHint =>
      'Runs when you leave the app and something changed. The last 7 copies from this phone are kept.';

  @override
  String get driveNow => 'Back up now';

  @override
  String get driveNever => 'No backup yet';

  @override
  String driveLast(String when) {
    return 'Last backup $when';
  }

  @override
  String get driveSaved => 'Backed up to Google Drive';

  @override
  String get driveNothing => 'Nothing to back up yet';

  @override
  String get driveCopies => 'Saved copies';

  @override
  String get driveThisPhone => 'This phone';

  @override
  String get driveOtherPhone => 'Another install';

  @override
  String get driveRestore => 'Restore';

  @override
  String get driveRestoreTitle => 'Restore this backup?';

  @override
  String driveRestoreBody(String when) {
    return 'Everything in the app is replaced with the copy from $when.';
  }

  @override
  String get driveRestored => 'Backup restored';

  @override
  String get driveDisconnect => 'Disconnect';

  @override
  String get driveDisconnectHint => 'Stops backing up. Saved copies stay in your Drive.';

  @override
  String get driveSignedOut => 'Google Drive is not connected. Try connecting again.';

  @override
  String get driveOffline => 'Couldn\'t reach Google Drive. Check your internet connection.';

  @override
  String get driveFull => 'Your Google Drive is full. Free some space and try again.';

  @override
  String get driveBlocked =>
      'Google refused access. Drive backup may not be set up for this version of the app.';

  @override
  String get driveFailed => 'The backup didn\'t finish. Try again.';

  @override
  String get onbRestoreDrive => 'Restore from Google Drive';

  @override
  String get basedOn => 'Based on';

  @override
  String get basedOnLine => 'GymMane by InlitX';

  @override
  String get licenceTitle => 'Licence';

  @override
  String get licenceLine => 'GNU GPL 3.0, no warranty';

  @override
  String get supportNote =>
      'StrideLift is free, with no ads and nothing locked. Bug reports and ideas are welcome on GitHub.';

  @override
  String get appIconBib => 'Bib yellow';

  @override
  String get coachHardWeek => 'Hard week so far';

  @override
  String get rdShortTrain => 'A good day to train';

  @override
  String get rdShortRun => 'A good day to run';

  @override
  String get rdShortSame => 'Train as last time';

  @override
  String get rdShortNew => 'Train, but take it easy';

  @override
  String rdShortEasyOn(String muscles) {
    return 'Go easy on $muscles';
  }

  @override
  String get rdShortCareful => 'Only what does not hurt';

  @override
  String get rdShortBack => 'A good day to come back';

  @override
  String get rdShortLightWeek => 'Your light week';

  @override
  String get rdShortLighter => 'Go lighter today';

  @override
  String get rdShortSwap => 'Other muscles today';

  @override
  String get rdShortRunShort => 'A short, easy run';

  @override
  String get rdShortRunEasy => 'Run slowly today';

  @override
  String get rdShortFree => 'A free day';

  @override
  String get rdShortWalk => 'A walk is enough';

  @override
  String get rdShortSick => 'Rest today';

  @override
  String get evGoodLabel => 'One good thing from today';

  @override
  String evGoodRecord(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You set $n new records today.',
      one: 'You set a new record today.',
    );
    return '$_temp0';
  }

  @override
  String evGoodBack(int n) {
    return 'You came back after $n days.';
  }

  @override
  String evGoodWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '$n day');
    return 'Your goal of $_temp0 this week is done.';
  }

  @override
  String evGoodRun(String distance) {
    return 'You ran $distance today.';
  }

  @override
  String evGoodSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You did $n sets today.',
      one: 'You did $n set today.',
    );
    return '$_temp0';
  }

  @override
  String evGoodMinutes(int n) {
    return 'You moved for $n minutes today.';
  }

  @override
  String evGoodSteps(String n) {
    return 'You walked $n steps today.';
  }

  @override
  String get evGoodProtein => 'You reached your protein goal today.';

  @override
  String get evGoodWater => 'You drank enough water today.';

  @override
  String evGoodSlept(String time) {
    return 'You slept well last night, $time.';
  }

  @override
  String evGoodMeals(int n) {
    return 'You kept track of $n meals today.';
  }

  @override
  String get evGoodFree => 'You took your free day. Rest is part of the plan.';

  @override
  String get evGoodMinute => 'You took a minute for yourself.';

  @override
  String get evMood => 'How was your day?';

  @override
  String evWaterOf(String ml, String goal) {
    return '$ml of $goal';
  }

  @override
  String evWaterAdd(String amount) {
    return 'Add $amount';
  }

  @override
  String evMeal(String meal) {
    return 'Nothing logged yet: $meal';
  }

  @override
  String get evMealAdd => 'Add it';

  @override
  String get evWorkout => 'How hard was your workout?';

  @override
  String get evTomorrow => 'Tomorrow';

  @override
  String get evNoPlan => 'Nothing planned';

  @override
  String get evFreeDay => 'Free day';

  @override
  String get evKeep => 'Keep it';

  @override
  String get evRestDay => 'Rest tomorrow';

  @override
  String get evRest => 'Make it a free day';

  @override
  String evMoveTo(String day) {
    return 'Move to $day';
  }

  @override
  String get evPlan => 'Plan a workout';

  @override
  String get evIsFree => 'Tomorrow is a free day now';

  @override
  String get evClose => 'Good night';

  @override
  String get evSkipLine => 'Everything here is optional.';

  @override
  String get evRemind => 'Remind me in the evening';

  @override
  String get patTitle => 'What works for you';

  @override
  String patSleepLift(String gap, String hours, String n) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'After $hours of sleep or more you lift $n% more',
      'less': 'After $hours of sleep or more you lift $n% less',
      'same': 'You lift about the same after short and long nights',
      'other': 'Sleep and lifting: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patSleepRun(String gap, String hours, String n) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'After $hours of sleep or more you run $n% faster',
      'less': 'After $hours of sleep or more you run $n% slower',
      'same': 'You run about the same after short and long nights',
      'other': 'Sleep and running pace: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patTrainMood(String gap) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'After training your mood is better than on other days',
      'less': 'After training your mood is lower than on other days',
      'same': 'Your mood is about the same with and without training',
      'other': 'Training and mood: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patTimeLift(String gap, String n) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'After 2 pm you lift $n% more than earlier',
      'less': 'Before 2 pm you lift $n% more than later',
      'same': 'Early or late, you lift about the same',
      'other': 'Time of day and lifting: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patRestLift(String gap, String n) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'After a day without lifting you lift $n% more',
      'less': 'After a day without lifting you lift $n% less',
      'same': 'You lift about the same with and without a rest day before',
      'other': 'Rest days and lifting: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patProteinLift(String gap, String n) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'The day after enough protein you lift $n% more',
      'less': 'The day after enough protein you lift $n% less',
      'same': 'You lift about the same with more or less protein the day before',
      'other': 'Protein and lifting: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patWaterMood(String gap) {
    String _temp0 = intl.Intl.selectLogic(gap, {
      'more': 'On days with enough water your mood is better',
      'less': 'On days with enough water your mood is lower',
      'same': 'Your mood is about the same with more or less water',
      'other': 'Water and mood: too much up and down to say',
    });
    return '$_temp0';
  }

  @override
  String patDays(int a, int b) {
    return '$a days compared with $b days';
  }

  @override
  String patOnNight(String hours) {
    return '$hours of sleep or more';
  }

  @override
  String patOffNight(String hours) {
    return 'Less than $hours';
  }

  @override
  String get patOnTrain => 'After training';

  @override
  String get patOffTrain => 'No training that day';

  @override
  String get patOnLate => 'After 2 pm';

  @override
  String get patOffLate => 'Before 2 pm';

  @override
  String get patOnRest => 'A day without lifting before';

  @override
  String get patOffRest => 'Lifted the day before';

  @override
  String get patOnProtein => 'Protein goal reached the day before';

  @override
  String get patOffProtein => 'Protein goal not reached';

  @override
  String get patOnWater => 'Water goal reached';

  @override
  String get patOffWater => 'Water goal not reached';

  @override
  String patDayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '$n day');
    return '$_temp0';
  }

  @override
  String patMoodAvg(String n) {
    return 'mood $n of 5';
  }

  @override
  String patLiftAvg(String sign, String n) {
    String _temp0 = intl.Intl.selectLogic(sign, {
      'up': '$n% above your usual',
      'down': '$n% below your usual',
      'other': 'like your usual',
    });
    return '$_temp0';
  }

  @override
  String get patOther => 'Something else can be the reason. This is not proof and not a health tip.';

  @override
  String get patHow =>
      'The app looks at the last 180 days. It asks only a few fixed questions, needs 8 days on each side, and speaks of a difference only when it is large, steady and hard to explain by chance. Days without an entry are left out.';

  @override
  String patSoon(int n, String what) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more days', one: '$n more day');
    return '$_temp0 and the app can compare: $what';
  }

  @override
  String get patAskSleepLift => 'sleep and lifting';

  @override
  String get patAskSleepRun => 'sleep and running pace';

  @override
  String get patAskTrainMood => 'training and mood';

  @override
  String get patAskTimeLift => 'time of day and lifting';

  @override
  String get patAskRestLift => 'rest days and lifting';

  @override
  String get patAskProteinLift => 'protein and lifting';

  @override
  String get patAskWaterMood => 'water and mood';

  @override
  String factHardRow(int n) {
    return 'You trained hard $n days in a row.';
  }

  @override
  String get factHardWeek => 'The last days were much more training than your usual.';

  @override
  String get rdTitle => 'Ready score';

  @override
  String rdOf(int n) {
    return 'Ready score $n of 100';
  }

  @override
  String rdAboutOf(int n) {
    return 'Ready score about $n of 100';
  }

  @override
  String get rdAbout => 'about';

  @override
  String get rdNoNumber => 'No number yet';

  @override
  String get rdEased => 'One set less for each exercise and a bit lighter';

  @override
  String get rdNoteWalk => 'A walk would be enough today';

  @override
  String get rdNoteSick => 'Rest would be best today';

  @override
  String get rdNoteBody => 'You can still train. Go easy, and stop when you like.';

  @override
  String rdTrain(String work) {
    return 'Good day for the planned workout: $work';
  }

  @override
  String rdTrainOpen(String work) {
    return 'Good day to train: $work';
  }

  @override
  String get rdTrainRun => 'Good day for the planned run';

  @override
  String rdSame(String work) {
    return 'Train as planned, with the weights of last time: $work';
  }

  @override
  String rdSameOpen(String work) {
    return 'Train, but with the weights of last time: $work';
  }

  @override
  String rdSameSport(String work) {
    return 'Take it easy today: $work';
  }

  @override
  String rdNew(String work) {
    return 'Train, but take it easy: $work';
  }

  @override
  String rdEasyOn(String muscles) {
    return 'Train as planned, but go easy on $muscles';
  }

  @override
  String get rdCareful => 'Train only what does not hurt';

  @override
  String rdComeBack(String work) {
    return 'Good day to come back. Start a bit lighter: $work';
  }

  @override
  String rdLightWeek(String work) {
    return 'Your light week. Today: $work';
  }

  @override
  String get rdLighter => 'Go lighter: one set less for each exercise';

  @override
  String get rdLighterSport => 'Go easy today, or half as long';

  @override
  String rdSwap(String muscles) {
    return 'Better train something else today, not $muscles';
  }

  @override
  String get rdRunShort => 'Keep today\'s run short and easy';

  @override
  String get rdRunEasy => 'Run slowly today, or half as long';

  @override
  String get rdFree => 'A free day. A walk is a nice extra';

  @override
  String get rdWalk => 'A walk is enough today';

  @override
  String get rdSick => 'Rest today. The plan can wait';

  @override
  String get rdGoStart => 'Start';

  @override
  String get rdGoLighter => 'Start lighter';

  @override
  String get rdGoSwap => 'Pick other muscles';

  @override
  String get rdGoRun => 'Start a run';

  @override
  String get rdGoWalk => 'Start a walk';

  @override
  String rdGoMove(String day) {
    return 'Move the plan to $day';
  }

  @override
  String get rdGoFeel => 'How do you feel?';

  @override
  String get rdWhySick => 'You said you are sick';

  @override
  String get rdWhyAnswer => 'No extra weight, because of an answer you gave';

  @override
  String rdWhyPain(String name) {
    return 'You wrote about pain: $name';
  }

  @override
  String get rdWhyPainOnly => 'You wrote about pain';

  @override
  String rdWhySore(String muscles) {
    return 'Still recovering: $muscles';
  }

  @override
  String rdWhySaid(String muscles) {
    return 'You said still sore: $muscles';
  }

  @override
  String rdWhySlept(String time) {
    return '$time of sleep';
  }

  @override
  String rdWhyGoodSleep(String time) {
    return 'Slept well, $time';
  }

  @override
  String rdWhyBroken(String time) {
    return '$time of sleep, not a calm night';
  }

  @override
  String rdWhyShort(String time, String usual) {
    return '$time of sleep, your usual is $usual';
  }

  @override
  String rdWhyShortOnly(String time) {
    return 'Only $time of sleep';
  }

  @override
  String rdWhyShortNights(String time) {
    return 'Short nights lately, about $time';
  }

  @override
  String get rdWhyRough => 'A rough night';

  @override
  String get rdWhyLow => 'You feel low';

  @override
  String get rdWhyLowBefore => 'You felt low yesterday';

  @override
  String get rdWhyTired => 'You feel tired or sore';

  @override
  String get rdWhyGoodMood => 'Good mood';

  @override
  String get rdWhyOkayMood => 'Mood is okay';

  @override
  String get rdWhyRested => 'Muscles are rested';

  @override
  String get rdWhyNearly => 'Muscles are mostly rested';

  @override
  String rdWhyRow(int n) {
    return '$n hard days in a row';
  }

  @override
  String get rdWhyWeek => 'Much more training than usual';

  @override
  String get rdWhyCalm => 'Training as usual lately';

  @override
  String get rdWhyFull => 'A full week of training';

  @override
  String get rdWhyRunOver => 'More running than usual';

  @override
  String get rdWhyRunJump => 'Your last run or the next one is a big step up';

  @override
  String rdWhyBack(int n) {
    return '$n days without a workout';
  }

  @override
  String get rdWhySickLately => 'You were sick in the last days';

  @override
  String get rdWhyInjury => 'You marked an injury';

  @override
  String get rdLogSleep => 'Log your sleep';

  @override
  String get rdLogMood => 'Log your mood';

  @override
  String get rdNeedOne => 'Log last night\'s sleep or your mood to see your number.';

  @override
  String get rdNeedMood => 'Add your mood to see your number.';

  @override
  String get rdNeedSleep => 'Add last night\'s sleep to see your number.';

  @override
  String get rdNeedWork => 'Your number comes with your first workout.';

  @override
  String get rdHow => 'How it is made up';

  @override
  String get rdPartSleep => 'Sleep last night';

  @override
  String get rdPartMood => 'Mood today';

  @override
  String get rdPartMuscles => 'Muscles';

  @override
  String get rdPartLoad => 'Training of the last days';

  @override
  String rdPartShare(int n) {
    return 'counts $n%';
  }

  @override
  String get rdPartOpen => 'not logged';

  @override
  String get rdWhyHabits => 'Lifestyle notes';

  @override
  String get rdHabits => 'From your Lifestyle notes';

  @override
  String get factHabits => 'Your Lifestyle notes say your body has more to recover from.';

  @override
  String get rdMissing =>
      'What is not logged does not lower the number. It only makes it less sure, so it says \"about\".';

  @override
  String rdHeld(int n) {
    return 'The parts together give $n. The advice comes first, so the number stays in its range: rest up to 34, lighter up to 54, as usual up to 74, good day from 75.';
  }

  @override
  String get rdBands => 'Rest up to 34, lighter up to 54, as usual up to 74, good day from 75.';

  @override
  String get rdNoHealth => 'This is a training tip from what you logged, not a medical value.';

  @override
  String rdMoved(String day) {
    return 'Moved to $day';
  }

  @override
  String get evTitle => 'Evening minute';

  @override
  String get evRow => 'A minute for today?';

  @override
  String get evNotToday => 'Not today';

  @override
  String get evNoteTitle => 'StrideLift: a minute for today?';

  @override
  String get evRemindHint => 'One quiet reminder in the evening. Not on days you already closed.';

  @override
  String get intTitle => 'Guided intervals';

  @override
  String get intHint => 'A voice tells you when to push and when to ease off, even with the screen off.';

  @override
  String get intFree => 'Free run, no intervals';

  @override
  String get intWalkRun => 'Run and walk';

  @override
  String get intSpeed => 'Short repeats';

  @override
  String get intLong => 'Long repeats';

  @override
  String get intTempo => 'Tempo blocks';

  @override
  String intSummary(int reps, String work, String rest) {
    return '$reps x $work, $rest easy';
  }

  @override
  String get intReps => 'Repeats';

  @override
  String get intWork => 'Push';

  @override
  String get intEasy => 'Easy';

  @override
  String get intWarm => 'Warm-up';

  @override
  String get intCool => 'Cool-down';

  @override
  String intRep(int rep, int reps) {
    return 'Push $rep of $reps';
  }

  @override
  String intNext(String step) {
    return 'Next: $step';
  }

  @override
  String get intSkip => 'Skip this step';

  @override
  String get intDone => 'Intervals done';

  @override
  String get intDoneSpoken => 'Intervals done. Well done.';

  @override
  String intWorkSpoken(int rep, int reps, String size) {
    return 'Push $rep of $reps. $size.';
  }

  @override
  String intSecSpoken(int n) {
    return '$n seconds';
  }

  @override
  String intMinSpoken(int n) {
    return '$n minutes';
  }

  @override
  String intMetersSpoken(int n) {
    return '$n metres';
  }

  @override
  String intKmSpoken(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n kilometres', one: '1 kilometre');
    return '$_temp0';
  }

  @override
  String get formTitle => 'Training load';

  @override
  String get formLearning => 'Getting to know you';

  @override
  String get formLearningBody =>
      'Log about three weeks of training and this will show whether you are building up or overdoing it.';

  @override
  String get formEasy => 'Rested';

  @override
  String get formEasyBody =>
      'You have done less than usual lately. A good time for a hard session or a race.';

  @override
  String get formSteady => 'Building steadily';

  @override
  String get formSteadyBody => 'Your recent training matches what your body is used to. Keep going.';

  @override
  String get formHard => 'Pushing hard';

  @override
  String get formHardBody =>
      'You are doing clearly more than usual. Fine for a short while, then plan easier days.';

  @override
  String get formTooHard => 'Too much, too soon';

  @override
  String get formTooHardBody =>
      'This week is far above what you are used to. Take easy days before the next hard one.';

  @override
  String get formFitness => 'Fitness';

  @override
  String get formFatigue => 'Fatigue';

  @override
  String get formWeeks => 'Running by week';

  @override
  String formThisWeek(String km) {
    return '$km this week';
  }

  @override
  String get formHow =>
      'Each workout gets a load from its length and effort. An hour of lifting counts about 50, an hour of steady running about 100. Fitness is your average over about six weeks, fatigue over about one week. These are estimates, not medical advice.';

  @override
  String get formBests => 'Routes and fastest times';

  @override
  String get catIndian => 'Indian';

  @override
  String portionBowl(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count katoris',
      one: '1 katori',
    );
    return '$_temp0';
  }

  @override
  String get setPush => 'Chest and arms';

  @override
  String get setPull => 'Back and arms';

  @override
  String get setLegs => 'Legs';

  @override
  String get setUpper => 'Upper body';

  @override
  String get setLower => 'Lower body';

  @override
  String get setFull => 'Full body';

  @override
  String get setArms => 'Arms';

  @override
  String get setCore => 'Core';

  @override
  String get splitTitle => 'My week';

  @override
  String get splitHint => 'Tap a day to change it. You can always train something else on the day.';

  @override
  String get splitAuto => 'Suggest for me';

  @override
  String get splitAutoHint => 'Chosen each day from what you trained and what has recovered';

  @override
  String get splitTwo => 'Two muscles a day';

  @override
  String get splitPpl6 => 'Push, pull, legs twice';

  @override
  String get splitPpl3 => 'Push, pull, legs once';

  @override
  String get splitUl => 'Upper and lower';

  @override
  String get splitOne => 'One body part a day';

  @override
  String get splitFull => 'Full body';

  @override
  String get splitMix => 'Lifting, runs and badminton';

  @override
  String get splitCustom => 'My own mix';

  @override
  String splitMore(String names, int count) {
    return '$names +$count';
  }

  @override
  String get splitDays => 'Your week';

  @override
  String get splitDaysHint => 'Tap a day to change its muscles, cardio or sports.';

  @override
  String get splitAutoDay => 'Suggested on the day';

  @override
  String get splitRoutineNote => 'If a day has a routine, the routine is shown first.';

  @override
  String get splitRestHint => 'Nothing planned. Recovery counts too.';

  @override
  String get splitSportHint => 'No lifting planned today.';

  @override
  String splitStartSport(String sport) {
    return 'Start $sport';
  }

  @override
  String get splitReplaceTitle => 'Replace your own mix?';

  @override
  String get splitReplaceBody => 'The week you put together will be replaced by this one.';

  @override
  String get splitReplace => 'Replace';

  @override
  String get pickTitle => 'What are you training today?';

  @override
  String get pickHint => 'Choose as many as you like and mix freely.';

  @override
  String get pickQuick => 'Quick picks';

  @override
  String get pickMuscles => 'Muscles';

  @override
  String get pickSports => 'Cardio and sports';

  @override
  String get pickMoreSports => 'More sports';

  @override
  String get pickGymCardio => 'Cardio in the gym';

  @override
  String get pickGymCardioHint => 'Treadmill, bike or rower, by distance and time';

  @override
  String get pickOwnExercises => 'Pick exercises myself';

  @override
  String get pickOwnExercisesHint => 'Build today\'s workout from the full list';

  @override
  String get pickBack => 'Go back to my plan';

  @override
  String get pickUse => 'Use for today';

  @override
  String get pickRest => 'Make it a rest day';

  @override
  String get pickSaveDay => 'Save day';

  @override
  String get pickChange => 'Change';

  @override
  String get pickedToday => 'Your pick';

  @override
  String get coachReadyRest =>
      'You are recovered. Enjoy the rest day, or tap Change if you feel like training.';

  @override
  String get targetGroup => 'Targets';

  @override
  String get targetMain => 'Main muscle';

  @override
  String get targetHelpers => 'Also working';

  @override
  String areaName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'chestMiddle': 'middle chest',
      'chestUpper': 'upper chest',
      'chestLower': 'lower chest',
      'shoulderFront': 'front of the shoulder',
      'shoulderSide': 'side of the shoulder',
      'shoulderBack': 'back of the shoulder',
      'backSides': 'sides of the back',
      'backMiddle': 'middle of the back',
      'backLower': 'lower back',
      'backTop': 'upper back',
      'bicepsFront': 'front of the upper arm',
      'bicepsSide': 'side of the upper arm',
      'forearm': 'forearm',
      'tricepsLong': 'inner back of the upper arm',
      'tricepsOuter': 'outer back of the upper arm',
      'tricepsInner': 'back of the arm, near the elbow',
      'thighMid': 'middle of the front thigh',
      'thighOut': 'outer side of the front thigh',
      'thighIn': 'front thigh, above the knee',
      'thighInner': 'inner thigh',
      'backThighOut': 'outer back of the thigh',
      'backThighIn': 'inner back of the thigh',
      'glutes': 'glutes',
      'hipSide': 'side of the hip',
      'calfOut': 'outer calf',
      'calfIn': 'inner calf',
      'calfDeep': 'lower calf',
      'absFront': 'front of the belly',
      'absSide': 'sides of the belly',
      'other': 'muscle',
    });
    return '$_temp0';
  }

  @override
  String areaReal(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'chestMiddle': 'Pectoralis major, sternocostal part',
      'chestUpper': 'Pectoralis major, clavicular part',
      'chestLower': 'Pectoralis major, abdominal part',
      'shoulderFront': 'Anterior deltoid',
      'shoulderSide': 'Lateral deltoid',
      'shoulderBack': 'Posterior deltoid',
      'backSides': 'Latissimus dorsi, teres major',
      'backMiddle': 'Middle and lower trapezius, rhomboids',
      'backLower': 'Erector spinae',
      'backTop': 'Upper trapezius',
      'bicepsFront': 'Biceps brachii',
      'bicepsSide': 'Brachialis',
      'forearm': 'Brachioradialis, wrist flexors and extensors',
      'tricepsLong': 'Triceps brachii, long head',
      'tricepsOuter': 'Triceps brachii, lateral head',
      'tricepsInner': 'Triceps brachii, medial head',
      'thighMid': 'Rectus femoris',
      'thighOut': 'Vastus lateralis',
      'thighIn': 'Vastus medialis',
      'thighInner': 'Hip adductors',
      'backThighOut': 'Biceps femoris',
      'backThighIn': 'Semitendinosus, semimembranosus',
      'glutes': 'Gluteus maximus',
      'hipSide': 'Gluteus medius',
      'calfOut': 'Gastrocnemius, lateral head',
      'calfIn': 'Gastrocnemius, medial head',
      'calfDeep': 'Soleus',
      'absFront': 'Rectus abdominis',
      'absSide': 'Abdominal obliques',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get areaMost => 'Works most';

  @override
  String get areaHelps => 'Helps';

  @override
  String get areaNone => 'Little or no work';

  @override
  String areaMostLine(String name) {
    return '$name, works most here';
  }

  @override
  String areaHelpsLine(String name) {
    return '$name, helps here';
  }

  @override
  String areaNoneLine(String name) {
    return '$name, little or no work here';
  }

  @override
  String areaSetsLine(String name, String sets) {
    return '$name, $sets';
  }

  @override
  String areaSets(String sets) {
    String _temp0 = intl.Intl.selectLogic(sets, {'1': '1 set', 'other': '$sets sets'});
    return '$_temp0';
  }

  @override
  String get areaHint => 'Tap a part to see its name. Double tap to zoom.';

  @override
  String areaTitle(String muscle, int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n parts', one: '1 part');
    return '$muscle, $_temp0';
  }

  @override
  String areaUnder(String names) {
    return 'Underneath, not on the picture: $names';
  }

  @override
  String get areaBorders => 'The borders between the parts are simplified.';

  @override
  String get areaOpen => 'See the parts on the body';

  @override
  String get figureShow => 'Show';

  @override
  String get figureMan => 'Man';

  @override
  String get figureWoman => 'Woman';

  @override
  String get figureAuto => 'Automatic';

  @override
  String get figureSetting => 'Body picture';

  @override
  String get figureSettingHint => 'Automatic follows the sex in your profile. This changes only the picture.';

  @override
  String get updateTitle => 'App update';

  @override
  String get updateCheck => 'Check for updates';

  @override
  String get updateAuto => 'Check once a day';

  @override
  String get updateAutoHint => 'Asks GitHub for the newest version. Nothing about you is sent.';

  @override
  String get updateNotNow => 'Later';

  @override
  String get updateHide => 'Hide this card';

  @override
  String get updateAutoOpen => 'Check for new versions';

  @override
  String updateFound(String version) {
    return 'Version $version is ready';
  }

  @override
  String updateYouHave(String version) {
    return 'You have $version';
  }

  @override
  String get updateNew => 'What\'s new';

  @override
  String get updateChecking => 'Checking for updates';

  @override
  String get updateCurrent => 'You have the newest version';

  @override
  String get updateNow => 'Update';

  @override
  String get updateLater => 'Skip this version';

  @override
  String get updateInstall => 'Install';

  @override
  String get updateStop => 'Stop';

  @override
  String get updateRetry => 'Try again';

  @override
  String updateDownloading(int percent) {
    return 'Downloading, $percent%';
  }

  @override
  String get updateReady => 'Downloaded. Tap to install.';

  @override
  String get updateTap => 'Tap to see what\'s new and update.';

  @override
  String get updateSafe => 'Your workouts and settings stay as they are.';

  @override
  String get updateOffline => 'Couldn\'t reach GitHub. Check your internet and try again.';

  @override
  String get updateDamaged => 'The download was not complete, so it was deleted. Try again.';

  @override
  String get updateNoFile => 'The update couldn\'t be saved or opened. Check that your phone has free space.';

  @override
  String get updateBusy => 'Finish your workout or run first, then tap Install.';

  @override
  String get updateAllow =>
      'Allow StrideLift to install updates in the settings that just opened, then come back.';

  @override
  String get zoomFront => 'Front';

  @override
  String get zoomBack => 'Back';

  @override
  String get zoomHint => 'Pinch to zoom, or double tap.';

  @override
  String get zoomBody => 'Show the body drawing larger';

  @override
  String get zoomPicture => 'Show the picture larger';

  @override
  String get favouriteAdd => 'Add to favourites';

  @override
  String get favouriteRemove => 'Remove from favourites';

  @override
  String get heatTrained => 'trained';

  @override
  String get heatNothing => 'no workout';

  @override
  String get routesRecord => 'Record a run';

  @override
  String get routesStart =>
      'Record a run, walk or ride with GPS, or import one from Strava, Garmin or Komoot. It shows up here with its route, splits and fastest times.';

  @override
  String get wellEmpty => 'Log a night or a mood and your last 14 days show up here.';

  @override
  String runMileSpoken(int n, String time) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n miles', one: '1 mile');
    return '$_temp0. Last one in $time.';
  }

  @override
  String get runApproximate =>
      'StrideLift only has your approximate location, which is too rough to measure a run. Turn on precise location in the app\'s settings.';

  @override
  String trainRemove(String muscle) {
    return 'Remove $muscle';
  }

  @override
  String get trainBody => 'Body map. Tap a muscle to choose it.';

  @override
  String get waterAddLabel => 'Add water';

  @override
  String get shakeAddLabel => 'Add a protein shake';

  @override
  String get changeCover => 'Change the cover picture';

  @override
  String get addTitle => 'Add';

  @override
  String addFor(String day) {
    return 'Add for $day';
  }

  @override
  String get addOtherDay => 'Other day';

  @override
  String addStart(String name) {
    return 'Start $name';
  }

  @override
  String get addOtherWorkout => 'Do a different workout';

  @override
  String get addAlreadyDone => 'I already trained, just log it';

  @override
  String get logRunSport => 'Walk, run or sport';

  @override
  String get logMoodPast => 'How did you feel?';

  @override
  String get logMoodMore => 'Sleep and mood history';

  @override
  String get navFood => 'Food';

  @override
  String get socFriends => 'Friends';

  @override
  String get socJoinTitle => 'Train with friends';

  @override
  String get socJoinLead =>
      'Compare weeks, cheer each other on and chat. It is optional. Only friends you accept and members of groups you join can see your numbers.';

  @override
  String get socRaceTitle => 'This week with friends';

  @override
  String socPlace(String place, int n) {
    return '$place of $n';
  }

  @override
  String get socHookAlone => 'The next lane is free. Who do you train with?';

  @override
  String get socHookFresh => 'A new week. Everybody is at the start.';

  @override
  String get socHookLead => 'You are in front.';

  @override
  String socHookTie(String name) {
    return 'Side by side with $name.';
  }

  @override
  String socHookGap(String gap, String name) {
    return '$gap behind $name.';
  }

  @override
  String get socHookOnly => 'Nobody else shares this number.';

  @override
  String get socHookHidden => 'You do not share this number.';

  @override
  String get socPromoBody => 'See each other\'s week, share workouts and cheer.';

  @override
  String get socStart => 'Get started';

  @override
  String get socExample => 'Example';

  @override
  String get socLaneFree => 'Free lane';

  @override
  String get socInviteOne => 'Invite a friend';

  @override
  String socWantsYou(String name) {
    return '$name wants to be friends';
  }

  @override
  String socWantMany(int n) {
    return '$n people want to be friends';
  }

  @override
  String get socPointWeek => 'One track for your week';

  @override
  String get socPointWeekBody => 'Workouts, minutes, km and streak, from Monday to Sunday.';

  @override
  String get socPointTalk => 'Share and cheer';

  @override
  String get socPointTalkBody => 'Post a workout, a run or a photo. Friends clap, cheer and chat.';

  @override
  String get socPointGroup => 'Groups and challenges';

  @override
  String get socPointGroupBody => 'Reach 20 km each, or see who does the most.';

  @override
  String get socPointOwn => 'You decide what they see';

  @override
  String get socPointOwnBody => 'Weight, food, sleep, mood and places are never shared.';

  @override
  String get socJoinGo => 'Join';

  @override
  String get socNeedName => 'Type a name to continue.';

  @override
  String get socNeedTicks => 'Tick both boxes to continue.';

  @override
  String socCheerTap(String name) {
    return 'One tap sends it to $name.';
  }

  @override
  String socAfterLine(String workouts) {
    return '$workouts this week. Well done.';
  }

  @override
  String socNews(int n) {
    return '$n new';
  }

  @override
  String get socTabFeed => 'Feed';

  @override
  String get socTabPeople => 'Friends and groups';

  @override
  String get socPostGoNew => 'New post';

  @override
  String get socPostTitle => 'New post';

  @override
  String socPostWho(int days) {
    return 'Only your friends see it, for $days days.';
  }

  @override
  String get socPostOnlyText => 'Just words or a photo';

  @override
  String get socPostHint => 'How was it?';

  @override
  String get socPostHintNote => 'What is on your mind?';

  @override
  String get socPostGo => 'Post';

  @override
  String get socPosted => 'Shared with your friends';

  @override
  String socPostReply(String name) {
    return 'Message $name';
  }

  @override
  String socClapToo(int n) {
    return 'Clap, $n so far';
  }

  @override
  String get socPostDelete => 'Delete post';

  @override
  String get socPostDeleteBody => 'It disappears for everyone, with its photo and claps.';

  @override
  String get socPhoto => 'Photo';

  @override
  String get socPhotoAdd => 'Add a photo';

  @override
  String get socPhotoReading => 'Preparing the photo';

  @override
  String get socPhotoRemove => 'Remove photo';

  @override
  String get socPhotoRetry => 'Photo not loaded. Try again';

  @override
  String get socClap => 'Clap';

  @override
  String socClaps(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n claps', one: '1 clap');
    return '$_temp0';
  }

  @override
  String get socClapsNone => 'No claps yet';

  @override
  String get socFeedEmpty => 'Nothing here yet';

  @override
  String get socFeedEmptyBody => 'Share your last workout or a photo. It shows up for all your friends.';

  @override
  String get socFeedEnd => 'Posts stay for 30 days.';

  @override
  String socYesterday(String time) {
    return 'Yesterday, $time';
  }

  @override
  String socPostedRun(String name) {
    return '$name shared a run';
  }

  @override
  String socPostedWorkout(String name) {
    return '$name shared a workout';
  }

  @override
  String socPostedNote(String name) {
    return '$name shared something';
  }

  @override
  String get socShareWorkout => 'Share with friends';

  @override
  String get socRunner => 'Choose your runner';

  @override
  String get socBackupToo => 'Back up to this Google account too';

  @override
  String get socBackupTooHint =>
      'A private copy of everything, photos too, in your own Google Drive every day. Friends never see it. Google asks you first.';

  @override
  String get socBackupNo => 'Backup stays off. You can switch it on in Friends settings.';

  @override
  String socBackupNow(String email) {
    return 'Your backup goes to $email.';
  }

  @override
  String get socBackupRow => 'Back up to the same Google account';

  @override
  String get socBackupShort => 'A private copy every day, photos too. Friends never see it.';

  @override
  String get socBackupHide => 'Hide this';

  @override
  String socStreakOf(String days) {
    return '$days in a row';
  }

  @override
  String get socYourFriends => 'Your friends';

  @override
  String get socHidden => 'You find Friends under More, and at the top of this page.';

  @override
  String driveConnectAs(String email) {
    return 'Connect $email';
  }

  @override
  String get driveOther => 'Use another account';

  @override
  String get socSharedTitle => 'Friends can see';

  @override
  String get socSharedBody =>
      'Your name and colour, when your numbers last changed, and the numbers you leave on here. Anyone who has your code can see your name.';

  @override
  String get socNeverTitle => 'Never shared';

  @override
  String get socNeverBody =>
      'Weight, food, sleep, mood, location, routes and your email. A photo only when you post one yourself.';

  @override
  String get socWhereBody =>
      'Everything you share here is stored online with Google Firebase. Google sign-in uses your email only to find your account again. The person who runs StrideLift could read it, for example when something is reported.';

  @override
  String get socNameLabel => 'Your name for friends';

  @override
  String get socNameHint => 'First name or nickname';

  @override
  String get socColorLabel => 'Your colour';

  @override
  String socColorNumber(int n) {
    return 'Colour $n';
  }

  @override
  String get socAge => 'I am 16 or older';

  @override
  String get socAccept => 'I accept the community rules';

  @override
  String get socRules => 'Community rules';

  @override
  String get socRule1 => 'Be kind. No insults, threats or hate.';

  @override
  String get socRule2 => 'No sexual content.';

  @override
  String get socRule3 => 'No spam, ads or selling.';

  @override
  String get socRule4 => 'Keep private details private, yours and those of others.';

  @override
  String get socRule5 => 'Report what breaks the rules. Accounts can be removed.';

  @override
  String get socContinue => 'Continue with Google';

  @override
  String get socSignInAgain => 'Sign in again to see your friends.';

  @override
  String get socSignIn => 'Sign in';

  @override
  String get socGone => 'This account was deleted. Nothing of it is left online.';

  @override
  String get socLeavingBody => 'Deleting your account did not finish. Try again when you are online.';

  @override
  String get socTryAgain => 'Try again';

  @override
  String get socMetricWorkouts => 'Workouts';

  @override
  String get socMetricMinutes => 'Minutes';

  @override
  String get socMetricKm => 'Km run';

  @override
  String get socMetricStreak => 'Streak';

  @override
  String get socMetricMedals => 'Medals';

  @override
  String get socThisWeek => 'This week';

  @override
  String get socWeekHint => 'Monday to Sunday';

  @override
  String get socYou => 'You';

  @override
  String get socSomeone => 'Someone';

  @override
  String get socNotShared => 'Not shared';

  @override
  String get socEmptyTitle => 'Better together';

  @override
  String get socEmptyBody => 'Add a friend with their code, or send them yours.';

  @override
  String get socAdd => 'Add a friend';

  @override
  String get socYourCode => 'Your code';

  @override
  String get socCodeHint => 'Give this code only to people you know. They still need your yes.';

  @override
  String get socCopy => 'Copy code';

  @override
  String get socCopied => 'Code copied';

  @override
  String get socMessageReady => 'Your message is ready';

  @override
  String get socSendWhatsapp => 'Send on WhatsApp';

  @override
  String get socSendInvite => 'Send the invitation';

  @override
  String get socOtherApps => 'Other apps';

  @override
  String get socCopyMessage => 'Copy message';

  @override
  String get socMessageCopied => 'Message copied';

  @override
  String get onbSafeTitle => 'Keep your training safe';

  @override
  String get onbSafeWhy =>
      'If you lose this phone, a copy in your own Google Drive brings everything back on the next one. Only you can open it.';

  @override
  String get onbSafePoint1 => 'Private: in a hidden folder that only this app can open';

  @override
  String get onbSafePoint2 => 'Complete: workouts, runs, food, sleep and photos';

  @override
  String get onbSafePoint3 => 'Friends is separate. You join it when you like';

  @override
  String get onbSafeGo => 'Back up with Google';

  @override
  String get onbSafeOn => 'Backup is on';

  @override
  String get onbSafeOnWhy => 'StrideLift saves a private copy every day.';

  @override
  String get onbSafeFound => 'You have saved copies. Bring one back?';

  @override
  String get onbSafeSee => 'See my copies';

  @override
  String get onbSafeNo => 'Backup stays off for now. You can switch it on in Settings at any time.';

  @override
  String get socGotCode => 'Got a code from a friend?';

  @override
  String get socBackupOff => 'Not connected';

  @override
  String get socShare => 'Share';

  @override
  String socInvite(String code, String url) {
    return 'Let\'s train together on StrideLift and see who is ahead this week.\n\n1. Get the free Android app here: $url\n2. Tap Friends at the top of Home and join\n3. Tap Add a friend and type my code: $code';
  }

  @override
  String socGroupInvite(String group, String code, String url) {
    return 'Join our group $group on StrideLift. We train together and share one track.\n\n1. Get the free Android app here: $url\n2. Tap Friends at the top of Home and join\n3. Tap Join with a code and type: $code';
  }

  @override
  String get socTheirCode => 'Code from a friend';

  @override
  String get socSendRequest => 'Send request';

  @override
  String get socAsked => 'Request sent. You are friends once they accept.';

  @override
  String socNowFriends(String name) {
    return 'You and $name are friends now.';
  }

  @override
  String get socWantsIn => 'wants to be friends';

  @override
  String get socAcceptYes => 'Accept';

  @override
  String get socDecline => 'Decline';

  @override
  String get socWaiting => 'Waiting for an answer';

  @override
  String get socTakeBack => 'Take back request';

  @override
  String get socMessage => 'Message';

  @override
  String socMessagesNew(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n new messages',
      one: '1 new message',
    );
    return '$_temp0';
  }

  @override
  String get socCheer => 'Cheer';

  @override
  String get socCheers => 'Cheers';

  @override
  String socCheersNew(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n new cheers', one: '1 new cheer');
    return '$_temp0';
  }

  @override
  String get socCheersEmpty => 'No cheers yet. Send the first one.';

  @override
  String get socCheerSend => 'Send a cheer';

  @override
  String get socCheerDelete => 'Delete cheer';

  @override
  String get socAdultOnly => 'Friends is for people from 16 years. The age in your profile is lower.';

  @override
  String get socCheerSent => 'Cheer sent';

  @override
  String get socCheer1 => 'Great work this week';

  @override
  String get socCheer2 => 'You are on a roll, keep going';

  @override
  String get socCheer3 => 'Every bit counts. Well done';

  @override
  String get socCheer4 => 'Shall we train together soon?';

  @override
  String get socMore => 'More';

  @override
  String get socRemove => 'Remove friend';

  @override
  String socRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get socRemoveBody =>
      'You stop seeing each other\'s numbers, and everything you sent each other is deleted for both of you. They are not told.';

  @override
  String get socBlock => 'Block';

  @override
  String socBlockTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get socBlockBody =>
      'They cannot reach you here or send requests, and everything you sent each other is deleted for both of you. In a shared group they can still see your group numbers.';

  @override
  String get socBlockDone => 'Blocked';

  @override
  String get socUnblock => 'Unblock';

  @override
  String get socBlockedPeople => 'Blocked people';

  @override
  String get socReport => 'Report';

  @override
  String get socReportTitle => 'What is wrong?';

  @override
  String get socReportBody =>
      'Your report goes to the person who runs StrideLift, with the name or text you report.';

  @override
  String get socReportSpam => 'Spam or ads';

  @override
  String get socReportMean => 'Insults or bullying';

  @override
  String get socReportName => 'Bad name or pretending to be someone';

  @override
  String get socReportUnsafe => 'Someone may be in danger';

  @override
  String get socReportOther => 'Something else';

  @override
  String get socReportSent => 'Report sent. You can also block them.';

  @override
  String get socReportKnown => 'You already reported this, or the account is gone.';

  @override
  String get socGroups => 'Groups';

  @override
  String get socGroupNew => 'New group';

  @override
  String get socGroupJoin => 'Join with a code';

  @override
  String get socGroupName => 'Name of the group';

  @override
  String socGroupMembers(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n members', one: '1 member');
    return '$_temp0';
  }

  @override
  String get socGroupShareNote =>
      'Anyone with the group code can join. Members see your name and the numbers you share.';

  @override
  String get socGroupCode => 'Group code';

  @override
  String get socGroupRename => 'Rename group';

  @override
  String get socGroupLeave => 'Leave group';

  @override
  String socGroupLeaveTitle(String name) {
    return 'Leave $name?';
  }

  @override
  String get socGroupLeaveBody => 'Your numbers and anything you sent in this group are deleted too.';

  @override
  String get socGroupLeaveOwner =>
      'Your numbers and anything you sent in this group are deleted too, and the longest member takes over.';

  @override
  String get socGroupDelete => 'Delete group';

  @override
  String socGroupDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get socGroupDeleteBody => 'The group is deleted for everyone.';

  @override
  String get socGroupKick => 'Remove from group';

  @override
  String get socGroupKickBody =>
      'Their numbers here are deleted and the group gets a new code, so the old one stops working.';

  @override
  String get socGroupOwner => 'Owner';

  @override
  String get socGroupChat => 'Group chat';

  @override
  String get socChallenge => 'Challenge';

  @override
  String get socChallengeNew => 'Start a challenge';

  @override
  String get socChallengeEnd => 'End challenge';

  @override
  String get socChallengeEndBody => 'The scores of this challenge are cleared for everyone.';

  @override
  String get socChallengeReplace => 'Start a new one';

  @override
  String socChallengeReach(String goal) {
    return 'Reach $goal';
  }

  @override
  String socChallengeMost(String metric) {
    return 'Most: $metric';
  }

  @override
  String socChallengeUntil(String day) {
    return 'Until $day';
  }

  @override
  String socChallengeOver(String day) {
    return 'Ended $day';
  }

  @override
  String get socChallengeKindReach => 'Reach a target';

  @override
  String get socChallengeKindMost => 'Do the most';

  @override
  String get socChallengeTarget => 'Target for each person';

  @override
  String socChallengeWeeks(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n weeks', one: '1 week');
    return '$_temp0';
  }

  @override
  String get socChallengeStart => 'Start';

  @override
  String socNumWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return '$_temp0';
  }

  @override
  String socNumMinutes(String n) {
    return '$n min';
  }

  @override
  String socNumKm(String n) {
    return '$n km';
  }

  @override
  String socNumDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days', one: '1 day');
    return '$_temp0';
  }

  @override
  String get socChatHint => 'Write a message';

  @override
  String get socSend => 'Send';

  @override
  String get socChatEmpty => 'Say hello. A few kind words go a long way.';

  @override
  String get socChatNote => 'New messages arrive while the app is open.';

  @override
  String get socChatEnded => 'This chat has ended.';

  @override
  String get socChatEarlier => 'Earlier messages';

  @override
  String get socChatFailed => 'Not sent. Tap to try again.';

  @override
  String get socChatSending => 'Sending';

  @override
  String get socChatDelete => 'Delete message';

  @override
  String get socChatCopy => 'Copy text';

  @override
  String get socFormer => 'Former member';

  @override
  String get socSettings => 'Friends settings';

  @override
  String get socShareWith => 'Share with friends and groups';

  @override
  String get socProfile => 'Name and colour';

  @override
  String get socCodeNew => 'Get a new code';

  @override
  String get socCodeNewBody => 'The old code stops working. Your friends stay.';

  @override
  String get socSignOut => 'Sign out';

  @override
  String get socSignOutBody =>
      'Your friends stay. Sign in again to come back. Google Drive backup is not changed.';

  @override
  String get socDelete => 'Delete my account';

  @override
  String get socDeleteTitle => 'Delete your friends account?';

  @override
  String get socDeleteBody =>
      'This removes your name, numbers, friends, groups and everything you sent from the internet, for good. Reports you sent are kept. Your workouts stay on this phone.';

  @override
  String get socDeleted => 'Your account is deleted.';

  @override
  String get socErrOffline => 'No connection. Try again when you are online.';

  @override
  String get socErrBusy => 'Friends is very busy today. Please try again later.';

  @override
  String get socErrSetup =>
      'Friends is not set up correctly yet. Please tell the person who runs StrideLift.';

  @override
  String get socErrGoogle =>
      'Google did not finish the sign-in. Please try again. If it keeps happening, send a picture of this to the person who runs StrideLift.';

  @override
  String get socErrCode => 'No one uses this code. Please check it.';

  @override
  String get socErrOwnCode => 'That is your own code.';

  @override
  String get socErrAlready => 'You already have this one.';

  @override
  String get socErrFull => 'This group is full or closed, or the code has changed.';

  @override
  String get socErrMany => 'You have reached the limit.';

  @override
  String get socErrDenied => 'That did not work. It may have changed in the meantime.';

  @override
  String get socErrAccount => 'Please choose the Google account you joined with.';

  @override
  String get socErrFailed => 'Something went wrong. Please try again.';

  @override
  String get homeMore => 'More';

  @override
  String get hmSession => 'See today\'s session';

  @override
  String get hmFirstMedalHow => 'It comes with your first workout.';

  @override
  String get hmWelTitle => 'Get stronger, run further, feel better';

  @override
  String get hmWelBody => 'Lifting, running, food, sleep and mood in one place. Every small step counts.';

  @override
  String get hmRoadYou => 'You are here';

  @override
  String get hmRoadLift => 'First workout';

  @override
  String get hmRoadRun => 'First run';

  @override
  String get hmRoadMedal => 'First medal';

  @override
  String get hmRoadRace => 'Your race';

  @override
  String get hmRoadSaid => 'The way ahead: first workout, first run, first medal, your race.';

  @override
  String get hmPhoneFree => 'Your data stays on your phone, and nothing costs money.';

  @override
  String hmPoints(int n) {
    return '$n points';
  }

  @override
  String get hmLevel => 'Level';

  @override
  String hmGoals(int done, int n) {
    return '$done of $n goals';
  }

  @override
  String hmSince(String month) {
    return 'Training since $month';
  }

  @override
  String get hmHours => 'moving';

  @override
  String get hmLifted => 'lifted';

  @override
  String hmKmRun(String unit) {
    return '$unit run';
  }

  @override
  String get hmLevelWhy => 'Coming back counts, heavy weights do not.';

  @override
  String get hmWeekNumbers => 'This week in numbers';

  @override
  String get hmStartsCount => 'Your first workout starts the count.';

  @override
  String hmAllMedals(String n) {
    return 'All $n';
  }

  @override
  String get hmFirstMedal => 'Your first medal';

  @override
  String hmYearLine(String workouts, String months) {
    return '$workouts in $months';
  }

  @override
  String hmMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n months', one: '1 month');
    return '$_temp0';
  }

  @override
  String hmMonthStory(String month) {
    return 'Look back at $month';
  }

  @override
  String get hmRaces => 'My races';

  @override
  String get hmYou => 'About you';

  @override
  String get hmStartAny => 'Start a workout';

  @override
  String get hmAddLow => 'add';

  @override
  String hmWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'workouts', one: 'workout');
    return '$_temp0';
  }

  @override
  String get hmMinutes => 'minutes';

  @override
  String hmSets(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sets', one: '1 set');
    return '$_temp0';
  }

  @override
  String hmRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n records', one: '1 record');
    return '$_temp0';
  }

  @override
  String hmEasyMoves(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n easy moves', one: '1 easy move');
    return '$_temp0';
  }

  @override
  String get hmEasyBody => 'For the whole body, no equipment';

  @override
  String hmRaceDay(String distance) {
    return '$distance. Enjoy it.';
  }

  @override
  String get hmMorning => 'Good morning';

  @override
  String hmMorningName(String name) {
    return 'Morning, $name';
  }

  @override
  String get hmDay => 'Hello';

  @override
  String hmDayName(String name) {
    return 'Hello, $name';
  }

  @override
  String get hmEvening => 'Good evening';

  @override
  String hmEveningName(String name) {
    return 'Evening, $name';
  }

  @override
  String get hmNew => 'Nice that you are here.';

  @override
  String get hmNewBody => 'Start with one small thing. The rest can wait.';

  @override
  String hmNth(String nth) {
    return 'Your $nth workout';
  }

  @override
  String hmNthDone(String nth) {
    return '$nth workout done';
  }

  @override
  String hmThen(String name) {
    return 'then $name';
  }

  @override
  String get hmStart => 'Start';

  @override
  String get hmStartRun => 'Start the run';

  @override
  String get hmView => 'See the workout';

  @override
  String get hmPlanned => 'Start as planned';

  @override
  String get hmFree => 'Free day';

  @override
  String hmFreeNext(String name, String day) {
    return 'Next: $name on $day';
  }

  @override
  String get hmRest => 'Rest today';

  @override
  String hmRestWaits(String name) {
    return '$name can wait.';
  }

  @override
  String hmWarmMin(int n) {
    return 'Warm up, $n min';
  }

  @override
  String hmCoolMin(int n) {
    return 'Cool down, $n min';
  }

  @override
  String get hmElse => 'Something else';

  @override
  String get hmWalkRun => 'A walk or run';

  @override
  String get hmLive => 'Your workout is waiting';

  @override
  String get hmBack => 'Back to the workout';

  @override
  String hmPace(String distance) {
    return 'About $distance at your usual pace';
  }

  @override
  String hmLiftsOf(int done, int plan) {
    String _temp0 = intl.Intl.pluralLogic(
      plan,
      locale: localeName,
      other: '$done of $plan lifts',
      one: '$done of 1 lift',
    );
    return '$_temp0';
  }

  @override
  String hmLifts(int done) {
    String _temp0 = intl.Intl.pluralLogic(done, locale: localeName, other: '$done lifts', one: '1 lift');
    return '$_temp0';
  }

  @override
  String hmRunsOf(int done, int plan) {
    String _temp0 = intl.Intl.pluralLogic(
      plan,
      locale: localeName,
      other: '$done of $plan runs',
      one: '$done of 1 run',
    );
    return '$_temp0';
  }

  @override
  String hmRuns(int done) {
    String _temp0 = intl.Intl.pluralLogic(done, locale: localeName, other: '$done runs', one: '1 run');
    return '$_temp0';
  }

  @override
  String hmSportsOf(int done, int plan) {
    String _temp0 = intl.Intl.pluralLogic(
      plan,
      locale: localeName,
      other: '$done of $plan days of sport',
      one: '$done of 1 day of sport',
    );
    return '$_temp0';
  }

  @override
  String hmSports(int done) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done days of sport',
      one: '1 day of sport',
    );
    return '$_temp0';
  }

  @override
  String hmMovesOf(int done, int plan) {
    return '$done of $plan runs and sport';
  }

  @override
  String hmMoves(int done) {
    String _temp0 = intl.Intl.pluralLogic(
      done,
      locale: localeName,
      other: '$done days of runs and sport',
      one: '1 day of runs or sport',
    );
    return '$_temp0';
  }

  @override
  String get hmNoPlan => 'No plan yet';

  @override
  String get hmPlanWeek => 'Plan my week';

  @override
  String get hmStops => 'Every workout and run you do shows up on this line.';

  @override
  String get hmLiftDone => 'lifting done';

  @override
  String get hmFoodDone => 'food logged';

  @override
  String get hmWaterDone => 'water logged';

  @override
  String get hmLiftPlan => 'lifting planned';

  @override
  String get hmLiftMissed => 'planned lifting not done';

  @override
  String get hmRunMissed => 'planned run not done';

  @override
  String get hmSportMissed => 'planned sport not done';

  @override
  String get hmRunDone => 'run done';

  @override
  String get hmRunPlan => 'run planned';

  @override
  String get hmSportDone => 'sport done';

  @override
  String get hmSportPlan => 'sport planned';

  @override
  String hmGymOf(int done, int plan) {
    return '$done of $plan gym';
  }

  @override
  String hmGymDone(int done) {
    return '$done gym';
  }

  @override
  String hmNamedOf(int done, int plan, String name) {
    return '$done of $plan $name';
  }

  @override
  String hmNamedCount(int done, String name) {
    return '$done $name';
  }

  @override
  String get hmOtherKind => 'other';

  @override
  String hmNamedDone(String name) {
    return '$name done';
  }

  @override
  String hmNamedPlan(String name) {
    return '$name planned';
  }

  @override
  String hmNamedMissed(String name) {
    return 'planned $name not done';
  }

  @override
  String get machineUsual => 'Usual machine';

  @override
  String machineNumbered(int n) {
    return 'Machine $n';
  }

  @override
  String get machineNew => 'Not used yet';

  @override
  String machineEdit(String name) {
    return 'Edit $name';
  }

  @override
  String get machineWhich => 'Which machine?';

  @override
  String get machineWhy => 'Each machine keeps its own weights and records.';

  @override
  String get machineAdd => 'Add a machine';

  @override
  String get machineNameLabel => 'Name of the machine';

  @override
  String get machineNameHint => 'Tall tower by the mirror';

  @override
  String get machinePulleyAsk => 'Does a wheel move with the weights when you pull?';

  @override
  String get machinePulleyHow =>
      'Count only the wheels that travel up and down with the weights, because wheels that stay in place only turn the rope.';

  @override
  String get machineUsualAsk => 'And on your usual machine?';

  @override
  String get pulleyNone => 'None moves';

  @override
  String get pulleyOne => 'One moves';

  @override
  String get pulleyTwo => 'Two move';

  @override
  String get pulleyUnknown => 'I don\'t know';

  @override
  String machineEstimate(String weight) {
    return 'About $weight here, an estimate from the wheels.';
  }

  @override
  String get machineUse => 'Add and use';

  @override
  String get machineRemove => 'Remove machine';

  @override
  String get machineRemoveHint => 'Its sets stay apart, under its name.';

  @override
  String get machineRemoved => 'Machine removed';

  @override
  String machineLine(String name) {
    return 'Machine: $name';
  }

  @override
  String get machineChange => 'Change';

  @override
  String get machineAnother => 'Another machine today?';

  @override
  String get machineAnotherHint => 'Save it once. Your usual weights stay as they are.';

  @override
  String get machineNotNow => 'Same machine';

  @override
  String get machineRecords => 'Other machines';

  @override
  String machineRecordsHint(String name) {
    return 'Your records and graphs above are from: $name.';
  }

  @override
  String get machineMenu => 'Machine';

  @override
  String machineOn(String what, String name) {
    return '$what on $name';
  }

  @override
  String get hmNext => 'Next today';

  @override
  String get hmSmall => 'Or start small';

  @override
  String get hmAll => 'That is all for now';

  @override
  String hmAgain(String names) {
    return '$names again?';
  }

  @override
  String hmAndMore(String names, int n) {
    return '$names and $n more';
  }

  @override
  String get hmAte => 'What did you eat?';

  @override
  String get hmAteHint => 'Type it: 2 roti, dal';

  @override
  String get hmSlept => 'How did you sleep?';

  @override
  String get hmSleptHint => 'Takes ten seconds';

  @override
  String get hmFeelHint => 'One tap is enough';

  @override
  String hmWaterOf(String have, String goal) {
    return '$have of $goal';
  }

  @override
  String hmWaterGoal(String goal) {
    return 'Goal $goal';
  }

  @override
  String hmAddUsual(String names, String meal) {
    return 'Add $names to $meal';
  }

  @override
  String get hmSport => 'Sport';

  @override
  String get hmLifeOpen => 'Not answered today';

  @override
  String get hmLifeDone => 'Answered today';

  @override
  String get homeCardLog => 'Quick log';

  @override
  String get calShowMonth => 'Show the whole month';

  @override
  String get calShowWeek => 'Show one week';

  @override
  String get calPrevWeek => 'Previous week';

  @override
  String get calNextWeek => 'Next week';

  @override
  String get calPlanned => 'planned';

  @override
  String get streakSetting => 'Streak';

  @override
  String get streakKindWeeks => 'Weeks';

  @override
  String get streakKindDays => 'Days in a row';

  @override
  String get streakKindGoal => 'Days, by weekly goal';

  @override
  String get streakKindHint => 'Weeks forgive a missed day. Medals keep counting days as before.';

  @override
  String get restPassSetting => 'Rest passes';

  @override
  String get restPassGentle => 'Gentle';

  @override
  String get restPassGentleDetail => 'Keep at most 1';

  @override
  String get restPassGenerous => 'Generous';

  @override
  String get restPassGenerousDetail => 'Keep at most 2';

  @override
  String get restPassNone => 'None';

  @override
  String get restPassNoneDetail => 'A missed week ends the streak';

  @override
  String get restPassHint =>
      'Every 4th week you train earns a pass. It covers a week you miss. A change counts from this week.';

  @override
  String weekStreakN(int n) {
    return '$n-week streak';
  }

  @override
  String weeksUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'weeks', one: 'week');
    return '$_temp0';
  }

  @override
  String get weekStreakCaps => 'WEEK STREAK';

  @override
  String get streakSheetTitle => 'Your streak';

  @override
  String get streakCurrent => 'Now';

  @override
  String get streakBest => 'Best';

  @override
  String get streakPasses => 'Passes left';

  @override
  String get streakLast12 => 'Last 12 weeks';

  @override
  String get streakTapWeek => 'Tap a dot to see that week.';

  @override
  String streakLeftWeek(int n, int goal) {
    return '$n of $goal left this week';
  }

  @override
  String get streakWeekDone => 'All done this week. Nice.';

  @override
  String streakWeekLine(String date, String what) {
    return 'Week of $date. $what';
  }

  @override
  String streakDotTrained(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You trained on $n days',
      one: 'You trained on 1 day',
    );
    return '$_temp0';
  }

  @override
  String get streakDotPass => 'No workout, so a rest pass covered it';

  @override
  String get streakDotExcused => 'A sick, travel or injury week, so it cost no pass';

  @override
  String get streakDotMissed => 'No workout this week';

  @override
  String get streakDotOpen => 'This week is still open';

  @override
  String get streakDotBefore => 'Before your first workout';

  @override
  String get streakHow => 'A week counts when you log at least one workout or sport.';

  @override
  String helpStreakWeeksA(String section, String row) {
    return 'Your streak counts weeks with at least one workout or sport. A rest pass covers a missed week. You can change this in Settings › $section › $row.';
  }

  @override
  String get challengesTitle => 'Challenges';

  @override
  String get chMonth => 'This month';

  @override
  String get chOwn => 'My own';

  @override
  String get chDone => 'Finished';

  @override
  String get chEnded => 'Period ended';

  @override
  String get chFirstWorkout => 'Your first goals for the month appear after your first workout.';

  @override
  String get chGold => 'Gold month';

  @override
  String get chGoldBody => 'All three goals reached. Well done.';

  @override
  String chGoalsDone(int n) {
    return '$n of 3 goals';
  }

  @override
  String chProgress(String done, String target) {
    return '$done of $target';
  }

  @override
  String chDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n days left', one: '1 day left');
    return '$_temp0';
  }

  @override
  String chGoalWorkouts(int n) {
    return 'Do $n workouts';
  }

  @override
  String get chGoalWeeks => 'Train every week';

  @override
  String chGoalVolume(String what) {
    return 'Lift $what in total';
  }

  @override
  String chGoalRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Set $n records',
      one: 'Set 1 record',
    );
    return '$_temp0';
  }

  @override
  String chGoalMinutes(int n) {
    return 'Be active for $n minutes';
  }

  @override
  String chGoalKm(String what) {
    return 'Cover $what';
  }

  @override
  String chGoalNewEx(int n) {
    return 'Try $n new exercises';
  }

  @override
  String get chGoalMuscles => 'Train every muscle group once';

  @override
  String chGoalWeighIns(int n) {
    return 'Weigh in on $n days';
  }

  @override
  String get chGoalNewSport => 'Try a sport you have not done';

  @override
  String get chNew => 'New challenge';

  @override
  String get chPick => 'Pick an idea';

  @override
  String get chMakeOwn => 'Make your own';

  @override
  String get chFull => 'You have 3 running. Finish or remove one first.';

  @override
  String get chEmpty => 'Nothing running. Pick a small one.';

  @override
  String get chName => 'Name';

  @override
  String get chWhat => 'What to count';

  @override
  String get chTarget => 'Target';

  @override
  String get chLength => 'How long';

  @override
  String chDaysN(int n) {
    return '$n days';
  }

  @override
  String get chStart => 'Start';

  @override
  String get chRemove => 'Remove';

  @override
  String get chRemoved => 'Challenge removed';

  @override
  String get foodTooMuch => 'Too much for one entry. Please check the number.';

  @override
  String get chMoveDone => 'Move to finished';

  @override
  String get chPlusOne => 'Add 1';

  @override
  String get chUndoOne => 'Undo';

  @override
  String get chPast => 'Finished challenges';

  @override
  String get chShare => 'Share';

  @override
  String chShareText(String name, String result) {
    return '$name: $result on StrideLift';
  }

  @override
  String get chHide => 'Hide for this month';

  @override
  String misMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more', one: '1 more');
    return '$_temp0';
  }

  @override
  String misWalkAny(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Take a 10 minute walk on $n days',
      one: 'Take a 10 minute walk',
    );
    return '$_temp0';
  }

  @override
  String get misTitle => 'Three for this week';

  @override
  String misDone(int n, int total) {
    return '$n of $total done';
  }

  @override
  String misAllDone(String day) {
    return 'All done. New ones on $day.';
  }

  @override
  String misNew(String day) {
    return 'New ones come on $day. A missed one just goes away.';
  }

  @override
  String get misBoth =>
      'What you do counts for both lists: three small things for the week, everything together for the month.';

  @override
  String get misHide => 'Hide for this week';

  @override
  String get misHidden => 'Hidden for this week';

  @override
  String get misHiddenWhere => 'You find them under Challenges';

  @override
  String get misShow => 'Show on Home';

  @override
  String get misEmpty => 'Your first three appear after your first entry.';

  @override
  String get misEased => 'Changed to easy ones. Rest comes first.';

  @override
  String get misWaits => 'Not today. Rest comes first.';

  @override
  String get misWaitsEasy => 'Not today. Take it easier first.';

  @override
  String get misSwap => 'Swap for another';

  @override
  String get misSwapped => 'Swapped once already. New ones come next week.';

  @override
  String get misTicks => 'It ticks by itself. If it does not happen, it just goes away.';

  @override
  String misTier(String tier) {
    String _temp0 = intl.Intl.selectLogic(tier, {
      'easy': 'Easy',
      'normal': 'Normal',
      'stretch': 'A little more',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String misPart(int n, String part) {
    return 'Do $n sets for the $part';
  }

  @override
  String misRun(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Run $n times', one: 'Go for 1 run');
    return '$_temp0';
  }

  @override
  String misRunMore(int n) {
    return 'Run $n times, 1 more than last week';
  }

  @override
  String get misRep => 'Do 1 rep more than last time in any exercise';

  @override
  String get misFresh => 'Try 1 exercise you have not done yet';

  @override
  String get misBack => 'Do 1 workout, any size';

  @override
  String misWalk(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Take a 10 minute walk on $n days without training',
      one: 'Take a 10 minute walk on a day without training',
    );
    return '$_temp0';
  }

  @override
  String misMobility(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Stretch on $n days, 5 minutes is enough',
      one: 'Stretch once, 5 minutes is enough',
    );
    return '$_temp0';
  }

  @override
  String misRest(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Keep $n days free of training',
      one: 'Keep 1 day free of training',
    );
    return '$_temp0';
  }

  @override
  String misSleep(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Sleep 7 hours or more on $n nights',
      one: 'Sleep 7 hours or more on 1 night',
    );
    return '$_temp0';
  }

  @override
  String misSleepLog(int n) {
    return 'Write down your sleep on $n days';
  }

  @override
  String misMood(int n) {
    return 'Say how you feel on $n days';
  }

  @override
  String get misSore => 'Say how your muscles feel the day after training';

  @override
  String get misNote => 'Write 1 line in your journal';

  @override
  String misProtein(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Reach your protein goal on $n days',
      one: 'Reach your protein goal on 1 day',
    );
    return '$_temp0';
  }

  @override
  String misBreakfast(int n) {
    return 'Log your breakfast on $n days';
  }

  @override
  String misMeals(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Log breakfast, lunch and dinner on $n days',
      one: 'Log breakfast, lunch and dinner on 1 day',
    );
    return '$_temp0';
  }

  @override
  String misWater(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Reach your water goal on $n days',
      one: 'Reach your water goal on 1 day',
    );
    return '$_temp0';
  }

  @override
  String misWhyPart(int n) {
    return 'It was last trained $n days ago.';
  }

  @override
  String get misWhyPartNew => 'You have no exercise for it yet.';

  @override
  String misWhyRunMore(String km) {
    return 'Short is fine. With all runs together stay under $km this week.';
  }

  @override
  String get misWhyRun => 'The same as last week. Easy runs count.';

  @override
  String get misWhyRunPlan => 'These are the runs of your plan.';

  @override
  String get misWhyRep => 'The same weight and 1 more rep is enough.';

  @override
  String get misWhyFresh => 'A small change. Pick one you like.';

  @override
  String get misWhyBack => 'You were away for a while. Short and easy is a good start.';

  @override
  String get misWhyWalk => 'Easy movement between workouts. Speed does not matter.';

  @override
  String get misWhyMobility => 'You have not stretched in the last 4 weeks.';

  @override
  String get misWhyMobilityAgain => 'You did it before. Any stretching counts.';

  @override
  String get misWhyRest => 'You train a lot. A free day belongs to it.';

  @override
  String get misWhyRestCare => 'Take the time your body needs.';

  @override
  String misWhyDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You did it on $n of the last 28 days.',
      one: 'You did it on 1 of the last 28 days.',
    );
    return '$_temp0';
  }

  @override
  String get misWhySleepLog => 'After some nights the app can show you patterns.';

  @override
  String get misWhyMood => 'One tap a day. It shows you patterns later.';

  @override
  String get misWhySore => 'With your answer the recovery chart is not only an estimate.';

  @override
  String get misWhyNote => 'How it went, what worked, or anything else.';

  @override
  String get misWhyMeals => 'One full day shows more than many half days.';

  @override
  String get misGoPart => 'Add to my next workout';

  @override
  String misGoPartDone(String name) {
    return '$name is in your next workout';
  }

  @override
  String get misGoRun => 'Open runs and walks';

  @override
  String get misGoTrain => 'Start a workout';

  @override
  String get misGoFresh => 'See exercises';

  @override
  String get misGoMobility => 'Stretch now';

  @override
  String get misGoWell => 'Open sleep and mood';

  @override
  String get misGoFood => 'Open food';

  @override
  String get misGoNote => 'Open journal';

  @override
  String lvName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'l1': 'First step',
      'l2': 'Warmed up',
      'l3': 'Finding your feet',
      'l4': 'Laces tied',
      'l5': 'In the rhythm',
      'l6': 'Steady hands',
      'l7': 'A regular',
      'l8': 'Good habit',
      'l9': 'Solid ground',
      'l10': 'Strong start',
      'l11': 'Second wind',
      'l12': 'Sure step',
      'l13': 'Own pace',
      'l14': 'Easy miles',
      'l15': 'Halfway up the hill',
      'l16': 'Firm grip',
      'l17': 'Long breath',
      'l18': 'Well balanced',
      'l19': 'Quiet power',
      'l20': 'Trail finder',
      'l21': 'Deep roots',
      'l22': 'Good company',
      'l23': 'All weather',
      'l24': 'Steady climber',
      'l25': 'Calm and strong',
      'l26': 'Long road',
      'l27': 'Old hand',
      'l28': 'Clear view',
      'l29': 'Nearly at the top',
      'l30': 'Here to stay',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String lvUp(int n, String name) {
    return 'Level $n: $name';
  }

  @override
  String get lvUpBody => 'For coming back and looking after yourself';

  @override
  String lvLeft(int n, int level) {
    return '$n points to level $level';
  }

  @override
  String lvNext(String name) {
    return 'Next: $name';
  }

  @override
  String get lvTop => 'The highest level. Good that you are here.';

  @override
  String lvPoints(String n) {
    return '$n points';
  }

  @override
  String get lvHow => 'What gives points';

  @override
  String get lvActive => 'A workout, run or sport, any size';

  @override
  String get lvActiveHint => 'Once a day';

  @override
  String get lvRest => 'A rest day from your plan';

  @override
  String get lvRestHint => 'Up to 2 a week, after training';

  @override
  String get lvMission => 'A mission done';

  @override
  String get lvMissionHint => 'Up to 3 a week';

  @override
  String get lvGoal => 'A week with your own goal reached';

  @override
  String get lvGoalHint => 'Once a week';

  @override
  String get lvNever =>
      'Heavy weights, long sessions, eating less and weighing give no points. Points are never taken away.';

  @override
  String lvNew(int level) {
    return 'Levels are new: 30 levels for showing up. You start at $level, with all your workouts counted.';
  }

  @override
  String get lvDiff =>
      'Medals are for single achievements. Weeks in a row show your rhythm. Levels count how often you came back.';

  @override
  String get lvSwitch => 'Points and levels';

  @override
  String get lvSwitchHint => 'Off hides them. Medals stay.';

  @override
  String get chMetricWorkouts => 'Workouts';

  @override
  String get chMetricMinutes => 'Active minutes';

  @override
  String get chMetricKm => 'Distance';

  @override
  String get chMetricSteps => 'Steps';

  @override
  String get chMetricWater => 'Water';

  @override
  String get chMetricSleep => 'Nights of 7 hours';

  @override
  String get chMetricFood => 'Days with food logged';

  @override
  String get chMetricMood => 'Days with mood logged';

  @override
  String get chMetricHabit => 'My own habit';

  @override
  String get chIdea1 => 'Three workouts this week';

  @override
  String get chIdea2 => 'Twelve workouts in a month';

  @override
  String get chIdea3 => 'Six workouts in two weeks';

  @override
  String get chIdea4 => 'Twenty workouts in a month';

  @override
  String get chIdea5 => '100 active minutes';

  @override
  String get chIdea6 => '150 active minutes in a week';

  @override
  String get chIdea7 => '300 minutes in two weeks';

  @override
  String get chIdea8 => '600 minutes in a month';

  @override
  String get chIdea9 => 'A 10 km week';

  @override
  String get chIdea10 => '25 km in two weeks';

  @override
  String get chIdea11 => '50 km in a month';

  @override
  String get chIdea12 => '35,000 steps in a week';

  @override
  String get chIdea13 => '70,000 steps in two weeks';

  @override
  String get chIdea14 => '150,000 steps in a month';

  @override
  String get chIdea15 => '10 litres of water in a week';

  @override
  String get chIdea16 => '25 litres of water in two weeks';

  @override
  String get chIdea17 => 'Five good nights';

  @override
  String get chIdea18 => 'Ten good nights';

  @override
  String get chIdea19 => 'Twenty good nights';

  @override
  String get chIdea20 => 'Log food on 5 days';

  @override
  String get chIdea21 => 'Log food on 20 days';

  @override
  String get chIdea22 => 'Note your mood on 5 days';

  @override
  String get chIdea23 => 'Two weeks of mood notes';

  @override
  String get chIdea24 => 'Stretch ten times';

  @override
  String get chIdea25 => 'Take the stairs 20 times';

  @override
  String get chIdea26 => 'Fresh air five times';

  @override
  String get wkTitle => 'Your week';

  @override
  String wkCard(String what) {
    return 'Your week: $what';
  }

  @override
  String wkWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return '$_temp0';
  }

  @override
  String wkRecords(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n records', one: '1 record');
    return '$_temp0';
  }

  @override
  String wkMonthCard(String month) {
    return 'Your $month is ready';
  }

  @override
  String get wkStatWorkouts => 'Workouts';

  @override
  String get wkTime => 'Time';

  @override
  String wkVsBefore(String change) {
    return '$change than the week before';
  }

  @override
  String wkMore(String t) {
    return '$t more';
  }

  @override
  String wkLess(String t) {
    return '$t less';
  }

  @override
  String get wkSame => 'Same time as the week before';

  @override
  String get wkMuscles => 'Top muscles';

  @override
  String get wkRuns => 'Runs';

  @override
  String get wkLongest => 'Longest session';

  @override
  String get wkRecordsLabel => 'Records';

  @override
  String get wkSleep => 'Average sleep';

  @override
  String get wkWater => 'Days with water logged';

  @override
  String get wkMood => 'Days with a mood';

  @override
  String get wkPlanned => 'Planned this week';

  @override
  String get flowWork => 'Workout';

  @override
  String flowMove(int i, int n) {
    return 'Move $i of $n';
  }

  @override
  String flowStretch(int i, int n) {
    return 'Stretch $i of $n';
  }

  @override
  String get flowNow => 'now';

  @override
  String flowSecs(int n) {
    return '$n s';
  }

  @override
  String flowEach(int n) {
    return '$n s each side';
  }

  @override
  String get flowSkipWarm => 'Skip warm-up';

  @override
  String get flowSkipCool => 'Skip cool-down';

  @override
  String get flowNextMove => 'Next move';

  @override
  String get flowNextStretch => 'Next stretch';

  @override
  String get flowStartSet => 'Start set 1';

  @override
  String get flowStartSets => 'Start the workout';

  @override
  String flowWarmToast(int n) {
    return 'Warm-up done, $n min';
  }

  @override
  String get flowLastTitle => 'That was the last set';

  @override
  String flowLastKicker(int i, int n) {
    return 'Exercise $i of $n, done';
  }

  @override
  String get flowFinishNow => 'Finish now';

  @override
  String flowMore(int n) {
    return '$n more';
  }

  @override
  String flowMovesDone(int n, int m) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n moves', one: '1 move');
    return '$_temp0, $m min';
  }

  @override
  String flowStretchesDone(int n, int m) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n stretches', one: '1 stretch');
    return '$_temp0, $m min';
  }

  @override
  String flowLeft(int n) {
    return '$n seconds left';
  }

  @override
  String flowPartSaid(int i, String part) {
    return 'Part $i of 3, $part';
  }

  @override
  String get flowAskWarm => 'Leave out the warm-up from now on?';

  @override
  String get flowAskCool => 'Leave out the cool-down from now on?';

  @override
  String get flowAskHint => 'You can turn it on again in Settings or in the workout menu.';

  @override
  String get flowLeaveOut => 'Leave it out';

  @override
  String get flowKeep => 'Keep it';

  @override
  String get flowWarmSetting => 'Warm-up in the workout';

  @override
  String get flowWarmSettingHint => 'Start opens with a few warm-up moves';

  @override
  String get flowCoolSetting => 'Cool-down in the workout';

  @override
  String get flowCoolSettingHint => 'After your last set, a few stretches';

  @override
  String get flowHelpQ => 'Where are the warm-up and cool-down?';

  @override
  String get flowHelpA =>
      'They are part of the workout: Start opens the warm-up, and after your last set the button leads to the cool-down. Skip either one, or turn it off in Settings or in the workout menu.';

  @override
  String get flowTipBody =>
      'Both are part of the workout now: warm-up after Start, cool-down after your last set.';

  @override
  String get mobWarm => 'Warm up';

  @override
  String get mobCool => 'Cool down';

  @override
  String mobFor(String work) {
    return 'For $work';
  }

  @override
  String mobMinutes(int n) {
    return '$n min';
  }

  @override
  String mobSeconds(int n) {
    return '$n seconds';
  }

  @override
  String mobEachSide(int n) {
    return '$n seconds each side';
  }

  @override
  String mobStart(int n) {
    return 'Start, $n min';
  }

  @override
  String mobStep(int i, int n) {
    return '$i of $n';
  }

  @override
  String get mobSideOne => 'First side';

  @override
  String get mobSideTwo => 'Now the other side';

  @override
  String get mobPause => 'Pause';

  @override
  String get mobResume => 'Continue';

  @override
  String get mobNext => 'Next';

  @override
  String get mobFinish => 'Finish';

  @override
  String get mobWarmDone => 'You are warm';

  @override
  String get mobWarmDoneHint => 'Start your first exercise with a lighter set.';

  @override
  String get mobCoolDone => 'Well done';

  @override
  String get mobCoolDoneHint => 'Drink some water and give those muscles a rest.';

  @override
  String get heroDone => 'Done today';

  @override
  String heroMove(String work, String day) {
    return 'Move $work to $day';
  }

  @override
  String heroMoved(String work, String day) {
    return '$work is now on $day';
  }

  @override
  String get dayNothing => 'Nothing logged on this day.';

  @override
  String dayPlanned(String plan) {
    return 'Planned: $plan';
  }

  @override
  String get dayChangePlan => 'Change the plan';

  @override
  String get dayLogAnother => 'Log another workout';

  @override
  String get dayMark => 'Mark as trained, rest or sick';

  @override
  String get repeatWorkout => 'Do this workout again';

  @override
  String get startMuscles => 'What are you training?';

  @override
  String trainLogging(String day) {
    return 'Logging for $day';
  }

  @override
  String get planTimeLabel => 'How much time do you have?';

  @override
  String planTimeChoice(int n) {
    return '$n min';
  }

  @override
  String planTired(String muscle) {
    return '$muscle is still recovering, so it sits this one out.';
  }

  @override
  String get planTiredAnyway => 'Add it anyway';

  @override
  String get planGoEasy => 'Everything here is still recovering. Go easy today.';

  @override
  String get planShuffle => 'Shuffle';

  @override
  String planSwap(String name) {
    return 'Swap $name';
  }

  @override
  String get planNoSwap => 'Nothing else to swap to for this muscle';

  @override
  String get recHeaviest => 'Heaviest yet';

  @override
  String get recLeastHelp => 'Least help yet';

  @override
  String get recRepsAtWeight => 'Most reps at this weight';

  @override
  String get recBestMax => 'Best estimated max';

  @override
  String get recBiggestSet => 'Biggest set yet';

  @override
  String recWeightForReps(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return 'Heaviest for $_temp0';
  }

  @override
  String get recMostReps => 'Most reps yet';

  @override
  String get recLongest => 'Longest yet';

  @override
  String get recFarthest => 'Farthest yet';

  @override
  String recClose(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more reps', one: '$n more rep');
    return '$_temp0 would be a record here';
  }

  @override
  String get trendUpSet => 'Better than last time';

  @override
  String get trendSameSet => 'Same as last time';

  @override
  String get trendDownSet => 'Below last time';

  @override
  String get setHintsSetting => 'Records and arrows';

  @override
  String get setHintsHint => 'Says which record a set is and compares it with last time';

  @override
  String get leftTitle => 'Not done last time';

  @override
  String leftBody(String names) {
    return 'You did not get to $names. Start with those?';
  }

  @override
  String get leftFirst => 'Start with those';

  @override
  String get leftPlan => 'Just today\'s plan';

  @override
  String get idleChannel => 'Still training?';

  @override
  String get idleChannelWhy => 'Asks when a workout has been quiet for a while';

  @override
  String get idleTitle => 'Still training?';

  @override
  String idleBody(int n) {
    return 'Nothing ticked for $n minutes. Without an answer the workout is saved up to your last set.';
  }

  @override
  String get idleKeep => 'Keep going';

  @override
  String get idleFinish => 'Finish';

  @override
  String get idleSavedTitle => 'Workout saved';

  @override
  String idleSavedBody(String time) {
    return 'It ended with your last set at $time. You can open it and keep going.';
  }

  @override
  String idleSavedCard(String time) {
    return 'It was quiet for a while, so this ended with your last set at $time. Not done yet? Tap Keep training below.';
  }

  @override
  String get idleSetting => 'Ask if I am still training';

  @override
  String get idleSettingHint =>
      'After quiet minutes. Without an answer the workout is saved up to your last set.';

  @override
  String idleAfter(int n) {
    return 'After $n minutes';
  }

  @override
  String get youtubeForm => 'Watch the form on YouTube';

  @override
  String get youtubeFormHint => 'Opens a YouTube search';

  @override
  String get workoutDeleted => 'Workout deleted';

  @override
  String get strengthTitle => 'Strength level';

  @override
  String gdRange(int low, int high) {
    return 'At this pace in $low to $high weeks.';
  }

  @override
  String gdOpen(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'At this pace in $n weeks or more.',
      one: 'At this pace in $n week or more.',
    );
    return '$_temp0';
  }

  @override
  String get gdClose => 'You are close. It can happen any day now.';

  @override
  String get gdLater => 'At this pace this takes longer than half a year. A nearer goal on the way can help.';

  @override
  String get gdAway => 'At the moment it is not getting closer.';

  @override
  String gdStale(int n) {
    return 'Not done for $n weeks. Do it again and the date comes back.';
  }

  @override
  String gdStaleWeight(int n) {
    return 'Not weighed for $n weeks. Weigh in again and the date comes back.';
  }

  @override
  String gdFewLift(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Not enough yet for a date. $n more days with this exercise.',
      one: 'Not enough yet for a date. $n more day with this exercise.',
    );
    return '$_temp0';
  }

  @override
  String gdFewRun(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Not enough yet for a date. $n more runs.',
      one: 'Not enough yet for a date. $n more run.',
    );
    return '$_temp0';
  }

  @override
  String gdFewWeight(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Not enough yet for a date. $n more weigh-ins.',
      one: 'Not enough yet for a date. $n more weigh-in.',
    );
    return '$_temp0';
  }

  @override
  String get gdRest => 'No rush. Your goal waits for you.';

  @override
  String get gdTooFast => 'This is faster than My plan goes. Slower is easier on your body and your muscles.';

  @override
  String get gdRefused => 'This goal is outside the range My plan uses, so there is no date.';

  @override
  String get gdAfterBreak => 'Counted since you came back.';

  @override
  String gdGuessed(String distance) {
    return 'Estimated from your runs at other distances. Run $distance once to make it surer.';
  }

  @override
  String get gdStepTwice => 'What can help: do it on two days a week.';

  @override
  String get gdStepRep => 'What can help: one more rep per set before you add weight.';

  @override
  String get gdStepPush => 'What can help: one more easy set.';

  @override
  String get gdStepRunMore => 'What can help: one more easy run a week.';

  @override
  String get gdStepRunFast => 'What can help: a few faster minutes in one run a week.';

  @override
  String get gdStepWeigh =>
      'Weight goes up and down. Weighing at the same time of day shows the direction sooner.';

  @override
  String get gdFoot => 'An estimate from your last weeks, not a promise.';

  @override
  String get gdReached => 'You did it';

  @override
  String get gdNext => 'Next one?';

  @override
  String get gdEnough => 'Not now';

  @override
  String get gdHold => 'Hold it here';

  @override
  String get gdReachedWeight => 'Holding it is a goal too.';

  @override
  String gdMaxLabel(String weight) {
    return '$weight estimated max';
  }

  @override
  String get gdMaxShort => 'Estimated max';

  @override
  String get gdWeightReps => 'Weight and reps';

  @override
  String get gdReps => 'Reps';

  @override
  String gdUnder(String distance, String time) {
    return '$distance under $time';
  }

  @override
  String gdRunFar(String distance) {
    return 'Run $distance';
  }

  @override
  String get gdBody => 'Body weight';

  @override
  String get gdRun => 'Run';

  @override
  String get gdOffer => 'A goal to look forward to?';

  @override
  String get gdSet => 'Set this goal';

  @override
  String get gdOther => 'Other goal';

  @override
  String gdMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n more goals', one: '$n more goal');
    return '$_temp0';
  }

  @override
  String get gdAll => 'Your goals';

  @override
  String get gdAdd => 'Add a goal';

  @override
  String get gdAddSub => 'Just above what you do today. Change it as you like.';

  @override
  String get gdNoSpot => 'Do an exercise or a run first. Then a goal can start from there.';

  @override
  String get gdTime => 'Time';

  @override
  String get gdDistance => 'Distance';

  @override
  String gdDid(String day) {
    return 'You already did this on $day. A little more?';
  }

  @override
  String gdTooLow(String weight) {
    return 'My plan does not go below $weight for your height.';
  }

  @override
  String get gdNoLoss => 'My plan does not suggest losing weight for you.';

  @override
  String get beatLastTime => 'last time';

  @override
  String get beatToday => 'earlier today';

  @override
  String beatRepsAhead(int n, String day) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return '$_temp0 ahead of $day';
  }

  @override
  String beatRepsBehind(int n, String day) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return '$day had $_temp0 more';
  }

  @override
  String beatSecAhead(int n, String day) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n seconds', one: '$n second');
    return '$_temp0 ahead of $day';
  }

  @override
  String beatSecBehind(int n, String day) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n seconds', one: '$n second');
    return '$day had $_temp0 more';
  }

  @override
  String beatLevel(String day) {
    return 'Level with $day';
  }

  @override
  String beatAhead(String day) {
    return 'Ahead of $day';
  }

  @override
  String beatBehind(String day) {
    return '$day was a little ahead';
  }

  @override
  String beatAheadBy(String day, String change) {
    return 'Ahead of $day, $change';
  }

  @override
  String beatLevelBy(String day, String change) {
    return 'Level with $day, $change';
  }

  @override
  String beatHeavierFewer(String day, String change) {
    return '$change than $day, fewer reps';
  }

  @override
  String beatOnlyBy(String day, String change) {
    return '$change than $day';
  }

  @override
  String beatHeavier(String kg) {
    return '$kg heavier';
  }

  @override
  String beatLighter(String kg) {
    return '$kg lighter';
  }

  @override
  String beatLessHelp(String kg) {
    return '$kg less help';
  }

  @override
  String beatMoreHelp(String kg) {
    return '$kg more help';
  }

  @override
  String beatThisSet(int n, String set) {
    return 'Set $n then: $set';
  }

  @override
  String beatTotalReps(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return '$_temp0 ahead of last time';
  }

  @override
  String get beatTotalLevel => 'Level with last time';

  @override
  String beatTotalBehind(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n reps', one: '$n rep');
    return 'Last time had $_temp0 more';
  }

  @override
  String beatTotalSome(int n, int all) {
    return 'Ahead in $n of $all exercises';
  }

  @override
  String get beatTotalLess => 'Last time had a little more';

  @override
  String get beatTotalSub => 'The same sets compared, exercise by exercise.';

  @override
  String get beatTotalCalm => 'That happens. One workout says little.';

  @override
  String get beatSetting => 'Beat your last time';

  @override
  String get beatSettingHint =>
      'Shows in a workout how your sets compare with last time. Stays quiet on tired or painful days.';

  @override
  String get rivalSetting => 'Run along with your last run';

  @override
  String get rivalSettingHint =>
      'Shows and says while you run how far you are ahead or behind. Stays quiet on tired days.';

  @override
  String get rivalTitle => 'Run along with';

  @override
  String get rivalLast => 'Your last run';

  @override
  String get rivalBest => 'Your best run of this length';

  @override
  String get rivalNone => 'Nobody';

  @override
  String get rivalNoneHint => 'Just run';

  @override
  String get rivalLastRun => 'your last run';

  @override
  String get rivalBestRun => 'your best run';

  @override
  String rivalAhead(String m, String day) {
    return '$m ahead of $day';
  }

  @override
  String rivalBehind(String m, String day) {
    return '$day is $m ahead';
  }

  @override
  String rivalDoneAhead(String distance, String time, String day) {
    return '$distance done, $time faster than $day';
  }

  @override
  String rivalDoneLevel(String distance, String day) {
    return '$distance done, the same time as $day';
  }

  @override
  String rivalDoneBehind(String distance, String time, String day) {
    return '$distance done. $day was $time faster';
  }

  @override
  String get rivalWait => 'Waiting for GPS';

  @override
  String rivalSaidAhead(int n, String day) {
    return '$n metres ahead of $day.';
  }

  @override
  String rivalSaidBehind(int n, String day) {
    return '$day is $n metres ahead.';
  }

  @override
  String rivalSaidAheadYd(int n, String day) {
    return '$n yards ahead of $day.';
  }

  @override
  String rivalSaidBehindYd(int n, String day) {
    return '$day is $n yards ahead.';
  }

  @override
  String rivalSaidLevel(String day) {
    return 'Level with $day.';
  }

  @override
  String get strengthNovice => 'Novice';

  @override
  String strengthNext(String level, String weight) {
    return '$level from about $weight estimated max';
  }

  @override
  String get strengthTop => 'The top level here. Nice and steady from now on.';

  @override
  String get strengthRough => 'A rough guide, not a grade.';

  @override
  String get stravaUpload => 'Open Strava upload page';

  @override
  String get stravaHow =>
      '1. Tap a workout below and save the file.\n2. Open the upload page and choose that file.\nRuns take their route along, lifting takes its sets.';

  @override
  String get heatRangeMonth => 'Month';

  @override
  String get helpPastQ => 'How do I log yesterday\'s workout?';

  @override
  String get helpPastA =>
      'Tap + at the bottom, then Yesterday or Other day. You can also tap any date on the Home calendar. Food, sleep, mood and weight work the same way.';

  @override
  String get helpOtherQ => 'I did a different workout than planned. What now?';

  @override
  String get helpOtherA =>
      'Just log what you did. Home shows the real workout, and offers to move the planned one to your next free day.';

  @override
  String get helpStravaQ => 'Can I send workouts to Strava?';

  @override
  String helpStravaA(String section, String row) {
    return 'Yes, by file: Settings › $section › “$row”. Strava has no free automatic link for small apps, so you upload the file on its website.';
  }

  @override
  String get tipsTitle => 'Tips and tour';

  @override
  String get tipsSearch => 'Search tips';

  @override
  String get tipsNone => 'No tip matches that.';

  @override
  String get tipsTourAgain => 'Show the tours again';

  @override
  String get tipsClose => 'Close tip';

  @override
  String get tipsNext => 'Next';

  @override
  String get tipsSkip => 'Skip';

  @override
  String get tipsGotIt => 'Got it';

  @override
  String get repTitle => 'My reports';

  @override
  String get repThen => 'Then';

  @override
  String get repNow => 'Now';

  @override
  String get repNoChange => 'No change';

  @override
  String repFaster(String pace) {
    return '$pace faster';
  }

  @override
  String repSlower(String pace) {
    return '$pace slower';
  }

  @override
  String repHeroWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'workouts', one: 'workout');
    return '$_temp0';
  }

  @override
  String repHeroHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours of training',
      one: '1 hour of training',
    );
    return '$_temp0';
  }

  @override
  String get repHeroRan => 'run';

  @override
  String repHeroRuns(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n runs', one: '1 run');
    return '$_temp0';
  }

  @override
  String repHeroFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'days with food logged',
      one: 'day with food logged',
    );
    return '$_temp0';
  }

  @override
  String repHeroMonths(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'months of logging',
      one: 'month of logging',
    );
    return '$_temp0';
  }

  @override
  String get repDaily => 'Day to day';

  @override
  String get repSeeAll => 'See all reports';

  @override
  String get repSetting => 'Progress reports';

  @override
  String get repSettingHint => 'When short look-backs appear on Home.';

  @override
  String get repWeekly => 'Every week';

  @override
  String get repMonthly => 'Every month';

  @override
  String get repMilestones => 'At 3, 6, 9 and 12 months, then yearly';

  @override
  String repWeekOf(String day) {
    return 'Week of $day';
  }

  @override
  String repMonthName(String month, String year) {
    return '$month $year';
  }

  @override
  String repMonthsName(int n) {
    return '$n months of logging';
  }

  @override
  String repYearsName(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n years of logging',
      one: '1 year of logging',
    );
    return '$_temp0';
  }

  @override
  String get repWorkouts => 'Workouts';

  @override
  String get repTime => 'Time';

  @override
  String get repActiveDays => 'Days you trained';

  @override
  String repMoreThanMonth(int n, String month) {
    return '$n more than $month';
  }

  @override
  String repFewerThanMonth(int n, String month) {
    return '$n fewer than $month';
  }

  @override
  String repSameAsMonth(String month) {
    return 'Same as $month';
  }

  @override
  String repTimeMore(String time, String month) {
    return '$time more than $month';
  }

  @override
  String repTimeLess(String time, String month) {
    return '$time less than $month';
  }

  @override
  String get repBest => 'Best improvement';

  @override
  String get repMuscles => 'Favourite muscles';

  @override
  String get repWeight => 'Weight';

  @override
  String get repRuns => 'Runs';

  @override
  String get repSleep => 'Sleep, on average';

  @override
  String get repInARow => 'Weeks in a row';

  @override
  String get repQuieterMonth => 'A quieter month. That happens, and what you did still counts.';

  @override
  String get repQuieter =>
      'The last weeks were quieter than the first. That happens, and what you did still counts.';

  @override
  String get repPerWeek => 'Workouts per week';

  @override
  String get repPerMonth => 'Workouts per month';

  @override
  String get repThenNow => 'Then and now';

  @override
  String repThenNowNote(int n) {
    return 'Your first $n days against your last $n days.';
  }

  @override
  String repFromTo(String from, String to) {
    return '$from to $to';
  }

  @override
  String get repLiftNote => 'Best single lift, estimated from your sets.';

  @override
  String get repPace => 'Running pace';

  @override
  String get repWeightLine => 'Body weight';

  @override
  String get repBalance => 'Sets per muscle';

  @override
  String get repMedals => 'Medals won';

  @override
  String get repFoodDays => 'Days with food logged';

  @override
  String get repHabit => 'Something that went together';

  @override
  String repHabitSleep(int rested, int short) {
    return 'You trained on $rested% of days after 7 hours of sleep or more, and on $short% after shorter nights. This does not show that one caused the other.';
  }

  @override
  String get repNext => 'One next step';

  @override
  String repNextKeep(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return 'Keep your rhythm. $_temp0 so far, and the next one is what counts.';
  }

  @override
  String get repNextTwo => 'Try two short workouts a week. Small and regular goes a long way.';

  @override
  String repNextMuscle(String muscle) {
    return 'Add a few sets for $muscle when you next train.';
  }

  @override
  String get repNextTry => 'When you feel ready, try one short workout.';

  @override
  String get repShare => 'Share picture';

  @override
  String get repStory => 'Watch the month story';

  @override
  String repPage(int n, int total) {
    return 'Page $n of $total';
  }

  @override
  String get repNextPage => 'Next page';

  @override
  String get tipsSkipAll => 'Skip all tours';

  @override
  String get tourNameHome => 'Home';

  @override
  String get tourNameFood => 'Food';

  @override
  String get tourNameAdd => 'The + button';

  @override
  String get tourNameProgress => 'Progress';

  @override
  String get tourNameProfile => 'Profile';

  @override
  String get tourFoodLogTitle => 'Search and log';

  @override
  String get tourFoodLogBody =>
      'Type what you ate and pick it from the list. Foods you use often are quick to find.';

  @override
  String get tourFoodMealsTitle => 'Meals and portions';

  @override
  String get tourFoodMealsBody => 'See each meal of the day. Tap a food to change how much you had.';

  @override
  String get tourFoodWaterTitle => 'Water';

  @override
  String get tourFoodWaterBody => 'Tap to add a glass and watch your day fill up.';

  @override
  String get tourFoodPlanTitle => 'My plan';

  @override
  String get tourFoodPlanBody =>
      'Get daily food aims that suit you, or set your own. Nothing changes until you say so.';

  @override
  String get tourAddDayTitle => 'Pick the day';

  @override
  String get tourAddDayBody => 'Log for today, yesterday or any earlier day.';

  @override
  String get tourAddWorkoutTitle => 'Workouts';

  @override
  String get tourAddWorkoutBody => 'Start today\'s workout, pick another one or note one you already did.';

  @override
  String get tourAddLogTitle => 'Quick logs';

  @override
  String get tourAddLogBody => 'Each tile adds one thing, like sleep, mood or weight, in a tap or two.';

  @override
  String get tourAddRunTitle => 'Runs and sports';

  @override
  String get tourAddRunBody => 'Start a run here. For an earlier day, add the run or sport you did.';

  @override
  String get tourProgressDaysTitle => 'Your training days';

  @override
  String get tourProgressDaysBody => 'Coloured days are days you trained. Tap one to see what you did.';

  @override
  String get tourProgressBodyTitle => 'Body map';

  @override
  String get tourProgressBodyBody => 'See which muscles got work lately and which are still waiting.';

  @override
  String get tourProgressRecordsTitle => 'Records';

  @override
  String get tourProgressRecordsBody =>
      'Your best lifts are kept here, so you can see yourself getting stronger.';

  @override
  String get tourProgressReportsTitle => 'My reports';

  @override
  String get tourProgressReportsBody =>
      'Short looks back at your weeks and months. Open or share one at any time.';

  @override
  String get tourProfileYouTitle => 'About you';

  @override
  String get tourProfileYouBody => 'Your name, picture and body facts. They help the app suggest better.';

  @override
  String get tourProfileMedalsTitle => 'Medals';

  @override
  String get tourProfileMedalsBody => 'The medals you win as you train and log are kept here.';

  @override
  String get tourProfileYearTitle => 'Your year';

  @override
  String get tourProfileYearBody => 'Your workouts this year, month by month.';

  @override
  String get tourProfileSettingsTitle => 'Settings and backups';

  @override
  String get tourProfileSettingsBody =>
      'Change units, look and reminders. Under Data you can save a backup and bring it back.';

  @override
  String tipsStep(int at, int total) {
    return '$at of $total';
  }

  @override
  String get textSizeXLarge => 'Extra large';

  @override
  String stickerLookN(int n) {
    return 'Look $n';
  }

  @override
  String get colorWhite => 'White';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorCream => 'Cream';

  @override
  String get colorOwn => 'Your own colour';

  @override
  String get stepHours => 'Hour';

  @override
  String get stepMinutes => 'Minutes';

  @override
  String stepLess(String what) {
    return 'Less $what';
  }

  @override
  String stepMore(String what) {
    return 'More $what';
  }

  @override
  String get partThisWeek => 'Sets per part, this week';

  @override
  String get partLast30 => 'Sets per part, last 30 days';

  @override
  String get keepTitle => 'Save your changes?';

  @override
  String get keepBody => 'Your change is not saved yet.';

  @override
  String get keepDrop => 'Throw away';

  @override
  String get keepWriting => 'Keep editing';

  @override
  String planShape(int n, int d) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    String _temp1 = intl.Intl.pluralLogic(
      d,
      locale: localeName,
      other: '$d days a week',
      one: '1 day a week',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String planWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n workouts', one: '1 workout');
    return '$_temp0';
  }

  @override
  String planNeeds(String list) {
    return 'You need: $list';
  }

  @override
  String restLess(int n) {
    return '$n seconds less rest';
  }

  @override
  String restMore(int n) {
    return '$n seconds more rest';
  }

  @override
  String get planRepsHint => '3 × 10 means 3 sets of 10 reps. Tap a move to see how it is done.';

  @override
  String planGoalTitle(int days) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return 'Make it $_temp0 a week?';
  }

  @override
  String planGoalBody(int days, int goal) {
    String _temp0 = intl.Intl.pluralLogic(days, locale: localeName, other: '$days days', one: '1 day');
    return 'This plan has $_temp0 a week. Your weekly goal is $goal now, so Home and Progress would show two numbers.';
  }

  @override
  String get planGoalYes => 'Change my goal';

  @override
  String planGoalNo(int goal) {
    return 'Keep $goal';
  }

  @override
  String get planNeedsNothing => 'You need no equipment.';

  @override
  String planLeftOut(String list) {
    return 'Left out, it needs equipment you do not have: $list';
  }

  @override
  String get equipPullUpBar => 'Pull-up bar';

  @override
  String get equipDipBars => 'Dip bars';

  @override
  String get equipBench => 'Bench or sturdy chair';

  @override
  String get planAdd => 'Add this plan';

  @override
  String repPassUsed(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Rest passes covered $n weeks',
      one: 'A rest pass covered 1 week',
    );
    return '$_temp0';
  }

  @override
  String get repCalm => 'Some weeks were calmer than others. What you did still counts.';

  @override
  String repNotFull(String month) {
    return '$month, not full yet';
  }

  @override
  String recapInKicker(String month) {
    return 'In $month you trained';
  }

  @override
  String recapFreshIn(String month) {
    return 'First time in $month';
  }

  @override
  String recapForgotIn(String month, String muscle) {
    return 'Left out in $month: $muscle';
  }

  @override
  String get bkForeignHint => 'Nothing was changed. Choose a file whose name starts with stridelift-backup.';

  @override
  String get bkNoSpace => 'There is not enough space on your phone';

  @override
  String get bkNoSpaceHint => 'Nothing was changed. Free some space, then try again.';

  @override
  String get importUnchanged => 'Nothing was changed. Try another file from your old app.';

  @override
  String get alarmKept => 'Your alarm sound was not changed. Try another file.';

  @override
  String get tipsNewTitle => 'What\'s new';

  @override
  String get tipsNewSub => 'Tap one to try it.';

  @override
  String get tipsTopicStart => 'Getting started';

  @override
  String get tipsTopicTrain => 'Training';

  @override
  String get tipsTopicFood => 'Food';

  @override
  String get tipsTopicBody => 'Progress and wellbeing';

  @override
  String get tipsTopicMore => 'More';

  @override
  String get tipFriendsTopTitle => 'Train with friends';

  @override
  String get tipFriendsTopBody =>
      'Join with Google and swap codes. Then your week is a friendly race, and you can share workouts.';

  @override
  String get tipGuidesTitle => 'Short guides, step by step';

  @override
  String get tipGuidesBody => 'From your first workout to sharing with friends. Each one takes a minute.';

  @override
  String get tipMyFeedTitle => 'Pictures straight to your feed';

  @override
  String get tipMyFeedBody => 'On a workout picture tap \"Share\", then \"My feed\".';

  @override
  String get tipPartFilterTitle => 'Only the lower back?';

  @override
  String get tipPartFilterBody => 'In Exercises tap a body area, then the part you want to train.';

  @override
  String get tipQuickTitle => 'Mix your day';

  @override
  String get tipQuickBody =>
      'Tap \"Change\" on Home and tick more than one: muscles, a run, a sport or cardio in the gym.';

  @override
  String get stpTitle => 'Step by step';

  @override
  String stpSteps(int n) {
    return '$n steps';
  }

  @override
  String get stpGo => 'Show me';

  @override
  String get stpCardTitle => 'New here?';

  @override
  String stpCardBody(int n) {
    return '$n short guides show you how';
  }

  @override
  String get stpFirst => 'Do your first workout';

  @override
  String get stpFirstSteps =>
      'On Home tap \"Start\" on the yellow card. If the app asks whether you trained before, \"Never\" gives you a few easy moves.\nDo the set, then tap the yellow button at the bottom. The rest clock starts by itself.\nChange reps and weight with plus and minus. Next time the app knows them.\nAt the end tap \"Finish\". Your workout is saved.';

  @override
  String get stpPlan => 'Change today\'s plan';

  @override
  String get stpPlanSteps =>
      'On Home tap \"Change\" on the yellow card.\nTick what you want. More than one is fine: legs, a muscle, a run or a sport.\nFor treadmill, bike or rower tap \"Cardio in the gym\".\nTap \"Use for today\". The rest of your week stays as it is.';

  @override
  String get stpFind => 'Find the right exercise';

  @override
  String get stpFindSteps =>
      'Scroll down on Home to \"More\" and open \"Exercises\".\nTap a body area such as \"Back\", then a part such as \"Lower back\".\nExercises made for it come first. Below are those that train it too.\nTap one to see how it is done. The star keeps it as a favourite.';

  @override
  String get stpMore => 'Get more out of a workout';

  @override
  String get stpMoreSteps =>
      'The line with the light bulb suggests your next weight. Tap it to see why.\nOn another machine than last time? Tap \"How to, swap\", then \"Machine\". Each machine keeps its own weights.\nTraining the same part again? The app names the part you left out and offers an exercise for it.\nLowered the weight in the middle of a set? Tap \"Went lighter\".';

  @override
  String get stpRun => 'Track a run';

  @override
  String get stpRunSteps =>
      'Tap the yellow plus button and choose a run, a walk or a ride.\nPress \"Start\" outdoors. Every kilometre is a stop on your line.\nPut the phone away. Runs and rides pause by themselves when you stop at a light.\nAt the end use \"Hold to finish\".';

  @override
  String get stpFood => 'Log a meal';

  @override
  String get stpFoodSteps =>
      'Open \"Food\" and tap the yellow button.\nType one food or the whole meal: 2 roti, 1 dal, curd.\nCheck the list, change an amount if needed, and add it.\nA packed food? Tap the barcode next to the search.';

  @override
  String get stpFriends => 'Train with friends';

  @override
  String get stpFriendsSteps =>
      'Tap the Friends button at the top of Home, then \"Join\".\nEnter your name, choose what friends may see, and tap \"Continue with Google\".\nOpen \"Friends and groups\", tap \"Add a friend\" and send your code to someone you know.\nA friend sent you a request? Tap \"Accept\". Now your week is a race.';

  @override
  String get stpFeed => 'Share a workout';

  @override
  String get stpFeedSteps =>
      'After a workout tap \"Share with friends\", or \"New post\" on the Friends page.\nAdd a few words or a photo. Only friends you accepted see it, for 30 days.\nA picture of your workout fits too: tap \"Share\" under it, then \"My feed\".\nTap \"Clap\" to cheer for a friend.';

  @override
  String get stpScore => 'Read your ready score';

  @override
  String get stpScoreSteps =>
      'Log how you slept and how you feel. Both are on Home.\nThe number at the top of Home says how ready you are to train.\nTap it to see what makes it up.\nOn a tired day the app suggests less. Starting as planned is always possible.';

  @override
  String get stpSafe => 'Keep your data safe';

  @override
  String get stpSafeSteps =>
      'Open your profile, then the settings, then \"Data & backup\".\nTap \"Connect Google Drive\" and choose your account. A copy is made every day.\nCopies also stay on your phone in the folder Documents, StrideLift.\nNew phone? Install the app and tap \"Used StrideLift before? Bring my data back\" on the first page.';

  @override
  String get helpTipsQ => 'Can I see the tips and tour again?';

  @override
  String get helpTipsA => 'Yes. Tips and tour lists every tip and can replay the first tour.';

  @override
  String get tipCalendarTitle => 'Your week';

  @override
  String get tipCalendarBody =>
      'Blue is lifting, yellow is running. Tap a day to look back or add something, or This week for the whole month.';

  @override
  String get tipTodayTitle => 'Today\'s plan';

  @override
  String get tipTodayBody => 'Start today\'s workout here. You can also change it to something else.';

  @override
  String get tipLogTitle => 'Log in one tap';

  @override
  String get tipLogBody =>
      'What fits this time of day comes first. Sleep, mood, weight and sport are the small buttons.';

  @override
  String get tipAddTitle => 'The + button';

  @override
  String get tipAddBody => 'Start a workout or a run, or log something for yesterday or another day.';

  @override
  String get tipFoodTabTitle => 'Food';

  @override
  String get tipFoodTabBody => 'Add your meals and see your total for the day.';

  @override
  String get tipFoodTitle => 'Log food by name';

  @override
  String get tipFoodBody =>
      'Tap the yellow button and type what you ate, one food or the whole meal: 2 roti, 1 dal.';

  @override
  String get tipProgressTitle => 'Look back any time';

  @override
  String get tipProgressBody =>
      'Your workouts add up here. Check this page weekly to see how far you have come.';

  @override
  String get tipRunTitle => 'With or without GPS';

  @override
  String get tipRunBody => 'Press start outdoors to track distance and pace, or log a sport by hand.';

  @override
  String get tipRoutinesTitle => 'A routine for your usual workout';

  @override
  String get tipRoutinesBody => 'Put the exercises you do often in one list and start them in one tap.';

  @override
  String get tipSplitTitle => 'Plan your week';

  @override
  String get tipSplitBody => 'Tap any day in My week to change its muscles, cardio or sport.';

  @override
  String get tipExercisesTitle => 'Not sure how to do one?';

  @override
  String get tipExercisesBody => 'Open any exercise to see the steps and the muscles it works.';

  @override
  String get tipSleepTitle => 'Sleep and mood';

  @override
  String get tipSleepBody => 'Log last night and how you feel. After a few days you will see patterns.';

  @override
  String get tipPastTitle => 'Log any day';

  @override
  String get tipPastBody => 'Forgot something? Tap +, then Yesterday or Other day.';

  @override
  String get tipMoveTitle => 'Did a different workout?';

  @override
  String get tipMoveBody => 'Log it, then use Move on today\'s card to keep the planned one for a free day.';

  @override
  String get tipWarmTitle => 'Warm up and cool down';

  @override
  String get tipPlanTitle => 'Calories made for you';

  @override
  String get tipPlanBody => 'Answer a few questions and get a daily target that fits your goal.';

  @override
  String get tipNudgeTitle => 'A nudge when you want one';

  @override
  String get tipNudgeBody => 'Choose how often you get a kind message. Settings, then Alerts.';

  @override
  String get tipRunPhotoTitle => 'Photos on the run';

  @override
  String get tipRunPhotoBody =>
      'Tap the camera while you record. The photos stay with that run and in your profile.';

  @override
  String get tipMedalsTitle => '60 new medals';

  @override
  String get tipMedalsBody => 'See which three you are closest to.';

  @override
  String get tipHealthTitle => 'Connect your health apps';

  @override
  String get tipHealthBody =>
      'Bring in steps, sleep and workouts from Samsung Health and others. Open Run & sports to connect.';

  @override
  String get tipFirstTitle => 'New to training?';

  @override
  String get tipFirstBody => 'Press Start and answer \"Never\". You get five easy moves without equipment.';

  @override
  String get tipThaliTitle => 'Log a whole thali at once';

  @override
  String get tipThaliBody => 'Search a food, count pieces or katoris, then keep adding until you press Done.';

  @override
  String get tipWeekTitle => 'One page for your week';

  @override
  String get tipWeekBody => 'My week shows what each day holds. Tap a day to change it.';

  @override
  String get tipRunPlanTitle => 'From couch to 5 km and beyond';

  @override
  String get tipRunPlanBody => 'Pick a running plan and your runs appear on Home, next to your workouts.';

  @override
  String get tipChallengeTitle => 'Small challenges';

  @override
  String get tipChallengeBody => 'Three goals a month that fit you, or make your own.';

  @override
  String get tipTimeTitle => 'Short on time?';

  @override
  String get tipTimeBody => 'Choose 20, 40 or 60 minutes and get a workout that fits.';

  @override
  String get tipHintTitle => 'What to lift next';

  @override
  String get tipHintBody =>
      'Start an exercise you did before. The app suggests the next weight and tells you why.';

  @override
  String get tipLighterTitle => 'Went lighter?';

  @override
  String get tipLighterBody =>
      'Lowered the weight in the middle of a set? Tap \"Went lighter\" and add it to the same set.';

  @override
  String get tipSafeTitle => 'Your data is safe';

  @override
  String get tipSafeBody =>
      'The app keeps copies in the folder Documents, StrideLift. They stay when you remove the app.';

  @override
  String get tipPartsTitle => 'Which part is missing?';

  @override
  String get tipPartsBody => 'Tap a muscle on the map to see the sets for each part of it.';

  @override
  String get tipReportsTitle => 'Look back at your progress';

  @override
  String get tipReportsBody =>
      'A report comes every week and month, and after 3, 6, 9 and 12 months. All of them are here.';

  @override
  String get tipSpiceTitle => 'Spices in one tap';

  @override
  String get tipSpiceBody => 'Create your own dish and tap the spices you used. Tap again for more.';

  @override
  String get tipLineTitle => 'Type the whole meal';

  @override
  String get tipLineBody =>
      'Write or say \"2 roti, 1 katori dal, curd\" in the food search, check the list and log it.';

  @override
  String get tipScanTitle => 'Scan a pack';

  @override
  String get tipScanBody =>
      'Tap the yellow button on Food, then the barcode next to the search, and hold the bars in the frame.';

  @override
  String get tipMealWayTitle => 'Your meal, your way';

  @override
  String get tipMealWayBody =>
      'Tap a saved meal and change any amount. It counts just for today, unless you say more.';

  @override
  String get tipBarTitle => 'The bar counts too';

  @override
  String get tipBarBody => 'Tap the line under your set to choose your bar, or type only the plates.';

  @override
  String get tipFastDayTitle => 'Fasting on Mondays or Ekadashi?';

  @override
  String get tipFastDayBody =>
      'Set it once under Food, three dots, Fasting today. Then nobody asks about missing meals.';

  @override
  String get tipNapTitle => 'Napped today?';

  @override
  String get tipNapBody => 'Open Sleep & mood and tap Add a nap. It counts toward your hours.';

  @override
  String get tipFlowTitle => 'One start, then all in a row';

  @override
  String get tipFlowBody =>
      'Start leads you through warm-up, workout and cool-down. Skip any part with one tap.';

  @override
  String get tipDrawTitle => 'New exercise drawings';

  @override
  String get tipFriendsTitle => 'Train with friends';

  @override
  String get tipFriendsBody =>
      'Join with Google and swap codes with a friend. Then you see each other\'s week on one leaderboard, can cheer, chat and start a group.';

  @override
  String get tipRaceTitle => 'Your week as a race';

  @override
  String get tipRaceBody =>
      'Friends has its own place on Home. Share a workout or a photo, clap for others, and send a ready invitation on WhatsApp.';

  @override
  String get tipColoursTitle => 'Yellow works most, blue helps';

  @override
  String get tipColoursBody =>
      'The drawings now use the colours of the body picture. Tap one to see it large.';

  @override
  String get tipMealInsideTitle => 'Add a food to a saved meal';

  @override
  String get tipMealInsideBody =>
      'Same meal with something extra? Tap Add a food inside it. Your saved meal stays as it is.';

  @override
  String get tipDrawBody => 'A man or a woman shows each move smoothly, with the working muscle in colour.';

  @override
  String get tipUsualTitle => 'Your usual workout is ready';

  @override
  String get tipUsualBody =>
      'Start a muscle day and your own exercises are there. Tap Suggested for new ideas.';

  @override
  String get tipMachineTitle => 'Other cable machine?';

  @override
  String get tipMachineBody =>
      'Tap \"How to, swap\", then \"Machine\" and give it a name. Each machine keeps its own weights.';

  @override
  String get tipMapTitle => 'See your streets';

  @override
  String get tipMapBody => 'Your runs and rides can show a street map behind your line.';

  @override
  String get tipRacesTitle => 'Train for a race';

  @override
  String get tipRacesBody =>
      'From your first 5 km to a marathon, Hyrox or a triathlon. Pick a race and see what it asks for.';

  @override
  String get tipBodyPartsTitle => 'Which part works?';

  @override
  String get tipBodyPartsBody =>
      'Tap the body on an exercise page to see the upper, middle or lower chest and more.';

  @override
  String get tipReadyTitle => 'Your ready score';

  @override
  String get tipReadyBody => 'One number each morning from sleep, mood and rest. Tap it to see why.';

  @override
  String get tipFacesTitle => 'Five faces, five questions';

  @override
  String get tipFacesBody => 'Pick how you slept or feel. Each face asks something that fits.';

  @override
  String get tipMissionsTitle => 'Three for this week';

  @override
  String get tipMissionsBody => 'Three small missions, made from what is missing. They tick by themselves.';

  @override
  String get tipPauseTitle => 'Stopping at lights?';

  @override
  String get tipPauseBody =>
      'The clock of a run or ride pauses by itself when you stand still. Walks can do it too.';

  @override
  String get startMusclesPast => 'What did you train?';

  @override
  String sleepHcGot(String from, String to) {
    return 'Last night came from Health Connect, $from to $to.';
  }

  @override
  String sleepHcGotDay(String from, String to) {
    return 'From Health Connect, $from to $to.';
  }

  @override
  String sleepHcTyped(String from, String to) {
    return 'You typed this night. Health Connect says $from to $to.';
  }

  @override
  String get sleepHcUse => 'Use these times';

  @override
  String get sleepHcNotYet => 'Last night is not in Health Connect yet.';

  @override
  String sleepHcSince(String date) {
    return 'Nothing from Health Connect since $date.';
  }

  @override
  String get sleepHcNothing => 'Health Connect has shared no sleep yet.';

  @override
  String sleepHcShort(String time) {
    return 'Health Connect has only $time of short sleep for today, not a night.';
  }

  @override
  String get sleepHcNotAllowed => 'StrideLift is not allowed to read your sleep from Health Connect.';

  @override
  String get sleepHcAllow => 'Allow sleep';

  @override
  String get sleepHcOff => 'Sleep from Health Connect is switched off.';

  @override
  String get sleepHcOn => 'Switch on';

  @override
  String get sleepHcFailed => 'Health Connect could not be read.';

  @override
  String get sleepHcCheck => 'Check again';

  @override
  String get sleepHcChecking => 'Checking…';

  @override
  String get sleepHcSamsung =>
      'In Samsung Health: Settings, Health Connect, allow Sleep. Open Samsung Health once in the morning so that it syncs your watch.';

  @override
  String get sleepHcOther => 'Open the app that records your sleep once, then check again.';

  @override
  String get ygTitle => 'Yoga';

  @override
  String get ygSub => 'Guided flows with pictures. A voice names each pose.';

  @override
  String get ygSun => 'Sun salutation';

  @override
  String get ygSunWhy => 'Surya Namaskar, 12 steps, one breath each';

  @override
  String get ygMorning => 'Wake up';

  @override
  String get ygMorningWhy => 'Gentle, for a stiff back';

  @override
  String get ygStrong => 'Strength';

  @override
  String get ygStrongWhy => 'Legs, core and shoulders';

  @override
  String get ygLifting => 'After lifting';

  @override
  String get ygLiftingWhy => 'Hips, back and shoulders';

  @override
  String get ygRun => 'After a run';

  @override
  String get ygRunWhy => 'Calves, hamstrings and hips';

  @override
  String get ygBalance => 'Balance';

  @override
  String get ygBalanceWhy => 'Steady ankles and a calm head';

  @override
  String get ygSleep => 'Before sleep';

  @override
  String get ygSleepWhy => 'Slow, mostly on the floor';

  @override
  String get ygPlank => 'High plank';

  @override
  String ygRounds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rounds', one: '1 round');
    return '$_temp0';
  }

  @override
  String get ygRoundHint => 'One round is the flow on both sides: about 2 minutes.';

  @override
  String get ygVoice => 'Say the poses';

  @override
  String get ygVoiceHint => 'So you do not have to look at the phone';

  @override
  String get ygPoses => 'Poses';

  @override
  String get ygPosesHint => 'Tap a pose to see how it works.';

  @override
  String get ygCarefulTitle => 'Before you start';

  @override
  String get ygCareful =>
      'Use a mat. Stretch until you feel it, never into pain.\nGlaucoma, high blood pressure, or a neck or back injury? Leave out poses with the head down and ask your doctor first.';

  @override
  String get ygExpecting =>
      'You said you are pregnant, so flows on the belly or flat on the back are hidden. A prenatal class is the safer choice.';

  @override
  String ygNext(String pose) {
    return 'Next: $pose';
  }

  @override
  String get ygLast => 'Last pose';

  @override
  String get ygPause => 'Pause';

  @override
  String get ygGo => 'Continue';

  @override
  String get ygBack => 'Pose before';

  @override
  String get ygSkip => 'Next pose';

  @override
  String get ygSaved => 'Saved in your history';

  @override
  String get ygGuided => 'Follow a guided flow';

  @override
  String get ygCuePrayer => 'Stand tall, palms together.';

  @override
  String get ygCueRaised => 'Reach up and lift your chest.';

  @override
  String get ygCueFold => 'Fold from the hips. Bent knees are fine.';

  @override
  String get ygCueLunge => 'One foot back, back knee down, chest up.';

  @override
  String get ygCueRightBack => 'Step the right leg back, knee down.';

  @override
  String get ygCueLeftBack => 'Step the left leg back, knee down.';

  @override
  String get ygCueRightFront => 'Right foot forward, left knee down.';

  @override
  String get ygCueLeftFront => 'Left foot forward, right knee down.';

  @override
  String get ygCuePlank => 'Hands under the shoulders, one straight line.';

  @override
  String get ygCueEight => 'Knees, chest and chin down, hips stay up.';

  @override
  String get ygCueCobra => 'Lift your chest, elbows close, hips on the floor.';

  @override
  String get ygCueDog => 'Hips up and back. Bent knees are fine.';

  @override
  String get ygCueWarrior => 'Front knee over the ankle, arms wide.';

  @override
  String get ygCueTriangle => 'Legs straight, one hand down, the other up.';

  @override
  String get ygCueTree => 'Foot on the calf or thigh, never on the knee.';

  @override
  String get ygCueChair => 'Sit back, arms up, weight on your heels.';

  @override
  String get ygCueCorpse => 'Lie still and let the floor carry you.';

  @override
  String get ygCueCat => 'Breathe in: belly down. Breathe out: round your back.';

  @override
  String get ygCueChild => 'Hips to your heels, forehead down.';

  @override
  String get ygCueButterfly => 'Soles together, let your knees sink.';

  @override
  String get ygCueSeated => 'Long back, fold forward, soft knees.';

  @override
  String get ygCueBridge => 'Feet close to you, lift your hips.';

  @override
  String get stpCalm => 'Breathe and do yoga';

  @override
  String get stpCalmSteps =>
      'Open \"More\" on Home, then \"Breathing\" or \"Yoga\".\nPick one. The circle shows when to breathe in and out.\nIn yoga a picture shows the pose and a voice says its name.\nAfter a flow it stands in your history. You can stop at any time.';

  @override
  String get tipBreathTitle => 'Breathe with the app';

  @override
  String get tipBreathBody =>
      'Before a set, after a workout, to calm down or for mindfulness. 13 exercises, with soft tones if you like.';

  @override
  String get tipCueTitle => 'When to breathe out';

  @override
  String get tipCueBody => 'Every exercise now says how to breathe. Open one and look for the wind sign.';

  @override
  String get tipYogaTitle => 'Guided yoga';

  @override
  String get tipYogaBody =>
      'Seven flows, from the sun salutation to one before sleep. With pictures, and a voice that names each pose.';
}
