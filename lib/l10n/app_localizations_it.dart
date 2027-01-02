// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get languageName => 'Italiano';

  @override
  String vsLastMonthLabel(String pct) {
    return '$pct% rispetto al mese scorso';
  }

  @override
  String levelStreakLabel(int level, String streak) {
    return 'Livello $level · $streak';
  }

  @override
  String get save => 'SALVA';

  @override
  String get cancel => 'Annulla';

  @override
  String get cancelCaps => 'ANNULLA';

  @override
  String get deleteCaps => 'ELIMINA';

  @override
  String get done => 'FATTO';

  @override
  String get set => 'Imposta';

  @override
  String get home => 'HOME';

  @override
  String get progress => 'PROGRESSI';

  @override
  String get exercises => 'ESERCIZI';

  @override
  String get settings => 'IMPOSTAZIONI';

  @override
  String get today => 'OGGI';

  @override
  String get thisWeek => 'QUESTA SETTIMANA';

  @override
  String get recommended => 'CONSIGLIATI';

  @override
  String get goal => 'OBIETTIVO';

  @override
  String get volume => 'VOLUME';

  @override
  String get setsToday => 'SERIE OGGI';

  @override
  String get prs => 'RECORD';

  @override
  String get todaysFocus => 'FOCUS DI OGGI';

  @override
  String get todaysRoutine => 'ROUTINE DI OGGI';

  @override
  String get startWorkout => 'INIZIA ALLENAMENTO';

  @override
  String get routines => 'ROUTINE';

  @override
  String get tools => 'STRUMENTI';

  @override
  String get firstSessionHint => 'Scegli i muscoli e registra la prima sessione';

  @override
  String exerciseCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n esercizi', one: '$n esercizio');
    return '$_temp0';
  }

  @override
  String get pushDay => 'GIORNO DI SPINTA';

  @override
  String get pullDay => 'GIORNO DI TRAZIONE';

  @override
  String get legDay => 'GIORNO GAMBE';

  @override
  String get pushFocus => 'Petto · Spalle · Tricipiti';

  @override
  String get pullFocus => 'Schiena · Bicipiti · Trapezi';

  @override
  String get legFocus => 'Quadricipiti · Femorali · Glutei';

  @override
  String get train => 'ALLENATI';

  @override
  String get step1 => 'PASSO 1 DI 2';

  @override
  String get step2 => 'PASSO 2 DI 2';

  @override
  String get chooseFocus => 'SCEGLI IL FOCUS';

  @override
  String get buildSession => 'CREA LA SESSIONE';

  @override
  String get tapMuscles => 'Tocca i muscoli da allenare, fronte e schiena.';

  @override
  String get continueBtn => 'CONTINUA';

  @override
  String get nothingForFocus => 'Niente per questo focus, per ora';

  @override
  String get goBackPick => 'Torna indietro e scegli un muscolo con esercizi nella libreria.';

  @override
  String pickedHint(int n) {
    return 'Ti abbiamo preparato una sessione. Tocca per aggiungere o togliere uno dei $n.';
  }

  @override
  String get pickAnExercise => 'SCEGLI UN ESERCIZIO';

  @override
  String get searchAllExercises => 'Cerca un esercizio…';

  @override
  String get noExercisesMatch => 'Nessun esercizio trovato';

  @override
  String get createItInstead => 'Crealo come esercizio personale';

  @override
  String startCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ESERCIZI', one: '$n ESERCIZIO');
    return 'INIZIA · $_temp0';
  }

  @override
  String get inProgress => 'IN CORSO';

  @override
  String get paused => 'IN PAUSA';

  @override
  String get last => 'ULTIMO';

  @override
  String get rest => 'RIPOSO';

  @override
  String get skip => 'SALTA';

  @override
  String get addSet => '+ AGGIUNGI SERIE';

  @override
  String get finishSession => 'TERMINA SESSIONE';

  @override
  String get setDone => 'SERIE FATTA';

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
  String get nextExercise => 'PROSSIMO ESERCIZIO';

  @override
  String get dropExerciseAction => 'Togli l\'esercizio';

  @override
  String get restOff => 'Spento';

  @override
  String get miniRest => 'Recupero in rest-pause e cluster';

  @override
  String get miniRestHint => 'Prima di serie rest-pause o cluster';

  @override
  String get gymPass => 'Pass palestra';

  @override
  String get gymPassEmpty => 'Tieni qui il codice della tua palestra ed entra senza tessera';

  @override
  String get gymPassAdd => 'Aggiungi pass';

  @override
  String get gymPassScan => 'Fotografa il codice';

  @override
  String get gymPassScanHint => 'Con la fotocamera del telefono';

  @override
  String get gymPassPhoto => 'Da una foto o uno screenshot';

  @override
  String get gymPassPhotoHint => 'Per esempio, uno screenshot dall\'app della tua palestra';

  @override
  String get gymPassType => 'Scrivi il numero';

  @override
  String get gymPassTypeHint => 'Per i codici a barre: il numero stampato sotto';

  @override
  String get gymPassNotFound => 'Nessun QR in quell\'immagine. Prova con una più nitida o scrivi il numero.';

  @override
  String get gymPassName => 'Nome della palestra';

  @override
  String get gymPassDefaultName => 'La mia palestra';

  @override
  String get gymPassCode => 'Codice';

  @override
  String get gymPassFormat => 'Tipo di codice';

  @override
  String get gymPassInvalid => 'Questo numero non va bene per questo tipo di codice';

  @override
  String get gymPassShowHint => 'Avvicinalo al lettore. La luminosità sale da sola.';

  @override
  String get gymPassDeleted => 'Pass eliminato';

  @override
  String get gymPassEdit => 'Modifica pass';

  @override
  String get gymPassShow => 'Mostra all\'ingresso';

  @override
  String get gymPassPrivate => 'Stays on your phone and in your own backups.';

  @override
  String get gymPassColor => 'Colore';

  @override
  String get gymPassRescan => 'Leggi di nuovo il codice';

  @override
  String get gymPassReading => 'Lettura del codice…';

  @override
  String get gymPassSettingHint => 'La tua tessera della palestra nel profilo';

  @override
  String get gymPassMember => 'Socio';

  @override
  String get widgetHintActivity => 'La tua mappa dei giorni di allenamento';

  @override
  String get widgetHintStats => 'Serie, volume e sessioni di questa settimana';

  @override
  String get widgetHintBody => 'I muscoli che hai allenato';

  @override
  String get widgetHintToday => 'A colpo d\'occhio: ti sei allenato oggi?';

  @override
  String get widgetHintWeek => 'Il piano della settimana, giorno per giorno';

  @override
  String get supportHintBug => 'Dimmi cosa si è rotto, su GitHub';

  @override
  String get supportHintFeature => 'Proponi un\'idea per l\'app';

  @override
  String get supportHintStar => 'Aiuta più persone a trovarla';

  @override
  String get supportHintCoffee => 'Sostiene lo sviluppo. Gratis e senza pubblicità';

  @override
  String get bodyweightNoteHint => 'Aggiungi una nota: come ti senti, cosa stai provando… (facoltativa)';

  @override
  String exerciseUnitSwitch(String unit) {
    return 'Usa $unit per questo esercizio';
  }

  @override
  String get setCol => '#';

  @override
  String get repsCol => 'REPS';

  @override
  String weightCol(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get repsTitle => 'RIPETIZIONI';

  @override
  String weightTitle(String unit) {
    return 'PESO ($unit)';
  }

  @override
  String get sessionComplete => 'ALLENAMENTO REGISTRATO';

  @override
  String get finishHeadlinePr => 'Nuovo record personale';

  @override
  String get finishHeadlineGoal => 'Obiettivo settimanale raggiunto';

  @override
  String get finishHeadlineStreak => 'Serie attiva';

  @override
  String get finishHeadlineDefault => 'Un altro in cascina';

  @override
  String finishBodyPr(int prs) {
    String _temp0 = intl.Intl.pluralLogic(
      prs,
      locale: localeName,
      other: '$prs esercizi',
      one: 'un esercizio',
    );
    return 'Hai sollevato più che mai in $_temp0. Ora è nei tuoi record.';
  }

  @override
  String get finishBodyGoal => 'Hai fatto le sessioni che ti eri prefissato questa settimana.';

  @override
  String finishBodyStreak(int streak) {
    return '$streak giorni di fila. La parte difficile è non fermarsi.';
  }

  @override
  String get finishBodyDefault => 'Registrato e contato. La costanza è ciò che fa muovere i numeri.';

  @override
  String get vsLastTime => 'RISPETTO ALL\'ULTIMA VOLTA';

  @override
  String get firstTime => 'Prima volta registrata';

  @override
  String prCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nuovi record',
      one: '$n nuovo record',
    );
    return '$_temp0';
  }

  @override
  String get duration => 'DURATA';

  @override
  String get setsCaps => 'SERIE';

  @override
  String exerciseXofY(int i, int n) {
    return 'ESERCIZIO $i DI $n';
  }

  @override
  String get decrease => 'Riduci';

  @override
  String get increase => 'Aumenta';

  @override
  String markSet(int n) {
    return 'Segna la serie $n come fatta';
  }

  @override
  String get pauseWorkout => 'Metti in pausa l\'allenamento';

  @override
  String get resumeWorkout => 'Riprendi l\'allenamento';

  @override
  String get discardTitle => 'Scartare l\'allenamento?';

  @override
  String get discardBody => 'Le serie di questa sessione andranno perse.';

  @override
  String get keepTraining => 'Continua ad allenarti';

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
  String get discard => 'Scarta';

  @override
  String get notifRestChannel => 'Timer di recupero';

  @override
  String get notifRestChannelWhy => 'Ti avvisa quando il recupero tra le serie è finito';

  @override
  String get notifAlertChannel => 'Timer di recupero (avviso)';

  @override
  String get notifAlertChannelWhy => 'Mostra un avviso appena finisce il recupero';

  @override
  String get restOverTitle => 'Recupero finito';

  @override
  String get restOverBody => 'Dacci dentro, la prossima serie ti aspetta.';

  @override
  String get allTimeSessions => 'SESSIONI';

  @override
  String get allTimeTime => 'TEMPO';

  @override
  String get allTimeSets => 'SERIE';

  @override
  String get consistency => 'COSTANZA';

  @override
  String sessionsLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessioni registrate',
      one: '$n sessione registrata',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'giorni', one: 'giorno');
    return 'serie di $n $_temp0';
  }

  @override
  String get bodyweight => 'PESO CORPOREO';

  @override
  String get logBodyweight => 'REGISTRA PESO';

  @override
  String get trackWeight => 'Monitora il tuo peso nel tempo';

  @override
  String get muscleMap => 'MAPPA MUSCOLARE';

  @override
  String get bodyMap => 'Mappa corporea';

  @override
  String get days7 => '7G';

  @override
  String get days30 => '30G';

  @override
  String get days90 => '90G';

  @override
  String get days365 => '1A';

  @override
  String get daysAll => 'Tutto';

  @override
  String get weeklyAvgTitle => 'Media settimanale';

  @override
  String weekOfDate(String date) {
    return 'Settimana del $date';
  }

  @override
  String weightChangeRange(String change) {
    return '$change in questo periodo';
  }

  @override
  String get heatLow => 'Non toccato';

  @override
  String get heatHigh => 'Volume pieno';

  @override
  String get muscleMapEmpty => 'Registra una sessione e il tuo corpo si illumina qui.';

  @override
  String get muscleSeeExercises => 'Exercises';

  @override
  String get muscleMapHint => 'Tocca un muscolo per vedere come ha lavorato.';

  @override
  String muscleMapBehind(String names) {
    return 'Stai trascurando: $names';
  }

  @override
  String ofTarget(int pct) {
    return '$pct% dell\'obiettivo';
  }

  @override
  String get muscleSplit => 'DISTRIBUZIONE MUSCOLARE';

  @override
  String get personalRecords => 'RECORD PERSONALI';

  @override
  String get strength1rm => 'FORZA · MASSIMALE STIMATO';

  @override
  String get strengthEmpty => 'Registra un esercizio due volte e qui vedrai la sua curva di forza.';

  @override
  String oneRmEst(String w) {
    return 'Massimale stim. $w';
  }

  @override
  String get restDayShort => 'Riposo';

  @override
  String get restDay => 'Giorno di riposo, niente registrato.';

  @override
  String get delete => 'Elimina';

  @override
  String get deleteEntry => 'Eliminare questa voce?';

  @override
  String deleteEntryBody(String name) {
    return '\"$name\" verrà rimosso da questo giorno, dai record e dai grafici.';
  }

  @override
  String get bodyweightHistory => 'STORICO';

  @override
  String get exercisesCaps => 'ESERCIZI';

  @override
  String get timeCaps => 'TEMPO';

  @override
  String libraryCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n esercizi nella libreria',
      one: '$n esercizio nella libreria',
    );
    return '$_temp0';
  }

  @override
  String get searchExercises => 'Cerca esercizi';

  @override
  String get muscleFilter => 'MUSCOLO';

  @override
  String get levelFilter => 'LIVELLO';

  @override
  String get kindLabel => 'TIPO';

  @override
  String get kindStrength => 'Forza';

  @override
  String get kindCalisthenics => 'Calisthenics';

  @override
  String get kindCardio => 'Cardio';

  @override
  String get kindStretch => 'Stretching';

  @override
  String get newExercise => 'NUOVO ESERCIZIO';

  @override
  String get exerciseName => 'Nome esercizio';

  @override
  String get equipmentLabel => 'ATTREZZATURA';

  @override
  String get addExercise => 'AGGIUNGI ESERCIZIO';

  @override
  String get advanced => 'AVANZATO';

  @override
  String get demoMedia => 'DEMO';

  @override
  String get addMedia => 'Aggiungi media';

  @override
  String get mediaHint => 'Immagine, GIF o video';

  @override
  String get changeMedia => 'Cambia';

  @override
  String get videoSelected => 'Video selezionato';

  @override
  String get favouritesOnly => 'Preferiti';

  @override
  String get noFavouritesYet => 'Nessun preferito, per ora';

  @override
  String get noFavouritesHint => 'Tocca la stella di un esercizio per tenerlo qui.';

  @override
  String get clearFilters => 'Cancella filtri';

  @override
  String get quickAddAmount => 'Quanto ne hai preso';

  @override
  String get homeCardsTitle => 'Schede della Home';

  @override
  String get homeCardsHint => 'Ciò che attivi appare nella Home';

  @override
  String get homeCardFocus => 'Oggi';

  @override
  String get homeCardSteps => 'Passi';

  @override
  String get homeCardWeek => 'Questa settimana';

  @override
  String get homeCardRoutines => 'Routine';

  @override
  String get homeCardRecommended => 'Consigliati';

  @override
  String get textSizeSetting => 'Dimensione del testo';

  @override
  String get textSizeSmall => 'Piccolo';

  @override
  String get textSizeNormal => 'Normale';

  @override
  String get textSizeLarge => 'Grande';

  @override
  String get textSizeHint => 'Oltre alla dimensione del testo del telefono';

  @override
  String get calmMotionSetting => 'Riduci animazioni';

  @override
  String get calmMotionHint => 'Le schermate appaiono senza scorrere';

  @override
  String get dishArchive => 'Archivia';

  @override
  String get dishUnarchive => 'Ripristina';

  @override
  String get dishArchivedToast => 'Piatto archiviato';

  @override
  String get filterShowLabel => 'Mostra';

  @override
  String get noExercisesFound => 'Nessun esercizio trovato';

  @override
  String get noExercisesHint => 'Prova un\'altra ricerca o cancella i filtri.';

  @override
  String get personalRecord => 'RECORD PERSONALE';

  @override
  String get history => 'STORICO';

  @override
  String get noHistory => 'Nessuna sessione registrata. Allena questo esercizio per creare lo storico.';

  @override
  String get notes => 'NOTE';

  @override
  String get notePlaceholder => 'Spunti, setup, come è andata…';

  @override
  String notHere(String gear, String place) {
    return 'Niente $gear in $place';
  }

  @override
  String get notHereWhy => 'Sostituiscilo con qualcosa che puoi caricare oggi.';

  @override
  String get altHere => 'COSA PUOI FARE QUI';

  @override
  String get places => 'I MIEI POSTI';

  @override
  String get placesHint => 'Dì cosa hai in ogni posto e la libreria mostra solo ciò che puoi fare lì.';

  @override
  String get placeAll => 'Ovunque';

  @override
  String get placeNew => 'Nuovo posto';

  @override
  String get placeNamePlaceholder => 'Casa, palestra, parco…';

  @override
  String get placeGearLabel => 'COSA C\'È LÌ';

  @override
  String placeExercises(int n) {
    return '$n esercizi qui';
  }

  @override
  String get placeEmptyTitle => 'Allenati dove sei';

  @override
  String get placeEmptyBody =>
      'Un posto è la lista degli attrezzi che hai lì. Scegline uno per iniziare e modificalo dopo.';

  @override
  String get placeDeleteTitle => 'Elimina posto';

  @override
  String get placeDeleteBody => 'Va via solo il posto. Esercizi e sessioni restano.';

  @override
  String get placeGym => 'Palestra';

  @override
  String get placeHome => 'Casa';

  @override
  String get placeOutdoors => 'All\'aperto';

  @override
  String get placeFilterLabel => 'POSTO';

  @override
  String get noGearOnly => 'Senza attrezzi';

  @override
  String placeActive(String name) {
    return 'Ti alleni in $name';
  }

  @override
  String get journal => 'DIARIO';

  @override
  String noteCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n note',
      one: '1 nota',
      zero: 'Nessuna nota',
    );
    return '$_temp0';
  }

  @override
  String get noteKindNote => 'Nota';

  @override
  String get noteKindPlan => 'Piano';

  @override
  String get noteKindDone => 'Traguardo';

  @override
  String get noteKindPain => 'Fastidio';

  @override
  String get noteFilterAll => 'Tutte';

  @override
  String get newNote => 'Nuova nota';

  @override
  String get editNote => 'Modifica nota';

  @override
  String get addNote => 'AGGIUNGI NOTA';

  @override
  String get noteEmptyTitle => 'Non hai ancora scritto niente';

  @override
  String get noteEmptyBody => 'Spunti, piani per la prossima volta, come è andata. Con foto o video se vuoi.';

  @override
  String get noteNoneForExercise => 'Nessuna nota su questo esercizio, per ora.';

  @override
  String get noteKindLabel => 'TIPO';

  @override
  String get noteTextLabel => 'NOTA';

  @override
  String get noteDateLabel => 'DATA';

  @override
  String get noteExerciseLabel => 'ESERCIZIO';

  @override
  String get noteMediaLabel => 'FOTO E VIDEO';

  @override
  String get noteGeneral => 'Nessun esercizio';

  @override
  String get noteAttach => 'Allega';

  @override
  String get noteRemoveMedia => 'Rimuovi allegato';

  @override
  String get deleteNoteTitle => 'Elimina nota';

  @override
  String get deleteNoteBody => 'La nota e i suoi allegati vanno via per sempre.';

  @override
  String get noteToday => 'Oggi';

  @override
  String get noteYesterday => 'Ieri';

  @override
  String get noteAllNotes => 'Tutte le note';

  @override
  String get noteCalendar => 'Calendario';

  @override
  String get noteNoneOnDay => 'Niente scritto in questo giorno';

  @override
  String get noteAddOnDay => 'Nota in questo giorno';

  @override
  String get notePrevMonth => 'Mese precedente';

  @override
  String get noteNextMonth => 'Mese successivo';

  @override
  String noteMonthCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n note questo mese',
      one: '1 nota questo mese',
      zero: 'Nessuna nota questo mese',
    );
    return '$_temp0';
  }

  @override
  String get measures => 'MISURE';

  @override
  String get measuresHint => 'Dal collo al polpaccio: guarda come cambia il corpo, non solo il bilanciere.';

  @override
  String measureCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rilevazioni',
      one: '1 rilevazione',
      zero: 'Niente registrato',
    );
    return '$_temp0';
  }

  @override
  String get measureNoneYet => 'Non ancora registrato';

  @override
  String get measureHistory => 'STORICO';

  @override
  String get measureNeck => 'Collo';

  @override
  String get measureShoulders => 'Spalle';

  @override
  String get measureChest => 'Petto';

  @override
  String get measureArm => 'Braccio';

  @override
  String get measureForearm => 'Avambraccio';

  @override
  String get measureWaist => 'Vita';

  @override
  String get measureHips => 'Fianchi';

  @override
  String get measureThigh => 'Coscia';

  @override
  String get measureCalf => 'Polpaccio';

  @override
  String get measureBodyfat => 'Massa grassa';

  @override
  String get timeline => 'PROGRESSI FOTO';

  @override
  String get hidePhotos => 'Nascondi foto';

  @override
  String get showPhotos => 'Mostra foto';

  @override
  String get timelineHint => 'Stessa posa, stesso posto, stessa luce. Tra un anno non ci crederai.';

  @override
  String get timelineEmptyTitle => 'La prima foto fa partire il cronometro';

  @override
  String photoCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n foto',
      one: '1 foto',
      zero: 'Nessuna foto',
    );
    return '$_temp0';
  }

  @override
  String get poseFront => 'Fronte';

  @override
  String get poseSide => 'Lato';

  @override
  String get poseBack => 'Schiena';

  @override
  String get photoEvery => 'RICORDAMELO';

  @override
  String photoEveryDays(int n) {
    return 'Ogni $n giorni';
  }

  @override
  String get photoEveryOff => 'Mai';

  @override
  String get timelineEvery => 'RAGGRUPPA OGNI';

  @override
  String get custom => 'Altro';

  @override
  String photoNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Prossima foto tra $n giorni',
      one: 'Prossima foto domani',
    );
    return '$_temp0';
  }

  @override
  String get photoDueNow => 'Foto in scadenza: falla oggi';

  @override
  String get addTodayPhotos => 'AGGIUNGI LE FOTO DI OGGI';

  @override
  String posePhoto(String pose) {
    return 'Foto $pose';
  }

  @override
  String get compare => 'CONFRONTA';

  @override
  String get compareNeedTwo => 'Scatta la stessa posa in due giorni diversi e potrai confrontarle qui.';

  @override
  String dayNumber(int n) {
    return 'Giorno $n';
  }

  @override
  String daysApart(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni di differenza',
      one: '1 giorno di differenza',
      zero: 'Stesso giorno',
    );
    return '$_temp0';
  }

  @override
  String get deleteEntryTitle => 'Elimina questo giorno';

  @override
  String get deleteDayBody => 'Le sue foto vanno via con lui, per sempre.';

  @override
  String get timelinePhotos => 'Foto';

  @override
  String get timelineBody => 'Mappa muscolare';

  @override
  String get timelineBodyEmpty =>
      'Registra una sessione e la mappa muscolare inizia a riempirsi qui, senza foto.';

  @override
  String get timelineBodyHint => 'Nata dalle tue serie, niente da caricare.';

  @override
  String timelineWindow(String from, String to) {
    return '$from – $to';
  }

  @override
  String sessionCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessioni',
      one: '1 sessione',
      zero: 'Nessuna sessione',
    );
    return '$_temp0';
  }

  @override
  String get notifPhotoChannel => 'Foto di progresso';

  @override
  String get notifPhotoChannelWhy => 'Un promemoria quando è ora della prossima foto.';

  @override
  String get notifPhotoTitle => 'Ora della foto di progresso';

  @override
  String notifPhotoBody(int n) {
    return '$n giorni dall\'ultima. Stessa posa, stessa luce.';
  }

  @override
  String get share => 'CONDIVIDI';

  @override
  String get sharePick => 'Cosa vuoi mostrare?';

  @override
  String get shareStreak => 'Serie e costanza';

  @override
  String get shareBody => 'Muscoli allenati';

  @override
  String get shareCompare => 'Prima e dopo';

  @override
  String get shareHint => 'La scheda nasce sul tuo telefono. Niente esce finché non scegli tu dove mandarla.';

  @override
  String get shareFailed => 'La scheda non si è potuta creare';

  @override
  String get shareWeekOf => 'ULTIMI 7 GIORNI';

  @override
  String get shareStreakLabel => 'GIORNI DI FILA';

  @override
  String get shareSessionsLabel => 'SESSIONI';

  @override
  String get shareVolumeLabel => 'VOLUME';

  @override
  String get restForExercise => 'RECUPERO DI QUESTO ESERCIZIO';

  @override
  String get restUsingDefault => 'Usa il tuo predefinito';

  @override
  String get restCustom => 'Solo per questo';

  @override
  String get setType => 'TIPO DI SERIE';

  @override
  String get setTypeNormal => 'Allenante';

  @override
  String get setTypeWarmup => 'Riscaldamento';

  @override
  String get setTypeDrop => 'Stripping';

  @override
  String get setTypeFailure => 'A cedimento';

  @override
  String get addWarmup => 'RISCALDAMENTO';

  @override
  String platesPerSide(String plates) {
    return 'Per lato: $plates';
  }

  @override
  String get howTo => 'COME SI FA';

  @override
  String get similar => 'SIMILI';

  @override
  String get primaryLabel => 'PRINCIPALE';

  @override
  String get secondaryLabel => 'SECONDARI';

  @override
  String get none => 'Nessuno';

  @override
  String setCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n serie', one: '$n serie');
    return '$_temp0';
  }

  @override
  String volumeSuffix(String v) {
    return '$v di volume';
  }

  @override
  String get weeklyPlan => 'PIANO SETTIMANALE';

  @override
  String get yourRoutines => 'LE TUE ROUTINE';

  @override
  String get noRoutines => 'Nessuna routine, per ora. Creane una e aggiungi gli esercizi.';

  @override
  String get newRoutine => 'NUOVA ROUTINE';

  @override
  String get routineName => 'Nome routine';

  @override
  String get schedule => 'PROGRAMMA';

  @override
  String get addFromList => 'Aggiungi esercizi dalla lista qui sotto.';

  @override
  String get addExercises => 'Aggiungi esercizi';

  @override
  String get deleteRoutine => 'Eliminare questa routine?';

  @override
  String exercisesWithCount(int n) {
    return 'ESERCIZI · $n';
  }

  @override
  String setDay(String day) {
    return 'IMPOSTA $day';
  }

  @override
  String get newRoutineName => 'Nuova routine';

  @override
  String get dragToReorder => 'Trascina la maniglia a puntini per riordinare: è l’ordine in cui ti alleni.';

  @override
  String reorderHandle(String name) {
    return 'Riordina $name';
  }

  @override
  String get removeFromRoutine => 'Rimuovi dalla routine';

  @override
  String get dropExercise => 'Togliere questo esercizio?';

  @override
  String dropExerciseBody(String name) {
    return '\"$name\" esce da questo allenamento. Niente di registrato va perso.';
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
  String get drop => 'Togli';

  @override
  String get resetData => 'Elimina tutti i miei dati';

  @override
  String get resetTitle => 'Eliminare tutto?';

  @override
  String get resetBody =>
      'Sessioni, record, routine, note e profilo. Non si può annullare: esporta prima un backup se pensi di volerlo.';

  @override
  String get resetConfirm => 'Elimina tutto';

  @override
  String get resetDone => 'Tutti i dati eliminati';

  @override
  String get support => 'SUPPORTO';

  @override
  String get reportBug => 'Segnala un bug';

  @override
  String get requestFeature => 'Richiedi una funzione';

  @override
  String get starOnGithub => 'Metti una stella su GitHub';

  @override
  String get buyCoffee => 'Offrimi un caffè';

  @override
  String get cantOpenLink => 'Impossibile aprire il link';

  @override
  String get theme => 'Tema';

  @override
  String get darkTheme => 'Scuro';

  @override
  String get lightTheme => 'Chiaro';

  @override
  String get amoledTheme => 'Nero AMOLED';

  @override
  String get editDuration => 'Durata dell’allenamento';

  @override
  String get sessionName => 'Nome dell’allenamento';

  @override
  String get nameWorkout => 'Dagli un nome';

  @override
  String get sessionNameHint => 'es. Gambe, Spinta, Total body';

  @override
  String get secondaryPickHint => 'Tocca gli altri muscoli che lavora questo esercizio.';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get unitsLabel => 'Unità';

  @override
  String get restTimer => 'Recupero';

  @override
  String get alarmBlockedTitle => 'Le notifiche sono spente';

  @override
  String get alarmBlockedBody => 'L\'allarme di recupero non suonerà a schermo bloccato';

  @override
  String get alarmBlockedAction => 'ATTIVA';

  @override
  String get alarmSound => 'Suono allarme';

  @override
  String get alarmDefaultName => 'Predefinito';

  @override
  String get alarmSoundHint => 'Usa il tuo, fino a 15 secondi';

  @override
  String get alarmChoose => 'Scegli un suono…';

  @override
  String get alarmPreview => 'Ascolta il suono attuale';

  @override
  String get alarmReset => 'Torna al predefinito';

  @override
  String get alarmTooLong => 'Quel suono dura più di 15 secondi';

  @override
  String get alarmInvalid => 'Impossibile leggere quel file audio';

  @override
  String alarmChanged(String name) {
    return 'Suono impostato su \"$name\"';
  }

  @override
  String get alarmChangedDefault => 'Tornato al suono predefinito';

  @override
  String get addActivityWidget => 'Aggiungi widget attività';

  @override
  String get addStatsWidget => 'Aggiungi widget statistiche';

  @override
  String get pinUnsupported => 'Aggiungilo dal menu widget del tuo launcher';

  @override
  String get background => 'Sfondo';

  @override
  String get bgNone => 'Nessuno';

  @override
  String get bgDots => 'Puntini';

  @override
  String get bgGrid => 'Griglia';

  @override
  String get exportCsv => 'Esporta allenamenti (CSV)';

  @override
  String get exportBackup => 'Esporta backup (ZIP)';

  @override
  String get importBackup => 'Importa backup';

  @override
  String get importHint =>
      'Scegli un backup .zip (o il vecchio .json) esportato da StrideLift. Sostituirà i dati attuali, media inclusi.';

  @override
  String get import => 'Importa';

  @override
  String get chooseFile => 'Scegli file';

  @override
  String get importFromApp => 'Importa da un\'altra app';

  @override
  String get importUnknownFormat => 'Quel file non è un export di Hevy, Strong o FitNotes';

  @override
  String get importZipNoWeights => 'Quello zip non contiene file di peso';

  @override
  String importWeights(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n pesate importate',
      one: '$n pesata importata',
    );
    return '$_temp0';
  }

  @override
  String get importReadFailed => 'Impossibile leggere quel file';

  @override
  String get importUnitTitle => 'In che unità è quel file?';

  @override
  String get importUnitBody => 'Questo export non dice in che unità sono i pesi.';

  @override
  String get importNothing => 'Niente di nuovo da importare';

  @override
  String importDone(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessioni importate',
      one: '$n sessione importata',
    );
    return '$_temp0';
  }

  @override
  String get aboutGymmane => 'Su StrideLift';

  @override
  String get yourProfile => 'IL TUO PROFILO';

  @override
  String get autofills => 'Compila in automatico le calcolatrici';

  @override
  String get onbUnitsWhy => 'Per pesi, misure e distanze. Puoi cambiarlo quando vuoi nelle Impostazioni.';

  @override
  String get nameLabel => 'NOME';

  @override
  String get sexLabel => 'SESSO';

  @override
  String get macroProtein => 'PROTEINE';

  @override
  String get macroCarbs => 'CARBOIDRATI';

  @override
  String get macroFat => 'GRASSI';

  @override
  String get male => 'Uomo';

  @override
  String get female => 'Donna';

  @override
  String get ageLabel => 'ETÀ';

  @override
  String get birthDate => 'Date of birth';

  @override
  String get heightLabel => 'ALTEZZA';

  @override
  String get weightLabel => 'PESO';

  @override
  String get weeklyGoal => 'OBIETTIVO SETTIMANALE';

  @override
  String get activityLabel => 'ATTIVITÀ';

  @override
  String get addPhoto => 'Aggiungi foto';

  @override
  String get removePhoto => 'Rimuovi foto';

  @override
  String get takePhoto => 'Scatta una foto';

  @override
  String get chooseGallery => 'Scegli dalla galleria';

  @override
  String get backupImported => 'Backup importato';

  @override
  String get backupFailed => 'Impossibile leggere quel backup';

  @override
  String get nothingToExport => 'Niente da esportare: registra prima una sessione';

  @override
  String calculatorsCount(int n) {
    return '$n calcolatrici per il tuo allenamento';
  }

  @override
  String get result => 'RISULTATO';

  @override
  String get weightLifted => 'PESO SOLLEVATO';

  @override
  String get repsPerformed => 'RIPETIZIONI FATTE';

  @override
  String get neck => 'COLLO';

  @override
  String get waist => 'VITA';

  @override
  String get hip => 'FIANCHI (donne)';

  @override
  String get targetWeight => 'PESO OBIETTIVO';

  @override
  String get workingWeight => 'PESO DI LAVORO';

  @override
  String get activityLevel => 'LIVELLO DI ATTIVITÀ';

  @override
  String get barWeight => 'PESO DEL BILANCIERE';

  @override
  String get perSide => 'PER LATO';

  @override
  String get justTheBar => 'Solo il bilanciere.';

  @override
  String perSideCount(int n) {
    return '× $n per lato';
  }

  @override
  String get toolNameRm => 'Massimale';

  @override
  String get toolNameBmi => 'BMI';

  @override
  String get toolNameCal => 'Calorie';

  @override
  String get toolNameBf => 'Massa grassa';

  @override
  String get toolNamePlate => 'Dischi';

  @override
  String get toolNameWarmup => 'Riscaldamento';

  @override
  String get toolTitleRm => 'Calcolatrice massimale';

  @override
  String get toolTitleBmi => 'Calcolatrice BMI';

  @override
  String get toolTitleCal => 'Calorie e macro';

  @override
  String get toolTitleBf => '% di massa grassa';

  @override
  String get toolTitlePlate => 'Calcolatrice dischi';

  @override
  String get toolTitleWarmup => 'Serie di riscaldamento';

  @override
  String get toolHintRm => 'Massimale stimato a 1 ripetizione (formula di Epley)';

  @override
  String get toolHintCal => 'Mantenimento giornaliero stimato';

  @override
  String get toolHintBf => 'Stima col metodo US Navy';

  @override
  String get toolHintPlate => 'Peso totale del bilanciere';

  @override
  String get toolHintWarmup => 'Peso di lavoro obiettivo';

  @override
  String get toolDescRm => 'Massimale stimato a una ripetizione';

  @override
  String get toolDescBmi => 'Indice di massa corporea';

  @override
  String get toolDescCal => 'Calorie e macro';

  @override
  String get toolDescBf => 'Percentuale di massa grassa';

  @override
  String get toolDescPlate => 'Quali dischi caricare sul bilanciere';

  @override
  String get toolDescWarmup => 'Serie di avvicinamento';

  @override
  String get bmiUnderweight => 'Sottopeso';

  @override
  String get bmiNormal => 'Normale';

  @override
  String get bmiOverweight => 'Sovrappeso';

  @override
  String get bmiObese => 'Obeso';

  @override
  String get actSedentary => 'Sedentario';

  @override
  String get actLight => 'Leggero';

  @override
  String get actActive => 'Attivo';

  @override
  String get actModerate => 'Moderato';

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
  String get muscleChest => 'Petto';

  @override
  String get muscleBack => 'Schiena';

  @override
  String get muscleLowerBack => 'Lombari';

  @override
  String get muscleShoulders => 'Spalle';

  @override
  String get muscleBiceps => 'Bicipiti';

  @override
  String get muscleTriceps => 'Tricipiti';

  @override
  String get muscleForearm => 'Avambraccio';

  @override
  String get muscleTrapezius => 'Trapezio';

  @override
  String get muscleAbdomen => 'Addome';

  @override
  String get muscleObliques => 'Obliqui';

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
  String get muscleQuads => 'Quadricipiti';

  @override
  String get muscleHamstrings => 'Femorali';

  @override
  String get muscleGlutes => 'Glutei';

  @override
  String get muscleCalves => 'Polpacci';

  @override
  String get mgChest => 'Petto';

  @override
  String get mgBack => 'Schiena';

  @override
  String get mgLegs => 'Gambe';

  @override
  String get mgShoulders => 'Spalle';

  @override
  String get mgArms => 'Braccia';

  @override
  String get mgCore => 'Core';

  @override
  String get equipBarbell => 'Bilanciere';

  @override
  String get equipDumbbell => 'Manubrio';

  @override
  String get equipCable => 'Cavo';

  @override
  String get equipMachine => 'Macchina';

  @override
  String get equipBodyweight => 'Corpo libero';

  @override
  String get equipWeighted => 'Zavorrato';

  @override
  String get equipBand => 'Elastico';

  @override
  String get equipKettlebell => 'Kettlebell';

  @override
  String get equipRings => 'Anelli';

  @override
  String get equipOther => 'Altro';

  @override
  String get diffBeginner => 'Principiante';

  @override
  String get diffAdvanced => 'Avanzato';

  @override
  String get diffIntermediate => 'Intermedio';

  @override
  String get about => 'INFO';

  @override
  String version(String v) {
    return 'Versione $v';
  }

  @override
  String get freeForever => 'Gratis per sempre';

  @override
  String get freeForeverWhy => 'Nessun abbonamento, nessuna pubblicità, niente bloccato a pagamento.';

  @override
  String get fullyOffline => 'Private by default';

  @override
  String get fullyOfflineWhy =>
      'No account needed. Your data stays on this phone and in your own backups. Only if you join Friends, the numbers you choose, your messages and your posts go online.';

  @override
  String get yoursToTake => 'I tuoi dati sono tuoi';

  @override
  String get yoursToTakeWhy => 'Esportali in CSV quando vuoi, ed eliminali tutti con un tocco.';

  @override
  String get whatsInside => 'COSA C\'È DENTRO';

  @override
  String exercisesInside(int n) {
    return '$n esercizi';
  }

  @override
  String get exercisesInsideWhy => 'Ognuno con animazione e istruzioni passo passo.';

  @override
  String get calculatorsInside => '10 calcolatrici';

  @override
  String get calculatorsInsideWhy =>
      'Massimale, dischi, BMI, calorie, massa grassa, FFMI, riscaldamento, carico da RPE e punteggi di forza DOTS e Wilks, tutte con formule pubblicate.';

  @override
  String get mathInside => 'Conti onesti';

  @override
  String get mathInsideWhy => 'Volume, record e serie vengono dalle tue serie. Qui niente è decorazione.';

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
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'giorni', one: 'giorno');
    return '$_temp0';
  }

  @override
  String get reset => 'AZZERA';

  @override
  String get welcomeKicker => 'BENVENUTO IN';

  @override
  String get welcomeBlurb =>
      'Lifting, running, food, sleep and mood in one place. Your data stays on your phone, and nothing costs money.';

  @override
  String get welcomeStart => 'INIZIA';

  @override
  String onbStep(int i, int n) {
    return 'PASSO $i DI $n';
  }

  @override
  String get onbNameTitle => 'Come ti chiami?';

  @override
  String get onbNameHint => 'Il tuo nome';

  @override
  String get onbPhotoAdd => 'Aggiungi una foto';

  @override
  String get onbPhotoChange => 'Cambia foto';

  @override
  String get onbPhotoTitle => 'Dai un volto al tuo profilo';

  @override
  String get onbPhotoWhy =>
      'Optional. It stays on your phone and in your own backups. You can change it any time from your profile.';

  @override
  String get onbPhotoLater => 'PIÙ TARDI';

  @override
  String get onbNameWhy => 'Only used to greet you. It stays on your phone and in your own backups.';

  @override
  String get onbBodyTitle => 'Qualche numero';

  @override
  String get onbBodyWhy => 'Alimentano le calcolatrici. Puoi cambiarli quando vuoi in Impostazioni.';

  @override
  String get onbGoalTitle => 'Quanto ti alleni?';

  @override
  String get onbGoalWhy => 'Imposta l\'anello dell\'obiettivo settimanale. Sii onesto, non ambizioso.';

  @override
  String perWeek(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n sessioni a settimana',
      one: '$n sessione a settimana',
    );
    return '$_temp0';
  }

  @override
  String get onbUnitsTitle => 'Chili o libbre?';

  @override
  String get next => 'AVANTI';

  @override
  String get back => 'INDIETRO';

  @override
  String get skip2 => 'Salta';

  @override
  String get madeWithLoveBy => 'FATTO CON AMORE DA';

  @override
  String get sourceCode => 'CODICE SORGENTE';

  @override
  String get suggested => 'SUGGERITI';

  @override
  String get results => 'RISULTATI';

  @override
  String get noMatches => 'Nessun esercizio corrisponde alla ricerca.';

  @override
  String get tapToEdit => 'Tocca la matita per correggere una voce, o il cestino per rimuoverla.';

  @override
  String get editEntry => 'Modifica';

  @override
  String get editEntryHint => 'Correggi ripetizioni o peso di una serie.';

  @override
  String get removeSet => 'Rimuovi serie';

  @override
  String get continueWorkout => 'CONTINUA';

  @override
  String get continueWorkoutBody =>
      'L\'allenamento torna in corso, con le serie già spuntate. Finitolo di nuovo, viene salvato nel giorno originale.';

  @override
  String get addBodyWidget => 'Aggiungi widget mappa muscolare';

  @override
  String get repsOnly => 'Solo ripetizioni';

  @override
  String get repsOnlyHint => 'Registra questo esercizio senza peso.';

  @override
  String get eachSide => 'Ogni lato';

  @override
  String get eachSideHint => 'Il timer parte una volta per lato e il recupero inizia dopo entrambi.';

  @override
  String get useDefaultArt => 'Torna all\'immagine predefinita';

  @override
  String daysShort(int n) {
    return '${n}g';
  }

  @override
  String get focusCard => 'Il focus di oggi';

  @override
  String get autoAdvance => 'Passa al prossimo da solo';

  @override
  String get keepScreenOn => 'Tieni lo schermo acceso durante l\'allenamento';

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
  String get lockWorkout => 'Blocca lo schermo';

  @override
  String get unlockWorkout => 'Sblocca';

  @override
  String get holdToUnlock => 'Tieni premuto per sbloccare';

  @override
  String get liveChannel => 'Allenamento in corso';

  @override
  String get liveChannelWhy => 'Mostra esercizio, serie e recupero mentre ti alleni';

  @override
  String liveSet(int n, int total) {
    return 'Serie $n di $total';
  }

  @override
  String get liveResting => 'Recupero';

  @override
  String get liveAllDone => 'Serie completate';

  @override
  String get autoAdvanceHint => 'Passa al successivo dopo l\'ultima serie';

  @override
  String get placePlates => 'Dischi e bilanciere';

  @override
  String get platesAll => 'Tutto disponibile';

  @override
  String platesOwned(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n misure', one: '$n misura');
    return '$_temp0';
  }

  @override
  String get platePairs => 'COPPIE';

  @override
  String plateAchievable(String w) {
    return 'Il più vicino che puoi caricare: $w';
  }

  @override
  String get autoWarmup => 'Inizia con il riscaldamento';

  @override
  String get autoWarmupHint => 'Aggiunge le serie di riscaldamento all\'apertura dell\'allenamento.';

  @override
  String get trainReminder => 'Promemoria per allenarti';

  @override
  String get trainReminderHint => 'Un avviso a quest\'ora, solo nei giorni in cui hai una scheda.';

  @override
  String get reminderExactTime => 'Ora esatta';

  @override
  String get toastSoundSetting => 'Suono degli avvisi';

  @override
  String get toastSoundHint => 'Un suono leggero a ogni avviso';

  @override
  String get notifTrainChannel => 'Promemoria per allenarti';

  @override
  String get notifTrainChannelWhy => 'Una spinta ad allenarti nei giorni che hai pianificato.';

  @override
  String get notifTrainTitle => 'È ora di allenarsi';

  @override
  String get notifTrainBody => 'La tua scheda ti aspetta.';

  @override
  String get planIntro => 'Creami una scheda di allenamento usando solo gli esercizi di questa lista.';

  @override
  String get planFormat => 'Rispondi solo con JSON, in questo formato:';

  @override
  String get planNothing => 'Nessun esercizio di quel file è nella tua libreria';

  @override
  String get planFailed => 'Quel file non è una scheda che si possa leggere';

  @override
  String get routineGroup => 'Gruppo';

  @override
  String get newGroup => 'Nuovo gruppo';

  @override
  String get noGroup => 'Senza gruppo';

  @override
  String get groupNameHint => 'Push / Pull / Gambe, 5×5…';

  @override
  String get filters => 'Filtri';

  @override
  String get setsPlannedHint => 'Scegli quante serie vuoi di ognuno. L\'allenamento si apre già con quelle.';

  @override
  String get nextTime => 'PROSSIMA';

  @override
  String get nextHold => 'stesso peso finché non completi tutte le ripetizioni';

  @override
  String get bgPhoto => 'La tua foto';

  @override
  String get bgPhotoPick => 'Scegli una foto';

  @override
  String get bgPhotoChange => 'Cambia la foto';

  @override
  String get bgPhotoRemove => 'Togli la foto';

  @override
  String get bgDim => 'QUANTO SCURA';

  @override
  String get dimSoft => 'Leggera';

  @override
  String get dimMedium => 'Media';

  @override
  String get dimStrong => 'Forte';

  @override
  String get bgPhotoHint => 'Sta dietro a tutto, scurita perché l\'app resti leggibile.';

  @override
  String get reminderSmart => 'Intelligente';

  @override
  String get reminderFixed => 'Ora fissa';

  @override
  String get reminderSmartHint =>
      'Usa i giorni e l\'ora in cui ti alleni davvero, e sta zitto se quel giorno ti sei già allenato.';

  @override
  String get reminderSmartEmpty => 'Registra ancora qualche allenamento e imparerà i tuoi giorni.';

  @override
  String habitFocus(String day) {
    return 'quello che fai di solito il $day';
  }

  @override
  String get duplicateRoutine => 'Duplica la scheda';

  @override
  String copySuffix(String name) {
    return '$name (copia)';
  }

  @override
  String get saveAsRoutine => 'SALVA COME SCHEDA';

  @override
  String get savedAsRoutine => 'Salvata come scheda';

  @override
  String get templates => 'Schede già pronte';

  @override
  String get templatesHint =>
      'Programmi classici, montati con la tua libreria. Dopo puoi cambiare quello che vuoi.';

  @override
  String templateAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n schede aggiunte',
      one: '$n scheda aggiunta',
    );
    return '$_temp0';
  }

  @override
  String get tplFullbody => 'Tre giorni a settimana di corpo intero. Quello da cui si parte.';

  @override
  String get tplPpl => 'Spinta, tirata e gambe. Tre o sei giorni a settimana.';

  @override
  String get tplArnold => 'Petto e schiena, spalle e braccia, gambe. Il classico split di sei giorni.';

  @override
  String get tplUpperlower => 'Parte alta e parte bassa, quattro giorni a settimana.';

  @override
  String get tplStronglifts => 'Due allenamenti, cinque serie da cinque, alternati.';

  @override
  String get tplStartingstrength => 'Squat a ogni seduta, due allenamenti che si alternano.';

  @override
  String get tplHome => 'Nient\'altro che una barra a cui appendersi e il pavimento.';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giorni', one: '$n giorno');
    return '$_temp0';
  }

  @override
  String get logRpe => 'Segna lo sforzo (RPE)';

  @override
  String get rpeHint => '10 è non farne un\'altra; 8, che te ne avanzavano due.';

  @override
  String get superset => 'Superserie';

  @override
  String get supersetLink => 'Concatena con il prossimo';

  @override
  String get supersetUnlink => 'Separa dal prossimo';

  @override
  String get supersetHint => 'Nessun riposo tra gli esercizi concatenati: passi dritto al prossimo.';

  @override
  String get jumpSet => 'Jump set';

  @override
  String get jumpSetHint => 'Riposi anche dopo ogni esercizio concatenato, poi passi al prossimo.';

  @override
  String get jumpSetLink => 'Rendilo un jump set';

  @override
  String get aiRoutine => 'Scheda con l\'IA';

  @override
  String get aiIntro =>
      'StrideLift never talks to an AI. You take your exercise list out, you paste it into whatever assistant you already use, and you bring its answer back in.';

  @override
  String aiMissing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nomi non erano nella tua libreria',
      one: '1 nome non era nella tua libreria',
    );
    return '$_temp0';
  }

  @override
  String get importApps => 'Quali app legge';

  @override
  String get importOtherCsv => 'Qualsiasi altro CSV con data, esercizio, ripetizioni e peso';

  @override
  String get importAppsHint =>
      'Your workouts are added to what you already have. Nothing is replaced, and workouts you already imported are skipped.';

  @override
  String get importAskApp => 'Ti serve un\'altra app? Chiedila';

  @override
  String get awardFirstStepName => 'Primo passo';

  @override
  String get awardFirstStepLine => 'Benvenuto in StrideLift. Questa te la regala la casa.';

  @override
  String get awardFirstWorkoutName => 'Primo allenamento';

  @override
  String get awardFirstWorkoutLine => 'Il primo è registrato. Quello è il difficile.';

  @override
  String get awardFirstRoutineName => 'Prima scheda';

  @override
  String get awardFirstRoutineLine => 'Ora hai un piano a cui tornare.';

  @override
  String get awardFirstRecordName => 'Primo record';

  @override
  String get awardFirstRecordLine => 'Hai battuto il tuo massimo in un esercizio.';

  @override
  String get awardStreak3Name => 'Tre di fila';

  @override
  String get awardStreak3Line => 'Tre giorni di fila. È così che si comincia.';

  @override
  String get awardTonne1Name => 'Una tonnellata';

  @override
  String get awardTonne1Line => 'Mille chili sollevati tra tutte le tue serie.';

  @override
  String get awardSets100Name => 'Cento serie';

  @override
  String get awardSets100Line => 'Cento serie completate, una alla volta.';

  @override
  String get awardHours10Name => 'Dieci ore';

  @override
  String get awardHours10Line => 'Dieci ore di allenamento sul cronometro.';

  @override
  String get awardWorkouts50Name => 'Cinquanta allenamenti';

  @override
  String get awardWorkouts50Line => 'Cinquanta sedute alle spalle.';

  @override
  String get awardHours50Name => 'Cinquanta ore';

  @override
  String get awardHours50Line => 'Cinquanta ore dentro la palestra.';

  @override
  String get awardsTitle => 'Medaglie';

  @override
  String get yearTitle => 'Il tuo anno';

  @override
  String get yearBestMonth => 'Mese migliore';

  @override
  String get yearMonths => 'mesi';

  @override
  String get awardSpinHint => 'Trascina la medaglia per girarla';

  @override
  String get awardUnlocked => 'Nuovo traguardo sbloccato';

  @override
  String get medalNotYet => 'Not yet';

  @override
  String medalNotYetOf(String name) {
    return '$name, not yet';
  }

  @override
  String get awardNice => 'Grande!';

  @override
  String get awardSaveImage => 'Salva l\'immagine';

  @override
  String get awardSaved => 'Salvata nella galleria';

  @override
  String get awardStreak7Name => 'Sette giorni';

  @override
  String get awardStreak7Line => 'Una settimana intera senza saltare un giorno.';

  @override
  String get awardStreak30Name => 'Trenta giorni';

  @override
  String get awardStreak30Line => 'Un mese di fila. Ormai è un\'abitudine.';

  @override
  String get awardWorkouts100Name => 'Cento allenamenti';

  @override
  String get awardWorkouts100Line => 'Cento sedute registrate dall\'inizio alla fine.';

  @override
  String get awardTonnes100Name => 'Cento tonnellate';

  @override
  String get awardTonnes100Line => 'Tutto quello che hai sollevato fa 100.000 kg.';

  @override
  String get awardSets1000Name => 'Mille serie';

  @override
  String get awardSets1000Line => 'Una serie alla volta, fino a mille.';

  @override
  String get profile => 'Profilo';

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get pickBadge => 'Distintivo';

  @override
  String get statWorkouts => 'Allenamenti';

  @override
  String get statTrained => 'Allenato';

  @override
  String get statSets => 'Serie';

  @override
  String get statLifted => 'Sollevato';

  @override
  String get statStreak => 'Streak';

  @override
  String get statDays => 'giorni';

  @override
  String get unitHours => 'h';

  @override
  String get unitTonnes => 'tonnes';

  @override
  String get unitDays => 'giorni';

  @override
  String get snapshots => 'Foto';

  @override
  String get snapNow => 'Scattane una';

  @override
  String get addCover => 'Metti una copertina';

  @override
  String get addTodayWidget => 'Oggi: fatto o no';

  @override
  String get photosCard => 'Le tue foto';

  @override
  String get handleLabel => 'Nome utente';

  @override
  String get setupTitle => 'Riempi questi e il resto della pagina si riempie da solo';

  @override
  String get setupHint =>
      'Ogni numero qui viene da quello che registri. Niente viene inviato da nessuna parte.';

  @override
  String get setupWorkout => 'Registra il tuo primo allenamento';

  @override
  String get setupWeight => 'Segna il tuo peso';

  @override
  String get setupMeasures => 'Prendi le tue misure';

  @override
  String get setupPhoto => 'Scatta la prima foto dei progressi';

  @override
  String get progressTitle => 'Progressi';

  @override
  String get tileVolume30 => 'Volume · 30g';

  @override
  String get tileAddWeight => 'Segnalo';

  @override
  String get heatToneTitle => 'Colore della mappa';

  @override
  String get heatToneHint => 'Cambia solo come vengono dipinti la griglia e il corpo.';

  @override
  String get thisWeekTitle => 'Questa settimana';

  @override
  String get momentsEmptyTitle => 'Qui non c\'è ancora niente';

  @override
  String get deletePhotoTitle => 'Cancellare questa foto?';

  @override
  String get deletePhotoBody => 'Sparisce per sempre.';

  @override
  String get awardsEarned => 'Conquistate';

  @override
  String get awardsLocked => 'Da conquistare';

  @override
  String get awardStreak100Name => 'Cento giorni';

  @override
  String get awardWorkouts10Name => 'Dieci allenamenti';

  @override
  String get awardWorkouts10Line => 'I primi dieci sono quelli che decidono.';

  @override
  String get awardWorkouts365Name => 'Trecentosessantacinque';

  @override
  String get awardWorkouts365Line => 'Un allenamento per ogni giorno dell\'anno, registrati uno a uno.';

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
  String get awardTonnes10Name => 'Dieci tonnellate';

  @override
  String get awardTonnes10Line => 'Diecimila chili ti sono passati per le mani.';

  @override
  String get awardHours100Name => 'Cento ore';

  @override
  String get awardHours100Line => 'Cento ore sotto il bilanciere, cronometro alla mano.';

  @override
  String awardWonOn(String date) {
    return 'Conquistata il $date';
  }

  @override
  String badgeName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'gold': 'Oro',
      'blue': 'Blu',
      'green': 'Verde',
      'other': 'Distintivo',
    });
    return '$_temp0';
  }

  @override
  String memberSince(String date) {
    return 'Dal $date';
  }

  @override
  String levelShort(int n) {
    return 'Livello $n';
  }

  @override
  String levelToNext(int n, int next) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti al livello $next',
      one: '1 allenamento al livello $next',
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
      'ember': 'Brace',
      'green': 'Verde',
      'blue': 'Blu',
      'mono': 'Grigio',
      'other': 'Colore',
    });
    return '$_temp0';
  }

  @override
  String setsThisWeek(int n) {
    return '$n serie';
  }

  @override
  String weekOfGoal(int n, int goal) {
    return '$n di $goal questa settimana';
  }

  @override
  String momentCount(int n) {
    return '$n foto';
  }

  @override
  String photosSelected(int n) {
    return '$n selezionate';
  }

  @override
  String deletePhotosTitle(int n) {
    return 'Eliminare $n foto?';
  }

  @override
  String get momentsEmptyHint =>
      'Fotografa la palestra, la lavagna, come hai caricato il bilanciere… quello che vuoi ricordare. Restano sul telefono e le vedi solo tu.';

  @override
  String get awardStreak100Line => 'Cento giorni di fila. Quella non è più motivazione, quello sei tu.';

  @override
  String get coverLabel => 'COPERTINA';

  @override
  String get removeCover => 'Togli la copertina';

  @override
  String get startTitle => 'Inizia l\'allenamento';

  @override
  String get logTitle => 'Segna un allenamento';

  @override
  String get logHint => 'Senza cronometro: riempi solo quello che hai fatto.';

  @override
  String get orStartFrom => 'Oppure parti da';

  @override
  String get pickExercisesOption => 'Scegli gli esercizi';

  @override
  String get chooseFocusOption => 'Scegli per muscoli';

  @override
  String get plannedRoutine => 'PREVISTA';

  @override
  String get logWorkoutAction => 'SEGNA UN ALLENAMENTO';

  @override
  String get logging => 'SEGNANDO';

  @override
  String get placesLabel => 'I miei posti';

  @override
  String get undo => 'Annulla';

  @override
  String get deleteSet => 'Elimina serie';

  @override
  String get setDeleted => 'Serie eliminata';

  @override
  String get removeWarmup => 'Togli riscaldamento';

  @override
  String get addWeightAction => 'Aggiungi peso';

  @override
  String get workoutOverview => 'Questo allenamento';

  @override
  String get allExercisesShort => 'Tutti';

  @override
  String setsDoneOf(int done, int total) {
    return '$done/$total serie';
  }

  @override
  String get nowLabel => 'Ora';

  @override
  String get deleteWorkout => 'Elimina allenamento';

  @override
  String get deleteWorkoutBody => 'Questo allenamento e tutte le sue serie verranno tolti dallo storico.';

  @override
  String get themeAuto => 'Auto';

  @override
  String get themeAutoHint => 'Segue il telefono';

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
  String get demoSizeTitle => 'Demo dell\'esercizio in allenamento';

  @override
  String get demoLarge => 'Grande';

  @override
  String get demoSmall => 'Piccola';

  @override
  String get demoOff => 'Nascosta';

  @override
  String get demoLoopTitle => 'Animazione della demo';

  @override
  String get demoLoopAlways => 'In loop';

  @override
  String get demoLoopShort => '10 secondi';

  @override
  String get demoLoopHint =>
      'Si muove per circa 10 secondi e si ferma sulla posizione iniziale. Tocca la demo per rivederla.';

  @override
  String get alarmStyleTitle => 'A fine recupero';

  @override
  String get alarmStyleLoud => 'Suona sempre';

  @override
  String get alarmStyleQuiet => 'Rispetta il silenzioso';

  @override
  String get alarmStyleVibrate => 'Solo vibrazione';

  @override
  String get alarmStyleHint =>
      '«Suona sempre» usa il volume della sveglia, anche in silenzioso. «Rispetta il silenzioso» usa quello delle notifiche e, se il telefono è muto, vibra soltanto.';

  @override
  String get suggestedPicks => 'Suggeriti per te';

  @override
  String get moreOptions => 'Altre opzioni';

  @override
  String get suggestInWorkouts => 'Suggerisci negli allenamenti rapidi';

  @override
  String get suggestInWorkoutsHint =>
      'Se lo spegni, non comparirà tra le proposte. Potrai sempre aggiungerlo a mano.';

  @override
  String get onbPlaceTitle => 'Dove ti alleni?';

  @override
  String get onbPlaceWhy =>
      'Segna tutti i posti dove ti alleni. Ti proporremo solo quello che puoi fare in ognuno.';

  @override
  String get onbPlaceGear => 'Cosa hai lì?';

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
    return 'DISTANZA ($unit)';
  }

  @override
  String get timeCol => 'TEMPO';

  @override
  String get timePerSideCol => 'TEMPO / LATO';

  @override
  String get timeMinutesTitle => 'Tempo (minuti)';

  @override
  String get timeSecondsTitle => 'Tempo (secondi)';

  @override
  String distanceTitle(String unit) {
    return 'Distanza ($unit)';
  }

  @override
  String get holdLabel => 'Tieni';

  @override
  String get stopLabel => 'Stop';

  @override
  String startHold(String time) {
    return 'Inizia · $time';
  }

  @override
  String get exerciseTypeLabel => 'Si registra per';

  @override
  String get typeReps => 'Ripetizioni e peso';

  @override
  String get typeTime => 'Tempo';

  @override
  String get typeCardio => 'Distanza e tempo';

  @override
  String get exerciseTypeHint =>
      'Il cardio, come correre o nuotare, registra distanza e tempo. Le tenute, come il plank, solo il tempo.';

  @override
  String get howToLabel => 'Come si fa (facoltativo)';

  @override
  String get howToHint => 'Un passaggio per riga';

  @override
  String get editExercise => 'Modifica esercizio';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get noStepsYet => 'Ancora nessun passaggio. Scrivi i tuoi per ricordare come lo esegui.';

  @override
  String get addSteps => 'Scrivi i passaggi';

  @override
  String get setTypeRestPause => 'Rest-pause';

  @override
  String get setTypeNormalInfo => 'Una serie normale. Conta per il volume e i record.';

  @override
  String get setTypeWarmupInfo => 'Serie leggere per scaldarsi. Non contano per il volume né per i record.';

  @override
  String get setTypeDropInfo => 'Subito dopo una serie, riduci il peso e continua senza riposare.';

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
      'Continua finché non riesci a fare un\'altra ripetizione pulita. Segna quelle fatte davvero.';

  @override
  String get setTypeRestPauseInfo =>
      'Riposa da 10 a 20 secondi dopo la serie, poi strappa qualche ripetizione in più.';

  @override
  String get planFormatNotes =>
      'Usa i nomi degli esercizi esattamente come nella lista. \"sets\", \"reps\" (un numero o un intervallo come \"8-12\"), \"weight\" (nell\'unità indicata), \"rest\" in secondi e \"days\" sono facoltativi. Per gli esercizi segnati cardio o a tempo nella lista, usa \"time\" (secondi, o come \"30:00\") e \"distance\" (in km) al posto di \"reps\"; per dare a ogni serie i suoi valori, elencale in \"plan\", una voce per serie con le sue \"reps\" e il suo \"weight\". \"type\" indica il tipo di serie: \"warmup\", \"drop\", \"failure\", \"restpause\" o \"cluster\"; sull\'esercizio vale per tutte le sue serie di lavoro, dentro \"plan\" solo per quella serie. \"superset\": true collega un esercizio al successivo, \"jumpset\": true fa lo stesso con un riposo in mezzo. Per più settimane, raggruppa le routine dentro \"weeks\" come nel secondo esempio.';

  @override
  String get planSets => 'Pianifica le serie';

  @override
  String get planSetsHint =>
      'Scegli tipo, ripetizioni e peso di ogni serie. Lascia il peso su Auto per partire dall\'ultima sessione.';

  @override
  String get planHintReps =>
      'Scegli il tipo e le ripetizioni di ogni serie. Auto parte dalla tua ultima sessione.';

  @override
  String get planHintTime => 'Scegli il tipo e il tempo di ogni serie. Auto parte dalla tua ultima sessione.';

  @override
  String get planHintTimeWeight =>
      'Scegli il tipo, il tempo e il peso di ogni serie. Auto parte dalla tua ultima sessione.';

  @override
  String get planHintCardio =>
      'Scegli la distanza e il tempo di ogni serie. Auto parte dalla tua ultima sessione.';

  @override
  String get timeOnly => 'Solo tempo';

  @override
  String get autoValue => 'Auto';

  @override
  String get clearPlan => 'Rimuovi il piano';

  @override
  String get shareRoutine => 'Condividi routine';

  @override
  String get shareWeek => 'Condividi la mia settimana';

  @override
  String get shareWeekHint => 'Tutte le tue routine e il giorno di ciascuna.';

  @override
  String shareMessage(String name) {
    return '$name: apri il file con StrideLift per aggiungerlo.';
  }

  @override
  String get importRoutines => 'Importa routine';

  @override
  String get importPasteHint =>
      'Incolla qui una routine: una condivisa da StrideLift, la risposta di un\'IA, JSON o CSV.';

  @override
  String get pasteAction => 'Incolla';

  @override
  String routineCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n routine', one: '1 routine');
    return '$_temp0';
  }

  @override
  String get useTheirSchedule => 'Usa anche il suo piano settimanale';

  @override
  String get useTheirScheduleHint =>
      'I giorni che porta sostituiscono quello che hai pianificato in quei giorni.';

  @override
  String get addToMyRoutines => 'Aggiungi alle mie routine';

  @override
  String routinesAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n routine aggiunte',
      one: '1 routine aggiunta',
    );
    return '$_temp0';
  }

  @override
  String get nothingToImport => 'Qui non c\'è niente che StrideLift possa importare';

  @override
  String get aiStepCopy =>
      'Copia la richiesta. Contiene la tua lista di esercizi e il formato che StrideLift legge.';

  @override
  String get aiStepAsk =>
      'Incollala in una IA qualsiasi e di\' cosa vuoi: giorni a settimana, obiettivo, quante settimane.';

  @override
  String get aiStepPaste => 'Incolla qui sotto la risposta e importala. Nessun file da creare.';

  @override
  String get copyForAi => 'Copia per l\'IA';

  @override
  String get copiedDone => 'Copiato';

  @override
  String get aiPasteHint => 'Incolla qui la risposta dell\'IA';

  @override
  String get importAction => 'Importa';

  @override
  String get showFormat => 'Vedi il formato';

  @override
  String get shareAsFile => 'Condividi come file';

  @override
  String get recoveryTab => 'Recupero';

  @override
  String recoveryOverall(int pct) {
    return 'Corpo recuperato al $pct%';
  }

  @override
  String get recoveryAllFresh => 'È tutto recuperato. Buona giornata per allenare qualsiasi cosa.';

  @override
  String recoveryStill(String muscles) {
    return 'Ancora in recupero: $muscles';
  }

  @override
  String get recoveryTired => 'Affaticato';

  @override
  String get recoveryFresh => 'Fresco';

  @override
  String get recoveryHint =>
      'Tocca un muscolo per vedere quanto è recuperato. Le serie recenti pesano di più, e quelle più dure (per RPE) ancora di più.';

  @override
  String recoveryPct(int pct) {
    return '$pct% recuperato';
  }

  @override
  String readyInHours(int h) {
    return 'pronto tra ~$h h';
  }

  @override
  String get tplAbcd => 'Quattro giorni: petto e tricipiti, schiena e bicipiti, gambe, spalle e addome.';

  @override
  String get tplAbcde => 'Cinque giorni, un gruppo ciascuno: petto, schiena, gambe, spalle, braccia.';

  @override
  String get elapsedCaps => 'TRASCORSO';

  @override
  String get tapToChange => 'Tocca per cambiare';

  @override
  String get swipeToSkipHint => 'Scorri il timer di lato per saltare il recupero.';

  @override
  String get screenLocked => 'Schermo bloccato';

  @override
  String get lockedHint => 'Tieni premuta l\'impronta in alto per sbloccare';

  @override
  String get liveDoneSet => 'Serie fatta';

  @override
  String get liveSkipRest => 'Salta recupero';

  @override
  String get livePause => 'Pausa';

  @override
  String get liveResume => 'Riprendi';

  @override
  String get liveNext => 'Avanti';

  @override
  String liveUpNext(String name) {
    return 'Poi: $name';
  }

  @override
  String get stickerOpen => 'Condividi su una foto';

  @override
  String get stickerNoPhoto => 'Senza foto';

  @override
  String get stickerWorkout => 'Allenamento';

  @override
  String get stickerStreak => 'Serie';

  @override
  String get stickerDate => 'Data';

  @override
  String get stickerHint => 'Trascinalo per spostarlo, pizzica per ridimensionarlo o ruotarlo';

  @override
  String get stickerSaved => 'Salvata nella galleria';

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
  String get stickerWeek => 'Questa settimana';

  @override
  String get getReady => 'Preparati';

  @override
  String sideOfTwo(String n) {
    return 'Lato $n di 2';
  }

  @override
  String get switchSides => 'Cambia lato';

  @override
  String get stickerGallery => 'Galleria';

  @override
  String get stickerCamera => 'Fotocamera';

  @override
  String get shareIntroTitle => 'Condividi questa scheda';

  @override
  String get shareIntroBody =>
      'Mandala al partner, a un amico o alla famiglia. Riceveranno un piccolo file che si apre con StrideLift e la aggiunge con un tocco, con serie e pesi.';

  @override
  String get removedFromRoutine => 'Tolto dalla scheda';

  @override
  String get radarTitle => 'Ultimi 30 giorni';

  @override
  String get radarHint => 'Guarda quali zone hanno bisogno di più lavoro';

  @override
  String get radarEmpty => 'Allenati qualche giorno per vedere il tuo equilibrio';

  @override
  String get radarBalanced => 'Finora c\'è un buon equilibrio';

  @override
  String radarFocus(String list) {
    return 'Serve di più: $list';
  }

  @override
  String get countdownReady => 'Preparati';

  @override
  String get countdownSkip => 'Tocca per iniziare subito';

  @override
  String get countdownSetting => 'Conto alla rovescia prima di iniziare';

  @override
  String get effortSetting => 'Annota lo sforzo';

  @override
  String get effortHint =>
      'RPE: 10 è non riuscire a farne un’altra; 8, che te ne restavano due. RIR conta le ripetizioni che ti restavano. Se la serie lo ha, l’1RM stimato usa la tabella RPE.';

  @override
  String get rirHint => '0 è non riuscire a farne un’altra; 2, che te ne restavano due.';

  @override
  String get addWeekWidget => 'Aggiungi widget della settimana';

  @override
  String get gamificationSetting => 'Medaglie e livelli';

  @override
  String repCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n rip.', one: '$n rip.');
    return '$_temp0';
  }

  @override
  String get prBestSet => 'Serie migliore';

  @override
  String get weekStartSetting => 'La settimana inizia di';

  @override
  String get streakByGoalSetting => 'Streak by weekly goal';

  @override
  String get stepOutOfWorkout => 'Metti in pausa ed esci';

  @override
  String get saveToRoutine => 'SALVA LE MODIFICHE NELLA SCHEDA';

  @override
  String get routineUpdated => 'Scheda aggiornata';

  @override
  String saveChangesTitle(String name) {
    return 'Salvare le modifiche in $name?';
  }

  @override
  String get saveChangesBody => 'La prossima volta che la avvii, la scheda avrà queste modifiche.';

  @override
  String get routineOrderChanged => 'Nuovo ordine degli esercizi';

  @override
  String get mineOnly => 'Creati da te';

  @override
  String createNamed(String name) {
    return 'Non c’è? Crea «$name»';
  }

  @override
  String get orStartWith => 'Oppure inizia con';

  @override
  String get warmupFocus => 'Riscaldamento';

  @override
  String get warmupFocusHint => 'Mobilità e attivazione, con o senza attrezzi';

  @override
  String get cardioFocus => 'Cardio';

  @override
  String get cardioPickHint => 'Tap what you want to do today, one or more.';

  @override
  String get cardioFocusHint => 'Corsa, bici, vogatore o corda, per distanza e tempo';

  @override
  String get homeRecommended => 'Consigliati nella home';

  @override
  String get homeRoutines => 'Routine nella home';

  @override
  String get homeRoutinesHint => 'L\'ultima fatta per prima';

  @override
  String get homeWeekStats => 'Questa settimana nella home';

  @override
  String get homeWeekStatsHint => 'Volume, serie e record della settimana';

  @override
  String get stepsSetting => 'Passi da Health Connect';

  @override
  String get stepsSettingHint => 'I passi di oggi in Home';

  @override
  String get stepsToday => 'Passi oggi';

  @override
  String stepsOfGoal(String goal) {
    return 'su $goal';
  }

  @override
  String stepsTodayCount(String count) {
    return '$count passi oggi';
  }

  @override
  String get stepsGoal => 'Obiettivo di passi giornaliero';

  @override
  String get stepsNoAccess => 'Nessun accesso ai tuoi passi';

  @override
  String get stepsGrant => 'Tocca per consentirlo in Health Connect';

  @override
  String get stepsInfoRead =>
      'Legge solo il numero di passi. Non legge nient’altro e non scrive mai in Health Connect.';

  @override
  String get stepsInfoLocal => 'Your steps stay on your phone and in your own backups.';

  @override
  String get stepsInfoOff => 'Puoi disattivarlo quando vuoi, nelle Impostazioni o in Health Connect.';

  @override
  String get stepsManage => 'Gestisci autorizzazione';

  @override
  String get routineDoneToday => 'Fatto per oggi · ottimo lavoro';

  @override
  String get trainAgain => 'Allenati ancora';

  @override
  String lastDoneAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni fa',
      one: 'Fatta ieri',
      zero: 'Fatta oggi',
    );
    return '$_temp0';
  }

  @override
  String get archivedFilter => 'Archiviati';

  @override
  String get archiveExercise => 'Archivia esercizio';

  @override
  String get restoreExercise => 'Ripristina';

  @override
  String get archivedToast => 'Esercizio archiviato';

  @override
  String get archivedToastHint => 'Lo trovi in Esercizi › Archiviati';

  @override
  String get archivedBanner => 'Archiviato. Non compare in elenchi e suggerimenti; lo storico resta.';

  @override
  String get videoMarksHint =>
      'Metti in pausa su un passo e tocca la puntina per saltarci la prossima volta.';

  @override
  String get videoMarkHere => 'Segna qui questo passo';

  @override
  String get sectionGeneral => 'Generale';

  @override
  String get sectionTraining => 'Allenamento';

  @override
  String get sectionAlerts => 'Promemoria e allarme';

  @override
  String get sectionHome => 'Home';

  @override
  String get sectionWidgets => 'Widget';

  @override
  String get sectionData => 'Dati e backup';

  @override
  String get multiPlanSetting => 'Più schede al giorno';

  @override
  String get multiPlanHint => 'Tocca ogni scheda di questo giorno. Seguono l’ordine in cui le aggiungi.';

  @override
  String routineOfDay(int n, int total) {
    return '$n di $total oggi';
  }

  @override
  String get nextToday => 'Prossima oggi';

  @override
  String get planAboutMe => 'Su di me:';

  @override
  String planBody(String sex, int age, String height, String weight) {
    return '$sex, $age anni, $height di altezza, $weight.';
  }

  @override
  String planDays(int n) {
    return 'Voglio allenarmi $n giorni a settimana.';
  }

  @override
  String get planNoHistory =>
      'Nessun allenamento registrato: trattami da principiante e resta prudente con volume e carichi.';

  @override
  String planHistory(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti negli ultimi 30 giorni.',
      one: '1 allenamento negli ultimi 30 giorni.',
    );
    return '$_temp0';
  }

  @override
  String get planBestLifts => 'Migliori serie recenti';

  @override
  String get planAskFirst =>
      'Se non conosci il mio obiettivo (forza, massa, dimagrimento o forma generale) o quanto può durare una sessione, chiedimelo prima con un breve messaggio. Poi rispondi solo in JSON.';

  @override
  String get backToTop => 'Torna su';

  @override
  String get deleteExerciseTitle => 'Eliminare questo esercizio?';

  @override
  String deleteExerciseBody(String name) {
    return '«$name» verrà tolto dalla libreria e dalle schede. Le serie passate restano.';
  }

  @override
  String get exportForStravaHint =>
      'Caricalo dal browser su strava.com/upload/select (l’app di Strava non importa file). Compare come allenamento con i pesi, con le tue serie.';

  @override
  String get manualStartTime => 'Ora di inizio';

  @override
  String get manualDuration => 'Durata';

  @override
  String get manualDurationUnset => 'Aggiungi durata';

  @override
  String get stravaRow => 'Esporta su Strava (beta)';

  @override
  String get stravaBeta => 'BETA';

  @override
  String get stravaIntro =>
      'Scegli un allenamento da portare su Strava. Ottieni un file .fit: caricalo dal browser su strava.com/upload/select e compare come allenamento con i pesi, con le tue serie.';

  @override
  String shareTo(String app) {
    return 'Share to $app';
  }

  @override
  String get shareMore => 'More';

  @override
  String get shareFeed => 'My feed';

  @override
  String get stravaEmpty => 'Ancora nessun allenamento da esportare.';

  @override
  String get tapToPause => 'Tocca per mettere in pausa';

  @override
  String get holdPausedHint => 'In pausa · tocca per riprendere';

  @override
  String get finishHoldNow => 'Chiudi la serie ora';

  @override
  String get barWeightExercise => 'Peso del bilanciere o della slitta';

  @override
  String get barWeightHint => 'Usato dal calcolatore dei dischi';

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
  String get barWeightCustom => 'Personalizzato · tocca per azzerare';

  @override
  String get groupRename => 'Rinomina gruppo';

  @override
  String get groupUngroup => 'Togli il gruppo, tieni le routine';

  @override
  String get groupDeleteAll => 'Elimina gruppo e routine';

  @override
  String groupDeleteTitle(String name) {
    return 'Eliminare «$name»?';
  }

  @override
  String groupDeleteBody(String count) {
    return 'Verranno eliminate $count. Lo storico degli allenamenti resta.';
  }

  @override
  String get tplRr =>
      'Il classico di r/bodyweightfitness: tutto il corpo tre giorni a settimana. Passa al livello successivo quando diventa facile.';

  @override
  String get levelUpKicker => 'PROSSIMO PASSO';

  @override
  String levelUpBody(int reps, String name) {
    return '3×$reps su $name per due allenamenti di fila. Pronto per il passo successivo?';
  }

  @override
  String levelUpSwap(String routine) {
    return 'Sostituiscilo in $routine';
  }

  @override
  String get levelUpSee => 'Guarda come si fa';

  @override
  String get levelUpLater => 'Non ora';

  @override
  String get levelUpStay => 'Resto su questo';

  @override
  String levelUpSwapped(String name, String routine) {
    return '$name ora è in $routine';
  }

  @override
  String get levelUpStayed => 'Niente più suggerimenti di progressione per questo';

  @override
  String get levelHintsSetting => 'Suggerisci il passo successivo';

  @override
  String get heatmapLabelsSetting => 'Giorni e mesi sulla mappa attività';

  @override
  String get rmPercent => 'PERCENTUALE';

  @override
  String rmAtPercent(String pct) {
    return '$pct del tuo massimale';
  }

  @override
  String get copyWorkout => 'Copia come testo';

  @override
  String get goalSet => 'Imposta un obiettivo';

  @override
  String get goalTargetReps => 'RIPETIZIONI OBIETTIVO';

  @override
  String goalToGo(String value) {
    return 'Mancano $value';
  }

  @override
  String get goalReached => 'Obiettivo raggiunto';

  @override
  String goalDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mancano $n giorni',
      one: 'Manca 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get goalOverdue => 'Data superata';

  @override
  String get goalDeadline => 'SCADENZA';

  @override
  String get goalNoDeadline => 'Nessuna scadenza';

  @override
  String get goalRemove => 'Rimuovi obiettivo';

  @override
  String get exerciseNameMissing => 'Dagli un nome';

  @override
  String get aliasesLabel => 'Altri nomi (facoltativo)';

  @override
  String get aliasesHint => 'Altri nomi, separati da virgole';

  @override
  String alsoCalled(String names) {
    return 'Anche: $names';
  }

  @override
  String get addToRoutine => 'Aggiungi a routine';

  @override
  String inRoutines(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n routine',
      one: 'In 1 routine',
      zero: 'Non è ancora in nessuna routine',
    );
    return '$_temp0';
  }

  @override
  String get alreadyInRoutine => 'Già presente';

  @override
  String get restInRoutine => 'Recupero in questa routine';

  @override
  String get restInRoutineHint => 'Lo stesso dell’esercizio';

  @override
  String get restInRoutineReset => 'Solo qui · tocca per togliere';

  @override
  String get swapExercise => 'Cambia esercizio';

  @override
  String get swapShort => 'Cambia';

  @override
  String swapHint(String name) {
    return 'Al posto di $name, solo oggi. Alla fine potrai tenerlo nella routine.';
  }

  @override
  String get swapKeepsDone => 'Le serie già fatte restano; il nuovo continua con quelle mancanti.';

  @override
  String swapSameMuscle(String muscle) {
    return 'Stesso muscolo · $muscle';
  }

  @override
  String get swapDoneBefore => 'Già fatto';

  @override
  String get multiPlanSettingHint => 'Più di una routine nello stesso giorno della settimana';

  @override
  String get levelHintsHint => 'Propone la versione più difficile';

  @override
  String get focusCardHint => 'La routine di oggi, in cima alla Home';

  @override
  String get gamificationHint => 'Medaglie, livello e festa';

  @override
  String get exerciseSettings => 'Impostazioni di questo esercizio';

  @override
  String get exerciseSettingsHint => 'Recupero, progressione, riscaldamento e altro';

  @override
  String get appIcon => 'Icona dell\'app';

  @override
  String get appIconHint => 'Come appare StrideLift nella schermata Home';

  @override
  String get appIconColors => 'Colori';

  @override
  String get appIconDesigns => 'Design';

  @override
  String get appIconNote => 'La schermata Home può metterci qualche secondo a mostrare il cambio.';

  @override
  String get appIconDefault => 'Originale';

  @override
  String get appIconLight => 'Chiaro';

  @override
  String get appIconSand => 'Sabbia';

  @override
  String get appIconGraphite => 'Grafite';

  @override
  String get appIconSage => 'Salvia';

  @override
  String get appIconNight => 'Notte';

  @override
  String get appIconMaterial => 'Material';

  @override
  String get appIconMedal => 'Medaglia';

  @override
  String get appIconGlass => 'Vetro';

  @override
  String get appIconStopwatch => 'Cronometro';

  @override
  String get appIconMarble => 'Marmo';

  @override
  String get nfcRow => 'Adesivo NFC';

  @override
  String get nfcRowHint => 'Avvicina il telefono e vedi l\'allenamento di oggi';

  @override
  String get nfcTitle => 'Adesivo NFC';

  @override
  String get nfcSubtitle => 'Un adesivo per tutta la settimana';

  @override
  String get nfcPoint1 => 'L\'allenamento di oggi, pronto';

  @override
  String get nfcPoint1Body =>
      'Avvicini il telefono e si apre la routine di oggi con i suoi esercizi. La inizi tu quando sei pronto.';

  @override
  String get nfcPoint2 => 'Nei giorni di riposo te lo dice';

  @override
  String get nfcPoint2Body => 'Se oggi è riposo lo vedrai, e puoi allenarti lo stesso se vuoi.';

  @override
  String get nfcPoint3 => 'Si scrive una volta';

  @override
  String get nfcPoint3Body =>
      'Cambia il piano quando vuoi: l\'adesivo apre sempre quello che c\'è in programma quel giorno.';

  @override
  String get nfcUse => 'Usa l\'adesivo';

  @override
  String get nfcUseHint => 'Se è spento, avvicinare l\'adesivo non fa nulla';

  @override
  String get nfcWrite => 'Scrivi un adesivo';

  @override
  String get nfcOn => 'Attivo';

  @override
  String get nfcOff => 'Spento';

  @override
  String get todayRestBody => 'Riposare fa parte del piano. I muscoli crescono mentre recuperi.';

  @override
  String get todayNotNow => 'Non ora';

  @override
  String get nfcWaitTitle => 'Avvicina l\'adesivo al telefono';

  @override
  String get nfcWaitBody => 'Appoggialo sul retro del telefono, vicino alla fotocamera, finché non vibra.';

  @override
  String get nfcTip =>
      'Va bene qualsiasi adesivo NTAG213, 215 o 216. Sono i più comuni e costano pochissimo.';

  @override
  String get nfcDoneTitle => 'Adesivo pronto';

  @override
  String get nfcDoneBody => 'Attaccalo dove lo vedrai arrivando: la borsa, la borraccia o l\'armadietto.';

  @override
  String get nfcOffTitle => 'L\'NFC è spento';

  @override
  String get nfcOffBody => 'Attiva l\'NFC nelle impostazioni del telefono per scrivere l\'adesivo.';

  @override
  String get nfcOpenSettings => 'Apri impostazioni';

  @override
  String get nfcFailTitle => 'Impossibile scriverlo';

  @override
  String get nfcErrLocked => 'Questo adesivo è bloccato e non si può scrivere.';

  @override
  String get nfcErrSmall => 'Non ci sta su questo adesivo. Usa un NTAG213 o più grande.';

  @override
  String get nfcErrLost => 'L\'adesivo si è mosso prima della fine. Tienilo fermo e riprova.';

  @override
  String get nfcErrUnsupported => 'Questo adesivo non è compatibile. Usa un NTAG213, 215 o 216.';

  @override
  String get nfcRetry => 'Riprova';

  @override
  String get raceTitle => 'Contro la tua ultima sessione';

  @override
  String raceSince(String date) {
    return 'Confronto con il $date';
  }

  @override
  String get raceAhead => 'Sei avanti';

  @override
  String get raceBehind => 'Ancora da recuperare';

  @override
  String get raceEven => 'Testa a testa';

  @override
  String get raceToday => 'Oggi';

  @override
  String get raceThen => 'Allora';

  @override
  String get raceHint =>
      'Si confrontano solo le stesse serie: se ne hai fatte 2, con le tue prime 2 di quel giorno.';

  @override
  String get placeActiveNow => 'Sei qui';

  @override
  String get placeTapToUse => 'tocca per allenarti qui';

  @override
  String get intervalDays => 'giorni';

  @override
  String goalDaysShort(int done, int target) {
    return '$done/$target giorni';
  }

  @override
  String get toolNameRpe => 'Carico da RPE';

  @override
  String get toolTitleRpe => 'Carico da RPE';

  @override
  String get toolDescRpe => 'Che peso usare per lo sforzo che vuoi';

  @override
  String get toolNameDots => 'Livello di forza';

  @override
  String get toolTitleDots => 'Livello di forza (DOTS)';

  @override
  String get toolDescDots => 'La tua forza rispetto al tuo peso';

  @override
  String rpeResultHint(int reps, String rpe) {
    return 'Per $reps ripetizioni a RPE $rpe';
  }

  @override
  String get rpeYourSet => 'Una serie appena fatta';

  @override
  String get rpeGoal => 'Cosa vuoi fare';

  @override
  String rpeOneRmLine(String value) {
    return '1RM stimato: $value';
  }

  @override
  String get rpeExplain => 'RPE 10 vuol dire che non ne facevi un’altra; 8, che te ne restavano due.';

  @override
  String get dotsBestLifts => 'I tuoi massimali';

  @override
  String get dotsSquat => 'SQUAT';

  @override
  String get dotsBench => 'PANCA PIANA';

  @override
  String get dotsDeadlift => 'STACCO';

  @override
  String dotsTotalLine(String value) {
    return 'Totale: $value';
  }

  @override
  String get dotsExplain =>
      'Confronta la tua forza con quella di chiunque, a prescindere dal peso. Usa il tuo massimale o il 1RM stimato.';

  @override
  String get dotsLevel0 => 'Principiante';

  @override
  String get dotsLevel1 => 'Intermedio';

  @override
  String get dotsLevel2 => 'Avanzato';

  @override
  String get dotsLevel3 => 'Molto avanzato';

  @override
  String get dotsLevel4 => 'Élite';

  @override
  String get toolNameWilks => 'Wilks';

  @override
  String get toolTitleWilks => 'Punteggio Wilks';

  @override
  String get toolDescWilks => 'Il punteggio classico del powerlifting';

  @override
  String get wilksExplain =>
      'La formula classica del powerlifting. DOTS l’ha sostituita nel 2020, ma molte gare e classifiche la usano ancora.';

  @override
  String get toolNameFfmi => 'FFMI';

  @override
  String get toolTitleFfmi => 'Indice di massa magra';

  @override
  String get toolDescFfmi => 'Quanto muscolo per la tua altezza';

  @override
  String get ffmiBodyFat => 'MASSA GRASSA';

  @override
  String ffmiLeanLine(String value) {
    return 'Massa magra: $value';
  }

  @override
  String get ffmiExplain =>
      'Come il BMI, ma senza il grasso: conta solo la tua massa magra. Corretto per l’altezza, così alti e bassi si confrontano in modo equo.';

  @override
  String get ffmiLevel0 => 'Sotto la media';

  @override
  String get ffmiLevel1 => 'Nella media';

  @override
  String get ffmiLevel2 => 'Sopra la media';

  @override
  String get ffmiLevel3 => 'Eccellente';

  @override
  String get ffmiLevel4 => 'Eccezionale';

  @override
  String get rpeEffortLabel => 'Sforzo (RPE)';

  @override
  String get restRowHint => 'Tra le serie, se l’esercizio non ha il suo';

  @override
  String get effortRowHint => 'Segna RPE o RIR a ogni serie';

  @override
  String get countdownHint => '3, 2, 1 prima della prima serie';

  @override
  String get keepScreenOnHint => 'Lo schermo resta acceso mentre ti alleni';

  @override
  String get librePodsHrmSetting => 'Control AirPods heart rate with LibrePods';

  @override
  String get librePodsHrmHint =>
      'Starts heart rate on your AirPods Pro 3 with the workout, shows it live and stops it at the end';

  @override
  String get librePodsHrmMissing => 'LibrePods isn\'t installed, so this does nothing yet';

  @override
  String get demoSizeRowHint => 'Il disegno dell’esercizio durante l’allenamento';

  @override
  String get demoLoopRowHint => 'Se l’animazione si ripete o si ferma';

  @override
  String get trainReminderRowHint => 'Un promemoria nei giorni di allenamento';

  @override
  String get alarmSoundRowHint => 'Cosa suona a fine recupero';

  @override
  String get alarmStyleRowHint => 'Se suona anche in silenzioso';

  @override
  String get recommendedRowHint => 'Esercizi che ti proponiamo in Home';

  @override
  String get weightStepSetting => 'Incremento del peso';

  @override
  String get weightStepHint => 'Quanto aggiungono i pulsanti − e +';

  @override
  String get prBestWorkout => 'Miglior allenamento';

  @override
  String get mergeExercise => 'Unisci';

  @override
  String mergeExerciseInto(String name) {
    return 'Unisci $name a…';
  }

  @override
  String get mergeExerciseTitle => 'Unire gli esercizi?';

  @override
  String mergeExerciseBody(String from, String to) {
    return 'Tutto lo storico di «$from» passa a «$to». «$from» resta nella tua libreria. Non si può annullare.';
  }

  @override
  String get mergedToast => 'Storico unito';

  @override
  String get nutrition => 'Nutrizione';

  @override
  String get nutritionHomeEmpty => 'Acqua, proteine e calorie';

  @override
  String nutritionHomeDetail(String energy, int protein) {
    return '$energy · $protein g di proteine';
  }

  @override
  String get nutritionToday => 'Oggi';

  @override
  String get nutritionYesterday => 'Ieri';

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
  String get nutritionGoals => 'Obiettivi del giorno';

  @override
  String get kcalLabel => 'CALORIE';

  @override
  String get kcalOver => 'in più';

  @override
  String get waterLabel => 'ACQUA';

  @override
  String get waterDone => 'Obiettivo raggiunto';

  @override
  String get waterCustom => 'Altra quantità';

  @override
  String get glassSize => 'Misura del bicchiere';

  @override
  String get supplementsLabel => 'INTEGRATORI';

  @override
  String get suppDoctor => 'From my doctor, such as iron';

  @override
  String get supplementsEmpty => 'Toccane uno per aggiungerlo, o + per il tuo.';

  @override
  String get supplementsOwn => 'If you take something regularly, you can add it here.';

  @override
  String get addSupplement => 'Nuovo integratore';

  @override
  String get supplementNameHint => 'Creatina, vitamina D…';

  @override
  String removeSupplementTitle(String name) {
    return 'Togliere $name?';
  }

  @override
  String get removeSupplementBody => 'Se ne vanno anche i giorni in cui l’hai segnato.';

  @override
  String get suppCreatine => 'Creatina';

  @override
  String get suppVitaminD => 'Vitamina D';

  @override
  String get suppOmega3 => 'Omega-3';

  @override
  String get suppMagnesium => 'Magnesio';

  @override
  String get suppMultivitamin => 'Multivitaminico';

  @override
  String get suppCaffeine => 'Caffeina';

  @override
  String get myFoods => 'I miei alimenti';

  @override
  String get newFood => 'Nuovo alimento';

  @override
  String get editFood => 'Modifica alimento';

  @override
  String get foodNameHint => 'Whey, fiocchi d’avena, pane…';

  @override
  String get servingLabel => 'PORZIONE';

  @override
  String get servingHint => '1 misurino · 30 g';

  @override
  String get perServing => 'PER PORZIONE';

  @override
  String get servingsLabel => 'Porzioni';

  @override
  String get foodPhotoHint => 'Su uno sfondo uniforme diventa uno sticker.';

  @override
  String get cutoutWorking => 'Ritaglio…';

  @override
  String get cutoutTry => 'Ritaglia';

  @override
  String get cutoutKeep => 'Foto intera';

  @override
  String deleteFoodTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get deleteFoodBody => 'Esce dai tuoi alimenti. Quello che hai già segnato resta.';

  @override
  String get mealBreakfast => 'Colazione';

  @override
  String get mealLunch => 'Pranzo';

  @override
  String get mealDinner => 'Cena';

  @override
  String get mealSnacks => 'Spuntini';

  @override
  String get nothingLogged => 'Ancora niente segnato.';

  @override
  String addToMeal(String meal) {
    return 'Aggiungi a $meal';
  }

  @override
  String get quickAdd => 'Aggiunta rapida';

  @override
  String get quickAddHint => 'Solo i numeri, senza salvare un alimento.';

  @override
  String get quickAddName => 'Cos’era? (facoltativo)';

  @override
  String get logFood => 'Aggiungi';

  @override
  String loggedToast(String meal) {
    return 'Aggiunto a $meal';
  }

  @override
  String get entryRemoved => 'Rimosso';

  @override
  String get goalsFromProfile => 'Calcola dal mio profilo';

  @override
  String get goalsFromPlan => 'Use the numbers of My plan';

  @override
  String get goalsFromProfileHint =>
      'Calorie dal tuo profilo, 1,8 g di proteine e 35 ml d’acqua per kg di peso.';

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
  String get kcalEaten => 'Mangiato';

  @override
  String get kcalRemaining => 'Restano';

  @override
  String waterTapHint(String amount) {
    return 'Tocca il bicchiere: + $amount';
  }

  @override
  String get shakeEmpty => 'Tocca per scegliere il tuo shake';

  @override
  String shakeTapHint(String name) {
    return 'Tocca: + $name';
  }

  @override
  String get shakePick => 'Il tuo shake';

  @override
  String get shakePickHint => 'Tocca il bicchiere e viene segnato in un colpo.';

  @override
  String get proteinLetter => 'P';

  @override
  String get carbsLetter => 'C';

  @override
  String get fatLetter => 'G';

  @override
  String get addBurnedLabel => 'Somma le calorie bruciate';

  @override
  String get addBurnedHint => 'Le calorie bruciate si stimano dalla durata degli allenamenti e dal tuo peso.';

  @override
  String get amountLabel => 'Quantità';

  @override
  String amountIn(String unit) {
    return 'Quantità ($unit)';
  }

  @override
  String get bodyweightLabel => 'Peso';

  @override
  String copiedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimenti copiati',
      one: '1 alimento copiato',
    );
    return '$_temp0';
  }

  @override
  String get deleteSavedMealBody => 'Quello che hai già segnato resta com’è.';

  @override
  String get fiberLabel => 'Fibre';

  @override
  String get sugarLabel => 'Zuccheri';

  @override
  String get sodiumLabel => 'Sodio';

  @override
  String get foodDatabase => 'Banca alimenti';

  @override
  String get kcalBurned => 'Bruciate';

  @override
  String get mealOptions => 'Opzioni del pasto';

  @override
  String get moreNutrients => 'Fibre, zuccheri e sodio';

  @override
  String ofGoal(String goal, String unit) {
    return 'su $goal $unit';
  }

  @override
  String per100(String unit) {
    return 'per 100 $unit';
  }

  @override
  String get perServingShort => 'per porzione';

  @override
  String get foodCategory => 'CATEGORIA';

  @override
  String portionUnit(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pezzi', one: '1 pezzo');
    return '$_temp0';
  }

  @override
  String portionSlice(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count fette', one: '1 fetta');
    return '$_temp0';
  }

  @override
  String portionScoop(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count misurini',
      one: '1 misurino',
    );
    return '$_temp0';
  }

  @override
  String portionTbsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucchiai',
      one: '1 cucchiaio',
    );
    return '$_temp0';
  }

  @override
  String portionTsp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cucchiaini',
      one: '1 cucchiaino',
    );
    return '$_temp0';
  }

  @override
  String portionCup(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count tazze', one: '1 tazza');
    return '$_temp0';
  }

  @override
  String portionGlass(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bicchieri',
      one: '1 bicchiere',
    );
    return '$_temp0';
  }

  @override
  String get recentFoods => 'Recenti';

  @override
  String recipeItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimenti',
      one: '1 alimento',
    );
    return '$_temp0';
  }

  @override
  String get renameLabel => 'Rinomina';

  @override
  String get repeatFrom => 'Ripeti da';

  @override
  String get repeatNone => 'Ancora niente segnato per questo pasto negli altri giorni.';

  @override
  String get restDayGoals => 'Obiettivi diversi nei giorni di riposo';

  @override
  String get trainingDays => 'Giorni di allenamento';

  @override
  String get restDays => 'Giorni di riposo';

  @override
  String get trainingDay => 'Giorno di allenamento';

  @override
  String get saveAsMeal => 'Salva come pasto';

  @override
  String get savedMealNameHint => 'es. Colazione solita';

  @override
  String get savedMealToast => 'Pasto salvato';

  @override
  String get savedMeals => 'Pasti salvati';

  @override
  String get searchFoodsHint => 'Cerca alimenti';

  @override
  String get searchFoodsEmpty => 'Cerca tra oltre 500 alimenti con foto, o crea i tuoi.';

  @override
  String searchFoodsNone(String query) {
    return 'Niente per «$query». Crealo come alimento tuo.';
  }

  @override
  String get servingWeight => 'GRAMMI';

  @override
  String get weekAverage => 'Questa settimana';

  @override
  String get weekAvgEnergy => 'Media al giorno';

  @override
  String get weekAvgProtein => 'Proteine al giorno';

  @override
  String get weekEnergyOnTarget => 'Calorie in obiettivo';

  @override
  String get weekProteinOnTarget => 'Proteine in obiettivo';

  @override
  String weekProteinAvg(int grams) {
    return '$grams g di proteine al giorno';
  }

  @override
  String weekDaysOnTarget(int met, int days) {
    return '$met giorni su $days in obiettivo';
  }

  @override
  String weekLoggedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni segnati',
      one: '1 giorno segnato',
    );
    return '$_temp0';
  }

  @override
  String get weekNoData => 'Ancora niente segnato';

  @override
  String get weekOnTargetHint =>
      'In obiettivo: calorie entro il 10 % dell’obiettivo e almeno il 90 % delle proteine.';

  @override
  String get weightGoalLabel => 'Peso obiettivo';

  @override
  String weightGoalTitle(String unit) {
    return 'Peso obiettivo ($unit)';
  }

  @override
  String weightGoalLine(String weight) {
    return 'Obiettivo $weight';
  }

  @override
  String get weightGoalNone => 'Tieni premuto per fissarlo';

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
  String get weightGoalReached => 'Obiettivo raggiunto';

  @override
  String weightToLose(String weight) {
    return '$weight da perdere';
  }

  @override
  String weightToGain(String weight) {
    return '$weight da prendere';
  }

  @override
  String get aminoHis => 'istidina';

  @override
  String get aminoIle => 'isoleucina';

  @override
  String get aminoLeu => 'leucina';

  @override
  String get aminoLys => 'lisina';

  @override
  String get aminoSaa => 'metionina';

  @override
  String get aminoAaa => 'fenilalanina';

  @override
  String get aminoThr => 'treonina';

  @override
  String get aminoTrp => 'triptofano';

  @override
  String get aminoVal => 'valina';

  @override
  String get animalProtein => 'Proteine animali';

  @override
  String get proteinQuality => 'Qualità delle proteine';

  @override
  String get qualityComplete => 'Completa';

  @override
  String get qualityAlmost => 'Quasi completa';

  @override
  String get qualityIncomplete => 'Incompleta';

  @override
  String get qualityNoData => 'Ancora nessun dato';

  @override
  String get qualityNoDataHint => 'Segna alimenti della banca per vedere i tuoi amminoacidi.';

  @override
  String get qualityAllCovered => 'Copri tutti e nove gli amminoacidi essenziali.';

  @override
  String qualityLimiting(String amino) {
    return 'Ti manca $amino. Abbinalo ad alimenti che ne sono ricchi.';
  }

  @override
  String qualityCoverage(int pct) {
    return 'Calcolato sul $pct % delle tue proteine: i tuoi alimenti non hanno dati sugli amminoacidi.';
  }

  @override
  String get fatTypes => 'Tipi di grassi';

  @override
  String get fatSaturated => 'Saturi';

  @override
  String get fatMono => 'Mono';

  @override
  String get fatPoly => 'Poli';

  @override
  String satLimitLine(String grams, int limit) {
    return 'Saturi $grams g su max $limit g (10 % delle calorie)';
  }

  @override
  String get sugarSodium => 'Zuccheri e sodio';

  @override
  String get shakeCard => 'Shake proteico';

  @override
  String get mealOther => 'Pasto';

  @override
  String get mealAdd => 'Aggiungi un pasto';

  @override
  String get mealAddHint => 'es. Pre-allenamento';

  @override
  String get mealsOfDay => 'Pasti della giornata';

  @override
  String get mealsHint => 'Creane quanti vuoi. Se ne togli uno, quello che c’era passa a quello sopra.';

  @override
  String get trackersTitle => 'Personalizza';

  @override
  String get trackersHint => 'Lascia solo quello che vuoi seguire.';

  @override
  String get trackersDaily => 'Riepilogo del giorno';

  @override
  String get trackersDetail => 'Nel dettaglio';

  @override
  String get trackersCards => 'Schede';

  @override
  String get prepTitle => 'Meal prep';

  @override
  String get prepNewShort => 'Nuovo lotto';

  @override
  String get prepNew => 'Nuovo lotto';

  @override
  String get prepEdit => 'Modifica lotto';

  @override
  String get prepHint => 'Segna la pentola intera una volta, poi mangiala un po’ alla volta.';

  @override
  String get prepEmpty =>
      'Hai cucinato per più giorni? Segnalo una volta e poi di’ solo quanto hai mangiato di quel che resta.';

  @override
  String get prepNameHint => 'es. Pollo e riso';

  @override
  String get prepDefaultName => 'Lotto';

  @override
  String get prepIngredients => 'Ingredienti';

  @override
  String get prepAddIngredient => 'Aggiungi ingrediente';

  @override
  String get prepCookedWeight => 'PESO COTTO';

  @override
  String prepCookedHint(String grams) {
    return 'Pesa la pentola da cotta per numeri esatti. Vuoto = peso crudo totale ($grams g).';
  }

  @override
  String get prepNeedWeight => 'Indica il peso cotto: alcuni ingredienti non hanno grammi.';

  @override
  String prepLeftOf(String left, String total) {
    return 'Restano $left di $total';
  }

  @override
  String get prepOfWhatsLeft => '% di quel che resta';

  @override
  String get prepAll => 'Tutto';

  @override
  String prepLogAmount(String grams) {
    return 'Segna $grams';
  }

  @override
  String get prepWeighLeft => 'Pesa il resto';

  @override
  String get prepFinished => 'Questo lotto è finito.';

  @override
  String get approxValues => 'Approssimativo';

  @override
  String get editValues => 'Modifica valori';

  @override
  String get editValuesHint =>
      'Cambia solo questa voce. Per correggere l’alimento la prossima volta, modificalo da I miei alimenti.';

  @override
  String get editLibraryHint => 'Si salva come alimento tuo, con la stessa foto';

  @override
  String per100Line(String energy, String unit) {
    return '$energy per 100 $unit';
  }

  @override
  String get rawLabel => 'Crudo';

  @override
  String get cookedLabel => 'Cotto';

  @override
  String get rawHint => 'Peso prima della cottura';

  @override
  String cookedHint(String factor) {
    return 'Peso da cotto (×$factor il peso crudo)';
  }

  @override
  String get servingsUnit => 'porzioni';

  @override
  String logAmount(String energy) {
    return 'Segna · $energy';
  }

  @override
  String get catFruit => 'Frutta';

  @override
  String get catVeg => 'Verdura';

  @override
  String get catMeat => 'Carne';

  @override
  String get catFish => 'Pesce';

  @override
  String get catEgg => 'Uova';

  @override
  String get catDairy => 'Latticini';

  @override
  String get catGrain => 'Cereali';

  @override
  String get catBakery => 'Pane';

  @override
  String get catLegume => 'Legumi';

  @override
  String get catNut => 'Frutta secca';

  @override
  String get catOil => 'Oli';

  @override
  String get catPantry => 'Dispensa';

  @override
  String get catDrink => 'Bevande';

  @override
  String get catSauce => 'Salse';

  @override
  String get catSpice => 'Spezie';

  @override
  String get searchFoodsPrompt => 'Cosa hai mangiato?';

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
  String get shelfEmpty => 'Cerca un alimento o fotografa il tuo: qui compariranno quelli che segni di più.';

  @override
  String get repeatEntry => 'Ripeti';

  @override
  String get notifSuppChannel => 'Integratori';

  @override
  String get notifSuppChannelWhy => 'Promemoria quotidiano per prendere gli integratori';

  @override
  String get energySplit => 'Da dove vengono le calorie';

  @override
  String get typicalServing => 'Porzione tipica';

  @override
  String cookedYieldLine(String factor) {
    return 'Pesa $factor× il peso da crudo';
  }

  @override
  String get readyDishes => 'Piatti';

  @override
  String weightLastLine(String weight) {
    return 'Ultima pesata $weight';
  }

  @override
  String get proteinAnimalShort => 'Animale';

  @override
  String get proteinPlantShort => 'Vegetale';

  @override
  String kcalFromMacros(String value) {
    return 'Questi macro fanno circa $value';
  }

  @override
  String get useValue => 'Usa';

  @override
  String get suppRowHint => 'Tocca per segnare · tieni premuto per i dettagli';

  @override
  String get suppPhoto => 'Foto';

  @override
  String get suppDose => 'Dose';

  @override
  String get suppDoseHint => '5 g, 2 capsule…';

  @override
  String get suppRemind => 'Ricordamelo';

  @override
  String mealPlanDefault(int n) {
    return 'Piano $n';
  }

  @override
  String get mealPlansTitle => 'Piani pasto';

  @override
  String get mealPlanNew => 'Nuovo piano';

  @override
  String fromPlan(String name) {
    return 'Da $name';
  }

  @override
  String get logPlan => 'Registra';

  @override
  String get planFromDay => 'Copia questo giorno';

  @override
  String get planNewHint =>
      'Pianifica i tuoi giorni come le tue routine, poi registra un pasto intero con un tocco.';

  @override
  String get planLogDay => 'Registra i pasti vuoti';

  @override
  String planLogged(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimenti registrati',
      one: '1 alimento registrato',
    );
    return '$_temp0';
  }

  @override
  String get planNoPlan => 'Nessun piano';

  @override
  String get planWeekHint => 'Tocca un giorno per assegnargli un piano.';

  @override
  String get planDuplicate => 'Duplica';

  @override
  String planDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get planDeleteBody => 'Le tue routine restano. Viene rimossa solo questa settimana salvata.';

  @override
  String get sectionBeta => 'Beta';

  @override
  String get nutritionBeta => 'Nutrizione';

  @override
  String get nutritionBetaHint => 'Pasti, acqua e integratori';

  @override
  String get nutritionAboutTitle => 'Informazioni sulla nutrizione';

  @override
  String get nutritionAboutSub => 'Cos’è, e cosa non sarà mai.';

  @override
  String get nutritionAboutWhatTitle => 'Parte del tuo allenamento';

  @override
  String get nutritionAboutWhat =>
      'Un modo semplice per segnare pasti, acqua, proteine e integratori accanto ai tuoi allenamenti. StrideLift è prima di tutto un’app da palestra: la nutrizione c’è per avere tutto in un unico posto, non per sostituire un’app di diete.';

  @override
  String get nutritionAboutScanTitle => 'Niente scanner, mai';

  @override
  String get nutritionAboutScan =>
      'Scansionare un codice a barre e vedere tutto compilato da solo sarebbe comodo. Ma servono Internet e un enorme database di alimenti online, e quello che mangi finisce sui server di qualcun altro. Quei dati dicono quando mangi, cosa mangi e come ti prendi cura del tuo corpo, e possono essere usati per la pubblicità o finire nelle mani di grandi aziende. Per questo non c’è uno scanner, e non ci sarà.';

  @override
  String get nutritionAboutLocalTitle => 'Tutto sul tuo telefono';

  @override
  String get nutritionAboutLocal =>
      'Hundreds of foods come inside the app, many with photos. You can add your own and change their values. What you log stays on your phone and in your own backups.';

  @override
  String get nutritionAboutBetaTitle => 'Ancora in beta';

  @override
  String get nutritionAboutIdeasTitle => 'Ideas and suggestions';

  @override
  String get nutritionAboutBeta =>
      'Se ti manca qualcosa, proponilo su GitHub. Ma niente scanner né un database di alimenti più grande: oltre alla tua privacy, renderebbe l’app molto più pesante. Non ti serve la nutrizione? Disattivala nelle Impostazioni e i tuoi dati restano.';

  @override
  String get nutritionAboutSuggest => 'Proponi un’idea';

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
  String get nutritionAboutOk => 'Ho capito';

  @override
  String get planShare => 'Condividi';

  @override
  String get planImport => 'Importa un piano';

  @override
  String planImported(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n piani importati',
      one: '1 piano importato',
    );
    return '$_temp0';
  }

  @override
  String get planImportNone => 'Questo file non contiene piani pasto.';

  @override
  String get planMoveUp => 'Sposta su';

  @override
  String get planMoveDown => 'Sposta giù';

  @override
  String get cutoutEdit => 'Ritocca il ritaglio';

  @override
  String get cutoutEditHint =>
      'Trascina per cancellare o ripristinare. Tocca un\'area per toglierla o rimetterla intera. Pizzica per ingrandire.';

  @override
  String get cutoutErase => 'Cancella';

  @override
  String get cutoutRestore => 'Ripristina';

  @override
  String get cutoutReset => 'Torna all\'automatico';

  @override
  String get cutoutByHand => 'Ritaglia a mano';

  @override
  String notifSuppTitleFor(String names) {
    return 'È ora di prendere: $names';
  }

  @override
  String get notifSuppTap => 'Segnalo in StrideLift quando l\'hai preso.';

  @override
  String get suppNoneToday => 'Niente da prendere oggi.';

  @override
  String get suppOtherDays => 'Altri giorni';

  @override
  String suppEveryN(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Ogni $n giorni', one: 'Ogni giorno');
    return '$_temp0';
  }

  @override
  String get suppDaily => 'Ogni giorno';

  @override
  String suppFromDate(String date) {
    return 'dal $date';
  }

  @override
  String suppUntilDate(String date) {
    return 'fino al $date';
  }

  @override
  String get suppSomeDays => 'Alcuni giorni';

  @override
  String get suppEveryShort => 'Ogni X giorni';

  @override
  String get suppWhen => 'Quando';

  @override
  String get suppEveryLead => 'Ogni';

  @override
  String suppEveryTail(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'giorni', one: 'giorno');
    return '$_temp0';
  }

  @override
  String get suppStarts => 'Inizio';

  @override
  String get suppEnds => 'Fine';

  @override
  String get suppTomorrow => 'Domani';

  @override
  String get suppPickDate => 'Scegli una data';

  @override
  String get suppNever => 'Mai';

  @override
  String get suppOneWeek => 'Tra 1 settimana';

  @override
  String get suppOneMonth => 'Tra 1 mese';

  @override
  String get planPickHint => 'Scegli il piano per questo giorno o creane uno nuovo.';

  @override
  String planSetForDay(String day) {
    return 'Piano impostato per $day';
  }

  @override
  String get planSaved => 'Piano salvato';

  @override
  String get planDiscardTitle => 'Scartare le modifiche?';

  @override
  String get planDiscardBody => 'Quello che hai cambiato non verrà salvato.';

  @override
  String get planDiscard => 'Scarta';

  @override
  String get planEdit => 'Modifica piano';

  @override
  String get planNameHint => 'Estate, viaggio…';

  @override
  String get planDaysQuestion => 'Quali giorni?';

  @override
  String get planDaysHint => 'In quei giorni compare in Nutrizione, così lo registri con un tocco.';

  @override
  String get planDaysNone => 'Scegli almeno un giorno, o non comparirà da nessuna parte.';

  @override
  String get planNothingToLog => 'Quei pasti sono già registrati';

  @override
  String get planSave => 'Salva piano';

  @override
  String get planToday => 'Piano di oggi';

  @override
  String get planLogRest => 'Registra il resto';

  @override
  String get dishNew => 'Crea il mio piatto';

  @override
  String get dishNewHint => 'Scegli ingredienti e quantità, salvalo e registralo con un tocco.';

  @override
  String get dishEdit => 'Modifica piatto';

  @override
  String get dishNameHint => 'Es. Le lenticchie della mamma';

  @override
  String get dishIngredients => 'Ingredienti';

  @override
  String get dishEmptyHint => 'Aggiungi cosa contiene con la quantità che mangi di solito.';

  @override
  String get dishSave => 'Salva piatto';

  @override
  String get dishNeedsName => 'Dagli un nome';

  @override
  String get dishNeedsItems => 'Aggiungi almeno un ingrediente';

  @override
  String get suppHistory => 'Ultimi 14 giorni';

  @override
  String suppTakenOf(int n, int total) {
    return '$n di $total presi';
  }

  @override
  String get suppNoReminder => 'Nessun promemoria';

  @override
  String get suppMarkTaken => 'Segna come preso';

  @override
  String get suppUnmark => 'Togli il segno';

  @override
  String get suppEdit => 'Modifica';

  @override
  String get mealMoveTo => 'Sposta in';

  @override
  String get mealClear => 'Svuota pasto';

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
  String get mealCleared => 'Pasto svuotato';

  @override
  String movedMealToast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alimenti spostati',
      one: '1 alimento spostato',
    );
    return '$_temp0';
  }

  @override
  String get repeatWholeDay => 'Ripeti tutto il giorno';

  @override
  String createFoodNamed(String name) {
    return 'Crea “$name”';
  }

  @override
  String get entryDay => 'Giorno';

  @override
  String get movedToDay => 'Spostato';

  @override
  String get favFoodsHint => 'Tocca ☆ su un alimento';

  @override
  String get favFoodsEmpty => 'Tocca la stella su un alimento per tenerlo qui, a portata di tocco.';

  @override
  String savedMealsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pasti', one: '1 pasto');
    return '$_temp0';
  }

  @override
  String get savedMealsEmpty => 'Salva un pasto dal suo menu ••• o crea il tuo piatto.';

  @override
  String get sugarLimitLabel => 'Limite di zucchero';

  @override
  String get sodiumLimitLabel => 'Limite di sodio';

  @override
  String get waterOptions => 'Opzioni acqua';

  @override
  String get waterNone => 'Ancora nessuna acqua registrata.';

  @override
  String get waterDailyGoal => 'Acqua al giorno';

  @override
  String get trackersScreen => 'Schermo';

  @override
  String get vesselMotion => 'Acqua in movimento e shaker';

  @override
  String get vesselMotionHint =>
      'Disattivalo se lo schermo sembra lento: i bicchieri si riempiono comunque, smettono solo di muoversi.';

  @override
  String get planFixedWeek => 'Settimana fissa';

  @override
  String get planRotation => 'Rotazione';

  @override
  String get rotationTitle => 'ROTAZIONE';

  @override
  String get rotationHint => 'Tocca alla successiva dopo l’ultimo allenamento, qualunque sia il giorno.';

  @override
  String get rotationEmpty => 'Aggiungi le routine nell’ordine in cui le farai: A, B, C…';

  @override
  String rotationProgress(int done, int total) {
    return '$done di $total fatte in questo giro';
  }

  @override
  String get rotationNext => 'Prossima';

  @override
  String get rotationAdd => 'Aggiungi routine';

  @override
  String get rotationPickHint => 'Vanno nell’ordine in cui le tocchi.';

  @override
  String get rotationSkip => 'Passa alla successiva';

  @override
  String get rotationRestart => 'Nuovo giro';

  @override
  String get rotationMakeNext => 'Rendila la prossima';

  @override
  String get rotationRemove => 'Togli dalla rotazione';

  @override
  String rotationPlace(int n, int total) {
    return '$n di $total della rotazione';
  }

  @override
  String get moveToDay => 'Sposta a un altro giorno';

  @override
  String get moveToDayHint => 'Solo questa volta; il piano settimanale resta uguale.';

  @override
  String get movedToast => 'Allenamento spostato';

  @override
  String get backToPlan => 'Torna al piano settimanale';

  @override
  String get tomorrow => 'Domani';

  @override
  String get untrainedTab => 'Trascurati';

  @override
  String get untrainedRecent => 'Recente';

  @override
  String get untrainedLong => 'Tempo fa';

  @override
  String untrainedWaiting(String list) {
    return 'Fermi da più tempo: $list';
  }

  @override
  String get untrainedAllRecent => 'Tutti i muscoli hanno lavorato questa settimana. Ottimo.';

  @override
  String trainedAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n giorni fa',
      one: 'Allenato ieri',
      zero: 'Allenato oggi',
    );
    return '$_temp0';
  }

  @override
  String get neverTrained => 'Non ancora allenato';

  @override
  String get layoutSetting => 'Vista allenamento';

  @override
  String get layoutCards => 'Schede';

  @override
  String get layoutList => 'Lista';

  @override
  String get layoutHint =>
      'Le schede mostrano un esercizio alla volta. La lista mostra tutto l’allenamento in una schermata, serie per serie.';

  @override
  String get layoutRowHint => 'Un esercizio alla volta o tutto in lista';

  @override
  String get previousCol => 'PRECEDENTE';

  @override
  String get usePrevious => 'Usa i valori dell’ultima volta';

  @override
  String get skipShort => 'Salta';

  @override
  String get moveUp => 'Sposta su';

  @override
  String get moveDown => 'Sposta giù';

  @override
  String get widgetNutritionOff => 'Attiva Nutrizione in Impostazioni › Beta per usare questo widget.';

  @override
  String get widgetNutritionOffHome => 'Turn on Nutrition in Settings › Home to use this widget.';

  @override
  String get widgetPickShake => 'Scegli il tuo shake';

  @override
  String get heatRangeSetting => 'Calendario attività';

  @override
  String get heatRangeWeeks => '12 settimane';

  @override
  String get heatRangeYear => '12 mesi';

  @override
  String get heatRangeHint =>
      '12 mesi mostra tutto l’anno. Scorri di lato per tornare indietro, fino al tuo primo allenamento.';

  @override
  String get pdfPlan => 'Piano in PDF';

  @override
  String get pdfPlanHint =>
      'Un foglio pulito con la tua settimana e ogni routine, pronto da stampare o inviare.';

  @override
  String get pdfExport => 'Esporta in PDF';

  @override
  String get pdfFooter => 'Free and open source';

  @override
  String get shakeTag => 'È uno shake';

  @override
  String get shakeTagHint => 'Compare in Il tuo shake';

  @override
  String get shakeNone => 'Segna i tuoi shake e qui compariranno solo quelli.';

  @override
  String get shakeMarkLabel => 'SEGNA COME SHAKE';

  @override
  String get shakeNew => 'Nuovo shake';

  @override
  String get shakeUntag => 'Non è uno shake';

  @override
  String get pdfKicker => 'PIANO DI ALLENAMENTO';

  @override
  String get pdfStatDays => 'GIORNI / SETT.';

  @override
  String get pdfStatMinutes => 'MIN / ALLENAMENTO';

  @override
  String pdfMinutes(int n) {
    return '≈ $n min';
  }

  @override
  String get workoutNotesTitle => 'Note dell’esercizio';

  @override
  String get workoutNoteEvery => 'Ogni volta';

  @override
  String get workoutNoteNext => 'La prossima volta';

  @override
  String get workoutNoteEveryHint => 'Compare ogni volta che fai l’esercizio. Ideale per sedile o cavo.';

  @override
  String get workoutNoteNextHint => 'Compare solo la prossima volta, poi sparisce.';

  @override
  String workoutNoteFromLast(String date) {
    return 'Dall’ultima volta · $date';
  }

  @override
  String get workoutNoteHint => 'Sedile al foro 2, cavo a 19…';

  @override
  String get notePinWorkout => 'Mostra durante l’allenamento';

  @override
  String get assistedSetting => 'Macchina assistita';

  @override
  String get assistedSettingHint => 'Il peso ti aiuta, quindi meno è meglio: record e suggerimenti scendono.';

  @override
  String get assistedRecordHint => 'Meno assistenza';

  @override
  String get trainAgainLabel => 'Non ti sei ancora allenato? Ricordamelo';

  @override
  String get trainAgainOff => 'No';

  @override
  String trainAgainAfter(int n) {
    return '+$n h';
  }

  @override
  String get trainAgainHint => 'Una sola volta, e solo se quel giorno non hai registrato allenamenti.';

  @override
  String get notifTrainAgainBody => 'Sei ancora in tempo per allenarti oggi.';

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
    return 'più leggero: $n allenamenti di fila senza tutte le ripetizioni';
  }

  @override
  String get historyTitle => 'Cronologia';

  @override
  String historyWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ALLENAMENTI',
      one: '1 ALLENAMENTO',
    );
    return '$_temp0';
  }

  @override
  String get historyEmpty => 'Nessun allenamento questo mese';

  @override
  String get historyEmptyHint => 'Scorri di lato o usa le frecce per vedere altri mesi.';

  @override
  String historyMore(int n) {
    return '+$n altri';
  }

  @override
  String get stopwatch => 'Cronometro';

  @override
  String get proteinSource => 'Fonte di proteine';

  @override
  String get proteinMixedShort => 'Mista';

  @override
  String get kcalActive => 'attive';

  @override
  String get kcalEstimated => 'stimate';

  @override
  String get kcalYours => 'il tuo valore';

  @override
  String kcalTotalRest(String value) {
    return '$value in totale, contando ciò che bruci a riposo';
  }

  @override
  String get inclineLabel => 'Inclinazione';

  @override
  String get kcalUseOwn => 'Usa il mio valore';

  @override
  String get kcalBackToEstimate => 'Torna alla stima';

  @override
  String get kcalNeedsData => 'Aggiungi distanza e tempo per stimare le calorie';

  @override
  String get kcalHowEstimated => 'Stimate da distanza, tempo, inclinazione e il tuo peso (formula ACSM).';

  @override
  String get kcalOwnTitle => 'Calorie attive';

  @override
  String get planMine => 'Il mio piano';

  @override
  String get planNew => 'Nuovo piano';

  @override
  String get planSaveWeek => 'Salva questa settimana';

  @override
  String get planSaveWeekHint => 'Tieni la settimana attuale come piano a cui tornare';

  @override
  String get planEmptyWeek => 'Inizia una settimana vuota';

  @override
  String get planEmptyWeekHint => 'La settimana attuale resta salvata come piano';

  @override
  String get planName => 'Nome del piano';

  @override
  String get planRename => 'Rinomina';

  @override
  String get planDelete => 'Elimina piano';

  @override
  String get plansHint => 'Le modifiche alla settimana si salvano nel piano scelto';

  @override
  String get progression => 'Progressione';

  @override
  String get progManual => 'Manuale';

  @override
  String get progManualHint => 'Nessun suggerimento: scegli tu ogni peso.';

  @override
  String get progLinear => 'Lineare';

  @override
  String get progLinearHint => 'Completa tutte le ripetizioni e il peso sale.';

  @override
  String get progDouble => 'Doppia progressione';

  @override
  String get progDoubleHint => 'Più ripetizioni fino al massimo del range, poi più peso.';

  @override
  String get progVolume => 'Ripetizioni, serie e peso';

  @override
  String get progVolumeHint => 'Ripetizioni fino al massimo, poi una serie in più, poi più peso.';

  @override
  String get progAmrap => 'Ultima serie a cedimento';

  @override
  String get progAmrapHint =>
      'Ultima serie: tutte le ripetizioni che puoi. Se raddoppi l\'obiettivo, sale il doppio.';

  @override
  String get progStep => 'Aumento di peso';

  @override
  String get progRange => 'Range di ripetizioni';

  @override
  String get progSets => 'Serie';

  @override
  String get progDeload => 'Più leggero dopo';

  @override
  String progFails(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n mancate', one: '1 mancata');
    return '$_temp0';
  }

  @override
  String get progDeloadPct => 'Riduci del';

  @override
  String get progApply => 'Compila il prossimo allenamento';

  @override
  String get progApplyHint => 'Spento, appare solo come suggerimento.';

  @override
  String get nextMoreReps => 'stesso peso, una ripetizione in più';

  @override
  String get nextAddSet => 'una serie in più';

  @override
  String get nextAmrap => 'ultima serie: tutte quelle che puoi';

  @override
  String leftAfterKcal(String kcal) {
    return 'Ti resteranno $kcal';
  }

  @override
  String leftAfterBoth(String kcal, String grams) {
    return 'Ti resteranno $kcal e $grams g di proteine';
  }

  @override
  String leftAfterOver(String kcal) {
    return '$kcal oltre il tuo obiettivo';
  }

  @override
  String perDayUnit(String unit) {
    return '$unit al giorno';
  }

  @override
  String get byZone => 'Per zona';

  @override
  String get importAlreadyHave => 'Hai già queste routine. Puoi aggiungerle di nuovo come copia.';

  @override
  String get importAsCopy => 'Aggiungi come copia';

  @override
  String get routineExerciseNote => 'Nota della routine';

  @override
  String get importRoutineNotes => 'Aggiungi le note della routine mancanti';

  @override
  String get routineNotesAdded => 'Note della routine aggiunte';

  @override
  String get importOwned => 'Già tua';

  @override
  String get setDuplicated => 'Serie duplicata';

  @override
  String get setTypeCluster => 'Cluster';

  @override
  String get setTypeClusterInfo =>
      'Una serie divisa in piccoli blocchi con 15–30 secondi tra l’uno e l’altro. Segna le ripetizioni totali.';

  @override
  String timesBodyweight(String value) {
    return '$value× il tuo peso corporeo';
  }

  @override
  String get archiveRoutine => 'Archivia routine';

  @override
  String get routineArchived => 'Routine archiviata';

  @override
  String get archivedRoutines => 'Archiviate';

  @override
  String get autoBackup => 'Backup automatico';

  @override
  String get autoBackupHint =>
      'Salva uno ZIP con tutti i tuoi dati nella cartella che scegli. Sincronizza quella cartella con Nextcloud, Syncthing o un\'altra app per avere una copia fuori dal telefono.';

  @override
  String get autoBackupFolder => 'Scegli cartella';

  @override
  String get autoBackupNoFolder => 'Nessuna cartella';

  @override
  String get autoBackupOff => 'Disattivato';

  @override
  String get autoBackupWorkout => 'Dopo ogni allenamento';

  @override
  String get autoBackupDaily => 'Una volta al giorno';

  @override
  String get autoBackupWeekly => 'Una volta a settimana';

  @override
  String get autoBackupOnLeave => 'Quando esci dall\'app';

  @override
  String get autoBackupKeep => 'Copie da tenere';

  @override
  String get autoBackupNow => 'Fai backup ora';

  @override
  String autoBackupLast(String when) {
    return 'Ultimo backup $when';
  }

  @override
  String get autoBackupNever => 'Ancora nessun backup';

  @override
  String get autoBackupLost => 'Non è stato possibile salvare l\'ultimo backup. Scegli di nuovo la cartella.';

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
  String get autoBackupSaved => 'Backup salvato';

  @override
  String get prepPortions => 'Porzioni';

  @override
  String get rotationAddRest => 'Aggiungi un giorno di riposo';

  @override
  String get rotationRestHint => 'Passa da sola il giorno dopo';

  @override
  String get rotationRestToday => 'Oggi';

  @override
  String get rotationSkipRest => 'Salta questo riposo';

  @override
  String rotationRestUpNext(String name) {
    return 'Poi: $name';
  }

  @override
  String get trainAnyway => 'Allenati lo stesso';

  @override
  String get healthTitle => 'Salute';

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
  String get healthSetting => 'Dati sulla salute';

  @override
  String get healthSettingHint => 'Dati di Health Connect in Progressi';

  @override
  String get healthPickTitle => 'Dati sulla salute';

  @override
  String get healthPickHint =>
      'Pick what to bring from Health Connect. Android asks once for each one. It\'s only read. It stays on your phone and in your own backups.';

  @override
  String get healthGroupHeart => 'Cuore';

  @override
  String get healthGroupVitals => 'Parametri vitali';

  @override
  String get healthGroupActivity => 'Attività';

  @override
  String get healthRestingHr => 'Frequenza cardiaca a riposo';

  @override
  String get healthHeartRate => 'Frequenza cardiaca media';

  @override
  String get healthHrv => 'Variabilità cardiaca';

  @override
  String get healthSpo2 => 'Ossigeno nel sangue';

  @override
  String get healthRespiration => 'Frequenza respiratoria';

  @override
  String get healthBloodPressure => 'Pressione sanguigna';

  @override
  String get healthTemperature => 'Temperatura corporea';

  @override
  String get healthSleep => 'Sonno';

  @override
  String get healthDistance => 'Distanza';

  @override
  String get healthFloors => 'Piani saliti';

  @override
  String get healthElevation => 'Dislivello positivo';

  @override
  String get healthActiveKcal => 'Calorie attive';

  @override
  String get healthNoData => 'Ancora nessun dato';

  @override
  String get healthReadFailed => 'Impossibile leggere';

  @override
  String get healthAllow => 'Tocca per consentire';

  @override
  String get healthLast7 => 'Ultimi 7 giorni';

  @override
  String get healthAvg30 => 'Media 30 giorni';

  @override
  String get healthLow => 'Minimo';

  @override
  String get healthHigh => 'Massimo';

  @override
  String get healthFrom => 'Da Health Connect · ultimi 30 giorni';

  @override
  String get healthBpm => 'bpm';

  @override
  String get healthBreaths => 'resp/min';

  @override
  String get weekTab => 'Settimana';

  @override
  String get muscleSetsList => 'Serie per muscolo';

  @override
  String get fatTrans => 'Trans';

  @override
  String get fatTypesHint => 'Facoltativo. Lascia vuoto ciò che l\'etichetta non indica.';

  @override
  String get sessionPhotos => 'Foto dell\'allenamento';

  @override
  String get sessionPhotosAdd => 'Aggiungi foto';

  @override
  String get sessionPhotosHint => 'Restano anche in Le tue foto.';

  @override
  String get ladderTitle => 'Progressione';

  @override
  String get ladderHint =>
      'Ordina i passi dal più facile al più difficile. Quando fai 3 serie da 8 per due sessioni di fila (5 nei lenti), StrideLift ti propone il successivo.';

  @override
  String get ladderBuiltIn =>
      'Parte dalla progressione dell\'app. Aggiungi, togli o riordina i passi e diventa quella di questa routine.';

  @override
  String get ladderNone => 'Ancora nessuna. Tocca per crearne una.';

  @override
  String ladderStep(int n, int total) {
    return 'Passo $n di $total';
  }

  @override
  String get ladderAdd => 'Aggiungi passo';

  @override
  String get ladderInRoutine => 'Nella routine';

  @override
  String get ladderClear => 'Usa quella dell\'app';

  @override
  String get ladderPick => 'Scegli un passo';

  @override
  String get periodWeek => 'questa settimana';

  @override
  String get periodMonth => 'questo mese';

  @override
  String get periodYear => 'quest\'anno';

  @override
  String get periodAll => 'da sempre';

  @override
  String get settingsSearch => 'Cerca nelle impostazioni';

  @override
  String get settingsNoResults => 'Nessuna impostazione con quel nome';

  @override
  String get settingsGroupApp => 'La tua app';

  @override
  String get settingsGroupHome => 'Home ed extra';

  @override
  String get settingsGroupData => 'Dati e aiuto';

  @override
  String get healthAllowAll => 'Attiva tutto';

  @override
  String get healthSeeAll => 'Vedi tutto';

  @override
  String get healthPinTitle => 'Sulla scheda';

  @override
  String get healthPinHint => 'Scegline fino a 3 per la scheda Progressi.';

  @override
  String get blurSetting => 'Effetti sfocatura';

  @override
  String get blurSettingHint => 'Spegnilo se il telefono è lento';

  @override
  String get lowEndTitle => 'Il tuo telefono ha poca memoria';

  @override
  String get lowEndBody =>
      'Senza sfocatura tutto scorre meglio. Puoi riattivarla in Impostazioni → Generali.';

  @override
  String get lowEndOff => 'Disattiva sfocatura';

  @override
  String get lowEndKeep => 'Tienila';

  @override
  String get momentsThisMonth => 'Questo mese';

  @override
  String get momentsDays => 'Giorni con foto';

  @override
  String get awardsPick => 'Scegli per il profilo';

  @override
  String get awardsPickHint => 'Tocca quelle che vuoi nel profilo';

  @override
  String get gymPassPicture => 'Salva una foto del codice';

  @override
  String get gymPassPictureHint =>
      'Per i codici che l\'app non legge: mostra la tua foto alla massima luminosità';

  @override
  String get gymPassPictureFormat => 'Foto';

  @override
  String get gymPassUsePicture => 'Salva la foto';

  @override
  String get gymPassChangePicture => 'Cambia foto';

  @override
  String get cropTitle => 'Ritaglia il codice';

  @override
  String get cropHint => 'Sposta gli angoli finché resta solo il codice';

  @override
  String get rotatePhoto => 'Ruota';

  @override
  String get cardioNoSets => 'Il cardio non conta nelle serie settimanali per muscolo';

  @override
  String get countsAsWater => 'Conta come acqua';

  @override
  String get countsAsWaterHint => 'Per gli shake fatti con acqua: registrarlo aggiunge anche alla tua acqua';

  @override
  String get waterPerServing => 'Acqua per porzione';

  @override
  String get estOneRm => '1RM stimato';

  @override
  String get newInWorkout => 'Nuovo in questo allenamento';

  @override
  String newInWorkoutHint(String routine) {
    return 'Aggiungilo a $routine con le serie appena fatte. Il resto della scheda non cambia.';
  }

  @override
  String get addedToRoutine => 'Aggiunto';

  @override
  String get addShort => 'Aggiungi';

  @override
  String get allTimeLifted => 'SOLLEVATO';

  @override
  String get pctBodyweight => '% del peso';

  @override
  String get ofBodyweight => 'del tuo peso';

  @override
  String get recoveryStateMid => 'In recupero';

  @override
  String get recoveryStateReady => 'Pronto';

  @override
  String recoveringIn(String time) {
    return 'In recupero tra $time';
  }

  @override
  String readyIn(String time) {
    return 'Pronto tra $time';
  }

  @override
  String get recoveryReadyNow => 'Pronto per allenarlo di nuovo';

  @override
  String get restAfterThisSet => 'Recupero dopo questa serie';

  @override
  String restUsual(String time) {
    return 'Solito: $time';
  }

  @override
  String get restJustToday => 'Solo per questa serie, oggi';

  @override
  String get restUseUsual => 'Torna al recupero solito';

  @override
  String get restChange => 'Cambia';

  @override
  String get noRestTimer => 'Senza timer';

  @override
  String get sessionMuscles => 'Muscoli di questo allenamento';

  @override
  String get sessionMusclesHint =>
      'Tenue è ancora da fare, acceso è fatto. Serie per muscolo, i secondari contano metà.';

  @override
  String get miniBodySetting => 'Piccola mappa muscolare sulle schede';

  @override
  String get miniBodySettingHint => 'Muscoli di ogni routine';

  @override
  String get balanceTitle => 'Equilibrio di forza';

  @override
  String get balanceWhy => 'Come funziona';

  @override
  String get balanceGood => 'I tuoi esercizi base sono in equilibrio';

  @override
  String balanceBehind(String lift, String gap) {
    return '$lift è indietro: mancano circa $gap';
  }

  @override
  String get balanceHint =>
      'Confronta i tuoi 1RM stimati degli ultimi 4 mesi con proporzioni classiche: squat 100%, stacco 120%, panca 75%, rematore 52%, lento avanti 45%. Un esercizio molto sotto gli altri di solito è un punto debole.';

  @override
  String get balanceEven => 'In equilibrio';

  @override
  String get balanceBehindShort => 'Indietro';

  @override
  String get balanceAheadShort => 'Avanti';

  @override
  String get holdProgress => 'Progressione a tempo';

  @override
  String get holdProgressHint => 'Aggiunge secondi quando tieni tutte le serie';

  @override
  String holdProgressOn(int s) {
    return '+$s s ogni volta che tieni tutte le serie';
  }

  @override
  String get paceTitle => 'Ritmo settimanale';

  @override
  String get paceOn => 'Ritmo giusto';

  @override
  String get paceTooFast => 'Più veloce del tuo intervallo';

  @override
  String get paceTooSlow => 'Più lento del tuo intervallo';

  @override
  String get paceWrongWay => 'Nella direzione opposta';

  @override
  String get paceDrifting => 'Ti muovi più di quanto consenta mantenere';

  @override
  String get paceSetAim => 'Tocca per scegliere l’obiettivo';

  @override
  String get paceBasis =>
      'Tendenza delle tue pesate delle ultime 3 settimane, così una cena salata non ti inganna.';

  @override
  String get paceAimTitle => 'Qual è il tuo obiettivo?';

  @override
  String get paceAimHint => 'La scheda ti dice se il ritmo va bene';

  @override
  String get paceLose => 'Perdere';

  @override
  String get paceHold => 'Mantenere';

  @override
  String get paceGain => 'Aumentare';

  @override
  String get paceAuto => 'Automatico';

  @override
  String get paceLoseRange => 'Dallo 0,5 all’1% del peso a settimana';

  @override
  String get paceHoldRange => 'Entro lo 0,25% a settimana';

  @override
  String get paceGainRange => 'Dallo 0,25 allo 0,5% del peso a settimana';

  @override
  String get paceAutoHint => 'Dal tuo peso obiettivo';

  @override
  String get weekShort => 'sett.';

  @override
  String get weightStack => 'Pacco pesi';

  @override
  String get weightStackHint =>
      'I pesi reali di questa macchina. + e −, progressione e scarichi cadono solo su questi.';

  @override
  String get weightStackOff => 'Spento: passi di peso normali';

  @override
  String get stackFrom => 'Da';

  @override
  String get stackTo => 'A';

  @override
  String get stackEvery => 'Ogni';

  @override
  String get stackFill => 'Riempi il pacco';

  @override
  String get stackTapToFix => 'Tocca un peso per correggerne uno strano o toglierlo.';

  @override
  String get stackAddWeight => 'Aggiungi un peso';

  @override
  String get stackEditWeight => 'Peso al perno';

  @override
  String get stackClear => 'Togli il pacco';

  @override
  String stackCount(int n) {
    return '$n pesi';
  }

  @override
  String get healthLinksTitle => 'Con i tuoi allenamenti';

  @override
  String get healthLinkHeart => 'Battito dal tuo orologio';

  @override
  String get healthLinkHeartHint => 'Battito medio e massimo di ogni allenamento, da qualsiasi orologio';

  @override
  String get healthLinkWorkouts => 'Workouts from your watch';

  @override
  String get healthLinkWorkoutsHint =>
      'Runs, rides, swims and sports from the last 30 days. Never doubles one you logged here.';

  @override
  String get healthLinkWeight => 'Pesate da altre app';

  @override
  String get healthLinkWeightHint =>
      'Le pesate della bilancia degli ultimi 30 giorni. Non sovrascrive mai una che hai scritto tu.';

  @override
  String get healthLinkDenied => 'Health Connect non ha dato il permesso';

  @override
  String get healthOpenSettings => 'Apri';

  @override
  String hrMaxShort(int bpm) {
    return 'max $bpm';
  }

  @override
  String get setNote => 'Nota per questa serie';

  @override
  String get setNoteHint => 'Presa, un fastidio, un consiglio che ha funzionato…';

  @override
  String setNoteLast(String note) {
    return 'L’ultima volta: $note';
  }

  @override
  String get lastTimeNotes => 'L’ultima volta';

  @override
  String setNoteLine(int n, String note) {
    return 'Serie $n · $note';
  }

  @override
  String get newMeasure => 'Nuova misura';

  @override
  String get newMeasureHint => 'Quello che vuoi seguire: polso, battito a riposo, acqua corporea…';

  @override
  String get measureKindLength => 'Lunghezza';

  @override
  String get measureKindLengthHint => 'In cm o pollici, come le altre';

  @override
  String get measureKindOther => 'Altro';

  @override
  String get measureKindOtherHint => 'Con la tua unità';

  @override
  String get measureUnit => 'Unità';

  @override
  String get measureUnitHint => 'mm, bpm, kg…';

  @override
  String get measureNameHint => 'Polso, battito a riposo…';

  @override
  String get measureRename => 'Rinomina';

  @override
  String measureDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get measureDeleteBody => 'Se ne vanno anche tutti i valori che hai segnato.';

  @override
  String get measureDelete => 'Elimina questa misura';

  @override
  String get measureEvery => 'Ricordami di misurare';

  @override
  String measureNextIn(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Tra $n giorni',
      one: 'Domani',
      zero: 'Oggi',
    );
    return '$_temp0';
  }

  @override
  String get measureDueNow => 'È ora di misurare';

  @override
  String get notifMeasureChannel => 'Misure corporee';

  @override
  String get notifMeasureChannelWhy => 'Un avviso quando è ora di rimisurarti.';

  @override
  String get notifMeasureTitle => 'È ora di misurarti';

  @override
  String notifMeasureBody(int n) {
    return '$n giorni dall’ultima volta. Stesso punto, stessa ora del giorno.';
  }

  @override
  String get healthLinkWrite => 'Salva i tuoi allenamenti';

  @override
  String get healthLinkWriteHint =>
      'Ogni allenamento finito va a Health Connect con orario e tipo, così lo contano anche le altre app. Invia anche gli ultimi 30 giorni.';

  @override
  String get healthWorkoutTitle => 'Allenamento';

  @override
  String get circuits => 'Circuiti a tempo';

  @override
  String get circuitsHint => 'Lavoro e pausa a cronometro, giro dopo giro';

  @override
  String get newCircuit => 'Nuovo circuito';

  @override
  String get editCircuit => 'Modifica circuito';

  @override
  String get circuitDefaultName => 'Circuito';

  @override
  String get circuitNameHint => 'Nome, tipo Finale core';

  @override
  String get circuitRounds => 'Giri';

  @override
  String get circuitRoundRest => 'Pausa tra i giri';

  @override
  String get circuitWork => 'Lavoro';

  @override
  String get circuitRest => 'Pausa';

  @override
  String get circuitAdd => 'Aggiungi esercizio';

  @override
  String get circuitEmpty =>
      'Aggiungi gli esercizi nell’ordine in cui li farai. Uno può esserci due volte, come il plank laterale per lato.';

  @override
  String circuitSummary(int steps, int rounds, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      steps,
      locale: localeName,
      other: '$steps esercizi',
      one: '1 esercizio',
    );
    String _temp1 = intl.Intl.pluralLogic(rounds, locale: localeName, other: '$rounds giri', one: '1 giro');
    return '$_temp0 · $_temp1 · $time';
  }

  @override
  String get circuitStart => 'Inizia';

  @override
  String get circuitGetReady => 'Preparati';

  @override
  String circuitRoundOf(int n, int total) {
    return 'Giro $n di $total';
  }

  @override
  String circuitNext(String name) {
    return 'Poi: $name';
  }

  @override
  String get circuitFinishLine => 'L’ultimo e hai finito';

  @override
  String get circuitDone => 'Circuito fatto';

  @override
  String circuitDoneBody(String time) {
    return '$time · salvato nella tua cronologia';
  }

  @override
  String get circuitStopTitle => 'Fermare il circuito?';

  @override
  String get circuitStopBody => 'Quello che hai fatto finora viene salvato nella cronologia.';

  @override
  String get circuitStop => 'Ferma';

  @override
  String get circuitKeepGoing => 'Continua';

  @override
  String circuitDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get circuitDeleteBody => 'Gli allenamenti già fatti con questo restano nella cronologia.';

  @override
  String get circuitPickExercise => 'Scegli un esercizio';

  @override
  String get circuitNoSteps => 'Aggiungi almeno un esercizio';

  @override
  String get circuitPrevious => 'Precedente';

  @override
  String get circuitUpNext => 'Ora tocca a';

  @override
  String get foodGroupNew => 'Nuova categoria';

  @override
  String get foodGroupHint => 'Piatti pronti, surgelati…';

  @override
  String foodGroupCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimenti',
      one: '1 alimento',
      zero: 'Ancora nessun alimento',
    );
    return '$_temp0';
  }

  @override
  String foodGroupDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get foodGroupDeleteBody => 'I tuoi alimenti restano, solo senza questa categoria.';

  @override
  String onbHello(String name) {
    return 'Ciao, $name';
  }

  @override
  String get onbPlaceHero => 'esercizi che puoi fare';

  @override
  String get settingsRests => 'Recuperi';

  @override
  String get settingsDuring => 'Durante l’allenamento';

  @override
  String get settingsLook => 'Aspetto';

  @override
  String get importCardTitle => 'Porta qui i tuoi allenamenti';

  @override
  String get importCardBody => 'Da Hevy, Strong, FitNotes e altre';

  @override
  String get checkInTitle => 'Come stavi?';

  @override
  String get checkInSleep => 'Sonno';

  @override
  String get checkInEnergy => 'Energia';

  @override
  String get checkInSkip => 'Facoltativo';

  @override
  String get checkInLevel1 => 'Pessimo';

  @override
  String get checkInLevel2 => 'Scarso';

  @override
  String get checkInLevel3 => 'Ok';

  @override
  String get checkInLevel4 => 'Bene';

  @override
  String get checkInLevel5 => 'Ottimo';

  @override
  String get checkInSetting => 'Sonno ed energia';

  @override
  String get checkInSettingHint => 'Chiedi alla fine di ogni allenamento';

  @override
  String get readinessTitle => 'Sonno ed energia';

  @override
  String get readinessWaiting => 'Continua a valutare gli allenamenti';

  @override
  String get readinessWaitingHint =>
      'Dopo qualche giorno buono e cattivo vedrai come cambiano i tuoi carichi.';

  @override
  String readinessSleepLess(int n) {
    return 'Nei giorni con poco sonno sollevi il $n% in meno';
  }

  @override
  String readinessSleepMore(int n) {
    return 'Curioso: nei giorni con poco sonno sollevi il $n% in più';
  }

  @override
  String get readinessSleepNone => 'Il sonno cambia poco i tuoi carichi';

  @override
  String readinessEnergyLess(int n) {
    return 'Nei giorni con poca energia sollevi il $n% in meno';
  }

  @override
  String readinessEnergyMore(int n) {
    return 'Nei giorni con poca energia sollevi comunque il $n% in più';
  }

  @override
  String get readinessEnergyNone => 'La tua energia cambia poco i tuoi carichi';

  @override
  String get readinessHint => 'Confronta ogni 1RM stimato con il tuo migliore dei 90 giorni precedenti.';

  @override
  String get readinessLast30 => 'Media degli ultimi 30 giorni';

  @override
  String get kindSport => 'Sport';

  @override
  String get clearWorkouts => 'Elimina solo gli allenamenti';

  @override
  String get clearWorkoutsNone => 'Non ci sono allenamenti da eliminare';

  @override
  String clearWorkoutsTitle(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Eliminare $n allenamenti?',
      one: 'Eliminare 1 allenamento?',
    );
    return '$_temp0';
  }

  @override
  String get clearWorkoutsBody =>
      'Se ne vanno storico, record e medaglie. Restano routine, esercizi, foto, misure, nutrizione e impostazioni. Esporta prima un backup se vuoi poterli recuperare.';

  @override
  String get clearWorkoutsConfirm => 'Elimina allenamenti';

  @override
  String get clearWorkoutsDone => 'Allenamenti eliminati';

  @override
  String get reportTitle => 'Report';

  @override
  String get reportHint => 'Scegli le date e condividilo in PDF o CSV';

  @override
  String get reportCustom => 'Altro';

  @override
  String get reportPickRange => 'Scegli le date';

  @override
  String get reportEmpty => 'Niente registrato tra queste date.';

  @override
  String get reportKicker => 'REPORT DI ALLENAMENTO';

  @override
  String reportDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giorni', one: '1 giorno');
    return '$_temp0';
  }

  @override
  String get reportWorkouts => 'ALLENAMENTI';

  @override
  String get reportPerWeek => 'A SETTIMANA';

  @override
  String get reportHours => 'ORE';

  @override
  String get reportVsPrev => 'Le percentuali confrontano con lo stesso numero di giorni subito prima.';

  @override
  String get reportRecords => 'Nuovi record';

  @override
  String get reportLifts => 'Esercizi';

  @override
  String get reportSessionsCol => 'GIORNI';

  @override
  String get reportBestCol => 'MIGLIOR 1RM';

  @override
  String get reportChangeCol => 'VARIAZIONE';

  @override
  String get reportBestHint =>
      'Il miglior 1RM è stimato dalle tue serie. La variazione confronta il primo e l’ultimo giorno dell’esercizio in questo report.';

  @override
  String get reportMuscles => 'Serie per muscolo';

  @override
  String get reportBody => 'Corpo e recupero';

  @override
  String reportFood(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nutrizione · media di $n giorni',
      one: 'Nutrizione · media di 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String reportRecordsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n nuovi record',
      one: '1 nuovo record',
    );
    return '$_temp0';
  }

  @override
  String reportLiftsLine(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n esercizi', one: '1 esercizio');
    return '$_temp0';
  }

  @override
  String reportFoodLine(String kcal, int protein, int days) {
    return '$kcal e $protein g di proteine al giorno · $days giorni registrati';
  }

  @override
  String get reportSharePdf => 'Condividi PDF';

  @override
  String get reportShareCsv => 'Esporta CSV';

  @override
  String get reportChooseCsv => 'Scegli quali file CSV condividere.';

  @override
  String get reportWeighIns => 'Pesate';

  @override
  String get reportSessionDetails => 'Dettagli delle sessioni';

  @override
  String get reportShareCsvBoth => 'Esporta CSV (allenamenti e nutrizione)';

  @override
  String fastMinutes(int n) {
    return '$n min';
  }

  @override
  String fastHours(int n) {
    return '$n h';
  }

  @override
  String fastHoursMinutes(int h, int m) {
    return '$h h $m min';
  }

  @override
  String get fastTracker => 'Digiuno intermittente';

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
    return 'Digiuno $fast:$eat';
  }

  @override
  String get fastOptions => 'Opzioni digiuno';

  @override
  String get fastWindowOpen => 'Finestra dei pasti aperta';

  @override
  String get fastLeft => 'Rimanente';

  @override
  String get fastDoneLabel => 'Obiettivo raggiunto';

  @override
  String get fastIdle => 'Avvialo dopo l\'ultimo pasto';

  @override
  String fastLast(String time) {
    return 'Ultimo digiuno: $time';
  }

  @override
  String fastStreak(int n) {
    return '$n di fila';
  }

  @override
  String fastReached(String time) {
    return '$time oltre il tuo obiettivo';
  }

  @override
  String fastEndsAt(String time) {
    return 'Finisce alle $time';
  }

  @override
  String fastSince(String time) {
    return 'Dalle $time';
  }

  @override
  String get fastStartedAt => 'Quando hai iniziato il digiuno?';

  @override
  String get fastStart => 'Inizia digiuno';

  @override
  String fastFromMeal(String time) {
    return 'Dalle $time';
  }

  @override
  String get fastEnd => 'Termina digiuno';

  @override
  String get fastCancel => 'Annulla questo digiuno';

  @override
  String get fastPlan => 'Piano di digiuno';

  @override
  String get fastPlanHint => 'Ore di digiuno : ore per mangiare';

  @override
  String get fastThisWeek => 'Ultimi 7 giorni';

  @override
  String get fastCount => 'Digiuni';

  @override
  String get fastReachedCount => 'Raggiunti';

  @override
  String get fastAverage => 'Media';

  @override
  String get fastHistory => 'Digiuni recenti';

  @override
  String get notifFastLiveChannel => 'Digiuno in corso';

  @override
  String get notifFastLiveChannelWhy => 'Un conto alla rovescia discreto mentre digiuni.';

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
  String get notifFastChannel => 'Digiuno';

  @override
  String get notifFastChannelWhy => 'Ti avvisa quando il digiuno è finito.';

  @override
  String get notifFastLiveTitle => 'Digiuno';

  @override
  String notifFastLiveBody(String time) {
    return 'La finestra dei pasti si apre alle $time';
  }

  @override
  String get notifFastDoneTitle => 'Digiuno completato';

  @override
  String notifFastDoneBody(int n) {
    return '$n ore. La finestra dei pasti è aperta.';
  }

  @override
  String get newExerciseHint => 'Serve solo il nome. Il resto aiuta, ma puoi aggiungerlo dopo.';

  @override
  String get supportThanksTitle => 'Grazie di essere qui 🤍';

  @override
  String get supportThanksBody =>
      'StrideLift è gratis e lo sarà sempre, senza pubblicità e niente di nascosto.\n\nSe ti aiuta ad allenarti, offrirmi un caffè mi rallegra la giornata ☕\nE se non puoi, nessun problema: anche una stella su GitHub ⭐';

  @override
  String get perfSetting => 'Prestazioni';

  @override
  String get perfSheetHint => 'Quanto del tuo telefono usa StrideLift. Puoi cambiare ogni parte qui sotto.';

  @override
  String get perfLite => 'Risparmio';

  @override
  String get perfLiteHint => 'Senza sfocatura e con movimenti più calmi. Per i telefoni che faticano.';

  @override
  String get perfBalanced => 'Bilanciato';

  @override
  String get perfBalancedHint => 'Sfocatura e animazioni senza scaricare la batteria.';

  @override
  String get perfMax => 'Massimo';

  @override
  String perfMaxHint(int hz) {
    return 'Sfocatura più fine e schermo a $hz Hz. Per telefoni di fascia alta.';
  }

  @override
  String get perfMaxHintNoHz => 'Sfocatura più fine ovunque. Per telefoni di fascia alta.';

  @override
  String get perfCustom => 'Personalizzato';

  @override
  String get perfTweak => 'Regolazione fine';

  @override
  String get perfFine => 'Sfocatura fine';

  @override
  String get perfFineHint => 'Bordi più morbidi e uno sfondo più nitido dietro i pannelli';

  @override
  String perfHz(int hz) {
    return 'Schermo a $hz Hz';
  }

  @override
  String get perfHzHint => 'Tutto scorre più fluido, con un po\' più di batteria';

  @override
  String get lowEndLiteBody =>
      'La modalità Risparmio (senza sfocatura, movimenti più calmi) andrà più fluida. Puoi cambiarla in Impostazioni → Generale → Prestazioni.';

  @override
  String get lowEndLiteOn => 'Attiva Risparmio';

  @override
  String get dayOffHint => 'La tua serie e il promemoria lasciano stare questo giorno';

  @override
  String get dayOffTrained => 'Mi sono allenato, solo non l\'ho registrato';

  @override
  String get dayOffSick => 'Malattia';

  @override
  String get dayOffTravel => 'Viaggio';

  @override
  String get dayOffInjury => 'Infortunio';

  @override
  String get dayOffRest => 'Riposo';

  @override
  String get altsTitle => 'Alternative';

  @override
  String get altsHint => 'Se la macchina è occupata';

  @override
  String altsPickHint(int count) {
    return 'Scegline fino a $count. Se la macchina è occupata, cambi con un tocco.';
  }

  @override
  String get placeDumbbells => 'Manubri';

  @override
  String get dumbbellsHint =>
      'Il peso di un manubrio. La progressione e i tasti + e − cadranno solo su questi valori qui.';

  @override
  String get dumbbellOther => 'Altro peso';

  @override
  String get tuneTitle => 'Volume di oggi';

  @override
  String get tuneHint => 'Dimmi come si è sentito ogni muscolo e regolo le serie per la prossima volta.';

  @override
  String get tuneLess => 'Troppo poco';

  @override
  String get tuneRight => 'Giusto';

  @override
  String get tuneMore => 'Troppo';

  @override
  String tuneNext(String sets, String name) {
    return 'La prossima volta: $sets di $name';
  }

  @override
  String get tuneSame => 'Uguale la prossima volta';

  @override
  String get tuneSetting => 'Regola le serie per muscolo';

  @override
  String get tuneSettingHint => 'Dopo una routine, valuta ogni muscolo e le serie si regolano';

  @override
  String insightLoad(int pct) {
    return '$pct % di serie in più rispetto alla tua settimana abituale. Occhio al recupero.';
  }

  @override
  String insightMuscle(String muscle, int days) {
    return '$muscle: fermo da $days giorni.';
  }

  @override
  String insightPushHeavy(int a, int b) {
    return 'Spingi più di quanto tiri: $a serie contro $b in quattro settimane.';
  }

  @override
  String insightPullHeavy(int a, int b) {
    return 'Tiri più di quanto spingi: $a serie contro $b in quattro settimane.';
  }

  @override
  String insightStronger(String name, int pct) {
    return '$name: $pct % più forte del mese scorso.';
  }

  @override
  String recapPull(String month) {
    return 'Continua a tirare per vedere il tuo $month';
  }

  @override
  String get recapRelease => 'Lascia';

  @override
  String recapHi(String name) {
    return 'Ciao, $name';
  }

  @override
  String recapReady(String month) {
    return 'Vediamo cosa hai fatto a $month?';
  }

  @override
  String get recapGo => 'Andiamo';

  @override
  String recapEmpty(String month) {
    return 'Ancora nessun allenamento a $month. Il primo sblocca tutto.';
  }

  @override
  String get recapClose => 'Chiudi';

  @override
  String get recapShare => 'Condividi';

  @override
  String get recapWorkoutsKicker => 'Questo mese hai fatto';

  @override
  String recapWorkouts(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'allenamenti', one: 'allenamento');
    return '$_temp0';
  }

  @override
  String recapDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'In $n giorni diversi',
      one: 'In un solo giorno',
    );
    return '$_temp0';
  }

  @override
  String get recapTimeKicker => 'Tempo sotto il bilanciere';

  @override
  String recapLongest(String time, String date) {
    return 'Sessione più lunga: $time, il $date';
  }

  @override
  String get recapVolumeKicker => 'Hai sollevato';

  @override
  String recapCars(int n, String count) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Come sollevare $count auto',
      one: 'Come sollevare un\'auto',
    );
    return '$_temp0';
  }

  @override
  String recapTop(String name, String volume) {
    return 'Il più: $name, $volume';
  }

  @override
  String get recapMuscleKicker => 'Muscolo del mese';

  @override
  String get recapRecordsKicker => 'Nuovi record';

  @override
  String recapNoRecords(int n) {
    return 'Niente record stavolta, ma $n serie in più nel conto.';
  }

  @override
  String get recapHabitKicker => 'Il tuo momento';

  @override
  String recapHabitStart(String time) {
    return 'Di solito inizi alle $time';
  }

  @override
  String get recapShareKicker => 'Il tuo mese, pronto da condividere';

  @override
  String get recapTickWorkouts => 'Allenamenti';

  @override
  String get recapTickTime => 'Tempo';

  @override
  String get recapTickVolume => 'Carico';

  @override
  String get recapTickRecords => 'Record';

  @override
  String recapAvg(int n) {
    return '$n min ad allenamento in media';
  }

  @override
  String get recapLiftKicker => 'Esercizio del mese';

  @override
  String get recapBest => 'Migliore';

  @override
  String get recapTimes => 'Giorni';

  @override
  String get recapDaysLabel => 'Giorni';

  @override
  String get recapAvgLabel => 'Media';

  @override
  String recapCalendarLine(int workouts, int days) {
    return '$workouts allenamenti in $days giorni';
  }

  @override
  String get recapFavLabel => 'Il tuo giorno';

  @override
  String get recapWatermark => 'diario di palestra gratis';

  @override
  String get recapTickSteps => 'Passi';

  @override
  String get recapTickFood => 'Cibo';

  @override
  String get recapCardioKicker => 'Cardio';

  @override
  String recapCardioTime(int minutes, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti',
      one: 'un allenamento',
    );
    return '$minutes min in $_temp0';
  }

  @override
  String recapCardioCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti cardio',
      one: 'Un allenamento cardio',
    );
    return '$_temp0';
  }

  @override
  String recapCardioTop(String name) {
    return 'Il tuo preferito: $name';
  }

  @override
  String get recapStepsKicker => 'Hai camminato';

  @override
  String get recapStepsWord => 'passi';

  @override
  String recapStepsAvg(String value) {
    return '$value al giorno in media';
  }

  @override
  String recapStepsBest(String value, String date) {
    return 'Giorno migliore: $value, $date';
  }

  @override
  String get recapFoodKicker => 'Nel tuo piatto';

  @override
  String get recapLiftRest => 'Subito dietro';

  @override
  String recapSameAs(String month) {
    return 'Come a $month';
  }

  @override
  String recapMoreThan(String value, String month) {
    return '$value in più che a $month';
  }

  @override
  String recapLessThan(String value, String month) {
    return '$value in meno che a $month';
  }

  @override
  String get recapTickMedals => 'Medaglie';

  @override
  String get recapTickSleep => 'Sonno';

  @override
  String get recapMedalsKicker => 'Medaglie vinte';

  @override
  String recapMedalsMore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'E altre $n', one: 'E un\'altra');
    return '$_temp0';
  }

  @override
  String get recapSleepKicker => 'Hai dormito';

  @override
  String get recapSleepAvg => 'a notte in media';

  @override
  String recapSleepBest(String value, String date) {
    return 'Notte migliore: $value, $date';
  }

  @override
  String get recapCardSummary => 'Riepilogo';

  @override
  String get recapCardCalendar => 'Calendario';

  @override
  String get recapCardLift => 'Esercizio';

  @override
  String get recapPeakKicker => 'La tua sessione più dura';

  @override
  String get recapTickPeak => 'Sessione';

  @override
  String get recapFreshKicker => 'Prima volta questo mese';

  @override
  String recapFresh(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'esercizi nuovi',
      one: 'esercizio nuovo',
    );
    return '$_temp0';
  }

  @override
  String get recapTickFresh => 'Nuovo';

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
    return '$n giorni di fila, la tua serie più lunga';
  }

  @override
  String recapYearAgo(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti',
      one: '1 allenamento',
    );
    return 'Un anno fa: $_temp0';
  }

  @override
  String recapForgot(String muscle) {
    return 'Dimenticato questo mese: $muscle';
  }

  @override
  String recapFoodProtein(int goal) {
    return 'di proteine al giorno · obiettivo $goal g';
  }

  @override
  String recapFoodStarDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Nel tuo piatto $n giorni',
      one: 'Nel tuo piatto 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get recapFoodProteinLabel => 'Proteine · g/giorno';

  @override
  String get recapFoodGoalDays => 'Obiettivo raggiunto';

  @override
  String get recapFoodWaterLabel => 'Acqua/giorno';

  @override
  String recapFoodTimes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giorni', one: '1 giorno');
    return '$_temp0';
  }

  @override
  String get recapFoodStarKicker => 'Il tuo cibo del mese';

  @override
  String get onbSpeedTitle => 'Perché vada fluido';

  @override
  String get onbSpeedWhy =>
      'Il tuo telefono sembra fare fatica. Disattiva queste cose e tutto scorrerà meglio: provale e guarda l\'anteprima.';

  @override
  String get onbSpeedMotion => 'Animazioni';

  @override
  String get onbSpeedBlurHint => 'Vetro smerigliato dietro pannelli e barre';

  @override
  String get onbSpeedMotionHint => 'Schermate e pannelli che scorrono';

  @override
  String get onbSpeedLater => 'Puoi cambiarlo quando vuoi in Impostazioni › Generale › Prestazioni.';

  @override
  String get notifSoundSetting => 'Suoni delle notifiche';

  @override
  String get notifSoundRowHint => 'Come suona ogni tipo di promemoria';

  @override
  String get notifSoundHint =>
      'Scegli un suono per ogni tipo di promemoria. Dal telefono apre i suoni del tuo telefono, e sulla maggior parte dei telefoni lì puoi aggiungere una tua canzone.';

  @override
  String get notifSoundTrain => 'Allenamenti';

  @override
  String get notifSoundFood => 'Cibo, integratori e digiuno';

  @override
  String get notifSoundFoodOnly => 'Food';

  @override
  String get notifSoundOther => 'Foto e misure';

  @override
  String get notifSoundNormal => 'Normale';

  @override
  String get notifSoundPhone => 'Dal telefono';

  @override
  String get notifSoundSilent => 'Silenzioso';

  @override
  String get notifSoundPhoneHint => 'Toccane uno per sentirlo. Si salva subito.';

  @override
  String get notifSoundMore => 'Altro file…';

  @override
  String get notifSoundChange => 'Cambia';

  @override
  String get workoutNoteAdd => 'Nota fissata: sedile, presa, macchina…';

  @override
  String get autoProgressSetting => 'Progressione automatica';

  @override
  String get autoProgressRowHint => 'Cosa suggerisce per la prossima volta';

  @override
  String get autoProgressOff => 'Disattivata';

  @override
  String get autoProgressWeight => 'Aggiungi peso';

  @override
  String get autoProgressReps => 'Aggiungi ripetizioni';

  @override
  String get autoProgressHint =>
      'Quando inizi un allenamento, StrideLift compila il passo successivo per ogni esercizio. Con Aggiungi ripetizioni aggiungi una ripetizione per serie fino a 12, poi il peso sale e riparti da 8. Puoi comunque regolare ogni esercizio nella sua pagina.';

  @override
  String get noteFolders => 'Cartelle';

  @override
  String get noteFolderNew => 'Nuova cartella';

  @override
  String get noteFolderEdit => 'Modifica cartella';

  @override
  String get noteFolderName => 'Nome della cartella';

  @override
  String get noteFolderLabel => 'Cartella';

  @override
  String get noteFolderNone => 'Nessuna cartella';

  @override
  String get noteFolderDelete => 'Eliminare la cartella?';

  @override
  String get noteFolderDeleteBody => 'Le note restano: escono soltanto dalla cartella.';

  @override
  String get foodArchivedToast => 'Alimento archiviato';

  @override
  String get planArchivedToast => 'Piano archiviato';

  @override
  String get suppArchivedToast => 'Integratore archiviato';

  @override
  String get voiceSetting => 'Voce di allenamento';

  @override
  String get voiceSettingHint =>
      'Annuncia la prossima serie e fa il conto alla rovescia di fine recupero, con la voce del telefono';

  @override
  String get voiceHello => 'Voce attiva';

  @override
  String voiceRest(String time) {
    return 'Recupero $time.';
  }

  @override
  String voiceNext(String name, String load) {
    return 'Prossimo: $name, $load.';
  }

  @override
  String voiceLoad(int reps, String weight) {
    return '$reps ripetizioni con $weight';
  }

  @override
  String voiceReps(int reps) {
    return '$reps ripetizioni';
  }

  @override
  String get voiceGo => 'Andiamo!';

  @override
  String get deloadSetting => 'Settimana di scarico';

  @override
  String get deloadOff => 'Mai';

  @override
  String deloadEvery(int weeks) {
    return 'Ogni $weeks settimane';
  }

  @override
  String get deloadHint =>
      'Ogni tot settimane, una più facile per recuperare: metà delle serie e il 10 % di peso in meno. Quella settimana non conta per la progressione.';

  @override
  String get deloadRowHint => 'Una settimana leggera ogni tanto';

  @override
  String get deloadNow => 'Settimana di scarico';

  @override
  String get deloadNowHint => 'Oggi, metà delle serie e il 10 % di peso in meno';

  @override
  String deloadIn(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: 'Tra $weeks settimane',
      one: 'La prossima settimana',
      zero: 'Questa settimana',
    );
    return '$_temp0';
  }

  @override
  String get deloadSkip => 'Allenati come sempre';

  @override
  String get voiceSheetTitle => 'Come funziona la voce';

  @override
  String get voicePointRest => 'Quando segni una serie, ti dice il tempo di recupero e cosa viene dopo.';

  @override
  String get voicePointCount => 'Conta 3, 2, 1 alla fine del recupero e ti richiama.';

  @override
  String get voicePointPhone => 'Usa la voce del tuo telefono e suona sopra la tua musica.';

  @override
  String get voiceTry => 'Prova la voce';

  @override
  String get voiceNoEngine => 'Il tuo telefono non ha un motore vocale attivo.';

  @override
  String get voiceNoLang =>
      'Manca la voce della tua lingua. Scaricala nelle impostazioni vocali del telefono.';

  @override
  String get voiceOpenSettings => 'Impostazioni voce';

  @override
  String voiceMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count minuti', one: '1 minuto');
    return '$_temp0';
  }

  @override
  String voiceSeconds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count secondi',
      one: '1 secondo',
    );
    return '$_temp0';
  }

  @override
  String get voiceAnd => 'e';

  @override
  String get repRecordsTitle => 'Miglior peso per ripetizioni';

  @override
  String suppUnitCapsule(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'capsule', one: 'capsula');
    return '$_temp0';
  }

  @override
  String suppUnitPill(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'compresse', one: 'compressa');
    return '$_temp0';
  }

  @override
  String suppUnitScoop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'misurini', one: 'misurino');
    return '$_temp0';
  }

  @override
  String suppUnitDrop(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'gocce', one: 'goccia');
    return '$_temp0';
  }

  @override
  String suppUnitServing(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'porzioni', one: 'porzione');
    return '$_temp0';
  }

  @override
  String get suppUnitIu => 'UI';

  @override
  String get suppLeft => 'Rimanenti';

  @override
  String get suppLeftHint => 'Facoltativo';

  @override
  String suppLeftFor(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Basta per $n giorni',
      one: 'Basta per 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String suppForDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giorni', one: '1 giorno');
    return '$_temp0';
  }

  @override
  String get suppRanOut => 'Finito';

  @override
  String get lightSession => 'Sessione leggera';

  @override
  String get lightSessionHint =>
      'Salvata nella cronologia e nelle statistiche, ma non cambia i tuoi prossimi obiettivi.';

  @override
  String get lightSessionNote => 'Non conta per la progressione';

  @override
  String get lightSessionOff => 'Disattiva';

  @override
  String get eachSideRepsHint =>
      'Registra a parte le ripetizioni a sinistra e a destra. La progressione segue il lato più debole.';

  @override
  String get repsLeftCol => 'REPS SX';

  @override
  String get repsRightCol => 'REPS DX';

  @override
  String get repsLeftTitle => 'REPS SINISTRA';

  @override
  String get repsRightTitle => 'REPS DESTRA';

  @override
  String sidesReps(int l, int r) {
    return 'S$l D$r';
  }

  @override
  String get progSchemeTitle => 'Progressione del peso';

  @override
  String get groupMoveUp => 'Sposta il gruppo su';

  @override
  String get groupMoveDown => 'Sposta il gruppo giù';

  @override
  String get mealAiRow => 'Chiedi a un\'IA';

  @override
  String get mealAiRowHint => 'Copia una richiesta, incolla la risposta';

  @override
  String get mealAiTitle => 'Pasti con l\'IA';

  @override
  String get mealAiSubtitle => 'Works with any chatbot. The app itself never contacts one.';

  @override
  String get mealAiStepAsk => 'Chiedi';

  @override
  String get mealAiStepPaste => 'Incolla';

  @override
  String get mealAiWholeDay => 'Tutto il giorno';

  @override
  String get mealAiTarget => 'Obiettivo';

  @override
  String mealAiLeft(String kcal, int protein) {
    return 'Oggi ti restano $kcal e $protein g di proteine';
  }

  @override
  String get mealAiStyle => 'I tuoi gusti';

  @override
  String get mealAiTagProtein => 'Ricco di proteine';

  @override
  String get mealAiTagVeggie => 'Vegetariano';

  @override
  String get mealAiTagVegan => 'Vegano';

  @override
  String get mealAiTagNoGluten => 'Senza glutine';

  @override
  String get mealAiTagNoLactose => 'Senza lattosio';

  @override
  String get mealAiTagQuick => 'Veloce';

  @override
  String get mealAiTagNoCook => 'Senza cottura';

  @override
  String get mealAiTagCheap => 'Economico';

  @override
  String get mealAiNotesHint => 'Ho in casa… Non mi piace… allergie…';

  @override
  String get mealAiOptions => 'Opzioni';

  @override
  String get mealAiCopy => 'Copia richiesta';

  @override
  String get mealAiCopied => 'Richiesta copiata';

  @override
  String get mealAiCopiedHint => 'Incollala nella tua IA e torna qui con la risposta';

  @override
  String get mealAiShowText => 'Vedi la richiesta';

  @override
  String get mealAiHideText => 'Nascondi la richiesta';

  @override
  String get mealAiPasteHint => 'Incolla qui la risposta dell\'IA';

  @override
  String get mealAiReview => 'Controlla la risposta';

  @override
  String get mealAiUnreadable => 'Non ho trovato nessun alimento in quel testo';

  @override
  String get mealAiUnreadableHint =>
      'Chiedi all\'IA di mandare solo il JSON, in un unico blocco di codice, nel formato della richiesta.';

  @override
  String get mealAiCopyFix => 'Copia quella frase';

  @override
  String mealAiOption(int n) {
    return 'Opzione $n';
  }

  @override
  String mealAiAddTo(String meal) {
    return 'Aggiungi a $meal';
  }

  @override
  String get mealAiAddDay => 'Aggiungi a oggi';

  @override
  String get mealAiAddPick => 'Aggiungi';

  @override
  String mealAiAdded(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n alimenti aggiunti',
      one: '1 alimento aggiunto',
    );
    return '$_temp0';
  }

  @override
  String get mealAiSaveRecipe => 'Salva come ricetta';

  @override
  String get mealAiSavePlan => 'Salva come piano';

  @override
  String get mealAiRecipeSaved => 'Ricetta salvata';

  @override
  String get mealAiPlanSaved => 'Piano salvato';

  @override
  String get mealAiFlagEstimated => 'Stimato dall\'IA';

  @override
  String get mealAiFlagAdjusted => 'Calorie corrette in base ai macro';

  @override
  String get mealAiFlagDoubtful => 'I conti non tornano, controlla';

  @override
  String get mealAiFlagNoValues => 'Nessun valore nutrizionale';

  @override
  String get mealAiFlagNoAmount => 'Nessuna quantità indicata';

  @override
  String get mealAiTruncated => 'La risposta sembra tagliata. Ho tenuto gli alimenti completi.';

  @override
  String get mealAiAmount => 'Quantità';

  @override
  String mealAiTargetLine(String kcal) {
    return 'Obiettivo $kcal';
  }

  @override
  String get mealAiNothingChosen => 'Attiva almeno un alimento';

  @override
  String get cholesterolLabel => 'Colesterolo';

  @override
  String get mealAiFlagMatched => 'Uguale a un alimento che hai salvato';

  @override
  String get mealAiNotSame => 'Non è lo stesso';

  @override
  String get homeOrderRow => 'Ordine delle sezioni';

  @override
  String get homeOrderHint => 'Tieni premuto e trascina per cambiare l\'ordine della Home.';

  @override
  String get homeOrderFolders => 'Scorciatoie';

  @override
  String get equipNew => 'Nuovo';

  @override
  String get equipNewTitle => 'Nuova attrezzatura';

  @override
  String get equipNewHint => 'es. Cintura da sollevamento';

  @override
  String get homeOrderWeekdays => 'Spunte della settimana';

  @override
  String get repsMaxTitle => 'Ripetizioni fino a';

  @override
  String get repsRangeHint => 'Tieni premute le ripetizioni per impostare un intervallo come 8-12.';

  @override
  String get repsRangeClear => 'Togli l\'intervallo';

  @override
  String get noteLinksLabel => 'LINK';

  @override
  String get noteLinkAdd => 'Aggiungi link';

  @override
  String get noteLinkEdit => 'Modifica link';

  @override
  String get noteLinkNameHint => 'Nome';

  @override
  String get noteLinkUrlHint => 'Indirizzo web';

  @override
  String get noteLinkInvalid => 'Quell\'indirizzo non sembra corretto';

  @override
  String get changeRest => 'Recupero tra esercizi';

  @override
  String get changeRestHint => 'Dopo l\'ultima serie, prima dell\'esercizio successivo';

  @override
  String get notifSuppTake => 'Preso';

  @override
  String get sideRest => 'Recupero tra i lati';

  @override
  String get sideRestHint => 'Esercizi per lato: la prima ✓ chiude un lato';

  @override
  String get gfxCompat => 'Grafica compatibile';

  @override
  String get gfxCompatHint =>
      'Per i telefoni in cui le lettere si vedono rotte. La sfocatura resta, qualche effetto diventa più semplice';

  @override
  String get gfxRestartTitle => 'Riavviare StrideLift?';

  @override
  String get gfxRestartBody =>
      'Si chiude e si riapre per cambiare il modo in cui disegna lo schermo. Non perdi nulla di quello che hai salvato.';

  @override
  String get gfxRestart => 'Riavvia';

  @override
  String get webSynced => 'Aggiornato con le modifiche di un altro dispositivo';

  @override
  String get webSyncedPhone => 'Sono arrivate le modifiche del tuo telefono';

  @override
  String get webWelcomeBlurb => 'Tutto resta sul tuo server. Niente account, niente cloud, niente da pagare.';

  @override
  String get webOwnServer => 'Il tuo server, le tue regole';

  @override
  String get webOwnServerWhy => 'Niente account né cloud di terzi. I tuoi dati vivono dove lo fai girare.';

  @override
  String get webServerSaved => 'Salvato sul tuo server';

  @override
  String get webServerOffline => 'Impossibile raggiungere il tuo server';

  @override
  String get webServerLocal => 'Salvato in questo browser';

  @override
  String get webServerTitle => 'Il tuo server';

  @override
  String webPhoneLast(String date) {
    return 'Ultima copia dal tuo telefono: $date';
  }

  @override
  String get webPhoneNone => 'Ancora nessuna copia dal tuo telefono';

  @override
  String get webPhoneScan => 'Prendi dal telefono';

  @override
  String get webPhoneExport => 'Manda al telefono';

  @override
  String get webPhoneExportDone =>
      'Lasciato nella cartella condivisa. Il telefono lo prende quando sincronizza';

  @override
  String get webPhoneImported => 'Sono arrivate le modifiche del tuo telefono';

  @override
  String get webPhoneNothing => 'Niente di nuovo dal tuo telefono';

  @override
  String get webPhoneHow =>
      'Attiva sul telefono il backup automatico in una cartella che sincronizzi con Syncthing. Il server e il telefono si prendono da soli le modifiche dell\'altro, e unire non cancella mai nulla.';

  @override
  String get webPhoneGuide => 'Come configurarlo';

  @override
  String get webSignOut => 'Esci';

  @override
  String get wearSyncTitle => 'Telefono';

  @override
  String get wearSyncNever => 'Non ancora sincronizzato';

  @override
  String wearSyncLast(String when) {
    return 'Sincronizzato il $when';
  }

  @override
  String wearSyncWaiting(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n allenamenti in attesa di andare al telefono',
      one: '1 allenamento in attesa di andare al telefono',
    );
    return '$_temp0';
  }

  @override
  String get wearSyncNow => 'Sincronizza ora';

  @override
  String get wearSyncHow =>
      'Sul telefono attiva Impostazioni › Orologio Wear OS e apri StrideLift su entrambi.';

  @override
  String get routinesOrder => 'Riordina le routine';

  @override
  String get routinesOrderHint => 'Trascina per cambiare l’ordine in cui appaiono.';

  @override
  String get webPhoneOff => 'La sincronizzazione con il telefono è disattivata su questo server';

  @override
  String get toolGroupBody => 'Corpo';

  @override
  String get toolNameProtein => 'Proteine';

  @override
  String get toolTitleProtein => 'Proteine al giorno';

  @override
  String get toolDescProtein => 'Quante proteine al giorno';

  @override
  String get toolHintProtein => 'Grammi al giorno, divisi tra i pasti';

  @override
  String get proteinGoalLabel => 'Obiettivo';

  @override
  String get proteinExplain =>
      'Basato sull\'intervallo su cui concorda la maggior parte degli studi per chi si allena: di più quando perdi peso, per mantenere il muscolo. Superarlo è sicuro, aggiunge solo poco.';

  @override
  String protToolWhy(String g) {
    return '$g g for each kg of body weight, the same rule as My plan. More when you lose weight or train for muscle. Extra body fat counts only in part.';
  }

  @override
  String get bmiGrowing =>
      'The usual BMI groups are for adults from 18. Under 18, BMI is read by age and with a parent. A nurse or doctor can help you with it.';

  @override
  String get toolNameWater => 'Acqua';

  @override
  String get toolTitleWater => 'Acqua al giorno';

  @override
  String get toolDescWater => 'Quanto bere al giorno';

  @override
  String get toolHintWater => 'Litri al giorno, cibo compreso';

  @override
  String get waterTrainingLabel => 'Allenamento al giorno';

  @override
  String get waterExplain =>
      'Circa 35 ml per chilo di peso corporeo, più un po\' per ogni minuto di allenamento. Bevi di più nei giorni caldi.';

  @override
  String get autoBackupSync => 'Sincronizza ora';

  @override
  String get autoBackupMerged => 'Sono arrivate le modifiche dei tuoi altri dispositivi';

  @override
  String get autoBackupShareHint =>
      'Share this folder with Syncthing and each device brings in what the others leave here.';

  @override
  String get autoBackupKeepSync => 'Keep devices in sync';

  @override
  String get autoBackupKeepSyncHint => 'Saves after each change and checks the folder every few minutes';

  @override
  String get webPhoneFolder => 'Cartella condivisa';

  @override
  String get webPhoneFolderHow =>
      'Si sceglie quando installi il server. Per cambiarla, imposta GYMMANE_SYNC nel file .env del server e riavvialo.';

  @override
  String get webPhoneOffHow => 'Per attivarla, togli GYMMANE_SYNC=off dal file .env del server e riavvialo.';

  @override
  String webPhoneDevices(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n telefoni sincronizzati',
      one: '1 telefono sincronizzato',
      zero: 'Nessun telefono ha ancora sincronizzato',
    );
    return '$_temp0';
  }

  @override
  String webPhoneError(String error) {
    return 'Impossibile leggere la cartella: $error';
  }

  @override
  String get duplicateExercise => 'Duplica';

  @override
  String exerciseCopyName(String name) {
    return '$name (copia)';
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
  String get keepCounting => 'Continua a contare';

  @override
  String get keepCountingHint => 'Suona al tuo tempo e continua finché non lo fermi';

  @override
  String get holdOvertime => 'Tempo extra';

  @override
  String get pairSetting => 'Coppia di manubri';

  @override
  String get pairSettingHint => 'Registra il peso di uno. Il volume conta entrambi.';

  @override
  String get helpCommon => 'Domande frequenti';

  @override
  String get helpQuestions => 'Domande';

  @override
  String get helpNoResults => 'Nessun risultato. Prova un’altra parola';

  @override
  String get helpLbQ => 'Posso usare le lb per un solo esercizio?';

  @override
  String helpLbA(String option) {
    return 'Sì. Durante l’allenamento apri il menu ⋯ dell’esercizio e scegli «$option».';
  }

  @override
  String get helpSupersetQ => 'Come faccio una superserie?';

  @override
  String get helpSupersetA =>
      'Nell’editor della routine tocca il collegamento tra due esercizi per unirli. Toccalo di nuovo per farne un jump set, con il riposo tra i due.';

  @override
  String get helpRangeQ => 'Come imposto un intervallo di ripetizioni come 8-12?';

  @override
  String get helpRangeA => 'Nell’editor della routine tieni premute le ripetizioni.';

  @override
  String get helpRestQ => 'Ogni esercizio può avere il suo recupero?';

  @override
  String helpRestA(String settings, String rest, String section) {
    return 'Sì: apri l’esercizio › $settings › $rest. Il recupero predefinito è in Impostazioni › $section.';
  }

  @override
  String get helpSidesQ => 'Come registro sinistra e destra separatamente?';

  @override
  String helpSidesA(String settings, String sides) {
    return 'Apri l’esercizio › $settings › $sides.';
  }

  @override
  String get helpPairQ => 'Manubri: ne registro uno o tutti e due?';

  @override
  String helpPairA(String pair) {
    return 'Uno. Attiva «$pair» nelle impostazioni dell’esercizio e il volume conta entrambi.';
  }

  @override
  String get helpKeepQ => 'Una serie a tempo può andare oltre il tempo?';

  @override
  String helpKeepA(String keep) {
    return 'Sì: attiva «$keep» nelle impostazioni dell’esercizio. Suona al tuo tempo e continua a contare finché non lo fermi.';
  }

  @override
  String get helpDayOffQ => 'Come segno un giorno di riposo, malattia o viaggio?';

  @override
  String get helpDayOffA =>
      'Nella Home tieni premuto il giorno nella tua settimana. La serie e il promemoria lo lasciano stare.';

  @override
  String get helpImportQ => 'Posso portare i miei allenamenti da Hevy, Strong o un’altra app?';

  @override
  String helpImportA(String section, String row) {
    return 'Sì: Impostazioni › $section › $row. Legge anche FitNotes, Fitbod, JEFIT, StrongLifts, Liftosaur e Lyfta.';
  }

  @override
  String get helpPhoneQ => 'Come sposto i miei dati su un nuovo telefono?';

  @override
  String helpPhoneA(String section, String import) {
    return 'Esporta una copia in Impostazioni › $section e aprila sul nuovo telefono con «$import».';
  }

  @override
  String get helpSlowQ => 'L’app è lenta sul mio telefono';

  @override
  String helpSlowA(String section, String perf, String lite) {
    return 'Impostazioni › $section › $perf › $lite. Spegne la sfocatura, la parte più pesante.';
  }

  @override
  String get helpStreakQ => 'Why did my streak break?';

  @override
  String helpStreakA(String section, String row) {
    return 'With a weekly plan, a planned day without a workout breaks it. Mark the day off with a long press on Home, or set Settings › $section › $row to weeks or your weekly goal.';
  }

  @override
  String get helpPlatesQ => 'Quanti dischi vanno sul bilanciere?';

  @override
  String helpPlatesA(String tool, String places) {
    return 'Usa «$tool» in Strumenti. I dischi e il bilanciere della tua palestra si impostano in «$places».';
  }

  @override
  String get helpRaceQ => 'Come mi confronto con l’ultimo allenamento?';

  @override
  String helpRaceA(String race) {
    return 'Durante l’allenamento tocca la pillola in alto: «$race».';
  }

  @override
  String get helpFastQ => 'Ho dimenticato di terminare il digiuno';

  @override
  String helpFastA(String adjust) {
    return 'Terminalo e tocca «$adjust» nell’avviso, oppure tocca il digiuno nel foglio del digiuno per cambiarne gli orari.';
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
  String get helpGo => 'Mostramelo';

  @override
  String get helpHomeOrderQ => 'Posso cambiare l’ordine della Home?';

  @override
  String helpHomeOrderA(String section, String row) {
    return 'Sì: Impostazioni › $section › «$row». Tieni premuto e trascina le sezioni, o spegni quelle che non usi.';
  }

  @override
  String get helpCustomQ => 'Posso creare un esercizio mio?';

  @override
  String helpCustomA(String button) {
    return 'Sì: in Esercizi tocca «$button». Scegli nome, muscoli e attrezzatura, e funziona come tutti gli altri.';
  }

  @override
  String get helpWarmupQ => 'L’app può aggiungere le serie di riscaldamento?';

  @override
  String helpWarmupA(String settings, String warm, String tool) {
    return 'Sì: apri l’esercizio › $settings › «$warm». Per calcolarle a mano usa «$tool» in Strumenti.';
  }

  @override
  String get helpPassQ => 'Posso tenere la tessera della palestra nell’app?';

  @override
  String helpPassA(String row, String section) {
    return 'Sì: «$row» in Impostazioni › $section. Mostra il codice a barre o il QR da scansionare all’ingresso.';
  }

  @override
  String get helpStepsQ => 'Perché non vedo i miei passi?';

  @override
  String helpStepsA(String row, String section) {
    return 'I passi arrivano da Health Connect, incluso da Android 14 in poi. Sui telefoni più vecchi non è disponibile. Se ce l’hai, attiva «$row» in Impostazioni › $section.';
  }

  @override
  String get helpNfcQ => 'Posso iniziare l’allenamento toccando il telefono?';

  @override
  String helpNfcA(String row, String section) {
    return 'Sì, con un adesivo NFC: «$row» in Impostazioni › $section. Attaccalo in palestra e toccarlo apre l’allenamento di oggi.';
  }

  @override
  String get helpCleanQ => 'Come rendo più pulita la schermata Nutrizione?';

  @override
  String helpCleanA(String button) {
    return 'In Nutrizione tocca il pulsante dei controlli in alto («$button») e spegni ciò che non segui.';
  }

  @override
  String alsoWorksMuscles(String muscles) {
    return 'Allena anche $muscles';
  }

  @override
  String get wearSyncAllow => 'Consenti Bluetooth';

  @override
  String get wearSyncSearching => 'Cerco il telefono…';

  @override
  String get wearSyncNotFound => 'Telefono non trovato';

  @override
  String get wearSyncBluetoothOff => 'Il Bluetooth è spento';

  @override
  String get watchRow => 'Orologio Wear OS';

  @override
  String get watchTitle => 'Orologio Wear OS';

  @override
  String get watchSubtitle => 'Le tue routine al polso, i tuoi allenamenti di nuovo sul telefono';

  @override
  String get watchPoint1 => 'Installa StrideLift sull’orologio';

  @override
  String get watchPoint1Body => 'È la stessa app del telefono. Tocca per vedere la guida all’installazione.';

  @override
  String get watchPoint2 => 'Apri StrideLift su entrambi';

  @override
  String get watchPoint2Body =>
      'Si sincronizzano da soli tramite il Bluetooth che già collega telefono e orologio. Senza Internet.';

  @override
  String get watchPoint3 => 'Allenati con l’orologio';

  @override
  String get watchPoint3Body =>
      'Quello che fai sull’orologio arriva al telefono la prossima volta che sono aperti tutti e due.';

  @override
  String get watchUse => 'Sincronizza con l’orologio';

  @override
  String get watchUseHint => 'Solo se hai un orologio. Chiede il permesso per il Bluetooth';

  @override
  String get watchTurnOnBluetooth => 'Attiva il Bluetooth';

  @override
  String get watchSyncNow => 'Sincronizza ora';

  @override
  String get watchSearching => 'Cerco l’orologio…';

  @override
  String get watchSearchingHint => 'Apri StrideLift sull’orologio se non è già aperta.';

  @override
  String get watchBluetoothOff => 'Il Bluetooth è spento.';

  @override
  String get watchNotFound => 'Orologio non trovato. Apri StrideLift sull’orologio e riprova.';

  @override
  String get watchNever => 'Non ancora sincronizzato.';

  @override
  String watchLast(String when) {
    return 'Sincronizzato il $when.';
  }

  @override
  String watchLastWith(String name, String when) {
    return 'Sincronizzato con $name il $when.';
  }

  @override
  String get watchTip => 'Beta: non ancora provato su tutti gli orologi. Se non funziona, dillo su GitHub.';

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
  String get qsRow => 'Riquadri nelle impostazioni rapide';

  @override
  String get qsRowHint => 'L’allenamento di oggi o la tessera della palestra, dal pannello in alto';

  @override
  String get qsTitle => 'Riquadri nelle impostazioni rapide';

  @override
  String get qsSubtitle => 'Abbassa le impostazioni rapide e ci arrivi con un tocco, senza cercare l’app';

  @override
  String get qsToday => 'Allenamento di oggi';

  @override
  String get qsTodayHint => 'Come l’adesivo NFC: apre quello che c’è oggi';

  @override
  String get qsPass => 'Tessera della palestra';

  @override
  String qsPassHint(String name) {
    return 'Apre $name per passarla all’ingresso';
  }

  @override
  String get qsPassNone => 'Aggiungi prima la tessera della palestra';

  @override
  String get qsRest => 'Giorno di riposo';

  @override
  String get qsAdd => 'Aggiungi';

  @override
  String get qsAdded => 'Aggiunto';

  @override
  String get qsManual =>
      'Abbassa le impostazioni rapide, tocca la matita e trascina il riquadro di StrideLift tra i tuoi.';

  @override
  String get qsPassUse => 'Apri dalle impostazioni rapide';

  @override
  String get qsPassUseHint => 'Il riquadro delle impostazioni rapide apre questa tessera';

  @override
  String get measureAbdomen => 'Addome';

  @override
  String get bfNeckBelow => 'Collo (sotto il pomo d’Adamo)';

  @override
  String get bfAbdomen => 'Addome (all’altezza dell’ombelico)';

  @override
  String get bfWaistNarrow => 'Vita (punto più stretto)';

  @override
  String get bfHipWide => 'Fianchi (punto più largo)';

  @override
  String get measureBp => 'Pressione arteriosa';

  @override
  String get measureLeft => 'Sinistra';

  @override
  String get measureRight => 'Destra';

  @override
  String get measureLeftShort => 'S';

  @override
  String get measureRightShort => 'D';

  @override
  String get measureOneValue => 'Un valore';

  @override
  String get measureNoteHint => 'Nota (facoltativa)';

  @override
  String get bpHigh => 'Sistolica';

  @override
  String get bpLow => 'Diastolica';

  @override
  String get bpPulse => 'Battito';

  @override
  String get bpPulseAdd => '+ Battito';

  @override
  String get autoHold => 'Collega le serie a tempo';

  @override
  String get autoHoldHint => 'Dopo il recupero, la serie a tempo successiva parte da sola';

  @override
  String get recoveryTitle => 'Recupero';

  @override
  String get recoverySettingHint => 'Sauna, freddo e respirazione, separati dall\'allenamento';

  @override
  String get recoveryKindSauna => 'Sauna';

  @override
  String get recoveryKindCold => 'Bagno freddo';

  @override
  String get recoveryKindContrast => 'Contrasto';

  @override
  String get recoveryKindBreath => 'Respirazione';

  @override
  String get recoveryDescSauna => 'Tempo, calore e giri';

  @override
  String get recoveryDescCold => 'Bagno ghiacciato o doccia fredda';

  @override
  String get recoveryDescContrast => 'Caldo e freddo, giro dopo giro';

  @override
  String get recoveryDescBreath => 'Guidata, per rallentare tutto';

  @override
  String get recoveryThisWeek => 'Questa settimana';

  @override
  String get recoveryHeat => 'Caldo';

  @override
  String get recoveryCold => 'Freddo';

  @override
  String get recoveryLog => 'Registra';

  @override
  String get recoveryRecent => 'Ultimi';

  @override
  String get recoveryEmpty =>
      'Ancora niente. Registra una sauna, un bagno freddo o qualche minuto di respirazione: resta separato dai tuoi allenamenti.';

  @override
  String get recoveryMinutes => 'Minuti';

  @override
  String get recoveryTemp => 'Temperatura';

  @override
  String get recoveryRounds => 'Giri';

  @override
  String get recoveryAdd => 'Aggiungi';

  @override
  String get recoveryNoteHint => 'Come ti sei sentito? (facoltativo)';

  @override
  String get recoveryTimer => 'Cronometra';

  @override
  String get recoveryTimerStop => 'Ferma';

  @override
  String get recoveryDeleteTitle => 'Eliminare questa voce?';

  @override
  String recoveryRoundsCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giri', one: '1 giro');
    return '$_temp0';
  }

  @override
  String recoveryHomeDetail(int min) {
    return '$min min questa settimana';
  }

  @override
  String get breathIn => 'Inspira';

  @override
  String get breathHold => 'Trattieni';

  @override
  String get breathOut => 'Espira';

  @override
  String get breathRest => 'Pausa';

  @override
  String get breathBox => 'Quadrata';

  @override
  String get breathRelax => 'Rilassati';

  @override
  String get breathEven => 'Regolare';

  @override
  String get breathStart => 'Inizia';

  @override
  String get breathAgain => 'Ancora';

  @override
  String get breathDone => 'Fatto';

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
  String get recoveryGoal => 'Obiettivo';

  @override
  String get recoveryRest => 'Pausa';

  @override
  String get recoveryStart => 'Avvia il timer';

  @override
  String get recoveryJustLog => 'Registra senza timer';

  @override
  String get recoveryWhen => 'When';

  @override
  String get recoveryWhenHelp => 'When was the session?';

  @override
  String get recoveryErrFuture => 'That time hasn\'t come yet';

  @override
  String recoveryRoundOf(int n, int total) {
    return 'Giro $n di $total';
  }

  @override
  String get recoveryPause => 'Pausa';

  @override
  String get recoveryResume => 'Riprendi';

  @override
  String get recoveryNext => 'Avanti';

  @override
  String get recoveryFinish => 'Termina';

  @override
  String get recoveryOvertime => 'Extra';

  @override
  String get recoveryFeel => 'Come ti sei sentito?';

  @override
  String get recoveryFeelLow => 'Peggio';

  @override
  String get recoveryFeelHigh => 'Meglio';

  @override
  String get recoveryGoalHeat => 'Obiettivo caldo (minuti a settimana)';

  @override
  String get recoveryGoalCold => 'Obiettivo freddo (minuti a settimana)';

  @override
  String recoveryOfGoal(int min) {
    return 'di $min min questa settimana';
  }

  @override
  String recoveryBestCold(String time) {
    return 'Freddo più lungo: $time';
  }

  @override
  String recoveryBestHold(String time) {
    return 'Apnea più lunga: $time';
  }

  @override
  String get recoveryMobility => 'Mobilità e stretching';

  @override
  String get recoveryMobilityHint => 'Apri gli allungamenti nella libreria';

  @override
  String get recoveryTipTitle => 'Prima di iniziare';

  @override
  String get recoveryTipBody =>
      'Bevi acqua, esci se ti gira la testa e non fare mai freddo intenso da solo. Se hai problemi di cuore o di pressione, chiedi prima al medico.';

  @override
  String get recoveryMinor => 'Under 18? Talk with a parent and your doctor first, and never do this alone.';

  @override
  String get recoveryTipOk => 'Ho capito';

  @override
  String get breathRetention => 'Ritenzione';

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
    return '$breaths respiri profondi, poi espira e trattieni finché è comodo. $rounds giri.';
  }

  @override
  String get breathRetentionSafe => 'Seduto o sdraiato, mai in acqua o alla guida.';

  @override
  String get breathFast => 'Respira a fondo';

  @override
  String get breathHoldOut => 'Espira e trattieni';

  @override
  String get breathRelease => 'Respira';

  @override
  String get breathRecover => 'Inspira e trattieni';

  @override
  String get bodyLoadSetting => 'Conta il tuo peso corporeo';

  @override
  String get bodyLoadSettingHint =>
      'Il volume usa il tuo peso di quel giorno più il carico aggiunto (meno l\'aiuto negli esercizi assistiti). I record usano ancora il carico aggiunto.';

  @override
  String get lengthUnitsLabel => 'Misure corporee';

  @override
  String get workoutFullView => 'Vista completa';

  @override
  String routineRepeatTag(int n, int total) {
    return 'Blocco $n di $total';
  }

  @override
  String get routineAddAgain => 'Aggiungi di nuovo';

  @override
  String get routineAddAgainHint => 'Rifallo più avanti nell\'allenamento, con le sue serie';

  @override
  String get routineAddedAgain => 'Aggiunto di nuovo alla fine';

  @override
  String get routineAddedAgainHint => 'Trascinalo dove lo fai';

  @override
  String get restGlowSetting => 'Luce alla fine del recupero';

  @override
  String get restGlowHint =>
      'I bordi dello schermo si illuminano quando il recupero finisce, così te ne accorgi anche se non senti il bip';

  @override
  String bodyweightRatio(String x) {
    return 'Il tuo 1RM stimato è $x× il tuo peso corporeo';
  }

  @override
  String get healthAddReading => 'Aggiungi una misurazione';

  @override
  String get healthFromYours => 'Da Health Connect e dalle tue misurazioni · ultimi 30 giorni';

  @override
  String get reportKindSummary => 'Riepilogo';

  @override
  String get reportKindSummaryHint => 'Il periodo a colpo d\'occhio: totali, record e medie';

  @override
  String get reportKindTraining => 'Allenamento';

  @override
  String get reportKindTrainingHint => 'Per il tuo coach: ogni allenamento con serie, RPE e note';

  @override
  String get reportKindNutrition => 'Alimentazione';

  @override
  String get reportKindNutritionHint =>
      'Per il tuo nutrizionista: obiettivi, totali giornalieri e ogni pasto';

  @override
  String get reportKindFull => 'Tutto';

  @override
  String get reportKindFullHint => 'Allenamento, alimentazione, corpo e salute, giorno per giorno';

  @override
  String get reportKindFullNoFoodHint => 'Allenamento, corpo e salute, giorno per giorno';

  @override
  String get reportKickerTraining => 'REPORT DI ALLENAMENTO DETTAGLIATO';

  @override
  String get reportKickerNutrition => 'REPORT ALIMENTAZIONE';

  @override
  String get reportKickerFull => 'REPORT COMPLETO';

  @override
  String get reportWorkoutLog => 'Diario degli allenamenti';

  @override
  String get reportFoodLog => 'Diario alimentare';

  @override
  String get reportDayByDay => 'Giorno per giorno';

  @override
  String get reportGoalsLabel => 'Obiettivo giornaliero';

  @override
  String get reportGoalsRest => 'Obiettivo nei giorni di riposo';

  @override
  String get reportKcalOnTarget => 'Giorni entro il 10 % dell\'obiettivo calorico';

  @override
  String get reportProteinMet => 'Giorni con l\'obiettivo di proteine raggiunto';

  @override
  String get reportDailyTotals => 'Totali giornalieri';

  @override
  String get reportDateCol => 'DATA';

  @override
  String reportReadings(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n misurazioni',
      one: '1 misurazione',
    );
    return '$_temp0';
  }

  @override
  String get reportHealthAvg => 'Salute · media giornaliera';

  @override
  String get reportBodyHealth => 'Corpo e salute';

  @override
  String get reportCopyMarkdown => 'Copia come Markdown';

  @override
  String reportDetailCap(int n) {
    return 'I report dettagliati coprono fino a $n giorni, fino all\'ultimo giorno scelto.';
  }

  @override
  String get nutritionCopyDay => 'Copia la giornata';

  @override
  String get nutritionCopyFood => 'Solo cibo';

  @override
  String get nutritionCopyFoodHint => 'Pasti, alimenti, calorie e macro';

  @override
  String get nutritionCopyAll => 'Tutta la giornata';

  @override
  String get nutritionCopyAllHint => 'Anche allenamento, peso e dati di salute';

  @override
  String get routineGroupHint =>
      'Un gruppo è una cartella per ordinare le tue routine. Gli esercizi restano nella routine.';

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
  String get trendFullView => 'Vista completa';

  @override
  String get trendTop => 'Serie più pesante';

  @override
  String get trendTopAssisted => 'Meno assistenza';

  @override
  String get trendReps => 'Più ripetizioni';

  @override
  String get trendVolume => 'Volume';

  @override
  String get trendTotalReps => 'Ripetizioni totali';

  @override
  String get trendSlope => 'Tendenza';

  @override
  String get trendFlat => 'Stabile';

  @override
  String trendUpMonth(String v) {
    return 'Circa $v in più al mese';
  }

  @override
  String trendDownMonth(String v) {
    return 'Circa $v in meno al mese';
  }

  @override
  String trendUpWeek(String v) {
    return 'Circa $v in più a settimana';
  }

  @override
  String trendDownWeek(String v) {
    return 'Circa $v in meno a settimana';
  }

  @override
  String get trendFlatLine => 'Stabile in questo periodo';

  @override
  String trendPerMonth(String v) {
    return '$v/mese';
  }

  @override
  String trendPerWeek(String v) {
    return '$v/sett.';
  }

  @override
  String get trendLineHint =>
      'La linea tratteggiata è la tua tendenza. Trascina sul grafico per vedere ogni giorno.';

  @override
  String get trendNeedMore => 'Registralo ancora qualche volta in questo periodo per vedere una tendenza.';

  @override
  String get muscleGoalsHint =>
      'Quante serie impegnative vuoi per ogni muscolo. Scegli un livello per tutti, poi regola i singoli muscoli.';

  @override
  String get muscleGoalsAll => 'Tutti i muscoli';

  @override
  String get muscleLevelKeep => 'Mantenimento';

  @override
  String get muscleLevelLight => 'Leggero';

  @override
  String get muscleLevelStandard => 'Standard';

  @override
  String get muscleLevelHigh => 'Alto';

  @override
  String get muscleLevelMax => 'Molto alto';

  @override
  String get muscleGoalsWeek => 'A settimana';

  @override
  String get muscleGoalsMonth => 'Al mese';

  @override
  String get muscleGoalOff => 'Non lo alleno';

  @override
  String get muscleGoalReset => 'Come tutti';

  @override
  String get muscleGoalsEdit => 'Obiettivi';

  @override
  String muscleOfGoal(String done, String goal) {
    return '$done di $goal';
  }

  @override
  String muscleGoalsMet(int n, int total) {
    return '$n muscoli su $total in obiettivo';
  }

  @override
  String get addMusclesWidget => 'Aggiungi il widget serie per muscolo';

  @override
  String get widgetHintMuscles => 'Le tue serie della settimana per ogni muscolo, in elenco';

  @override
  String get bodyShareSetting => 'Quota del peso corporeo';

  @override
  String get bodyShareHint =>
      'Quanta parte del tuo peso sposti. Flessioni circa 65 %, trazioni e squat 100 %.';

  @override
  String bodyShareCustom(int percent) {
    return 'Valore tuo · tocca per tornare a $percent %';
  }

  @override
  String get recoveryAdjust => 'Regola';

  @override
  String get recoverySpeedTitle => 'Il tuo recupero';

  @override
  String get recoverySpeedHint =>
      'Se la mappa dice che un muscolo è pronto ma è ancora indolenzito, scegli Lento.';

  @override
  String get recoverySpeedLabel => 'Quanto recuperi in fretta';

  @override
  String get recoverySpeedFast => 'Veloce';

  @override
  String get recoverySpeedNormal => 'Normale';

  @override
  String get recoverySpeedSlow => 'Lento';

  @override
  String get recoveryHowItWorks =>
      'Conta ogni serie con le sue ripetizioni, quanto era pesante per te (rispetto al tuo massimo in quell\'esercizio) e lo sforzo che registri: una serie a cedimento stanca più di una con 3 ripetizioni di riserva, e una sessione lunga richiede più tempo per smaltirsi.';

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
  String get trendChange => 'Variazione nel periodo';

  @override
  String get trendCount => 'Voci';

  @override
  String get trendLow => 'Minimo';

  @override
  String get dayTapHint => 'Tocca un esercizio o la durata per correggerli.';

  @override
  String get forgotEndTitle => 'Ti sei dimenticato di terminare?';

  @override
  String forgotEndBody(String time) {
    return 'La tua ultima serie è stata alle $time. Se ti sei fermato lì, termina l\'allenamento a quell\'ora così la durata è giusta.';
  }

  @override
  String forgotEndAction(String time) {
    return 'Termina alle $time';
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
