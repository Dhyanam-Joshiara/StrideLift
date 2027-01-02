// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get languageName => 'Deutsch';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% gegenüber dem letzten Monat';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Level $level · $streak';
  }

  @override
  String get save => 'SPEICHERN';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get cancelCaps => 'ABBRECHEN';

  @override
  String get deleteCaps => 'LÖSCHEN';

  @override
  String get done => 'FERTIG';

  @override
  String get set => 'Speichern';

  @override
  String get home => 'START';

  @override
  String get progress => 'FORTSCHRITT';

  @override
  String get exercises => 'ÜBUNGEN';

  @override
  String get settings => 'EINSTELLUNGEN';

  @override
  String get today => 'HEUTE';

  @override
  String get thisWeek => 'DIESE WOCHE';

  @override
  String get recommended => 'EMPFOHLEN';

  @override
  String get goal => 'ZIEL';

  @override
  String get volume => 'VOLUMEN';

  @override
  String get setsToday => 'SÄTZE HEUTE';

  @override
  String get prs => 'PRs';

  @override
  String get todaysFocus => 'HEUTIGER FOKUS';

  @override
  String get todaysRoutine => 'HEUTIGES TRAINING';

  @override
  String get startWorkout => 'TRAINING STARTEN';

  @override
  String get routines => 'TRAININGSPLÄNE';

  @override
  String get tools => 'WERKZEUGE';

  @override
  String get firstSessionHint => 'Wähle deine Muskeln und protokolliere dein erstes Training';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Übungen', one: '$n Übung');
    return '$_temp0';
  }

  @override
  String get pushDay => 'DRÜCKEN';

  @override
  String get pullDay => 'ZIEHEN';

  @override
  String get legDay => 'BEINE';

  @override
  String get pushFocus => 'Brust · Schultern · Trizeps';

  @override
  String get pullFocus => 'Rücken · Bizeps · Trapez';

  @override
  String get legFocus => 'Quadrizeps · Beinbeuger · Gesäß';

  @override
  String get train => 'TRAINIEREN';

  @override
  String get step1 => 'SCHRITT 1 VON 2';

  @override
  String get step2 => 'SCHRITT 2 VON 2';

  @override
  String get chooseFocus => 'WÄHLE DEINEN FOKUS';

  @override
  String get buildSession => 'TRAINING ZUSAMMENSTELLEN';

  @override
  String get tapMuscles => 'Tippe auf die Muskeln, die du trainieren möchtest, vorne und hinten.';

  @override
  String get continueBtn => 'WEITER';

  @override
  String get nothingForFocus => 'Noch nichts für diesen Fokus';

  @override
  String get goBackPick => 'Gehe zurück und wähle einen Muskel mit Übungen in deiner Bibliothek.';

  @override
  String pickedHint(int n) {
    return 'Wir haben ein Training für dich ausgewählt. Tippe, um eine der $n Übungen hinzuzufügen oder zu entfernen.';
  }

  @override
  String get pickAnExercise => 'WÄHLE EINE ÜBUNG';

  @override
  String get searchAllExercises => 'Übung suchen…';

  @override
  String get noExercisesMatch => 'Keine passenden Übungen';

  @override
  String get createItInstead => 'Stattdessen eigene Übung erstellen';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ÜBUNGEN', one: '$n ÜBUNG');
    return 'START · $_temp0';
  }

  @override
  String get inProgress => 'IM GANG';

  @override
  String get paused => 'PAUSIERT';

  @override
  String get last => 'LETZTES';

  @override
  String get rest => 'PAUSE';

  @override
  String get skip => 'ÜBERSPRINGEN';

  @override
  String get addSet => '+ SATZ HINZUFÜGEN';

  @override
  String get finishSession => 'TRAINING BEENDEN';

  @override
  String get setDone => 'SATZ ERLEDIGT';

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
  String get nextExercise => 'NÄCHSTE ÜBUNG';

  @override
  String get dropExerciseAction => 'Übung entfernen';

  @override
  String get restOff => 'Aus';

  @override
  String get miniRest => 'Pause bei Rest-Pause und Cluster';

  @override
  String get miniRestHint => 'Vor Rest-Pause- oder Cluster-Sätzen';

  @override
  String get gymPass => 'Studio-Pass';

  @override
  String get gymPassEmpty => 'Speichere hier den Code deines Studios und komm ohne Karte rein';

  @override
  String get gymPassAdd => 'Pass hinzufügen';

  @override
  String get gymPassScan => 'Code fotografieren';

  @override
  String get gymPassScanHint => 'Mit der Handykamera';

  @override
  String get gymPassPhoto => 'Aus einem Foto oder Screenshot';

  @override
  String get gymPassPhotoHint => 'Zum Beispiel ein Screenshot aus der App deines Studios';

  @override
  String get gymPassType => 'Nummer eintippen';

  @override
  String get gymPassTypeHint => 'Für Strichcodes: die Nummer darunter';

  @override
  String get gymPassNotFound => 'Kein QR-Code auf dem Bild. Versuch ein schärferes oder tipp die Nummer ein.';

  @override
  String get gymPassName => 'Name des Studios';

  @override
  String get gymPassDefaultName => 'Mein Studio';

  @override
  String get gymPassCode => 'Code';

  @override
  String get gymPassFormat => 'Code-Typ';

  @override
  String get gymPassInvalid => 'Diese Nummer passt nicht zu diesem Code-Typ';

  @override
  String get gymPassShowHint => 'Halt es an den Scanner. Die Helligkeit geht von selbst hoch.';

  @override
  String get gymPassDeleted => 'Pass gelöscht';

  @override
  String get gymPassEdit => 'Pass bearbeiten';

  @override
  String get gymPassShow => 'Am Eingang zeigen';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Farbe';

  @override
  String get gymPassRescan => 'Code neu einlesen';

  @override
  String get gymPassReading => 'Code wird gelesen…';

  @override
  String get gymPassSettingHint => 'Deine Gymkarte im Profil';

  @override
  String get gymPassMember => 'Mitglied';

  @override
  String get widgetHintActivity => 'Deine Karte der Trainingstage';

  @override
  String get widgetHintStats => 'Serie, Volumen und Einheiten dieser Woche';

  @override
  String get widgetHintBody => 'Die Muskeln, die du trainiert hast';

  @override
  String get widgetHintToday => 'Auf einen Blick: Hast du heute trainiert?';

  @override
  String get widgetHintWeek => 'Dein Wochenplan, Tag für Tag';

  @override
  String get supportHintBug => 'Sag mir auf GitHub, was kaputt ist';

  @override
  String get supportHintFeature => 'Schlag eine Idee für die App vor';

  @override
  String get supportHintStar => 'Hilft, dass mehr Leute sie finden';

  @override
  String get supportHintCoffee => 'Unterstützt die Entwicklung. Gratis und ohne Werbung';

  @override
  String get bodyweightNoteHint => 'Notiz hinzufügen: wie du dich fühlst, was du ausprobierst… (optional)';

  @override
  String exerciseUnitSwitch(String unit) {
    return '$unit für diese Übung verwenden';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'WIEDERHOLUNGEN';

  @override
  String weightCol(String unit) {
    return 'GEWICHT ($unit)';
  }

  @override
  String get repsTitle => 'WIEDERHOLUNGEN';

  @override
  String weightTitle(String unit) {
    return 'GEWICHT ($unit)';
  }

  @override
  String get sessionComplete => 'TRAINING GESPEICHERT';

  @override
  String get finishHeadlinePr => 'Neuer persönlicher Rekord';

  @override
  String get finishHeadlineGoal => 'Wochenziel erreicht';

  @override
  String get finishHeadlineStreak => 'Serie bleibt bestehen';

  @override
  String get finishHeadlineDefault => 'Ein weiteres Training geschafft';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs exercises',
      one: 'an exercise',
    );
    return 'Du hast mehr geschafft als jemals in $_temp0. Es wurde zu deinen Rekorden hinzugefügt.';
  }

  @override
  String get finishBodyGoal => 'Du hast diese Woche die geplanten Trainings absolviert.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak Tage am Stück. Der schwierige Teil ist nicht aufzuhören.';
  }

  @override
  String get finishBodyDefault => 'Protokolliert und gezählt. Beständigkeit bewegt die Zahlen.';

  @override
  String get vsLastTime => 'IM VERGLEICH ZUM LETZTEN MAL';

  @override
  String get firstTime => 'Zum ersten Mal protokolliert';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n neue Rekorde',
      one: '$n neuer Rekord',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DAUER';

  @override
  String get setsCaps => 'SÄTZE';

  @override
  String exerciseXofY(int i, int n) {
    return 'ÜBUNG $i VON $n';
  }

  @override
  String get decrease => 'Verringern';

  @override
  String get increase => 'Erhöhen';

  @override
  String markSet(int n) {
    return 'Markiere Satz $n als erledigt';
  }

  @override
  String get pauseWorkout => 'Training pausieren';

  @override
  String get resumeWorkout => 'Training fortsetzen';

  @override
  String get discardTitle => 'Training verwerfen?';

  @override
  String get discardBody => 'Deine Sätze aus diesem Training gehen verloren.';

  @override
  String get keepTraining => 'Weiter trainieren';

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
  String get discard => 'Verwerfen';

  @override
  String get notifRestChannel => 'Pausentimer';

  @override
  String get notifRestChannelWhy => 'Informiert dich, wenn deine Satzpause vorbei ist';

  @override
  String get notifAlertChannel => 'Pausentimer (Hinweis)';

  @override
  String get notifAlertChannelWhy => 'Zeigt sofort einen Hinweis, wenn deine Pause vorbei ist';

  @override
  String get restOverTitle => 'Pause vorbei';

  @override
  String get restOverBody => 'Weiter gehts, der nächste Satz wartet.';

  @override
  String get allTimeSessions => 'TRAININGS';

  @override
  String get allTimeTime => 'ZEIT';

  @override
  String get allTimeSets => 'SÄTZE';

  @override
  String get consistency => 'KONTINUITÄT';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings protokolliert',
      one: '$n Training protokolliert',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    return '$n-Tage-Serie';
  }

  @override
  String get bodyweight => 'KÖRPERGEWICHT';

  @override
  String get logBodyweight => 'KÖRPERGEWICHT PROTOKOLLIEREN';

  @override
  String get trackWeight => 'Verfolge dein Gewicht über die Zeit';

  @override
  String get muscleMap => 'MUSKELKARTE';

  @override
  String get bodyMap => 'Körperkarte';

  @override
  String get days7 => '7T';

  @override
  String get days30 => '30T';

  @override
  String get days90 => '90T';

  @override
  String get days365 => '1J';

  @override
  String get daysAll => 'Alle';

  @override
  String get weeklyAvgTitle => 'Wochendurchschnitt';

  @override
  String weekOfDate(String date) {
    return 'Woche vom $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change in diesem Zeitraum';
  }

  @override
  String get heatLow => 'Unberührt';

  @override
  String get heatHigh => 'Volles Volumen';

  @override
  String get muscleMapEmpty => 'Protokolliere ein Training und deine Körperkarte beginnt hier aufzuleuchten.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Tippe auf einen Muskel, um zu sehen, was er abbekommen hat.';

  @override
  String muscleMapBehind(String names) {
    return 'Im Rückstand: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% des Ziels';
  }

  @override
  String get muscleSplit => 'MUSKELVERTEILUNG';

  @override
  String get personalRecords => 'PERSÖNLICHE REKORDE';

  @override
  String get strength1rm => 'KRAFT · GESCH. 1RM';

  @override
  String get strengthEmpty => 'Protokolliere eine Übung zweimal und ihre Kraftkurve erscheint hier.';

  @override
  String oneRmEst(String w) {
    return 'Gesch. 1RM $w';
  }

  @override
  String get restDayShort => 'Ruhetag';

  @override
  String get restDay => 'Ruhetag, nichts protokolliert.';

  @override
  String get delete => 'Löschen';

  @override
  String get deleteEntry => 'Diesen Eintrag löschen?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" wird von diesem Tag sowie aus deinen Rekorden und Diagrammen entfernt.';
  }

  @override
  String get bodyweightHistory => 'VERLAUF';

  @override
  String get exercisesCaps => 'ÜBUNGEN';

  @override
  String get timeCaps => 'ZEIT';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Übungen in deiner Bibliothek',
      one: '$n Übung in deiner Bibliothek',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Übungen suchen';

  @override
  String get muscleFilter => 'MUSKEL';

  @override
  String get levelFilter => 'STUFE';

  @override
  String get kindLabel => 'ART';

  @override
  String get kindStrength => 'Kraft';

  @override
  String get kindCalisthenics => 'Calisthenics';

  @override
  String get kindCardio => 'Kardio';

  @override
  String get kindStretch => 'Dehnen';

  @override
  String get newExercise => 'NEUE ÜBUNG';

  @override
  String get exerciseName => 'Übungsname';

  @override
  String get equipmentLabel => 'AUSRÜSTUNG';

  @override
  String get addExercise => 'ÜBUNG HINZUFÜGEN';

  @override
  String get advanced => 'ERWEITERT';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Medien hinzufügen';

  @override
  String get mediaHint => 'Bild, GIF oder Video';

  @override
  String get changeMedia => 'Ändern';

  @override
  String get videoSelected => 'Video ausgewählt';

  @override
  String get favouritesOnly => 'Favoriten';

  @override
  String get noFavouritesYet => 'Noch keine Favoriten';

  @override
  String get noFavouritesHint => 'Tippe auf den Stern einer Übung, um sie hier zu speichern.';

  @override
  String get clearFilters => 'Filter löschen';

  @override
  String get quickAddAmount => 'Wie viel du hattest';

  @override
  String get homeCardsTitle => 'Karten auf Start';

  @override
  String get homeCardsHint => 'Was du einschaltest, erscheint auf Start';

  @override
  String get homeCardFocus => 'Heute';

  @override
  String get homeCardSteps => 'Schritte';

  @override
  String get homeCardWeek => 'Diese Woche';

  @override
  String get homeCardRoutines => 'Routinen';

  @override
  String get homeCardRecommended => 'Vorschläge';

  @override
  String get textSizeSetting => 'Textgröße';

  @override
  String get textSizeSmall => 'Klein';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Groß';

  @override
  String get textSizeHint => 'Zusätzlich zur Textgröße deines Handys';

  @override
  String get calmMotionSetting => 'Animationen reduzieren';

  @override
  String get calmMotionHint => 'Bildschirme erscheinen ohne Einblenden';

  @override
  String get dishArchive => 'Archivieren';

  @override
  String get dishUnarchive => 'Wiederherstellen';

  @override
  String get dishArchivedToast => 'Gericht archiviert';

  @override
  String get filterShowLabel => 'Zeigen';

  @override
  String get noExercisesFound => 'Keine Übungen gefunden';

  @override
  String get noExercisesHint => 'Versuche eine andere Suche oder lösche deine Filter.';

  @override
  String get personalRecord => 'PERSÖNLICHER REKORD';

  @override
  String get history => 'VERLAUF';

  @override
  String get noHistory =>
      'Noch keine Trainings protokolliert. Trainiere diese Übung, um einen Verlauf aufzubauen.';

  @override
  String get notes => 'NOTIZEN';

  @override
  String get notePlaceholder => 'Hinweise, Aufbau, wie es sich angefühlt hat…';

  @override
  String notHere(String gear, String place) {
    return 'Kein $gear bei $place';
  }

  @override
  String get notHereWhy => 'Ersetze es gegen etwas aus, das du heute tatsächlich belasten kannst.';

  @override
  String get altHere => 'DAS KANNST DU HIER MACHEN';

  @override
  String get places => 'MEINE ORTE';

  @override
  String get placesHint =>
      'Gib an, was du an jedem Ort hast, und die Bibliothek zeigt nur Übungen, die du dort machen kannst.';

  @override
  String get placeAll => 'Überall';

  @override
  String get placeNew => 'Neuer Ort';

  @override
  String get placeNamePlaceholder => 'Zuhause, Fitnessstudio, Park…';

  @override
  String get placeGearLabel => 'WAS IST VORHANDEN';

  @override
  String placeExercises(int n) {
    return '$n Übungen hier';
  }

  @override
  String get placeEmptyTitle => 'Trainiere, wo immer du auch bist';

  @override
  String get placeEmptyBody =>
      'Ein Ort enthält die Ausrüstung, die du dort hast. Wähle einen zum Starten und bearbeite ihn später.';

  @override
  String get placeDeleteTitle => 'Ort löschen';

  @override
  String get placeDeleteBody => 'Nur der Ort wird gelöscht. Deine Übungen und Trainings bleiben erhalten.';

  @override
  String get placeGym => 'Fitnessstudio';

  @override
  String get placeHome => 'Zuhause';

  @override
  String get placeOutdoors => 'Draußen';

  @override
  String get placeFilterLabel => 'ORT';

  @override
  String get noGearOnly => 'Keine Ausrüstung';

  @override
  String placeActive(String name) {
    return 'Training bei $name';
  }

  @override
  String get journal => 'PROTOKOLL';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Notizen',
      one: '1 Notiz',
      zero: 'Keine Notizen',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Notiz';

  @override
  String get noteKindPlan => 'Plan';

  @override
  String get noteKindDone => 'Erfolg';

  @override
  String get noteKindPain => 'Beschwerde';

  @override
  String get noteFilterAll => 'Alle';

  @override
  String get newNote => 'Neue Notiz';

  @override
  String get editNote => 'Notiz bearbeiten';

  @override
  String get addNote => 'NOTIZ HINZUFÜGEN';

  @override
  String get noteEmptyTitle => 'Noch nichts geschrieben';

  @override
  String get noteEmptyBody =>
      'Hinweise, Pläne fürs nächste Mal, wie sich ein Training angefühlt hat. Mit Fotos oder Video, wenn du möchtest.';

  @override
  String get noteNoneForExercise => 'Noch keine Notizen für diese Übung.';

  @override
  String get noteKindLabel => 'TYP';

  @override
  String get noteTextLabel => 'NOTIZ';

  @override
  String get noteDateLabel => 'DATUM';

  @override
  String get noteExerciseLabel => 'ÜBUNG';

  @override
  String get noteMediaLabel => 'FOTOS & VIDEO';

  @override
  String get noteGeneral => 'Keine Übung';

  @override
  String get noteAttach => 'Anhängen';

  @override
  String get noteRemoveMedia => 'Anhang entfernen';

  @override
  String get deleteNoteTitle => 'Notiz löschen';

  @override
  String get deleteNoteBody => 'Die Notiz und alle Änhänge werden dauerhaft gelöscht.';

  @override
  String get noteToday => 'Heute';

  @override
  String get noteYesterday => 'Gestern';

  @override
  String get noteAllNotes => 'Alle Notizen';

  @override
  String get noteCalendar => 'Kalender';

  @override
  String get noteNoneOnDay => 'An diesem Tag nichts geschrieben';

  @override
  String get noteAddOnDay => 'Notiz für diesen Tag';

  @override
  String get notePrevMonth => 'Vorheriger Monat';

  @override
  String get noteNextMonth => 'Nächster Monat';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Notizen diesen Monat',
      one: '1 Notiz diesen Monat',
      zero: 'Keine Notizen diese Monat',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'MESSUNGEN';

  @override
  String get measuresHint =>
      'Vom Hals bis zur Wade: beobachte, wie sich dein Körper verändert, nicht nur die Hantel.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Messungen',
      one: '1 Messung',
      zero: 'Nichts protokolliert',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Noch nicht protokolliert';

  @override
  String get measureHistory => 'VERLAUF';

  @override
  String get measureNeck => 'Hals';

  @override
  String get measureShoulders => 'Schultern';

  @override
  String get measureChest => 'Brust';

  @override
  String get measureArm => 'Arm';

  @override
  String get measureForearm => 'Unterarm';

  @override
  String get measureWaist => 'Taille';

  @override
  String get measureHips => 'Hüfte';

  @override
  String get measureThigh => 'Oberschenkel';

  @override
  String get measureCalf => 'Wade';

  @override
  String get measureBodyfat => 'Körperfett';

  @override
  String get timeline => 'ZEITVERLAUF';

  @override
  String get hidePhotos => 'Fotos ausblenden';

  @override
  String get showPhotos => 'Fotos anzeigen';

  @override
  String get timelineHint =>
      'Gleiche Pose, gleicher Ort, gleiches Licht. In einem Jahr wirst du es kaum glauben.';

  @override
  String get timelineEmptyTitle => 'Dein erstes Foto startet die Zeitreise';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Fotos',
      one: '1 Foto',
      zero: 'Keine Fotos',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Vorne';

  @override
  String get poseSide => 'Seite';

  @override
  String get poseBack => 'Hinten';

  @override
  String get photoEvery => 'ERINNERE MICH';

  @override
  String photoEveryDays(int n) {
    return 'Alle $n Tage';
  }

  @override
  String get photoEveryOff => 'Nie';

  @override
  String get timelineEvery => 'GRUPPIEREN ALLE';

  @override
  String get custom => 'Eigene';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nächstes Foto in $n Tagen',
      one: 'Nächstes Foto morgen',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Foto fällig: mach es heute';

  @override
  String get addTodayPhotos => 'HEUTIGE FOTOS HINZUFÜGEN';

  @override
  String posePhoto(String pose) {
    return '$pose-Foto';
  }

  @override
  String get compare => 'VERGLEICHEN';

  @override
  String get compareNeedTwo =>
      'Nimm dieselbe Pose an zwei verschiedenen Tagen auf, um sie hier zu vergleichen.';

  @override
  String dayNumber(int n) {
    return 'Tag $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage Abstand',
      one: '1 Tag Abstand',
      zero: 'Am selben Tag',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Diesen Tag löschen';

  @override
  String get deleteDayBody => 'Die Fotos dieses Tages werden ebenfalls endgültig gelöscht.';

  @override
  String get timelinePhotos => 'Fotos';

  @override
  String get timelineBody => 'Muskelkarte';

  @override
  String get timelineBodyEmpty =>
      'Protokolliere ein Training und deine Muskelkarte füllt sich hier, ganz ohne Fotos.';

  @override
  String get timelineBodyHint => 'Aus deinen eigenen Sätzen erstellt, nichts muss hochgeladen werden.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings',
      one: '1 Training',
      zero: 'Keine Trainings',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Fortschrittsfotos';

  @override
  String get notifPhotoChannelWhy => 'Eine Erinnerung, wenn dein nächstes Fortschrittsfoto fällig ist.';

  @override
  String get notifPhotoTitle => 'Zeit für dein Fortschrittsfoto';

  @override
  String notifPhotoBody(int n) {
    return 'Seit dem letzten Foto sind $n Tage vergangen. Gleiche Pose, gleiches Licht.';
  }

  @override
  String get share => 'TEILEN';

  @override
  String get sharePick => 'Was möchtest du zeigen?';

  @override
  String get shareStreak => 'Serie und Beständigkeit';

  @override
  String get shareBody => 'Trainierte Muskeln';

  @override
  String get shareCompare => 'Vorher und nachher';

  @override
  String get shareHint =>
      'Die Karte wird auf deinem Handy erstellt. Nichts verlässt es, bevor du auswählst, wohin sie soll.';

  @override
  String get shareFailed => 'Die Karte konnte nicht erstellt werden';

  @override
  String get shareWeekOf => 'LETZTE 7 TAGE';

  @override
  String get shareStreakLabel => 'TAGE SERIE';

  @override
  String get shareSessionsLabel => 'TRAININGS';

  @override
  String get shareVolumeLabel => 'VOLUMEN';

  @override
  String get restForExercise => 'PAUSE FÜR DIESE ÜBUNG';

  @override
  String get restUsingDefault => 'Deine Standardeinstellung';

  @override
  String get restCustom => 'Nur für diese Übung';

  @override
  String get setType => 'SATZART';

  @override
  String get setTypeNormal => 'Arbeitssatz';

  @override
  String get setTypeWarmup => 'Aufwärmsatz';

  @override
  String get setTypeDrop => 'Dropsatz';

  @override
  String get setTypeFailure => 'Bis zum Muskelversagen';

  @override
  String get addWarmup => 'AUFWÄRMEN';

  @override
  String platesPerSide(String plates) {
    return 'Pro Seite: $plates';
  }

  @override
  String get howTo => 'ANLEITUNG';

  @override
  String get similar => 'ÄHNLICH';

  @override
  String get primaryLabel => 'PRIMÄR';

  @override
  String get secondaryLabel => 'SEKUNDÄR';

  @override
  String get none => 'Keine';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Sätze', one: '$n Satz');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v Volumen';
  }

  @override
  String get weeklyPlan => 'WOCHENPLAN';

  @override
  String get yourRoutines => 'DEINE TRAININGSPLÄNE';

  @override
  String get noRoutines => 'Noch keine Trainingspläne. Erstelle einen und füge deine Übungen hinzu.';

  @override
  String get newRoutine => 'NEUER TRAININGSPLAN';

  @override
  String get routineName => 'Name des Trainingsplans';

  @override
  String get schedule => 'ZEITPLAN';

  @override
  String get addFromList => 'Füge Übungen aus der Liste unten hinzu.';

  @override
  String get addExercises => 'Übungen hinzufügen';

  @override
  String get deleteRoutine => 'Diesen Trainingsplan löschen?';

  @override
  String exercisesWithCount(int n) {
    return 'ÜBUNGEN · $n';
  }

  @override
  String setDay(String day) {
    return '$day FESTLEGEN';
  }

  @override
  String get newRoutineName => 'Neuer Trainingsplan';

  @override
  String get dragToReorder => 'Zieh am Punkte-Griff, um die Reihenfolge zu ändern, so trainierst du.';

  @override
  String reorderHandle(String name) {
    return '$name neu sortieren';
  }

  @override
  String get removeFromRoutine => 'Aus Trainingsplan entfernen';

  @override
  String get dropExercise => 'Diese Übung entfernen?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" wird aus diesem Training entfernt. Nichts Protokolliertes geht verloren.';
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
  String get drop => 'Entfernen';

  @override
  String get resetData => 'Alle meine Daten löschen';

  @override
  String get resetTitle => 'Alles löschen?';

  @override
  String get resetBody =>
      'Trainings, Rekorde, Trainingspläne, Notizen und Profil. Dies kann nicht rückgängig gemacht werden: exportiere vorher ein Backup, falls du es noch brauchen könntest.';

  @override
  String get resetConfirm => 'Alles löschen';

  @override
  String get resetDone => 'Alle Daten gelöscht';

  @override
  String get support => 'HILFE';

  @override
  String get reportBug => 'Fehler melden';

  @override
  String get requestFeature => 'Funktion vorschlagen';

  @override
  String get starOnGithub => 'Auf GitHub mit Stern markieren';

  @override
  String get buyCoffee => 'Kauf mir einen Kaffee';

  @override
  String get cantOpenLink => 'Der Link konnte nicht geöffnet werden';

  @override
  String get theme => 'Erscheinungsbild';

  @override
  String get darkTheme => 'Dunkel';

  @override
  String get lightTheme => 'Hell';

  @override
  String get amoledTheme => 'AMOLED-Schwarz';

  @override
  String get editDuration => 'Trainingsdauer';

  @override
  String get sessionName => 'Name des Trainings';

  @override
  String get nameWorkout => 'Benennen';

  @override
  String get sessionNameHint => 'z. B. Beine, Push, Ganzkörper';

  @override
  String get secondaryPickHint => 'Tippe die weiteren Muskeln an, die diese Übung trainiert.';

  @override
  String get languageLabel => 'Sprache';

  @override
  String get unitsLabel => 'Einheiten';

  @override
  String get restTimer => 'Pausentimer';

  @override
  String get alarmBlockedTitle => 'Benachrichtigungen sind deaktiviert';

  @override
  String get alarmBlockedBody => 'Der Pausenalarm ertönt nicht, wenn der Bildschirm gesperrt ist';

  @override
  String get alarmBlockedAction => 'AKTIVIEREN';

  @override
  String get alarmSound => 'Alarmton';

  @override
  String get alarmDefaultName => 'Standard';

  @override
  String get alarmSoundHint => 'Verwende deinen eigenen Ton, bis zu 15 Sekunden';

  @override
  String get alarmChoose => 'Ton auswählen…';

  @override
  String get alarmPreview => 'Aktuellen Ton abspielen';

  @override
  String get alarmReset => 'Auf Standard zurücksetzen';

  @override
  String get alarmTooLong => 'Dieser Ton ist länger als 15 Sekunden';

  @override
  String get alarmInvalid => 'Diese Audiodatei konnte nicht gelesen werden';

  @override
  String alarmChanged(String name) {
    return 'Alarmton auf \"$name\" gesetzt';
  }

  @override
  String get alarmChangedDefault => 'Zurück zum Standardton';

  @override
  String get addActivityWidget => 'Aktivitäts-Widget hinzufügen';

  @override
  String get addStatsWidget => 'Statistik-Widget hinzufügen';

  @override
  String get pinUnsupported => 'Füge es über das Widget-Menü deines Launchers hinzu';

  @override
  String get background => 'Hintergrund';

  @override
  String get bgNone => 'Keiner';

  @override
  String get bgDots => 'Punkte';

  @override
  String get bgGrid => 'Raster';

  @override
  String get exportCsv => 'Trainings exportieren (CSV)';

  @override
  String get exportBackup => 'Backup exportieren (ZIP)';

  @override
  String get importBackup => 'Backup importieren';

  @override
  String get importHint =>
      'Wähle ein aus StrideLift exportiertes .zip- (oder älteres .json-) Backup. Es ersetzt deine aktuellen Daten, einschließlich Medien.';

  @override
  String get import => 'Importieren';

  @override
  String get chooseFile => 'Datei auswählen';

  @override
  String get importFromApp => 'Aus einer anderen App importieren';

  @override
  String get importUnknownFormat =>
      'Diese Datei benötigt Spalten für Datum, Übung, Wiederholungen und Gewicht';

  @override
  String get importZipNoWeights => 'Dieses ZIP enthält keine Gewichtsdatei';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Wiegungen importiert',
      one: '$n Wiegung importiert',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Diese Datei konnte nicht gelesen werden';

  @override
  String get importUnitTitle => 'In welcher Einheit ist diese Datei?';

  @override
  String get importUnitBody => 'Dieser Export gibt nicht an, in welcher Einheit die Gewichte angegeben sind.';

  @override
  String get importNothing => 'Nichts Neues zu importieren';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings importiert',
      one: '$n Training importiert',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Über StrideLift';

  @override
  String get yourProfile => 'DEIN PROFIL';

  @override
  String get autofills => 'Füllt die Rechner automatisch aus';

  @override
  String get onbUnitsWhy =>
      'Für Gewichte, Maße und Strecken. Du kannst es jederzeit in den Einstellungen ändern.';

  @override
  String get nameLabel => 'NAME';

  @override
  String get sexLabel => 'GESCHLECHT';

  @override
  String get macroProtein => 'EIWEISS';

  @override
  String get macroCarbs => 'KOHLENHYDRATE';

  @override
  String get macroFat => 'FETT';

  @override
  String get male => 'Männlich';

  @override
  String get female => 'Weiblich';

  @override
  String get ageLabel => 'ALTER';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'GRÖSSE';

  @override
  String get weightLabel => 'GEWICHT';

  @override
  String get weeklyGoal => 'WOCHENZIEL';

  @override
  String get activityLabel => 'AKTIVITÄT';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get removePhoto => 'Foto entfernen';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get chooseGallery => 'Aus Galerie auswählen';

  @override
  String get backupImported => 'Backup importiert';

  @override
  String get backupFailed => 'Dieses Backup konnte nicht gelesen werden';

  @override
  String get nothingToExport => 'Noch nichts zu exportieren: protokolliere zuerst ein Training';

  @override
  String calculatorsCount(int n) {
    return '$n Rechner für dein Training';
  }

  @override
  String get result => 'ERGEBNIS';

  @override
  String get weightLifted => 'GEHOBENES GEWICHT';

  @override
  String get repsPerformed => 'AUSGEFÜHRTE WIEDERHOLUNGEN';

  @override
  String get neck => 'HALS';

  @override
  String get waist => 'TAILLE';

  @override
  String get hip => 'HÜFTE (für Frauen)';

  @override
  String get targetWeight => 'ZIELGEWICHT';

  @override
  String get workingWeight => 'ARBEITSGEWICHT';

  @override
  String get activityLevel => 'AKTIVITÄTSSTUFE';

  @override
  String get barWeight => 'STANGENGEWICHT';

  @override
  String get perSide => 'PRO SEITE';

  @override
  String get justTheBar => 'Nur die Stange.';

  @override
  String perSideCount(int n) {
    return '× $n pro Seite';
  }

  @override
  String get toolNameRm => '1RM';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'Kalorien';

  @override
  String get toolNameBf => 'Körperfett';

  @override
  String get toolNamePlate => 'Gewichtsplatten';

  @override
  String get toolNameWarmup => 'Aufwärmen';

  @override
  String get toolTitleRm => '1RM-Rechner';

  @override
  String get toolTitleBmi => 'BMI-Rechner';

  @override
  String get toolTitleCal => 'Kalorien & Makros';

  @override
  String get toolTitleBf => 'Körperfett %';

  @override
  String get toolTitlePlate => 'Plattenrechner';

  @override
  String get toolTitleWarmup => 'Aufwärmsätze';

  @override
  String get toolHintRm => 'Geschätztes 1RM (Epley-Formel)';

  @override
  String get toolHintCal => 'Geschätzter täglicher Erhaltungsbedarf';

  @override
  String get toolHintBf => 'Schätzung nach der US-Navy-Methode';

  @override
  String get toolHintPlate => 'Gesamtgewicht der Langhantel';

  @override
  String get toolHintWarmup => 'Ziel Arbeitsgewicht';

  @override
  String get toolDescRm => 'Geschätztes Einer-Wiederholungsmaximum';

  @override
  String get toolDescBmi => 'Body-Mass-Index';

  @override
  String get toolDescCal => 'Kalorien & Makros';

  @override
  String get toolDescBf => 'Körperfettanteil';

  @override
  String get toolDescPlate => 'Rechner für Hantelscheiben';

  @override
  String get toolDescWarmup => 'Aufwärmsätze';

  @override
  String get bmiUnderweight => 'Untergewichtig';

  @override
  String get bmiNormal => 'Normal';

  @override
  String get bmiOverweight => 'Übergewichtig';

  @override
  String get bmiObese => 'Stark übergewichtig';

  @override
  String get actSedentary => 'Sitzend';

  @override
  String get actLight => 'Leicht aktiv';

  @override
  String get actActive => 'Aktiv';

  @override
  String get actModerate => 'Mäßig aktiv';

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
  String get muscleChest => 'Brust';

  @override
  String get muscleBack => 'Rücken';

  @override
  String get muscleLowerBack => 'Unterer Rücken';

  @override
  String get muscleShoulders => 'Schultern';

  @override
  String get muscleBiceps => 'Bizeps';

  @override
  String get muscleTriceps => 'Trizeps';

  @override
  String get muscleForearm => 'Unterarm';

  @override
  String get muscleTrapezius => 'Trapezmuskel';

  @override
  String get muscleAbdomen => 'Bauch';

  @override
  String get muscleObliques => 'Schräge Bauchmuskeln';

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
  String get muscleQuads => 'Quadrizeps';

  @override
  String get muscleHamstrings => 'Beinbeuger';

  @override
  String get muscleGlutes => 'Gesäß';

  @override
  String get muscleCalves => 'Waden';

  @override
  String get mgChest => 'Brust';

  @override
  String get mgBack => 'Rücken';

  @override
  String get mgLegs => 'Beine';

  @override
  String get mgShoulders => 'Schultern';

  @override
  String get mgArms => 'Arme';

  @override
  String get mgCore => 'Rumpf';

  @override
  String get equipBarbell => 'Langhantel';

  @override
  String get equipDumbbell => 'Kurzhantel';

  @override
  String get equipCable => 'Kabelzug';

  @override
  String get equipMachine => 'Maschine';

  @override
  String get equipBodyweight => 'Körpergewicht';

  @override
  String get equipWeighted => 'Mit Zusatzgewicht';

  @override
  String get equipBand => 'Band';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Ringe';

  @override
  String get equipOther => 'Sonstiges';

  @override
  String get diffBeginner => 'Anfänger';

  @override
  String get diffAdvanced => 'Fortgeschritten';

  @override
  String get diffIntermediate => 'Mittelstufe';

  @override
  String get about => 'ÜBER';

  @override
  String version(String v) {
    return 'Version $v';
  }

  @override
  String get freeForever => 'Für immer kostenlos';

  @override
  String get freeForeverWhy => 'Kein Abo, keine Werbung, nichts hinter einer Bezahlschranke.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'Deine Daten gehören dir';

  @override
  String get yoursToTakeWhy => 'Exportiere sie jederzeit als CSV und lösche alles mit einem Fingertipp.';

  @override
  String get whatsInside => 'WAS ENTHALTEN IST';

  @override
  String exercisesInside(int n) {
    return '$n Übungen';
  }

  @override
  String get exercisesInsideWhy => 'Jede Übung mit Animation und Schritt-für-Schritt-Anleitung.';

  @override
  String get calculatorsInside => '10 Rechner';

  @override
  String get calculatorsInsideWhy =>
      '1RM, Scheiben, BMI, Kalorien, Körperfett, FFMI, Aufwärmen, Gewicht nach RPE und Kraftwertungen (DOTS und Wilks), alle mit veröffentlichten Formeln.';

  @override
  String get mathInside => 'Ehrliche Mathematik';

  @override
  String get mathInsideWhy =>
      'Volumen, Rekorde und Serien stammen aus deinen eigenen Sätzen. Nichts hier ist bloße Dekoration.';

  @override
  String get aboutToolsTitle => 'Calculators';

  @override
  String get aboutToolsWhy => '1RM, plates, calories and more, each with its formula.';

  @override
  String get aboutContact => 'Contact and support';

  @override
  String get writeToMe => 'Write to me';

  @override
  String get streakCaps => 'SERIE';

  @override
  String daysUnit(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Tage', one: 'Tag');
    return '$_temp0';
  }

  @override
  String get reset => 'ZURÜCKSETZEN';

  @override
  String get welcomeKicker => 'WILLKOMMEN BEI';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'LOSLEGEN';

  @override
  String onbStep(int i, int n) {
    return 'SCHRITT $i VON $n';
  }

  @override
  String get onbNameTitle => 'Wie sollen wir dich nennen?';

  @override
  String get onbNameHint => 'Dein Name';

  @override
  String get onbPhotoAdd => 'Foto hinzufügen';

  @override
  String get onbPhotoChange => 'Foto ändern';

  @override
  String get onbPhotoTitle => 'Gib deinem Profil ein Gesicht';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'SPÄTER';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Ein paar Zahlen';

  @override
  String get onbBodyWhy =>
      'Sie versorgen die Rechner mit Daten. Du kannst sie jederzeit in den Einstellungen ändern.';

  @override
  String get onbGoalTitle => 'Wie oft trainierst du?';

  @override
  String get onbGoalWhy => 'Legt deinen wöchentlichen Zielring fest. Sei ehrlich, nicht ehrgeizig.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings pro Woche',
      one: '$n Training pro Woche',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Kilo oder Pfund?';

  @override
  String get next => 'WEITER';

  @override
  String get back => 'ZURÜCK';

  @override
  String get skip2 => 'Überspringen';

  @override
  String get madeWithLoveBy => 'MIT LIEBE GEMACHT VON';

  @override
  String get sourceCode => 'QUELLCODE';

  @override
  String get suggested => 'VORGESCHLAGEN';

  @override
  String get results => 'ERGEBNISSE';

  @override
  String get noMatches => 'Keine Übung passt zu dieser Suche.';

  @override
  String get tapToEdit =>
      'Tippe auf den Stift, um einen Eintrag zu korrigieren, oder auf den Papierkorb, um ihn zu entfernen.';

  @override
  String get editEntry => 'Bearbeiten';

  @override
  String get editEntryHint => 'Korrigiere die Wiederholungen oder das Gewicht eines Satzes.';

  @override
  String get removeSet => 'Satz entfernen';

  @override
  String get continueWorkout => 'WEITER';

  @override
  String get continueWorkoutBody =>
      'Das Training wird fortgesetzt und die Sätze bleiben markiert. Wenn du es erneut beendest, wird es am ursprünglichen Tag gespeichert.';

  @override
  String get addBodyWidget => 'Muskelkarten-Widget hinzufügen';

  @override
  String get repsOnly => 'Nur Wiederholungen';

  @override
  String get repsOnlyHint => 'Protokolliere diese Übung ohne Gewicht.';

  @override
  String get eachSide => 'Jede Seite';

  @override
  String get eachSideHint => 'Der Timer läuft einmal pro Seite, die Pause beginnt nach beiden.';

  @override
  String get useDefaultArt => 'Zur Standardgrafik zurückkehren';

  @override
  String daysShort(int n) {
    return '${n}d';
  }

  @override
  String get focusCard => 'Heutiger Fokus';

  @override
  String get autoAdvance => 'Automatisch fortfahren';

  @override
  String get keepScreenOn => 'Bildschirm beim Training anlassen';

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
  String get lockWorkout => 'Bildschirm sperren';

  @override
  String get unlockWorkout => 'Entsperren';

  @override
  String get holdToUnlock => 'Zum Entsperren gedrückt halten';

  @override
  String get liveChannel => 'Laufendes Training';

  @override
  String get liveChannelWhy => 'Zeigt Übung, Satz und Pausentimer, während du trainierst';

  @override
  String liveSet(int n, int total) {
    return 'Satz $n von $total';
  }

  @override
  String get liveResting => 'Pause';

  @override
  String get liveAllDone => 'Alle Sätze erledigt';

  @override
  String get autoAdvanceHint => 'Nach dem letzten Satz weiter';

  @override
  String get placePlates => 'Scheiben und Stange';

  @override
  String get platesAll => 'Alles Verfügbare';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Größen', one: '$n Größe');
    return '$_temp0';
  }

  @override
  String get platePairs => 'PAARE';

  @override
  String plateAchievable(String w) {
    return 'Nächstmögliche Beladung: $w';
  }

  @override
  String get autoWarmup => 'Mit Aufwärmsätzen beginnen';

  @override
  String get autoWarmupHint => 'Fügt beim Öffnen des Trainings die Aufwärmsätze hinzu.';

  @override
  String get trainReminder => 'Trainingserinnerung';

  @override
  String get trainReminderHint =>
      'Eine Erinnerung zu dieser Zeit, nur an den Tagen, an denen dein Trainingsplan vorgesehen ist.';

  @override
  String get reminderExactTime => 'Genaue Uhrzeit';

  @override
  String get toastSoundSetting => 'Ton bei Hinweisen';

  @override
  String get toastSoundHint => 'Ein sanfter Ton bei jedem Hinweis';

  @override
  String get notifTrainChannel => 'Trainingserinnerung';

  @override
  String get notifTrainChannelWhy => 'Eine Erinnerung zum Trainieren an den geplanten Tagen.';

  @override
  String get notifTrainTitle => 'Zeit zu trainieren';

  @override
  String get notifTrainBody => 'Dein Trainingsplan wartet.';

  @override
  String get planIntro => 'Erstelle mir einen Trainingsplan, der nur die Übungen aus dieser Liste verwendet.';

  @override
  String get planFormat => 'Antworte ausschließlich mit JSON in dieser Form:';

  @override
  String get planNothing => 'Keine Übung aus dieser Datei passt zu deiner Bibliothek';

  @override
  String get planFailed => 'Diese Datei ist kein lesbarer Trainingsplan';

  @override
  String get routineGroup => 'Gruppe';

  @override
  String get newGroup => 'Neue Gruppe';

  @override
  String get noGroup => 'Keine Gruppe';

  @override
  String get groupNameHint => 'Drücken / Ziehen / Beine, 5×5…';

  @override
  String get filters => 'Filter';

  @override
  String get setsPlannedHint =>
      'Wähle, wie viele Sätze du von jeder Übung möchtest. Beim Öffnen des Trainings sind sie bereits vorbereitet.';

  @override
  String get nextTime => 'NÄCHSTES MAL';

  @override
  String get nextHold => 'gleiches Gewicht, bis du jede Wiederholung schaffst';

  @override
  String get bgPhoto => 'Dein Foto';

  @override
  String get bgPhotoPick => 'Foto auswählen';

  @override
  String get bgPhotoChange => 'Foto ändern';

  @override
  String get bgPhotoRemove => 'Foto entfernen';

  @override
  String get bgDim => 'WIE DUNKEL';

  @override
  String get dimSoft => 'Sanft';

  @override
  String get dimMedium => 'Mittel';

  @override
  String get dimStrong => 'Stark';

  @override
  String get bgPhotoHint => 'Es ist gedimmt hinter allem, damit die App lesbar bleibt.';

  @override
  String get reminderSmart => 'Intelligent';

  @override
  String get reminderFixed => 'Feste Zeit';

  @override
  String get reminderSmartHint =>
      'Verwendet die Tage und die Zeit, zu denen du tatsächlich trainierst, und bleibt an einem bereits absolvierten Trainingstag ruhig.';

  @override
  String get reminderSmartEmpty =>
      'Protokolliere noch ein paar Trainings, dann lernt die Funktion deine Tage.';

  @override
  String habitFocus(String day) {
    return 'was du normalerweise am $day trainierst';
  }

  @override
  String get duplicateRoutine => 'Trainingsplan duplizieren';

  @override
  String copySuffix(String name) {
    return '$name (Kopie)';
  }

  @override
  String get saveAsRoutine => 'ALS TRAININGSPLAN SPEICHERN';

  @override
  String get savedAsRoutine => 'Als Trainingsplan gespeichert';

  @override
  String get templates => 'Fertige Trainingspläne';

  @override
  String get templatesHint =>
      'Klassische Programme aus deiner eigenen Bibliothek. Du kannst danach alles ändern.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainingspläne hinzugefügt',
      one: '$n Trainingsplan hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Drei Ganzkörpertage pro Woche. Der beste Einstieg.';

  @override
  String get tplPpl => 'Drücken, Ziehen und Beine. Drei oder sechs Tage pro Woche.';

  @override
  String get tplArnold => 'Brust und Rücken, Schultern und Arme, Beine. Der klassische Sechs-Tage-Split.';

  @override
  String get tplUpperlower => 'Ober- und Unterkörper, vier Tage pro Woche.';

  @override
  String get tplStronglifts => 'Zwei Trainings, abwechselnd fünf Sätze mit fünf Wiederholungen.';

  @override
  String get tplStartingstrength => 'Kniebeugen in jedem Training, zwei abwechselnde Trainings.';

  @override
  String get tplHome => 'Nichts außer einer Klimmzugstange und dem Boden.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '$n Tag');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Anstrengung protokollieren (RPE)';

  @override
  String get rpeHint =>
      '10 bedeutet, dass keine Wiederholung mehr möglich ist; bei 8 bleiben zwei Wiederholungen übrig.';

  @override
  String get superset => 'Supersatz';

  @override
  String get supersetLink => 'Mit der nächsten Übung verknüpfen';

  @override
  String get supersetUnlink => 'Von der nächsten Übung trennen';

  @override
  String get supersetHint => 'Keine Pause zwischen verknüpften Übungen, du gehst direkt zur nächsten.';

  @override
  String get jumpSet => 'Sprungsatz';

  @override
  String get jumpSetHint => 'Pause auch nach jeder verketteten Übung, dann weiter zur nächsten.';

  @override
  String get jumpSetLink => 'Als Sprungsatz verbinden';

  @override
  String get aiRoutine => 'Trainingsplan mit KI';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Namen waren nicht in deiner Bibliothek',
      one: '1 Name war nicht in deiner Bibliothek',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'Welche Apps gelesen werden';

  @override
  String get importOtherCsv => 'Jede andere CSV mit Datum, Übung, Wiederholungen und Gewicht';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Du brauchst eine andere App? Frag danach';

  @override
  String get awardFirstStepName => 'Erster Schritt';

  @override
  String get awardFirstStepLine => 'Willkommen bei StrideLift. Das hier geht aufs Haus.';

  @override
  String get awardFirstWorkoutName => 'Erstes Training';

  @override
  String get awardFirstWorkoutLine => 'Das erste Training ist protokolliert. Das war der schwierige Teil.';

  @override
  String get awardFirstRoutineName => 'Erster Trainingsplan';

  @override
  String get awardFirstRoutineLine => 'Du hast jetzt einen Plan, zu dem du zurückkehren kannst.';

  @override
  String get awardFirstRecordName => 'Erster Rekord';

  @override
  String get awardFirstRecordLine => 'Du hast deine Bestleistung bei einer Übung übertroffen.';

  @override
  String get awardStreak3Name => 'Drei hintereinander';

  @override
  String get awardStreak3Line => 'Drei Tage am Stück. So beginnt es.';

  @override
  String get awardTonne1Name => 'Eine Tonne';

  @override
  String get awardTonne1Line => 'Über deine Sätze hast du tausend Kilo bewegt.';

  @override
  String get awardSets100Name => 'Hundert Sätze';

  @override
  String get awardSets100Line => 'Hundert Sätze geschafft, einen nach dem anderen.';

  @override
  String get awardHours10Name => 'Zehn Stunden';

  @override
  String get awardHours10Line => 'Zehn Stunden Training auf der Uhr.';

  @override
  String get awardWorkouts50Name => 'Fünfzig Trainings';

  @override
  String get awardWorkouts50Line => 'Fünfzig Trainings liegen hinter dir.';

  @override
  String get awardHours50Name => 'Fünfzig Stunden';

  @override
  String get awardHours50Line => 'Fünfzig Stunden im Fitnessstudio.';

  @override
  String get awardsTitle => 'Medaillen';

  @override
  String get yearTitle => 'Dein Jahr';

  @override
  String get yearBestMonth => 'Bester Monat';

  @override
  String get yearMonths => 'Monate';

  @override
  String get awardSpinHint => 'Ziehe die Medaille, um sie zu drehen';

  @override
  String get awardUnlocked => 'Neue Auszeichnung freigeschaltet';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'Großartig!';

  @override
  String get awardSaveImage => 'Bild speichern';

  @override
  String get awardSaved => 'In deiner Galerie gespeichert';

  @override
  String get awardStreak7Name => 'Sieben Tage';

  @override
  String get awardStreak7Line => 'Eine volle Woche ohne einen Tag auszulassen.';

  @override
  String get awardStreak30Name => 'Dreißig Tage';

  @override
  String get awardStreak30Line => 'Ein ganzer Monat. Das ist jetzt eine Gewohnheit.';

  @override
  String get awardWorkouts100Name => 'Einhundert Trainings';

  @override
  String get awardWorkouts100Line => 'Einhundert Trainings von Anfang bis Ende protokolliert.';

  @override
  String get awardTonnes100Name => 'Einhundert Tonnen';

  @override
  String get awardTonnes100Line => 'Alles, was du gehoben hast, ergibt zusammen 100.000 kg.';

  @override
  String get awardSets1000Name => 'Tausend Sätze';

  @override
  String get awardSets1000Line => 'Ein Satz nach dem anderen, tausend davon.';

  @override
  String get profile => 'Profil';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get pickBadge => 'Abzeichen';

  @override
  String get statWorkouts => 'Trainings';

  @override
  String get statTrained => 'Trainiert';

  @override
  String get statSets => 'Sätze';

  @override
  String get statLifted => 'Gehoben';

  @override
  String get statStreak => 'Serie';

  @override
  String get statDays => 'Tage';

  @override
  String get unitHours => 'h';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'Tage';

  @override
  String get snapshots => 'Fotos';

  @override
  String get snapNow => 'Aufnehmen';

  @override
  String get addCover => 'Titelbild hinzufügen';

  @override
  String get addTodayWidget => 'Heute erledigt oder nicht';

  @override
  String get photosCard => 'Deine Fotos';

  @override
  String get handleLabel => 'Benutzername';

  @override
  String get setupTitle => 'Fülle diese Angaben aus, der Rest der Seite füllt sich automatisch';

  @override
  String get setupHint => 'Jede Zahl hier stammt aus deinen Protokollen. Nichts wird irgendwohin gesendet.';

  @override
  String get setupWorkout => 'Erstes Training protokollieren';

  @override
  String get setupWeight => 'Körpergewicht eintragen';

  @override
  String get setupMeasures => 'Deine Maße nehmen';

  @override
  String get setupPhoto => 'Erstes Fortschrittsfoto aufnehmen';

  @override
  String get progressTitle => 'Fortschritt';

  @override
  String get tileVolume30 => 'Volumen · 30 Tage';

  @override
  String get tileAddWeight => 'Deins hinzufügen';

  @override
  String get heatToneTitle => 'Heat-Farbe';

  @override
  String get heatToneHint => 'Ändert nur, wie Raster und Körper eingefärbt werden.';

  @override
  String get thisWeekTitle => 'Diese Woche';

  @override
  String get momentsEmptyTitle => 'Noch nichts hier';

  @override
  String get deletePhotoTitle => 'Dieses Foto löschen?';

  @override
  String get deletePhotoBody => 'Es wird endgültig gelöscht.';

  @override
  String get awardsEarned => 'Verdient';

  @override
  String get awardsLocked => 'Gesperrt';

  @override
  String get awardStreak100Name => 'Einhundert Tage';

  @override
  String get awardWorkouts10Name => 'Zehn Trainings';

  @override
  String get awardWorkouts10Line => 'Die ersten Zehn entscheiden.';

  @override
  String get awardWorkouts365Name => 'Dreihundertfünfundsechzig';

  @override
  String get awardWorkouts365Line => 'Ein Training für jeden Tag eines Jahres, einzeln protokolliert.';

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
  String get awardTonnes10Name => 'Zehn Tonnen';

  @override
  String get awardTonnes10Line => 'Zehntausend Kilo sind durch deine Hände gegangen.';

  @override
  String get awardHours100Name => 'Einhundert Stunden';

  @override
  String get awardHours100Line => 'Einhundert Stunden unter der Hantel, mit der Stoppuhr in der Hand.';

  @override
  String awardWonOn(String date) {
    return 'Verdient am $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Gold',
      'blue': 'Blau',
      'green': 'Grün',
      'other': 'Abzeichen',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Dabei seit $date';
  }

  @override
  String levelShort(int n) {
    return 'Stufe $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings bis Stufe $next',
      one: '1 Training bis Stufe $next',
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
      'ember': 'Rot',
      'green': 'Grün',
      'blue': 'Blau',
      'mono': 'Grau',
      'other': 'Farbe',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n Sätze';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n von $goal diese Woche';
  }

  @override
  String momentCount(int n) {
    return '$n Fotos';
  }

  @override
  String photosSelected(int n) {
    return '$n ausgewählt';
  }

  @override
  String deletePhotosTitle(int n) {
    return '$n Fotos löschen?';
  }

  @override
  String get momentsEmptyHint =>
      'Fotografiere das Fitnessstudio, das Whiteboard, eine Scheiben-Kombination. Alles, woran du dich erinnern möchtest. Die Fotos bleiben auf dem Handy und nur du kannst sie sehen.';

  @override
  String get awardStreak100Line =>
      'Einhundert Tage am Stück. Das ist keine Motivation mehr, das bist einfach du.';

  @override
  String get coverLabel => 'TITELBILD';

  @override
  String get removeCover => 'Titelbild entfernen';

  @override
  String get startTitle => 'Training starten';

  @override
  String get logTitle => 'Training protokollieren';

  @override
  String get logHint => 'Kein Timer, trage einfach ein, was du gemacht hast.';

  @override
  String get orStartFrom => 'Oder beginne mit';

  @override
  String get pickExercisesOption => 'Übungen auswählen';

  @override
  String get chooseFocusOption => 'Fokus auswählen';

  @override
  String get plannedRoutine => 'GEPLANT';

  @override
  String get logWorkoutAction => 'TRAINING PROTOKOLLIEREN';

  @override
  String get logging => 'PROTOKOLLIEREN';

  @override
  String get placesLabel => 'Meine Orte';

  @override
  String get undo => 'Rückgängig';

  @override
  String get deleteSet => 'Satz löschen';

  @override
  String get setDeleted => 'Satz gelöscht';

  @override
  String get removeWarmup => 'Aufwärmen entfernen';

  @override
  String get addWeightAction => 'Gewicht hinzufügen';

  @override
  String get workoutOverview => 'Dieses Training';

  @override
  String get allExercisesShort => 'Alle';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total Sätze';
  }

  @override
  String get nowLabel => 'Jetzt';

  @override
  String get deleteWorkout => 'Training löschen';

  @override
  String get deleteWorkoutBody => 'Dieses Training und alle seine Sätze werden aus deinem Verlauf entfernt.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Wie das Handy';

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
  String get demoSizeTitle => 'Übungsdemo beim Training';

  @override
  String get demoLarge => 'Groß';

  @override
  String get demoSmall => 'Klein';

  @override
  String get demoOff => 'Aus';

  @override
  String get demoLoopTitle => 'Demo-Animation';

  @override
  String get demoLoopAlways => 'Endlos';

  @override
  String get demoLoopShort => '10 Sekunden';

  @override
  String get demoLoopHint =>
      'Läuft etwa 10 Sekunden und bleibt in der Ausgangsposition stehen. Tippe auf die Demo, um sie erneut anzusehen.';

  @override
  String get alarmStyleTitle => 'Wenn die Pause endet';

  @override
  String get alarmStyleLoud => 'Immer klingeln';

  @override
  String get alarmStyleQuiet => 'Lautlos beachten';

  @override
  String get alarmStyleVibrate => 'Nur vibrieren';

  @override
  String get alarmStyleHint =>
      '„Immer klingeln“ nutzt die Weckerlautstärke, auch im Lautlos-Modus. „Lautlos beachten“ nutzt die Benachrichtigungslautstärke und vibriert nur, wenn dein Handy stumm ist.';

  @override
  String get suggestedPicks => 'Vorschläge für dich';

  @override
  String get moreOptions => 'Weitere Optionen';

  @override
  String get suggestInWorkouts => 'In schnellen Trainings vorschlagen';

  @override
  String get suggestInWorkoutsHint =>
      'Aus: Die Übung taucht nicht mehr in den Vorschlägen auf. Von Hand hinzufügen kannst du sie trotzdem.';

  @override
  String get onbPlaceTitle => 'Wo trainierst du?';

  @override
  String get onbPlaceWhy =>
      'Wähle alle Orte, an denen du trainierst. Wir schlagen nur vor, was du dort jeweils machen kannst.';

  @override
  String get onbPlaceGear => 'Was hast du dort?';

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
    return 'DISTANZ ($unit)';
  }

  @override
  String get timeCol => 'ZEIT';

  @override
  String get timePerSideCol => 'ZEIT / SEITE';

  @override
  String get timeMinutesTitle => 'Zeit (Minuten)';

  @override
  String get timeSecondsTitle => 'Zeit (Sekunden)';

  @override
  String distanceTitle(String unit) {
    return 'Distanz ($unit)';
  }

  @override
  String get holdLabel => 'Halten';

  @override
  String get stopLabel => 'Stopp';

  @override
  String startHold(String time) {
    return 'Start · $time';
  }

  @override
  String get exerciseTypeLabel => 'Erfassen nach';

  @override
  String get typeReps => 'Wdh. & Gewicht';

  @override
  String get typeTime => 'Zeit';

  @override
  String get typeCardio => 'Distanz & Zeit';

  @override
  String get exerciseTypeHint =>
      'Cardio wie Laufen oder Schwimmen erfasst Distanz und Zeit. Halteübungen wie der Plank nur die Zeit.';

  @override
  String get howToLabel => 'Ausführung (optional)';

  @override
  String get howToHint => 'Ein Schritt pro Zeile';

  @override
  String get editExercise => 'Übung bearbeiten';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get noStepsYet =>
      'Noch keine Schritte. Schreib deine eigenen auf, damit du dich erinnerst, wie du sie machst.';

  @override
  String get addSteps => 'Schritte schreiben';

  @override
  String get setTypeRestPause => 'Rest-Pause';

  @override
  String get setTypeNormalInfo => 'Ein normaler Satz. Zählt für dein Volumen und deine Rekorde.';

  @override
  String get setTypeWarmupInfo => 'Leichte Sätze zum Aufwärmen. Zählen nicht für Volumen oder Rekorde.';

  @override
  String get setTypeDropInfo => 'Direkt nach dem Satz das Gewicht senken und ohne Pause weitermachen.';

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
      'Weitermachen, bis keine saubere Wiederholung mehr geht. Trag die Wiederholungen ein, die du wirklich geschafft hast.';

  @override
  String get setTypeRestPauseInfo =>
      'Nach dem Satz 10 bis 20 Sekunden Pause, dann noch ein paar Wiederholungen herausholen.';

  @override
  String get planFormatNotes =>
      'Verwende die Übungsnamen genau wie in der Liste. \"sets\", \"reps\", \"weight\" (in der angegebenen Einheit), \"rest\" in Sekunden und \"days\" sind optional. \"superset\": true verbindet eine Übung mit der nächsten. Für mehrere Wochen gruppiere die Routinen in \"weeks\" wie im zweiten Beispiel.';

  @override
  String get planSets => 'Sätze planen';

  @override
  String get planSetsHint =>
      'Wähle Typ, Wiederholungen und Gewicht jedes Satzes. Lass das Gewicht auf Auto, um bei deiner letzten Einheit anzuknüpfen.';

  @override
  String get planHintReps =>
      'Wähle Typ und Wiederholungen jedes Satzes. Auto knüpft an deine letzte Einheit an.';

  @override
  String get planHintTime => 'Wähle Typ und Zeit jedes Satzes. Auto knüpft an deine letzte Einheit an.';

  @override
  String get planHintTimeWeight =>
      'Wähle Typ, Zeit und Gewicht jedes Satzes. Auto knüpft an deine letzte Einheit an.';

  @override
  String get planHintCardio => 'Wähle Distanz und Zeit jedes Satzes. Auto knüpft an deine letzte Einheit an.';

  @override
  String get timeOnly => 'Nur Zeit';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Plan löschen';

  @override
  String get shareRoutine => 'Routine teilen';

  @override
  String get shareWeek => 'Meine Woche teilen';

  @override
  String get shareWeekHint => 'Alle deine Routinen und an welchem Tag sie jeweils sind.';

  @override
  String shareMessage(String name) {
    return '$name: Öffne die Datei mit StrideLift, um sie hinzuzufügen.';
  }

  @override
  String get importRoutines => 'Routinen importieren';

  @override
  String get importPasteHint =>
      'Füge hier eine Routine ein: aus StrideLift geteilt, eine KI-Antwort, JSON oder CSV.';

  @override
  String get pasteAction => 'Einfügen';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Routinen', one: '1 Routine');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Auch den Wochenplan übernehmen';

  @override
  String get useTheirScheduleHint => 'Die mitgebrachten Tage ersetzen, was du an ihnen geplant hast.';

  @override
  String get addToMyRoutines => 'Zu meinen Routinen hinzufügen';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Routinen hinzugefügt',
      one: '1 Routine hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Hier ist nichts, was StrideLift importieren kann';

  @override
  String get aiStepCopy =>
      'Kopiere die Anfrage. Sie enthält deine Übungsliste und das Format, das StrideLift liest.';

  @override
  String get aiStepAsk =>
      'Füge sie in eine beliebige KI ein und sag, was du willst: Tage pro Woche, Ziel, wie viele Wochen.';

  @override
  String get aiStepPaste => 'Füge die Antwort unten ein und importiere sie. Keine Datei nötig.';

  @override
  String get copyForAi => 'Für die KI kopieren';

  @override
  String get copiedDone => 'Kopiert';

  @override
  String get aiPasteHint => 'Füge hier die Antwort der KI ein';

  @override
  String get importAction => 'Importieren';

  @override
  String get showFormat => 'Format ansehen';

  @override
  String get shareAsFile => 'Als Datei teilen';

  @override
  String get recoveryTab => 'Erholung';

  @override
  String recoveryOverall(int pct) {
    return 'Körper zu $pct % erholt';
  }

  @override
  String get recoveryAllFresh => 'Alles ist erholt. Guter Tag, um alles zu trainieren.';

  @override
  String recoveryStill(String muscles) {
    return 'Erholt sich noch: $muscles';
  }

  @override
  String get recoveryTired => 'Ermüdet';

  @override
  String get recoveryFresh => 'Frisch';

  @override
  String get recoveryHint =>
      'Tippe auf einen Muskel, um zu sehen, wie erholt er ist. Frische Sätze zählen mehr, harte (nach RPE) noch mehr.';

  @override
  String recoveryPct(int pct) {
    return 'zu $pct % erholt';
  }

  @override
  String readyInHours(int h) {
    return 'bereit in ~$h Std.';
  }

  @override
  String get tplAbcd => 'Vier Tage: Brust und Trizeps, Rücken und Bizeps, Beine, Schultern und Bauch.';

  @override
  String get tplAbcde => 'Fünf Tage, je eine Muskelgruppe: Brust, Rücken, Beine, Schultern, Arme.';

  @override
  String get elapsedCaps => 'VERSTRICHEN';

  @override
  String get tapToChange => 'Tippen zum Ändern';

  @override
  String get swipeToSkipHint => 'Wische den Timer zur Seite, um die Pause zu überspringen.';

  @override
  String get screenLocked => 'Bildschirm gesperrt';

  @override
  String get lockedHint => 'Halte den Fingerabdruck oben gedrückt, um zu entsperren';

  @override
  String get liveDoneSet => 'Satz fertig';

  @override
  String get liveSkipRest => 'Pause überspringen';

  @override
  String get livePause => 'Pausieren';

  @override
  String get liveResume => 'Fortsetzen';

  @override
  String get liveNext => 'Weiter';

  @override
  String liveUpNext(String name) {
    return 'Danach: $name';
  }

  @override
  String get stickerOpen => 'Auf einem Foto teilen';

  @override
  String get stickerNoPhoto => 'Ohne Foto';

  @override
  String get stickerWorkout => 'Training';

  @override
  String get stickerStreak => 'Serie';

  @override
  String get stickerDate => 'Datum';

  @override
  String get stickerHint => 'Zum Verschieben ziehen, mit zwei Fingern skalieren oder drehen';

  @override
  String get stickerSaved => 'In der Galerie gespeichert';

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
  String get stickerWeek => 'Diese Woche';

  @override
  String get getReady => 'Mach dich bereit';

  @override
  String sideOfTwo(String n) {
    return 'Seite $n von 2';
  }

  @override
  String get switchSides => 'Seite wechseln';

  @override
  String get stickerGallery => 'Galerie';

  @override
  String get stickerCamera => 'Kamera';

  @override
  String get shareIntroTitle => 'Teile diesen Plan';

  @override
  String get shareIntroBody =>
      'Schick ihn deinem Partner, einem Freund oder deiner Familie. Sie bekommen eine kleine Datei, die sich in StrideLift öffnet und ihn mit einem Fingertipp hinzufügt, samt Sätzen und Gewichten.';

  @override
  String get removedFromRoutine => 'Aus dem Plan entfernt';

  @override
  String get radarTitle => 'Letzte 30 Tage';

  @override
  String get radarHint => 'Sieh, welche Bereiche mehr Arbeit brauchen';

  @override
  String get radarEmpty => 'Trainiere ein paar Tage, um deine Balance zu sehen';

  @override
  String get radarBalanced => 'Bisher gut ausgewogen';

  @override
  String radarFocus(String list) {
    return 'Braucht mehr: $list';
  }

  @override
  String get countdownReady => 'Mach dich bereit';

  @override
  String get countdownSkip => 'Tippen, um sofort zu starten';

  @override
  String get countdownSetting => 'Countdown vor dem Start';

  @override
  String get effortSetting => 'Anstrengung notieren';

  @override
  String get effortHint =>
      'RPE: 10 heißt, keine Wiederholung mehr, 8 heißt, zwei wären noch gegangen. RIR zählt die Wiederholungen, die übrig waren. Hat ein Satz einen Wert, nutzt das geschätzte 1RM die RPE-Tabelle.';

  @override
  String get rirHint => '0 heißt, keine Wiederholung mehr, 2 heißt, zwei wären noch gegangen.';

  @override
  String get addWeekWidget => 'Wochen-Widget hinzufügen';

  @override
  String get gamificationSetting => 'Medaillen und Stufen';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Wdh.', one: '$n Wdh.');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Bester Satz';

  @override
  String get weekStartSetting => 'Woche beginnt am';

  @override
  String get streakByGoalSetting => 'Serie nach Wochenziel';

  @override
  String get stepOutOfWorkout => 'Pausieren und verlassen';

  @override
  String get saveToRoutine => 'ÄNDERUNGEN IM TRAININGSPLAN SPEICHERN';

  @override
  String get routineUpdated => 'Trainingsplan aktualisiert';

  @override
  String saveChangesTitle(String name) {
    return 'Änderungen in $name speichern?';
  }

  @override
  String get saveChangesBody =>
      'Wenn du ihn das nächste Mal startest, hat der Trainingsplan diese Änderungen.';

  @override
  String get routineOrderChanged => 'Neue Reihenfolge der Übungen';

  @override
  String get mineOnly => 'Von dir erstellt';

  @override
  String createNamed(String name) {
    return 'Nicht dabei? „$name“ erstellen';
  }

  @override
  String get orStartWith => 'Oder starte mit';

  @override
  String get warmupFocus => 'Aufwärmen';

  @override
  String get warmupFocusHint => 'Mobilität und Aktivierung, mit oder ohne Geräte';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Laufen, Rad, Rudern oder Seilspringen, nach Strecke und Zeit';

  @override
  String get homeRecommended => 'Empfehlungen auf der Startseite';

  @override
  String get homeRoutines => 'Routinen auf der Startseite';

  @override
  String get homeRoutinesHint => 'Zuletzt gemacht zuerst';

  @override
  String get homeWeekStats => 'Diese Woche auf der Startseite';

  @override
  String get homeWeekStatsHint => 'Volumen, Sätze und PRs der Woche';

  @override
  String get stepsSetting => 'Schritte aus Health Connect';

  @override
  String get stepsSettingHint => 'Heutige Schritte auf Start';

  @override
  String get stepsToday => 'Schritte heute';

  @override
  String stepsOfGoal(String goal) {
    return 'von $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count Schritte heute';
  }

  @override
  String get stepsGoal => 'Tägliches Schrittziel';

  @override
  String get stepsNoAccess => 'Kein Zugriff auf deine Schritte';

  @override
  String get stepsGrant => 'Tippe, um es in Health Connect zu erlauben';

  @override
  String get stepsInfoRead =>
      'Liest nur deine Schrittzahl. Liest nie etwas anderes und schreibt nichts in Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Jederzeit abschaltbar, in den Einstellungen oder in Health Connect.';

  @override
  String get stepsManage => 'Berechtigung verwalten';

  @override
  String get routineDoneToday => 'Für heute erledigt · stark';

  @override
  String get trainAgain => 'Nochmal trainieren';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vor $n Tagen',
      one: 'Gestern gemacht',
      zero: 'Heute gemacht',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Archiviert';

  @override
  String get archiveExercise => 'Übung archivieren';

  @override
  String get restoreExercise => 'Wiederherstellen';

  @override
  String get archivedToast => 'Übung archiviert';

  @override
  String get archivedToastHint => 'Du findest sie unter Übungen › Archiviert';

  @override
  String get archivedBanner =>
      'Archiviert. Sie erscheint nicht in Listen und Vorschlägen; dein Verlauf bleibt erhalten.';

  @override
  String get videoMarksHint =>
      'Pausiere bei einem Schritt und tippe auf die Nadel, um nächstes Mal dorthin zu springen.';

  @override
  String get videoMarkHere => 'Diesen Schritt hier markieren';

  @override
  String get sectionGeneral => 'Allgemein';

  @override
  String get sectionTraining => 'Training';

  @override
  String get sectionAlerts => 'Erinnerungen & Alarm';

  @override
  String get sectionHome => 'Startseite';

  @override
  String get sectionWidgets => 'Widgets';

  @override
  String get sectionData => 'Daten & Sicherung';

  @override
  String get multiPlanSetting => 'Mehrere Pläne pro Tag';

  @override
  String get multiPlanHint =>
      'Tippe jeden Plan für diesen Tag an. Sie laufen in der Reihenfolge, in der du sie hinzufügst.';

  @override
  String routineOfDay(int n, int total) {
    return '$n von $total heute';
  }

  @override
  String get nextToday => 'Als Nächstes heute';

  @override
  String get planAboutMe => 'Über mich:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age Jahre, $height groß, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Ich möchte $n Tage pro Woche trainieren.';
  }

  @override
  String get planNoHistory =>
      'Noch keine Trainings erfasst: Behandle mich als Anfänger und halte Volumen und Gewichte vorsichtig.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings in den letzten 30 Tagen.',
      one: '1 Training in den letzten 30 Tagen.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Beste Sätze zuletzt';

  @override
  String get planAskFirst =>
      'Wenn du mein Ziel (Kraft, Muskeln, Fettabbau oder allgemeine Fitness) oder die Dauer einer Einheit nicht kennst, frag mich zuerst in einer kurzen Nachricht. Danach antworte nur mit JSON.';

  @override
  String get backToTop => 'Nach oben';

  @override
  String get deleteExerciseTitle => 'Diese Übung löschen?';

  @override
  String deleteExerciseBody(String name) {
    return '„$name“ wird aus deiner Bibliothek und deinen Plänen entfernt. Deine bisherigen Sätze bleiben erhalten.';
  }

  @override
  String get exportForStravaHint =>
      'Lade die Datei im Browser auf strava.com/upload/select hoch (die Strava-App kann keine Dateien importieren). Sie erscheint als Krafttraining mit deinen Sätzen.';

  @override
  String get manualStartTime => 'Startzeit';

  @override
  String get manualDuration => 'Dauer';

  @override
  String get manualDurationUnset => 'Dauer eintragen';

  @override
  String get stravaRow => 'Zu Strava exportieren (Beta)';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Wähle ein Training für Strava. Du bekommst eine .fit-Datei: Lade sie im Browser auf strava.com/upload/select hoch, dann erscheint sie als Krafttraining mit deinen Sätzen.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Noch keine Trainings zum Exportieren.';

  @override
  String get tapToPause => 'Tippen zum Pausieren';

  @override
  String get holdPausedHint => 'Pausiert · Tippen zum Fortsetzen';

  @override
  String get finishHoldNow => 'Satz jetzt beenden';

  @override
  String get barWeightExercise => 'Gewicht von Stange oder Schlitten';

  @override
  String get barWeightHint => 'Wird vom Scheibenrechner genutzt';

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
  String get barWeightCustom => 'Eigenes · Tippen zum Zurücksetzen';

  @override
  String get groupRename => 'Gruppe umbenennen';

  @override
  String get groupUngroup => 'Gruppe auflösen, Routinen behalten';

  @override
  String get groupDeleteAll => 'Gruppe und Routinen löschen';

  @override
  String groupDeleteTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String groupDeleteBody(String count) {
    return '$count werden gelöscht. Dein Trainingsverlauf bleibt erhalten.';
  }

  @override
  String get tplRr =>
      'Der Klassiker von r/bodyweightfitness: Ganzkörper an drei Tagen pro Woche. Geh eine Stufe höher, wenn es leicht wird.';

  @override
  String get levelUpKicker => 'NÄCHSTE STUFE';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps bei $name in zwei Trainings hintereinander. Bereit für die nächste Stufe?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'In $routine tauschen';
  }

  @override
  String get levelUpSee => 'So geht\'s';

  @override
  String get levelUpLater => 'Jetzt nicht';

  @override
  String get levelUpStay => 'Bei dieser bleiben';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name ist jetzt in $routine';
  }

  @override
  String get levelUpStayed => 'Keine Stufen-Tipps mehr für diese Übung';

  @override
  String get levelHintsSetting => 'Nächste Stufe vorschlagen';

  @override
  String get heatmapLabelsSetting => 'Tage und Monate in der Aktivitätskarte';

  @override
  String get rmPercent => 'PROZENT';

  @override
  String rmAtPercent(String pct) {
    return '$pct deines Maximums';
  }

  @override
  String get copyWorkout => 'Als Text kopieren';

  @override
  String get goalSet => 'Ziel setzen';

  @override
  String get goalTargetReps => 'ZIEL-WIEDERHOLUNGEN';

  @override
  String goalToGo(String value) {
    return 'Noch $value';
  }

  @override
  String get goalReached => 'Ziel erreicht';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Noch $n Tage', one: 'Noch 1 Tag');
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Datum überschritten';

  @override
  String get goalDeadline => 'FRIST';

  @override
  String get goalNoDeadline => 'Keine Frist';

  @override
  String get goalRemove => 'Ziel entfernen';

  @override
  String get exerciseNameMissing => 'Gib ihr einen Namen';

  @override
  String get aliasesLabel => 'Auch genannt (optional)';

  @override
  String get aliasesHint => 'Weitere Namen, durch Kommas getrennt';

  @override
  String alsoCalled(String names) {
    return 'Auch: $names';
  }

  @override
  String get addToRoutine => 'Zum Trainingsplan hinzufügen';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n Trainingsplänen',
      one: 'In 1 Trainingsplan',
      zero: 'Noch in keinem Trainingsplan',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Schon drin';

  @override
  String get restInRoutine => 'Pause in diesem Plan';

  @override
  String get restInRoutineHint => 'Wie bei der Übung';

  @override
  String get restInRoutineReset => 'Nur hier · Tippen zum Zurücksetzen';

  @override
  String get swapExercise => 'Übung tauschen';

  @override
  String get swapShort => 'Tauschen';

  @override
  String swapHint(String name) {
    return 'Statt $name, nur heute. Am Ende kannst du sie im Plan behalten.';
  }

  @override
  String get swapKeepsDone => 'Erledigte Sätze bleiben; die neue Übung macht mit dem Rest weiter.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Gleicher Muskel · $muscle';
  }

  @override
  String get swapDoneBefore => 'Schon gemacht';

  @override
  String get multiPlanSettingHint => 'Mehr als ein Plan am selben Wochentag';

  @override
  String get levelHintsHint => 'Schlägt die schwerere Variante vor';

  @override
  String get focusCardHint => 'Der heutige Plan, ganz oben auf der Startseite';

  @override
  String get gamificationHint => 'Medaillen, Level und Jubel';

  @override
  String get exerciseSettings => 'Einstellungen dieser Übung';

  @override
  String get exerciseSettingsHint => 'Pause, Steigerung, Aufwärmen und mehr';

  @override
  String get appIcon => 'App-Symbol';

  @override
  String get appIconHint => 'So sieht StrideLift auf deinem Startbildschirm aus';

  @override
  String get appIconColors => 'Farben';

  @override
  String get appIconDesigns => 'Designs';

  @override
  String get appIconNote =>
      'Dein Startbildschirm kann ein paar Sekunden brauchen, bis die Änderung sichtbar ist.';

  @override
  String get appIconDefault => 'Original';

  @override
  String get appIconLight => 'Hell';

  @override
  String get appIconSand => 'Sand';

  @override
  String get appIconGraphite => 'Graphit';

  @override
  String get appIconSage => 'Salbei';

  @override
  String get appIconNight => 'Nacht';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medaille';

  @override
  String get appIconGlass => 'Glas';

  @override
  String get appIconStopwatch => 'Stoppuhr';

  @override
  String get appIconMarble => 'Marmor';

  @override
  String get nfcRow => 'NFC-Sticker';

  @override
  String get nfcRowHint => 'Halt dein Handy daran und sieh das heutige Training';

  @override
  String get nfcTitle => 'NFC-Sticker';

  @override
  String get nfcSubtitle => 'Ein Sticker für jeden Tag der Woche';

  @override
  String get nfcPoint1 => 'Das heutige Training, bereit';

  @override
  String get nfcPoint1Body =>
      'Halt dein Handy daran und die heutige Routine öffnet sich mit ihren Übungen. Du startest sie, wenn du bereit bist.';

  @override
  String get nfcPoint2 => 'An Ruhetagen sagt er es dir';

  @override
  String get nfcPoint2Body => 'Ist heute ein Ruhetag, siehst du es, und du kannst trotzdem trainieren.';

  @override
  String get nfcPoint3 => 'Einmal beschreiben';

  @override
  String get nfcPoint3Body =>
      'Ändere deinen Plan, wann du willst: Der Sticker öffnet immer, was heute geplant ist.';

  @override
  String get nfcUse => 'Sticker verwenden';

  @override
  String get nfcUseHint => 'Wenn es aus ist, passiert beim Antippen des Stickers nichts';

  @override
  String get nfcWrite => 'Sticker beschreiben';

  @override
  String get nfcOn => 'An';

  @override
  String get nfcOff => 'Aus';

  @override
  String get todayRestBody => 'Ausruhen gehört zum Plan. Deine Muskeln wachsen, während du dich erholst.';

  @override
  String get todayNotNow => 'Nicht jetzt';

  @override
  String get nfcWaitTitle => 'Halt den Sticker an dein Handy';

  @override
  String get nfcWaitBody => 'Halt ihn an die Rückseite deines Handys, nahe der Kamera, bis es vibriert.';

  @override
  String get nfcTip =>
      'Jeder NTAG213-, 215- oder 216-Sticker geht. Sie sind am weitesten verbreitet und kosten sehr wenig.';

  @override
  String get nfcDoneTitle => 'Sticker bereit';

  @override
  String get nfcDoneBody =>
      'Kleb ihn dorthin, wo du ihn beim Ankommen siehst: Sporttasche, Flasche oder Spind.';

  @override
  String get nfcOffTitle => 'NFC ist aus';

  @override
  String get nfcOffBody =>
      'Schalte NFC in den Einstellungen deines Handys ein, um den Sticker zu beschreiben.';

  @override
  String get nfcOpenSettings => 'Einstellungen öffnen';

  @override
  String get nfcFailTitle => 'Konnte nicht beschrieben werden';

  @override
  String get nfcErrLocked => 'Dieser Sticker ist gesperrt und kann nicht beschrieben werden.';

  @override
  String get nfcErrSmall => 'Das passt nicht auf diesen Sticker. Nimm einen NTAG213 oder größer.';

  @override
  String get nfcErrLost => 'Der Sticker hat sich zu früh bewegt. Halt ihn still und versuch es noch einmal.';

  @override
  String get nfcErrUnsupported => 'Dieser Sticker wird nicht unterstützt. Nimm einen NTAG213, 215 oder 216.';

  @override
  String get nfcRetry => 'Nochmal versuchen';

  @override
  String get raceTitle => 'Gegen deine letzte Einheit';

  @override
  String raceSince(String date) {
    return 'Verglichen mit $date';
  }

  @override
  String get raceAhead => 'Du liegst vorn';

  @override
  String get raceBehind => 'Noch am Aufholen';

  @override
  String get raceEven => 'Kopf an Kopf';

  @override
  String get raceToday => 'Heute';

  @override
  String get raceThen => 'Damals';

  @override
  String get raceHint =>
      'Nur gleiche Sätze werden verglichen: Hast du 2 gemacht, mit deinen ersten 2 an jenem Tag.';

  @override
  String get placeActiveNow => 'Du bist hier';

  @override
  String get placeTapToUse => 'tippen, um hier zu trainieren';

  @override
  String get intervalDays => 'Tage';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target Tage';
  }

  @override
  String get toolNameRpe => 'Gewicht nach RPE';

  @override
  String get toolTitleRpe => 'Gewicht nach RPE';

  @override
  String get toolDescRpe => 'Welches Gewicht für die gewünschte Anstrengung';

  @override
  String get toolNameDots => 'Kraftlevel';

  @override
  String get toolTitleDots => 'Kraftlevel (DOTS)';

  @override
  String get toolDescDots => 'Deine Kraft im Verhältnis zum Gewicht';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Für $reps Wdh. bei RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Ein Satz, den du gerade gemacht hast';

  @override
  String get rpeGoal => 'Was du machen willst';

  @override
  String rpeOneRmLine(String value) {
    return 'Geschätztes 1RM: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 heißt: keine Wiederholung mehr möglich; 8: zwei wären noch gegangen.';

  @override
  String get dotsBestLifts => 'Deine Bestleistungen';

  @override
  String get dotsSquat => 'KNIEBEUGE';

  @override
  String get dotsBench => 'BANKDRÜCKEN';

  @override
  String get dotsDeadlift => 'KREUZHEBEN';

  @override
  String dotsTotalLine(String value) {
    return 'Gesamt: $value';
  }

  @override
  String get dotsExplain =>
      'Vergleicht deine Kraft mit der von allen, egal wie schwer. Nimm deine beste Einzelwiederholung oder dein geschätztes 1RM.';

  @override
  String get dotsLevel0 => 'Anfänger';

  @override
  String get dotsLevel1 => 'Fortgeschritten';

  @override
  String get dotsLevel2 => 'Erfahren';

  @override
  String get dotsLevel3 => 'Sehr erfahren';

  @override
  String get dotsLevel4 => 'Elite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Wilks-Punkte';

  @override
  String get toolDescWilks => 'Die klassische Powerlifting-Wertung';

  @override
  String get wilksExplain =>
      'Die klassische Powerlifting-Formel. DOTS hat sie 2020 abgelöst, aber viele Wettkämpfe und Ranglisten nutzen sie noch.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Fettfreie-Masse-Index';

  @override
  String get toolDescFfmi => 'Wie viel Muskel für deine Größe';

  @override
  String get ffmiBodyFat => 'KÖRPERFETT';

  @override
  String ffmiLeanLine(String value) {
    return 'Magermasse: $value';
  }

  @override
  String get ffmiExplain =>
      'Wie der BMI, nur ohne Fett: Er zählt nur deine fettfreie Masse. An deine Größe angepasst, damit Große und Kleine fair verglichen werden.';

  @override
  String get ffmiLevel0 => 'Unterdurchschnittlich';

  @override
  String get ffmiLevel1 => 'Durchschnittlich';

  @override
  String get ffmiLevel2 => 'Überdurchschnittlich';

  @override
  String get ffmiLevel3 => 'Sehr gut';

  @override
  String get ffmiLevel4 => 'Herausragend';

  @override
  String get rpeEffortLabel => 'Anstrengung (RPE)';

  @override
  String get restRowHint => 'Zwischen den Sätzen, außer die Übung hat eine eigene';

  @override
  String get effortRowHint => 'RPE oder RIR bei jedem Satz notieren';

  @override
  String get countdownHint => '3, 2, 1 vor dem ersten Satz';

  @override
  String get keepScreenOnHint => 'Der Bildschirm bleibt beim Training an';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Die Übungszeichnung während des Trainings';

  @override
  String get demoLoopRowHint => 'Ob die Animation wiederholt oder stoppt';

  @override
  String get trainReminderRowHint => 'Eine Erinnerung an Trainingstagen';

  @override
  String get alarmSoundRowHint => 'Was am Ende der Pause klingt';

  @override
  String get alarmStyleRowHint => 'Ob es im Lautlosmodus klingelt';

  @override
  String get recommendedRowHint => 'Übungen, die wir auf der Startseite vorschlagen';

  @override
  String get weightStepSetting => 'Gewichtsschritt';

  @override
  String get weightStepHint => 'Was die Tasten − und + hinzufügen';

  @override
  String get prBestWorkout => 'Bestes Training';

  @override
  String get mergeExercise => 'Zusammenführen';

  @override
  String mergeExerciseInto(String name) {
    return '$name zusammenführen mit…';
  }

  @override
  String get mergeExerciseTitle => 'Übungen zusammenführen?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Der gesamte Verlauf von „$from“ geht auf „$to“ über. „$from“ bleibt in deiner Bibliothek. Das lässt sich nicht rückgängig machen.';
  }

  @override
  String get mergedToast => 'Verlauf zusammengeführt';

  @override
  String get nutrition => 'Ernährung';

  @override
  String get nutritionHomeEmpty => 'Wasser, Protein und Kalorien';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g Protein';
  }

  @override
  String get nutritionToday => 'Heute';

  @override
  String get nutritionYesterday => 'Gestern';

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
  String get nutritionGoals => 'Tagesziele';

  @override
  String get kcalLabel => 'KALORIEN';

  @override
  String get kcalOver => 'drüber';

  @override
  String get waterLabel => 'WASSER';

  @override
  String get waterDone => 'Ziel erreicht';

  @override
  String get waterCustom => 'Andere Menge';

  @override
  String get glassSize => 'Glasgröße';

  @override
  String get supplementsLabel => 'NAHRUNGSERGÄNZUNG';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Tippe eins an, um es hinzuzufügen, oder + für ein eigenes.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Neues Supplement';

  @override
  String get supplementNameHint => 'Kreatin, Vitamin D…';

  @override
  String removeSupplementTitle(String name) {
    return '$name entfernen?';
  }

  @override
  String get removeSupplementBody => 'Die Tage, an denen du es abgehakt hast, werden mit gelöscht.';

  @override
  String get suppCreatine => 'Kreatin';

  @override
  String get suppVitaminD => 'Vitamin D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnesium';

  @override
  String get suppMultivitamin => 'Multivitamin';

  @override
  String get suppCaffeine => 'Koffein';

  @override
  String get myFoods => 'Meine Lebensmittel';

  @override
  String get newFood => 'Neues Lebensmittel';

  @override
  String get editFood => 'Lebensmittel bearbeiten';

  @override
  String get foodNameHint => 'Whey, Haferflocken, Brot…';

  @override
  String get servingLabel => 'PORTION';

  @override
  String get servingHint => '1 Messlöffel · 30 g';

  @override
  String get perServing => 'PRO PORTION';

  @override
  String get servingsLabel => 'Portionen';

  @override
  String get foodPhotoHint => 'Auf einfarbigem Hintergrund wird daraus ein Sticker.';

  @override
  String get cutoutWorking => 'Wird ausgeschnitten…';

  @override
  String get cutoutTry => 'Ausschneiden';

  @override
  String get cutoutKeep => 'Ganzes Foto';

  @override
  String deleteFoodTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get deleteFoodBody => 'Es verschwindet aus deinen Lebensmitteln. Bereits Eingetragenes bleibt.';

  @override
  String get mealBreakfast => 'Frühstück';

  @override
  String get mealLunch => 'Mittagessen';

  @override
  String get mealDinner => 'Abendessen';

  @override
  String get mealSnacks => 'Snacks';

  @override
  String get nothingLogged => 'Noch nichts eingetragen.';

  @override
  String addToMeal(String meal) {
    return 'Zu $meal hinzufügen';
  }

  @override
  String get quickAdd => 'Schnell eintragen';

  @override
  String get quickAddHint => 'Nur die Zahlen, ohne ein Lebensmittel zu speichern.';

  @override
  String get quickAddName => 'Was war es? (optional)';

  @override
  String get logFood => 'Eintragen';

  @override
  String loggedToast(String meal) {
    return 'Zu $meal hinzugefügt';
  }

  @override
  String get entryRemoved => 'Entfernt';

  @override
  String get goalsFromProfile => 'Aus meinem Profil berechnen';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint =>
      'Kalorien aus deinem Profil, 1,8 g Protein und 35 ml Wasser pro kg Körpergewicht.';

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
  String get kcalEaten => 'Gegessen';

  @override
  String get kcalRemaining => 'Übrig';

  @override
  String waterTapHint(String amount) {
    return 'Tippe aufs Glas: + $amount';
  }

  @override
  String get shakeEmpty => 'Tippen, um deinen Shake zu wählen';

  @override
  String shakeTapHint(String name) {
    return 'Tippen: + $name';
  }

  @override
  String get shakePick => 'Dein Shake';

  @override
  String get shakePickHint => 'Tippe aufs Glas und er wird in einem Rutsch eingetragen.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'K';

  @override
  String get fatLetter => 'F';

  @override
  String get addBurnedLabel => 'Verbrannte Kalorien addieren';

  @override
  String get addBurnedHint => 'Verbrannte Kalorien werden aus Trainingsdauer und Körpergewicht geschätzt.';

  @override
  String get amountLabel => 'Menge';

  @override
  String amountIn(String unit) {
    return 'Menge ($unit)';
  }

  @override
  String get bodyweightLabel => 'Gewicht';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel kopiert',
      one: '1 Lebensmittel kopiert',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Bereits Eingetragenes bleibt, wie es ist.';

  @override
  String get fiberLabel => 'Ballaststoffe';

  @override
  String get sugarLabel => 'Zucker';

  @override
  String get sodiumLabel => 'Natrium';

  @override
  String get foodDatabase => 'Lebensmittel-Datenbank';

  @override
  String get kcalBurned => 'Verbrannt';

  @override
  String get mealOptions => 'Mahlzeit-Optionen';

  @override
  String get moreNutrients => 'Ballaststoffe, Zucker und Natrium';

  @override
  String ofGoal(String goal, String unit) {
    return 'von $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'pro 100 $unit';
  }

  @override
  String get perServingShort => 'pro Portion';

  @override
  String get foodCategory => 'KATEGORIE';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count Stück', one: '1 Stück');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Scheiben',
      one: '1 Scheibe',
    );
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Messlöffel',
      one: '1 Messlöffel',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count EL', one: '1 EL');
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count TL', one: '1 TL');
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count Tassen', one: '1 Tasse');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count Gläser', one: '1 Glas');
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Zuletzt';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel',
      one: '1 Lebensmittel',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Umbenennen';

  @override
  String get repeatFrom => 'Wiederholen von';

  @override
  String get repeatNone => 'An anderen Tagen ist für diese Mahlzeit noch nichts eingetragen.';

  @override
  String get restDayGoals => 'Andere Ziele an Ruhetagen';

  @override
  String get trainingDays => 'Trainingstage';

  @override
  String get restDays => 'Ruhetage';

  @override
  String get trainingDay => 'Trainingstag';

  @override
  String get saveAsMeal => 'Als Mahlzeit speichern';

  @override
  String get savedMealNameHint => 'z. B. Übliches Frühstück';

  @override
  String get savedMealToast => 'Mahlzeit gespeichert';

  @override
  String get savedMeals => 'Gespeicherte Mahlzeiten';

  @override
  String get searchFoodsHint => 'Lebensmittel suchen';

  @override
  String get searchFoodsEmpty => 'Suche unter über 500 Lebensmitteln mit Foto oder lege eigene an.';

  @override
  String searchFoodsNone(String query) {
    return 'Nichts gefunden für „$query“. Leg es als eigenes Lebensmittel an.';
  }

  @override
  String get servingWeight => 'GRAMM';

  @override
  String get weekAverage => 'Diese Woche';

  @override
  String get weekAvgEnergy => 'Tagesdurchschnitt';

  @override
  String get weekAvgProtein => 'Protein pro Tag';

  @override
  String get weekEnergyOnTarget => 'Kalorien im Ziel';

  @override
  String get weekProteinOnTarget => 'Protein im Ziel';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g Protein pro Tag';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met von $days Tagen im Ziel';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage eingetragen',
      one: '1 Tag eingetragen',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Noch nichts eingetragen';

  @override
  String get weekOnTargetHint =>
      'Im Ziel: Kalorien höchstens 10 % neben dem Ziel und mindestens 90 % des Proteins.';

  @override
  String get weightGoalLabel => 'Zielgewicht';

  @override
  String weightGoalTitle(String unit) {
    return 'Zielgewicht ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Ziel $weight';
  }

  @override
  String get weightGoalNone => 'Gedrückt halten für ein Ziel';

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
  String get weightGoalReached => 'Ziel erreicht';

  @override
  String weightToLose(String weight) {
    return 'Noch $weight abnehmen';
  }

  @override
  String weightToGain(String weight) {
    return 'Noch $weight zunehmen';
  }

  @override
  String get aminoHis => 'Histidin';

  @override
  String get aminoIle => 'Isoleucin';

  @override
  String get aminoLeu => 'Leucin';

  @override
  String get aminoLys => 'Lysin';

  @override
  String get aminoSaa => 'Methionin';

  @override
  String get aminoAaa => 'Phenylalanin';

  @override
  String get aminoThr => 'Threonin';

  @override
  String get aminoTrp => 'Tryptophan';

  @override
  String get aminoVal => 'Valin';

  @override
  String get animalProtein => 'Tierisches Protein';

  @override
  String get proteinQuality => 'Proteinqualität';

  @override
  String get qualityComplete => 'Vollständig';

  @override
  String get qualityAlmost => 'Fast vollständig';

  @override
  String get qualityIncomplete => 'Unvollständig';

  @override
  String get qualityNoData => 'Noch keine Daten';

  @override
  String get qualityNoDataHint => 'Trage Lebensmittel aus der Datenbank ein, um deine Aminosäuren zu sehen.';

  @override
  String get qualityAllCovered => 'Alle neun essenziellen Aminosäuren sind abgedeckt.';

  @override
  String qualityLimiting(String amino) {
    return 'Zu wenig $amino. Kombiniere es mit Lebensmitteln, die viel davon haben.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Berechnet mit $pct % deines Proteins: eigene Lebensmittel haben keine Aminosäure-Daten.';
  }

  @override
  String get fatTypes => 'Fettarten';

  @override
  String get fatSaturated => 'Gesättigt';

  @override
  String get fatMono => 'Einfach';

  @override
  String get fatPoly => 'Mehrfach';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Gesättigt $grams g von max. $limit g (10 % der Kalorien)';
  }

  @override
  String get sugarSodium => 'Zucker und Natrium';

  @override
  String get shakeCard => 'Proteinshake';

  @override
  String get mealOther => 'Mahlzeit';

  @override
  String get mealAdd => 'Mahlzeit hinzufügen';

  @override
  String get mealAddHint => 'z. B. Pre-Workout';

  @override
  String get mealsOfDay => 'Mahlzeiten des Tages';

  @override
  String get mealsHint =>
      'Leg so viele an, wie du willst. Löschst du eine, wandert ihr Inhalt in die darüber.';

  @override
  String get trackersTitle => 'Anpassen';

  @override
  String get trackersHint => 'Zeig nur, was du verfolgen willst.';

  @override
  String get trackersDaily => 'Tagesübersicht';

  @override
  String get trackersDetail => 'Im Detail';

  @override
  String get trackersCards => 'Karten';

  @override
  String get prepTitle => 'Meal Prep';

  @override
  String get prepNewShort => 'Neue Charge';

  @override
  String get prepNew => 'Neue Charge';

  @override
  String get prepEdit => 'Charge bearbeiten';

  @override
  String get prepHint => 'Den ganzen Topf einmal eintragen und dann Stück für Stück essen.';

  @override
  String get prepEmpty =>
      'Für mehrere Tage gekocht? Einmal eintragen und dann nur sagen, wie viel vom Rest du gegessen hast.';

  @override
  String get prepNameHint => 'z. B. Hähnchen mit Reis';

  @override
  String get prepDefaultName => 'Charge';

  @override
  String get prepIngredients => 'Zutaten';

  @override
  String get prepAddIngredient => 'Zutat hinzufügen';

  @override
  String get prepCookedWeight => 'GEWICHT GEKOCHT';

  @override
  String prepCookedHint(String grams) {
    return 'Wieg den Topf gekocht für genaue Werte. Leer = Rohgewicht gesamt ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Gib das gekochte Gewicht an: einige Zutaten haben keine Grammangabe.';

  @override
  String prepLeftOf(String left, String total) {
    return '$left übrig von $total';
  }

  @override
  String get prepOfWhatsLeft => '% vom Rest';

  @override
  String get prepAll => 'Alles';

  @override
  String prepLogAmount(String grams) {
    return '$grams eintragen';
  }

  @override
  String get prepWeighLeft => 'Rest wiegen';

  @override
  String get prepFinished => 'Diese Charge ist aufgegessen.';

  @override
  String get approxValues => 'Ungefähr';

  @override
  String get editValues => 'Werte bearbeiten';

  @override
  String get editValuesHint =>
      'Ändert nur diesen Eintrag. Um das Lebensmittel künftig zu korrigieren, bearbeite es unter Meine Lebensmittel.';

  @override
  String get editLibraryHint => 'Wird als eigenes Lebensmittel gespeichert, mit demselben Foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy pro 100 $unit';
  }

  @override
  String get rawLabel => 'Roh';

  @override
  String get cookedLabel => 'Gekocht';

  @override
  String get rawHint => 'Gewicht vor dem Kochen';

  @override
  String cookedHint(String factor) {
    return 'Gewicht nach dem Kochen (×$factor des Rohgewichts)';
  }

  @override
  String get servingsUnit => 'Portionen';

  @override
  String logAmount(String energy) {
    return 'Eintragen · $energy';
  }

  @override
  String get catFruit => 'Obst';

  @override
  String get catVeg => 'Gemüse';

  @override
  String get catMeat => 'Fleisch';

  @override
  String get catFish => 'Fisch';

  @override
  String get catEgg => 'Eier';

  @override
  String get catDairy => 'Milchprodukte';

  @override
  String get catGrain => 'Getreide';

  @override
  String get catBakery => 'Brot';

  @override
  String get catLegume => 'Hülsenfrüchte';

  @override
  String get catNut => 'Nüsse';

  @override
  String get catOil => 'Öle';

  @override
  String get catPantry => 'Vorrat';

  @override
  String get catDrink => 'Getränke';

  @override
  String get catSauce => 'Soßen';

  @override
  String get catSpice => 'Gewürze';

  @override
  String get searchFoodsPrompt => 'Was hast du gegessen?';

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
      'Such ein Lebensmittel oder fotografier deins: hier erscheinen die, die du am häufigsten einträgst.';

  @override
  String get repeatEntry => 'Nochmal';

  @override
  String get notifSuppChannel => 'Nahrungsergänzung';

  @override
  String get notifSuppChannelWhy => 'Tägliche Erinnerung an deine Supplements';

  @override
  String get energySplit => 'Woher die Kalorien kommen';

  @override
  String get typicalServing => 'Typische Portion';

  @override
  String cookedYieldLine(String factor) {
    return 'Wiegt $factor× so viel wie roh';
  }

  @override
  String get readyDishes => 'Gerichte';

  @override
  String weightLastLine(String weight) {
    return 'Letzte Wägung $weight';
  }

  @override
  String get proteinAnimalShort => 'Tierisch';

  @override
  String get proteinPlantShort => 'Pflanzlich';

  @override
  String kcalFromMacros(String value) {
    return 'Diese Makros ergeben etwa $value';
  }

  @override
  String get useValue => 'Übernehmen';

  @override
  String get suppRowHint => 'Tippen zum Abhaken · Halten für Details';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dosis';

  @override
  String get suppDoseHint => '5 g, 2 Kapseln…';

  @override
  String get suppRemind => 'Erinnern';

  @override
  String mealPlanDefault(int n) {
    return 'Plan $n';
  }

  @override
  String get mealPlansTitle => 'Ernährungspläne';

  @override
  String get mealPlanNew => 'Neuer Plan';

  @override
  String fromPlan(String name) {
    return 'Aus $name';
  }

  @override
  String get logPlan => 'Eintragen';

  @override
  String get planFromDay => 'Diesen Tag kopieren';

  @override
  String get planNewHint =>
      'Plane deine Tage wie deine Trainingspläne und trage dann eine ganze Mahlzeit mit einem Tipp ein.';

  @override
  String get planLogDay => 'Leere Mahlzeiten eintragen';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Lebensmittel eingetragen',
      one: '1 Lebensmittel eingetragen',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Kein Plan';

  @override
  String get planWeekHint => 'Tippe auf einen Tag, um ihm einen Plan zu geben.';

  @override
  String get planDuplicate => 'Duplizieren';

  @override
  String planDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get planDeleteBody => 'Deine Routinen bleiben. Nur diese gespeicherte Woche wird entfernt.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Ernährung';

  @override
  String get nutritionBetaHint => 'Mahlzeiten, Wasser und Supplements';

  @override
  String get nutritionAboutTitle => 'Über Ernährung';

  @override
  String get nutritionAboutSub => 'Was es ist und was es nie sein wird.';

  @override
  String get nutritionAboutWhatTitle => 'Teil deines Trainings';

  @override
  String get nutritionAboutWhat =>
      'Eine einfache Art, Mahlzeiten, Wasser, Protein und Supplements direkt neben deinen Workouts festzuhalten. StrideLift ist zuerst eine Gym-App: Ernährung ist da, damit du alles an einem Ort hast, nicht um eine richtige Diät-App zu ersetzen.';

  @override
  String get nutritionAboutScanTitle => 'Kein Scanner, niemals';

  @override
  String get nutritionAboutScan =>
      'Einen Barcode zu scannen und alles automatisch ausgefüllt zu bekommen, wäre praktisch. Aber dafür braucht es Internet und eine riesige Online-Lebensmitteldatenbank, und was du isst, landet auf fremden Servern. Diese Daten zeigen, wann du isst, was du isst und wie du auf deinen Körper achtest, und sie können für Werbung genutzt oder an große Konzerne weitergegeben werden. Deshalb gibt es keinen Scanner, und es wird auch keinen geben.';

  @override
  String get nutritionAboutLocalTitle => 'Alles auf deinem Handy';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Noch in der Beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Wenn dir etwas fehlt, schlag es auf GitHub vor. Nur keinen Scanner und keine größere Lebensmitteldatenbank: Abgesehen von deiner Privatsphäre würde das die App viel schwerer machen. Brauchst du Ernährung nicht? Schalte sie in den Einstellungen aus, deine Daten bleiben erhalten.';

  @override
  String get nutritionAboutSuggest => 'Idee vorschlagen';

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
  String get nutritionAboutOk => 'Verstanden';

  @override
  String get planShare => 'Teilen';

  @override
  String get planImport => 'Plan importieren';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Pläne importiert',
      one: '1 Plan importiert',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Diese Datei enthält keine Ernährungspläne.';

  @override
  String get planMoveUp => 'Nach oben';

  @override
  String get planMoveDown => 'Nach unten';

  @override
  String get cutoutEdit => 'Ausschnitt nachbessern';

  @override
  String get cutoutEditHint =>
      'Ziehen zum Radieren oder Wiederherstellen. Tippe auf einen Bereich, um ihn ganz zu entfernen oder zurückzuholen. Mit zwei Fingern zoomen.';

  @override
  String get cutoutErase => 'Radieren';

  @override
  String get cutoutRestore => 'Wiederherstellen';

  @override
  String get cutoutReset => 'Zurück zu automatisch';

  @override
  String get cutoutByHand => 'Von Hand ausschneiden';

  @override
  String notifSuppTitleFor(String names) {
    return 'Zeit für: $names';
  }

  @override
  String get notifSuppTap => 'Hake es in StrideLift ab, sobald du es genommen hast.';

  @override
  String get suppNoneToday => 'Heute nichts einzunehmen.';

  @override
  String get suppOtherDays => 'Andere Tage';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Alle $n Tage', one: 'Jeden Tag');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Jeden Tag';

  @override
  String suppFromDate(String date) {
    return 'ab $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'bis $date';
  }

  @override
  String get suppSomeDays => 'An bestimmten Tagen';

  @override
  String get suppEveryShort => 'Alle X Tage';

  @override
  String get suppWhen => 'Wann';

  @override
  String get suppEveryLead => 'Alle';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Tage', one: 'Tag');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Beginn';

  @override
  String get suppEnds => 'Ende';

  @override
  String get suppTomorrow => 'Morgen';

  @override
  String get suppPickDate => 'Datum wählen';

  @override
  String get suppNever => 'Nie';

  @override
  String get suppOneWeek => 'In 1 Woche';

  @override
  String get suppOneMonth => 'In 1 Monat';

  @override
  String get planPickHint => 'Wähle den Plan für diesen Tag oder erstelle einen neuen.';

  @override
  String planSetForDay(String day) {
    return 'Plan für $day festgelegt';
  }

  @override
  String get planSaved => 'Plan gespeichert';

  @override
  String get planDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get planDiscardBody => 'Was du geändert hast, wird nicht gespeichert.';

  @override
  String get planDiscard => 'Verwerfen';

  @override
  String get planEdit => 'Plan bearbeiten';

  @override
  String get planNameHint => 'Sommer, Reise…';

  @override
  String get planDaysQuestion => 'An welchen Tagen?';

  @override
  String get planDaysHint =>
      'An diesen Tagen erscheint er unter Ernährung, damit du ihn mit einem Tipp einträgst.';

  @override
  String get planDaysNone => 'Wähle mindestens einen Tag, sonst erscheint er nirgends.';

  @override
  String get planNothingToLog => 'Diese Mahlzeiten sind schon eingetragen';

  @override
  String get planSave => 'Plan speichern';

  @override
  String get planToday => 'Heutiger Plan';

  @override
  String get planLogRest => 'Den Rest eintragen';

  @override
  String get dishNew => 'Mein Gericht erstellen';

  @override
  String get dishNewHint => 'Wähle Zutaten und Mengen, speichere es und trage es mit einem Tipp ein.';

  @override
  String get dishEdit => 'Gericht bearbeiten';

  @override
  String get dishNameHint => 'z. B. Omas Linsen';

  @override
  String get dishIngredients => 'Zutaten';

  @override
  String get dishEmptyHint => 'Füge hinzu, was hineinkommt, mit der Menge, die du sonst isst.';

  @override
  String get dishSave => 'Gericht speichern';

  @override
  String get dishNeedsName => 'Gib ihm einen Namen';

  @override
  String get dishNeedsItems => 'Füge mindestens eine Zutat hinzu';

  @override
  String get suppHistory => 'Letzte 14 Tage';

  @override
  String suppTakenOf(int n, int total) {
    return '$n von $total genommen';
  }

  @override
  String get suppNoReminder => 'Keine Erinnerung';

  @override
  String get suppMarkTaken => 'Als genommen markieren';

  @override
  String get suppUnmark => 'Markierung aufheben';

  @override
  String get suppEdit => 'Bearbeiten';

  @override
  String get mealMoveTo => 'Verschieben nach';

  @override
  String get mealClear => 'Mahlzeit leeren';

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
  String get mealCleared => 'Mahlzeit geleert';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lebensmittel verschoben',
      one: '1 Lebensmittel verschoben',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Ganzen Tag wiederholen';

  @override
  String createFoodNamed(String name) {
    return '„$name“ erstellen';
  }

  @override
  String get entryDay => 'Tag';

  @override
  String get movedToDay => 'Verschoben';

  @override
  String get favFoodsHint => 'Tippe bei einem Lebensmittel auf ☆';

  @override
  String get favFoodsEmpty => 'Tippe bei einem Lebensmittel auf den Stern, um es hier griffbereit zu haben.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mahlzeiten',
      one: '1 Mahlzeit',
    );
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty =>
      'Speichere eine Mahlzeit über ihr •••-Menü oder stelle dein eigenes Gericht zusammen.';

  @override
  String get sugarLimitLabel => 'Zuckerlimit';

  @override
  String get sodiumLimitLabel => 'Natriumlimit';

  @override
  String get waterOptions => 'Wasser-Optionen';

  @override
  String get waterNone => 'Noch kein Wasser eingetragen.';

  @override
  String get waterDailyGoal => 'Wasser pro Tag';

  @override
  String get trackersScreen => 'Bildschirm';

  @override
  String get vesselMotion => 'Bewegtes Wasser und Shake';

  @override
  String get vesselMotionHint =>
      'Schalte es aus, wenn der Bildschirm träge wirkt: Die Gläser füllen sich weiter, sie bewegen sich nur nicht mehr.';

  @override
  String get planFixedWeek => 'Feste Woche';

  @override
  String get planRotation => 'Rotation';

  @override
  String get rotationTitle => 'ROTATION';

  @override
  String get rotationHint => 'Dran ist immer die nächste nach deinem letzten Training, egal welcher Tag.';

  @override
  String get rotationEmpty => 'Füge deine Routinen in der Reihenfolge hinzu, in der du sie machst: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done von $total in dieser Runde erledigt';
  }

  @override
  String get rotationNext => 'Als Nächstes';

  @override
  String get rotationAdd => 'Routinen hinzufügen';

  @override
  String get rotationPickHint => 'Sie kommen in der Reihenfolge, in der du sie antippst.';

  @override
  String get rotationSkip => 'Zur nächsten springen';

  @override
  String get rotationRestart => 'Neue Runde starten';

  @override
  String get rotationMakeNext => 'Als Nächstes machen';

  @override
  String get rotationRemove => 'Aus der Rotation entfernen';

  @override
  String rotationPlace(int n, int total) {
    return '$n von $total in der Rotation';
  }

  @override
  String get moveToDay => 'Auf einen anderen Tag legen';

  @override
  String get moveToDayHint => 'Nur dieses Mal; dein Wochenplan bleibt gleich.';

  @override
  String get movedToast => 'Training verschoben';

  @override
  String get backToPlan => 'Zurück zum Wochenplan';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get untrainedTab => 'Untrainiert';

  @override
  String get untrainedRecent => 'Kürzlich';

  @override
  String get untrainedLong => 'Lange her';

  @override
  String untrainedWaiting(String list) {
    return 'Am längsten nicht dran: $list';
  }

  @override
  String get untrainedAllRecent => 'Jeder Muskel hat diese Woche gearbeitet. Stark.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Vor $n Tagen',
      one: 'Gestern trainiert',
      zero: 'Heute trainiert',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Noch nicht trainiert';

  @override
  String get layoutSetting => 'Trainingsansicht';

  @override
  String get layoutCards => 'Karten';

  @override
  String get layoutList => 'Liste';

  @override
  String get layoutHint =>
      'Karten zeigen eine Übung nach der anderen. Die Liste zeigt das ganze Training auf einem Bildschirm, Satz für Satz.';

  @override
  String get layoutRowHint => 'Eine Übung nach der anderen oder alles als Liste';

  @override
  String get previousCol => 'LETZTES';

  @override
  String get usePrevious => 'Werte vom letzten Mal übernehmen';

  @override
  String get skipShort => 'Überspringen';

  @override
  String get moveUp => 'Nach oben';

  @override
  String get moveDown => 'Nach unten';

  @override
  String get widgetNutritionOff =>
      'Schalte Ernährung unter Einstellungen › Beta ein, um dieses Widget zu nutzen.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Wähle deinen Shake';

  @override
  String get heatRangeSetting => 'Aktivitätskalender';

  @override
  String get heatRangeWeeks => '12 Wochen';

  @override
  String get heatRangeYear => '12 Monate';

  @override
  String get heatRangeHint =>
      '12 Monate zeigen das ganze Jahr. Wisch seitlich, um zurückzugehen – bis zu deinem ersten Training.';

  @override
  String get pdfPlan => 'Plan als PDF';

  @override
  String get pdfPlanHint =>
      'Ein sauberes Blatt mit deiner Woche und jeder Routine – zum Drucken oder Senden.';

  @override
  String get pdfExport => 'Als PDF exportieren';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'Das ist ein Shake';

  @override
  String get shakeTagHint => 'Erscheint unter Dein Shake';

  @override
  String get shakeNone => 'Markiere deine Shakes und nur diese erscheinen hier.';

  @override
  String get shakeMarkLabel => 'ALS SHAKE MARKIEREN';

  @override
  String get shakeNew => 'Neuer Shake';

  @override
  String get shakeUntag => 'Kein Shake';

  @override
  String get pdfKicker => 'TRAININGSPLAN';

  @override
  String get pdfStatDays => 'TAGE / WOCHE';

  @override
  String get pdfStatMinutes => 'MIN / TRAINING';

  @override
  String pdfMinutes(int n) {
    return '≈ $n Min.';
  }

  @override
  String get workoutNotesTitle => 'Übungsnotizen';

  @override
  String get workoutNoteEvery => 'Jedes Mal';

  @override
  String get workoutNoteNext => 'Nächstes Mal';

  @override
  String get workoutNoteEveryHint =>
      'Erscheint bei jeder Ausführung. Ideal für Sitz- oder Seilzug-Einstellungen.';

  @override
  String get workoutNoteNextHint => 'Erscheint nur beim nächsten Mal, dann verschwindet sie.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Vom letzten Mal · $date';
  }

  @override
  String get workoutNoteHint => 'Sitz auf Loch 2, Seilzug auf 19…';

  @override
  String get notePinWorkout => 'Im Training zeigen';

  @override
  String get assistedSetting => 'Unterstützte Maschine';

  @override
  String get assistedSettingHint =>
      'Das Gewicht hilft dir, also ist weniger besser: Rekorde und Vorschläge gehen nach unten.';

  @override
  String get assistedRecordHint => 'Wenigste Hilfe';

  @override
  String get trainAgainLabel => 'Noch nicht trainiert? Nochmal erinnern';

  @override
  String get trainAgainOff => 'Nein';

  @override
  String trainAgainAfter(int n) {
    return '+$n Std.';
  }

  @override
  String get trainAgainHint => 'Nur einmal und nur, wenn du an dem Tag noch kein Training eingetragen hast.';

  @override
  String get notifTrainAgainBody => 'Du hast heute noch Zeit zu trainieren.';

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
    return 'leichter: $n Trainings in Folge ohne alle Wdh.';
  }

  @override
  String get historyTitle => 'Verlauf';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n TRAININGS', one: '1 TRAINING');
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Keine Trainings in diesem Monat';

  @override
  String get historyEmptyHint => 'Wisch zur Seite oder nutze die Pfeile für andere Monate.';

  @override
  String historyMore(int n) {
    return '+$n weitere';
  }

  @override
  String get stopwatch => 'Stoppuhr';

  @override
  String get proteinSource => 'Proteinquelle';

  @override
  String get proteinMixedShort => 'Gemischt';

  @override
  String get kcalActive => 'aktiv';

  @override
  String get kcalEstimated => 'geschätzt';

  @override
  String get kcalYours => 'dein Wert';

  @override
  String kcalTotalRest(String value) {
    return '$value insgesamt, inklusive Ruheumsatz';
  }

  @override
  String get inclineLabel => 'Steigung';

  @override
  String get kcalUseOwn => 'Meinen Wert nutzen';

  @override
  String get kcalBackToEstimate => 'Zurück zur Schätzung';

  @override
  String get kcalNeedsData => 'Gib Distanz und Zeit ein, um die Kalorien zu schätzen';

  @override
  String get kcalHowEstimated => 'Geschätzt aus Distanz, Zeit, Steigung und deinem Gewicht (ACSM-Formel).';

  @override
  String get kcalOwnTitle => 'Aktive Kalorien';

  @override
  String get planMine => 'Mein Plan';

  @override
  String get planNew => 'Neuer Plan';

  @override
  String get planSaveWeek => 'Diese Woche speichern';

  @override
  String get planSaveWeekHint => 'Behalte die aktuelle Woche als Plan, zu dem du zurückkehren kannst';

  @override
  String get planEmptyWeek => 'Leere Woche beginnen';

  @override
  String get planEmptyWeekHint => 'Deine aktuelle Woche bleibt als Plan gespeichert';

  @override
  String get planName => 'Name des Plans';

  @override
  String get planRename => 'Umbenennen';

  @override
  String get planDelete => 'Plan löschen';

  @override
  String get plansHint => 'Änderungen an der Woche werden im gewählten Plan gespeichert';

  @override
  String get progression => 'Progression';

  @override
  String get progManual => 'Manuell';

  @override
  String get progManualHint => 'Keine Vorschläge: du wählst jedes Gewicht.';

  @override
  String get progLinear => 'Linear';

  @override
  String get progLinearHint => 'Schaffst du alle Wiederholungen, steigt das Gewicht.';

  @override
  String get progDouble => 'Doppelte Progression';

  @override
  String get progDoubleHint => 'Mehr Wiederholungen bis zum oberen Ende, dann mehr Gewicht.';

  @override
  String get progVolume => 'Wdh., Sätze und Gewicht';

  @override
  String get progVolumeHint => 'Wiederholungen bis oben, dann ein Satz mehr, dann mehr Gewicht.';

  @override
  String get progAmrap => 'Letzter Satz bis zum Maximum';

  @override
  String get progAmrapHint =>
      'Letzter Satz: so viele Wiederholungen wie möglich. Doppeltes Ziel, doppelter Sprung.';

  @override
  String get progStep => 'Gewichtssprung';

  @override
  String get progRange => 'Wiederholungsbereich';

  @override
  String get progSets => 'Sätze';

  @override
  String get progDeload => 'Leichter nach';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Fehlversuchen',
      one: '1 Fehlversuch',
    );
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Reduzieren um';

  @override
  String get progApply => 'Nächstes Training ausfüllen';

  @override
  String get progApplyHint => 'Aus: erscheint nur als Vorschlag.';

  @override
  String get nextMoreReps => 'gleiches Gewicht, eine Wdh. mehr';

  @override
  String get nextAddSet => 'ein Satz mehr';

  @override
  String get nextAmrap => 'letzter Satz: so viele wie möglich';

  @override
  String leftAfterKcal(String kcal) {
    return 'Dir bleiben $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Dir bleiben $kcal und $grams g Protein';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal über deinem Ziel';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit pro Tag';
  }

  @override
  String get byZone => 'Nach Bereich';

  @override
  String get importAlreadyHave => 'Diese Routinen hast du schon. Du kannst sie als Kopie erneut hinzufügen.';

  @override
  String get importAsCopy => 'Als Kopie hinzufügen';

  @override
  String get routineExerciseNote => 'Routinennotiz';

  @override
  String get importRoutineNotes => 'Fehlende Routinennotizen hinzufügen';

  @override
  String get routineNotesAdded => 'Routinennotizen hinzugefügt';

  @override
  String get importOwned => 'Schon da';

  @override
  String get setDuplicated => 'Satz dupliziert';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Ein Satz, aufgeteilt in kleine Blöcke mit 15–30 Sekunden Pause dazwischen. Trag die Gesamtwiederholungen ein.';

  @override
  String timesBodyweight(String value) {
    return '$value× dein Körpergewicht';
  }

  @override
  String get archiveRoutine => 'Routine archivieren';

  @override
  String get routineArchived => 'Routine archiviert';

  @override
  String get archivedRoutines => 'Archiviert';

  @override
  String get autoBackup => 'Automatische Sicherung';

  @override
  String get autoBackupHint =>
      'Speichert eine ZIP mit allen Daten in einem Ordner deiner Wahl. Synchronisiere ihn mit Nextcloud, Syncthing oder einer anderen App, damit die Kopie nicht nur auf dem Handy liegt.';

  @override
  String get autoBackupFolder => 'Ordner wählen';

  @override
  String get autoBackupNoFolder => 'Noch kein Ordner';

  @override
  String get autoBackupOff => 'Aus';

  @override
  String get autoBackupWorkout => 'Nach jedem Training';

  @override
  String get autoBackupDaily => 'Einmal am Tag';

  @override
  String get autoBackupWeekly => 'Einmal pro Woche';

  @override
  String get autoBackupOnLeave => 'Beim Verlassen der App';

  @override
  String get autoBackupKeep => 'Kopien behalten';

  @override
  String get autoBackupNow => 'Jetzt sichern';

  @override
  String autoBackupLast(String when) {
    return 'Letzte Sicherung $when';
  }

  @override
  String get autoBackupNever => 'Noch keine Sicherung';

  @override
  String get autoBackupLost => 'Die letzte Sicherung ging nicht. Wähle den Ordner erneut.';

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
  String get autoBackupSaved => 'Sicherung gespeichert';

  @override
  String get prepPortions => 'Portionen';

  @override
  String get rotationAddRest => 'Ruhetag hinzufügen';

  @override
  String get rotationRestHint => 'Geht am nächsten Tag von selbst weiter';

  @override
  String get rotationRestToday => 'Heute';

  @override
  String get rotationSkipRest => 'Diesen Ruhetag überspringen';

  @override
  String rotationRestUpNext(String name) {
    return 'Danach: $name';
  }

  @override
  String get trainAnyway => 'Trotzdem trainieren';

  @override
  String get healthTitle => 'Gesundheit';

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
  String get healthSetting => 'Gesundheitsdaten';

  @override
  String get healthSettingHint => 'Health-Connect-Daten in Fortschritt';

  @override
  String get healthPickTitle => 'Gesundheitsdaten';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Herz';

  @override
  String get healthGroupVitals => 'Vitalwerte';

  @override
  String get healthGroupActivity => 'Aktivität';

  @override
  String get healthRestingHr => 'Ruhepuls';

  @override
  String get healthHeartRate => 'Durchschnittspuls';

  @override
  String get healthHrv => 'Herzfrequenzvariabilität';

  @override
  String get healthSpo2 => 'Blutsauerstoff';

  @override
  String get healthRespiration => 'Atemfrequenz';

  @override
  String get healthBloodPressure => 'Blutdruck';

  @override
  String get healthTemperature => 'Körpertemperatur';

  @override
  String get healthSleep => 'Schlaf';

  @override
  String get healthDistance => 'Distanz';

  @override
  String get healthFloors => 'Gestiegene Etagen';

  @override
  String get healthElevation => 'Höhenmeter';

  @override
  String get healthActiveKcal => 'Aktive Kalorien';

  @override
  String get healthNoData => 'Noch keine Daten';

  @override
  String get healthReadFailed => 'Konnte nicht gelesen werden';

  @override
  String get healthAllow => 'Tippen zum Erlauben';

  @override
  String get healthLast7 => 'Letzte 7 Tage';

  @override
  String get healthAvg30 => 'Ø 30 Tage';

  @override
  String get healthLow => 'Niedrigster';

  @override
  String get healthHigh => 'Höchster';

  @override
  String get healthFrom => 'Aus Health Connect · letzte 30 Tage';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'Atemz./min';

  @override
  String get weekTab => 'Woche';

  @override
  String get muscleSetsList => 'Sätze pro Muskel';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Optional. Lass leer, was nicht auf dem Etikett steht.';

  @override
  String get sessionPhotos => 'Trainingsfotos';

  @override
  String get sessionPhotosAdd => 'Fotos hinzufügen';

  @override
  String get sessionPhotosHint => 'Sie landen auch in Deine Fotos.';

  @override
  String get ladderTitle => 'Progression';

  @override
  String get ladderHint =>
      'Ordne die Schritte von leicht nach schwer. Schaffst du zwei Einheiten hintereinander 3 Sätze à 8 (5 bei langsamen), schlägt StrideLift den nächsten vor.';

  @override
  String get ladderBuiltIn =>
      'Basiert auf der Progression der App. Füge Schritte hinzu, entferne oder sortiere sie, dann gehört sie zu dieser Routine.';

  @override
  String get ladderNone => 'Noch keine. Tippen, um eine zu erstellen.';

  @override
  String ladderStep(int n, int total) {
    return 'Schritt $n von $total';
  }

  @override
  String get ladderAdd => 'Schritt hinzufügen';

  @override
  String get ladderInRoutine => 'In der Routine';

  @override
  String get ladderClear => 'Die der App nutzen';

  @override
  String get ladderPick => 'Schritt wählen';

  @override
  String get periodWeek => 'diese Woche';

  @override
  String get periodMonth => 'diesen Monat';

  @override
  String get periodYear => 'dieses Jahr';

  @override
  String get periodAll => 'insgesamt';

  @override
  String get settingsSearch => 'Einstellungen durchsuchen';

  @override
  String get settingsNoResults => 'Keine Einstellung mit diesem Namen';

  @override
  String get settingsGroupApp => 'Deine App';

  @override
  String get settingsGroupHome => 'Start und Extras';

  @override
  String get settingsGroupData => 'Daten und Hilfe';

  @override
  String get healthAllowAll => 'Alle einschalten';

  @override
  String get healthSeeAll => 'Alle ansehen';

  @override
  String get healthPinTitle => 'Auf der Karte';

  @override
  String get healthPinHint => 'Wähl bis zu 3 für die Fortschritt-Karte.';

  @override
  String get blurSetting => 'Unschärfe-Effekte';

  @override
  String get blurSettingHint => 'Aus, wenn dein Handy langsam ist';

  @override
  String get lowEndTitle => 'Dein Handy hat wenig Speicher';

  @override
  String get lowEndBody =>
      'Ohne Unschärfe läuft alles flüssiger darauf. Du kannst sie unter Einstellungen → Allgemein wieder einschalten.';

  @override
  String get lowEndOff => 'Unschärfe ausschalten';

  @override
  String get lowEndKeep => 'Beibehalten';

  @override
  String get momentsThisMonth => 'Diesen Monat';

  @override
  String get momentsDays => 'Tage mit Foto';

  @override
  String get awardsPick => 'Fürs Profil auswählen';

  @override
  String get awardsPickHint => 'Tipp die an, die du im Profil willst';

  @override
  String get gymPassPicture => 'Ein Foto des Codes speichern';

  @override
  String get gymPassPictureHint =>
      'Für Codes, die die App nicht lesen kann: zeigt dein Foto mit voller Helligkeit';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Foto speichern';

  @override
  String get gymPassChangePicture => 'Foto ändern';

  @override
  String get cropTitle => 'Code zuschneiden';

  @override
  String get cropHint => 'Zieh die Ecken, bis nur der Code drin ist';

  @override
  String get rotatePhoto => 'Drehen';

  @override
  String get cardioNoSets => 'Cardio zählt nicht zu deinen Wochensätzen pro Muskel';

  @override
  String get countsAsWater => 'Zählt als Wasser';

  @override
  String get countsAsWaterHint => 'Für Shakes mit Wasser: Beim Eintragen zählt es auch zu deinem Wasser';

  @override
  String get waterPerServing => 'Wasser pro Portion';

  @override
  String get estOneRm => 'geschätztes 1RM';

  @override
  String get newInWorkout => 'Neu in diesem Training';

  @override
  String newInWorkoutHint(String routine) {
    return 'Füg es mit den Sätzen von eben zu $routine hinzu. Der Rest des Plans bleibt gleich.';
  }

  @override
  String get addedToRoutine => 'Hinzugefügt';

  @override
  String get addShort => 'Hinzufügen';

  @override
  String get allTimeLifted => 'GEHOBEN';

  @override
  String get pctBodyweight => '% Körpergewicht';

  @override
  String get ofBodyweight => 'deines Körpergewichts';

  @override
  String get recoveryStateMid => 'Erholt sich';

  @override
  String get recoveryStateReady => 'Bereit';

  @override
  String recoveringIn(String time) {
    return 'Erholt in $time';
  }

  @override
  String readyIn(String time) {
    return 'Bereit in $time';
  }

  @override
  String get recoveryReadyNow => 'Bereit fürs nächste Training';

  @override
  String get restAfterThisSet => 'Pause nach diesem Satz';

  @override
  String restUsual(String time) {
    return 'Üblich: $time';
  }

  @override
  String get restJustToday => 'Nur für diesen Satz, heute';

  @override
  String get restUseUsual => 'Zurück zur üblichen Pause';

  @override
  String get restChange => 'Ändern';

  @override
  String get noRestTimer => 'Kein Timer';

  @override
  String get sessionMuscles => 'Muskeln in diesem Training';

  @override
  String get sessionMusclesHint =>
      'Blass kommt noch, kräftig ist erledigt. Sätze pro Muskel, Nebenmuskeln zählen halb.';

  @override
  String get miniBodySetting => 'Kleine Muskelkarte bei Plänen';

  @override
  String get miniBodySettingHint => 'Muskeln jeder Routine';

  @override
  String get balanceTitle => 'Kraftbalance';

  @override
  String get balanceWhy => 'So funktioniert es';

  @override
  String get balanceGood => 'Deine Grundübungen sind im Gleichgewicht';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift hinkt hinterher: etwa $gap fehlen';
  }

  @override
  String get balanceHint =>
      'Vergleicht deine geschätzten 1RM der letzten 4 Monate mit klassischen Verhältnissen: Kniebeuge 100 %, Kreuzheben 120 %, Bankdrücken 75 %, Rudern 52 %, Schulterdrücken 45 %. Eine Übung weit unter den anderen ist meist eine Schwachstelle.';

  @override
  String get balanceEven => 'Im Gleichgewicht';

  @override
  String get balanceBehindShort => 'Hinten';

  @override
  String get balanceAheadShort => 'Vorne';

  @override
  String get holdProgress => 'Steigerung über Zeit';

  @override
  String get holdProgressHint => 'Mehr Sekunden, wenn du jeden Satz hältst';

  @override
  String holdProgressOn(int s) {
    return '+$s s jedes Mal, wenn du jeden Satz hältst';
  }

  @override
  String get paceTitle => 'Wochentempo';

  @override
  String get paceOn => 'Im Plan';

  @override
  String get paceTooFast => 'Schneller als dein Bereich';

  @override
  String get paceTooSlow => 'Langsamer als dein Bereich';

  @override
  String get paceWrongWay => 'In die falsche Richtung';

  @override
  String get paceDrifting => 'Mehr Bewegung, als Halten erlaubt';

  @override
  String get paceSetAim => 'Tippe, um dein Ziel festzulegen';

  @override
  String get paceBasis =>
      'Trend deiner Wiegungen der letzten 3 Wochen, damit ein salziges Abendessen dich nicht täuscht.';

  @override
  String get paceAimTitle => 'Was ist dein Ziel?';

  @override
  String get paceAimHint => 'Die Karte zeigt, ob dein Wochentempo passt';

  @override
  String get paceLose => 'Abnehmen';

  @override
  String get paceHold => 'Halten';

  @override
  String get paceGain => 'Zunehmen';

  @override
  String get paceAuto => 'Automatisch';

  @override
  String get paceLoseRange => '0,5 bis 1 % deines Gewichts pro Woche';

  @override
  String get paceHoldRange => 'Innerhalb von 0,25 % pro Woche';

  @override
  String get paceGainRange => '0,25 bis 0,5 % deines Gewichts pro Woche';

  @override
  String get paceAutoHint => 'Aus deinem Zielgewicht';

  @override
  String get weekShort => 'Wo.';

  @override
  String get weightStack => 'Gewichtsblock';

  @override
  String get weightStackHint =>
      'Die Gewichte, die diese Maschine wirklich hat. + und −, Steigerung und Deloads landen nur darauf.';

  @override
  String get weightStackOff => 'Aus: normale Gewichtsschritte';

  @override
  String get stackFrom => 'Von';

  @override
  String get stackTo => 'Bis';

  @override
  String get stackEvery => 'Alle';

  @override
  String get stackFill => 'Block füllen';

  @override
  String get stackTapToFix => 'Tippe auf ein Gewicht, um ein ungerades zu korrigieren oder zu entfernen.';

  @override
  String get stackAddWeight => 'Gewicht hinzufügen';

  @override
  String get stackEditWeight => 'Gewicht am Stift';

  @override
  String get stackClear => 'Block entfernen';

  @override
  String stackCount(int n) {
    return '$n Gewichte';
  }

  @override
  String get healthLinksTitle => 'Mit deinen Trainings';

  @override
  String get healthLinkHeart => 'Puls von deiner Uhr';

  @override
  String get healthLinkHeartHint =>
      'Durchschnitts- und Maximalpuls jedes Trainings, egal welche Uhr ihn aufgezeichnet hat';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Wiegungen aus anderen Apps';

  @override
  String get healthLinkWeightHint =>
      'Die Wiegungen deiner Waage der letzten 30 Tage. Überschreibt nie eine, die du eingetippt hast.';

  @override
  String get healthLinkDenied => 'Health Connect hat keine Erlaubnis gegeben';

  @override
  String get healthOpenSettings => 'Öffnen';

  @override
  String hrMaxShort(int bpm) {
    return 'max. $bpm';
  }

  @override
  String get setNote => 'Notiz zu diesem Satz';

  @override
  String get setNoteHint => 'Griff, ein Ziehen, ein Tipp, der geholfen hat…';

  @override
  String setNoteLast(String note) {
    return 'Letztes Mal: $note';
  }

  @override
  String get lastTimeNotes => 'Letztes Mal';

  @override
  String setNoteLine(int n, String note) {
    return 'Satz $n · $note';
  }

  @override
  String get newMeasure => 'Neues Maß';

  @override
  String get newMeasureHint => 'Was du verfolgen willst: Handgelenk, Ruhepuls, Körperwasser…';

  @override
  String get measureKindLength => 'Länge';

  @override
  String get measureKindLengthHint => 'In cm oder Zoll, wie die anderen';

  @override
  String get measureKindOther => 'Andere';

  @override
  String get measureKindOtherHint => 'Mit deiner eigenen Einheit';

  @override
  String get measureUnit => 'Einheit';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Handgelenk, Ruhepuls…';

  @override
  String get measureRename => 'Umbenennen';

  @override
  String measureDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get measureDeleteBody => 'Alle Werte, die du dafür eingetragen hast, gehen mit.';

  @override
  String get measureDelete => 'Dieses Maß löschen';

  @override
  String get measureEvery => 'Erinnere mich ans Messen';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n Tagen',
      one: 'Morgen',
      zero: 'Heute',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'Zeit zum Messen';

  @override
  String get notifMeasureChannel => 'Körpermaße';

  @override
  String get notifMeasureChannelWhy => 'Ein Hinweis, wenn es Zeit ist, wieder zu messen.';

  @override
  String get notifMeasureTitle => 'Zeit zum Messen';

  @override
  String notifMeasureBody(int n) {
    return '$n Tage seit dem letzten Mal. Gleiche Stelle, gleiche Tageszeit.';
  }

  @override
  String get healthLinkWrite => 'Deine Trainings speichern';

  @override
  String get healthLinkWriteHint =>
      'Jedes beendete Training geht mit Zeit und Art an Health Connect, damit andere Apps es auch zählen. Schickt auch die letzten 30 Tage.';

  @override
  String get healthWorkoutTitle => 'Training';

  @override
  String get circuits => 'Zirkel auf Zeit';

  @override
  String get circuitsHint => 'Arbeit und Pause nach der Uhr, Runde für Runde';

  @override
  String get newCircuit => 'Neuer Zirkel';

  @override
  String get editCircuit => 'Zirkel bearbeiten';

  @override
  String get circuitDefaultName => 'Zirkel';

  @override
  String get circuitNameHint => 'Name, z. B. Core-Finisher';

  @override
  String get circuitRounds => 'Runden';

  @override
  String get circuitRoundRest => 'Pause zwischen Runden';

  @override
  String get circuitWork => 'Arbeit';

  @override
  String get circuitRest => 'Pause';

  @override
  String get circuitAdd => 'Übung hinzufügen';

  @override
  String get circuitEmpty =>
      'Füg die Übungen in der Reihenfolge hinzu, in der du sie machst. Eine darf zweimal vorkommen, z. B. Seitstütz für jede Seite.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(steps, locale: localeName, other: '$steps Übungen', one: '1 Übung');
    String _temp1 = intl.Intl.pluralLogic(
      rounds,
      locale: localeName,
      other: '$rounds Runden',
      one: '1 Runde',
    );
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Start';

  @override
  String get circuitGetReady => 'Mach dich bereit';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Runde $n von $total';
  }

  @override
  String circuitNext(String name) {
    return 'Als Nächstes: $name';
  }

  @override
  String get circuitFinishLine => 'Die letzte, dann fertig';

  @override
  String get circuitDone => 'Zirkel geschafft';

  @override
  String circuitDoneBody(String time) {
    return '$time · in deinem Verlauf gespeichert';
  }

  @override
  String get circuitStopTitle => 'Zirkel stoppen?';

  @override
  String get circuitStopBody => 'Was du bisher gemacht hast, wird in deinem Verlauf gespeichert.';

  @override
  String get circuitStop => 'Stoppen';

  @override
  String get circuitKeepGoing => 'Weitermachen';

  @override
  String circuitDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get circuitDeleteBody => 'Trainings, die du damit schon gemacht hast, bleiben in deinem Verlauf.';

  @override
  String get circuitPickExercise => 'Wähle eine Übung';

  @override
  String get circuitNoSteps => 'Füg mindestens eine Übung hinzu';

  @override
  String get circuitPrevious => 'Zurück';

  @override
  String get circuitUpNext => 'Gleich kommt';

  @override
  String get foodGroupNew => 'Neue Kategorie';

  @override
  String get foodGroupHint => 'Fertiggerichte, Tiefkühl…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Lebensmittel',
      one: '1 Lebensmittel',
      zero: 'Noch keine Lebensmittel',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return '$name löschen?';
  }

  @override
  String get foodGroupDeleteBody => 'Deine Lebensmittel bleiben, nur ohne diese Kategorie.';

  @override
  String onbHello(String name) {
    return 'Hallo, $name';
  }

  @override
  String get onbPlaceHero => 'Übungen, die du machen kannst';

  @override
  String get settingsRests => 'Pausen';

  @override
  String get settingsDuring => 'Beim Training';

  @override
  String get settingsLook => 'Darstellung';

  @override
  String get importCardTitle => 'Bring deine Workouts hierher';

  @override
  String get importCardBody => 'Aus Hevy, Strong, FitNotes und mehr';

  @override
  String get checkInTitle => 'Wie warst du drauf?';

  @override
  String get checkInSleep => 'Schlaf';

  @override
  String get checkInEnergy => 'Energie';

  @override
  String get checkInSkip => 'Optional';

  @override
  String get checkInLevel1 => 'Mies';

  @override
  String get checkInLevel2 => 'Schwach';

  @override
  String get checkInLevel3 => 'Okay';

  @override
  String get checkInLevel4 => 'Gut';

  @override
  String get checkInLevel5 => 'Top';

  @override
  String get checkInSetting => 'Schlaf und Energie';

  @override
  String get checkInSettingHint => 'Nach jedem Training fragen';

  @override
  String get readinessTitle => 'Schlaf und Energie';

  @override
  String get readinessWaiting => 'Bewerte weiter deine Trainings';

  @override
  String get readinessWaitingHint =>
      'Nach ein paar guten und schlechten Tagen siehst du, wie sie deine Leistung verändern.';

  @override
  String readinessSleepLess(int n) {
    return 'An Tagen mit wenig Schlaf hebst du $n % weniger';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Witzig: an Tagen mit wenig Schlaf hebst du $n % mehr';
  }

  @override
  String get readinessSleepNone => 'Schlaf ändert deine Leistung kaum';

  @override
  String readinessEnergyLess(int n) {
    return 'An Tagen mit wenig Energie hebst du $n % weniger';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'An Tagen mit wenig Energie hebst du trotzdem $n % mehr';
  }

  @override
  String get readinessEnergyNone => 'Deine Energie ändert deine Leistung kaum';

  @override
  String get readinessHint => 'Vergleicht jedes geschätzte 1RM mit deinem Bestwert der 90 Tage davor.';

  @override
  String get readinessLast30 => 'Durchschnitt der letzten 30 Tage';

  @override
  String get kindSport => 'Sport';

  @override
  String get clearWorkouts => 'Nur Trainings löschen';

  @override
  String get clearWorkoutsNone => 'Es gibt keine Trainings zum Löschen';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings löschen?',
      one: '1 Training löschen?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Verlauf, Rekorde und Medaillen gehen. Routinen, Übungen, Fotos, Maße, Ernährung und Einstellungen bleiben. Mach vorher eine Sicherung, falls du sie zurückwillst.';

  @override
  String get clearWorkoutsConfirm => 'Trainings löschen';

  @override
  String get clearWorkoutsDone => 'Trainings gelöscht';

  @override
  String get reportTitle => 'Bericht';

  @override
  String get reportHint => 'Wähle die Daten und teile ihn als PDF oder CSV';

  @override
  String get reportCustom => 'Andere';

  @override
  String get reportPickRange => 'Daten wählen';

  @override
  String get reportEmpty => 'Zwischen diesen Daten ist nichts eingetragen.';

  @override
  String get reportKicker => 'TRAININGSBERICHT';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '1 Tag');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'TRAININGS';

  @override
  String get reportPerWeek => 'PRO WOCHE';

  @override
  String get reportHours => 'STUNDEN';

  @override
  String get reportVsPrev => 'Die Prozente vergleichen mit gleich vielen Tagen direkt davor.';

  @override
  String get reportRecords => 'Neue Rekorde';

  @override
  String get reportLifts => 'Übungen';

  @override
  String get reportSessionsCol => 'TAGE';

  @override
  String get reportBestCol => 'BESTES 1RM';

  @override
  String get reportChangeCol => 'ÄNDERUNG';

  @override
  String get reportBestHint =>
      'Das beste 1RM wird aus deinen Sätzen geschätzt. Die Änderung vergleicht den ersten und letzten Tag der Übung in diesem Bericht.';

  @override
  String get reportMuscles => 'Sätze pro Muskel';

  @override
  String get reportBody => 'Körper und Erholung';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ernährung · Schnitt aus $n Tagen',
      one: 'Ernährung · Schnitt aus 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n neue Rekorde',
      one: '1 neuer Rekord',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Übungen', one: '1 Übung');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal und $protein g Protein pro Tag · $days Tage eingetragen';
  }

  @override
  String get reportSharePdf => 'PDF teilen';

  @override
  String get reportShareCsv => 'CSV exportieren';

  @override
  String get reportChooseCsv => 'Wähle, welche CSV-Dateien du teilen willst.';

  @override
  String get reportWeighIns => 'Wiegungen';

  @override
  String get reportSessionDetails => 'Details der Trainingseinheiten';

  @override
  String get reportShareCsvBoth => 'CSV exportieren (Trainings und Ernährung)';

  @override
  String fastMinutes(int n) {
    return '$n Min.';
  }

  @override
  String fastHours(int n) {
    return '$n Std.';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String get fastTracker => 'Intervallfasten';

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
    return 'Fasten $fast:$eat';
  }

  @override
  String get fastOptions => 'Fasten-Optionen';

  @override
  String get fastWindowOpen => 'Essensfenster offen';

  @override
  String get fastLeft => 'Übrig';

  @override
  String get fastDoneLabel => 'Ziel erreicht';

  @override
  String get fastIdle => 'Starte es nach deiner letzten Mahlzeit';

  @override
  String fastLast(String time) {
    return 'Letztes Fasten: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n in Folge';
  }

  @override
  String fastReached(String time) {
    return '$time über deinem Ziel';
  }

  @override
  String fastEndsAt(String time) {
    return 'Endet um $time';
  }

  @override
  String fastSince(String time) {
    return 'Seit $time';
  }

  @override
  String get fastStartedAt => 'Wann hast du mit dem Fasten begonnen?';

  @override
  String get fastStart => 'Fasten starten';

  @override
  String fastFromMeal(String time) {
    return 'Ab $time';
  }

  @override
  String get fastEnd => 'Fasten beenden';

  @override
  String get fastCancel => 'Dieses Fasten abbrechen';

  @override
  String get fastPlan => 'Fastenplan';

  @override
  String get fastPlanHint => 'Stunden fasten : Stunden essen';

  @override
  String get fastThisWeek => 'Letzte 7 Tage';

  @override
  String get fastCount => 'Fastentage';

  @override
  String get fastReachedCount => 'Erreicht';

  @override
  String get fastAverage => 'Durchschnitt';

  @override
  String get fastHistory => 'Letzte Fastenzeiten';

  @override
  String get notifFastLiveChannel => 'Fasten läuft';

  @override
  String get notifFastLiveChannelWhy => 'Ein ruhiger Countdown, während du fastest.';

  @override
  String get notifRecoveryChannel => 'Erholungs-Timer';

  @override
  String get notifRecoveryChannelWhy => 'Informiert dich, wenn eine Sauna- oder Eisbad-Phase vorbei ist';

  @override
  String get notifRecoveryLiveChannel => 'Erholung läuft';

  @override
  String get notifRecoveryLiveChannelWhy => 'Zeigt den laufenden Sauna- oder Eisbad-Timer.';

  @override
  String notifRecoveryGoalAt(String time) {
    return 'Ziel um $time';
  }

  @override
  String get notifRecoveryGoal => 'Ziel erreicht';

  @override
  String notifRecoveryPhaseNow(String done, String next) {
    return '$done vorbei · jetzt $next';
  }

  @override
  String get notifFastChannel => 'Fasten';

  @override
  String get notifFastChannelWhy => 'Sagt dir, wann dein Fasten geschafft ist.';

  @override
  String get notifFastLiveTitle => 'Fasten';

  @override
  String notifFastLiveBody(String time) {
    return 'Dein Essensfenster öffnet um $time';
  }

  @override
  String get notifFastDoneTitle => 'Fasten geschafft';

  @override
  String notifFastDoneBody(int n) {
    return '$n Stunden. Dein Essensfenster ist offen.';
  }

  @override
  String get newExerciseHint =>
      'Nur der Name ist Pflicht. Der Rest hilft, du kannst ihn aber später ergänzen.';

  @override
  String get supportThanksTitle => 'Danke, dass du da bist 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift ist und bleibt kostenlos, ohne Werbung und ohne Haken.\n\nWenn es dir beim Training hilft, macht mir ein Kaffee den Tag ☕\nUnd wenn nicht, kein Problem: ein Stern auf GitHub auch ⭐';

  @override
  String get perfSetting => 'Leistung';

  @override
  String get perfSheetHint =>
      'Wie viel von deinem Handy StrideLift nutzt. Unten kannst du jeden Teil einzeln ändern.';

  @override
  String get perfLite => 'Sparmodus';

  @override
  String get perfLiteHint => 'Keine Unschärfe und ruhigere Bewegungen. Für Handys, die sich schwertun.';

  @override
  String get perfBalanced => 'Ausgewogen';

  @override
  String get perfBalancedHint => 'Unschärfe und Animationen, ohne den Akku leerzusaugen.';

  @override
  String get perfMax => 'Maximum';

  @override
  String perfMaxHint(int hz) {
    return 'Feinere Unschärfe und der Bildschirm mit $hz Hz. Für Spitzenhandys.';
  }

  @override
  String get perfMaxHintNoHz => 'Überall feinere Unschärfe. Für Spitzenhandys.';

  @override
  String get perfCustom => 'Eigene';

  @override
  String get perfTweak => 'Feineinstellung';

  @override
  String get perfFine => 'Feine Unschärfe';

  @override
  String get perfFineHint => 'Weichere Kanten und ein schärferer Hintergrund hinter Fenstern';

  @override
  String perfHz(int hz) {
    return 'Bildschirm mit $hz Hz';
  }

  @override
  String get perfHzHint => 'Alles scrollt flüssiger, bei etwas mehr Akkuverbrauch';

  @override
  String get lowEndLiteBody =>
      'Im Sparmodus (keine Unschärfe, ruhigere Bewegungen) läuft es darauf flüssiger. Du kannst es unter Einstellungen → Allgemein → Leistung ändern.';

  @override
  String get lowEndLiteOn => 'Sparmodus einschalten';

  @override
  String get dayOffHint => 'Deine Serie und die Erinnerung lassen diesen Tag in Ruhe';

  @override
  String get dayOffTrained => 'Ich habe trainiert, nur nicht eingetragen';

  @override
  String get dayOffSick => 'Krankheit';

  @override
  String get dayOffTravel => 'Reise';

  @override
  String get dayOffInjury => 'Verletzung';

  @override
  String get dayOffRest => 'Ruhe';

  @override
  String get altsTitle => 'Ersatzübungen';

  @override
  String get altsHint => 'Falls das Gerät belegt ist';

  @override
  String altsPickHint(int count) {
    return 'Wähle bis zu $count. Ist das Gerät belegt, tauschst du mit einem Tipp.';
  }

  @override
  String get placeDumbbells => 'Kurzhanteln';

  @override
  String get dumbbellsHint =>
      'Das Gewicht einer Kurzhantel. Progression und die Tasten + und − landen hier nur auf diesen Werten.';

  @override
  String get dumbbellOther => 'Anderes Gewicht';

  @override
  String get tuneTitle => 'Heutiges Volumen';

  @override
  String get tuneHint =>
      'Sag mir, wie sich jeder Muskel angefühlt hat, und ich passe die Sätze fürs nächste Mal an.';

  @override
  String get tuneLess => 'Zu wenig';

  @override
  String get tuneRight => 'Passt';

  @override
  String get tuneMore => 'Zu viel';

  @override
  String tuneNext(String sets, String name) {
    return 'Nächstes Mal: $sets von $name';
  }

  @override
  String get tuneSame => 'Bleibt nächstes Mal gleich';

  @override
  String get tuneSetting => 'Sätze pro Muskel anpassen';

  @override
  String get tuneSettingHint => 'Bewerte nach einem Training jeden Muskel und die Sätze passen sich an';

  @override
  String insightLoad(int pct) {
    return '$pct % mehr Sätze als in deiner üblichen Woche. Achte auf deine Erholung.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: seit $days Tagen nicht trainiert.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Du drückst mehr, als du ziehst: $a Sätze gegen $b in vier Wochen.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Du ziehst mehr, als du drückst: $a Sätze gegen $b in vier Wochen.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: $pct % stärker als letzten Monat.';
  }

  @override
  String recapPull(String month) {
    return 'Weiter ziehen, um deinen $month zu sehen';
  }

  @override
  String get recapRelease => 'Loslassen';

  @override
  String recapHi(String name) {
    return 'Hallo, $name';
  }

  @override
  String recapReady(String month) {
    return 'Schauen wir, was du im $month gemacht hast?';
  }

  @override
  String get recapGo => 'Los geht\'s';

  @override
  String recapEmpty(String month) {
    return 'Noch keine Trainings im $month. Dein erstes schaltet das hier frei.';
  }

  @override
  String get recapClose => 'Schließen';

  @override
  String get recapShare => 'Teilen';

  @override
  String get recapWorkoutsKicker => 'Diesen Monat hast du';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Trainings', one: 'Training');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'An $n verschiedenen Tagen',
      one: 'An einem Tag',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Zeit unter der Hantel';

  @override
  String recapLongest(String time, String date) {
    return 'Längste Einheit: $time, am $date';
  }

  @override
  String get recapVolumeKicker => 'Du hast bewegt';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Als hättest du $count Autos gehoben',
      one: 'Als hättest du ein Auto gehoben',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Am meisten: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Muskel des Monats';

  @override
  String get recapRecordsKicker => 'Neue Rekorde';

  @override
  String recapNoRecords(int n) {
    return 'Diesmal keine Rekorde, aber $n Sätze mehr auf dem Konto.';
  }

  @override
  String get recapHabitKicker => 'Deine Zeit';

  @override
  String recapHabitStart(String time) {
    return 'Du fängst meist um $time an';
  }

  @override
  String get recapShareKicker => 'Dein Monat, bereit zum Teilen';

  @override
  String get recapTickWorkouts => 'Trainings';

  @override
  String get recapTickTime => 'Zeit';

  @override
  String get recapTickVolume => 'Last';

  @override
  String get recapTickRecords => 'Rekorde';

  @override
  String recapAvg(int n) {
    return 'Im Schnitt $n Min pro Training';
  }

  @override
  String get recapLiftKicker => 'Übung des Monats';

  @override
  String get recapBest => 'Bestwert';

  @override
  String get recapTimes => 'Tage';

  @override
  String get recapDaysLabel => 'Tage';

  @override
  String get recapAvgLabel => 'Schnitt';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts Trainings an $days Tagen';
  }

  @override
  String get recapFavLabel => 'Dein Tag';

  @override
  String get recapWatermark => 'kostenloses Trainingstagebuch';

  @override
  String get recapTickSteps => 'Schritte';

  @override
  String get recapTickFood => 'Essen';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings',
      one: 'einem Training',
    );
    return '$minutes Min in $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Cardio-Trainings',
      one: 'Ein Cardio-Training',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Dein Favorit: $name';
  }

  @override
  String get recapStepsKicker => 'Du bist gelaufen';

  @override
  String get recapStepsWord => 'Schritte';

  @override
  String recapStepsAvg(String value) {
    return 'Im Schnitt $value pro Tag';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Bester Tag: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Auf deinem Teller';

  @override
  String get recapLiftRest => 'Dicht dahinter';

  @override
  String recapSameAs(String month) {
    return 'Genauso wie im $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value mehr als im $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value weniger als im $month';
  }

  @override
  String get recapTickMedals => 'Medaillen';

  @override
  String get recapTickSleep => 'Schlaf';

  @override
  String get recapMedalsKicker => 'Deine Medaillen';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Und $n weitere',
      one: 'Und noch eine',
    );
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Du hast geschlafen';

  @override
  String get recapSleepAvg => 'pro Nacht im Schnitt';

  @override
  String recapSleepBest(String value, String date) {
    return 'Beste Nacht: $value, $date';
  }

  @override
  String get recapCardSummary => 'Übersicht';

  @override
  String get recapCardCalendar => 'Kalender';

  @override
  String get recapCardLift => 'Übung';

  @override
  String get recapPeakKicker => 'Deine härteste Einheit';

  @override
  String get recapTickPeak => 'Einheit';

  @override
  String get recapFreshKicker => 'Zum ersten Mal diesen Monat';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'neue Übungen', one: 'neue Übung');
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Neu';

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
    return '$n Tage am Stück, deine längste Serie';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Trainings', one: '1 Training');
    return 'Vor einem Jahr: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Diesen Monat vergessen: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'Protein am Tag · Ziel $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Tage auf deinem Teller',
      one: '1 Tag auf deinem Teller',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Protein · g/Tag';

  @override
  String get recapFoodGoalDays => 'Ziel erreicht';

  @override
  String get recapFoodWaterLabel => 'Wasser/Tag';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '1 Tag');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Dein Essen des Monats';

  @override
  String get onbSpeedTitle => 'Damit es flüssig läuft';

  @override
  String get onbSpeedWhy =>
      'Dein Handy scheint sich anzustrengen. Schalte das aus und alles läuft runder: Probier es aus und sieh dir die Vorschau an.';

  @override
  String get onbSpeedMotion => 'Animationen';

  @override
  String get onbSpeedBlurHint => 'Milchglas hinter Fenstern und Leisten';

  @override
  String get onbSpeedMotionHint => 'Bildschirme und Fenster, die hereingleiten';

  @override
  String get onbSpeedLater => 'Du kannst es jederzeit unter Einstellungen › Allgemein › Leistung ändern.';

  @override
  String get notifSoundSetting => 'Benachrichtigungstöne';

  @override
  String get notifSoundRowHint => 'Wie jede Art von Erinnerung klingt';

  @override
  String get notifSoundHint =>
      'Wähle einen Ton für jede Art von Erinnerung. „Vom Handy“ öffnet die Töne deines Handys, und auf den meisten Handys kannst du dort auch einen eigenen Song hinzufügen.';

  @override
  String get notifSoundTrain => 'Trainings';

  @override
  String get notifSoundFood => 'Essen, Nahrungsergänzung und Fasten';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Fotos und Maße';

  @override
  String get notifSoundNormal => 'Normal';

  @override
  String get notifSoundPhone => 'Vom Handy';

  @override
  String get notifSoundSilent => 'Stumm';

  @override
  String get notifSoundPhoneHint => 'Tippe einen an, um ihn zu hören. Er wird sofort gespeichert.';

  @override
  String get notifSoundMore => 'Andere Datei…';

  @override
  String get notifSoundChange => 'Ändern';

  @override
  String get workoutNoteAdd => 'Angeheftete Notiz: Sitz, Griff, Gerät…';

  @override
  String get autoProgressSetting => 'Automatische Progression';

  @override
  String get autoProgressRowHint => 'Was es fürs nächste Mal vorschlägt';

  @override
  String get autoProgressOff => 'Aus';

  @override
  String get autoProgressWeight => 'Gewicht erhöhen';

  @override
  String get autoProgressReps => 'Wiederholungen erhöhen';

  @override
  String get autoProgressHint =>
      'Wenn du ein Training startest, trägt StrideLift für jede Übung den nächsten Schritt ein. Mit „Wiederholungen erhöhen“ kommt pro Satz eine Wiederholung dazu, bis 12; dann steigt das Gewicht und du fängst wieder bei 8 an. Jede Übung kannst du trotzdem auf ihrer Seite anpassen.';

  @override
  String get noteFolders => 'Ordner';

  @override
  String get noteFolderNew => 'Neuer Ordner';

  @override
  String get noteFolderEdit => 'Ordner bearbeiten';

  @override
  String get noteFolderName => 'Ordnername';

  @override
  String get noteFolderLabel => 'Ordner';

  @override
  String get noteFolderNone => 'Kein Ordner';

  @override
  String get noteFolderDelete => 'Ordner löschen?';

  @override
  String get noteFolderDeleteBody => 'Die Notizen bleiben erhalten: Sie verlassen nur den Ordner.';

  @override
  String get foodArchivedToast => 'Lebensmittel archiviert';

  @override
  String get planArchivedToast => 'Plan archiviert';

  @override
  String get suppArchivedToast => 'Präparat archiviert';

  @override
  String get voiceSetting => 'Trainingsstimme';

  @override
  String get voiceSettingHint =>
      'Sagt deinen nächsten Satz an und zählt das Ende der Pause herunter, mit der Stimme deines Handys';

  @override
  String get voiceHello => 'Stimme an';

  @override
  String voiceRest(String time) {
    return 'Pause $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Als Nächstes: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps Wiederholungen mit $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps Wiederholungen';
  }

  @override
  String get voiceGo => 'Los geht\'s!';

  @override
  String get deloadSetting => 'Deload-Woche';

  @override
  String get deloadOff => 'Nie';

  @override
  String deloadEvery(int weeks) {
    return 'Alle $weeks Wochen';
  }

  @override
  String get deloadHint =>
      'Alle paar Wochen eine leichtere zur Erholung: halb so viele Sätze und 10 % weniger Gewicht. Diese Woche zählt nicht für die Progression.';

  @override
  String get deloadRowHint => 'Alle paar Wochen eine leichte Woche';

  @override
  String get deloadNow => 'Deload-Woche';

  @override
  String get deloadNowHint => 'Heute halb so viele Sätze und 10 % weniger Gewicht';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'In $weeks Wochen',
      one: 'Nächste Woche',
      zero: 'Diese Woche',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Normal trainieren';

  @override
  String get voiceSheetTitle => 'So funktioniert die Stimme';

  @override
  String get voicePointRest =>
      'Wenn du einen Satz abhakst, sagt sie dir die Pausenzeit und was als Nächstes kommt.';

  @override
  String get voicePointCount => 'Am Ende der Pause zählt sie 3, 2, 1 und ruft dich zurück.';

  @override
  String get voicePointPhone => 'Sie nutzt die Stimme deines Handys und spielt über deine Musik.';

  @override
  String get voiceTry => 'Stimme testen';

  @override
  String get voiceNoEngine => 'Auf deinem Handy ist keine Sprachausgabe aktiviert.';

  @override
  String get voiceNoLang =>
      'Die Stimme für deine Sprache fehlt. Lade sie in den Spracheinstellungen deines Handys herunter.';

  @override
  String get voiceOpenSettings => 'Spracheinstellungen';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Minuten',
      one: '1 Minute',
    );
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Sekunden',
      one: '1 Sekunde',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'und';

  @override
  String get repRecordsTitle => 'Bestes Gewicht nach Wiederholungen';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Kapseln', one: 'Kapsel');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Tabletten', one: 'Tablette');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Messlöffel', one: 'Messlöffel');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Tropfen', one: 'Tropfen');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Portionen', one: 'Portion');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'IE';

  @override
  String get suppLeft => 'Vorrat';

  @override
  String get suppLeftHint => 'Optional';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Reicht noch $n Tage',
      one: 'Reicht noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '1 Tag');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Aufgebraucht';

  @override
  String get lightSession => 'Leichte Einheit';

  @override
  String get lightSessionHint =>
      'Wird in deinem Verlauf und deiner Statistik gespeichert, ändert aber deine nächsten Ziele nicht.';

  @override
  String get lightSessionNote => 'Zählt nicht für die Progression';

  @override
  String get lightSessionOff => 'Ausschalten';

  @override
  String get eachSideRepsHint =>
      'Trage linke und rechte Wiederholungen getrennt ein. Die Progression richtet sich nach der schwächeren Seite.';

  @override
  String get repsLeftCol => 'WDH. L';

  @override
  String get repsRightCol => 'WDH. R';

  @override
  String get repsLeftTitle => 'WIEDERHOLUNGEN LINKS';

  @override
  String get repsRightTitle => 'WIEDERHOLUNGEN RECHTS';

  @override
  String sidesReps(int l, int r) {
    return 'L$l R$r';
  }

  @override
  String get progSchemeTitle => 'Gewichtsprogression';

  @override
  String get groupMoveUp => 'Gruppe nach oben';

  @override
  String get groupMoveDown => 'Gruppe nach unten';

  @override
  String get mealAiRow => 'Eine KI fragen';

  @override
  String get mealAiRowHint => 'Anfrage kopieren, Antwort einfügen';

  @override
  String get mealAiTitle => 'Mahlzeiten mit KI';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Fragen';

  @override
  String get mealAiStepPaste => 'Einfügen';

  @override
  String get mealAiWholeDay => 'Ganzer Tag';

  @override
  String get mealAiTarget => 'Ziel';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Dir bleiben heute $kcal und $protein g Protein';
  }

  @override
  String get mealAiStyle => 'Dein Geschmack';

  @override
  String get mealAiTagProtein => 'Proteinreich';

  @override
  String get mealAiTagVeggie => 'Vegetarisch';

  @override
  String get mealAiTagVegan => 'Vegan';

  @override
  String get mealAiTagNoGluten => 'Glutenfrei';

  @override
  String get mealAiTagNoLactose => 'Laktosefrei';

  @override
  String get mealAiTagQuick => 'Schnell';

  @override
  String get mealAiTagNoCook => 'Ohne Kochen';

  @override
  String get mealAiTagCheap => 'Günstig';

  @override
  String get mealAiNotesHint => 'Ich habe zu Hause… Ich mag kein… Allergien…';

  @override
  String get mealAiOptions => 'Optionen';

  @override
  String get mealAiCopy => 'Anfrage kopieren';

  @override
  String get mealAiCopied => 'Anfrage kopiert';

  @override
  String get mealAiCopiedHint => 'Füge sie in deine KI ein und komm mit der Antwort hierher zurück';

  @override
  String get mealAiShowText => 'Anfrage ansehen';

  @override
  String get mealAiHideText => 'Anfrage ausblenden';

  @override
  String get mealAiPasteHint => 'Füge hier die Antwort der KI ein';

  @override
  String get mealAiReview => 'Antwort prüfen';

  @override
  String get mealAiUnreadable => 'Ich habe in diesem Text kein Lebensmittel gefunden';

  @override
  String get mealAiUnreadableHint =>
      'Bitte die KI, nur das JSON in einem Codeblock zu schicken, im Format der Anfrage.';

  @override
  String get mealAiCopyFix => 'Diesen Satz kopieren';

  @override
  String mealAiOption(int n) {
    return 'Option $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Zu $meal hinzufügen';
  }

  @override
  String get mealAiAddDay => 'Zu heute hinzufügen';

  @override
  String get mealAiAddPick => 'Hinzufügen';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Lebensmittel hinzugefügt',
      one: '1 Lebensmittel hinzugefügt',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Als Rezept speichern';

  @override
  String get mealAiSavePlan => 'Als Plan speichern';

  @override
  String get mealAiRecipeSaved => 'Rezept gespeichert';

  @override
  String get mealAiPlanSaved => 'Plan gespeichert';

  @override
  String get mealAiFlagEstimated => 'Von der KI geschätzt';

  @override
  String get mealAiFlagAdjusted => 'Kalorien an die Makros angepasst';

  @override
  String get mealAiFlagDoubtful => 'Passt nicht zusammen, prüf es';

  @override
  String get mealAiFlagNoValues => 'Keine Nährwerte';

  @override
  String get mealAiFlagNoAmount => 'Keine Menge angegeben';

  @override
  String get mealAiTruncated =>
      'Die Antwort scheint abgeschnitten. Ich habe die vollständigen Lebensmittel behalten.';

  @override
  String get mealAiAmount => 'Menge';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Ziel $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Schalte mindestens ein Lebensmittel ein';

  @override
  String get cholesterolLabel => 'Cholesterin';

  @override
  String get mealAiFlagMatched => 'Wie ein Lebensmittel, das du gespeichert hast';

  @override
  String get mealAiNotSame => 'Nicht dasselbe';

  @override
  String get homeOrderRow => 'Reihenfolge der Bereiche';

  @override
  String get homeOrderHint => 'Halten und ziehen, um die Reihenfolge auf Start zu ändern.';

  @override
  String get homeOrderFolders => 'Verknüpfungen';

  @override
  String get equipNew => 'Neu';

  @override
  String get equipNewTitle => 'Neue Ausrüstung';

  @override
  String get equipNewHint => 'z. B. Gewichthebergürtel';

  @override
  String get homeOrderWeekdays => 'Wochenhäkchen';

  @override
  String get repsMaxTitle => 'Wiederholungen bis';

  @override
  String get repsRangeHint => 'Halte die Wiederholungen gedrückt, um einen Bereich wie 8-12 festzulegen.';

  @override
  String get repsRangeClear => 'Bereich entfernen';

  @override
  String get noteLinksLabel => 'LINKS';

  @override
  String get noteLinkAdd => 'Link hinzufügen';

  @override
  String get noteLinkEdit => 'Link bearbeiten';

  @override
  String get noteLinkNameHint => 'Name';

  @override
  String get noteLinkUrlHint => 'Webadresse';

  @override
  String get noteLinkInvalid => 'Diese Adresse sieht nicht richtig aus';

  @override
  String get changeRest => 'Pause zwischen Übungen';

  @override
  String get changeRestHint => 'Nach dem letzten Satz, vor der nächsten Übung';

  @override
  String get notifSuppTake => 'Genommen';

  @override
  String get sideRest => 'Pause zwischen Seiten';

  @override
  String get sideRestHint => 'Einseitige Übungen: Das erste ✓ beendet eine Seite';

  @override
  String get gfxCompat => 'Kompatible Grafik';

  @override
  String get gfxCompatHint =>
      'Für Handys, auf denen Buchstaben kaputt aussehen. Die Unschärfe bleibt, ein paar Effekte werden einfacher';

  @override
  String get gfxRestartTitle => 'StrideLift neu starten?';

  @override
  String get gfxRestartBody =>
      'Es schließt sich und öffnet sich wieder, um die Darstellung zu ändern. Nichts Gespeichertes geht verloren.';

  @override
  String get gfxRestart => 'Neu starten';

  @override
  String get webSynced => 'Mit Änderungen von einem anderen Gerät aktualisiert';

  @override
  String get webSyncedPhone => 'Die Änderungen deines Handys sind da';

  @override
  String get webWelcomeBlurb =>
      'Alles bleibt auf deinem eigenen Server. Kein Konto, keine Cloud, nichts zu bezahlen.';

  @override
  String get webOwnServer => 'Dein Server, deine Regeln';

  @override
  String get webOwnServerWhy =>
      'Keine Konten und keine fremde Cloud. Deine Daten liegen dort, wo du es betreibst.';

  @override
  String get webServerSaved => 'Auf deinem Server gespeichert';

  @override
  String get webServerOffline => 'Dein Server ist nicht erreichbar';

  @override
  String get webServerLocal => 'In diesem Browser gespeichert';

  @override
  String get webServerTitle => 'Dein Server';

  @override
  String webPhoneLast(String date) {
    return 'Letzte Kopie von deinem Handy: $date';
  }

  @override
  String get webPhoneNone => 'Noch keine Kopie von deinem Handy';

  @override
  String get webPhoneScan => 'Vom Handy holen';

  @override
  String get webPhoneExport => 'Ans Handy senden';

  @override
  String get webPhoneExportDone => 'Im geteilten Ordner abgelegt. Dein Handy holt es beim Synchronisieren';

  @override
  String get webPhoneImported => 'Die Änderungen deines Handys sind da';

  @override
  String get webPhoneNothing => 'Nichts Neues von deinem Handy';

  @override
  String get webPhoneHow =>
      'Schalte auf deinem Handy die automatische Sicherung in einen Ordner ein, den du mit Syncthing synchronisierst. Server und Handy holen sich die Änderungen des anderen von selbst, und beim Zusammenführen wird nie etwas gelöscht.';

  @override
  String get webPhoneGuide => 'So richtest du es ein';

  @override
  String get webSignOut => 'Abmelden';

  @override
  String get wearSyncTitle => 'Handy';

  @override
  String get wearSyncNever => 'Noch nicht synchronisiert';

  @override
  String wearSyncLast(String when) {
    return 'Synchronisiert am $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Trainings warten auf das Handy',
      one: '1 Training wartet auf das Handy',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Jetzt synchronisieren';

  @override
  String get wearSyncHow =>
      'Schalte auf dem Handy Einstellungen › Wear-OS-Uhr ein und öffne StrideLift auf beiden.';

  @override
  String get routinesOrder => 'Trainingspläne sortieren';

  @override
  String get routinesOrderHint => 'Ziehe sie, um die Reihenfolge zu ändern.';

  @override
  String get webPhoneOff => 'Die Synchronisierung mit dem Handy ist auf diesem Server aus';

  @override
  String get toolGroupBody => 'Körper';

  @override
  String get toolNameProtein => 'Protein';

  @override
  String get toolTitleProtein => 'Protein pro Tag';

  @override
  String get toolDescProtein => 'Wie viel Protein am Tag';

  @override
  String get toolHintProtein => 'Gramm pro Tag, auf deine Mahlzeiten verteilt';

  @override
  String get proteinGoalLabel => 'Ziel';

  @override
  String get proteinExplain =>
      'Basiert auf dem Bereich, auf den sich die meisten Studien für Trainierende einigen: mehr, wenn du abnimmst, um deine Muskeln zu halten. Darüber zu liegen ist unbedenklich, bringt nur wenig zusätzlich.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Wasser';

  @override
  String get toolTitleWater => 'Wasser pro Tag';

  @override
  String get toolDescWater => 'Wie viel du am Tag trinken solltest';

  @override
  String get toolHintWater => 'Liter pro Tag, Essen eingerechnet';

  @override
  String get waterTrainingLabel => 'Training pro Tag';

  @override
  String get waterExplain =>
      'Etwa 35 ml pro Kilo Körpergewicht, plus etwas extra für jede Trainingsminute. An heißen Tagen mehr trinken.';

  @override
  String get autoBackupSync => 'Jetzt synchronisieren';

  @override
  String get autoBackupMerged => 'Die Änderungen deiner anderen Geräte sind da';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Geteilter Ordner';

  @override
  String get webPhoneFolderHow =>
      'Wird bei der Installation des Servers festgelegt. Um ihn zu ändern, setze GYMMANE_SYNC in der .env-Datei des Servers und starte ihn neu.';

  @override
  String get webPhoneOffHow =>
      'Zum Einschalten entferne GYMMANE_SYNC=off aus der .env-Datei des Servers und starte ihn neu.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Handys synchronisiert',
      one: '1 Handy synchronisiert',
      zero: 'Noch kein Handy synchronisiert',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Ordner konnte nicht gelesen werden: $error';
  }

  @override
  String get duplicateExercise => 'Duplizieren';

  @override
  String exerciseCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get foodAiRow => 'Mit KI ausfüllen';

  @override
  String get foodAiRowHint => 'Anhand eines Etiketts, Screenshots oder Links';

  @override
  String get foodAiTitle => 'Lebensmittel mit KI';

  @override
  String get foodAiHow =>
      'Kopiere die Anfrage und füge sie zusammen mit einem Foto der Nährwerttabelle, einem Screenshot des Produkts oder einem Link dazu in einen beliebigen Chatbot ein. Füge anschließend dessen Antwort hier ein.';

  @override
  String get foodAiCheck =>
      'Das Formular wird automatisch ausgefüllt. Vergleiche die Werte vor dem Speichern mit dem Etikett.';

  @override
  String get foodAiFill => 'Lebensmittel eintragen';

  @override
  String get foodAiFilled => 'Lebensmittel eingetragen';

  @override
  String get foodAiFilledHint => 'Überprüfe die Werte vor dem Speichern';

  @override
  String get fastAdd => 'Vergangenes Fasten hinzufügen';

  @override
  String get fastAddTitle => 'Fasten hinzufügen';

  @override
  String get fastEditTitle => 'Fasten bearbeiten';

  @override
  String get fastStartRow => 'Beginn';

  @override
  String get fastEndRow => 'Ende';

  @override
  String get fastEndedAt => 'Wann hast du das Fasten beendet?';

  @override
  String fastLasted(String time) {
    return 'Dauer: $time';
  }

  @override
  String get fastErrFuture => 'Das Ende darf nicht in der Zukunft liegen';

  @override
  String get fastErrOrder => 'Das Ende muss nach dem Beginn liegen';

  @override
  String get fastErrShort => 'Eine Fastenzeit dauert mindestens 10 Minuten';

  @override
  String get fastErrOverlap => 'Die Fastenzeit überschneidet sich mit einer anderen';

  @override
  String get fastSaved => 'Fastenzeit gespeichert';

  @override
  String get fastAdjust => 'Anpassen';

  @override
  String get keepCounting => 'Weiterzählen';

  @override
  String get keepCountingHint => 'Piept bei deiner Zeit und läuft weiter, bis du stoppst';

  @override
  String get holdOvertime => 'Extrazeit';

  @override
  String get pairSetting => 'Paar Kurzhanteln';

  @override
  String get pairSettingHint => 'Trag das Gewicht von einer ein. Das Volumen zählt beide.';

  @override
  String get helpCommon => 'Häufige Fragen';

  @override
  String get helpQuestions => 'Fragen';

  @override
  String get helpNoResults => 'Nichts gefunden. Versuch ein anderes Wort';

  @override
  String get helpLbQ => 'Kann ich lb nur für eine Übung nutzen?';

  @override
  String helpLbA(String option) {
    return 'Ja. Öffne während des Trainings das ⋯-Menü der Übung und wähle „$option“.';
  }

  @override
  String get helpSupersetQ => 'Wie mache ich einen Supersatz?';

  @override
  String get helpSupersetA =>
      'Tippe im Plan-Editor auf die Verbindung zwischen zwei Übungen, um sie zu verketten.';

  @override
  String get helpRangeQ => 'Wie lege ich einen Wiederholungsbereich wie 8-12 fest?';

  @override
  String get helpRangeA => 'Halte im Plan-Editor die Wiederholungen gedrückt.';

  @override
  String get helpRestQ => 'Kann jede Übung ihre eigene Pause haben?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Ja: Öffne die Übung › $settings › $rest. Deine Standardpause findest du unter Einstellungen › $section.';
  }

  @override
  String get helpSidesQ => 'Wie trage ich links und rechts getrennt ein?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Öffne die Übung › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Kurzhanteln: trage ich eine oder beide ein?';

  @override
  String helpPairA(String pair) {
    return 'Eine. Schalte „$pair“ in den Einstellungen der Übung ein, dann zählt das Volumen beide.';
  }

  @override
  String get helpKeepQ => 'Kann ein Zeitsatz über die Zeit hinaus laufen?';

  @override
  String helpKeepA(String keep) {
    return 'Ja: Schalte „$keep“ in den Einstellungen der Übung ein. Es piept bei deiner Zeit und zählt weiter, bis du stoppst.';
  }

  @override
  String get helpDayOffQ => 'Wie markiere ich einen Ruhe-, Krank- oder Reisetag?';

  @override
  String get helpDayOffA =>
      'Halte auf der Startseite den Tag in deiner Woche gedrückt. Serie und Erinnerung lassen ihn in Ruhe.';

  @override
  String get helpImportQ => 'Kann ich meine Trainings aus Hevy, Strong oder einer anderen App holen?';

  @override
  String helpImportA(String section, String row) {
    return 'Ja: Einstellungen › $section › $row. Es liest auch FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur und Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Wie bringe ich meine Daten auf ein neues Handy?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Exportiere eine Kopie unter Einstellungen › $section und öffne sie auf dem neuen Handy mit „$import“.';
  }

  @override
  String get helpSlowQ => 'Die App ist auf meinem Handy langsam';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Einstellungen › $section › $perf › $lite. Das schaltet die Unschärfe ab, den schwersten Teil.';
  }

  @override
  String get helpStreakQ => 'Warum ist meine Serie gerissen?';

  @override
  String helpStreakA(String section, String row) {
    return 'Mit einem Wochenplan bricht sie, wenn an einem geplanten Tag kein Training ist. Markiere den Tag mit langem Drücken auf der Startseite als frei, oder schalte Einstellungen › $section › $row ein, damit nur dein Wochenziel zählt.';
  }

  @override
  String get helpPlatesQ => 'Wie viele Scheiben kommen auf die Stange?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Nutze „$tool“ unter Werkzeuge. Die Scheiben und die Stange deines Gyms stellst du in „$places“ ein.';
  }

  @override
  String get helpRaceQ => 'Wie vergleiche ich mich mit meinem letzten Training?';

  @override
  String helpRaceA(String race) {
    return 'Tippe während des Trainings oben auf die Pille: „$race“.';
  }

  @override
  String get helpFastQ => 'Ich habe vergessen, mein Fasten zu beenden';

  @override
  String helpFastA(String adjust) {
    return 'Beende es und tippe in der Meldung auf „$adjust“, oder tippe im Fasten-Blatt auf das Fasten, um die Zeiten zu ändern.';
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
  String get helpGo => 'Zeig es mir';

  @override
  String get helpHomeOrderQ => 'Kann ich die Reihenfolge der Startseite ändern?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Ja: Einstellungen › $section › „$row“. Halte und ziehe die Bereiche oder schalte die aus, die du nicht nutzt.';
  }

  @override
  String get helpCustomQ => 'Kann ich eine eigene Übung erstellen?';

  @override
  String helpCustomA(String button) {
    return 'Ja: Tippe unter Übungen auf „$button“. Du wählst Name, Muskeln und Ausrüstung, und sie funktioniert wie jede andere.';
  }

  @override
  String get helpWarmupQ => 'Kann die App Aufwärmsätze für mich hinzufügen?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Ja: Öffne die Übung › $settings › „$warm“. Um sie selbst auszurechnen, nutze „$tool“ unter Werkzeuge.';
  }

  @override
  String get helpPassQ => 'Kann ich meine Mitgliedskarte vom Gym in der App haben?';

  @override
  String helpPassA(String row, String section) {
    return 'Ja: „$row“ unter Einstellungen › $section. Sie zeigt den Barcode oder QR-Code zum Scannen am Eingang.';
  }

  @override
  String get helpStepsQ => 'Warum sehe ich meine Schritte nicht?';

  @override
  String helpStepsA(String row, String section) {
    return 'Schritte kommen aus Health Connect, das ab Android 14 dabei ist. Auf älteren Handys gibt es das nicht. Wenn du es hast, schalte „$row“ unter Einstellungen › $section ein.';
  }

  @override
  String get helpNfcQ => 'Kann ich mein Training mit einem Tippen aufs Handy starten?';

  @override
  String helpNfcA(String row, String section) {
    return 'Ja, mit einem NFC-Sticker: „$row“ unter Einstellungen › $section. Klebe ihn im Gym auf, und ein Antippen öffnet das heutige Training.';
  }

  @override
  String get helpCleanQ => 'Wie mache ich den Ernährung-Bildschirm übersichtlicher?';

  @override
  String helpCleanA(String button) {
    return 'Tippe in Ernährung oben auf den Regler-Knopf („$button“) und schalte aus, was du nicht verfolgst.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Trainiert auch $muscles';
  }

  @override
  String get wearSyncAllow => 'Bluetooth erlauben';

  @override
  String get wearSyncSearching => 'Suche das Handy…';

  @override
  String get wearSyncNotFound => 'Handy nicht gefunden';

  @override
  String get wearSyncBluetoothOff => 'Bluetooth ist aus';

  @override
  String get watchRow => 'Wear-OS-Uhr';

  @override
  String get watchTitle => 'Wear-OS-Uhr';

  @override
  String get watchSubtitle => 'Deine Pläne am Handgelenk, deine Trainings zurück auf dem Handy';

  @override
  String get watchPoint1 => 'Installiere StrideLift auf der Uhr';

  @override
  String get watchPoint1Body =>
      'Es ist dieselbe App wie auf dem Handy. Tippe für die Installationsanleitung.';

  @override
  String get watchPoint2 => 'Öffne StrideLift auf beiden';

  @override
  String get watchPoint2Body =>
      'Sie synchronisieren sich von selbst über das Bluetooth, das Handy und Uhr schon verbindet. Ohne Internet.';

  @override
  String get watchPoint3 => 'Trainiere mit der Uhr';

  @override
  String get watchPoint3Body =>
      'Was du auf der Uhr machst, kommt aufs Handy, sobald beide wieder offen sind.';

  @override
  String get watchUse => 'Mit der Uhr synchronisieren';

  @override
  String get watchUseHint => 'Nur wenn du eine Uhr hast. Fragt nach Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Bluetooth einschalten';

  @override
  String get watchSyncNow => 'Jetzt synchronisieren';

  @override
  String get watchSearching => 'Suche die Uhr…';

  @override
  String get watchSearchingHint => 'Öffne StrideLift auf der Uhr, falls noch nicht geschehen.';

  @override
  String get watchBluetoothOff => 'Bluetooth ist aus.';

  @override
  String get watchNotFound => 'Uhr nicht gefunden. Öffne StrideLift darauf und versuch es noch mal.';

  @override
  String get watchNever => 'Noch nicht synchronisiert.';

  @override
  String watchLast(String when) {
    return 'Synchronisiert am $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Mit $name synchronisiert am $when.';
  }

  @override
  String get watchTip =>
      'Beta: noch nicht auf jeder Uhr getestet. Wenn es nicht klappt, sag es uns auf GitHub.';

  @override
  String get mineralsTracker => 'Eisen und Kalium';

  @override
  String get ironLabel => 'Eisen';

  @override
  String get potassiumLabel => 'Kalium';

  @override
  String mineralsCoverage(int known, int total) {
    return 'Für $known von $total Lebensmitteln sind heute Eisen- und Kaliumwerte vorhanden';
  }

  @override
  String get mineralsHint =>
      'Nur für wenige Lebensmittel in der Liste sind Eisen- und Kaliumwerte hinterlegt. Deshalb werden bei der Gesamtsumme nur diese berücksichtigt. Ergänze die Werte bei deinen eigenen Lebensmitteln oder mithilfe der KI.';

  @override
  String get qsRow => 'Kacheln in den Schnelleinstellungen';

  @override
  String get qsRowHint => 'Das heutige Training oder dein Studioausweis, aus dem oberen Bereich';

  @override
  String get qsTitle => 'Kacheln in den Schnelleinstellungen';

  @override
  String get qsSubtitle =>
      'Zieh die Schnelleinstellungen herunter und komm mit einem Tipp hin, ohne die App zu suchen';

  @override
  String get qsToday => 'Heutiges Training';

  @override
  String get qsTodayHint => 'Wie der NFC-Sticker: öffnet, was heute ansteht';

  @override
  String get qsPass => 'Studioausweis';

  @override
  String qsPassHint(String name) {
    return 'Öffnet $name, damit du ihn am Eingang scannen kannst';
  }

  @override
  String get qsPassNone => 'Füge zuerst deinen Studioausweis hinzu';

  @override
  String get qsRest => 'Ruhetag';

  @override
  String get qsAdd => 'Hinzufügen';

  @override
  String get qsAdded => 'Hinzugefügt';

  @override
  String get qsManual =>
      'Zieh die Schnelleinstellungen herunter, tippe auf den Stift und zieh die StrideLift-Kachel zu deinen.';

  @override
  String get qsPassUse => 'Aus den Schnelleinstellungen öffnen';

  @override
  String get qsPassUseHint => 'Die Kachel in den Schnelleinstellungen öffnet diesen Ausweis';

  @override
  String get measureAbdomen => 'Bauch';

  @override
  String get bfNeckBelow => 'Hals (unter dem Kehlkopf)';

  @override
  String get bfAbdomen => 'Bauch (auf Nabelhöhe)';

  @override
  String get bfWaistNarrow => 'Taille (schmalste Stelle)';

  @override
  String get bfHipWide => 'Hüfte (breiteste Stelle)';

  @override
  String get measureBp => 'Blutdruck';

  @override
  String get measureLeft => 'Links';

  @override
  String get measureRight => 'Rechts';

  @override
  String get measureLeftShort => 'L';

  @override
  String get measureRightShort => 'R';

  @override
  String get measureOneValue => 'Ein Wert';

  @override
  String get measureNoteHint => 'Notiz (optional)';

  @override
  String get bpHigh => 'Systolisch';

  @override
  String get bpLow => 'Diastolisch';

  @override
  String get bpPulse => 'Puls';

  @override
  String get bpPulseAdd => '+ Puls';

  @override
  String get autoHold => 'Zeitsätze verketten';

  @override
  String get autoHoldHint => 'Nach der Pause startet der nächste Zeitsatz von selbst';

  @override
  String get recoveryTitle => 'Erholung';

  @override
  String get recoverySettingHint => 'Sauna, Kälte und Atmung, getrennt vom Krafttraining';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Eisbad';

  @override
  String get recoveryKindContrast => 'Wechsel';

  @override
  String get recoveryKindBreath => 'Atmung';

  @override
  String get recoveryDescSauna => 'Zeit, Hitze und Runden';

  @override
  String get recoveryDescCold => 'Eisbad oder kalte Dusche';

  @override
  String get recoveryDescContrast => 'Heiß und kalt, Runde für Runde';

  @override
  String get recoveryDescBreath => 'Geführt, um alles zu beruhigen';

  @override
  String get recoveryThisWeek => 'Diese Woche';

  @override
  String get recoveryHeat => 'Hitze';

  @override
  String get recoveryCold => 'Kälte';

  @override
  String get recoveryLog => 'Eintragen';

  @override
  String get recoveryRecent => 'Zuletzt';

  @override
  String get recoveryEmpty =>
      'Noch nichts. Trag eine Sauna, ein Eisbad oder ein paar Minuten Atmung ein: Es bleibt getrennt von deinen Workouts.';

  @override
  String get recoveryMinutes => 'Minuten';

  @override
  String get recoveryTemp => 'Temperatur';

  @override
  String get recoveryRounds => 'Runden';

  @override
  String get recoveryAdd => 'Hinzufügen';

  @override
  String get recoveryNoteHint => 'Wie hat es sich angefühlt? (optional)';

  @override
  String get recoveryTimer => 'Zeit messen';

  @override
  String get recoveryTimerStop => 'Stopp';

  @override
  String get recoveryDeleteTitle => 'Diesen Eintrag löschen?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Runden', one: '1 Runde');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min Min. diese Woche';
  }

  @override
  String get breathIn => 'Einatmen';

  @override
  String get breathHold => 'Halten';

  @override
  String get breathOut => 'Ausatmen';

  @override
  String get breathRest => 'Pause';

  @override
  String get breathBox => 'Box';

  @override
  String get breathRelax => 'Entspannen';

  @override
  String get breathEven => 'Gleichmäßig';

  @override
  String get breathStart => 'Start';

  @override
  String get breathAgain => 'Nochmal';

  @override
  String get breathDone => 'Fertig';

  @override
  String get mealAiNoData => 'Die KI hat nur Text statt Daten ausgegeben';

  @override
  String get mealAiNoDataHint =>
      'Füge die gesamte Anfrage erneut ein. Manche Assistenten lehnen die Antwort ab, wenn sie das Foto nicht sehen können oder die Mahlzeit unklar ist. Beschreibe sie in einem Satz.';

  @override
  String get mealAiCutOff => 'Die Antwort wurde abgeschnitten';

  @override
  String get mealAiCutOffHint =>
      'Bitte die KI, den Rest zu senden oder mit weniger Lebensmitteln zu antworten.';

  @override
  String get recoveryGoal => 'Ziel';

  @override
  String get recoveryRest => 'Pause';

  @override
  String get recoveryStart => 'Timer starten';

  @override
  String get recoveryJustLog => 'Ohne Timer eintragen';

  @override
  String get recoveryWhen => 'Wann';

  @override
  String get recoveryWhenHelp => 'Wann war die Einheit?';

  @override
  String get recoveryErrFuture => 'Diese Zeit liegt noch in der Zukunft';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Runde $n von $total';
  }

  @override
  String get recoveryPause => 'Pause';

  @override
  String get recoveryResume => 'Weiter';

  @override
  String get recoveryNext => 'Nächste';

  @override
  String get recoveryFinish => 'Beenden';

  @override
  String get recoveryOvertime => 'Extra';

  @override
  String get recoveryFeel => 'Wie hat es sich angefühlt?';

  @override
  String get recoveryFeelLow => 'Schlechter';

  @override
  String get recoveryFeelHigh => 'Besser';

  @override
  String get recoveryGoalHeat => 'Hitzeziel (Minuten pro Woche)';

  @override
  String get recoveryGoalCold => 'Kälteziel (Minuten pro Woche)';

  @override
  String recoveryOfGoal(int min) {
    return 'von $min Min. diese Woche';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Längste Kälte: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Längstes Halten: $time';
  }

  @override
  String get recoveryMobility => 'Mobilität und Dehnen';

  @override
  String get recoveryMobilityHint => 'Öffne die Dehnübungen in der Bibliothek';

  @override
  String get recoveryTipTitle => 'Bevor du startest';

  @override
  String get recoveryTipBody =>
      'Trink Wasser, geh raus, wenn dir schwindlig wird, und mach intensive Kälte nie allein. Bei Herz- oder Blutdruckproblemen frag vorher deinen Arzt.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Verstanden';

  @override
  String get breathRetention => 'Retention';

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
    return '$breaths tiefe Atemzüge, dann ausatmen und so lange halten, wie es angenehm ist. $rounds Runden.';
  }

  @override
  String get breathRetentionSafe => 'Sitz oder lieg dabei, nie im Wasser oder beim Autofahren.';

  @override
  String get breathFast => 'Tief atmen';

  @override
  String get breathHoldOut => 'Ausatmen und halten';

  @override
  String get breathRelease => 'Atmen';

  @override
  String get breathRecover => 'Einatmen und halten';

  @override
  String get bodyLoadSetting => 'Körpergewicht mitzählen';

  @override
  String get bodyLoadSettingHint =>
      'Das Volumen nutzt dein Körpergewicht an dem Tag plus das Zusatzgewicht (abzüglich der Hilfe bei unterstützten Übungen). Rekorde nutzen weiter das Zusatzgewicht.';

  @override
  String get lengthUnitsLabel => 'Körpermaße';

  @override
  String get workoutFullView => 'Vollansicht';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Block $n von $total';
  }

  @override
  String get routineAddAgain => 'Nochmal hinzufügen';

  @override
  String get routineAddAgainHint => 'Später in diesem Workout nochmal, mit eigenen Sätzen';

  @override
  String get routineAddedAgain => 'Am Ende nochmal hinzugefügt';

  @override
  String get routineAddedAgainHint => 'Zieh sie dorthin, wo du sie machst';

  @override
  String get restGlowSetting => 'Licht am Ende der Pause';

  @override
  String get restGlowHint =>
      'Die Bildschirmränder leuchten, wenn die Pause vorbei ist, damit du es merkst, auch wenn du den Ton nicht hörst';

  @override
  String bodyweightRatio(String x) {
    return 'Dein geschätztes 1RM ist $x× dein Körpergewicht';
  }

  @override
  String get healthAddReading => 'Messwert hinzufügen';

  @override
  String get healthFromYours => 'Aus Health Connect und deinen eigenen Messwerten · letzte 30 Tage';

  @override
  String get reportKindSummary => 'Übersicht';

  @override
  String get reportKindSummaryHint => 'Der Zeitraum auf einen Blick: Summen, Rekorde und Durchschnitte';

  @override
  String get reportKindTraining => 'Training';

  @override
  String get reportKindTrainingHint => 'Für deinen Coach: jedes Workout mit Sätzen, RPE und Notizen';

  @override
  String get reportKindNutrition => 'Ernährung';

  @override
  String get reportKindNutritionHint => 'Für deine Ernährungsberatung: Ziele, Tagessummen und jede Mahlzeit';

  @override
  String get reportKindFull => 'Alles';

  @override
  String get reportKindFullHint => 'Training, Ernährung, Körper und Gesundheit, Tag für Tag';

  @override
  String get reportKindFullNoFoodHint => 'Training, Körper und Gesundheit, Tag für Tag';

  @override
  String get reportKickerTraining => 'DETAILLIERTER TRAININGSBERICHT';

  @override
  String get reportKickerNutrition => 'ERNÄHRUNGSBERICHT';

  @override
  String get reportKickerFull => 'VOLLSTÄNDIGER BERICHT';

  @override
  String get reportWorkoutLog => 'Trainingsprotokoll';

  @override
  String get reportFoodLog => 'Ernährungsprotokoll';

  @override
  String get reportDayByDay => 'Tag für Tag';

  @override
  String get reportGoalsLabel => 'Tagesziel';

  @override
  String get reportGoalsRest => 'Ziel an Ruhetagen';

  @override
  String get reportKcalOnTarget => 'Tage innerhalb von 10 % des Kalorienziels';

  @override
  String get reportProteinMet => 'Tage mit erreichtem Proteinziel';

  @override
  String get reportDailyTotals => 'Tagessummen';

  @override
  String get reportDateCol => 'DATUM';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Messwerte', one: '1 Messwert');
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Gesundheit · Tagesdurchschnitt';

  @override
  String get reportBodyHealth => 'Körper und Gesundheit';

  @override
  String get reportCopyMarkdown => 'Als Markdown kopieren';

  @override
  String reportDetailCap(int n) {
    return 'Detaillierte Berichte umfassen bis zu $n Tage und enden am letzten gewählten Tag.';
  }

  @override
  String get nutritionCopyDay => 'Tag kopieren';

  @override
  String get nutritionCopyFood => 'Nur Essen';

  @override
  String get nutritionCopyFoodHint => 'Mahlzeiten, Lebensmittel, Kalorien und Makros';

  @override
  String get nutritionCopyAll => 'Den ganzen Tag';

  @override
  String get nutritionCopyAllHint => 'Auch dein Workout, Gewicht und Gesundheitsdaten';

  @override
  String get routineGroupHint =>
      'Eine Gruppe ist ein Ordner, um deine Routinen zu sortieren. Die Übungen bleiben in der Routine.';

  @override
  String get ramadanSuhoor => 'Suhoor';

  @override
  String get ramadanIftar => 'Iftar';

  @override
  String get ramadanMode => 'Ramadan-Modus';

  @override
  String get ramadanModeHint =>
      'Faste jeden Tag von Suhoor bis Iftar und erfasse deine Fastentage sowie die nachzuholenden Tage. Frühstück und Abendessen werden zu Suhoor und Iftar.';

  @override
  String get ramadanTimesHint => 'Verwende die Zeiten deiner Stadt und passe sie alle paar Tage an.';

  @override
  String ramadanDay(int n) {
    return 'Ramadan · Tag $n';
  }

  @override
  String get ramadanUntilIftar => 'Bis zum Iftar';

  @override
  String get ramadanEatWindow => 'Du kannst essen';

  @override
  String ramadanIftarAt(String time) {
    return 'Iftar um $time';
  }

  @override
  String ramadanSuhoorUntil(String time) {
    return 'Suhoor bis $time';
  }

  @override
  String get ramadanSkippedToday => 'Heute nicht gefastet';

  @override
  String get ramadanSkippedHint => 'Wird als nachzuholender Tag gezählt';

  @override
  String ramadanFasted(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Fastentage', one: '1 Fastentag');
    return '$_temp0';
  }

  @override
  String ramadanOwed(int n) {
    return '$n Tage nachzuholen';
  }

  @override
  String get ramadanSkip => 'Heute nicht fasten';

  @override
  String get ramadanSkipUndo => 'Heute fasten';

  @override
  String get ramadanRestart => 'Neuen Ramadan beginnen';

  @override
  String get ramadanRestartBody => 'Deine Fastentage und nachzuholenden Tage werden auf null zurückgesetzt.';

  @override
  String get trendFullView => 'Vollansicht';

  @override
  String get trendTop => 'Schwerster Satz';

  @override
  String get trendTopAssisted => 'Wenigste Unterstützung';

  @override
  String get trendReps => 'Meiste Wiederholungen';

  @override
  String get trendVolume => 'Volumen';

  @override
  String get trendTotalReps => 'Wiederholungen gesamt';

  @override
  String get trendSlope => 'Trend';

  @override
  String get trendFlat => 'Stabil';

  @override
  String trendUpMonth(String v) {
    return 'Etwa $v mehr pro Monat';
  }

  @override
  String trendDownMonth(String v) {
    return 'Etwa $v weniger pro Monat';
  }

  @override
  String trendUpWeek(String v) {
    return 'Etwa $v mehr pro Woche';
  }

  @override
  String trendDownWeek(String v) {
    return 'Etwa $v weniger pro Woche';
  }

  @override
  String get trendFlatLine => 'Stabil in diesem Zeitraum';

  @override
  String trendPerMonth(String v) {
    return '$v/Mon.';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/Wo.';
  }

  @override
  String get trendLineHint =>
      'Die gestrichelte Linie ist dein Trend. Zieh über das Diagramm, um jeden Tag zu sehen.';

  @override
  String get trendNeedMore => 'Trag es in diesem Zeitraum noch ein paar Mal ein, um einen Trend zu sehen.';

  @override
  String get muscleGoalsHint =>
      'Wie viele harte Sätze du für jeden Muskel willst. Wähle eine Stufe für alle und passe dann einzelne Muskeln an.';

  @override
  String get muscleGoalsAll => 'Alle Muskeln';

  @override
  String get muscleLevelKeep => 'Halten';

  @override
  String get muscleLevelLight => 'Leicht';

  @override
  String get muscleLevelStandard => 'Standard';

  @override
  String get muscleLevelHigh => 'Hoch';

  @override
  String get muscleLevelMax => 'Sehr hoch';

  @override
  String get muscleGoalsWeek => 'Pro Woche';

  @override
  String get muscleGoalsMonth => 'Pro Monat';

  @override
  String get muscleGoalOff => 'Trainiere ich nicht';

  @override
  String get muscleGoalReset => 'Wie alle';

  @override
  String get muscleGoalsEdit => 'Ziele';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done von $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n von $total Muskeln im Ziel';
  }

  @override
  String get addMusclesWidget => 'Widget Sätze pro Muskel hinzufügen';

  @override
  String get widgetHintMuscles => 'Deine Sätze dieser Woche für jeden Muskel, als Liste';

  @override
  String get bodyShareSetting => 'Anteil des Körpergewichts';

  @override
  String get bodyShareHint =>
      'Wie viel deines Gewichts du bewegst. Liegestütze etwa 65 %, Klimmzüge und Kniebeugen 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Eigener Wert · tippen für $percent %';
  }

  @override
  String get recoveryAdjust => 'Anpassen';

  @override
  String get recoverySpeedTitle => 'Deine Erholung';

  @override
  String get recoverySpeedHint =>
      'Wenn die Karte sagt, ein Muskel ist bereit, er sich aber noch wund anfühlt, wähle Langsam.';

  @override
  String get recoverySpeedLabel => 'Wie schnell du dich erholst';

  @override
  String get recoverySpeedFast => 'Schnell';

  @override
  String get recoverySpeedNormal => 'Normal';

  @override
  String get recoverySpeedSlow => 'Langsam';

  @override
  String get recoveryHowItWorks =>
      'Es zählt jeden Satz mit seinen Wiederholungen, wie schwer er für dich war (verglichen mit deinem Bestwert bei dieser Übung) und die Anstrengung, die du einträgst: Ein Satz bis zum Versagen ermüdet mehr als einer mit 3 Wiederholungen in Reserve, und eine lange Einheit braucht länger zum Abklingen.';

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
  String get trendChange => 'Veränderung im Zeitraum';

  @override
  String get trendCount => 'Einträge';

  @override
  String get trendLow => 'Niedrigster';

  @override
  String get dayTapHint => 'Tippe auf eine Übung oder die Zeit, um sie zu korrigieren.';

  @override
  String get forgotEndTitle => 'Vergessen zu beenden?';

  @override
  String forgotEndBody(String time) {
    return 'Dein letzter Satz war um $time. Wenn du dort aufgehört hast, beende das Workout zu dieser Zeit, damit die Dauer stimmt.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Um $time beenden';
  }

  @override
  String get suppProgressTitle => 'Supplement-Serie';

  @override
  String get suppProgressAll => 'Alle Supplements';

  @override
  String get suppStreakNow => 'Aktuelle Serie';

  @override
  String get suppStreakBest => 'Längste Serie';

  @override
  String get suppThisMonth => 'Diesen Monat';

  @override
  String suppDaysN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '1 Tag');
    return '$_temp0';
  }

  @override
  String get suppLegendAll => 'Alle eingenommen';

  @override
  String get suppLegendSome => 'Teilweise eingenommen';

  @override
  String get suppLegendNone => 'Nicht eingenommen';

  @override
  String get suppEachOne => 'Einzeln, letzte 30 Tage';

  @override
  String get suppSince => 'Einnahme seit';

  @override
  String get suppTotalTakes => 'Anzahl der Einnahmen';

  @override
  String get suppLast30 => 'Letzte 30 Tage';

  @override
  String get suppNotDueYet => 'Noch keine Einnahme fällig';

  @override
  String get scanRow => 'Barcode scannen';

  @override
  String get scanRowHint => 'Mit GymMane Scanner';

  @override
  String get scannerTitle => 'GymMane Scanner';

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
  String get scannerKicker => 'Community-App · nicht Teil von StrideLift';

  @override
  String get scannerBody => 'Scanne einen Barcode, um die Lebensmitteldaten abzurufen und zu überprüfen.';

  @override
  String get scannerBody2 => 'Die App sucht online nach Produkten und ist deshalb eine eigenständige App.';

  @override
  String get scannerGet => 'GymMane Scanner herunterladen';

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
    String _temp0 = intl.Intl.pluralLogic(km, locale: localeName, other: '$km Kilometer', one: '1 Kilometer');
    return '$_temp0. Der letzte in $time.';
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
  String get intWork => 'Schnell';

  @override
  String get intEasy => 'Locker';

  @override
  String get intWarm => 'Aufwärmen';

  @override
  String get intCool => 'Auslaufen';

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
  String get intDoneSpoken => 'Intervalle geschafft. Sehr gut.';

  @override
  String intWorkSpoken(int rep, int reps, String size) {
    return 'Schnell, $rep von $reps. $size.';
  }

  @override
  String intSecSpoken(int n) {
    return '$n Sekunden';
  }

  @override
  String intMinSpoken(int n) {
    return '$n Minuten';
  }

  @override
  String intMetersSpoken(int n) {
    return '$n Meter';
  }

  @override
  String intKmSpoken(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Kilometer', one: '1 Kilometer');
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
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Meilen', one: '1 Meile');
    return '$_temp0. Die letzte in $time.';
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
